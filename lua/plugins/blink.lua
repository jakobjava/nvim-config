-- blink
return {
  'saghen/blink.cmp',
  version = '1.*',
  build = 'cargo build --release',
  event = 'InsertEnter',
  opts = {
    completion = {
      documentation = {
        auto_show = true,
        auto_show_delay_ms = 200,
        update_delay_ms = 50,
      },
    },
  },
}
