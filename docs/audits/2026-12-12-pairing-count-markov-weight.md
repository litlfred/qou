# Pairing count: is dim_q(27) the Markov weight of the pair closure? (qou-r6r0, #12121)

Follow-up to `2026-12-05-pairing-scale-from-strand-network.md` (Addenda 4, 11). Preregistration `computations/probes/pairing_strand_scale/PREREGISTRATION_COUNT.md` (3 trials, committed before running); probe `count_probe.py`, witness `count.witness.json`. Reading, scope (a); nothing wired.

## Literature (comparison only, not verified from text here)
Reshetikhin–Turaev: the quantum trace of the identity on V is dim_q V. Jones/Ocneanu: Markov weights on H_2(q). No source maps H_2(q) Markov weights to sl3 channel shares.

## Result (q₀ = 1.1099785827513808; y_(1,1) = 0.24730, y_(2) = 0.75270)
| trial | value | target | relative difference | within 2 % |
|---|---|---|---|---|
| M1 dim_q(27)/dim_q(8)² | 0.43091 | y_(2) / y_(1,1) | 42.8 % / 74.2 % | no |
| M2 dim_q(27)/(dim_q(1)+dim_q(8)+dim_q(27)) | 0.76058 | y_(2) | 1.05 % | yes |
| M3 symmetric-part complement | 0.23942 | y_(1,1) | 3.18 % | no |
M3 = 1 − M2 (same absolute gap 0.0079, different relative difference), so M2 and M3 are two views of one comparison. M2 lands within 2 %, as flagged in the preregistration; at three trials with a 2 % window the chance of one such match is not negligible, and no map between the H_2(q) weights and the sl3 channels is derived. **Not a derivation of the count.**

## What this does and does not settle
The count in G·A = dim_q(27)·ε remains the hypothesis carried by the Lean class `PairClosure27`. A normalised Markov weight cannot itself equal an unnormalised count (0.25 vs 29.4): the only route is a share-of-channels identity, and the single near-match (1.05 %) is unexplained. A derived map (e.g. Schur–Weyl duality between the H_2(q) shapes (2), (1,1) and the symmetric/antisymmetric parts of V⊗V) would be required before any Conditional row. Unit ε and the A-shape stay open.

## Schur–Weyl map (preregistration 13, 3 trials; `PREREGISTRATION_SW.md`, `sw_probe.py`, `sw.witness.json`)
Literature (comparison only, not verified from text): Jimbo 1986 q-Schur–Weyl duality; Wenzl 1988; Jones. H_2(q) acts on V⊗V through Schur–Weyl only for the fundamental V, so the test is on the fundamental, not the octet.
Disclosure: the preregistration was written and the ratios evaluated in one shell command before commit; the predicted outcome (all fail) was written first and was wrong for S3.
| trial | value | target | relative difference |
|---|---|---|---|
| S1 sl₃: dim_q(S²V)/dim_q(V)² | 0.67145 | y_(2) = 0.75270 | 10.8 % (no) |
| S2 sl₃: dim_q(Λ²V)/dim_q(V)² | 0.32855 | y_(1,1) = 0.24730 | 32.9 % (no) |
| S3 sl₂: dim_q(S²V)/dim_q(V)² | 0.752702113252 | y_(2) | 0 at working precision (exact) |
S3 is an identity, not a coincidence: [3]/[2]² = 1 − q²/(q²+1)² because [2]² = [3] + 1. The H₂ Markov weights at z_D are exactly the sl₂ Plancherel (quantum-dimension) shares of V⊗V. This explains the 1.05 % near-match of the previous section as an approximation of an sl₂ identity by an sl₃ share, and means the weight lives on the **isospin** doublet (sl₂), where the like pair (I = 1) is S²(doublet) with count dim_q = [3] = 3.0437 and share y_(2). The flavour count dim_q(27) = 29.43 is a different object (ratio dim_q(27)/[3] = 9.669, no recognised meaning). So the corpus pair closure supplies the weight y_(2) via isospin; the count 29.43 is not obtained from it. The count in G·A = dim_q(27)·ε stays an unsupported hypothesis (Lean class `PairClosure27`), and the unit ε and A-shape stay open. Reading, scope (a); nothing wired.
