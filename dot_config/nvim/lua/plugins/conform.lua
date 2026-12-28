return {
  "stevearc/conform.nvim",
  opts = {
    -- run autopep8 when formatting python
    formatters_by_ft = {
      python = { "autopep8" },
    },
    formatters = {
      autopep8 = {
        command = "autopep8",
        args = { "-" }, -- read from stdin
        stdin = true,
      },
    },
  },
}