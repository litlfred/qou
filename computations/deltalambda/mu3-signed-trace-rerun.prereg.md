# Preregistration — μ₃ probes rerun on the signed cyclic Markov trace (convention D)

- Bean: `qou-8jq2`
- Owner ruling: 2026-12-22 18:07Z, "Signed cyclic, rerun under D"
- Written and committed before any of the six probes is rerun on this branch.
- Status of the probes: EXPLORATORY measurement probes. Nothing is fitted and
  nothing is wired. No paper content is edited by this rerun.

## 1. What changes

The six μ₃ probes in `computations/deltalambda/`:

| Probe | Witness |
|---|---|
| `mu3_frechet_perblock_probe.py` | `mu3-frechet-perblock.witness.json` |
| `mu3_abs_choice_robustness_probe.py` | `mu3-abs-choice-robustness.witness.json` |
| `mu3_anchor_consistency_probe.py` | `mu3-anchor-consistency.witness.json` |
| `mu3_door_budget_probe.py` | `mu3-door-budget.witness.json` |
| `mu3_target_frame_robustness_probe.py` | `mu3-target-frame-robustness.witness.json` |
| `mu3_target_robustness_audit_probe.py` | `mu3-target-robustness-audit.witness.json` |

Today the first four build the A=3 binding curvature from the
absolute-value per-block sum `g = Σ_λ y_λ |χ_λ|`. The last two compute no
trace. They take the cluster coefficient `c₃ = 0.297 MeV` (#4364) as a
literal. That literal came from `borromean_h9_magnitude_lift_probe.py`, which
used the same `|χ|` sum with float64 characters and the cached `y_λ`.

After the change:

1. **Trace object.** The canonical side is the signed cyclic Markov trace
   `tr_M(w) = Σ_{λ ⊢ 9} y_λ(q₀) χ_λ(w)`, with the bare character.
2. **Convention.** Convention D: `z = z_D = q³/(q²+1)`. The weights are
   `schur_principal_mpmath.y_lambda_at_q0_mpmath`, the convention-D weight
   helper, and `z_D` is read from `closed_form_tau_M.markov_z`. Neither is
   re-derived. Under D every λ with three or more rows has `y_λ = 0` exactly,
   so 5 of the 30 blocks at n = 9 carry weight.
3. **Production cross-check (new gate).** For every braid word a probe
   traces, the probe's own `Σ y_λ χ_λ` must equal the production trace
   `tr_m_wenzl_bridge_mpfr.tr_M_via_wenzl_bridge_mpfr(word, 9, q₀)`. That
   function uses its own character kernel and its own `y_λ` table, so the
   gate is independent. Tolerance: 1e-25 absolute, at working precision
   ≥ 40 dps.
4. **Baseline gate.** The adjacent-pair baseline moves from the `|χ|` cell to
   the signed cell of the independent producer
   `convention-systematic-audit.witness.json`
   (`proton|signed|bring_color_weighted`). The tolerance stays 1e-9 MeV.
5. **`mu3_abs_choice_robustness`** keeps both columns. The signed trace
   becomes the canonical column and `|χ|` becomes the comparison column.
6. **The two target probes** compute `c₃` live as the H₉ cabled-Borromean
   cluster `c₃ = E₀·(tr_M(intra) − tr_M(intra + Borromean))`, averaged over
   T and ³He as #4364 defines it. They use the same braid words as
   `borromean_h9_magnitude_lift_probe.py`, the signed cyclic trace and
   convention D, at the proton pin and at working precision. The literal
   0.297 stays in the witness as a labelled legacy value (`|χ|`, pre-D,
   float64).
7. **Every witness** records `trace_object: "signed cyclic tr_M"` and
   `trace_convention: "D"`, with `z_D` at the pin used.

The braid words, the q₀ pins, E₀, the AME targets and the interface
convention (`bring_color_weighted`) do not change.

## 2. Quantities recomputed

- **Δ²g and cl₃ = −E₀·Δ²g** for T and ³He, on the adjacent chain-bond pair:
  frechet, abs-choice, anchor-consistency and door-budget.
- **Per-block Fréchet geometry** (`Δ²χ_λ`, damping ratios `r_a`, `r_b`,
  `r_ab`, slack, regime tally): frechet.
- **P / N weight split, ceiling and max|χ|**: door-budget.
- **Mixed / pure-proton / pure-muon Δ²g**: anchor-consistency.
- **c₃ and every ratio built on it** (gap factor μ₃/c₃, r*, the model ratio
  ρ_grad(3) + c₃, the miss Δ): the two target probes.

## 3. Expected outcome (fixed before the run)

**A correction to the brief.** The brief says the two traces differ by about
5–8 %. That figure was measured under the excised convention C. The committed
convention-D witnesses already hold both traces on the same words, so the
signed values below are predicted from them rather than guessed. Under D the
signed trace is smaller than the `|χ|` trace by 43 % (T) and 48 % (³He):
`|abs − signed| / |abs|` = 0.4337958592 for T and 0.4848926698 for ³He,
from `mu3-abs-choice-robustness.witness.json` and
`convention-systematic-audit.witness.json`. The docstring of
`convention_systematic_audit_probe.py` says the trace-object effect is
"0.0000 %". Its own witness says 0.434, so that docstring is stale. This
rerun does not edit it.

### Predictions

The proton pin and the `bring_color_weighted` interface are used throughout.
"Matches" means agreement to 1e-18 absolute on Δ²g.

| Probe | Quantity | Old (`\|χ\|`) | Predicted (signed, D) |
|---|---|---|---|
| frechet, abs-choice, door-budget, anchor (pure proton) | Δ²g T | 0.073589402987155901854 | 0.041666624687916328323 |
| same | Δ²g ³He | 0.069581811491642747609 | 0.035842101144852218884 |
| same | cl₃ T (MeV) | −0.30804386944020143899 | −0.17441571441500325834 |
| same | cl₃ ³He (MeV) | −0.29126816612828593809 | −0.15003436741366698652 |
| anchor | Δ²g T, pure muon | 0.073589426942809622488 | 0.041666641857083155127 |
| anchor | Δ²g ³He, pure muon | 0.069581829865670338669 | 0.035842115074072454386 |
| anchor | muon-vs-proton relative shift T / ³He | 3.26e-7 / 2.64e-7 | 4.12e-7 / 3.89e-7 |
| anchor | mixed vs pure proton | 0 | 0 |
| abs-choice | `\|abs − signed\| / \|abs\|` T / ³He | 0.4337958592 / 0.4848926698 | unchanged |
| abs-choice | the same shift / \|signed\| (new canonical denominator) | — | 0.7661474511 / 0.9413429813 |
| abs-choice | blocks with raw χ_∅ < 0, T / ³He | 16 / 15 | 16 / 15 |
| door-budget | P | = Δ²g (`\|χ\|`) | = Δ²g (signed) |
| door-budget | N, blocks with y < 0, ceiling | 0, 0, 0 | 0, 0, 0 |
| door-budget | max\|χ\| over the four words T / ³He | 6.82371180… / 7.60776076… | unchanged |
| target probes | μ₃, ρ_grad(3), ρ_strong(3), spreads, condition number | — | bit-identical |

**Door verdict.** Δ²g > 0 (supermodular, door CLOSED) for both isotopes,
under every reading recomputed here. **The μ₃ conclusion is predicted to
survive.** The adjacent-pair cluster stays negative while the target μ₃ is
positive, so the pairwise route still cannot supply μ₃. Only its magnitude
moves, by about 43–48 %.

**Weights.** No λ with `y_λ < 0` exists under D (0 of 30). The escape closure
`reweight_cannot_open_door` (w ≥ 0) still applies. This depends only on the
weights, so it cannot change.

### Not predicted

These are reported as measured, either way:

- The per-block Fréchet regime tally under signed χ. The damping ratios
  `r = χ_S/χ_∅` can now be negative, so blocks may move into "amplifying"
  (outside [0, 1]). Whether any **weighted** block (y > 0) is
  Fréchet-violating is not predicted.
- The signed-D Borromean `c₃` for the target probes, including its sign,
  and so the new gap factor μ₃/c₃ and r*. No convention-D signed value of
  this quantity has been computed on main.

## 4. What would refute the expectations

- Any gate fails: the production cross-check, linearity, factorisation, the
  baseline against the signed audit cell, or the door-budget ceiling bound.
  The probe is then FAIL, and its numbers are not used.
- A recomputed signed Δ²g differs from the predicted value by more than
  1e-18. The prediction is then FAIL. That would mean the committed audit
  cell and the probes disagree about the same object.
- Δ²g ≤ 0 for either isotope under the signed trace. The door verdict would
  flip, and **the μ₃ conclusion would not survive**.
- Any μ₃-side quantity of the target probes changes. That would be a defect:
  those quantities have no trace dependence.

## 5. Fixed inputs

- q₀ (proton): `q_parameter.Q_MP` / `Q_50_DIGIT_STR`. q₀ (muon, anchor probe
  only): `qou_substrate.witness._q0_value_for_anchor("muon")`.
- `E₀ = m_e / (q₀(q₀ − 1))`, with `m_e` from `codata_constants.M_E_MEV`.
- Braid words: `mass_at_3A_proper.atom_braid_word_3A(Z, N,
  include_inter=True)` (default `bring_color_weighted`). Borromean:
  `borromean_h9_magnitude_lift_probe.borromean_inter_word()`.
- Characters: `pyhecke_native.chi_q_atomic_all_partitions_mpfr` (per block).
  Production cross-check: `tr_M_via_wenzl_bridge_mpfr`, which uses
  `chi_lambda_all_partitions_mpfr`.
- AME targets and ρ_strong values in the target probes: unchanged literals and
  registry values.

## 6. Literature

- V. F. R. Jones, *Hecke algebra representations of braid groups and link
  polynomials*, Ann. Math. 126 (1987) 335–388. The Ocneanu trace on H_n(q) is
  a positive combination of irreducible characters, `tr = Σ_λ y_λ χ_λ`. The
  trace is linear in the character and involves no absolute value.
- H. Wenzl, *Hecke algebras of type A_n and subfactors*, Invent. Math. 92
  (1988) 349–383. Closed form for the weights `y_λ` at a given Markov
  parameter.
- R. Orellana, *Weights of Markov traces on Hecke algebras*, J. reine angew.
  Math. 508 (1999) 157–178. The weights vanish beyond the Wenzl level. Under
  convention D (r = 2) that is every λ with ℓ(λ) ≥ 3, as the corpus already
  records (`wenzlLevel_conventionD`, `schurPrincipal_eq_zero_iff`).
- Corpus: `docs/coordination/trace-convention-registry.md` (convention D
  canonical); `convention_systematic_audit_probe.py` (the 2×2×2 audit whose
  signed cells this preregistration predicts from).
