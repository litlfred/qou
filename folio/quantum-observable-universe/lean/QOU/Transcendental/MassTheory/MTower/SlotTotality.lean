import QOU.Transcendental.MassTheory.MTower.NamedChoiceAttackN18N25Real

/-!
# QOU.Transcendental.MassTheory.MTower.SlotTotality

**N20 and N25 as one totality principle** (mass-tower named choices, 2026-12-07).

The slot has two binary choices left in the colour–fidelity chart:

* the statistic (N20): exclusion, slot factor `1 + x q^{−(2m+1)}`, or boson, factor
  `1 − x q^{−(2m+1)}` (the boson functional is `−h Σ ln(1 − x q^{−(2m+1)})`);
* the orientation (N25): the fugacity is the fidelity `x = 1/R̂ = ω̂(W)²/ω̂(E_Z(W)†E_Z(W))`, or its
  inverse `R̂`.

`MassTotality s o` is the principle *the mass formula is defined at every admissible parameter
value*, in its two directions:

* `fugacity`: every slot factor is nonzero at every fugacity `x ≥ 0` and every `q > 1` (no pole of
  the slot product on the half-line of fugacities);
* `core`: on the production Borromean core `(σ₀σ₁⁻¹)³` at colour `1`, the chart argument exists at
  every `q > 1`.

`totality_iff`: `MassTotality s o ↔ s = exclusion ∧ o = fidelity`. So the one principle singles out
the production cell among the four (statistic, orientation) cells. Exclusion passes the fugacity
direction because its factors are `≥ 1`. Boson fails it at `x = q`, `m = 0`. The fidelity
orientation passes the core direction because `ω̂(E_Z†E_Z) > 0` for every `q > 0`
(`energyNum_pos`). The inverse fails at the real zero of the Markov numerator in `(1, 2)`
(`exists_omegaNum_zero`).

`MassTotality` is a principle, stated as a class with no instance: it is the named choice. The file
proves only what it selects. The sign bit (N24 times the orientation sign, the stretch ruling) is
not part of it. No measured value. `ℝ` only because the core numerators are those of
`NamedChoiceAttackN18N25Real`, which imports the archimedean slot.
-/

set_option autoImplicit false

namespace QOU.MTower.SlotTotality

open QOU.MTower.NamedChoiceAttack

/-- The slot statistic (N20). -/
inductive Statistic
  | exclusion
  | boson
  deriving DecidableEq

/-- The orientation of the fugacity (N25). -/
inductive Orientation
  | fidelity
  | inverse
  deriving DecidableEq

/-- The slot factor of level `m` at fugacity `x`. -/
noncomputable def slotFactor : Statistic → ℝ → ℝ → ℕ → ℝ
  | .exclusion, q, x, m => 1 + x * (q ^ (2 * m + 1))⁻¹
  | .boson, q, x, m => 1 - x * (q ^ (2 * m + 1))⁻¹

/-- Totality in the fugacity: no slot factor vanishes on `x ≥ 0`, for any `q > 1`. -/
def FugacityTotal (s : Statistic) : Prop :=
  ∀ q : ℝ, 1 < q → ∀ x : ℝ, 0 ≤ x → ∀ m : ℕ, slotFactor s q x m ≠ 0

/-- Totality in `q` on the Borromean core: the chart argument exists at every `q > 1`. -/
def CoreTotal : Orientation → Prop
  | .fidelity => ∀ q : ℝ, 1 < q → ∃ x : ℝ, x * energyNum q = omegaNum q ^ 2
  | .inverse => ∀ q : ℝ, 1 < q → ∃ R : ℝ, energyNum q = R * omegaNum q ^ 2

/-- **The totality principle.** The mass formula is defined at every fugacity `x ≥ 0` and every
`q > 1`. A hypothesis only (no instance): this is the named choice that replaces N20 and N25. -/
class MassTotality (s : Statistic) (o : Orientation) : Prop where
  fugacity : FugacityTotal s
  core : CoreTotal o

theorem fugacityTotal_exclusion : FugacityTotal .exclusion := by
  intro q hq x hx m
  have : 0 ≤ x * (q ^ (2 * m + 1))⁻¹ := by
    have : 0 < q := by linarith
    positivity
  simp only [slotFactor]
  linarith

theorem not_fugacityTotal_boson : ¬ FugacityTotal .boson := by
  intro h
  have hq : (1 : ℝ) < 2 := by norm_num
  apply h 2 hq 2 (by norm_num) 0
  simp [slotFactor]

theorem coreTotal_fidelity : CoreTotal .fidelity := by
  intro q hq
  refine ⟨omegaNum q ^ 2 / energyNum q, ?_⟩
  have := energyNum_pos (by linarith : 0 < q)
  field_simp

theorem not_coreTotal_inverse : ¬ CoreTotal .inverse := by
  intro h
  obtain ⟨q, hq, hno, -⟩ := fidelity_ratio_undefined_x_defined
  exact hno (h q hq)

/-- **The principle selects the production cell**: exclusion statistic, fidelity orientation. -/
theorem totality_iff (s : Statistic) (o : Orientation) :
    MassTotality s o ↔ s = .exclusion ∧ o = .fidelity := by
  constructor
  · rintro ⟨hf, hc⟩
    refine ⟨?_, ?_⟩
    · cases s
      · rfl
      · exact absurd hf not_fugacityTotal_boson
    · cases o
      · rfl
      · exact absurd hc not_coreTotal_inverse
  · rintro ⟨rfl, rfl⟩
    exact ⟨fugacityTotal_exclusion, coreTotal_fidelity⟩

/-- Each direction is needed: dropping the fugacity direction readmits boson, dropping the core
direction readmits the inverse orientation. -/
theorem directions_independent :
    FugacityTotal .exclusion ∧ CoreTotal .fidelity ∧
      (CoreTotal .fidelity ∧ ¬ FugacityTotal .boson) ∧
      (FugacityTotal .exclusion ∧ ¬ CoreTotal .inverse) :=
  ⟨fugacityTotal_exclusion, coreTotal_fidelity, ⟨coreTotal_fidelity, not_fugacityTotal_boson⟩,
    ⟨fugacityTotal_exclusion, not_coreTotal_inverse⟩⟩

end QOU.MTower.SlotTotality
