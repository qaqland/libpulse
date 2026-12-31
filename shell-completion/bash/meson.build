if bashcompletiondir != 'no'
  aliases = [
    'pacat',
    'paplay',
    'parec',
    'parecord',
  ]
  install_data('pactl', install_dir : bashcompletiondir)

  foreach alias : aliases
    dst = join_paths(bashcompletiondir, alias)
    cmd = 'ln -fs @0@ $DESTDIR@1@'.format('pactl', dst)
    meson.add_install_script('sh', '-c', cmd)
  endforeach
endif
