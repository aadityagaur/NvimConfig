return {
  'seblyng/roslyn.nvim',
  ft = 'cs',
  dependencies = {
    'hrsh7th/cmp-nvim-lsp',
  },
  config = function()
    require('roslyn').setup {
      filewatching = 'off', -- was `false` before; now takes "auto" | "roslyn" | "off"
      broad_search = true,
    }

    vim.lsp.config('roslyn', {
      cmd = {
        'roslyn-language-server', -- your dotnet-tool-installed binary, must be on PATH
        '--logLevel=Information',
        '--extensionLogDirectory=' .. vim.fs.dirname(vim.lsp.log.get_filename()),
        '--stdio',
      },
      capabilities = require('cmp_nvim_lsp').default_capabilities(),
      settings = {
        ['csharp|background_analysis'] = {
          dotnet_analyzer_diagnostics_scope = 'openFiles',
          dotnet_compiler_diagnostics_scope = 'openFiles',
        },
        ['csharp|completion'] = {
          dotnet_provide_regex_completions = true,
          dotnet_show_completion_items_from_unimported_namespaces = true,
          dotnet_show_name_completion_suggestions = true,
        },
        ['csharp|inlay_hints'] = {
          dotnet_enable_inlay_hints_for_parameters = true,
          dotnet_enable_inlay_hints_for_literal_parameters = true,
          dotnet_enable_inlay_hints_for_object_creation_parameters = true,
          csharp_enable_inlay_hints_for_implicit_object_creation = true,
          csharp_enable_inlay_hints_for_implicit_variable_types = true,
        },
        ['csharp|code_lens'] = {
          dotnet_enable_references_code_lens = true,
        },
      },
    })
  end,
}
