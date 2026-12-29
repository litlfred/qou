import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.Alternating.Uncurry.Fin
import Mathlib.LinearAlgebra.LinearIndependent.Basic
import Mathlib.Algebra.GroupWithZero.NonZeroDivisors

/-!
# `r` independent vectors of `R^r` have a regular determinant (McCoy)

Let `R` be any commutative ring.

* `exists_form_ne_zero`: if `v₁, …, v_k ∈ R^ι` are linearly independent and `x ≠ 0`, some
  alternating `k`-form `φ` has `x φ(v) ≠ 0`.
* `det_mem_nonZeroDivisors`: for `r` independent vectors of `R^r` the determinant (the alternating
  form `det` of the standard basis) is not a zero divisor.
* `det_smul_eq_sum`: Cramer's rule, `det(v) d` is a combination of `v₁, …, v_r`.
* `eq_zero_of_independent`: let `j : N → R^r` be linear and injective, let `v₁, …, v_r ∈ N` be
  independent and let `D : N → M` be linear with `D v_i = 0`. If regular elements of `R` act
  injectively on `M`, then `D = 0`.

The first is by induction on `k`. Take a form `φ` with `x φ(v₂, …, v_k) ≠ 0`. For a coordinate `a`
let `a ∧ φ` be the form `Σ ± (w_i)_a φ(…, w_i left out, …)`. If `x` killed all its values on
`v₁, …, v_k`, that would be the relation `Σ ± x φ(…) v_i = 0`, in which `v₁` has the coefficient
`x φ(v₂, …, v_k) ≠ 0`. Cramer's rule is `a ∧ det = 0`: an `(r+1)`-form on `R^r` is zero.
-/

set_option autoImplicit false

namespace MathlibExt.IndependentDet

open Module

variable {R : Type*} [CommRing R]

/-- The form `a ∧ φ`, for the coordinate `a`. -/
noncomputable def coordWedge {ι : Type*} {k : ℕ} (φ : (ι → R) [⋀^Fin k]→ₗ[R] R) (a : ι) :
    (ι → R) [⋀^Fin (k + 1)]→ₗ[R] R :=
  AlternatingMap.alternatizeUncurryFin ((LinearMap.proj a).smulRight φ)

theorem coordWedge_apply {ι : Type*} {k : ℕ} (φ : (ι → R) [⋀^Fin k]→ₗ[R] R) (a : ι)
    (w : Fin (k + 1) → ι → R) :
    coordWedge φ a w = ∑ i : Fin (k + 1), ((-1) ^ (i : ℕ) * φ (i.removeNth w)) * w i a := by
  rw [coordWedge, AlternatingMap.alternatizeUncurryFin_apply]
  refine Finset.sum_congr rfl fun i _ => ?_
  simp only [LinearMap.smulRight_apply, LinearMap.proj_apply, AlternatingMap.smul_apply,
    smul_eq_mul, zsmul_eq_mul, Int.cast_pow, Int.cast_neg, Int.cast_one]
  ring

theorem exists_form_ne_zero {ι : Type*} {x : R} (hx : x ≠ 0) :
    ∀ {k : ℕ} (v : Fin k → ι → R), LinearIndependent R v →
      ∃ φ : (ι → R) [⋀^Fin k]→ₗ[R] R, x * φ v ≠ 0 := by
  intro k
  induction k with
  | zero => exact fun _ _ => ⟨AlternatingMap.constOfIsEmpty R _ _ 1, by simpa using hx⟩
  | succ k ih =>
    intro v hv
    obtain ⟨φ, hφ⟩ := ih (v ∘ Fin.succ) (hv.comp _ (Fin.succ_injective k))
    by_contra hne
    push_neg at hne
    rw [Fintype.linearIndependent_iff] at hv
    refine hφ ?_
    have h := hv (fun i : Fin (k + 1) => x * ((-1) ^ (i : ℕ) * φ (i.removeNth v))) ?_ 0
    · simpa [Fin.removeNth_zero, Fin.tail_def, Function.comp_def] using h
    · funext a
      have ha := hne (coordWedge φ a)
      rw [coordWedge_apply, Finset.mul_sum] at ha
      simpa [Finset.sum_apply, mul_assoc] using ha

variable {r : ℕ}

theorem det_mem_nonZeroDivisors (v : Fin r → Fin r → R) (hv : LinearIndependent R v) :
    (Pi.basisFun R (Fin r)).det v ∈ nonZeroDivisors R := by
  rw [mem_nonZeroDivisors_iff_right]
  intro x hx
  by_contra hx0
  obtain ⟨φ, hφ⟩ := exists_form_ne_zero hx0 v hv
  refine hφ ?_
  rw [φ.eq_smul_basis_det (Pi.basisFun R (Fin r)), AlternatingMap.smul_apply, smul_eq_mul,
    mul_left_comm, hx, mul_zero]

/-- Cramer's rule. -/
theorem det_smul_eq_sum (v : Fin r → Fin r → R) (d : Fin r → R) :
    ∃ c : Fin r → R, (Pi.basisFun R (Fin r)).det v • d = ∑ i, c i • v i := by
  set φ := (Pi.basisFun R (Fin r)).det
  refine ⟨fun i => -((-1) ^ ((i.succ : Fin (r + 1)) : ℕ) *
    φ (i.succ.removeNth (Fin.cons d v : Fin (r + 1) → Fin r → R))), funext fun a => ?_⟩
  have h : coordWedge φ a = 0 := Basis.ext_alternating (Pi.basisFun R (Fin r)) fun w hw =>
    absurd (Fintype.card_le_of_injective w hw) (by simp)
  have h1 := congrArg (fun ω => ω (Fin.cons d v)) h
  (try dsimp only at h1)
  rw [coordWedge_apply, Fin.sum_univ_succ] at h1
  simp only [Fin.val_zero, pow_zero, one_mul, Fin.removeNth_zero, Fin.tail_cons, Fin.cons_zero,
    Fin.cons_succ, AlternatingMap.zero_apply] at h1
  simp only [Pi.smul_apply, Finset.sum_apply, smul_eq_mul, neg_mul, Finset.sum_neg_distrib]
  exact eq_neg_of_add_eq_zero_left h1

theorem eq_zero_of_independent {N M : Type*} [AddCommGroup N] [Module R N] [AddCommGroup M]
    [Module R M] (hM : ∀ a ∈ nonZeroDivisors R, ∀ m : M, a • m = 0 → m = 0)
    (j : N →ₗ[R] (Fin r → R)) (hj : Function.Injective j) (v : Fin r → N)
    (hv : LinearIndependent R v) (D : N →ₗ[R] M) (hD : ∀ i, D (v i) = 0) : D = 0 := by
  have hw : LinearIndependent R (fun i => j (v i)) := hv.map' j (LinearMap.ker_eq_bot.mpr hj)
  refine LinearMap.ext fun d => hM _ (det_mem_nonZeroDivisors _ hw) _ ?_
  obtain ⟨c, hc⟩ := det_smul_eq_sum (fun i => j (v i)) (j d)
  have h : (Pi.basisFun R (Fin r)).det (fun i => j (v i)) • d = ∑ i, c i • v i :=
    hj (by rw [map_smul, map_sum, hc]; simp only [map_smul])
  rw [← map_smul, h, map_sum]
  exact Finset.sum_eq_zero fun i _ => by rw [map_smul, hD, smul_zero]

end MathlibExt.IndependentDet
