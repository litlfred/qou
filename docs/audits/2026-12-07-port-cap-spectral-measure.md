# Port cap and spectral measure: derivation attempts (2026-12-07)

Thread "Derive the port cap and spectral measure" (owner, 2026-12-07: *"lots of conditionals on mass and
binding. send sibliings to attack each"*). Targets: `ThreeStrandPortCap` and `LinearSpectralMeasure`
(`QOU/Nuclear/ProductionBindingHypotheses.lean`), rows A1 and A2 of the 2026-12-07 mass and binding
conditionals inventory. Preregistration (committed before any proof):
`computations/probes/port_cap_spectral_measure/PREREGISTRATION.md`. No measured value enters a proof; no row
is changed here.

## Literature

Fractional b-matchings (Schrijver 2003, ch. 30–31); inclusion probabilities of exchangeable random subsets
(Aldous 1985, §1); Fréchet–Hoeffding bounds (Nelsen 2006, §2.5); Hilbert series of the quadric cone and
Peter–Weyl for `O_q(SL₂)` (Stanley; Klimyk–Schmüdgen 1997, ch. 4); Haar state of `SU_q(2)` (Woronowicz 1987).

## Verdicts

| Test | Result | Lean (all sorry-free; axioms propext, choice, Quot.sound) |
|---|---|---|
| T1 mean share | **Proved.** One strand pair per bond plus saturation (`min(3,d)` pairs placed) give a bond-averaged share `min(3,d)/d`, for any placement weights | `sum_occupancy_eq` |
| T2 per-bond share | **Proved.** Adding permutation invariance of the placement, every bond gets `cap3Strand d = min(1, 3·d⁻¹)` | `card_mul_occupancy_eq`, `occupancy_eq_cap3Strand` |
| T3 edge rule | **No-go for the geometric mean.** For any nonnegative joint placement the joint occupancy is `≤ min(c_u, c_v)`; `√(c_u c_v)` is strictly above that when `c_u ≠ c_v`, so it is not a joint occupancy | `joint_le_left`, `joint_le_right`, `geomean_not_joint` |
| T4 independent ends | **Proved.** Independent placements give the product `c_u · c_v` | `joint_of_independent` |
| T5 structural count | **Holds.** 50–89 % of FCC edges have unequal caps for A ≥ 8 (table below) | probe `edge_rule_probe.py` |
| T6 spectral reduction | **Proved.** With the corpus Rayleigh product shape, the class holds iff the per-strand weight `x` equals `q⁻¹`; `ℳ₁` is injective on `[0,1)`, so no other argument gives the same pair weight | `linearSpectralMeasure_iff_step_weight`, `linearSpectralMeasure_rayleigh_iff` |
| T6b Dirac dichotomy | **Proved.** The corpus Dirac operator `𝒟 = q⁻¹∇_H + ∇_V` (`dirac_split`) fixes both candidates: one first-order step per strand gives `x = q⁻¹` and the class; one Laplacian (`𝒟²`) step gives `x = q⁻²` and the class fails for every `q > 1` | `linearSpectralMeasure_of_dirac_step`, `not_linearSpectralMeasure_of_laplacian_step` |
| T7 Haar state | **Outcome C.** The Haar moments `h((βγ)^k) = (−q)^k/[k+1]_{q²}` are not geometric for any unit `q`, so the Haar state supplies no per-generator weight; T6's premise is not derived from it | `haarMoment_not_geometric` |

Files: `QOU/Nuclear/ThreeStrandPortCapDerivation.lean`, `QOU/Nuclear/LinearSpectralMeasureReduction.lean`.

## What moved

**Port cap.** The formula `min(1, 3/d)` is no longer a free choice: it is the per-bond occupancy of a
saturated, permutation-invariant placement of three strand pairs. The conjecture reduces to three
structural premises: P1 one strand pair per bond (the CKM K₄ saturation reading; W6 is the rival), P2
saturation, P3 symmetry. P1 and P2 alone already fix the average. The class as written quantifies over every
`d : K`, which no combinatorial statement can reach; a natural-degree restatement would let these theorems
supply it (owner's call).

**Edge rule.** The same placement picture says how a bond's two ends combine: the product (independent
ends), or anything up to the minimum (coupled ends). Production's geometric mean is outside every coupling
when the caps differ. This affects the TF edge-share thread and production; it is a finding, not a change.

Edge sums on the production FCC clusters (exact rationals, edges only; not binding, not scored). The
geometric-mean sum is irrational and not computed; on every unequal edge it exceeds `min` (Lean):

| A | edges | unequal caps | Σ min | Σ product |
|---|---|---|---|---|
| 4 | 6 | 0 | 6 | 6 |
| 12 | 32 | 27 | 15.22 | 10.05 |
| 40 | 150 | 108 | 51.53 | 24.42 |
| 100 | 426 | 290 | 128.98 | 54.19 |
| 238 | 1123 | 647 | 319.20 | 116.56 |

(Decimal renderings of the exact sums the probe prints.) ⁴He is the same under every rule (K₄ saturation).
The `min` rule is the largest edge rule any joint placement allows.

**Spectral measure.** The conjecture is now exactly one scalar premise: one strand step weighs `q⁻¹`. The
corpus Dirac operator supplies `q⁻¹` per first-order step and `q⁻²` per Laplacian step (pointer from the
mass-tower thread: `DiracHorizontalVerticalWeights.dirac_split`, used with ρ = q⁻¹ in
`FilteredLocality.observation_mass`), so the open question is only whether a strand applies `𝒟` or `𝒟²`.
Note the Rayleigh current is a second-order quantity (I², stiffness), which leans toward `𝒟²`; that is a
reading, not a proof. The Haar state does not supply the weight. Further routes: (i) the KMS reading of the Rayleigh loop-current twist
`D(u)` at `u = q` (a mode with `k` steps carries `u^{−k}`), (ii) the tension with `conj:coulomb-cell-fibre-steps`
(two meridian steps per unknot would give `q⁻²`), already recorded in the 2026-12-04 conjecture tests. The
large-`k` ratio of the Haar moments is `−q⁻¹` per `ζ = βγ` (two generators) in the Woronowicz convention; which
of the corpus's `q` conventions that matches is not settled here, so it is recorded only.

## Restatement (owner card, 2026-12-07 07:46Z)

Owner chose *"PR plus restate the port-cap class"*. `ThreeStrandPortCap` now quantifies over natural
degrees (`share : ℕ → K`). The premise class `SymmetricSaturatedStrandPlacement` (P1–P3, no instance) gives it
by `threeStrandPortCap_of_placement`; `cap3Strand_placement` shows the premises are satisfiable (the uniform
placement, weight `1/C(d, min(3,d))` per set). The conjecture block `conj:three-strand-port-cap` now states the
derivation and keeps the geometric-mean clause as the part not derived. Rows stay Conditional.

## Finishing the derivations (owner, 2026-12-07 07:55Z: *"finish derivations. prove"*)

| Step | Result | Lean |
|---|---|---|
| P1 one pair per bond | **Derived** from the proved 6-port `(3,3)` density web plus the `K₄` saturation reading of ⁴He: `3p = 6` forces `p = 2`, three pairs per nucleon; W6 excluded | `bond_uses_one_pair` |
| P2 saturation | **Derived** from energy minimisation (owner ruling 2026-11-22) with a bond-independent pair energy `−c < 0`: ground states are exactly the `min(3,d)`-sets | `groundState_iff` |
| P3 symmetry | **Derived**: a weight depending on the placement only through its energy is permutation invariant | `permInvariant_of_card`, `groundStatePlacement_permInvariant` |
| Port cap | Every normalised energy-only ground-state weight gives each bond `cap3Strand d` | `groundState_occupancy_eq_cap3Strand` |
| Spectral argument | **Derived.** Dirac observation law `XᵏY ↦ ħ_q q⁻ᵏ` (`FilteredLocality.observation_mass`): mode weights have ratio exactly `q⁻¹` | `diracModeWeight_succ`, `dirac_spectral_trunc` |
| Spectral prefactor | **No-go as stated.** The Dirac law gives `ħ_q q⁻¹ ℳ₁(q⁻¹)`, and `ħ_q·(q ℳ₁) = q²·(ħ_q q⁻¹ ℳ₁)`; with `I₀² = m_e` the class fails for every `q > 1` | `production_eq_dirac_mul`, `not_linearSpectralMeasure_of_dirac_law` |

Port cap: what remains assumed is the K₄ saturation reading of ⁴He, a bond-independent pair energy, and a
weight that depends only on energy (all corpus readings, no numbers). Spectral measure: the argument is
settled; the factor `q²/ħ_q` between production and the Dirac law (12.43 at q₀ = 1.10998, comparison only) must
come from the unit `I₀²`, which no corpus result fixes. Reading the production pair weight under the Dirac law
with `I₀² = m_e` would lower every binding by that factor; not wired, not chosen.

## Corpus units (owner card 2026-12-07 08:00Z: record the no-go, keep the row)

`linearSpectralMeasure_dirac_unit_iff`: under the Dirac law with unit `I₀² = m_e·c` the class holds iff
`c(q − 1) = q³`. `dirac_law_fails_for_corpus_units`: it fails for each corpus unit, for every `q > 1`.
Production over the Dirac-law pair weight, at q₀ = 1.10998 (comparison only):

| unit `I₀²` | ratio, closed form | at q₀ |
|---|---|---|
| `m_e` | `q²/ħ_q` | 12.43 |
| backup `E₀ = m_e/(q(q−1))` | `q⁴` | 1.518 |
| ruled `U-1 = m_e/f` | `q⁵(q+1)/(q⁴+1)` | 1.412 |

What survives regardless: every ratio between nuclei, `B(A)/B(2)`, is independent of `I₀²` and of the
spectral factor (`spectral_current_rerouting_binding`, item 2). Only the overall scale is unsupported.

## Coordination

The mass-tower thread owns R̂_k / E_Z vs a trace; P3 (a trace on bond labels is permutation invariant) is the
point where the two meet. The TF edge-share thread owns the edge share; T3–T5 go to it.
