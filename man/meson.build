# man page name, section, [aliases]
manpages = [
  ['pacat', '1', ['paplay', 'parec', 'parecord', 'pamon']],
  ['pactl', '1'],
  ['pulse-client.conf', '5'],
]

scdoc = find_program('scdoc', required : get_option('man'))
if not scdoc.found()
  subdir_done()
endif

build_man = true

man_data = configuration_data()
man_data.set('PACKAGE_URL', 'http://pulseaudio.org/')
man_data.set('PACKAGE_BUGREPORT', 'pulseaudio-discuss (at) lists (dot) freedesktop (dot) org')
man_data.set('PA_DEFAULT_CONFIG_DIR', cdata.get_unquoted('PA_DEFAULT_CONFIG_DIR'))

foreach tuple : manpages
  stem = tuple[0]
  section = tuple[1]
  aliases = tuple.get(2, [])

  man = stem + '.' + section
  scd_in = man + '.scd'

  scd_file = configure_file(
    input : scd_in,
    output : scd_in,
    configuration : man_data,
  )

  mandirn = join_paths(mandir, 'man' + section)

  custom_target(
    man + '-target',
    input : scd_file,
    output : man,
    command : [scdoc],
    feed : true,
    capture : true,
    install : true,
    install_dir : mandirn,
  )

  foreach alias_stem : aliases
    alias = alias_stem + '.' + section
    dst = join_paths(mandirn, alias)
    cmd = 'ln -fs @0@ $DESTDIR@1@'.format(man, dst)
    meson.add_install_script('sh', '-c', cmd)
  endforeach
endforeach
