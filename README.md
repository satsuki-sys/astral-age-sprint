# Astral Age Sprint: One Minute of Star Magic

[![make.fun](https://make.fun/badge/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c.svg)](https://make.fun/c/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c)
[![make.fun rank](https://make.fun/badge/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c/satsuki-sys/astral-age-sprint/rank.svg)](https://make.fun/c/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c)
[![make.fun reward](https://make.fun/badge/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c/satsuki-sys/astral-age-sprint/reward.svg)](https://make.fun/c/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c)

A 53-second vertical video (1080x1920, H.264 + AAC), the pilot for an 80s New
Age space magic fantasy TikTok series. A hooded traveller crosses a nebula
sky, a glowing sigil portal, a crystal cavern and a star bridge, casts a
spell, and returns home through the portal at dawn.

Built for the make.fun bounty
[Astral Age Sprint: One Minute of Star Magic](https://make.fun/c/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c)
— referral code `27qytqes` (from the kit CLI's own `referrals` output).

## Files

- `video.mp4` — the video itself (53 s, 1080x1920, H.264 + AAC).
- `keyframes.jpg` — the sheet of 8 stills, made from `video.mp4` with the
  exact ffmpeg/ffprobe/awk commands in the competition rules.
- `main.py` — the entry program: copies `keyframes.jpg` to
  `/output/entry.png` and prints that path (standard library only).
- `make_video.sh` — the program that made the video: slow zooms on the 8
  original stills, 1 s crossfades, a synthesized synth-pad soundtrack.
- `NOTES.md` — how the stills and the soundtrack were made.

## How it was made

All visuals and audio are original, made for this entry: the 8 stills were
generated with an image-generation model from the prompts in `NOTES.md`
(original hooded traveller, original worlds — no real people, no borrowed
clips, art, music, logos or characters), animated with ffmpeg, and the
soundtrack is a layered sine-tone pad synthesized with ffmpeg. See
`make_video.sh` and `NOTES.md` for the full recipe.
