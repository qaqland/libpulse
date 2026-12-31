pacat(1)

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

*pacat* - Play back or record raw or encoded audio streams on a PulseAudio sound server

# SYNOPSIS

paplay [_options_] [_FILE_]++
parecord [_options_] [_FILE_]++
pacat [_options_] [_FILE_]++
parec [_options_] [_FILE_]++
pamon [_options_] [_FILE_]++
pacat *--help*++
pacat *--version*

# DESCRIPTION

_pacat_ is a simple tool for playing back or capturing raw or encoded audio
files on a PulseAudio sound server. It understands all audio file formats
supported by _libsndfile_.

# OPTIONS

*-h | --help*
	Show help.

*--version*
	Show version information.

*-r | --record*
	Capture audio data and write it to the specified file or to STDOUT if
	none is specified. If the tool is called under the name _parec_ this is
	the default.

*-p | --playback*
	Read audio data from the specified file or STDIN if none is specified,
	and play it back. If the tool is called under the name _pacat_ this is
	the default.

*-v | --verbose*
	Enable verbose operation. Dumps the current playback time to STDERR
	during playback/capturing.

*-s | --server*_=SERVER_
	Choose the server to connect to.

*-d | --device*_=SINKORSOURCE_
	Specify the symbolic name of the sink/source to play/record this stream
	on/from. The special names \@DEFAULT_SINK@, \@DEFAULT_SOURCE@ and
	\@DEFAULT_MONITOR@ can be used to specify the default sink, source and
	monitor respectively.

*--monitor-stream*_=INDEX_
	Record from the sink input with index INDEX.

*-n | --client-name*_=NAME_
	Specify the client name _paplay_ shall pass to the server when
	connecting.

*--stream-name*_=NAME_
	Specify the stream name _paplay_ shall pass to the server when creating
	the stream.

*--volume*_=VOLUME_
	Specify the initial playback volume to use. Choose a value between 0
	(silent) and 65536 (100% volume).

*--rate*_=SAMPLERATE_
	Capture or play back audio with the specified sample rate. Defaults to
	44100 Hz.

*--format*_=FORMAT_
	Capture or play back audio with the specified sample format. See
	https://www.freedesktop.org/wiki/Software/PulseAudio/Documentation/User/SupportedAudioFormats/
	for supported values. Defaults to s16ne.

*--channels*_=CHANNELS_
	Capture or play back audio with the specified number of channels. If
	more than two channels are used it is recommended to use the
	*--channel-map* option below. Defaults to 2.

*--channel-map*_=CHANNELMAP_
	Explicitly choose a channel map when playing back this stream. The
	argument should be a comma separated list of channel names:
	*front-left*, *front-right*, *mono*, *front-center*, *rear-left*,
	*rear-right*, *rear-center*, *lfe*, *front-left-of-center*,
	*front-right-of-center*, *side-left*, *side-right*, *top-center*,
	*top-front-center*, *top-front-left*, *top-front-right*,
	*top-rear-left*, *top-rear-right*, *top-rear-center*, or any of the 32
	auxiliary channel names *aux0* to *aux31*.

*--fix-format*
	If passed, the sample format of the stream is changed to the native
	format of the sink the stream is connected to.

*--fix-rate*
	If passed, the sampling rate of the stream is changed to the native rate
	of the sink the stream is connected to.

*--fix-channels*
	If passed, the number of channels and the channel map of the stream is
	changed to the native number of channels and the native channel map of
	the sink the stream is connected to.

*--no-remix*
	Never upmix or downmix channels.

*--no-remap*
	Never remap channels. Instead of mapping channels by their name this
	will match them solely by their index/order.

*--latency*_=BYTES_
	Explicitly configure the latency, with a time specified in bytes in the
	selected sample format. If left out the server will pick the latency,
	usually relatively high for power saving reasons. Use either this option
	or *--latency-msec*, but not both.

*--latency-msec*_=MSEC_
	Explicitly configure the latency, with a time specified in milliseconds.
	If left out the server will pick the latency, usually relatively high
	for power saving reasons. Use either this option or *--latency*, but not
	both.

*--process-time*_=BYTES_
	Explicitly configure the process time, with a time specified in bytes in
	the selected sample format. If left out the server will pick the process
	time. Use either this option or *--process-time-msec*, but not both.

*--process-time-msec*_=MSEC_
	Explicitly configure the process time, with a time specified in
	milliseconds. If left out the server will pick the process time. Use
	either this option or *--process-time*, but not both.

*--property*_=PROPERTY=VALUE_
	Attach a property to the client and stream. May be used multiple times

*--raw*
	Play/record raw audio data. This is the default if this program is
	invoked as _pacat_, _parec_ or _pamon_.

*--file-format*_[=FFORMAT]_
	Play/record encoded audio data in the file format specified. This is the
	default if this program is invoked as _paplay_ and _parecord_.

*--list-file-formats*
	List supported file formats.

# LIMITATIONS

Due to a limitation in _libsndfile_ _paplay_ currently does not always set the
correct channel mapping for playback of multichannel (i.e. surround) audio
files, even if the channel mapping information is available in the audio file.

# AUTHORS

The PulseAudio Developers <@PACKAGE_BUGREPORT@>; PulseAudio is available from
@PACKAGE_URL@

# SEE ALSO

*pactl*(1)
