# Averaging over input alignments: the count reproduces 1 (lone) and 1/2 (bulk) only as a reading, and nothing else (2026-12-05)

**Preregistration:** [`PREREGISTRATION.md`](../../computations/probes/input_alignment_averaging/PREREGISTRATION.md) (+ Addendum A, both committed before any number). **Probe/witness:** `input_alignment_probe.py`, `input-alignment.witness.json`. Exact in ℚ(q) (sympy), numerals at the proton pin, 0 fitted parameters, no measured value in any rule. Scope (a) for the candidates, (b) none. Nothing wired, no Lean, no Conditional row.

## Literature (what was consulted)
Counting channels of a tensor product by the number of ways to match strands is the Brauer / Hecke-algebra picture: bijections of 3 strands are S₃ ≅ the Hecke basis of H₃(q); an oriented cell restricts to cyclic rotations (C₃ ⊂ S₃). The q-weighted average Σ q^(2ℓ(σ))/[3]_{q²}! is the weight used by the relabelling average (PR 11852). No outside source computes the *share* of a bond; this is a corpus-internal reading. Not a six-path corpus-grep (no novelty claim). Corpus read: PR 12115/12122/12123/12127/12132/12113, nucleon-thread audit (PR 12137), PR 12136 data point.

## Geometry fixed before counting
Nucleon = 3 strands, 3 out / 3 in. Alignment = bijection of 3 input ends onto 3 partner ends. Lone edge: all of S₃ (6); edge in an oriented cell: C₃ (3); reversal doubles (12 / 6).

## Results (49 pool values)
1. **Class shares** (lone S₃ / cell C₃): even (rotations) 1/2 vs 1 uniform; q-weighted 0.48218 vs 1; connected 3-cycle 1/3 or 0.3627 (lone), 2/3 or 0.7522 (cell); identity 1/6 or 0.1195. The rotation share of the lone set is **exactly 3/6 = 1/2**, and with reversal 3/12 = 1/4 (the nucleon thread's counts, now with the set they come from). The q-weighted version is 0.4822, **not** 1/2: the braid weight breaks the clean count by 3.6 %.
2. **Addendum A, t cells around an edge** (N(t)/N(0)): R-orient gives 1, 1/2, 1/2 (uniform) and 1, 0.4822, 0.4822 (braid): **not strictly decreasing**; R-pin gives 1, 1/3, 1/6 (uniform) and 1, 0.2921, 0.1195 (braid): strictly decreasing, **too steep**. Neither rule reproduces 0.98 > 0.90 > 0.61 (scaled to t=0: levels 2 and 3 miss by far).
3. **What the count does reproduce:** R-orient gives lone = 1 and bulk = 1/2, i.e. the two endpoints of the production rule (PR 12115 uses s = 1/2 everywhere; PR 12122 shows the lone ²H edge unbudgeted is +2.4 % over AME). It gives no 0.90 and no 0.6127.
4. **Targets:** 0 hits within 5 % for z_D = 0.6127, 0.90, Q_β 0.8957, pairing ≈ 30, asymmetry ≈ 31. Integer counts 3, 6, 12, 27, 64, 216 do not reach 30/31 (27 is −10 %, 36 is +17 %).
5. **Null:** the hit list for 1/2 and 1 looks large (11 and 6 of 49) but is the same two or three distinct numbers repeated; expected random hits are 0.6 per target by value density. Distinct-value hits: 1/2, 0.4822, 0.5178 (bulk); 1 (lone). Not evidence.

## Caveat the owner should see
Two different quantities are both called "the share" and the geometry does not say which governs the budget: (i) the **class share** (fraction of allowed alignments that are rotations: 1/2 lone, 1 cell) and (ii) the **allowed-set fraction** N(t)/N(0) (1 lone, 1/2 cell). They run in opposite directions. The preregistered P1 predicted (i); the data direction (lone ≈ 1, bulk ≈ 1/2) matches (ii). Choosing (ii) because it matches is selecting against the target, so this audit does not adopt it; it is a reading, not a derivation, same status as the nucleon thread's 3/12, 6/12.

## Verdict and options
- Input-alignment averaging gives a natural count (1/2 = 3/6, 1/4 = 3/12) and the right lone/bulk endpoints under one of two readings, but **does not derive** s = 1/2, the intermediate 0.90, z_D, the pairing factor, the asymmetry scale or the Q_β factor. Scope (a).
- Open (not tried): input alignments for **different nucleon pairs** (pn vs pp/nn, 27 = 3³ channels over three colour strands) and alignment-dependent *weights* from the 6j/q-6j cell rather than counts. Tell the owner: this needs the oriented-cell geometry from the Stokes thread, not more counting.
- Recommendation (judgement): do not wire; hand the (i)/(ii) ambiguity to the bond-share thread (`BondShareIsContactCount`) as the one question the derivation must answer. Default if nothing is decided: nothing changes.
