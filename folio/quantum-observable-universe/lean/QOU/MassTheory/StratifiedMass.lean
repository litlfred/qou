import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Module.BigOperators

/-!
# A sum of block logarithms over strata is not a function of the trace

Let `e i` be orthogonal idempotents of an algebra `A` over a commutative ring `R`, `τ` a
function to `R` with `τ (r • a) = r * τ a`, such as a linear form, whose values
`τ (e i)` are units, and `b` a unit of `A`. The block values of `t` are
`P i = τ (e i * (b * t))`. For a function `L : R → R` with `L 1 = 0`, such as `x ↦ log |x|`, a
grading `d` of the blocks, weights `w` and coefficients `α`, the stratified sum is
`∑ k, α k * ∑ (d i = k), w i * L (P i)`.

* `exists_block_values`: every family of block values occurs.
* `stratified_mass`: at block values `1` the stratified sum is `0` and the trace is the number of
  blocks, for every grading, weight and coefficient; and the stratified sum determines each `α k`
  whose stratum has a block with regular `w i * L c` for some `c`.

## References
- [leitner2026] mass-habiro-plancherel/unified-curvature-rank-mass-formula
-/

set_option autoImplicit false

namespace QOU.MassTheory.StratifiedMass

variable {R A ι : Type*} [CommRing R] [Ring A] [Algebra R A] [Fintype ι] [DecidableEq ι]

/-- The stratified sum of the block values `P`, with values of the grading below `n`. -/
def stratified (L : R → R) (n : ℕ) (α : ℕ → R) (w : ι → R) (d : ι → ℕ) (P : ι → R) : R :=
  ∑ k ∈ Finset.range n, α k * ∑ i with d i = k, w i * L (P i)

omit [DecidableEq ι] in
/-- Grouping by strata loses nothing. -/
theorem stratified_eq (L : R → R) (n : ℕ) (α : ℕ → R) (w : ι → R) (d : ι → ℕ)
    (hd : ∀ i, d i < n) (P : ι → R) :
    stratified L n α w d P = ∑ i, α (d i) * (w i * L (P i)) := by
  rw [stratified, ← Finset.sum_fiberwise_of_maps_to (s := Finset.univ) (t := Finset.range n)
    (g := d) fun i _ => Finset.mem_range.mpr (hd i)]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun i hi => by rw [(Finset.mem_filter.mp hi).2]

/-- **Every family of block values occurs.** -/
theorem exists_block_values (e : ι → A) (he : ∀ i j, e i * e j = if i = j then e i else 0)
    (τ : A → R)
    (hs : ∀ (r : R) (a : A), τ (r • a) = r * τ a) (hτ : ∀ i, IsUnit (τ (e i)))
    (b : Aˣ) (P : ι → R) :
    ∃ t : A, ∀ i, τ (e i * (b * t)) = P i := by
  choose u hu using fun i => (hτ i).exists_left_inv
  refine ⟨b⁻¹ * ∑ j, (P j * u j) • e j, fun i => ?_⟩
  have h : e i * ∑ j, (P j * u j) • e j = (P i * u i) • e i := by
    rw [Finset.mul_sum, Finset.sum_eq_single i]
    · rw [mul_smul_comm, he, if_pos rfl]
    · intro j _ hj
      rw [mul_smul_comm, he, if_neg (Ne.symm hj), smul_zero]
    · exact fun h => absurd (Finset.mem_univ i) h
  rw [Units.mul_inv_cancel_left, h, hs, mul_assoc, hu, mul_one]

/-- **The stratified sum is a definition, not a formula for the trace.** -/
-- Ref: [leitner2026] mass-habiro-plancherel/unified-curvature-rank-mass-formula
theorem stratified_mass (e : ι → A) (he : ∀ i j, e i * e j = if i = j then e i else 0)
    (τ : A → R)
    (hs : ∀ (r : R) (a : A), τ (r • a) = r * τ a) (hτ : ∀ i, IsUnit (τ (e i)))
    (b : Aˣ) (L : R → R) (hL : L 1 = 0) :
    (∃ t : A, ∑ i, τ (e i * (b * t)) = Fintype.card ι ∧
      ∀ (n : ℕ) (α : ℕ → R) (w : ι → R) (d : ι → ℕ),
        stratified L n α w d (fun i => τ (e i * (b * t))) = 0) ∧
    ∀ (n : ℕ) (α α' : ℕ → R) (w : ι → R) (d : ι → ℕ), (∀ i, d i < n) →
      (∀ t : A, stratified L n α w d (fun i => τ (e i * (b * t))) =
        stratified L n α' w d (fun i => τ (e i * (b * t)))) →
      ∀ i c, IsRegular (w i * L c) → α (d i) = α' (d i) := by
  constructor
  · obtain ⟨t, ht⟩ := exists_block_values e he τ hs hτ b fun _ => 1
    refine ⟨t, by simp [ht], fun n α w d => ?_⟩
    simp [stratified, ht, hL]
  · intro n α α' w d hd h i c hc
    obtain ⟨t, ht⟩ := exists_block_values e he τ hs hτ b fun j => if j = i then c else 1
    have key : ∀ β : ℕ → R, stratified L n β w d (fun j => τ (e j * (b * t))) =
        β (d i) * (w i * L c) := fun β => by
      rw [stratified_eq L n β w d hd, Finset.sum_eq_single i]
      · rw [ht, if_pos rfl]
      · intro j _ hj
        rw [ht, if_neg hj, hL, mul_zero, mul_zero]
      · exact fun h' => absurd (Finset.mem_univ i) h'
    have h' := h t
    rw [key, key] at h'
    exact hc.right h'

end QOU.MassTheory.StratifiedMass
