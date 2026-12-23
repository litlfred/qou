import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import MathlibExt.LieCohomology.CountDimension
import MathlibExt.LieCohomology.StarAlgebra

/-!
# The count of unitary invariant forms at one place

Let `𝕜` be `ℝ` or `ℂ`, presented as an `RCLike` field, and `V` a finite-dimensional inner product
space over `𝕜`. This file counts the alternating forms on the self-adjoint endomorphisms of `V`
that are invariant under the unitary group of `V` and its Lie algebra, in degrees at most `dim V`.
The overview is in `MathlibExt.LieCohomology.UnitaryFormCount`.

The only input from inner product spaces is the adjoint and the orthonormal bases. The count itself is
proved over commutative rings, in `LieCohomology.hasCount_herm_symmetric` and
`LieCohomology.hasCount_herm_quadratic`.
-/

set_option autoImplicit false

namespace LieCohomology

open scoped InnerProductSpace

universe u

variable (𝕜 : Type*) [RCLike 𝕜] (V : Type u) [NormedAddCommGroup V] [InnerProductSpace 𝕜 V]
variable [Module ℝ V] [IsScalarTower ℝ 𝕜 V]

/-- The adjoint is real linear. -/
instance starModuleRealEnd [FiniteDimensional 𝕜 V] : StarModule ℝ (Module.End 𝕜 V) := ⟨fun r X => by
  have h : ∀ Y : Module.End 𝕜 V, r • Y = (r : 𝕜) • Y := fun Y =>
    LinearMap.ext fun x => (algebraMap_smul 𝕜 r (Y x)).symm
  rw [star_trivial r, h, h, star_smul]
  exact congrArg (· • star X) (RCLike.conj_ofReal r)⟩

variable {𝕜} in
/-- When `𝕜` is `ℝ`, every real linear map is `𝕜`-linear. -/
def endRestrictScalars (h : (RCLike.I : 𝕜) = 0) : Module.End 𝕜 V ≃ₐ[ℝ] Module.End ℝ V where
  toFun X := X.restrictScalars ℝ
  invFun X :=
    { toFun := X
      map_add' := X.map_add
      map_smul' := fun z x => by
        have hz : z = algebraMap ℝ 𝕜 (RCLike.re z) := by
          conv_lhs => rw [← RCLike.re_add_im z, h, mul_zero, add_zero]
        rw [hz, RingHom.id_apply, algebraMap_smul, algebraMap_smul, X.map_smul] }
  left_inv _ := rfl
  right_inv _ := rfl
  map_mul' _ _ := rfl
  map_add' _ _ := rfl
  commutes' _ := rfl

/-- The real part of the inner product, as a real bilinear form. -/
def reInnerForm : LinearMap.BilinForm ℝ V :=
  LinearMap.mk₂ ℝ (fun x y => RCLike.re ⟪x, y⟫_𝕜)
    (fun x y z => by beta_reduce; rw [inner_add_left, map_add])
    (fun r x y => by
      beta_reduce
      rw [← algebraMap_smul 𝕜 r x, inner_smul_left]
      exact (congrArg _ (congrArg (· * _) (RCLike.conj_ofReal r))).trans (RCLike.re_ofReal_mul r _))
    (fun x y z => by beta_reduce; rw [inner_add_right, map_add])
    (fun r x y => by
      beta_reduce
      rw [← algebraMap_smul 𝕜 r y, inner_smul_right]
      exact RCLike.re_ofReal_mul r _)

/-- The power series that counts the invariant forms at a place with field `𝕜`: the one for `ℝ` if
`𝕜` has degree `1` over `ℝ`, and the one for `ℂ` otherwise. -/
noncomputable def placeSeries (N : ℕ) : PowerSeries ℕ :=
  if Module.finrank ℝ 𝕜 = 1 then realSeries N else complexSeries N

section Structure

variable {𝕜}

/-- A field with `I = 0` has degree `1` over `ℝ`. -/
theorem finrank_eq_one_of_I_eq_zero (h : (RCLike.I : 𝕜) = 0) : Module.finrank ℝ 𝕜 = 1 :=
  (RCLike.realLinearIsometryEquiv h).toLinearEquiv.finrank_eq.trans (Module.finrank_self ℝ)

/-- A field with `I ≠ 0` does not have degree `1` over `ℝ`. -/
theorem finrank_ne_one_of_im_I_eq_one (hI : RCLike.im (RCLike.I : 𝕜) = 1) :
    ¬Module.finrank ℝ 𝕜 = 1 := fun hd => by
  rw [(RCLike.complexLinearIsometryEquiv hI).toLinearEquiv.finrank_eq,
    Complex.finrank_real_complex] at hd
  omega

/-- When `𝕜` is `ℝ`, the real part of the inner product has an orthonormal basis. -/
theorem exists_isOrthonormalBasis_reInnerForm [FiniteDimensional 𝕜 V] (h : (RCLike.I : 𝕜) = 0) :
    ∃ c : Module.Basis (Fin (Module.finrank 𝕜 V)) ℝ V,
      IsOrthonormalBasis (reInnerForm 𝕜 V) c := by
  let b := stdOrthonormalBasis 𝕜 V
  let c : Module.Basis (Fin (Module.finrank 𝕜 V)) ℝ V :=
    b.toBasis.mapCoeffs (RCLike.realRingEquiv h) fun z x => by
      have hz : algebraMap ℝ 𝕜 (RCLike.re z) = z := by
        conv_rhs => rw [← RCLike.re_add_im z, h, mul_zero, add_zero]
      change RCLike.re z • x = z • x
      rw [← algebraMap_smul 𝕜 (RCLike.re z) x, hz]
  have hc : ∀ i, c i = b i := fun i => by
    rw [Module.Basis.mapCoeffs_apply, OrthonormalBasis.coe_toBasis]
  refine ⟨c, fun i j => ?_⟩
  change RCLike.re ⟪c i, c j⟫_𝕜 = _
  rw [hc, hc, orthonormal_iff_ite.mp b.orthonormal i j]
  split_ifs
  · exact RCLike.one_re
  · exact map_zero _

/-- The involution of `End(V)` is the adjoint for the real part of the inner product. -/
theorem reInnerForm_star [FiniteDimensional 𝕜 V] (h : (RCLike.I : 𝕜) = 0) (X : Module.End 𝕜 V)
    (x y : V) : reInnerForm 𝕜 V (endRestrictScalars V h X x) y =
      reInnerForm 𝕜 V x (endRestrictScalars V h (star X) y) :=
  congrArg RCLike.re (LinearMap.adjoint_inner_right X x y).symm

/-- When `𝕜` is `ℂ`, it is a quadratic extension of `ℝ`. -/
theorem isQuadratic_I (h : (RCLike.I : 𝕜) ≠ 0) : IsQuadratic ℝ 𝕜 (Units.mk0 RCLike.I h) where
  star_algebraMap r := RCLike.conj_ofReal r
  exists_of_star_eq s hs := ⟨RCLike.re s, RCLike.conj_eq_iff_re.mp hs⟩
  star_eps := RCLike.conj_I
  isUnit_two := isUnit_iff_ne_zero.mpr two_ne_zero

/-- When `𝕜` is `ℂ`, the isomorphism with `ℂ`. -/
noncomputable def toComplexAlgHom (hI : RCLike.im (RCLike.I : 𝕜) = 1) : 𝕜 →ₐ[ℝ] ℂ :=
  { (RCLike.complexRingEquiv hI).toRingHom with
    commutes' := fun r => by
      change ((RCLike.re (r : 𝕜) : ℝ) : ℂ) + (RCLike.im (r : 𝕜) : ℝ) * Complex.I = r
      rw [RCLike.ofReal_re, RCLike.ofReal_im, Complex.ofReal_zero, zero_mul, add_zero] }

end Structure

/-- **The count at one place.** -/
theorem hasCount_unitary [FiniteDimensional 𝕜 V] {N : ℕ} (hN : N ≤ Module.finrank 𝕜 V) :
    HasCount ℂ (commDer ℝ (Module.End 𝕜 V)) (unitarySubst ℝ (Module.End 𝕜 V)) N
      (placeSeries 𝕜 N) := by
  rw [placeSeries]
  rcases RCLike.I_eq_zero_or_im_I_eq_one (K := 𝕜) with h | hI
  · rw [if_pos (finrank_eq_one_of_I_eq_zero h)]
    obtain ⟨c, hc⟩ := exists_isOrthonormalBasis_reInnerForm V h
    exact hasCount_herm_symmetric ℂ hc (isUnit_iff_ne_zero.mpr two_ne_zero) (endRestrictScalars V h)
      (reInnerForm_star V h) (hN.trans_eq (Fintype.card_fin _).symm)
  · rw [if_neg (finrank_ne_one_of_im_I_eq_one hI)]
    exact (hasCount_herm_quadratic (V := V) (isQuadratic_I fun h => by simp [h] at hI)
      (Module.finBasis 𝕜 V) (hN.trans_eq (Fintype.card_fin _).symm)).of_algHom (toComplexAlgHom hI)

end LieCohomology
