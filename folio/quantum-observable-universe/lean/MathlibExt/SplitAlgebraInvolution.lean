import MathlibExt.SplitAlgebraPairing
import Mathlib.Algebra.Algebra.Bilinear
import Mathlib.LinearAlgebra.Basis.SMul
import Mathlib.Tactic.Group

/-!
# An anti-involution of a split algebra that fixes the diagonal matrix units

Let `E l i j` be matrix units that span the `R`-algebra `A` (`MatrixUnits E b`), and let `s : A → A`
be linear with `s (x y) = s y s x` and `s (E l i i) = E l i i`. Then `s` is the transpose up to
units: there are units `w l i` of `R` with `s (E l j i) = w l i (w l j)⁻¹ E l i j`
(`exists_weights`). The elements on the right are the matrix units for the bases `w l i b l i`
(`MatrixUnits.scale`). So the hypotheses of `SplitPairing.pairingEquiv` hold (`exists_dual_units`),
and the balanced tensors of two `A`-modules `X`, `Y` are the direct sum of the `Hom_A (S l, X) ⊗
Hom_A (S l, Y)`.

No invariant form has to be written down: the units come from the matrix units in one row.
-/

set_option autoImplicit false

namespace MathlibExt.SplitPairing

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
variable {L : Type*} [Fintype L] [DecidableEq L] {n : L → Type*} [∀ l, Fintype (n l)]
  [∀ l, DecidableEq (n l)]
variable {S : L → Type*} [∀ l, AddCommGroup (S l)] [∀ l, Module R (S l)] [∀ l, Module A (S l)]
  [∀ l, IsScalarTower R A (S l)]
variable {E : ∀ l, n l → n l → A} {b : ∀ l, Module.Basis (n l) R (S l)}

namespace MatrixUnits

variable (h : MatrixUnits E b)
include h

omit [DecidableEq L] in
/-- `E_jj a E_ii` is a multiple of `E_ji`; the coefficient is the matrix entry of `a`. -/
theorem corner (l : L) (i j : n l) (a : A) :
    E l j j * a * E l i i = (b l).repr (a • b l i) j • E l j i := by
  let φ : A →ₗ[R] A := (LinearMap.mulRight R (E l i i)).comp (LinearMap.mulLeft R (E l j j))
  let ψ : A →ₗ[R] A := ((Finsupp.lapply j).comp ((b l).repr.toLinearMap.comp
    ((Algebra.lsmul R R (S l)).toLinearMap.flip (b l i)))).smulRight (E l j i)
  refine h.induction (φ := φ) (ψ := ψ) (fun l' k m => ?_) a
  show E l j j * E l' k m * E l i i = (b l).repr (E l' k m • b l i) j • E l j i
  rcases eq_or_ne l l' with rfl | hl
  · rw [h.mul_same, h.smul_same]
    by_cases hk : j = k
    · subst hk
      by_cases hm : m = i
      · subst hm; simp [h.mul_same]
      · simp [h.mul_same, hm]
    · by_cases hm : m = i
      · subst hm; simp [hk, Finsupp.single_eq_of_ne hk]
      · simp [hk, hm]
  · rw [h.mul_ne _ _ hl, h.smul_ne _ _ hl.symm]; simp

omit [DecidableEq L] in
theorem smul_injective (l : L) (i j : n l) {r r' : R}
    (hr : r • E l i j = r' • E l i j) : r = r' := by
  have := congrArg (fun a : A => (b l).repr (a • b l j) i) hr
  simpa [smul_assoc, h.smul_same] using this

omit [DecidableEq L] in
/-- Matrix units for the bases scaled by units. -/
theorem scale (w : ∀ l, n l → Rˣ) :
    MatrixUnits (fun l i j => ((w l i * (w l j)⁻¹ : Rˣ) : R) • E l i j)
      (fun l => (b l).unitsSMul (w l)) where
  mul_same l i j k m := by
    rw [smul_mul_smul_comm, h.mul_same]
    split_ifs with hj
    · subst hj; rw [← Units.val_mul]; congr 2; group
    · rw [smul_zero]
  mul_ne l l' hl i j k m := by rw [smul_mul_smul_comm, h.mul_ne _ _ hl, smul_zero]
  sum_one := by simpa using h.sum_one
  span := by
    rw [eq_top_iff, ← h.span, Submodule.span_le]
    rintro _ ⟨l, i, j, rfl⟩
    have := Submodule.smul_mem (Submodule.span R
      {a | ∃ l i j, a = ((w l i * (w l j)⁻¹ : Rˣ) : R) • E l i j})
      (((w l i * (w l j)⁻¹)⁻¹ : Rˣ) : R) (Submodule.subset_span ⟨l, i, j, rfl⟩)
    rwa [smul_smul, Units.inv_mul, one_smul] at this
  smul_same l i j k := by
    rw [Module.Basis.unitsSMul_apply, Module.Basis.unitsSMul_apply, Units.smul_def, Units.smul_def,
      smul_comm, smul_assoc, h.smul_same]
    split_ifs with hj
    · subst hj; rw [smul_smul, ← Units.val_mul, mul_comm (w l i), mul_inv_cancel_left]
    · rw [smul_zero, smul_zero]
  smul_ne l l' hl i j k := by
    rw [Module.Basis.unitsSMul_apply, Units.smul_def, smul_comm, smul_assoc, h.smul_ne _ _ hl,
      smul_zero, smul_zero]

variable {s : A →ₗ[R] A} (hmul : ∀ x y, s (x * y) = s y * s x)
  (hdiag : ∀ l i, s (E l i i) = E l i i)
include hmul hdiag

omit [DecidableEq L] in
/-- **`s` is the transpose up to units.** -/
theorem exists_weights : ∃ w : ∀ l, n l → Rˣ,
    ∀ l i j, s (E l j i) = ((w l i * (w l j)⁻¹ : Rˣ) : R) • E l i j := by
  have hc : ∀ l i j, ∃ r : R, s (E l j i) = r • E l i j := fun l i j => by
    refine ⟨_, Eq.trans ?_ (h.corner l j i (s (E l j i)))⟩
    have e : E l j i = E l j j * E l j i * E l i i := by simp [h.mul_same]
    conv_lhs => rw [e, hmul, hmul, hdiag, hdiag]
    rw [mul_assoc]
  choose r hr using hc
  have h1 : ∀ l i j k, r l i k = r l i j * r l j k := fun l i j k => by
    have e : s (E l k i) = s (E l j i) * s (E l k j) := by rw [← hmul, h.mul_same, if_pos rfl]
    rw [hr, hr, hr, smul_mul_smul_comm, h.mul_same, if_pos rfl] at e
    exact h.smul_injective l i k e
  have h2 : ∀ l i, r l i i = 1 := fun l i => by
    refine h.smul_injective l i i ?_
    rw [← hr, hdiag, one_smul]
  have h3 : ∀ l, ∃ w : n l → Rˣ, ∀ i j, r l i j = ((w i * (w j)⁻¹ : Rˣ) : R) := fun l => by
    rcases isEmpty_or_nonempty (n l) with hn | ⟨⟨o⟩⟩
    · exact ⟨fun _ => 1, fun i => hn.elim i⟩
    · refine ⟨fun i => ⟨r l i o, r l o i, by rw [← h1, h2], by rw [← h1, h2]⟩, fun i j => ?_⟩
      rw [Units.val_mul, h1 l i o j]; rfl
  choose w hw using h3
  exact ⟨w, fun l i j => by rw [hr, hw]⟩

omit [DecidableEq L] in
/-- **The hypotheses of the pairing theorem hold.** -/
theorem exists_dual_units : ∃ (E' : ∀ l, n l → n l → A) (b' : ∀ l, Module.Basis (n l) R (S l)),
    MatrixUnits E' b' ∧ ∀ l i j, s (E l j i) = E' l i j := by
  obtain ⟨w, hw⟩ := h.exists_weights hmul hdiag
  exact ⟨_, _, h.scale w, hw⟩

end MatrixUnits

end MathlibExt.SplitPairing
