#!/usr/bin/env bash
# Astral Age Sprint — builds video.mp4 (1080x1920, ~53 s) from 8 original stills
# and a synthesized ambient synth-pad soundtrack, then the keyframes.jpg sheet
# with the exact commands from the competition RULES.txt.
#
# Shots: 8 original images generated with Muse's image-generation tool from
# the prompts in NOTES.md (shot order below). Each shot plays ~7.5 s with a
# slow zoom and a 1 s crossfade into the next, so every keyframe sample lands
# mid-shot, never in a fade.
#
#   1 traveller under nebula sky (opening, traveller introduced)
#   2 glowing sigil portal over chrome plain
#   3 crystal cavern, traveller with glowing orb
#   4 star bridge through deep space
#   5 floating chrome pyramid with sigil rings
#   6 traveller casting a spell, golden sigil between palms
#   7 nebula sea at cosmic dawn
#   8 traveller returns through the portal (bookend of shot 1)
#
# Audio: fully synthesized with ffmpeg — layered sine-tone pad (A major add9
# voicing) with slow tremolo, low-pass warmth and echo. No borrowed music.
set -euo pipefail
cd "$(dirname "$0")"
SHOTS=shots
mkdir -p work

# 1. One 7.5 s clip per still: slow zoom-in (Ken Burns), 30 fps, 1080x1920.
i=0
for f in $(ls "$SHOTS"/*shot*.webp | sort -t- -k3 -V); do
  # order by shot number
  case "$f" in
    *shot1-*) n=1;; *shot2-*) n=2;; *shot3-*) n=3;; *shot4-*) n=4;;
    *shot5-*) n=5;; *shot6-*) n=6;; *shot7-*) n=7;; *shot8-*) n=8;;
  esac
  ffmpeg -v error -y -loop 1 -framerate 30 -i "$f" \
    -vf "scale=2160:3840,zoompan=z='1+0.10*on/225':x='iw/2-(iw/zoom/2)':y='ih/2-(ih/zoom/2)':d=225:s=1080x1920:fps=30,format=yuv420p" \
    -t 7.5 -c:v libx264 -preset medium -crf 20 "work/clip$n.mp4"
done

# 2. Chain the 8 clips with 1 s crossfades -> 8*7.5 - 7*1 = 53 s.
ffmpeg -v error -y \
  -i work/clip1.mp4 -i work/clip2.mp4 -i work/clip3.mp4 -i work/clip4.mp4 \
  -i work/clip5.mp4 -i work/clip6.mp4 -i work/clip7.mp4 -i work/clip8.mp4 \
  -filter_complex "\
[0][1]xfade=transition=fade:duration=1:offset=6.5[x1]; \
[x1][2]xfade=transition=fade:duration=1:offset=13[x2]; \
[x2][3]xfade=transition=fade:duration=1:offset=19.5[x3]; \
[x3][4]xfade=transition=fade:duration=1:offset=26[x4]; \
[x4][5]xfade=transition=fade:duration=1:offset=32.5[x5]; \
[x5][6]xfade=transition=fade:duration=1:offset=39[x6]; \
[x6][7]xfade=transition=fade:duration=1:offset=45.5,format=yuv420p[v]" \
  -map "[v]" -c:v libx264 -preset medium -crf 20 -an work/video_silent.mp4

# 3. Synthesized ambient synth pad, 53 s: A2/C#3/E3/A3/B3 chord, slow tremolo.
ffmpeg -v error -y \
  -f lavfi -i "sine=frequency=110:duration=53" \
  -f lavfi -i "sine=frequency=138.59:duration=53" \
  -f lavfi -i "sine=frequency=164.81:duration=53" \
  -f lavfi -i "sine=frequency=220:duration=53" \
  -f lavfi -i "sine=frequency=246.94:duration=53" \
  -f lavfi -i "anoisesrc=color=pink:duration=53:amplitude=0.02" \
  -filter_complex "\
[0]volume=0.30,tremolo=f=0.15:d=0.4[a]; \
[1]volume=0.22,tremolo=f=0.10:d=0.4[b]; \
[2]volume=0.22,tremolo=f=0.20:d=0.4[c]; \
[3]volume=0.16,tremolo=f=0.12:d=0.4[d]; \
[4]volume=0.12,tremolo=f=0.18:d=0.4[e]; \
[5]lowpass=f=800,volume=0.5[n]; \
[a][b][c][d][e][n]amix=inputs=6:normalize=0,lowpass=f=2400,aecho=0.8:0.7:60|120:0.25|0.18,afade=t=in:st=0:d=2,afade=t=out:st=51:d=2,volume=0.9,aresample=48000[aout]" \
  -map "[aout]" -c:a aac -b:a 128k work/pad.m4a

# 4. Mux.
ffmpeg -v error -y -i work/video_silent.mp4 -i work/pad.m4a \
  -c:v copy -c:a copy -shortest -movflags +faststart video.mp4

# 5. keyframes.jpg — EXACT commands from RULES.txt ("The task").
D=$(ffprobe -v error -show_entries format=duration -of csv=p=0 video.mp4)
for i in 0 1 2 3 4 5 6 7; do
  T=$(awk -v i=$i -v d="$D" 'BEGIN { printf "%.3f", (i + 0.5) * d / 8 }')
  ffmpeg -v error -y -ss "$T" -i video.mp4 -frames:v 1 \
    -vf "scale=248:441:force_original_aspect_ratio=decrease,pad=248:441:(ow-iw)/2:(oh-ih)/2:black" still-$i.png
done
ffmpeg -v error -y -i still-%d.png -vf "tile=4x2:padding=4:color=black" -frames:v 1 -q:v 3 keyframes.jpg

echo "--- video ---"
ffprobe -v error -show_entries stream=codec_name,width,height -show_entries format=duration,size -of default=noprint_wrappers=1 video.mp4
echo "--- keyframes ---"
ffprobe -v error -show_entries stream=width,height -of csv=p=0 keyframes.jpg
ls -l video.mp4 keyframes.jpg
