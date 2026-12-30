import Mathlib.Data.Real.Basic
import Mathlib.Tactic
import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Analysis.SpecificLimits.Basic


/-!
# QOU.aether_radial_coordinate — q governs radial/phase coordinates

Within the contact affine chart U_ξ, the substrate parameter q
governs radial and phase coordinates:
- Deep-quantum (q → ∞): Z → 0, state vertical
- Classical boundary (q → 1): Z → ∞, state horizontal

The q-Reeb flow: ℒ_ξ Z = J · ℏ_q · Z where ℏ_q = 1 - q⁻¹.

LaTeX label: `prop:aether-radial-coordinate`

## References

- [leitner2026] §1-quantum-observable-universe/substrate-radial-coordinate

**Ground ring**: `ℝ` (archimedean realisation).
Evaluates formal results at q₀ ≈ 1.1098 for comparison with
experimental data. NOT part of the formal proof chain.
See `GroundRingAnnotations.lean`.
-/

namespace QOU

/-- **Substrate radial coordinate**: the relationship between
    the substrate parameter q and the affine coordinate Z. -/
-- Ref: [leitner2026] §1
structure SubstrateRadialCoordinate where
  /-- The substrate parameter q > 1. -/
  q : ℝ
  /-- q > 1. -/
  q_gt_one : 1 < q
  /-- The affine coordinate Z = α_H / ι_ξ α. -/
  Z : ℝ
  /-- Z ≥ 0 (radial coordinate). -/
  Z_nonneg : 0 ≤ Z
  /-- The quantum Planck constant ℏ_q = 1 - q⁻¹. -/
  hbar_q : ℝ := 1 - q⁻¹
  /-- The angular momentum quantum number J. -/
  J : ℝ
  /-- The q-Reeb flow rate: ℒ_ξ Z = J · ℏ_q · Z. -/
  reeb_flow_rate : ℝ := J * hbar_q * Z

/-- ℏ_q is positive for q > 1.

    `hbar_q` is a structure field carrying the default value `1 - q⁻¹`;
    `hdef` records that the constant takes this canonical value, which is
    the definitional content `ℏ_q = 1 - q⁻¹` from the narrative. -/
-- Ref: [leitner2026] §1
theorem hbar_q_pos (src : SubstrateRadialCoordinate)
    (hdef : src.hbar_q = 1 - src.q⁻¹) :
    0 < src.hbar_q := by
  rw [hdef]
  have : src.q⁻¹ < 1 := inv_lt_one_of_one_lt₀ src.q_gt_one
  linarith

/-- In the deep-quantum limit (q → ∞), ℏ_q → 1. -/
-- Ref: [leitner2026] §1
theorem deep_quantum_limit_hbar (q : ℝ) (hq : 100 < q) :
    |1 - (1 - q⁻¹)| < 0.01 := by
  have hqpos : 0 < q := by linarith
  have hsimp : 1 - (1 - q⁻¹) = q⁻¹ := by ring
  rw [hsimp, abs_of_pos (by positivity)]
  rw [inv_lt_comm₀ hqpos (by norm_num)]
  linarith

/-- In the classical limit (q → 1), ℏ_q → 0. -/
-- Ref: [leitner2026] §1
theorem classical_limit_hbar (q : ℝ) (hq : q = 1) :
    1 - q⁻¹ = 0 := by
  simp [hq]

end QOU

/-! ## The affine coordinate of the contact chart and its two limits

`prop:aether-radial-coordinate`, formalised. On the contact affine chart a
state `[α]` with Reeb component `r = ι_ξ α ≠ 0` and horizontal part `h = α_H`
has coordinate `Z = h / r`, a point of the affine line over a normed field
`𝕜` (`ℂ` for `ℙ¹(ℂ)`). The norms and limits need the archimedean realisation
(§7c), so this section works over a normed field and, for `q`, over `ℝ`. -/

namespace QOU.AetherRadial

open Filter Topology

variable {𝕜 : Type*} [NormedField 𝕜]

/-- The affine coordinate `Z = α_H / ι_ξ α` of a state in the chart `U_ξ`. -/
def affineCoord (h r : 𝕜) : 𝕜 := h / r

/-- `Z = 0` exactly at the purely vertical state `α_H = 0` (for `ι_ξ α ≠ 0`). -/
theorem affineCoord_eq_zero_iff {h r : 𝕜} (hr : r ≠ 0) :
    affineCoord h r = 0 ↔ h = 0 := by
  simp [affineCoord, div_eq_zero_iff, hr]

/-- If the Reeb component tends to zero through nonzero values while the
horizontal part stays at norm `≥ c > 0`, then `|Z| → ∞`: the state leaves
the chart through the point at infinity. -/
theorem norm_affineCoord_tendsto_atTop {ι : Type*} {l : Filter ι} {h r : ι → 𝕜}
    {c : ℝ} (hc : 0 < c) (hh : ∀ᶠ x in l, c ≤ ‖h x‖) (hr0 : ∀ᶠ x in l, r x ≠ 0)
    (hr : Tendsto r l (𝓝 0)) :
    Tendsto (fun x => ‖affineCoord (h x) (r x)‖) l atTop := by
  have hn : Tendsto (fun x => ‖r x‖) l (𝓝[>] 0) := by
    apply tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within
    · simpa using hr.norm
    · filter_upwards [hr0] with x hx
      exact norm_pos_iff.mpr hx
  have hinv : Tendsto (fun x => c * ‖r x‖⁻¹) l atTop :=
    (tendsto_inv_nhdsGT_zero.comp hn).const_mul_atTop hc
  refine tendsto_atTop_mono' l ?_ hinv
  filter_upwards [hh, hr0] with x hx hx0
  rw [affineCoord, norm_div, div_eq_mul_inv]
  exact mul_le_mul_of_nonneg_right hx (inv_nonneg.mpr (norm_nonneg _))

/-- If the horizontal part tends to zero while the Reeb component stays at
norm `≥ c > 0`, then `Z → 0`: the state approaches the fermionic origin. -/
theorem affineCoord_tendsto_zero {ι : Type*} {l : Filter ι} {h r : ι → 𝕜}
    {c : ℝ} (hc : 0 < c) (hr : ∀ᶠ x in l, c ≤ ‖r x‖) (hh : Tendsto h l (𝓝 0)) :
    Tendsto (fun x => affineCoord (h x) (r x)) l (𝓝 0) := by
  have hlim : Tendsto (fun x => ‖h x‖ * c⁻¹) l (𝓝 0) := by
    simpa using (hh.norm).mul_const c⁻¹
  refine squeeze_zero_norm' ?_ hlim
  filter_upwards [hr] with x hx
  have hpos : 0 < ‖r x‖ := lt_of_lt_of_le hc hx
  rw [affineCoord, norm_div, div_eq_mul_inv]
  exact mul_le_mul_of_nonneg_left ((inv_le_inv₀ hpos hc).mpr hx) (norm_nonneg _)

/-- **The aether deformation parameter as the radial coordinate** (the conditional part).
Let `h q = α_H(q)` and `r q = ι_ξ α(q)` be the components of the states as
functions of the real aether deformation parameter. If, as `q → ∞`, `h → 0` while
`‖r‖ ≥ c`, and, as `q → 1` (`q ≠ 1`), `r → 0` through nonzero values while
`‖h‖ ≥ d > 0`, then `Z → 0` as `q → ∞` and `|Z| → ∞` as `q → 1`. -/
theorem aether_radial_limits {h r : ℝ → 𝕜} {c d : ℝ} (hc : 0 < c) (hd : 0 < d)
    (hh_top : Tendsto h atTop (𝓝 0)) (hr_top : ∀ᶠ q in atTop, c ≤ ‖r q‖)
    (hr_one : Tendsto r (𝓝[≠] 1) (𝓝 0)) (hr_one0 : ∀ᶠ q in 𝓝[≠] 1, r q ≠ 0)
    (hh_one : ∀ᶠ q in 𝓝[≠] 1, d ≤ ‖h q‖) :
    Tendsto (fun q => affineCoord (h q) (r q)) atTop (𝓝 0) ∧
      Tendsto (fun q => ‖affineCoord (h q) (r q)‖) (𝓝[≠] 1) atTop :=
  ⟨affineCoord_tendsto_zero hc hr_top hh_top,
    norm_affineCoord_tendsto_atTop hd hh_one hr_one0 hr_one⟩

/-- **The rotation stops at the classical boundary.** Grant the rotation law
as a hypothesis: the deformed Reeb generator acts by `𝓛_ξ Z = J(ℏ_q Z)` with
`ℏ_q = 1 − q⁻¹` and `J` a continuous real-linear map (the complex structure
on `H`). Then for every `Z` the generator tends to `0` as `q → 1`, because
`ℏ_q → 0` there. -/
theorem rotation_stops_at_classical_boundary {E : Type*} [NormedAddCommGroup E]
    [NormedSpace ℝ E] (J : E →L[ℝ] E) (gen : ℝ → E → E)
    (hlaw : ∀ q Z, gen q Z = J ((1 - q⁻¹) • Z)) (Z : E) :
    Tendsto (fun q => gen q Z) (𝓝 1) (𝓝 0) := by
  have hħ : Tendsto (fun q : ℝ => 1 - q⁻¹) (𝓝 1) (𝓝 0) := by
    have : Tendsto (fun q : ℝ => 1 - q⁻¹) (𝓝 1) (𝓝 (1 - (1 : ℝ)⁻¹)) :=
      tendsto_const_nhds.sub ((continuousAt_inv₀ one_ne_zero).tendsto)
    simpa using this
  have hs : Tendsto (fun q : ℝ => (1 - q⁻¹) • Z) (𝓝 1) (𝓝 0) := by
    simpa using hħ.smul_const Z
  have hJ : Tendsto (fun q : ℝ => J ((1 - q⁻¹) • Z)) (𝓝 1) (𝓝 0) := by
    have := (J.continuous.tendsto 0).comp hs
    rwa [map_zero] at this
  simp only [hlaw]
  exact hJ

/-- The statement in one piece: the geometric part, the two limits, and the
consequence of the rotation law. -/
theorem aether_radial_coordinate {h r : ℝ → 𝕜} {c d : ℝ} (hc : 0 < c) (hd : 0 < d)
    (hh_top : Tendsto h atTop (𝓝 0)) (hr_top : ∀ᶠ q in atTop, c ≤ ‖r q‖)
    (hr_one : Tendsto r (𝓝[≠] 1) (𝓝 0)) (hr_one0 : ∀ᶠ q in 𝓝[≠] 1, r q ≠ 0)
    (hh_one : ∀ᶠ q in 𝓝[≠] 1, d ≤ ‖h q‖)
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] (J : E →L[ℝ] E)
    (gen : ℝ → E → E) (hlaw : ∀ q Z, gen q Z = J ((1 - q⁻¹) • Z)) :
    (∀ a b : 𝕜, b ≠ 0 → (affineCoord a b = 0 ↔ a = 0)) ∧
    Tendsto (fun q => affineCoord (h q) (r q)) atTop (𝓝 0) ∧
    Tendsto (fun q => ‖affineCoord (h q) (r q)‖) (𝓝[≠] 1) atTop ∧
    (∀ Z : E, Tendsto (fun q => gen q Z) (𝓝 1) (𝓝 0)) :=
  ⟨fun _ _ hb => affineCoord_eq_zero_iff hb,
    (aether_radial_limits hc hd hh_top hr_top hr_one hr_one0 hh_one).1,
    (aether_radial_limits hc hd hh_top hr_top hr_one hr_one0 hh_one).2,
    rotation_stops_at_classical_boundary J gen hlaw⟩

end QOU.AetherRadial
