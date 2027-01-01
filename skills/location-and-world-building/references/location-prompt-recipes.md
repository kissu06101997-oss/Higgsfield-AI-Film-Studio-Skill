# Location Prompt Recipes

## 1. Pipeline A — Classic Cinema Location Prompt (`Soul Cinema`)
*(2,000–5,000 char photographic specification)*
```text
Create a 2.39:1 cinematic interior photograph of [space, architecture, primary anchor object].
Shot at a 3/4 angle to show depth across the room. Camera at chest height, [X] metres back from [main feature], level horizon, [21mm / 24mm / 35mm] full-frame-equivalent lens at f/5.6, deep focus from nearest foreground slab to far walls.
Lighting: [one hard shaft of late-afternoon sun / warm practical tungsten lamp] enters from [direction], raking across [anchor/floor]; shadowed corners fall to near black with detail still readable; [exterior/aperture] is two stops brighter and hazy with dust.
Materials: [honed basalt, weathered oak, scuffed paint, thin layer of dust/sand, lived-in wear].
No people, no banners, no text, no distracting props on the floor.
35mm film negative look, fine grain, soft highlight roll-off.
```

## 2. Pipeline B — Step 1: Gray Clay Layout (`Seedream 5.5`, `4K`, `4384x1872`)
```text
Use Seedream 5.5 at 4K (2.35:1, 4384x1872). Give me 20 options.
Untextured grey clay 3D model render of a film location.
Composition: 3/4 angle showing clear spatial depth and prominent anchors ([e.g., abandoned multi-tier stage/truck on the left, sculptural spire installation on the right]).
The location: [world & setting description, e.g., an abandoned rave stage standing alone in a mostly empty flat desert in a sunny post-apocalyptic world].
Clear directional sunlight casting crisp shadows across the grey clay ground. No textures, no color, no people.
File into Locations/Clay.
```

## 3. Pipeline B — Step 2: Material Swatches (`Soul 2`)
```text
Use Soul 2. Generate 8 isolated material and texture close-up swatch photographs for this location:
1. [Ground surface, e.g., wind-rippled desert sand]
2. [Primary structure, e.g., corrugated rusted metal panels with faded paint]
3. [Detail surface, e.g., sun-bleached concrete with peeling rave graffiti]
4. [Hardware/accents, e.g., tangled heavy power cables and weathered speaker mesh]
...
Natural outdoor daylight, 35mm film texture, no people, straight-on material study.
File into Locations/Swatches.
```

## 4. Pipeline B — Step 3: Gray Clay + Swatches Composite (`Seedream 5.5`, `4K`)
```text
Use Seedream 5.5 at 4K (4384x1872).
Image 1 is a grey clay model of a film location. Images 2 to 9 are material swatches.
Turn Image 1 into a real photograph of the real place, keeping exactly the same layout, the same camera angle and framing, the same shapes, sizes, and positions of everything in Image 1.
Apply realistic weathering: accumulated dust on horizontal ledges, rust streaks on metal joints, and motivated sunlight matching Image 1's shadow direction. 35mm cinematic still, no people.
File into Locations/Final.
```

## 5. Mandatory 8-Second Location Consistency Video Test (`480p` draft)
```text
Use [HappyWan Prime / Seedance 2.5] at 480p, 8 seconds, 4 takes.
Reference @char_ref and @loc_ref.
Shot 1 (0–3.5s): Close-up, 50mm lens, 3/4 angle on @char_ref looking out across @loc_ref.
Shot 2 (3.5–8s): Medium shot, 35mm lens, side-on angle as @char_ref walks steadily past [Anchor Object] in @loc_ref.
Audio: Natural wind and footsteps only, no dialogue, no music.
File into Scenes/Tests.
```
