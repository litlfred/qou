# Farey layering at c = 6 (bean qou-brfy, default reading; scope (a))

Reading chosen: extend the 2026-09-06 two-bridge layering probe (`../two_bridge_layered_nz_probe.py`) from c = 4, 5 to c = 6 (word length c-3 = 3). I could not read the bean, so "H4" in its title is not interpreted beyond this; if it means Hecke H4 or a four-tetrahedron layering this is the wrong object. Not preregistered before the first run; the expectation I held was that the length-3 words would give the c = 6 two-bridge knots 6_1, 6_2, 6_3.

Driver `run_c6.py N` runs the existing `two_bridge_search` over all words of length N in {R, L}, unchanged, no reference volume supplied.

## Results (outputs in `run_c6_out.txt`, `run_len2_out.txt`)
- Length 3, all 8 words (6 tetrahedra, 729 fold candidates each): RRR, RLL, LRR, LLL give 0 geometric candidates. RRL, RLR, LLR (and LRL, see the file) give exactly one, volume 5.69302109128, the volume of 6_3. 
- 6_1 (volume 3.16396) and 6_2 (volume 4.40083) do not appear at length 3. So the rule "word length c-3" with this single-letter alphabet reaches 6_3 only at c = 6; 6_1 and 6_2 are not obtained.
- Length 2 sanity run (partly finished, RR and RL only): RL gives 2.82812208833, the 5_2 volume, as in the 2026-09-06 audit; RR gives only census manifolds that are not 5_2.
- Length 4 was not run (each 4-letter word needs a long geometric search).

## Checks added 2026-12-19 17:5x (coordinator asked for a cited reference and shape identification)
- Reference volumes from SnapPy (pip `snappy`, census names): 6_1 3.16396322888, 6_2 4.40083251612, 6_3 5.6930210913, 5_2 2.8281220883, 4_1 2.0298832128. They match the values quoted above, and the layered RRL volume 5.69302109128 agrees with SnapPy's 6_3 to the digits SnapPy prints (10).
- Shapes of the layered 6_3 (RRL, six tetrahedra, three shapes each twice): 0.10838+0.81889i, 0.5+1.37764i, 0.89162+0.81889i. Each has a degree-6 minimal polynomial over Q (PSLQ at 50 digits, residual < 1e-35; that run used PSLQ and is not committed because the non-exact gate flags it).
- SnapPy's 6_3 uses a different triangulation (also 6 tetrahedra, different shapes), so shapes differ, but its shapes lie in the layered shape field: `field_iso_6_3.py` checks exactly (sympy, integers) that snap(s(z)) = 0 mod probe(z), with s a polynomial in z; both polynomials are irreducible of degree 6, so the fields are equal. That is a field identification, not an isometry proof (the volume match to 10 digits plus equal trace-field-sized shape field is the evidence).
- The statement "the shapes are roots of these polynomials" rests on the uncommitted PSLQ run, not on the committed script.

## What this does and does not show
No Lean. No cusp-shape or H1 comparison for 6_3 (volume and shape field only). The pre-check statement above that reference volumes were from memory is superseded by the SnapPy values.
Open: why 6_1 and 6_2 are missing (the word-length rule may fail for them, or they need a different alphabet or a longer word), and the identification of the 6_3 shapes.
