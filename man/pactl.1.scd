pactl(1)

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

*pactl* - Control a running PulseAudio sound server

# SYNOPSIS

pactl [_options_] _COMMAND_ [_ARGS..._]++
pactl *--help*++
pactl *--version*

# DESCRIPTION

_pactl_ can be used to issue control commands to the PulseAudio sound server.

# OPTIONS

*-h | --help*
	Show help.

*--version*
	Show version information.

*-s | --server*_=SERVER_
	Choose the server to connect to.

*-f | --format*_=FORMAT_
	Choose output format, available options are "text" or "json".

*-n | --client-name*_=NAME_
	Specify the client name _pactl_ shall pass to the server when
	connecting.

# COMMANDS

When supplied as arguments to the commands below, the special names
\@DEFAULT_SINK@, \@DEFAULT_SOURCE@ and \@DEFAULT_MONITOR@ can be used to
specify the default sink, source and monitor respectively.

*stat*
	Dump a few statistics about the memory usage of the PulseAudio daemon.

*info*
	Dump some info about the PulseAudio daemon.

*list* [_short_] [_TYPE_]
	Dump all currently loaded modules, available sinks, sources, streams,
	etc. _TYPE_ must be one of: modules, sinks, sources, sink-inputs,
	source-outputs, clients, samples, cards, message-handlers. If not
	specified, all info is listed with the exception of the
	message-handlers. If short is given, output is in a tabular format, for
	easy parsing by scripts.

*exit*
	Asks the PulseAudio server to terminate.

*upload-sample* _FILENAME_ [_NAME_]
	Upload a sound from the specified audio file into the sample cache. The
	file types supported are those understood by _libsndfile_. The sample in
	the cache is named after the audio file, unless the name is explicitly
	specified.

*play-sample* _NAME_ [_SINK_]
	Play the specified sample from the sample cache. It is played on the
	default sink, unless the symbolic name or the numerical index of the
	sink to play it on is specified.

*remove-sample* _NAME_
	Remove the specified sample from the sample cache.

*load-module* _NAME_ [_ARGUMENTS..._]
	Load the specified module with the specified arguments into the running
	sound server. Prints the numeric index of the module just loaded to
	STDOUT. You can use it to unload the module later.

*unload-module* _ID|NAME_
	Unload the module instance identified by the specified numeric index or
	unload all modules by the specified name.

*move-sink-input* _ID_ _SINK_
	Move the specified playback stream (identified by its numerical index)
	to the specified sink (identified by its symbolic name or numerical
	index).

*move-source-output* _ID_ _SOURCE_
	Move the specified recording stream (identified by its numerical index)
	to the specified source (identified by its symbolic name or numerical
	index).

*suspend-sink* _SINK_ _true|false_
	Suspend or resume the specified sink (which may be specified either by
	its symbolic name or numerical index), depending whether true (suspend)
	or false (resume) is passed as last argument. Suspending a sink will
	pause all playback. Depending on the module implementing the sink this
	might have the effect that the underlying device is closed, making it
	available for other applications to use. The exact behaviour depends on
	the module.

*suspend-source* _SOURCE_ _true|false_
	Suspend or resume the specified source (which may be specified either by
	its symbolic name or numerical index), depending whether true (suspend)
	or false (resume) is passed as last argument. Suspending a source will
	pause all capturing. Depending on the module implementing the source
	this might have the effect that the underlying device is closed, making
	it available for other applications to use. The exact behaviour depends
	on the module.

*set-card-profile* _CARD_ _PROFILE_
	Set the specified card (identified by its symbolic name or numerical
	index) to the specified profile (identified by its symbolic name).

*get-default-sink*
	Returns the symbolic name of the default sink.

*set-default-sink* _SINK_
	Make the specified sink (identified by its symbolic name or numerical
	index) the default sink. Use the special name \@NONE@ to unset the user
	defined default sink. This will make pulseaudio return to the default
	sink selection based on sink priority.

*set-sink-port* _SINK_ _PORT_
	Set the specified sink (identified by its symbolic name or numerical
	index) to the specified port (identified by its symbolic name).

*get-default-source*
	Returns the symbolic name of the default source.

*set-default-source* _SOURCE_
	Make the specified source (identified by its symbolic name or numerical
	index) the default source. Use the special name \@NONE@ to unset the
	user defined default source. This will make pulseaudio return to the
	default source selection based on source priority.

*set-source-port* _SOURCE_ _PORT_
	Set the specified source (identified by its symbolic name or numerical
	index) to the specified port (identified by its symbolic name).

*set-port-latency-offset* _CARD_ _PORT_ _OFFSET_
	Set a latency offset to a specified port (identified by its symbolic
	name) that belongs to a card (identified by its symbolic name or
	numerical index). _OFFSET_ is a number which represents the latency
	offset in microseconds

*get-sink-volume* _SINK_
	Get the volume of the specified sink (identified by its symbolic name or
	numerical index) displayed in the same format as the *info* command.

*set-sink-volume* _SINK_ _VOLUME [VOLUME...]_
	Set the volume of the specified sink (identified by its symbolic name or
	numerical index). _VOLUME_ can be specified as an integer (e.g. 2000,
	16384), a linear factor (e.g. 0.4, 1.100), a percentage (e.g. 10%, 100%)
	or a decibel value (e.g. 0dB, 20dB). If the volume specification start
	with a + or - the volume adjustment will be relative to the current sink
	volume. A single volume value affects all channels; if multiple volume
	values are given their number has to match the sink's number of
	channels.

*get-source-volume* _SOURCE_
	Get the volume of the specified source (identified by its symbolic name
	or numerical index) displayed in the same format as the *info* command.

*set-source-volume* _SOURCE_ _VOLUME [VOLUME...]_
	Set the volume of the specified source (identified by its symbolic name
	or numerical index). _VOLUME_ can be specified as an integer (e.g. 2000,
	16384), a linear factor (e.g. 0.4, 1.100), a percentage (e.g. 10%, 100%)
	or a decibel value (e.g. 0dB, 20dB). If the volume specification start
	with a + or - the volume adjustment will be relative to the current
	source volume. A single volume value affects all channels; if multiple
	volume values are given their number has to match the source's number of
	channels.

*set-sink-input-volume* _INPUT_ _VOLUME [VOLUME...]_
	Set the volume of the specified sink input (identified by its numerical
	index). _VOLUME_ can be specified as an integer (e.g. 2000, 16384), a
	linear factor (e.g. 0.4, 1.100), a percentage (e.g. 10%, 100%) or a
	decibel value (e.g. 0dB, 20dB). If the volume specification start with a
	+ or - the volume adjustment will be relative to the current sink input
	volume. A single volume value affects all channels; if multiple volume
	values are given their number has to match the sink input's number of
	channels.

*set-source-output-volume* _OUTPUT_ _VOLUME [VOLUME...]_
	Set the volume of the specified source output (identified by its
	numerical index). _VOLUME_ can be specified as an integer (e.g. 2000,
	16384), a linear factor (e.g. 0.4, 1.100), a percentage (e.g. 10%, 100%)
	or a decibel value (e.g. 0dB, 20dB). If the volume specification start
	with a + or - the volume adjustment will be relative to the current
	source output volume. A single volume value affects all channels; if
	multiple volume values are given their number has to match the source
	output's number of channels.

*get-sink-mute* _SINK_
	Get the mute status of the specified sink (identified by its symbolic
	name or numerical index).

*set-sink-mute* _SINK_ _1|0|toggle_
	Set the mute status of the specified sink (identified by its symbolic
	name or numerical index).

*get-source-mute* _SOURCE_
	Get the mute status of the specified source (identified by its symbolic
	name or numerical index).

*set-source-mute* _SOURCE_ _1|0|toggle_
	Set the mute status of the specified source (identified by its symbolic
	name or numerical index).

*set-sink-input-mute* _INPUT_ _1|0|toggle_
	Set the mute status of the specified sink input (identified by its
	numerical index).

*set-source-output-mute* _OUTPUT_ _1|0|toggle_
	Set the mute status of the specified source output (identified by its
	numerical index).

*set-sink-formats* _SINK_ _FORMATS_
	Set the supported formats of the specified sink (identified by its
	numerical index) if supported by the sink. _FORMATS_ is specified as a
	semi-colon (;) separated list of formats in the form 'encoding[,
	key1=value1, key2=value2,...]' (for example, AC3 at 32000, 44100 and
	48000 Hz would be specified as 'ac3-iec61937, format.rate = "[ 32000,
	44100, 48000]"'). See
	https://www.freedesktop.org/wiki/Software/PulseAudio/Documentation/User/SupportedAudioFormats/
	for possible encodings.

*send-message* _RECIPIENT_ _MESSAGE_ _MESSAGE\_PARAMETERS_
	Send a message to the specified recipient object. If applicable an
	additional string containing message parameters can be specified. A
	string is returned as a response to the message. For available messages
	see
	https://cgit.freedesktop.org/pulseaudio/pulseaudio/tree/doc/messaging\_api.txt.

*subscribe*
	Subscribe to events, pactl does not exit by itself, but keeps waiting
	for new events.

# AUTHORS

The PulseAudio Developers <@PACKAGE_BUGREPORT@>; PulseAudio is available from
@PACKAGE_URL@

# SEE ALSO

*pacat*(1), *pulse-client.conf*(5)
