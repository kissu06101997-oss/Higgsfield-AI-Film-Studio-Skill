# Character, Voice & Prop Prompt Recipes

## 1. Soul 2 Face Casting Request (20–100 options)
```text
Use Soul 2. Generate [20/100] close-up portrait options of [character description: age, heritage, hair, subtle facial imperfections, demeanor/vibe].
Close-up of face only on a neutral grey background, natural catchlight in eyes, readable iris color, realistic skin texture, no colored rim light, no 3D render look.
Context: [1–2 sentence film world/tone].
File into Characters/Faces.
```

## 2. Soul 2 Outfit Exploration Request (20–100 options)
```text
Use Soul 2. Generate [20/100] full-body outfit options on a neutral grey background (head-to-toe wardrobe focus, no distracting props).
World & vibe: [world context, e.g., post-apocalyptic desert raver / smart-casual office].
Details: [fabrics, fit, weathering, footwear, layers — or leave open for creative variety].
File into Characters/Outfits.
```

## 3. Seedream 5.5 4K 3-Panel Headless Character Sheet
```text
Use Seedream 5.5 at 4K. Build a 3-panel character sheet on a dark neutral grey background using @face_ref for the face and @outfit_ref for the wardrobe:
- Right side (~30% of sheet): 3/4 portrait close-up of the face with natural catchlight, readable iris color, subtle facial asymmetry, and real skin texture. No colored rim light, no 3D-render look.
- Left side: Full-body front view and full-body back view wearing the exact outfit from @outfit_ref, both panels cut cleanly at the neck (no head visible on full-body views).
Keep face, hair, and every piece of clothing/footwear 100% consistent.
File into Characters/Sheets.
```

## 4. Seed Audio 1.5 Voice Design (4 options from scratch)
```text
Use Seed Audio 1.5. Generate 4 unique voice options from scratch for [Character Name] — do NOT use preset voices.
Character & attitude: [e.g., calm, collected, witty desert survivor who stays dryly humorous under pressure].
Test line: "[1–2 sentences matching the character's voice and world]"
File into Characters/Voices.
```

## 5. HappyWan Prime 1080p 2-Panel Video ID (10–15s)
```text
Use HappyWan Prime at 1080p (1920x1080, 15 seconds, 4 takes).
Video character reference of [Character Name]. @image1 is their 3-panel character sheet: their face and hair come from its close-up, their outfit from its full-body front and back views; keep face, hair, and every piece of the outfit exact as shown.
Two-panel split on a neutral grey background:
- Left panel: Close-up of [Character Name] speaking naturally with subtle micro-expressions and [optional quirk]: "[Test dialogue line]". [Optional: use @audio1 voice reference.]
- Right panel: Silent full-body view of [Character Name] turning smoothly to show front, side, and back silhouette [optional: performing signature gesture]. No speech in the right panel.
File into Characters/Video_ID.
```

## 6. Prop Sheet & Prop Mechanics Video ID
```text
# Image Sheet (Seedream 5.5 4K)
Isolated multi-angle product/prop reference sheet of [prop name & materials] on a neutral grey background: 3/4 hero view, side profile, back/mechanism view, and close-up of key detail. Crisp real-world wear, motivated neutral studio lighting, no hands or people.

# Prop Mechanics Video ID (HappyWan Prime / Seedance 2.5, 480p -> 1080p)
@prop_ref on neutral grey studio background, 6 seconds. Demonstrate exact mechanical operation: [e.g., top hatch slides open, glass pearls rise and settle into brass channels]. Consistent geometry, no morphing.
```
