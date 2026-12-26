# κ at the C₅-fixed cusps of Bring: residual symmetry does not fix it (Dec 26 2026)

Lean: `QOU/StandardModel/KappaResidualC5Cusps.lean`. Script:
`computations/probes/ckm_cp_sign_fixer/kappa_c5_cusps.py`. Preregistration (written before the
computation): `/mnt/project-files/flavour-conductor-seven-2026-12-18/kappa-c5-cusps-prereg.md`.
Follows `docs/audits/2026-12-19-ckm-cp-sign-fixer.md` (addenda 2–4).

## Question
Main has `sign J_CKM = sign r · sign G`, with leading factor `A = 3λμ(t_u − t_d)` set by the
`5`-content `t` of each sector's coupling, and `t` free. The one place a symmetry could fix `t`
is a point fixed by the generation `C₅`. Evaluate both sectors' couplings at a `C₅`-fixed cusp
`p_j` (tangent character `ζ^j`). Does the residual `C₅` fix `t_u − t_d` for some pair of weights?

## Results
| Step | Outcome | Where |
|---|---|---|
| Fibre character | `ζ^{−j}` on `L_k = K^k(D)^{k−1}` for every `k ≥ 1`; trivial on `M₂ = H⁰(K(D))` | `fibre_exponent_Lk`, `fibre_exponent_M2`; script |
| Allowed lines | `4|C₅` = each nontrivial character once, `5|C₅` = every character once: one allowed line per part, the charge `−j` line, the same in both sectors at every weight. `M₂` keeps only the charge-0 part of its `5`, so it has no hops at the cusp | `four_restricted_c5`, `five_restricted_c5` |
| Multiplicities | `S₂`: 4×1, 5×0. `M₂`: 4×1, 5×2. Weight 4: 4×3, 5×3. Weight 6: 4×5, 5×5. Weight 8: 4×7, 5×8. Weight 10: 4×9, 5×10 | `s4_*` (main), `weight6_*`; script |
| Evaluation rank | `deg L_k(−D) = 30k − 48 > 6` for `k ≥ 2`, so evaluation onto the cusp fibres is onto (Riemann–Roch, cited); by Frobenius each charge component is a nonzero linear form on its multiplicity space, so `t` at `p_j` is a free ratio | `deg_twisted_gt` |
| Sign | Down hops pure `4`; up hops `4 + t·5`: plaquette `+6888960` at `t = 1/4`, `0` at `t = 0`, `−1036800` at `t = −1/4` | `kappa_flips_with_five_content` |

## Table over weight pairs (up, down)
| | S₂ | M₂ | weight ≥ 4 |
|---|---|---|---|
| **S₂** | t_u = t_d = 0: J = 0, κ undefined | no down hops at the cusp | t_d free: κ undetermined |
| **M₂** | no up hops | no hops | no up hops |
| **weight ≥ 4** | t_u free: κ undetermined | no down hops | both free: κ undetermined |

## Verdict (as preregistered)
No-go. No cell fixes κ: even at the C₅-fixed cusps, κ is the sign of a free combination of
coupling coefficients. Fixing it needs a new premise: a specific modular multiplet in each
sector, which is an owner choice. No weights are adopted, and no measured sign of J or Y was
compared before the table was complete (none is compared here at all).

## Which fixed multiplet could each sector carry? (coordinator request 12:12Z)
Criteria fixed before any sign (`kappa-multiplet-criteria-prereg.md`): C1 covariance
(Y ∈ 4 ⊗ 4 = 1 + 3 + 3' + 4 + 5; spinorial A₅' multiplets cannot occur); C2 multiplets on Bring;
C3 weights and anomaly (recorded, not decisive: main assigns no weights, A₅ is perfect); C4
multiplicity one in its weight; C5 both single-step hops non-zero at the C₅-fixed cusp.

Literature (level 5): Novichkov–Penedo–Petcov–Titov 2019 (arXiv:1812.02158), Ding–King–Liu 2019
(arXiv:1903.12588), Wang–Yu–Zhou 2020 (arXiv:2010.10159), Yao–Liu–Ding 2021 (arXiv:2011.03501).
All put matter in triplets 3, 3' (or A₅' doublets) and use forms of Γ(5) on X(5): they fail C1
(generations are W = 4) and C2 (a different curve). Note also that on X(5) every multiplet at
τ = i∞ points along its T-invariant component, the same "no hops at the cusp" seen for M₂ here.

| Multiplet on Bring | C4 multiplicity | C5 at the C₅ cusp | Survives |
|---|---|---|---|
| S₂ · 4 (Bring's cubic) | 1 | hops (1, 1) | yes |
| M₂ · 4 | 1 (`m2_four_content`) | trivial fibre character, 4 has no charge-0 line: vanishes | no |
| weight 4 · 3, 3' | 1 (`weight4_three_content`, `weight4_three'_content`) | hops (0, 1): no 1 → 2 hop | no |
| weight 8, 10 · 1 | 1 (`weight8_singlet_content`, `weight10_singlet_content`) | charge 0: no hops | no |
| all others (M₂ · 3, 3', 5; weight ≥ 4 · 4, 5; weight ≥ 6 · 3, 3') | ≥ 2 | — | no (free combination) |

Pairs: the only surviving pair is (S₂ · 4, S₂ · 4), where the plaquette vanishes
(`only_surviving_pair_has_no_cp`, from main's `plaquette_zero_on_bring_clebsches`). So no pair
of fixed multiplets defines κ, and no sign was computed for any other pair. To get a κ, one of
C4 or C5 has to be relaxed: a chosen combination at weight ≥ 4, or a different evaluation
point. Either is an owner choice. No measured sign was compared.
