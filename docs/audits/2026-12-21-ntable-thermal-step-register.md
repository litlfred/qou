# N-table attacks, 2026-12-21: the `q²` gaps are thermal steps (N43 b, N44, N5/N32/N34 deck)

Owner 2026-12-21 18:29Z (QOU project, thread "Close N-table gaps with Reeb/Wick results"), verbatim: *"Prove all you can, merge.  Launch sibling/inform main to Attack other N table gaps with this."* Input: the Bohr-radius results of PR #16848 (`QOU.Observations.CoulombReebReturn`, `QOU.Observations.AetherQuadraticExtension`, the open Prop `CoulombScaleGap`). Count unchanged (14). No row text changes in this pass; row changes wait for the owner's card.

Lean: `QOU/PreTranscription/T2ThermalStepRegister.lean`, ring-first, no `sorry`, no fraction. It imports only Mathlib, so it does not wait on #16848.

## The one fact used

On Reeb weight `−n` the thermal step `σ_q = φ_{q⁻²}` of `def:reeb-thermal-circle` multiplies by `q^{2n}` (`QOU.Core.ReebStepReadings.thermalStep_weight_neg_one`, `thermalStep_iterate`, from #16848; this file keeps to the scalar identities so it stays T2). #16848 showed the Coulomb round trip's bar (Wick) return is one thermal step of its Reeb return (`ᾱ = q²α`). So any two readings in the register that differ by `q^{2n}` are `n` thermal steps apart, and the choice between them is the same Reeb-versus-Wick bit, provided the element read has Reeb weight `−n`.

## Ranking

| rank | row | gap the results touch | result | verdict |
|---|---|---|---|---|
| 1 | N43 (b) | raw `q⁻²(q−1)` vs kinetic `q−1` radial normalisation; the row already says they "differ by `q⁻²`, never by 2" | kinetic = `q²`·raw (`n43_kinetic_eq_thermal_raw`); raw = first step down the tower `q⁻¹ − q⁻²` = `q⁻¹ħ_q` (`n43_raw_eq_down_step`); kinetic = forward step `Δ₊ = qħ_q`; at `q > 1`, raw < `ħ_q` < kinetic (`n43_raw_lt_planck_lt_kinetic`); on a weight `−1` radial coupling the kinetic reading is the thermal step of the raw (`thermalStep_weight_neg_one`, #16848) | **narrowed**: clause (b) is the Coulomb Reeb-vs-Wick bit, not an independent bit. The Reeb return (no `q²`) gives raw, which is what N50's `D_Thomas = (q−1)/(4q²)` already uses. Premise left: the radial `l·s` coupling has Reeb weight `−1`. Clauses (c), (d) untouched. |
| 2 | N44 | split of the closing factor between tetrahedral and octahedral cells | open lone-edge share `z₂` = `q²`·closed bulk share `τ(e)` (`n44_open_eq_thermal_closed`): the crossover is exactly one thermal step, `q⁻² = s⁻⁴` with `s = q^{1/2}`. In the aether ring `ℤ[s, s⁻¹]` (= `k_s` over `k = ℤ[δ]`, the ring where #16848 puts `α_EM`) any factor of a unit is `±s^m` (`n44_aether_factor_monomial`); positive, strictly lowering factors closing with `s⁻⁴` are one half-step `s̄` each (`n44_aether_split_forced`) | **narrowed**: the 2026-12-19 hypothesis "whole half-twists per cell" becomes "cell factors lie in the aether ring", the same ring as `α`. The free number is fixed under that premise; whether the premise is a choice is the owner's call. |
| 3 | N5 / N32 / N34 | the deck (mirror) reading of the Markov parameter | `z_N = q^{2N} z̄_N` (`markov_deck_thermal`): Jones parameter (`N = 2`) is two thermal steps, colour (`N = 3`) three | **reformulation**: no row narrows; it names the deck as `N` thermal steps. |
| — | N64/N65 | Yukawa decay `G_n = G_0 q⁻ⁿ` | increments are the down-tower steps of #16848 (`down_step_sub_planck`), sub-Planck for `n ≥ 1` | **no effect** on the premise (no zero-spacing limit). |
| — | N12, N20, N26, N28, N47, N63, N66 | — | no `q²` pair or Coulomb round trip in the open part | **not touched**. |

## What this does not do

- It does not retire a row. N43 keeps (c) and (d); N44 keeps the premise that cell factors are aether-ring elements.
- It does not close `CoulombScaleGap` (#16848 item 4); that thread owns it.
- The Reeb-weight assignments (`−1` for the Coulomb exchange and the radial coupling) are premises, as in #16848.

## Update after #16848's colour probe (`RESULTS-colour.md`, 2026-12-21)

- The colour twists need a cube root of `q` (`θ_3 = q^{8/3}`, `θ_8/(θ_3θ_3̄) = q^{2/3}`), so they live in an extension of the vacuum ring larger than `k_s`. The rival N44 splits of 2026-12-19 (`third_twist_rivals`, factors `q^{-1/3}`, `q^{-2/3}`) are exactly cell factors in that colour extension. So the N44 premise "cell factors lie in the aether ring" (`n44_aether_split_forced`) reads: **the cell factors carry no colour twist.** Nucleons are colour singlets and the singlet twist is `1`, which is the case for it; turning that reading into a proof needs the cell factor written as a ribbon datum of the isospin object `V` alone, where every twist is a whole power of `s`. Not proved here.
- Open premises of #16848, and the rows they would touch: the Coulomb exchange carried by the chart coordinate `Z` (Reeb weight `−1`) is also the premise of the N43 (b) thermal-step reading if the radial `l·s` coupling is the Coulomb gradient, so N43 (b) and the Coulomb item (4) share one premise. The quantum-torus weights and `tr(e₋) = 1` touch no open row.
- Bar-parity column of the forces table: strong and residual nuclear are untested there; N44's cell factors are residual-nuclear data, so testing that column would test the premise above.

## Literature

- Thermal step as the modular automorphism of the Haar state on `O(SU_q(2))`, scaling weight `n` by `q^{∓2n}`: Woronowicz, *Comm. Math. Phys.* 111 (1987) 613–665; Klimyk–Schmüdgen, *Quantum Groups and Their Representations* (1997) §4.3.
- Markov parameter `z_N = q^N/[N]_q` and its mirror: Jones, *Ann. Math.* 126 (1987) 335–388.
- Units of a Laurent polynomial ring over a domain are unit monomials: Mathlib `LaurentPolynomial.isUnit_iff`.

## Checks

See the PR body.
