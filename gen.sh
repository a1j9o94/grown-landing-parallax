#!/bin/bash
cd /tmp/gp; export GEMINI_API_KEY=$(cat /home/sandbox/.vault/gemini-api-key-88774d/password)
P="node scripts/layer_pipeline.mjs"
S(){ [[ " $ONLY " == *" $1 "* ]] || return 0
 [ -f work/s$1_scene_raw.png ] || $P generate --background opaque --size 4K --ratio 16:9 --prompt "$2 Photorealistic, eye-level, 16:9, no text, no people, no logos." --out work/s$1_scene_raw.png
 [ -f assets/layers/s$1-scene-3840.webp ] || $P export-base --src work/s$1_scene_raw.png --out assets/layers/s$1-scene-3840.webp
}
L(){ [[ " $ONLY " == *" $1 "* ]] || return 0
 [ -f work/s$1_$2_raw.png ] || $P generate --background transparent --size 4K --ratio 16:9 --prompt "$3 Same camera angle, lighting and scale as the reference scene. Isolated element on transparent background, bleeding off the stated edges. No text, no logos." --ref work/s$1_scene_raw.png --out work/s$1_$2_raw.png
 [ -f assets/layers/s$1-$2-3840.webp ] || $P clean-rgba --src work/s$1_$2_raw.png --bleed 12,16,14 --out assets/layers/s$1-$2-3840.webp
}
S 1 "(done)"
L 1 mid "A rustic wooden serving board with a small bowl of red-orange spice and a few torn herb sprigs, bled off the bottom-left corner."
L 1 near "Out-of-focus sprigs of green oregano and thyme and the rim of a wine glass framing the right edge."
S 2 "Warm kitchen counter with a cast iron skillet of Cajun shrimp and peppers, deep red tiles and warm wood, a tall calm uncluttered wall area on the left third for headline text, skillet on the right."
L 2 mid "A dark red enamel Dutch oven and wooden spoon bled off the bottom-right edge."
L 2 near "Hanging dried red chili peppers and garlic braid framing the top-left corner."
S 3 "Chicago backyard patio at dusk with a charcoal grill, grilled corn and halved limes on a table, orange sunset light, calm open sky and fence area on the right third for headline text."
L 3 mid "A wooden board with grilled street corn and lime halves bled off the bottom-left edge."
L 3 near "Blurred leaves of a potted plant and string-light bulbs framing the top-right corner."
S 4 "Close view of a single dinner plate place setting at a candlelit dinner party, one plate with roasted chicken and vegetables, a small empty dish beside it, cream linen, calm dark wall at the top for headline text."
L 4 mid "A cream linen napkin and fork bled off the bottom-left edge."
L 4 near "A blurred candle flame and brass candlestick on the right edge."
S 5 "Cozy kitchen shelves with cookbooks, ceramic jars, bowls of spices and fresh herbs, soft daylight, an uncluttered plain plaster wall area on the left half for headline text."
L 5 mid "A stack of two cookbooks with a small ceramic jar of spice bled off the bottom-right edge."
L 5 near "Blurred fresh herbs in a pot framing the left edge."
S 6 "Calm forest green pantry wall with simple open shelves holding glass jars of spices, a brass kitchen scale and a clean linen towel, soft morning light, large uncluttered green wall area in the center for headline text."
L 6 mid "A brass kitchen scale and small glass jars bled off the bottom edge."
L 6 near "Blurred fern leaf framing the top-left corner."
echo ALLDONE
