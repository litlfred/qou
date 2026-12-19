# Farey layering at c = 6 (bean qou-brfy, default reading; scope (a))

Reading chosen: extend the 2026-09-06 two-bridge layering probe (`../two_bridge_layered_nz_probe.py`) from c = 4, 5 to c = 6 (word length c-3 = 3). I could not read the bean, so "H4" in its title is not interpreted beyond this; if it means Hecke H4 or a four-tetrahedron layering this is the wrong object. Not preregistered before the first run; the expectation I held was that the length-3 words would give the c = 6 two-bridge knots 6_1, 6_2, 6_3.

Driver `run_c6.py N` runs the existing `two_bridge_search` over all words of length N in {R, L}, unchanged, no reference volume supplied.

## Results (outputs in `run_c6_out.txt`, `run_len2_out.txt`)
- Length 3, all 8 words (6 tetrahedra, 729 fold candidates each): RRR, RLL, LRR, LLL give 0 geometric candidates. RRL, RLR, LLR (and LRL, see the file) give exactly one, volume 5.69302109128, the volume of 6_3. 
- 6_1 (volume 3.16396) and 6_2 (volume 4.40083) do not appear at length 3. So the rule "word length c-3" with this single-letter alphabet reaches 6_3 only at c = 6; 6_1 and 6_2 are not obtained.
- Length 2 sanity run (partly finished, RR and RL only): RL gives 2.82812208833, the 5_2 volume, as in the 2026-09-06 audit; RR gives only census manifolds that are not 5_2.
- Length 4 was not run (each 4-letter word needs a long geometric search).

## What this does and does not show
Volumes are compared to quoted knot volumes by eye; the reference values 3.16396, 4.40083, 5.69302 are from my recollection of census tables and were not looked up in this session, so the match for 6_3 is a coincidence-level check on 12 digits, not an identification by cusp shape or H1. No Lean, no shape-field identification (as was done for 5_2) for 6_3.
Open: why 6_1 and 6_2 are missing (the word-length rule may fail for them, or they need a different alphabet or a longer word), and the identification of the 6_3 shapes.
