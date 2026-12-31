pacat_sources = [
  'pacat.c',
]

pacat_aliases = [
  'pamon',
  'paplay',
  'parec',
  'parecord',
]

executable('pacat',
  pacat_sources,
  install: true,
  install_rpath : privlibdir,
  include_directories : [configinc, topinc],
  link_with : [libpulsecommon, libpulse],
  dependencies : [sndfile_dep, libintl_dep],
  c_args : pa_c_args,
)

# Windows doesn't support symbolic links.
if host_machine.system() != 'windows'
  foreach alias : pacat_aliases
    dst = join_paths(bindir, alias)
    cmd = 'ln -fs @0@ $DESTDIR@1@'.format('pacat', dst)
    meson.add_install_script('sh', '-c', cmd)
  endforeach
endif

pactl_sources = [
  'pactl.c',
]

executable('pactl',
  pactl_sources,
  install: true,
  install_rpath : privlibdir,
  include_directories : [configinc, topinc],
  link_with : [libpulsecommon, libpulse],
  dependencies : [sndfile_dep, libintl_dep],
  c_args : pa_c_args,
)
