pulse-client.conf(5)

; This file is part of PulseAudio.
; PulseAudio is free software; you can redistribute it and/or modify it
; under the terms of the GNU Lesser General Public License as
; published by the Free Software Foundation; either version 2.1 of the
; License, or (at your option) any later version.
; PulseAudio is distributed in the hope that it will be useful, but WITHOUT
; ANY WARRANTY; without even the implied warranty of MERCHANTABILITY
; or FITNESS FOR A PARTICULAR PURPOSE. See the GNU Lesser General
; Public License for more details.
; You should have received a copy of the GNU Lesser General Public
; License along with PulseAudio; if not, see <http://www.gnu.org/licenses/>.

# NAME

*pulse-client.conf* - PulseAudio client configuration file

# SYNOPSIS

_~/.config/pulse/client.conf_++
_~/.config/pulse/client.conf.d/\*.conf_++
_@PA_DEFAULT_CONFIG_DIR@/client.conf_++
_@PA_DEFAULT_CONFIG_DIR@/client.conf.d/\*.conf_

# DESCRIPTION

The PulseAudio client library reads configuration directives from a
configuration file on startup. If the per-user file
_~/.config/pulse/client.conf_ exists, it is used, otherwise the system
configuration file _@PA_DEFAULT_CONFIG_DIR@/client.conf_ is used. In addition
to those main files, configuration directives can also be put in files under
directories _~/.config/pulse/client.conf.d/_ and
_@PA_DEFAULT_CONFIG_DIR@/client.conf.d/_. Those files have to have the .conf
file name extension, but otherwise the file names can be chosen freely. The
files under client.conf.d are processed in alphabetical order. In case the same
option is set in multiple files, the last file to set an option overrides
earlier files. The main client.conf file is processed first, so options set in
files under client.conf.d override the main file.

The configuration file is a simple collection of variable declarations. If the
configuration file parser encounters either ; or # it ignores the rest of the
line until its end.

For the settings that take a boolean argument the values *true*, *yes*, *on* and
*1* are equivalent, resp. *false*, *no*, *off*, *0*.

# DIRECTIVES

*default-sink=*
	The default sink to connect to. If specified overwrites the setting in
	the daemon. The environment variable *$PULSE\_SINK* however takes
	precedence.

*default-source=*
	The default source to connect to. If specified overwrites the setting
	in the daemon. The environment variable *$PULSE\_SOURCE* however takes
	precedence.

*default-server=*
	The default server to connect to. The environment variable
	*$PULSE\_SERVER* takes precedence.

*autospawn=*
	Ignored. Accepted for configuration compatibility; libpulse never
	spawns a daemon.

*daemon-binary=*
	Ignored. Accepted for configuration compatibility.

*extra-arguments=*
	Ignored. Accepted for configuration compatibility.

*cookie-file=*
	Specify the path to the PulseAudio authentication cookie. Defaults to
	_~/.config/pulse/cookie_.

*enable-shm=*
	Enable data transfer via POSIX or memfd shared memory. Takes a boolean
	argument, defaults to *yes*. If set to *no*, communication with the
	server will be exclusively done through data-copy over sockets.

*enable-memfd=*
	Enable data transfer via memfd shared memory. Takes a boolean argument,
	defaults to *yes*.

*shm-size-bytes=*
	Sets the shared memory segment size for clients, in bytes. If left
	unspecified or is set to 0 it will default to some system-specific
	default, usually 64 MiB. Please note that usually there is no need to
	change this value, unless you are running an OS kernel that does not do
	memory overcommit.

*auto-connect-localhost=*
	Automatically try to connect to localhost via IP. Enabling this is a
	potential security hole since connections are only authenticated
	one-way and a rogue server might hence fool a client into sending it
	its private (e.g. VoIP call) data. This was enabled by default on
	PulseAudio version 0.9.21 and older. Defaults to *no*.

*auto-connect-display=*
	Automatically try to connect to the host X11's $DISPLAY variable is set
	to. The same security issues apply as to *auto-connect-localhost=*.
	Defaults to *no*.

# AUTHORS

The PulseAudio Developers <@PACKAGE_BUGREPORT@>; PulseAudio is available from
@PACKAGE_URL@

# SEE ALSO

*pactl*(1)
