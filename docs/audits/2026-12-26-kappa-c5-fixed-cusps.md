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
