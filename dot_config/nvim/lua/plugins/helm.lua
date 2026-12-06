return {
  -- towolf/vim-helm provides basic syntax highlighting and filetype detection
  -- ft = 'helm' is important to not start yamlls
  {
    'towolf/vim-helm',
    ft = 'helm',
    init = function()
      -- vim-helm treats every gotmpl buffer as Helm; only match Helmfile names instead.
      vim.api.nvim_clear_autocmds({ group = 'filetypedetect', event = 'FileType', pattern = 'gotmpl' })
      vim.filetype.add({
        pattern = {
          ['helmfile.*%.ya?ml%.gotmpl'] = 'helm',
          ['values.*%.ya?ml%.gotmpl'] = 'helm',
        },
      })
    end,
  },
}
