# Layer spacing and the radius law: four conjectures, scored band by band (bean qou-8d6i)

Scope (a), diagnostic. Nothing Derived, nothing rebaselined. Preregistration: `computations/probes/spacing_radius_law/PREREGISTRATION.md`
(written after a diagnostic and says so). Probe, output, result: `computations/probes/spacing_radius_law/`. Lean: `QOU/Nuclear/LayerSpacingConjectures.lean`
(sorry-free; axioms propext, Classical.choice, Quot.sound; checked lean-direct). Builds on PR 12567 (`FoldLevelLadder.lean`).

## Literature first
Held in the library (PR 12541): Danielewicz-Lee 2009 (a_A(A) = a_V/(1 + k A^(-1/3)), rising and saturating), Lattimer-Prakash, Myers-Swiatecki (surface-symmetry).
Missing: Wigner, Bethe-Bacher, Nolen-Schiffer, Fetter-Walecka. The surface-degenerate form below has the same shape as the Danielewicz-Lee form with the
surface share 3/(L+2) (proved, `layerSize_mul`) in place of k A^(-1/3); it carries no k.

## What was built
* `fold_level_spacing.py`: continuous layer index L(A) (3A = 2L(L+1)(L+2); L(closure n) = n) and four coefficient families a(A) (ladder spacing d = 8a/A):
  R radius law (flat a_kin), F(w) fixed spacing a = (L+2)w/12, M(w) radius bulk + fixed w, S outer layer degenerate a = a_inf(1 - 3/(L+2)).
* Lean classes (no instance): `FixedSpacingLaw`, `MixedSpacingLaw`, `SurfaceDegenerateLaw` (+ `FermiGasSpacing` from PR 12567); theorems `fixed_coeff`, `mixed_coeff`, `radius_coeff`,
  `surface_coeff`, `fixed_coeff_strictMono`, `fixed_meets_radius_at_two` (fixed and radius law coincide exactly at the n = 2 closure A = 16 iff 4 w = c).
* Production hook: `build_fcc_shell_layers` in `tetrahedral_3d_simplicial_binding.py` returns the layer the `layers=True` ordering discards. Placement is unchanged (test `tests/test_fold_layers.py`), no number moves.

## Results (2542 binding rows, 1009 composite beta- Q rows, same sets and frame as `pauli_ladder_conditional.py`; R reproduces 11.17 % and 69.2 %)
| family | binding mean | Q median | binding by band A2-16 / 17-56 / 57-150 / 151+ | Q median by band |
|---|---|---|---|---|
| no ladder (production) | 6.11 | 129.5 | 17.6 / 11.5 / 6.7 / 3.2 | 72.7 / 80.4 / 118.5 / 320.3 |
| R radius law a_kin = 11.67 | 11.17 | 69.2 | 53.0 / 16.2 / 10.3 / 8.0 | 27.0 / 26.5 / 58.9 / 206.9 |
| F(E0 [3]_q = 12.74) | **8.74** | **53.0** | 22.3 / 12.9 / 8.8 / 6.6 | 41.0 / 47.0 / 46.4 / 113.9 |
| F(a_kin = 11.67) | 8.51 | 58.2 | 21.6 / 12.8 / 8.6 / 6.3 | 43.3 / 49.9 / 50.3 / 102.2 |
| F(E0 = 4.19) | 6.93 | 99.2 | 18.7 / 11.9 / 7.4 / 4.3 | 62.1 / 69.2 / 90.4 / 211.9 |
| F(eps_F = 35.02) | 13.96 | 205.1 | 44.4 / 17.1 / 12.5 / 12.6 | 28.6 / 36.6 / 170.3 / 734.7 |
| M(w), any listed w | 12.2 to 19.5 | 107 to 405 | worse than R | worse than R |
| S(a_inf = a_kin) | 8.30 | 61.1 | 17.2 / 12.7 / 8.6 / 6.1 | 53.4 / 52.0 / 51.1 / 106.6 |
| S(a_inf = eps_F) | 13.14 | 199.2 | worse than R at 151+ | 25.9 / 31.2 / 167.5 / 675.7 |

## Preregistered predictions: what failed
* **P1 failed** (F(eps_F) lowers A >= 57 error): it raises it in every band against production and against R at A >= 57 (12.5 against 10.3). The diagnostic a* (chain-quadratic fit, 15 to 29 MeV at A >= 57) suggested a large coefficient, but the scored error wants a small one: the diagnostic and the scored quantity are different things and I took the wrong one as a guide.
* **P2 failed** (smaller w do nothing): F(E0 [3]_q) and F(a_kin) are the best families scored.
* **P4 failed** (F(eps_F) improves Q): Q median 205 % against R's 69 %.
* **P5 held** (M between R and F): M is worse than both, because adding a fixed part to a flat bulk makes the coefficient larger.
* **P3 partly held**: F(eps_F) sits in the middle of the decoy grid (100/200), so it has no special standing.

## What improved, and how much of it is shape
F(E0 [3]_q) beats R in every band for binding and for Q (binding mean 11.17 to 8.74; Q median 69.2 to 53.0; Q mean 383 to 213; A 151+ Q median 207 to 114). **But the shape null removes most of it**:
a FLAT coefficient from the 200-value decoy grid does better still on Q (best flat a = 9.16 MeV gives Q median 43.4 against 53.0), and 16 of 200 flat decoys beat F(E0 [3]_q) on Q, 75 of 200 on binding.
The gain over R is therefore mostly that R's a_kin = 11.67 is larger than the scored optimum (about 9), not that a rising spacing is right. The spacing form (L+2 growth) adds no measurable advantage over a flat coefficient at the same overall size.
No ladder at all gives the best binding mean (6.11): every ladder trades binding mean for Q accuracy.

## Verdict per conjecture
* Fixed spacing F(w): a conditional with an exact structure result (A d grows like A^(1/3); meets the radius law at A = 16 iff 4w = c). Scored better than R for w = E0 [3]_q and a_kin; indistinguishable from a flat coefficient. Candidate for a Conditional row, NOT evidence for the form.
* Mixed M: negative (worse than R for every listed w). Reported, not wired.
* Surface-degenerate S: with a_inf = a_kin it is as good as F (8.30; Q 61.1) and has the right qualitative shape (rises, saturates), but a_inf is not derived. Not wired.
* Radius law R: the production Conditional row; this scoring ranks it below F(E0 [3]_q) and F(a_kin).
* Selection hazard: w = E0 [3]_q was one of four candidates fixed before scoring; F(a_kin) scores within 0.2 points of binding mean and 5 points of Q median, so the data do not choose between them.

## Backups tried (user: also try the other options)
Mixed forms, the surface-degenerate form, four w values and the decoy grids (w and flat a) are all in `spacing-radius-law.result.json`. Not tried: phase-q Casimir, Danielewicz-Lee form with fitted k (would be a fit).

## Not claimed
No derivation of w. No claim that the isospin curvature rise with A is explained: the flat decoy matches the gain. ACCURACY.md and the scorecard are not changed by this document.

## Attempt to derive omega (owner, 2026-12-06 21:22Z): negative, scope (a)
Literature first: the harmonic-oscillator shell gap hbar omega = 41 A^(-1/3) MeV (Bohr-Mottelson, held as the oscillator closures in `2026-12-04-tetra-fold-magic-shell.md`, Cook's FCC model) IS the radius law; a fixed omega is the opposite reading, an Einstein (lattice-cage) oscillator with a bond-fixed stiffness. Missing from the library: Wigner, Bethe-Bacher, Nolen-Schiffer, Fetter-Walecka.
1. **E0 [3]_q cannot be tied to the radius law.** E0 [3]_q depends on (m_e, q0) only; the radius-law constant c = 4 eps_F depends on (m_pi, m_N, lambda_pi). The corpus holds m_pi independent of (m_e, q0) (CAL-3), so no identity in the corpus relates the two, and the matching condition 4 w = c at A = 16 fails by the factor E0 [3]_q / eps_F = 0.364. Fixed-omega and radius-law are different data, not one datum read twice.
2. **Einstein-oscillator estimate.** omega = hbar sqrt(U1 / (m_N lambda^2)) with the ruled bond unit U1 = m_e/f = 4.500 MeV and the two ranges declared in advance (`omega_candidates.py`): lambda = lambda_pi-bar gives omega = 9.66 MeV (binding mean 8.08 %, Q median 70.6 %, i.e. R's Q); lambda = lambda_pi-bar/2 gives 19.33 MeV (10.24 %, 60.6 %). Neither equals E0 [3]_q = 12.74. The form V'' = U/lambda^2 is a stipulation (a pure exponential has no minimum; the repulsive partner is the open item of bean qou-mbfv), so this is a dimensional estimate, not a derivation.
3. Conclusion: omega is not derived. No Lean class is added for it. Three candidate values (9.66, 12.74, 19.33) score between 8.1 and 10.2 % binding and 53 to 71 % Q; the data do not choose, and the flat-decoy result still stands.

## Eigenline / Cartan reading of the spacing (2026-12-06, owner: "Explore that connection")

Source of the lead: hidden U(1) audit sections 21 and 28 (PR 12401): the four eigenlines of the 2-dimensional H_3(q) block have cross-ratio -[3]_q.

- **Proved (Lean, any commutative ring, standard axioms, 0 sorry):** `QOU/Nuclear/LayerSpacingCrossRatio.lean`. `braid_relation`: the block (sigma1 = diag(q, -q^-1), sigma2 with the projector on (c, s), c [2]_q = 1) satisfies the braid relation. `eigenline_cross_ratio`: with slopes 0, infinity, t, u, t u = -1 and t^2 = [2]^2 - 1, the cross-ratio is -[3]_q.
- **Negative 1 (layer index):** the angle is forced by the braid relation for any two adjacent generators in any representation, so the cross-ratio is -[3]_q in every layer. No layer index enters; the A-dependence is only the fold index L(A). So the reading can at most supply the constant w of the fixed-spacing instance, never the shape. The shape null (a flat coefficient does as well) is untouched.
- **Negative 2 (unit):** `computations/probes/spacing_radius_law/cross_ratio_scales_probe.py` scores w = X [3]_q for the three weak-sector units already in the corpus. X = E0: binding mean 8.74 %, Q median 53.0 %, 75 and 16 of 200 flat decoys better. X = U1 = m_e/f: 8.95 %, 49.1 %, 78 and 12 of 200. X = m_e: 6.40 %, 117.8 % (the ladder just shrinks; 110 flat decoys beat it on Q). The unit is not selected by the data, and the choice of X was not scored to pick one.
- **Not done:** the six icosahedral axes (A5 side) were not tested here; the section 21 match needs q^2 a primitive 10th root of unity and fails at the pin.
- Status: Conditional reading only; no row changes; the earlier negative omega derivation stands.
