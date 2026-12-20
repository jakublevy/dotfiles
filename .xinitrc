# English and Czech QWERTY layouts, plain Ctrl+` (Ctrl+; on cz) toggles.
# See ~/.xkb/keymap/mykbd.
xkbcomp -w 0 -I"$HOME/.config/xkb" "$HOME/.config/xkb/keymap/mykbd" "$DISPLAY"

[ -f ~/.Xresources ] && xrdb -merge ~/.Xresources

# Monitors: apply the matching autorandr profile (~/.config/autorandr).
# udev runs autorandr again on plug/unplug and after resume.
# The dock's MST hub can miss the stream setup when the kernel lights its
# monitors at boot ("Failed to get ACT" in the kernel log): they show no
# signal although X thinks they are on. Turning every external output off
# first makes autorandr set them up from scratch.
xrandr --current --output eDP-1 --auto $(xrandr --current | awk '$2 == "connected" && $1 != "eDP-1" {printf "--output %s --off ", $1}')
#autorandr --change --default default

# Turn off monitors after 10 minutes
# xset dpms 600 600 600

# Wallpaper
feh --bg-tile ~/Pictures/Wallpapers/wallpap1920x1080.jpg

[ -z "$DBUS_SESSION_BUS_ADDRESS" ] && eval $(dbus-launch --sh-syntax --exit-with-session)

# Session programs (polybar, tray applets, dunst, copyq, flameshot, xautolock,
# gammastep, fcitx5) are systemd user services in ~/.config/systemd/user.
# cwm-session.target brings up graphical-session.target, which starts them,
# and stopping it when cwm exits stops them. The first stop cleans up after a
# session that crashed. graphical-session.target is stopped explicitly: the
# automatic stop when cwm-session.target goes away gives up if a job is
# pending (e.g. autorandr restarting polybar), which leaves it active, and the
# next session then starts nothing.
systemctl --user stop cwm-session.target graphical-session.target
dbus-update-activation-environment --systemd DISPLAY XAUTHORITY
systemctl --user start cwm-session.target

cwm -c ~/.config/cwm/cwmrc

systemctl --user stop cwm-session.target graphical-session.target
systemctl --user unset-environment DISPLAY XAUTHORITY
