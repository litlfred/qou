import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.LinearAlgebra.Matrix.Trace
import QOU.Core.SpectatorEnergyMap

set_option autoImplicit false

/-!
# The ε → energy map from spectator invariance

Thread "Derive the n–p cell's E0 and ε→MeV map", 2026-11-21. Pre-registration:
`computations/probes/qbeta_energy_map/PREREGISTRATION.md`. Audit:
`docs/audits/2026-11-21-qbeta-energy-map-spectator.md`.

## The premise

**Spectator invariance (S).** An energy *difference* is unchanged when both states are multiplied
by one common positive factor: `Φ(λx) − Φ(λy) = Φ(x) − Φ(y)` for `λ, x, y > 0`. In the corpus a
common factor arises from the shared lepton factor (owner ruling 2026-11-21, "not one-sided
yet"), from an idle strand, and from the choice of global normalisation `[2]³`.

## What is proved

1. `log_spectatorInvariant`: every `c·log + d` satisfies S.
2. `eq_log_of_spectatorInvariant`: **S plus continuity on `(0, ∞)` forces `Φ = c·log + d`.**
   (Cauchy's equation for `t ↦ Φ(eᵗ) − Φ(1)`.)
3. `linear_not_spectatorInvariant`: the linear map `x ↦ c·x`, `c ≠ 0`, fails S.
4. `log_cell`: with the two weight-space traces equal to one value `t > 0` (the content of
   `NucleonWeightSpaceTraces.trace_word_eq`), K-weights `q^{±1}` and any normalisation `D > 0`,
   the log map gives `Φ(ε_n) − Φ(ε_p) = −2c·log q`. The word, its trace and `D` drop out.
   `log_cell_pos_iff`: the neutron side is the higher one iff `c < 0` (for `q > 1`).
5. `shared_factor_cancels` / `linear_shared_factor`: a common factor `f` leaves an S-map's cell
   unchanged and multiplies the linear cell by `f`.
6. E₀ (in units of `m_e`, `e0 q = 1/(q(q−1))`): `tower_ratio` (`E₀^full/E₀ = q²/(2q−1)`) and
   `log_cell_bounds`: for every `q > 1`, `2/q² < 2·e0(q)·log q < 2/q`;
   `log_cell_tower_lt_two`: with the tower-summed `E₀`, the log cell is `< 2·m_e` for every
   `q > 1`.

## What is NOT claimed

* That S is true. It is a premise, stated in the pre-registration.
* Any scale. S fixes the *form* of the map, never `c`. Which multiple of `E₀` is `|c|` is open.
* Which reading (`Q_β` or `m_n − m_p`) the cell is. No measured value appears in this file.

The algebra (`SpectatorInvariant`, `epsP`, `epsN`, `trace_kron`, `spectator_of_additive`, …) is in
`QOU.Core.SpectatorEnergyMap`, over an ordered commutative ring.

## Readings retired to the cut layer (per-theorem strangler, batch 7)

Seven real-parameter readings were retired to the Recycle Bin (fsh-guts,
`retired-lean/transcendental-per-theorem`). Their content lives on as follows.
* `log_spectatorInvariant` (`c·log + d` satisfies S), `common_factor_log_cell` (a common factor
  `T` drops out of the log cell), `grouplike_weight` (`log(qⁱqʲ) = log qⁱ + log qʲ`) and
  `cell_eq_eigen_gap` (`log(q·q) = 2 log q`) are each the additivity of the logarithm on a
  product. On cuts that is one statement: `QOU.Core.LogCutMulPos.logCut_mulPos` (and
  `logComp_mul_agree` for polynomial arguments), at any located real argument.
* `routeT_cell` (the cell is `2·e0·log q` under `E = −k_BT_q·log ε`) and `routeD_cell` (the cell is
  `2` in dictionary units) are `log_cell` at `c = −e0 q` and `c = −1/log q`. Likewise
  `routeD_converted_eq_routeT` is `dictionary_unit` multiplied by `2`.

Archimedean step: T1 eq_log_of_spectatorInvariant

Archimedean step: T3 `eq_log_of_spectatorInvariant`. The remaining 9 statement(s) of this file are one per module in the `SpectatorEnergyMap/` chain; import `QOU.Transcendental.Nuclear.SpectatorEnergyMap.Qd2IsPartition` for all of them.

-/

namespace QOU.QBeta.SpectatorEnergyMap

open Real

/-- **Spectator invariance plus continuity forces the logarithm.** -/
theorem eq_log_of_spectatorInvariant (Φ : ℝ → ℝ) (hS : SpectatorInvariant Φ)
    (hc : ContinuousOn Φ (Set.Ioi 0)) :
    ∃ c d : ℝ, ∀ x : ℝ, 0 < x → Φ x = c * Real.log x + d := by
  -- `g t = Φ(eᵗ) − Φ 1` is additive and continuous.
  let g : ℝ →+ ℝ :=
    { toFun := fun t => Φ (Real.exp t) - Φ 1
      map_zero' := by simp
      map_add' := by
        intro s t
        have h := hS (Real.exp s) (Real.exp t) 1 (Real.exp_pos s) (Real.exp_pos t) one_pos
        rw [mul_one] at h
        simp only [Real.exp_add]
        linarith }
  have hg : Continuous g := by
    show Continuous fun t => Φ (Real.exp t) - Φ 1
    refine Continuous.sub ?_ continuous_const
    exact hc.comp_continuous Real.continuous_exp (fun t => Real.exp_pos t)
  let L := g.toRealLinearMap hg
  refine ⟨g 1, Φ 1, fun x hx => ?_⟩
  have hL : g (Real.log x) = Real.log x * g 1 := by
    have := L.map_smul (Real.log x) (1 : ℝ)
    simpa [L, smul_eq_mul] using this
  have hgx : g (Real.log x) = Φ x - Φ 1 := by
    show Φ (Real.exp (Real.log x)) - Φ 1 = Φ x - Φ 1
    rw [Real.exp_log hx]
  linarith [hL, hgx]

/-! ## The ruled cell under a logarithmic map -/

/-- `E₀ / m_e = 1/(q(q−1))` (`energy-scale-planck`). -/
noncomputable def e0 (q : ℝ) : ℝ := 1 / (q * (q - 1))

/-- `E₀^full / m_e = E₀/m_e / (1 − ℏ_q²)`, `ℏ_q = 1 − q⁻¹` (`qbeta_e0.tower_summed`). -/
noncomputable def e0Tower (q : ℝ) : ℝ := e0 q / (1 - (1 - q⁻¹) ^ 2)

/-- **The tower factor is `q²/(2q − 1)`.** -/
theorem tower_ratio (q : ℝ) (hq : 1 < q) : e0Tower q = e0 q * (q ^ 2 / (2 * q - 1)) := by
  unfold e0Tower
  have h1 : (2 * q - 1) ≠ 0 := by linarith
  have h0 : q ≠ 0 := by linarith
  have hT : 1 - (1 - q⁻¹) ^ 2 = (2 * q - 1) / q ^ 2 := by field_simp; ring
  rw [hT]
  field_simp

/-- **Route T: the thermal energy `m_e·c_q²·ℏ_q` is exactly `E₀`.** -/
theorem kT_eq_e0 (q : ℝ) (hq : 1 < q) : (1 / (q - 1)) ^ 2 * ((q - 1) / q) = e0 q := by
  unfold e0
  have h1 : q - 1 ≠ 0 := by linarith
  have h0 : q ≠ 0 := by linarith
  field_simp


end QOU.QBeta.SpectatorEnergyMap
