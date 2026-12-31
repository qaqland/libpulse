libpulsecommon_sources = [
  'client-conf.c',
  'fork-detect.c',
  'authkey.c',
  'conf-parser.c',
  'core-error.c',
  'core-format.c',
  'core-rtclock.c',
  'core-util.c',
  'dynarray.c',
  'fdsem.c',
  'flist.c',
  'g711.c',
  'hashmap.c',
  'i18n.c',
  'idxset.c',
  'arpa-inet.c',
  'iochannel.c',
  'ioline.c',
  'ipacl.c',
  'json.c',
  'lock-autospawn.c',
  'log.c',
  'ratelimit.c',
  'mcalign.c',
  'memblock.c',
  'memblockq.c',
  'memchunk.c',
  'native-common.c',
  'once.c',
  'packet.c',
  'parseaddr.c',
  'pdispatch.c',
  'pid.c',
  'pipe.c',
  'memtrap.c',
  'aupdate.c',
  'proplist-util.c',
  'pstream-util.c',
  'pstream.c',
  'queue.c',
  'random.c',
  'srbchannel.c',
  'sample-util.c',
  'shm.c',
  'bitset.c',
  'socket-client.c',
  'socket-util.c',
  'strbuf.c',
  'strlist.c',
  'tagstruct.c',
  'tokenizer.c',
  'usergroup.c',
]

libpulsecommon_headers = [
  'client-conf.h',
  'fork-detect.h',
  'atomic.h',
  'authkey.h',
  'conf-parser.h',
  'core-error.h',
  'core-format.h',
  'core-rtclock.h',
  'core-util.h',
  'creds.h',
  'dynarray.h',
  'endianmacros.h',
  'fdsem.h',
  'flist.h',
  'g711.h',
  'hashmap.h',
  'i18n.h',
  'idxset.h',
  'arpa-inet.h',
  'iochannel.h',
  'ioline.h',
  'ipacl.h',
  'json.h',
  'llist.h',
  'lock-autospawn.h',
  'log.h',
  'ratelimit.h',
  'macro.h',
  'mcalign.h',
  'mem.h',
  'memblock.h',
  'memblockq.h',
  'memchunk.h',
  'mutex.h',
  'native-common.h',
  'once.h',
  'packet.h',
  'parseaddr.h',
  'pdispatch.h',
  'pid.h',
  'pipe.h',
  'memtrap.h',
  'aupdate.h',
  'proplist-util.h',
  'pstream-util.h',
  'pstream.h',
  'queue.h',
  'random.h',
  'refcnt.h',
  'srbchannel.h',
  'sample-util.h',
  'semaphore-internal.h',
  'shm.h',
  'bitset.h',
  'socket-client.h',
  'socket-util.h',
  'strbuf.h',
  'strlist.h',
  'tagstruct.h',
  'thread.h',
  'tokenizer.h',
  'usergroup.h',
  'socket.h',
]

if get_option('enable-smoother-2')
  libpulsecommon_sources += ['time-smoother_2.c']
  libpulsecommon_headers += ['time-smoother_2.h']
else
  libpulsecommon_sources += ['time-smoother.c']
  libpulsecommon_headers += ['time-smoother.h']
endif

if dbus_dep.found()
  libpulsecommon_sources += [
    'dbus-util.c',
    'rtkit.c',
  ]
  libpulsecommon_headers += [
    'dbus-util.h',
    'rtkit.h',
  ]
endif

if x11_dep.found()
  libpulsecommon_sources += [
    'client-conf-x11.c',
    'x11prop.c',
  ]
  libpulsecommon_headers += [
    'client-conf-x11.h',
    'x11prop.h',
  ]
endif

# FIXME: Do non-POSIX thread things
if host_machine.system() == 'windows'
  libpulsecommon_sources += [
    'mutex-win32.c',
    'poll-win32.c',
    'semaphore-win32.c',
    'thread-win32.c',
  ]
else
  libpulsecommon_sources += [
    'mutex-posix.c',
    'poll-posix.c',
    'thread-posix.c',
  ]
  if host_machine.system() == 'darwin'
    libpulsecommon_sources += ['semaphore-osx.c']
  else
    libpulsecommon_sources += ['semaphore-posix.c']
  endif
endif

libpulsecommon = static_library('pulsecommon',
  libpulsecommon_sources,
  libpulsecommon_headers,
  include_directories : [configinc, topinc],
  c_args : [pa_c_args],
  pic : true,
  install : false,
  dependencies : [
    libm_dep, thread_dep, dl_dep, shm_dep, iconv_dep, dbus_dep,
    x11_dep, libsystemd_dep, glib_dep.partial_dependency(compile_args: true),
    gtk_dep.partial_dependency(compile_args: true), asyncns_dep, libintl_dep,
    platform_dep, platform_socket_dep, execinfo_dep, libatomic_ops_dep,
  ],
  implicit_include_directories : false)

libpulsecommon_dep = declare_dependency(link_with: libpulsecommon)

libpulse_sources = [
  'channelmap.c',
  'context.c',
  'direction.c',
  'error.c',
  'ext-device-manager.c',
  'ext-device-restore.c',
  'ext-stream-restore.c',
  'format.c',
  'internal.h',
  'introspect.c',
  'mainloop-api.c',
  'mainloop-signal.c',
  'mainloop.c',
  'operation.c',
  'proplist.c',
  'rtclock.c',
  'sample.c',
  'scache.c',
  'stream.c',
  'subscribe.c',
  'thread-mainloop.c',
  'timeval.c',
  'utf8.c',
  'util.c',
  'volume.c',
  'xmalloc.c',
]

if host_machine.system() != 'windows' and host_machine.system() != 'darwin' and host_machine.system() != 'sunos'
  run_target('update-map-file',
    command : [ join_paths(meson.project_source_root(), 'scripts/generate-map-file.sh'), 'map-file', 'libpulse.def',
                [ libpulse_headers, '../include/pulse/simple.h', join_paths(meson.project_build_root(), 'include', 'pulse', 'version.h') ] ])

  versioning_link_args = ['-Wl,-version-script=' + join_paths(meson.project_source_root(), 'src', 'map-file')]
else
  versioning_link_args = []
endif

libpulse = shared_library('pulse',
  libpulse_sources,
  libpulse_headers,
  version : libpulse_version,
  include_directories : [configinc, topinc],
  c_args : [pa_c_args],
  link_args : [nodelete_link_args, versioning_link_args],
  install : true,
  dependencies : [libm_dep, thread_dep, libpulsecommon_dep, dbus_dep, dl_dep, iconv_dep, libintl_dep, platform_dep, platform_socket_dep, libatomic_ops_dep],
  implicit_include_directories : false,
  vs_module_defs : 'libpulse.def',
)

libpulse_dep = declare_dependency(link_with: libpulse)

libpulse_simple = shared_library('pulse-simple',
  'simple.c',
  '../include/pulse/simple.h',
  version : libpulse_simple_version,
  c_args : [pa_c_args, '-DPA_NO_INTERNAL_LOG'],
  link_args : [nodelete_link_args, versioning_link_args],
  include_directories : [configinc, topinc],
  dependencies : [libpulse_dep],
  install : true,
)

libpulse_simple_dep = declare_dependency(link_with: libpulse_simple)

if glib_dep.found()
  libpulse_mainloop_glib = shared_library('pulse-mainloop-glib',
    'glib-mainloop.c',
    '../include/pulse/glib-mainloop.h',
    version : libpulse_mainloop_glib_version,
    c_args : [pa_c_args, '-DPA_NO_INTERNAL_LOG'],
    link_args : [nodelete_link_args, versioning_link_args],
    include_directories : [configinc, topinc],
    dependencies : [libpulse_dep, glib_dep],
    install : true,
  )

  libpulse_mainloop_glib_dep = declare_dependency(link_with: libpulse_mainloop_glib)
endif

# Configuration files

client_conf = configuration_data()
client_conf.set('PA_BINARY', cdata.get_unquoted('PA_BINARY'))

client_conf_file = configure_file(
  input : 'client.conf.in',
  output : 'client.conf',
  configuration : client_conf,
  install_dir : pulsesysconfdir,
)

subdir('tests')
subdir('utils')
