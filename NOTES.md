# Astral Age Sprint — build notes

## The video

53 seconds, 1080x1920, H.264 + AAC, 28.4 MB. Eight shots, ~7.5 s each, slow
zoom-in, 1 s crossfades. Built by `make_video.sh` (ffmpeg only).

## The 8 stills (all original, generated with Muse's image-generation tool)

Each prompt asked for a vertical 9:16 still, 1080x1920, 1980s airbrushed
New Age fantasy art style, no text, no watermark, no logo, no real person.

1. **Traveller under nebula sky** — lone hooded traveller in a flowing
   deep-violet cloak on a chrome ridge, back to camera, gazing up at a vast
   swirling nebula sky in magenta, teal and gold, ringed planet on the horizon.
2. **Sigil portal** — giant glowing circular sigil portal of concentric chrome
   rings and neon runes floating above a mirror-like chrome plain under a
   violet starfield; tiny hooded traveller walking toward it.
3. **Crystal cavern** — giant glowing pink and aqua crystals, rainbow light
   shafts, small hooded traveller holding a glowing orb, polished black floor.
4. **Star bridge** — hooded traveller walking across a luminous bridge of light
   and stars through deep space, chrome pyramids and floating chrome rings,
   radiant golden nebula ahead.
5. **Chrome pyramid** — colossal chrome pyramid floating in a neon starfield,
   mirrored faces reflecting pink and turquoise nebulae, glowing sigil rings
   orbiting it.
6. **Spell casting** — close view, hooded traveller, face hidden in shadow,
   hands raised, glowing golden sigil of interlocking circles and stars
   between the palms, pink and cyan sparks swirling.
7. **Nebula sea** — glowing nebula sea at cosmic dawn, waves of liquid
   starlight in gold, rose and violet against a chrome shoreline, two small
   moons, tiny hooded traveller at the water's edge.
8. **Traveller returns** — the same hooded traveller stepping back through the
   glowing sigil portal onto the same chrome ridge under the same nebula sky
   as shot 1, now in warm golden dawn light. Bookend of the opening.

The traveller is the same original character in shots 1, 2, 3, 4, 6, 7 and 8:
a hooded figure in a deep-violet cloak, face always hidden in shadow.

## The soundtrack

Fully synthesized with ffmpeg in `make_video.sh`: a layered sine-tone pad
(A2 110 Hz, C#3 138.59 Hz, E3 164.81 Hz, A3 220 Hz, B3 246.94 Hz) with slow
tremolo, pink-noise shimmer through a low-pass filter, echo, and 2 s
fade-in/fade-out. No borrowed music.

## keyframes.jpg

Made from `video.mp4` with the exact commands from the competition rules
(ffprobe duration, awk sampling at (i+0.5)*D/8, ffmpeg stills at 248x441,
tile 4x2). 1004x886, 350 KB. Each sample lands mid-shot, never in a fade:
shot boundaries are at 0, 6.5, 13, 19.5, 26, 32.5, 39, 45.5 s; samples at
3.3, 9.9, 16.6, 23.2, 29.9, 36.5, 43.1, 49.7 s.
