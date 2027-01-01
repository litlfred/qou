import QOU.MassTheory.StratifiedMass

/-!
# A coefficient of the curvature-rank mass is read off on its own stratum

Notation as in `QOU.MassTheory.StratifiedMass`: `e i` are orthogonal idempotents of an `R`-algebra,
`τ (e i)` are units, `b` is a unit, the block values of `t` are `P i = τ (e i * (b * t))`, and the
curvature-rank mass is `∑ k, α k * ∑ (d i = k), w i * L (P i)` with `L 1 = 0`.

For a stratum `k` and `c : R` there is a `t` with block values `c` on the stratum and `1` elsewhere. Its
mass is `α k * (L c * W k)`, where `W k` is the sum of the weights of the stratum. So `α k` is a mass
divided by `L c * W k`, and no other stratum enters. Every sequence of coefficients occurs.

LaTeX label: `prop:mass-tower-coefficient-stratification`

## References
- [leitner2026] mass-archimedean-realisation/mass-tower-coefficient-stratification
-/

set_option autoImplicit false

namespace QOU.MassTheory.StratifiedMass

variable {R A ι : Type*} [CommRing R] [Ring A] [Algebra R A] [Fintype ι] [DecidableEq ι]

/-- **A coefficient is read off on its own stratum, and every value occurs.** -/
-- Ref: [leitner2026] mass-archimedean-realisation/mass-tower-coefficient-stratification.md
theorem mass_tower_coefficient_stratification (e : ι → A)
    (he : ∀ i j, e i * e j = if i = j then e i else 0) (τ : A → R)
    (hs : ∀ (r : R) (a : A), τ (r • a) = r * τ a) (hτ : ∀ i, IsUnit (τ (e i)))
    (b : Aˣ) (L : R → R) (hL : L 1 = 0) (n : ℕ) (d : ι → ℕ) (c : ℕ → R) :
    ∃ t : ℕ → A,
      (∀ k i, τ (e i * (b * t k)) = if d i = k then c k else 1) ∧
      (∀ (w : ι → R) (α : ℕ → R), ∀ k < n,
        stratified L n α w d (fun i => τ (e i * (b * t k))) =
          α k * (L (c k) * ∑ i with d i = k, w i)) ∧
      ∀ w : ι → R, (∀ k < n, IsUnit (L (c k) * ∑ i with d i = k, w i)) → ∀ v : ℕ → R,
        ∃ α : ℕ → R, (∀ k < n, stratified L n α w d (fun i => τ (e i * (b * t k))) = v k) ∧
          ∀ α' : ℕ → R, (∀ k < n, stratified L n α' w d (fun i => τ (e i * (b * t k))) = v k) →
            ∀ k < n, α' k = α k := by
  choose t ht using fun k => exists_block_values e he τ hs hτ b fun i => if d i = k then c k else 1
  have key : ∀ (w : ι → R) (α : ℕ → R), ∀ k < n,
      stratified L n α w d (fun i => τ (e i * (b * t k))) =
        α k * (L (c k) * ∑ i with d i = k, w i) := by
    intro w α k hk
    refine (Finset.sum_eq_single_of_mem k (Finset.mem_range.mpr hk) fun j _ hj => ?_).trans ?_
    · refine (congrArg (α j * ·) (Finset.sum_eq_zero fun i hi => ?_)).trans (mul_zero _)
      show w i * L (τ (e i * (b * t k))) = 0
      rw [ht, if_neg fun h => hj ((Finset.mem_filter.mp hi).2.symm.trans h), hL, mul_zero]
    · refine congrArg (α k * ·) ((Finset.sum_congr rfl fun i hi => ?_).trans
        (Finset.mul_sum _ _ (L (c k))).symm)
      show w i * L (τ (e i * (b * t k))) = L (c k) * w i
      rw [ht, if_pos (Finset.mem_filter.mp hi).2, mul_comm]
  refine ⟨t, ht, key, fun w hw v => ⟨fun k => v k * Ring.inverse (L (c k) * ∑ i with d i = k, w i),
    fun k hk => ?_, fun α' h' k hk => ?_⟩⟩
  · rw [key w _ k hk, mul_assoc, Ring.inverse_mul_cancel _ (hw k hk), mul_one]
  · show α' k = v k * _
    rw [← h' k hk, key w _ k hk, mul_assoc, Ring.mul_inverse_cancel _ (hw k hk), mul_one]

end QOU.MassTheory.StratifiedMass
