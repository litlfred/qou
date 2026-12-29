import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.LinearCombination

/-!
# Small simplices centred at a point

Let `V` be a normed real vector space of dimension `m + 2` with a volume form `ω ≠ 0`, `φ` a linear
functional, and `φ p = 1`. As close to `p` as one likes there are `m + 2` vectors with `φ = 1`,
positive volume `ω`, and barycentre `p` (`exists_centred`).

**Why.** Take a basis `b` of `ker φ`, and `w = (−Σ b, b)`. The vectors `p + s wᵢ` have barycentre
`p`, and a linear relation between them has, by `φ`, coefficients with sum zero, hence is a
relation between the `wᵢ` with equal coefficients. If the volume is negative, exchange two of the
vectors.
-/

set_option autoImplicit false

namespace MathlibExt.SmallCentredSimplex

open Module

variable {m : ℕ} {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- The vertices around `p` have nonzero volume. -/
theorem apply_ne_zero_of_basis (hr : finrank ℝ V = m + 2) {ω : V [⋀^Fin (m + 2)]→ₗ[ℝ] ℝ}
    (hω : ω ≠ 0) {φ : V →ₗ[ℝ] ℝ} {p : V} (hp : φ p = 1)
    (b : Basis (Fin (m + 1)) ℝ (LinearMap.ker φ)) {s : ℝ} (hs : s ≠ 0) :
    ω (fun i : Fin (m + 2) =>
      p + s • (Fin.cons (-∑ j, (b j : V)) (fun j => b j) : Fin (m + 2) → V) i) ≠ 0 := by
  set w : Fin (m + 2) → V :=
    Fin.cons (-∑ j, (b j : V)) (fun j => b j)
  have hφ : ∀ i, φ (w i) = 0 := fun i => by
    refine Fin.cases ?_ (fun j => ?_) i
    · simp only [w, Fin.cons_zero, map_neg, map_sum]
      rw [Finset.sum_eq_zero fun j _ => (b j).2, neg_zero]
    · simp [w]
  suffices hli : LinearIndependent ℝ fun i => p + s • w i by
    have h := (ω.map_basis_ne_zero_iff
      (basisOfLinearIndependentOfCardEqFinrank hli (by rw [hr, Fintype.card_fin]))).2 hω
    rwa [coe_basisOfLinearIndependentOfCardEqFinrank] at h
  refine Fintype.linearIndependent_iff.2 fun c hc => ?_
  have hc' : ∑ i, c i • (p + s • w i) = 0 := hc
  have h0 : ∑ i, c i = 0 := by
    have := congrArg φ hc'
    simpa [hφ, hp] using this
  have h1 : ∑ i, c i • w i = 0 := by
    simp only [smul_add, Finset.sum_add_distrib, ← Finset.sum_smul, h0, zero_smul, zero_add,
      smul_comm _ s, ← Finset.smul_sum] at hc'
    exact (eq_zero_or_eq_zero_of_smul_eq_zero hc').resolve_left hs
  have h2 : ∑ j, (c j.succ - c 0) • b j = 0 := by
    apply Subtype.ext
    simp only [Fin.sum_univ_succ (n := m + 1), w, Fin.cons_zero, Fin.cons_succ, smul_neg,
      Finset.smul_sum] at h1
    show (LinearMap.ker φ).subtype (∑ j, (c j.succ - c 0) • b j) = 0
    simp only [map_sum, map_smul, map_sub, Submodule.subtype_apply, sub_smul,
      Finset.sum_sub_distrib]
    rw [← h1]; abel
  have h3 : ∀ j : Fin (m + 1), c j.succ = c 0 := fun j =>
    sub_eq_zero.1 (Fintype.linearIndependent_iff.1 b.linearIndependent _ h2 j)
  have h4 : c 0 = 0 := by
    rw [Fin.sum_univ_succ, Finset.sum_congr rfl fun j _ => h3 j] at h0
    simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at h0
    have h5 : c 0 * (1 + ((m + 1 : ℕ) : ℝ)) = 0 := by linear_combination h0
    exact (mul_eq_zero.1 h5).resolve_right (by positivity)
  exact fun i => Fin.cases h4 (fun j => (h3 j).trans h4) i

/-- The kernel of a nonzero functional has dimension `m + 1`. -/
theorem finrank_ker (hr : finrank ℝ V = m + 2) {φ : V →ₗ[ℝ] ℝ} {p : V} (hp : φ p = 1) :
    finrank ℝ (LinearMap.ker φ) = m + 1 := by
  haveI : FiniteDimensional ℝ V := FiniteDimensional.of_finrank_pos (by omega)
  have hs : LinearMap.range φ = ⊤ := LinearMap.range_eq_top.2 fun r => ⟨r • p, by simp [hp]⟩
  have := LinearMap.finrank_range_add_finrank_ker φ
  rw [hs, finrank_top, finrank_self, hr] at this
  omega

/-- **Small simplices centred at `p`** in the hyperplane `φ = 1`. -/
theorem exists_centred (hr : finrank ℝ V = m + 2) {ω : V [⋀^Fin (m + 2)]→ₗ[ℝ] ℝ} (hω : ω ≠ 0)
    {φ : V →ₗ[ℝ] ℝ} {p : V} (hp : φ p = 1)
    {ε : ℝ} (hε : 0 < ε) : ∃ X : Fin (m + 2) → V, (∀ i, φ (X i) = 1) ∧
      (∀ i, ‖X i - p‖ < ε) ∧ ∑ i, X i = ((m + 2 : ℕ) : ℝ) • p ∧ 0 < ω X := by
  haveI : FiniteDimensional ℝ V := FiniteDimensional.of_finrank_pos (by omega)
  let b := finBasisOfFinrankEq ℝ (LinearMap.ker φ) (finrank_ker hr hp)
  let w : Fin (m + 2) → V :=
    Fin.cons (-∑ j, (b j : V)) (fun j => b j)
  have hφ : ∀ i, φ (w i) = 0 := fun i => by
    refine Fin.cases ?_ (fun j => ?_) i
    · simp only [w, Fin.cons_zero, map_neg, map_sum]
      rw [Finset.sum_eq_zero fun j _ => (b j).2, neg_zero]
    · simp [w]
  have hw : ∑ i, w i = 0 := by simp [Fin.sum_univ_succ (n := m + 1), w]
  set C := ∑ i, ‖w i‖ + 1
  have hC : 0 < C := add_pos_of_nonneg_of_pos (Finset.sum_nonneg fun i _ => norm_nonneg _) one_pos
  have hwC : ∀ i, ‖w i‖ < C := fun i =>
    (Finset.single_le_sum (fun i _ => norm_nonneg (w i)) (Finset.mem_univ i)).trans_lt
      (lt_add_one _)
  have hs : 0 < ε / C := div_pos hε hC
  let X : Fin (m + 2) → V := fun i => p + (ε / C) • w i
  have hX1 : ∀ i, φ (X i) = 1 := fun i => by simp [X, hφ, hp]
  have hX2 : ∀ i, ‖X i - p‖ < ε := fun i => by
    simp only [X, add_sub_cancel_left, norm_smul, Real.norm_eq_abs, abs_of_pos hs]
    calc ε / C * ‖w i‖ < ε / C * C := mul_lt_mul_of_pos_left (hwC i) hs
      _ = ε := div_mul_cancel₀ _ hC.ne'
  have hX3 : ∑ i, X i = ((m + 2 : ℕ) : ℝ) • p := by
    simp only [X, Finset.sum_add_distrib, ← Finset.smul_sum, hw, smul_zero, add_zero,
      Finset.sum_const, Finset.card_univ, Fintype.card_fin, Nat.cast_smul_eq_nsmul]
  have hD : ω X ≠ 0 := apply_ne_zero_of_basis hr hω hp b hs.ne'
  rcases hD.lt_or_gt with h | h
  · let e : Equiv.Perm (Fin (m + 2)) := Equiv.swap 0 1
    refine ⟨X ∘ e, fun i => hX1 _, fun i => hX2 _, (Equiv.sum_comp e X).trans hX3, ?_⟩
    rw [ω.map_perm, Equiv.Perm.sign_swap (by simp)]
    simpa using h
  · exact ⟨X, hX1, hX2, hX3, h⟩

end MathlibExt.SmallCentredSimplex
