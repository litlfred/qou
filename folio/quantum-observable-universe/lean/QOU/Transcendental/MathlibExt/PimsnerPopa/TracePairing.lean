import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Algebra.Order.Chebyshev

/-!
# The rank inequality for a trace pairing

Part of the proof of the Pimsner–Popa inequality; overview in
`QOU.Transcendental.MathlibExt.PimsnerPopa`.

Archimedean step: T3 `sq_trace_pairing_le`
-/

namespace MathlibExt.PimsnerPopa

open Finset

/-- **`tr(X Yᵀ)² ≤ min(a, n) · ‖X Yᵀ‖²`** for real `a × n` matrices. The trace of `X Yᵀ` only sees
the column space of `X`, whose dimension is at most `min(a, n)`: it is the sum of the diagonal entries
of `X Yᵀ` over an orthonormal basis of that space, so Cauchy–Schwarz and Bessel give the bound. -/
theorem sq_trace_pairing_le (a n : ℕ) (X Y : Fin a → Fin n → ℝ) :
    (∑ j, ∑ x, X j x * Y j x) ^ 2
      ≤ (min a n : ℕ) * ∑ j, ∑ i, (∑ x, X j x * Y i x) ^ 2 := by
  let W : Fin a → EuclideanSpace ℝ (Fin a) := fun j => WithLp.toLp 2 fun i => ∑ x, X j x * Y i x
  let C : Fin n → EuclideanSpace ℝ (Fin a) := fun x => WithLp.toLp 2 fun j => X j x
  let S : Submodule ℝ (EuclideanSpace ℝ (Fin a)) := Submodule.span ℝ (Set.range C)
  let b := stdOrthonormalBasis ℝ S
  have hr : Module.finrank ℝ S ≤ min a n := by
    refine le_min ?_ ?_
    · simpa using Submodule.finrank_le S
    · simpa using finrank_range_le_card (R := ℝ) C
  have hb : Orthonormal ℝ fun r => (b r : EuclideanSpace ℝ (Fin a)) :=
    b.orthonormal.comp_linearIsometry S.subtypeₗᵢ
  -- the pairing is the sum of the diagonal entries of `W` over the basis of the column space
  have hexp : ∀ x j, X j x = ∑ r, (∑ k, (b r : EuclideanSpace ℝ (Fin a)) k * X k x)
      * (b r : EuclideanSpace ℝ (Fin a)) j := fun x j => by
    have h := b.sum_repr ⟨C x, Submodule.subset_span ⟨x, rfl⟩⟩
    have h2 := congrArg (fun v : S =>
      EuclideanSpace.proj (𝕜 := ℝ) j (v : EuclideanSpace ℝ (Fin a))) h
    simp only [b.repr_apply_apply, Submodule.coe_sum, Submodule.coe_smul, Submodule.coe_inner,
      map_sum, map_smul, smul_eq_mul] at h2
    refine Eq.trans h2.symm ?_
    refine sum_congr rfl fun r _ => ?_
    refine congrArg₂ (· * ·) ?_ rfl
    simp [PiLp.inner_apply, C, mul_comm]
  have hpair : ∑ j, ∑ x, X j x * Y j x
      = ∑ r, ∑ k, (b r : EuclideanSpace ℝ (Fin a)) k
          * inner ℝ (b r : EuclideanSpace ℝ (Fin a)) (W k) := by
    have : ∀ r k, inner ℝ (b r : EuclideanSpace ℝ (Fin a)) (W k)
        = ∑ j, ∑ x, (b r : EuclideanSpace ℝ (Fin a)) j * (X k x * Y j x) := fun r k => by
      simp [PiLp.inner_apply, W, mul_sum, mul_comm]
    simp only [this]
    calc ∑ j, ∑ x, X j x * Y j x
        = ∑ j, ∑ x, ∑ r, ∑ k, (b r : EuclideanSpace ℝ (Fin a)) k
            * ((b r : EuclideanSpace ℝ (Fin a)) j * (X k x * Y j x)) := by
          refine sum_congr rfl fun j _ => sum_congr rfl fun x _ => ?_
          rw [hexp x j, sum_mul]
          refine sum_congr rfl fun r _ => ?_
          rw [sum_mul, sum_mul]
          exact sum_congr rfl fun k _ => by ring
      _ = _ := by
          simp only [mul_sum]
          rw [sum_congr rfl fun j _ => sum_comm, sum_comm]
          refine sum_congr rfl fun r _ => ?_
          rw [sum_congr rfl fun j _ => sum_comm, sum_comm]
  have h1 : ∀ r, (∑ k, (b r : EuclideanSpace ℝ (Fin a)) k
      * inner ℝ (b r : EuclideanSpace ℝ (Fin a)) (W k)) ^ 2
      ≤ ∑ k, inner ℝ (b r : EuclideanSpace ℝ (Fin a)) (W k) ^ 2 := fun r => by
    refine (sum_mul_sq_le_sq_mul_sq _ _ _).trans (le_of_eq ?_)
    have : ∑ k, (b r : EuclideanSpace ℝ (Fin a)) k ^ 2 = 1 := by
      have h := hb.1 r
      rw [EuclideanSpace.norm_eq, Real.sqrt_eq_one] at h
      simpa using h
    rw [this, one_mul]
  have h2 : ∀ k, ∑ r, inner ℝ (b r : EuclideanSpace ℝ (Fin a)) (W k) ^ 2
      ≤ ∑ i, (∑ x, X k x * Y i x) ^ 2 := fun k => by
    have h := hb.sum_inner_products_le (W k) (s := univ)
    simp only [Real.norm_eq_abs, sq_abs] at h
    refine h.trans (le_of_eq ?_)
    rw [EuclideanSpace.norm_sq_eq]
    simp [W]
  rw [hpair]
  refine (sq_sum_le_card_mul_sum_sq (s := univ)).trans ?_
  rw [card_univ, Fintype.card_fin]
  refine mul_le_mul (by exact_mod_cast hr) ?_ (by positivity) (by positivity)
  refine (sum_le_sum fun r _ => h1 r).trans ?_
  rw [sum_comm]
  exact sum_le_sum fun k _ => h2 k


end MathlibExt.PimsnerPopa
