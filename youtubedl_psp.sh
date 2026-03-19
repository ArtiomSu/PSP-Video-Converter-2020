#!/bin/bash

yt-dlp -f bestvideo+bestaudio ${YT_DLP_EXTRA_ARGS} --remote-components ejs:github --postprocessor-args VideoConvertor+ffmpeg:'-flags +bitexact -vcodec libx264 -profile:v baseline -level 3.0 -crf 18 -filter:v zscale=filter=lanczos:primaries=smpte170m:transfer=smpte170m:matrix=smpte170m:out_range=input:size=480x272,format=pix_fmts=yuv420p  -preset slow -acodec aac -b:a 192k -ar 48000 -strict -2 -f mp4' --recode-video mp4 "${1}"

ffmpeg -y -hide_banner -loglevel warning -i "$(yt-dlp --get-thumbnail "${1}")" -f image2 -vframes 1 -vf "scale=160:120:force_original_aspect_ratio=decrease,pad=160:120:(ow-iw)/2:(oh-ih)/2" "$(yt-dlp --get-filename "${1}" | rev | cut -d"." -f2- | rev).THM"
