-- gitlab ci
vim.filetype.add({
    filename = {
        ['.gitlab-ci.yml'] = 'yaml.gitlab',
        ['.gitlab-ci.yaml'] = 'yaml.gitlab'
    },
    pattern = {
        ['.*/%.gitlab/ci/.*%.ya?ml'] = 'yaml.gitlab', -- included CI files
    },
})

-- compose files
vim.filetype.add({
    filename = {
        ['docker-compose.yml'] = 'yaml.compose',
        ['docker-compose.yaml'] = 'yaml.compose',
        ['compose.yml'] = 'yaml.compose',
        ['compose.yaml'] = 'yaml.compose',
    }
})

-- treat .vscode json files as json with comments
vim.filetype.add({
    pattern = {
        ['.*/%.vscode/.*%.json'] = 'jsonc'
    }
})
