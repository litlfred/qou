import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Geometry.Manifold.Algebra.LieGroup
import Mathlib.Geometry.Manifold.ContMDiffMFDeriv
import Mathlib.Algebra.Star.Unitary

/-!
# The unitary group of a finite-dimensional real star algebra is a Lie group

Let `A` be a finite-dimensional associative real algebra with a real-linear positive involution `*`
(`a* a + b* b = 0` only for `a = 0`). The group `U A = {g | g g* = 1 = g* g}` is a Lie group, with Lie algebra the skew elements
`skew A = {x | x* = -x}`. The Cayley transform `g ↦ (u - 1)(u + 1)⁻¹`, `u = g₀* g`, is a chart at
`g₀` onto `skew A`; its inverse is `x ↦ g₀ (1 + x)(1 - x)⁻¹`.

* `instLieGroup`: `U A` is a Lie group;
* `contMDiff_val`, `contMDiff_of_val`: a map to `U A` is smooth exactly when it is smooth as a map
  to `A`;
* `hasMFDerivAt_val`: the derivative of the inclusion at `1` is `x ↦ 2 x`.

For `A` the real, complex or quaternionic matrices this gives `O(n)`, `U(n)` and `Sp(n)`; the last
is used in `SpLieGroup`. The norm of `A` need not be submultiplicative (`NormedAddRing`), so that the
supremum norm on matrices is allowed; the inverse is shown to be smooth through left multiplication
(`contDiffAt_inverse`).
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace FothLeitner2003.UnitaryLie

open Set
open scoped Manifold Topology ContDiff

/-- A ring with a norm for which it is a normed group; the norm need not be submultiplicative. -/
class NormedAddRing (A : Type*) extends Norm A, Ring A, MetricSpace A where
  dist_eq : ∀ x y : A, dist x y = ‖x - y‖

instance (priority := 100) {A : Type*} [h : NormedAddRing A] : NormedAddCommGroup A :=
  { h with dist_eq := fun x y => by rw [neg_add_eq_sub, ← NormedAddRing.dist_eq, dist_comm] }

/-- The multiplication and the involution are real-linear, and the involution is positive: `a* a + b* b = 0` only for `a = 0`. -/
class RealStar (A : Type*) [NormedAddRing A] [NormedSpace ℝ A] [StarRing A] : Prop where
  smul_mul : ∀ (r : ℝ) (a b : A), (r • a) * b = r • (a * b)
  mul_smul : ∀ (r : ℝ) (a b : A), a * (r • b) = r • (a * b)
  star_smul : ∀ (r : ℝ) (a : A), star (r • a) = r • star a
  pos : ∀ a b : A, star a * a + star b * b = 0 → a = 0

variable {A : Type*} [NormedAddRing A] [NormedSpace ℝ A] [StarRing A] [RealStar A]
  [FiniteDimensional ℝ A]

/-- One-sided inverses are two-sided, since `A` has finite dimension. -/
lemma comm_one (a b : A) (h : a * b = 1) : b * a = 1 := by
  let L : A → A →ₗ[ℝ] A := fun a =>
    { toFun := (a * ·), map_add' := mul_add a, map_smul' := fun r x => RealStar.mul_smul r a x }
  have h1 : L a * L b = 1 := LinearMap.ext fun x => by
    change a * (b * x) = x; rw [← mul_assoc, h, one_mul]
  have h2 := congrArg (fun T : A →ₗ[ℝ] A => T 1) (mul_eq_one_comm.1 h1)
  have h3 : b * (a * 1) = 1 := h2
  rwa [mul_one] at h3

/-! ### Smooth maps of matrices -/

section Smooth

variable {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]

variable (A) in
/-- Multiplication of matrices as a continuous bilinear map. -/
noncomputable def mulB : A →L[ℝ] A →L[ℝ] A :=
  LinearMap.toContinuousLinearMap
    ((LinearMap.toContinuousLinearMap (𝕜 := ℝ) (E := A) (F' := A)).toLinearMap ∘ₗ
      LinearMap.mk₂ ℝ (fun a b : A => a * b) add_mul RealStar.smul_mul mul_add
        fun r a b => RealStar.mul_smul r a b)

@[simp] lemma mulB_apply (a b : A) : mulB A a b = a * b := rfl

lemma contDiffAt_mul {f g : F → A} {x : F} (hf : ContDiffAt ℝ ∞ f x)
    (hg : ContDiffAt ℝ ∞ g x) : ContDiffAt ℝ ∞ (fun y => f y * g y) x :=
  ContDiffAt.clm_apply (f := fun y => mulB A (f y))
    ((mulB A).contDiff.contDiffAt.comp x hf) hg

variable (A) in
/-- Conjugate transposition as a continuous linear map. -/
noncomputable def starL : A →L[ℝ] A :=
  LinearMap.toContinuousLinearMap
    { toFun := star, map_add' := star_add, map_smul' := RealStar.star_smul }

@[simp] lemma starL_apply (a : A) : starL A a = star a := rfl

/-- Left multiplication by an invertible matrix is an invertible operator, and its inverse is left
multiplication by the inverse. -/
lemma mulB_inverse {a : A} (ha : IsUnit a) :
    (mulB A a).IsInvertible ∧ (mulB A a).inverse = mulB A (Ring.inverse a) := by
  have h1 : (mulB A a).comp (mulB A (Ring.inverse a)) = ContinuousLinearMap.id ℝ _ := by
    ext1 x; simp [← mul_assoc, Ring.mul_inverse_cancel a ha]
  have h2 : (mulB A (Ring.inverse a)).comp (mulB A a) = ContinuousLinearMap.id ℝ _ := by
    ext1 x; simp [← mul_assoc, Ring.inverse_mul_cancel a ha]
  exact ⟨.of_inverse h1 h2, ContinuousLinearMap.inverse_eq h1 h2⟩

lemma isUnit_of_invertible {a : A} (h : (mulB A a).IsInvertible) : IsUnit a := by
  obtain ⟨e, he⟩ := h
  have h1 : a * e.symm 1 = 1 := by
    have := congrArg (fun S : A →L[ℝ] A => S (e.symm 1)) he
    simpa using this.symm
  exact ⟨⟨a, e.symm 1, h1, comm_one _ _ h1⟩, rfl⟩

lemma isOpen_isUnit : IsOpen {a : A | IsUnit a} := by
  have h : {a : A | IsUnit a} =
      mulB A ⁻¹' range ((↑) : (A ≃L[ℝ] A) → A →L[ℝ] A) :=
    ext fun a => ⟨fun h => (mulB_inverse h).1, fun h => isUnit_of_invertible h⟩
  rw [h]
  exact ContinuousLinearEquiv.isOpen.preimage (mulB A).continuous

lemma contDiffAt_inverse {f : F → A} {x : F} (hf : ContDiffAt ℝ ∞ f x)
    (hx : IsUnit (f x)) : ContDiffAt ℝ ∞ (fun y => Ring.inverse (f y)) x := by
  have h1 : ContDiffAt ℝ ∞ (fun y => (mulB A (f y)).inverse 1) x :=
    ContDiffAt.clm_apply (f := fun y => (mulB A (f y)).inverse) (g := fun _ => (1 : A))
      (ContDiffAt.comp x (g := ContinuousLinearMap.inverse) (f := fun y => mulB A (f y))
        (mulB_inverse hx).1.contDiffAt_map_inverse ((mulB A).contDiff.contDiffAt.comp x hf))
      contDiffAt_const
  refine h1.congr_of_eventuallyEq ?_
  filter_upwards [hf.continuousAt.eventually (isOpen_isUnit.mem_nhds hx)] with y hy
  rw [(mulB_inverse hy).2]; simp

end Smooth

/-! ### The Cayley transform -/

variable (A) in
/-- The skew-Hermitian matrices `𝔰𝔭_n`. -/
noncomputable def skew : Submodule ℝ A :=
  LinearMap.ker ((starL A).toLinearMap + LinearMap.id)

lemma mem_skew {x : A} : x ∈ skew A ↔ star x = -x := by
  simp [skew, eq_neg_iff_add_eq_zero]

variable (A) in
/-- The projection `a ↦ (a - a*)/2` onto the skew-Hermitian matrices. -/
noncomputable def skewP : A →L[ℝ] skew A :=
  ((1 / 2 : ℝ) • (ContinuousLinearMap.id ℝ _ - starL A)).codRestrict (skew A) fun a => by
    rw [mem_skew]; simp [RealStar.star_smul, ← smul_neg]

lemma skewP_coe {x : A} (hx : star x = -x) : (skewP A x : A) = x := by
  have : (skewP A x : A) = (1 / 2 : ℝ) • (x - star x) := rfl
  rw [this, hx, sub_neg_eq_add, ← two_smul ℝ x, smul_smul]; norm_num

lemma skewP_val (x : skew A) : skewP A (x : A) = x :=
  Subtype.ext (skewP_coe (mem_skew.1 x.2))

lemma isUnit_two : IsUnit (2 : A) := by
  have h : (2 : A) * ((1 / 2 : ℝ) • (1 : A)) = 1 := by
    rw [RealStar.mul_smul, mul_one, ← one_add_one_eq_two (R := A), ← two_smul ℝ (1 : A), smul_smul]
    norm_num
  exact ⟨⟨2, _, h, comm_one _ _ h⟩, rfl⟩

/-- `u ↦ (u - 1)(u + 1)⁻¹`. -/
noncomputable def cay (u : A) : A := (u - 1) * Ring.inverse (u + 1)

/-- `x ↦ (1 + x)(1 - x)⁻¹`. -/
noncomputable def yac (x : A) : A := (1 + x) * Ring.inverse (1 - x)

lemma cay_mul {u : A} (h : IsUnit (u + 1)) : cay u * (u + 1) = u - 1 := by
  rw [cay, mul_assoc, Ring.inverse_mul_cancel _ h, mul_one]

lemma yac_mul {x : A} (h : IsUnit (1 - x)) : yac x * (1 - x) = 1 + x := by
  rw [yac, mul_assoc, Ring.inverse_mul_cancel _ h, mul_one]

lemma star_cay {u : A} (hu : u * star u = 1) (h : IsUnit (u + 1)) :
    star (cay u) = -cay u := by
  have h1 : star (cay u) * u = cay u * -u := by
    have h2 : IsUnit (star (u + 1)) := h.star
    have hu' : star u * u = 1 := comm_one _ _ hu
    have h3 : star (u + 1) * star (cay u) = star u - 1 := by
      rw [← star_mul, cay_mul h]; simp
    have h4 : (u + 1) * cay u = u - 1 := by
      have hc : (u + 1) * (u - 1) = (u - 1) * (u + 1) := by noncomm_ring
      rw [cay, ← mul_assoc, hc, mul_assoc, Ring.mul_inverse_cancel _ h, mul_one]
    refine h2.mul_left_cancel ?_
    have h5 : star (u + 1) = star u * (u + 1) := by
      rw [mul_add, hu', mul_one, star_add, star_one, add_comm]
    calc star (u + 1) * (star (cay u) * u) = (star u - 1) * u := by rw [← mul_assoc, h3]
      _ = star u * (u - 1) * -u := by
          have e1 : (star u - 1) * u = star u * u - u := by noncomm_ring
          have e2 : star u * (u - 1) * -u = -(star u * u * u) + star u * u := by noncomm_ring
          rw [e1, e2, hu']; noncomm_ring
      _ = star (u + 1) * (cay u * -u) := by rw [h5, ← h4]; simp only [mul_assoc]
  have h6 : IsUnit u := ⟨⟨u, star u, hu, comm_one _ _ hu⟩, rfl⟩
  exact h6.mul_right_cancel (h1.trans (by simp))

lemma one_sub_cay {u : A} (h : IsUnit (u + 1)) : (1 - cay u) * (u + 1) = 2 := by
  rw [sub_mul, cay_mul h, one_mul, ← one_add_one_eq_two]; abel

lemma one_add_yac {x : A} (h : IsUnit (1 - x)) : (yac x + 1) * (1 - x) = 2 := by
  rw [add_mul, yac_mul h, one_mul, ← one_add_one_eq_two]; abel

lemma isUnit_of_mul_eq {a b c : A} (h : a * b = c) (hc : IsUnit c) : IsUnit a := by
  obtain ⟨u, rfl⟩ := hc
  have h1 : a * (b * ↑u⁻¹) = 1 := by rw [← mul_assoc, h, Units.mul_inv]
  exact ⟨⟨a, _, h1, comm_one _ _ h1⟩, rfl⟩

lemma isUnit_one_sub_cay {u : A} (h : IsUnit (u + 1)) : IsUnit (1 - cay u) :=
  isUnit_of_mul_eq (one_sub_cay h) isUnit_two

lemma isUnit_yac_add_one {x : A} (h : IsUnit (1 - x)) : IsUnit (yac x + 1) :=
  isUnit_of_mul_eq (one_add_yac h) isUnit_two

lemma yac_cay {u : A} (h : IsUnit (u + 1)) : yac (cay u) = u := by
  refine (isUnit_one_sub_cay h).mul_right_cancel (h.mul_right_cancel ?_)
  rw [yac_mul (isUnit_one_sub_cay h), mul_assoc, one_sub_cay h, add_mul, cay_mul h, mul_two, one_mul]
  abel

lemma cay_yac {x : A} (h : IsUnit (1 - x)) : cay (yac x) = x := by
  refine (isUnit_yac_add_one h).mul_right_cancel (h.mul_right_cancel ?_)
  rw [cay_mul (isUnit_yac_add_one h), mul_assoc, one_add_yac h, sub_mul, yac_mul h, mul_two, one_mul]
  abel

lemma yac_mul_star {x : A} (hx : star x = -x) (h : IsUnit (1 - x)) :
    yac x * star (yac x) = 1 := by
  have h1 : IsUnit (1 + x) := by simpa [hx] using h.star
  have h2 : star (yac x) * (1 + x) = 1 - x := by
    have := congrArg star (yac_mul h)
    simp only [star_mul, star_sub, star_add, star_one, hx, sub_neg_eq_add] at this
    -- `(1 + x) (yac x)* = 1 - x`, and `1 + x` commutes with `1 - x`
    have h3 : star (yac x) = Ring.inverse (1 + x) * (1 - x) := by
      rw [sub_eq_add_neg, ← this, ← mul_assoc, Ring.inverse_mul_cancel _ h1, one_mul]
    have hc : (1 - x) * (1 + x) = (1 + x) * (1 - x) := by noncomm_ring
    rw [h3, mul_assoc, hc, ← mul_assoc, Ring.inverse_mul_cancel _ h1, one_mul]
  refine h1.mul_right_cancel ?_
  rw [mul_assoc, h2, yac_mul h, one_mul]

/-- `1 - x` is invertible for every skew `x`, since the involution is positive. -/
lemma isUnit_one_sub {x : A} (hx : star x = -x) : IsUnit (1 - x) := by
  have h1 : Function.Injective (mulB A (1 - x)) := by
    refine (injective_iff_map_eq_zero _).2 fun y hy => ?_
    have h2 : (1 - x) * y = 0 := hy
    have h3 : x * y = y := by rw [sub_mul, one_mul, sub_eq_zero] at h2; exact h2.symm
    refine RealStar.pos y y ?_
    have h4 : star y * y = -(star y * y) := by
      calc star y * y = star (x * y) * y := by rw [h3]
        _ = -(star y * (x * y)) := by rw [star_mul, hx, mul_neg, neg_mul, mul_assoc]
        _ = -(star y * y) := by rw [h3]
    exact add_eq_zero_iff_eq_neg.2 h4
  obtain ⟨y, hy⟩ := (LinearMap.injective_iff_surjective (f := (mulB A (1 - x)).toLinearMap)).1 h1 1
  have h5 : (1 - x) * y = 1 := hy
  exact ⟨⟨_, y, h5, comm_one _ _ h5⟩, rfl⟩

lemma skew_isUnit (x : skew A) : IsUnit (1 - (x : A)) := isUnit_one_sub (mem_skew.1 x.2)

lemma contDiffAt_cay {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] {f : F → A} {x : F}
    (hf : ContDiffAt ℝ ∞ f x) (hx : IsUnit (f x + 1)) : ContDiffAt ℝ ∞ (fun y => cay (f y)) x :=
  contDiffAt_mul (hf.sub contDiffAt_const) (contDiffAt_inverse (hf.add contDiffAt_const) hx)

lemma contDiffAt_yac {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] {f : F → A} {x : F}
    (hf : ContDiffAt ℝ ∞ f x) (hx : IsUnit (1 - f x)) : ContDiffAt ℝ ∞ (fun y => yac (f y)) x :=
  contDiffAt_mul (contDiffAt_const.add hf) (contDiffAt_inverse (contDiffAt_const.sub hf) hx)

/-! ### The manifold `U A` -/

/-- The group `U A` of elements with `g g* = 1 = g* g`. -/
def U (A : Type*) [NormedAddRing A] [StarRing A] : Type _ := unitary A

noncomputable instance : Group (U A) := inferInstanceAs (Group (unitary A))
instance : TopologicalSpace (U A) := inferInstanceAs (TopologicalSpace (unitary A))

variable (A) in
/-- The inclusion of `U A` in `A`. -/
def val : U A →* A := (unitary A).subtype

lemma val_injective : Function.Injective (val A) := Subtype.val_injective
lemma val_inducing : Topology.IsInducing (val A) := Topology.IsInducing.subtypeVal
lemma val_continuous : Continuous (val A) := continuous_subtype_val
lemma val_mul_star (g : U A) : val A g * star (val A g) = 1 := g.2.2
lemma star_mul_val (g : U A) : star (val A g) * val A g = 1 := g.2.1
lemma val_inv (g : U A) : val A g⁻¹ = star (val A g) := rfl

/-- The element of `U A` given by a matrix with `g g* = 1`. -/
def mkG (g : A) (h : g * star g = 1) : U A := ⟨g, comm_one _ _ h, h⟩

@[simp] lemma val_mkG (g : A) (h : g * star g = 1) : val A (mkG g h) = g := rfl

/-- The Cayley chart at `g₀`. -/
noncomputable def chart (g₀ : U A) : OpenPartialHomeomorph (U A) (skew A) where
  toFun g := skewP A (cay (star (val A g₀) * val A g))
  invFun x := g₀ * mkG (yac (x : A)) (yac_mul_star (mem_skew.1 x.2) (skew_isUnit x))
  source := {g | IsUnit (star (val A g₀) * val A g + 1)}
  target := univ
  map_source' _ _ := mem_univ _
  map_target' x _ := by
    simp only [mem_setOf_eq]
    rw [map_mul, ← mul_assoc, star_mul_val, one_mul, val_mkG]
    exact isUnit_yac_add_one (skew_isUnit x)
  left_inv' g hg := by
    have h1 : star (cay (star (val A g₀) * val A g)) = -cay (star (val A g₀) * val A g) :=
      star_cay (val_mul_star (g₀⁻¹ * g)) hg
    apply val_injective
    rw [map_mul, val_mkG, skewP_coe h1, yac_cay hg, ← mul_assoc, val_mul_star, one_mul]
  right_inv' x _ := by
    rw [map_mul, val_mkG, ← mul_assoc, star_mul_val, one_mul, cay_yac (skew_isUnit x), skewP_val]
  open_source := isOpen_isUnit.preimage
    (f := fun g : U A => star (val A g₀) * val A g + 1)
    (((mulB A (star (val A g₀))).continuous.comp val_continuous).add continuous_const)
  open_target := isOpen_univ
  continuousOn_toFun := by
    intro g hg
    have h1 : ContDiffAt ℝ ∞ (fun a : A => skewP A (cay (star (val A g₀) * a))) (val A g) :=
      (skewP A).contDiff.contDiffAt.comp _
        (contDiffAt_cay (mulB A (star (val A g₀))).contDiff.contDiffAt hg)
    exact (h1.continuousAt.comp val_continuous.continuousAt).continuousWithinAt
  continuousOn_invFun := by
    refine Continuous.continuousOn (val_inducing.continuous_iff.2 ?_)
    exact continuous_iff_continuousAt.2 fun x => (contDiffAt_mul contDiffAt_const
      (contDiffAt_yac (skew A).subtypeL.contDiff.contDiffAt (skew_isUnit x))).continuousAt

lemma chart_apply (g₀ g : U A) : chart g₀ g = skewP A (cay (star (val A g₀) * val A g)) := rfl

lemma mem_chart_source' {g₀ g : U A} :
    g ∈ (chart g₀).source ↔ IsUnit (star (val A g₀) * val A g + 1) := Iff.rfl

lemma val_chart_symm (g₀ : U A) (x : skew A) :
    val A ((chart g₀).symm x) = val A g₀ * yac (x : A) := rfl

lemma self_mem_source (g : U A) : g ∈ (chart g).source := by
  rw [mem_chart_source', star_mul_val, one_add_one_eq_two]; exact isUnit_two

noncomputable instance : ChartedSpace (skew A) (U A) where
  atlas := range chart
  chartAt := chart
  mem_chart_source := self_mem_source
  chart_mem_atlas g := ⟨g, rfl⟩

lemma contDiffAt_val_symm (g₀ : U A) (x : skew A) :
    ContDiffAt ℝ ∞ (fun x => val A ((chart g₀).symm x)) x :=
  contDiffAt_mul (f := fun _ => val A g₀) contDiffAt_const
    (contDiffAt_yac (skew A).subtypeL.contDiff.contDiffAt (skew_isUnit x))

lemma contDiffAt_chartFun (g₀ : U A) {a : A} (ha : IsUnit (star (val A g₀) * a + 1)) :
    ContDiffAt ℝ ∞ (fun a : A => skewP A (cay (star (val A g₀) * a))) a :=
  (skewP A).contDiff.contDiffAt.comp _
    (contDiffAt_cay (mulB A (star (val A g₀))).contDiff.contDiffAt ha)

instance : IsManifold 𝓘(ℝ, skew A) ∞ (U A) := by
  refine isManifold_of_contDiffOn _ _ _ ?_
  rintro _ _ ⟨g₀, rfl⟩ ⟨g₁, rfl⟩ x hx
  simp only [modelWithCornersSelf_coe, modelWithCornersSelf_coe_symm, preimage_id, range_id,
    inter_univ] at hx
  rw [OpenPartialHomeomorph.trans_source] at hx
  have h1 := contDiffAt_val_symm g₀ x
  exact ((contDiffAt_chartFun g₁ hx.2).comp x h1).contDiffWithinAt

/-- The inclusion of `U A` in `A` is smooth. -/
theorem contMDiff_val : ContMDiff 𝓘(ℝ, skew A) 𝓘(ℝ, A) ∞ (val A) := by
  intro g
  rw [contMDiffAt_iff_source (I := 𝓘(ℝ, skew A)) (I' := 𝓘(ℝ, A)),
    contMDiffWithinAt_iff_contDiffWithinAt]
  exact (contDiffAt_val_symm g _).contDiffWithinAt

variable {E' : Type*} [NormedAddCommGroup E'] [NormedSpace ℝ E'] {H' : Type*} [TopologicalSpace H']
  {I' : ModelWithCorners ℝ E' H'} {M : Type*} [TopologicalSpace M] [ChartedSpace H' M]

/-- A map to `U A` is smooth when it is smooth as a map to `A`. -/
theorem contMDiff_of_val {f : M → U A}
    (hf : ContMDiff I' 𝓘(ℝ, A) ∞ fun x => val A (f x)) : ContMDiff I' 𝓘(ℝ, skew A) ∞ f := by
  intro x
  refine (contMDiffAt_iff_target (I := I') (I' := 𝓘(ℝ, skew A))).2
    ⟨val_inducing.continuousAt_iff.2 (hf x).continuousAt, ?_⟩
  have h1 := (contDiffAt_chartFun (f x) (self_mem_source (f x))).contMDiffAt
  exact ContMDiffAt.comp (I' := 𝓘(ℝ, A)) (f := fun x => val A (f x))
    (g := fun a : A => skewP A (cay (star (val A (f x)) * a))) x h1 (hf x)

/-- **`U A` is a Lie group.** -/
instance instLieGroup : LieGroup 𝓘(ℝ, skew A) ∞ (U A) where
  contMDiff_mul := by
    refine contMDiff_of_val (I' := 𝓘(ℝ, skew A).prod 𝓘(ℝ, skew A)) ?_
    have h1 : ContDiff ℝ ∞ fun p : A × A => p.1 * p.2 :=
      contDiff_iff_contDiffAt.2 fun p => contDiffAt_mul contDiffAt_fst contDiffAt_snd
    exact h1.contMDiff.comp ((contMDiff_val.comp contMDiff_fst).prodMk_space
      (contMDiff_val.comp contMDiff_snd))
  contMDiff_inv := contMDiff_of_val ((starL A).contDiff.contMDiff.comp contMDiff_val)

instance : IsTopologicalGroup (U A) := topologicalGroup_of_lieGroup 𝓘(ℝ, skew A) ∞

lemma chart_self (g : U A) : chart g g = 0 := by
  rw [chart_apply, star_mul_val, cay, sub_self, zero_mul, map_zero]

/-- The derivative of `x ↦ (1 + x)(1 - x)⁻¹` at `0` is `x ↦ 2 x`. -/
lemma hasFDerivAt_yac :
    HasFDerivAt (fun x : skew A => yac (x : A)) ((2 : ℝ) • (skew A).subtypeL) 0 := by
  have hs : HasFDerivAt (fun x : skew A => (x : A)) (skew A).subtypeL 0 :=
    (skew A).subtypeL.hasFDerivAt
  have hd : ContDiffAt ℝ ∞ (fun x : skew A => yac (x : A)) 0 :=
    contDiffAt_yac (skew A).subtypeL.contDiff.contDiffAt (skew_isUnit 0)
  have h3 := (hd.differentiableAt (by simp)).hasFDerivAt
  -- differentiate `yac x * (1 - x) = 1 + x`
  have h4 := (((mulB A).hasFDerivAt.comp (0 : skew A) h3).clm_apply (hs.const_sub 1))
  have h5 : HasFDerivAt (fun x : skew A => 1 + (x : A)) (skew A).subtypeL 0 :=
    hs.const_add 1
  have h6 : (fun x : skew A => 1 + (x : A)) =
      fun x : skew A => (mulB A (yac (x : A))) (1 - (x : A)) :=
    funext fun y => (yac_mul (skew_isUnit y)).symm
  have h7 := (h6 ▸ h4).unique h5
  have h8 : fderiv ℝ (fun x : skew A => yac (x : A)) 0 = (2 : ℝ) • (skew A).subtypeL := by
    ext1 v
    have h9 := congrArg (fun S : skew A →L[ℝ] A => S v) h7
    have h10 : yac (0 : A) = 1 := by simp [yac]
    simp [h10] at h9
    rw [ContinuousLinearMap.smul_apply, two_smul]
    exact eq_add_of_sub_eq (by simpa [sub_eq_add_neg, add_comm] using h9)
  rw [← h8]; exact h3

/-- The derivative of the inclusion at `1` is `x ↦ 2 x`. -/
theorem hasMFDerivAt_val : HasMFDerivAt 𝓘(ℝ, skew A) 𝓘(ℝ, A) (val A) 1
    ((2 : ℝ) • (skew A).subtypeL) := by
  refine ⟨val_continuous.continuousAt, ?_⟩
  have h0 : extChartAt 𝓘(ℝ, skew A) (1 : U A) 1 = 0 := chart_self 1
  rw [h0]
  have h2 := hasFDerivAt_yac (A := A)
  have h3 : (fun x : skew A => val A ((chart (1 : U A)).symm x)) = fun x : skew A => yac (x : A) :=
    funext fun y => by rw [val_chart_symm, map_one, one_mul]
  rw [← h3] at h2
  exact h2.hasFDerivWithinAt

end FothLeitner2003.UnitaryLie
