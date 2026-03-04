-- blink
return {
  {
    'saghen/blink.cmp',
    version = "1.*",
    build = "cargo build --release",
    event = 'InsertEnter',
    opts = {},
  },
}

-- vim: ts=2 sts=2 sw=2 et
