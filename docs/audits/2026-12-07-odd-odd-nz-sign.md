# Odd-odd N = Z binding sign: a mirror-asymmetric placement and a T-channel ladder (2026-12-07)

**Issue:** #12717 · **Preregistration:** [`PREREGISTRATION.md`](../../computations/probes/odd_odd_nz_sign/PREREGISTRATION.md) (own commit 841c1e1b0, before any statistic) · **Probe:** `odd_odd_nz_sign_probe.py` → `out.txt`, `odd-odd-nz-sign.witness.json` · Scope (a): diagnostic, nothing wired, no scored row moves. Exact `Fraction` arithmetic for the SU(4) part; mpmath 30 dps for the model rows; AME2020 is the comparison side only. Follows PR 12670 (P4 failed) and PR 12707.

## Literature
Wigner, Phys. Rev. 51 (1937) 106 (supermultiplets, Casimir C = P(P+4) + P′(P′+2) + P″²). Van Isacker, Warner, Brenner, PRL 74 (1995) 4607 (ground-state labels; the odd-odd N = Z ground state is in (1,0,0), the 6 of SU(4) = (S=0,T=1) ⊕ (S=1,T=0), so it is SU(4)-degenerate with its T = 1 analogue; this explains the large δV_np at N = Z). Satuła, Dean, Gary, Mizutori, Nazarewicz, PLB 407 (1997) 103 (Wigner energy). Corpus: `NucleonSU4Characters.lean` (`casimir4x`, `pairClass_even_in_t`), `2026-12-07-kostant-killing-symmetry-shape.md` (T² scale = ladder ε_F).

## Two structural sources
1. **The p/n placement is not mirror symmetric.** `binding_error_budget_probe.py` marks the first Z sites of `p_pref` as protons. For a proton-rich nuclide that gives different face/tet/hinge counts from its mirror (¹⁰C tet 0 against ¹⁰Be 3.44 MeV; ²²Mg tet 10.10 against ²²Ne 17.64). The strong cells are charge symmetric, so this is a placement artefact. It weakens the proton-rich side neighbour (Z+1, N−1) of every odd-odd N = Z centre, so the four-point Δ comes out too positive.
2. **The isospin term counts T, not the SU(4) label.** At an odd-odd N = Z centre the ground state has T = 0, and its two side neighbours have T = 1. Any term that depends on T alone therefore favours the centre, and Δ has the wrong sign for every positive coupling. Exactly: with W_T = −κ T(T+4)/A, Δ = +5κ/(2A) at every centre (P1, all 13 points, exact). The Pauli ladder's d(N−Z)²/8 is a term of that kind. In SU(4) the centre's first label is P = 1, the same as its neighbours, and W_P = −κ C/A gives Δ = −5κ/(2A) exactly: the opposite sign. The ground shapes were computed (least `casimir4x` shape containing the balanced weight) and agree with the literature table on every nuclide used (0 mismatches).

## Results (MeV; preregistered arms)
| arm | S3 N = Z (13): mean Δ | S3 miss | S1 A ≤ 40 (48) miss | S2 all (509) miss |
|---|---:|---:|---:|---:|
| AME2020 | **−1.85** | | | |
| E (PR 12670) | +3.95 | 7.01 | 2.92 | 2.29 |
| E_m (mirror) | +0.96 | 4.60 | 2.40 | 2.25 |
| LE (ladder) | +3.05 | 6.48 | 2.51 | 2.15 |
| LE_m | +0.06 | 4.02 | 1.94 | 2.09 |
| **LE_mP** (ladder counts P, not T) | **−1.74** | **3.57** | **1.87** | **2.08** |
| E_m + W_P (κ = 4ε_F/3) | −3.54 | 3.97 | 3.83 | 1.97 |

P1–P5 all held. **Verdict (preregistered rule): structural source identified; sign fixed at the ladder scale.** The mirror placement accounts for about 3.0 MeV of the 5.8 MeV S3 error in mean Δ; the T → P replacement in the ladder accounts for the remaining 1.8 MeV and brings the mean to −1.74 against −1.85, with no new scale (the step is d/2 = 4ε_F/(3A), already in the ladder). The full SU(4) Casimir term at the ladder scale over-corrects the light band (S1 miss 3.83), so the targeted replacement is the better reading.

## What is left
The scatter (S3 miss 3.57) is cell-count jitter of the FCC packing, not a sign: ¹⁴N (−10.8), ⁴⁶V (+6.0), ⁵⁰Mn (−9.8), ⁵⁴Co (+3.3) against AME −1 to −2. That belongs to the strong-volume thread. The mirror fix changes the strong part of every proton-rich row and the P-label changes the ladder row on odd-odd N = Z, so both are scored-row changes for the owner to decide; this PR wires neither.

## Status of the steps
- P1 is an exact identity (Fraction arithmetic, scale free). Lean: `QOU/Nuclear/OddOddWignerSign.lean` (core Lean over `Int`, sorry-free; `#print axioms`: propext, Classical.choice, Quot.sound) proves the stencil values for every k: SU(4) gives `4AΔ = −40κ` and a term in T gives `4AΔ = +40κ`, so for κ > 0 the signs are opposite (`signs`).
- That a nuclide's ground state lies in the least-Casimir shape is Wigner's ordering (corpus `WignerContentOrdering` proves the ordering; that ground states realise it is a Reading).
- Charge symmetry of the strong cell counts is a modelling statement, not a fit: the fix uses the mirror's own counts.
