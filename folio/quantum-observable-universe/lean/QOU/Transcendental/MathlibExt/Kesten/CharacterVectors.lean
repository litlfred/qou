import QOU.Transcendental.MathlibExt.Kesten.RegularRepresentation
import Mathlib.Analysis.InnerProductSpace.StarOrder

/-!
# The dimension in the spectrum of the character gives almost invariant vectors

Let `u` be a unitary corepresentation of dimension `n`. If `n` is in the spectrum of `Re χ(u)` in
the reduced C*-algebra, then for every `δ > 0` there is `x ≠ 0` in `A` with `n ‖x‖² - Re ⟨x, χ(u) x⟩
≤ δ ‖x‖²`.

*Why.* Otherwise `Re ⟨x, (n - Re χ(u)) x⟩ ≥ δ ‖x‖²` for all `x`, and an operator with such a lower
bound is invertible. The coefficients of `u` need not generate `A`.

Archimedean step: T3 exists_vector_of_mem_spectrum

-- Ref: [banica1998-quantum-subfactors] Theorem 6.1
-- Ref: [kyed2008-l2-betti-coamenable] Theorem 4.4
-/

set_option autoImplicit false

open Finset Coalgebra

namespace MathlibExt.CompactQuantumGroup

open PositiveHaarAlgebra

universe u v w

variable {A : Type u} [Ring A] [StarRing A] [Bialgebra ℂ A] [StarModule ℂ A]
variable {G : CompactQuantumGroup.{u, v, w} A}

/-- If the dimension of `u` is in the spectrum of `Re χ(u)`, there are almost invariant vectors for
`u`. -/
theorem exists_vector_of_mem_spectrum (V : G.GNS) {ι : Type w} [Fintype ι] [DecidableEq ι]
    (u : UnitaryCorep ℂ A ι)
    (hz : (Fintype.card ι : ℂ) ∈ spectrum ℂ (V.toRed (reChar u.toCorep))) {δ : ℝ} (hδ : 0 < δ) :
    ∃ x : A, x ≠ 0 ∧ Fintype.card ι * G.nsq x - G.re x (u.character * x) ≤ δ * G.nsq x := by
  have hvec : ∀ x, ‖V.vec x‖ ^ 2 = G.nsq x := fun x => by
    rw [← inner_self_eq_norm_sq (𝕜 := ℂ), V.inner_vec]; rfl
  set T := reChar u.toCorep with hT
  -- the form of `Re χ` on the coefficients
  have form : ∀ y, (inner ℂ (V.lam T (V.vec y)) (V.vec y)).re = G.re y (u.character * y) := by
    intro y
    rw [V.lam_vec, V.inner_vec]
    show G.re (T * y) y = _
    have h2 : T = algebraMap ℝ ℂ 2⁻¹ • (u.character + star u.character) := by
      rw [hT, reChar]; simp
    rw [h2, smul_mul_assoc, re_rsmul_left, add_mul, re_add_left, G.re_mul_left (star _), star_star,
      G.re_comm (u.character * y)]
    ring
  -- the spectrum in `A_red` is the spectrum on `L²`
  have perm : ∀ (a : A), spectrum ℂ (V.toRed a) = spectrum ℂ (V.lam a) := by
    intro a
    haveI : IsClosed (V.Red : Set (V.H →L[ℂ] V.H)) := StarSubalgebra.isClosed_topologicalClosure _
    exact StarSubalgebra.spectrum_eq (S := V.Red)
  -- a bound of the form makes `z - Re χ` invertible
  have unit : ∀ (z : ℝ) {δ : ℝ} (_ : 0 < δ)
      (_ : ∀ y, δ * G.nsq y ≤ |z * G.nsq y - G.re y (u.character * y)|),
      IsUnit (algebraMap ℂ (V.H →L[ℂ] V.H) z - V.lam T) := by
    intro z δ hδ h
    refine ContinuousLinearMap.isUnit_of_forall_le_norm_inner_map _ (c := ⟨δ, hδ.le⟩) hδ fun x => ?_
    refine V.dense.induction_on x (isClosed_le (by fun_prop) (by fun_prop)) fun y => ?_
    refine le_trans ?_ (Complex.abs_re_le_norm _)
    rw [ContinuousLinearMap.sub_apply, inner_sub_left, Complex.sub_re, form,
      Algebra.algebraMap_eq_smul_one, ContinuousLinearMap.smul_apply, ContinuousLinearMap.one_apply,
      inner_smul_left, V.inner_vec, Complex.conj_ofReal, Complex.re_ofReal_mul, hvec, mul_comm]
    exact h y
  have hsa : IsSelfAdjoint (V.lam T) := by
    show star (V.lam _) = _
    rw [← map_star]
    congr 1
    simp [hT, reChar, star_smul, add_comm]
  by_contra hn
  push_neg at hn
  rw [perm] at hz
  refine hz ?_
  have := unit (Fintype.card ι) hδ fun y => ?_
  · rwa [Complex.ofReal_natCast] at this
  · by_cases hy : y = 0
    · simp [hy, nsq, re]
    · exact (hn y hy).le.trans (le_abs_self _)

end MathlibExt.CompactQuantumGroup
