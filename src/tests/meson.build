if not check_dep.found()
  subdir_done()
endif

#
# The syntax for tests declaration is:
#
#   test name, sources, deps, [extra libs, extra flags]
#

# Default tests

default_tests = [
  [ 'channelmap-test', 'channelmap-test.c',
    [ check_dep, libpulse_dep ] ],
  [ 'core-util-test', 'core-util-test.c',
    [ check_dep, libpulse_dep, libpulsecommon_dep ] ],
  [ 'format-test', 'format-test.c',
    [ check_dep, libpulse_dep, libpulsecommon_dep ] ],
  [ 'get-binary-name-test', 'get-binary-name-test.c',
    [ check_dep, libpulse_dep, libpulsecommon_dep ] ],
  [ 'hashmap-test', 'hashmap-test.c',
    [ check_dep, libpulse_dep, libpulsecommon_dep ] ],
  [ 'json-test', 'json-test.c',
    [ check_dep, libpulse_dep, libpulsecommon_dep ] ],
  [ 'mainloop-test', 'mainloop-test.c',
    [ check_dep, libpulse_dep, libpulsecommon_dep ] ],
  [ 'memblock-test', 'memblock-test.c',
    [ check_dep, libpulse_dep, libpulsecommon_dep ] ],
  [ 'memblockq-test', 'memblockq-test.c',
    [ check_dep, libpulse_dep, libpulsecommon_dep ] ],
  [ 'proplist-test', 'proplist-test.c',
    [ check_dep, libpulse_dep, libpulsecommon_dep ] ],
  [ 'queue-test', 'queue-test.c',
    [ check_dep, libpulse_dep, libpulsecommon_dep ] ],
  [ 'strlist-test', 'strlist-test.c',
    [ check_dep, libpulse_dep, libpulsecommon_dep ] ],
  [ 'thread-mainloop-test', 'thread-mainloop-test.c',
    [ check_dep, libpulse_dep, libpulsecommon_dep ] ],
  [ 'thread-test', 'thread-test.c',
    [ check_dep, libpulse_dep, libpulsecommon_dep ] ],
  [ 'utf8-test', 'utf8-test.c',
    [ check_dep, libpulse_dep, libpulsecommon_dep ] ],
  [ 'volume-test', 'volume-test.c',
    [ check_dep, libm_dep, libpulse_dep, libpulsecommon_dep ] ],
]

if not get_option('enable-smoother-2')
  default_tests += [
    [ 'smoother-test', 'smoother-test.c',
      [ check_dep, libpulse_dep, libpulsecommon_dep ] ],
  ]
endif

if host_machine.system() != 'windows'
  default_tests += [
    [ 'sigbus-test', 'sigbus-test.c',
      [ check_dep, libpulse_dep, libpulsecommon_dep ] ],
    [ 'usergroup-test', 'usergroup-test.c',
      [ check_dep, libpulse_dep, libpulsecommon_dep ] ],
  ]
endif

if host_machine.system() != 'darwin'
  default_tests += [
    [ 'once-test', 'once-test.c',
      [ check_dep, thread_dep, libpulse_dep, libpulsecommon_dep, libatomic_ops_dep ] ],
  ]
endif

if cc.has_header('sys/eventfd.h')
  default_tests += [
    [ 'srbchannel-test', 'srbchannel-test.c',
      [ check_dep, libpulse_dep, libpulsecommon_dep ] ]
  ]
endif

if glib_dep.found()
  default_tests += [
    [ 'mainloop-test-glib', 'mainloop-test.c',
      [ check_dep, glib_dep, libpulse_dep, libpulsecommon_dep, libpulse_mainloop_glib_dep ],
      [], ['-DGLIB_MAIN_LOOP'] ]
  ]
endif


# No-run tests
norun_tests = [
  [ 'pacat-simple', 'pacat-simple.c',
    [ libpulse_dep, libpulse_simple_dep ] ],
  [ 'parec-simple', 'parec-simple.c',
    [ libpulse_dep, libpulse_simple_dep ] ],
]

if gtk_dep.found() and glib_dep.found()
  norun_tests += [
    [ 'gtk-test', 'gtk-test.c',
      [ gtk_dep, libpulse_dep, libpulse_mainloop_glib_dep ] ]
  ]
endif


# Generate tests

test_env = environment()
test_env.set('MAKE_CHECK', '1')
test_env.set('CK_DEFAULT_TIMEOUT', '0')

foreach t : default_tests + norun_tests
  name = t[0]
  sources = t[1]
  deps = t[2]
  extra_libs = t.get(3, [])
  extra_flags = t.get(4, [])

  exe = executable(name, sources,
    c_args : pa_c_args + extra_flags,
    include_directories : [ configinc, topinc ],
    dependencies : deps,
    link_with : extra_libs,
  )

  if default_tests.contains(t)
    test(name, exe,
      env : test_env,
      timeout : 300,
    )
  endif
endforeach
