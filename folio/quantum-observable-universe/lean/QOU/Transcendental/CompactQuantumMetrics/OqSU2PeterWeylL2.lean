import CompactQuantumMetrics.OqSU2PeterWeylStar
import Mathlib.Analysis.InnerProductSpace.l2Space

/-!
# The Peter–Weyl basis of `L²(O_q(SU(2)))`

For real `q ≠ 0, 1, −1` the Haar form `⟨x, y⟩ = h(x* y)` is an inner product on `O_q(SU(2))`
(`OqSU2PeterWeylStar`). A Hilbert space completion of it is a real Hilbert space `H` with a linear
isometry `ι : O_q(SU(2)) → H` of dense range. The matrix coefficients `D^n_ij`, each divided by its length,
form a Hilbert basis of every such `H` (`peterWeylHilbertBasis`).

The base field is `ℝ`. The complex `L²` space is the complexification.

-- Ref: [woronowicz1987] Thm. 5.7
-- Ref: [klimyk-schmudgen1997] Ch. 11
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqSU2.SpinCorep

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2

/-- A real `q` with `|q| ≠ 0, 1`. -/
structure GenericReal where
  /-- the parameter -/
  q : ℝˣ
  /-- it is not a root of unity -/
  generic : ∀ n : ℕ, 0 < n → IsUnit ((q : ℝ) ^ n - 1)

/-- Every real `q > 1` is generic. -/
noncomputable def GenericReal.ofOneLt (q : ℝ) (hq : 1 < q) : GenericReal where
  q := Units.mk0 q (by linarith)
  generic n hn := (sub_pos.2 (one_lt_pow₀ hq (by omega))).ne'.isUnit

variable (Q : GenericReal)

/-- `O_q(SU(2))` over `ℝ`, with the Haar form as inner product. -/
def HaarPre : Type := OqSU2 ℝ Q.q

noncomputable instance : AddCommGroup (HaarPre Q) := inferInstanceAs (AddCommGroup (OqSU2 ℝ Q.q))
noncomputable instance : Module ℝ (HaarPre Q) := inferInstanceAs (Module ℝ (OqSU2 ℝ Q.q))

/-- The Haar form `⟨x, y⟩ = h(x* y)`. -/
noncomputable def haarForm (x y : OqSU2 ℝ Q.q) : ℝ := haarState Q.q (compactStar Q.q x * y)

/-- The Haar form is an inner product. -/
noncomputable def haarCore : InnerProductSpace.Core ℝ (HaarPre Q) where
  inner x y := haarForm Q x y
  conj_inner_symm x y := haarState_star_mul_comm Q.q Q.generic y x
  re_inner_nonneg x := by
    show 0 ≤ haarForm Q x x
    by_cases hx : x = (0 : OqSU2 ℝ Q.q)
    · subst hx
      rw [haarForm, mul_zero, map_zero]
    · exact (haarState_star_mul_self_pos Q.q Q.generic hx).le
  add_left x y z := by
    show haarForm Q (HAdd.hAdd (α := OqSU2 ℝ Q.q) (β := OqSU2 ℝ Q.q) x y) z =
      haarForm Q x z + haarForm Q y z
    rw [haarForm, map_add, add_mul, map_add, haarForm, haarForm]
  smul_left x y r := by
    show haarForm Q (HSMul.hSMul (β := OqSU2 ℝ Q.q) r x) y = r * haarForm Q x y
    rw [haarForm, map_smul, smul_mul_assoc, map_smul, smul_eq_mul, haarForm]
  definite x h := by
    by_contra hx
    exact (haarState_star_mul_self_pos Q.q Q.generic (x := (x : OqSU2 ℝ Q.q)) hx).ne' h

noncomputable instance : NormedAddCommGroup (HaarPre Q) := (haarCore Q).toNormedAddCommGroup
noncomputable instance : InnerProductSpace ℝ (HaarPre Q) := InnerProductSpace.ofCore (haarCore Q)

theorem inner_eq (x y : HaarPre Q) :
    inner ℝ x y = haarForm Q x y := rfl

/-- `D^n_ij` divided by its length. -/
noncomputable def unitCoeff (I : SpinIdx) : HaarPre Q :=
  (Real.sqrt (sqLength Q.q I))⁻¹ • (spinBasis Q.q Q.generic I : HaarPre Q)

theorem orthonormal_unitCoeff : Orthonormal ℝ (unitCoeff Q) := by
  rw [orthonormal_iff_ite]
  intro I J
  have h := haarState_star_spinBasis Q.q Q.generic I J
  rw [unitCoeff, unitCoeff, real_inner_smul_left, real_inner_smul_right, inner_eq]
  refine (congrArg (fun t => _ * (_ * t)) h).trans ?_
  by_cases hIJ : I = J
  · subst hIJ
    have hp := sqLength_pos Q.q Q.generic I
    have hs := Real.mul_self_sqrt hp.le
    have hn := (Real.sqrt_pos.2 hp).ne'
    simp only [if_true]
    field_simp
    rw [sq, hs]
  · simp only [if_neg hIJ, mul_zero]

theorem span_unitCoeff : Submodule.span ℝ (Set.range (unitCoeff Q)) = ⊤ := by
  rw [eq_top_iff]
  have h : Submodule.span ℝ (Set.range (spinBasis Q.q Q.generic : SpinIdx → HaarPre Q)) = ⊤ :=
    (spinBasis Q.q Q.generic).span_eq
  rw [← h, Submodule.span_le]
  rintro _ ⟨I, rfl⟩
  have hn := (Real.sqrt_pos.2 (sqLength_pos Q.q Q.generic I)).ne'
  have := Submodule.smul_mem _ (Real.sqrt (sqLength Q.q I))
    (Submodule.subset_span (R := ℝ) (Set.mem_range_self (f := unitCoeff Q) I))
  rwa [unitCoeff, smul_smul, mul_inv_cancel₀ hn, one_smul] at this

section Completion

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H]
  (ι : HaarPre Q →ₗᵢ[ℝ] H) (hι : DenseRange ι)

/-- **Peter–Weyl for `L²(O_q(SU(2)))`**: in a Hilbert space completion of `O_q(SU(2))` for the Haar form,
the matrix coefficients, divided by their lengths, form a Hilbert basis. -/
noncomputable def peterWeylHilbertBasis : HilbertBasis SpinIdx ℝ H :=
  HilbertBasis.mk ((orthonormal_unitCoeff Q).comp_linearIsometry ι) (by
    have h : Submodule.span ℝ (Set.range (ι ∘ unitCoeff Q)) = LinearMap.range ι.toLinearMap := by
      rw [LinearMap.range_eq_map, ← span_unitCoeff Q, Submodule.map_span, ← Set.range_comp]
      rfl
    rw [h]
    intro x _
    exact hι x)

theorem peterWeylHilbertBasis_apply (I : SpinIdx) :
    peterWeylHilbertBasis Q ι hι I = ι (unitCoeff Q I) := by
  rw [peterWeylHilbertBasis, HilbertBasis.coe_mk]
  rfl

end Completion

end QOU.AlgebraicSubstrate.OqSU2.SpinCorep
