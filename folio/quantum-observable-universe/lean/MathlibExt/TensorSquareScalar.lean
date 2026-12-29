/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.LinearAlgebra.TensorProduct.Basis
import Mathlib.RingTheory.Nilpotent.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# An endomorphism with `f ⊗ f = f² ⊗ 1` on a free module over a reduced ring is a scalar

This is the fibre half of N68 from the Hecke principle H. In the braided monoidal category, H gives
`f ⊗ f = (f ≫ f) ⊗ 𝟙` for every endomorphism `f` of the carrier
(`HeckeSelfBraiding.tensor_self_eq_sq_tensor_id`). A monoidal fibre functor carries that identity to
`TensorProduct.map f f = TensorProduct.map (f * f) 1` on a free module. Here: over any reduced
commutative ring, for instance `ℝ`, such an `f` is `c • 1`. No algebraic closure and no
division-algebra step enter, so the real case needs nothing further.

Proof in coordinates `a i j` of `f` in a basis: the `(k, l)`, `(k, l)` entry with `k ≠ l` gives
`a k l ^ 2 = 0`, so `a k l = 0`; the diagonal entries give `a i i * a k k = a i i ^ 2` for all
`i, k`, so `(a i i - a k k) ^ 2 = 0`.

Generic commutative ring with `IsReduced`; no `q`, no reals, no measured input.
-/

set_option autoImplicit false

open TensorProduct

namespace TensorSquareScalar

variable {R : Type*} [CommRing R] [IsReduced R]
variable {M : Type*} [AddCommGroup M] [Module R M]
variable {ι : Type*} [DecidableEq ι] [Fintype ι]

/-- Coordinates of an endomorphism in a basis. -/
noncomputable def coord (b : Module.Basis ι R M) (f : Module.End R M) (i j : ι) : R :=
  b.repr (f (b j)) i

lemma sq_eq_zero_imp {x : R} (h : x * x = 0) : x = 0 :=
  IsReduced.eq_zero x ⟨2, by rw [pow_two, h]⟩

/-- **Tensor-square scalar lemma.** Over a reduced commutative ring, an endomorphism `f` of a free
module with `f ⊗ f = f² ⊗ 1` is a scalar multiple of the identity. -/
theorem eq_smul_one_of_tensor_self (b : Module.Basis ι R M) (f : Module.End R M)
    (hf : TensorProduct.map f f = TensorProduct.map (f * f) (1 : Module.End R M)) :
    ∃ c : R, f = c • (1 : Module.End R M) := by
  -- coordinate identity
  have key : ∀ i j k l : ι,
      coord b f i j * coord b f k l = coord b (f * f) i j * (if k = l then 1 else 0) := by
    intro i j k l
    have h := congrArg (fun g : Module.End R (M ⊗[R] M) => (b.tensorProduct b).repr (g (b j ⊗ₜ b l)) (i, k)) hf
    simp only [TensorProduct.map_tmul, Module.Basis.tensorProduct_repr_tmul_apply,
      Module.End.one_apply, Module.Basis.repr_self, Finsupp.single_apply] at h
    simp only [smul_eq_mul] at h
    simp only [coord]
    rw [mul_comm, h]
    by_cases hkl : k = l
    · subst hkl; simp
    · simp [hkl, Ne.symm hkl]
  have off : ∀ k l : ι, k ≠ l → coord b f k l = 0 := by
    intro k l hkl
    have := key k l k l
    rw [if_neg hkl, mul_zero] at this
    exact sq_eq_zero_imp this
  have diag : ∀ i k : ι, coord b f i i = coord b f k k := by
    intro i k
    have hik := key i i k k
    have hii := key i i i i
    have hki := key k k i i
    have hkk := key k k k k
    simp only [if_true] at hik hii hki hkk
    -- a_ii a_kk = a_ii², a_kk a_ii = a_kk²
    have h1 : coord b f i i * coord b f k k = coord b f i i * coord b f i i := by
      rw [hik, hii]
    have h2 : coord b f k k * coord b f i i = coord b f k k * coord b f k k := by
      rw [hki, hkk]
    have : (coord b f i i - coord b f k k) * (coord b f i i - coord b f k k) = 0 := by
      linear_combination -h1 - h2
    exact sub_eq_zero.mp (sq_eq_zero_imp this)
  by_cases hne : Nonempty ι
  · obtain ⟨i₀⟩ := hne
    refine ⟨coord b f i₀ i₀, b.ext fun j => ?_⟩
    rw [LinearMap.smul_apply, Module.End.one_apply]
    rw [← b.sum_repr (f (b j))]
    rw [Finset.sum_eq_single j]
    · rw [show b.repr (f (b j)) j = coord b f j j from rfl, diag j i₀]
    · intro i _ hij
      rw [show b.repr (f (b j)) i = coord b f i j from rfl, off i j hij, zero_smul]
    · intro h; exact absurd (Finset.mem_univ j) h
  · refine ⟨0, b.ext fun j => ?_⟩
    exact absurd ⟨j⟩ hne

end TensorSquareScalar
