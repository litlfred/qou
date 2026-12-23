import Mathlib.LinearAlgebra.Alternating.Uncurry.Fin
import Mathlib.LinearAlgebra.BilinearMap

/-!
# The alternating sum of the insertions of a symmetric product vanishes

Let `m` be an alternating map in `n` arguments and let `b` be a symmetric bilinear operation on the
arguments.  For vectors `v₀, …, vₙ` insert `b(vᵢ, vⱼ)` for `vⱼ` in the tuple without `vᵢ`.  The
alternating sum over `i` of the sum over `j ≠ i` of the values of `m` is zero, because the terms for
`(i, j)` and `(j, i)` cancel.
-/

namespace MathlibExt.AlternatingInsertion

open Function

variable {R M N : Type*} [CommRing R] [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N]

theorem map_update_eq {n : ℕ} (m : M [⋀^Fin (n + 1)]→ₗ[R] N) (w : Fin (n + 1) → M)
    (j : Fin (n + 1)) (x : M) :
    m (update w j x) = (-1) ^ (j : ℕ) • m (Matrix.vecCons x (j.removeNth w)) := by
  rw [← m.map_insertNth, Fin.insertNth_removeNth]

/-- **The alternating sum of the insertions of a symmetric product vanishes.** -/
theorem sum_neg_one_pow_smul_insert_eq_zero {n : ℕ} (m : M [⋀^Fin n]→ₗ[R] N)
    {b : M →ₗ[R] M →ₗ[R] M} (hb : ∀ x y, b x y = b y x) (v : Fin (n + 1) → M) :
    ∑ i : Fin (n + 1), (-1) ^ (i : ℕ) •
      ∑ j, m (update (i.removeNth v) j (b (v i) (i.removeNth v j))) = 0 := by
  match n with
  | 0 => simp only [Finset.univ_eq_empty, Finset.sum_empty, smul_zero, Finset.sum_const_zero]
  | n + 1 =>
    have h := AlternatingMap.alternatizeUncurryFin_alternatizeUncurryFinLM_comp_of_symmetric
      (f := b.compr₂ (m.curryLeft)) (fun x y => congrArg m.curryLeft (hb x y))
    have h' := DFunLike.congr_fun h v
    rw [AlternatingMap.alternatizeUncurryFin_apply] at h'
    refine Eq.trans (Finset.sum_congr rfl fun i _ => congrArg _ ?_) h'
    refine Eq.trans (Finset.sum_congr rfl fun j _ => ?_)
      (AlternatingMap.alternatizeUncurryFin_apply _ _).symm
    exact map_update_eq m _ j _

end MathlibExt.AlternatingInsertion
