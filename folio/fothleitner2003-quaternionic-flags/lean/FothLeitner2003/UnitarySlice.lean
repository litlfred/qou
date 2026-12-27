import FothLeitner2003.QuotientManifold
import FothLeitner2003.UnitaryLieGroup
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ContDiff

/-!
# The slice of a subgroup of the unitary group

Let `A` be a finite-dimensional real star algebra with positive involution, and let `D ⊆ A` be a star
subalgebra with a projection `E : A → D` that is left `D`-linear and commutes with the involution
(`Expectation`). For the matrices and the diagonal matrices `E` keeps the diagonal and drops the other
entries.

`subgroup E` is the group `U A ∩ D`, and `slice E` is a slice of it: the skew elements split as
`(skew A ∩ D) ⊕ skewC E`, where `skewC E` consists of the skew `x` with `E x = 0`, and by the inverse
function theorem `(s, x) ↦ c(s) c(x)`, with `c(x) = (1 + x)(1 - x)⁻¹`, is a diffeomorphism near `0`.
So the cosets of `subgroup E` form a manifold modelled on `skewC E`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace FothLeitner2003.UnitaryLie

open Set QuotientManifold
open scoped Manifold Topology ContDiff

variable {A : Type*} [NormedAddRing A] [NormedSpace ℝ A] [StarRing A] [RealStar A]
  [FiniteDimensional ℝ A]

variable (A) in
/-- A projection of `A` onto a star subalgebra `D = {a | E a = a}` that is left `D`-linear and commutes
with the involution. -/
structure Expectation where
  /-- the projection -/
  E : A →ₗ[ℝ] A
  one : E 1 = 1
  E_star : ∀ a, E (star a) = star (E a)
  idem : ∀ a, E (E a) = E a
  mul : ∀ a b, E a = a → E (a * b) = a * E b

namespace Expectation

variable (𝓔 : Expectation A)

lemma E_inv {a : A} (ha : 𝓔.E a = a) (hu : IsUnit a) : 𝓔.E (Ring.inverse a) = Ring.inverse a := by
  refine hu.mul_left_cancel ?_
  rw [← 𝓔.mul _ _ ha, Ring.mul_inverse_cancel _ hu, 𝓔.one]

lemma E_yac {x : A} (hx : 𝓔.E x = x) (hu : IsUnit (1 - x)) : 𝓔.E (yac x) = yac x := by
  have h1 : 𝓔.E (1 + x) = 1 + x := by rw [map_add, 𝓔.one, hx]
  have h2 : 𝓔.E (1 - x) = 1 - x := by rw [map_sub, 𝓔.one, hx]
  rw [yac, 𝓔.mul _ _ h1, 𝓔.E_inv h2 hu]

lemma E_cay {u : A} (hx : 𝓔.E u = u) (hu : IsUnit (u + 1)) : 𝓔.E (cay u) = cay u := by
  have h1 : 𝓔.E (u - 1) = u - 1 := by rw [map_sub, 𝓔.one, hx]
  have h2 : 𝓔.E (u + 1) = u + 1 := by rw [map_add, 𝓔.one, hx]
  rw [cay, 𝓔.mul _ _ h1, 𝓔.E_inv h2 hu]

/-- The subgroup `U A ∩ D`. -/
def subgroup : Subgroup (U A) where
  carrier := {g | 𝓔.E (val A g) = val A g}
  one_mem' := by simp only [mem_setOf_eq, map_one, 𝓔.one]
  mul_mem' := by
    intro a b ha hb
    simp only [mem_setOf_eq] at ha hb ⊢
    rw [map_mul, 𝓔.mul _ _ ha, hb]
  inv_mem' := by
    intro a ha
    simp only [mem_setOf_eq] at ha ⊢
    rw [val_inv, 𝓔.E_star, ha]

lemma mem_subgroup {g : U A} : g ∈ 𝓔.subgroup ↔ 𝓔.E (val A g) = val A g := Iff.rfl

/-- `E` on the skew elements. -/
noncomputable def ed : skew A →L[ℝ] skew A :=
  LinearMap.toContinuousLinearMap ((𝓔.E ∘ₗ (skew A).subtype).codRestrict (skew A) fun x => by
    rw [mem_skew]
    change star (𝓔.E x) = -𝓔.E x
    rw [← 𝓔.E_star, mem_skew.1 x.2, map_neg])

lemma ed_coe (x : skew A) : (𝓔.ed x : A) = 𝓔.E x := rfl

lemma ed_ed (x : skew A) : 𝓔.ed (𝓔.ed x) = 𝓔.ed x := Subtype.ext (𝓔.idem _)

/-- The skew `x` with `E x = 0`. -/
noncomputable def skewC : Submodule ℝ (skew A) := LinearMap.ker 𝓔.ed.toLinearMap

lemma mem_skewC {x : skew A} : x ∈ 𝓔.skewC ↔ 𝓔.ed x = 0 := Iff.rfl

/-- `x ↦ x - E x`. -/
noncomputable def q : skew A →L[ℝ] 𝓔.skewC :=
  (ContinuousLinearMap.id ℝ (skew A) - 𝓔.ed).codRestrict 𝓔.skewC fun x => by
    rw [mem_skewC, ContinuousLinearMap.sub_apply, map_sub]
    change 𝓔.ed x - 𝓔.ed (𝓔.ed x) = 0
    rw [ed_ed, sub_self]

lemma q_coe (x : skew A) : (𝓔.q x : skew A) = x - 𝓔.ed x := rfl

end Expectation

/-- `c(x) = (1 + x)(1 - x)⁻¹` as an element of `U A`. -/
noncomputable def cg (x : skew A) : U A :=
  mkG (yac (x : A)) (yac_mul_star (mem_skew.1 x.2) (skew_isUnit x))

lemma val_cg (x : skew A) : val A (cg x) = yac (x : A) := rfl

lemma cg_zero : cg (0 : skew A) = 1 := val_injective (by simp [val_cg, yac])

lemma cg_chart {g : U A} (hg : g ∈ (chart (1 : U A)).source) : cg (chart 1 g) = g := by
  have h := (chart (1 : U A)).left_inv hg
  refine Eq.trans ?_ h
  exact val_injective (by rw [val_chart_symm, map_one, one_mul, val_cg])

lemma contMDiff_cg : ContMDiff 𝓘(ℝ, skew A) 𝓘(ℝ, skew A) ∞ (cg (A := A)) :=
  contMDiff_of_val (I' := 𝓘(ℝ, skew A)) (contDiff_iff_contDiffAt.2 fun x =>
    contDiffAt_yac (skew A).subtypeL.contDiff.contDiffAt (skew_isUnit x)).contMDiff

lemma contMDiffAt_chart {g : U A} (hg : g ∈ (chart (1 : U A)).source) :
    ContMDiffAt 𝓘(ℝ, skew A) 𝓘(ℝ, skew A) ∞ (chart (1 : U A)) g :=
  contMDiffAt_of_mem_maximalAtlas
    (IsManifold.subset_maximalAtlas (I := 𝓘(ℝ, skew A)) (n := ∞) ⟨1, rfl⟩) hg

namespace Expectation

variable (𝓔 : Expectation A)

lemma cg_mem {x : skew A} (hx : 𝓔.ed x = x) : cg x ∈ 𝓔.subgroup :=
  𝓔.E_yac (congrArg Subtype.val hx) (skew_isUnit x)

lemma ed_chart {g : U A} (hg : g ∈ (chart (1 : U A)).source) (h : g ∈ 𝓔.subgroup) :
    𝓔.ed (chart 1 g) = chart 1 g := by
  have h0 : IsUnit (val A g + 1) := by
    have := mem_chart_source'.1 hg; rwa [map_one, star_one, one_mul] at this
  have h1 : (chart 1 g : A) = cay (val A g) := by
    have := chart_apply (1 : U A) g
    rw [map_one, star_one, one_mul] at this
    rw [this, skewP_coe (star_cay (val_mul_star g) h0)]
  refine Subtype.ext ?_
  rw [ed_coe, h1]; exact 𝓔.E_cay h h0

/-- `(s + x) ↦ c(s) c(x)` for `s ∈ D` and `x ∈ skewC`. -/
noncomputable def Ψ (z : skew A) : U A := cg (𝓔.ed z) * cg (𝓔.q z : skew A)

lemma contMDiff_Ψ : ContMDiff 𝓘(ℝ, skew A) 𝓘(ℝ, skew A) ∞ 𝓔.Ψ :=
  (contMDiff_cg.comp 𝓔.ed.contDiff.contMDiff).mul
    (contMDiff_cg.comp ((𝓔.skewC.subtypeL.comp 𝓔.q).contDiff.contMDiff))

lemma Ψ_add {s y : skew A} (hs : 𝓔.ed s = s) (hy : 𝓔.ed y = 0) : 𝓔.Ψ (s + y) = cg s * cg y := by
  have h : 𝓔.ed (s + y) = s := by rw [map_add, hs, hy, add_zero]
  rw [Ψ, q_coe, h, add_sub_cancel_left]

lemma Ψ_of_mem {y : skew A} (hy : 𝓔.ed y = 0) : 𝓔.Ψ y = cg y := by
  have := 𝓔.Ψ_add (s := 0) (map_zero _) hy
  rwa [zero_add, cg_zero, one_mul] at this

lemma Ψ_zero : 𝓔.Ψ 0 = 1 := by rw [𝓔.Ψ_of_mem (map_zero _), cg_zero]

/-- `Ψ` in the Cayley chart at `1`. -/
noncomputable def φ (z : skew A) : skew A := chart 1 (𝓔.Ψ z)

lemma isOpen_dom : IsOpen (𝓔.Ψ ⁻¹' (chart (1 : U A)).source) :=
  (chart (1 : U A)).open_source.preimage 𝓔.contMDiff_Ψ.continuous

lemma zero_mem_dom : (0 : skew A) ∈ 𝓔.Ψ ⁻¹' (chart (1 : U A)).source := by
  rw [mem_preimage, Ψ_zero]; exact self_mem_source 1

lemma contDiffAt_φ {z : skew A} (hz : 𝓔.Ψ z ∈ (chart (1 : U A)).source) :
    ContDiffAt ℝ ∞ 𝓔.φ z :=
  (ContMDiffAt.comp z (contMDiffAt_chart hz) (𝓔.contMDiff_Ψ z)).contDiffAt

/-- The derivative of `Ψ` in the chart is the identity at `0`. -/
lemma hasFDerivAt_φ : HasFDerivAt 𝓔.φ (ContinuousLinearMap.id ℝ (skew A)) 0 := by
  have h1 := ((𝓔.contDiffAt_φ 𝓔.zero_mem_dom).differentiableAt (by simp)).hasFDerivAt
  have h0 : 𝓔.φ 0 = 0 := by
    have : 𝓔.φ 0 = chart 1 (1 : U A) := congrArg _ 𝓔.Ψ_zero
    rw [this, chart_self]
  have hy := hasFDerivAt_yac (A := A)
  -- both sides of `c(φ z) = Ψ z`
  have h2 : HasFDerivAt (fun z => yac ((𝓔.φ z : skew A) : A))
      (((2 : ℝ) • (skew A).subtypeL).comp (fderiv ℝ 𝓔.φ 0)) 0 :=
    HasFDerivAt.comp (g := fun x : skew A => yac (x : A)) 0 (by rw [h0]; exact hy) h1
  have h3 : HasFDerivAt (fun z : skew A => yac ((𝓔.ed z : skew A) : A))
      (((2 : ℝ) • (skew A).subtypeL).comp 𝓔.ed) 0 :=
    HasFDerivAt.comp (g := fun x : skew A => yac (x : A)) 0 (by rw [map_zero]; exact hy)
      𝓔.ed.hasFDerivAt
  have h4 : HasFDerivAt (fun z : skew A => yac (((𝓔.q z : skew A)) : A))
      (((2 : ℝ) • (skew A).subtypeL).comp (𝓔.skewC.subtypeL.comp 𝓔.q)) 0 :=
    HasFDerivAt.comp (g := fun x : skew A => yac (x : A)) (f := 𝓔.skewC.subtypeL.comp 𝓔.q) 0
      (by rw [map_zero]; exact hy) (𝓔.skewC.subtypeL.comp 𝓔.q).hasFDerivAt
  have h5 := ((mulB A).hasFDerivAt.comp (0 : skew A) h3).clm_apply h4
  have h6 : (fun z => yac ((𝓔.φ z : skew A) : A)) =ᶠ[𝓝 0] fun z =>
      (mulB A (yac ((𝓔.ed z : skew A) : A))) (yac (((𝓔.q z : skew A)) : A)) := by
    filter_upwards [𝓔.isOpen_dom.mem_nhds 𝓔.zero_mem_dom] with z hz
    exact congrArg (val A) (cg_chart hz)
  have h7 := (h5.congr_of_eventuallyEq h6).unique h2
  have h8 : fderiv ℝ 𝓔.φ 0 = ContinuousLinearMap.id ℝ (skew A) := by
    ext1 v
    have h9 := congrArg (fun S : skew A →L[ℝ] A => S v) h7
    have h10 : yac (0 : A) = 1 := by simp [yac]
    have h11 : yac ((𝓔.ed 0 : skew A) : A) * ((2 : ℝ) • ((𝓔.q v : skew A) : A)) +
        ((2 : ℝ) • ((𝓔.ed v : skew A) : A)) * yac ((𝓔.q 0 : skew A) : A)
        = (2 : ℝ) • ((fderiv ℝ 𝓔.φ 0 v : skew A) : A) := h9
    have h12 : ((𝓔.ed 0 : skew A) : A) = 0 := by rw [map_zero]; rfl
    have h13 : ((𝓔.q 0 : skew A) : A) = 0 := by rw [map_zero]; rfl
    rw [h12, h13, h10] at h11
    rw [one_mul, mul_one, ← smul_add] at h11
    refine Subtype.ext ((smul_right_injective A (two_ne_zero (α := ℝ)) h11).symm.trans ?_)
    rw [← Submodule.coe_add, q_coe, sub_add_cancel]; rfl
  rw [← h8]; exact h1

/-! ### The local inverse and the slice -/

/-- There is a smooth map `R` near `1` with `Ψ (R g) = g`, and `Ψ` is injective near `0`. -/
lemma exists_local_inverse : ∃ (O : Set (skew A)) (T : Set (U A)) (R : U A → skew A),
    IsOpen O ∧ IsOpen T ∧ 0 ∈ O ∧ (∀ z ∈ O, 𝓔.Ψ z ∈ T ∧ R (𝓔.Ψ z) = z) ∧
    ∀ g ∈ T, R g ∈ O ∧ 𝓔.Ψ (R g) = g ∧ ContMDiffAt 𝓘(ℝ, skew A) 𝓘(ℝ, skew A) ∞ R g := by
  have hd := 𝓔.contDiffAt_φ 𝓔.zero_mem_dom
  have h0 : HasFDerivAt 𝓔.φ ((ContinuousLinearEquiv.refl ℝ (skew A) : skew A ≃L[ℝ] skew A) :
      skew A →L[ℝ] skew A) 0 := 𝓔.hasFDerivAt_φ
  let e := hd.toOpenPartialHomeomorph 𝓔.φ h0 (by simp)
  have he : ∀ z, e z = 𝓔.φ z := fun z => rfl
  have he0 : (0 : skew A) ∈ e.source := hd.mem_toOpenPartialHomeomorph_source h0 (by simp)
  -- the points where the derivative is invertible
  have hinv : ∀ᶠ z in 𝓝 (0 : skew A), (fderiv ℝ 𝓔.φ z).IsInvertible := by
    have h1 : ContinuousAt (fderiv ℝ 𝓔.φ) 0 :=
      (hd.fderiv_right (m := 0) (by simp)).continuousAt
    refine h1.eventually (ContinuousLinearEquiv.isOpen.mem_nhds ?_)
    rw [𝓔.hasFDerivAt_φ.fderiv]
    exact ⟨ContinuousLinearEquiv.refl ℝ (skew A), rfl⟩
  obtain ⟨O₁, hO₁, hO₁o, hO₁0⟩ := eventually_nhds_iff.1 hinv
  let O : Set (skew A) := (e.source ∩ O₁) ∩ 𝓔.Ψ ⁻¹' (chart (1 : U A)).source
  have hO : IsOpen O := (e.open_source.inter hO₁o).inter 𝓔.isOpen_dom
  let T : Set (U A) := (chart (1 : U A)).source ∩ chart (1 : U A) ⁻¹' (e.target ∩ e.symm ⁻¹' O)
  have hT : IsOpen T := (chart (1 : U A)).isOpen_inter_preimage (e.symm.isOpen_inter_preimage hO)
  refine ⟨O, T, fun g => e.symm (chart 1 g), hO, hT, ⟨⟨he0, hO₁0⟩, 𝓔.zero_mem_dom⟩, ?_, ?_⟩
  · intro z hz
    have h2 : e.symm (chart 1 (𝓔.Ψ z)) = z := e.left_inv hz.1.1
    refine ⟨⟨hz.2, e.map_source hz.1.1, ?_⟩, h2⟩
    change e.symm (chart 1 (𝓔.Ψ z)) ∈ O
    rw [h2]; exact hz
  · rintro g ⟨hg, hg1, hg2⟩
    have hg2 : e.symm (chart 1 g) ∈ O := hg2
    have h3 : chart 1 (𝓔.Ψ (e.symm (chart 1 g))) = chart (1 : U A) g := e.right_inv hg1
    refine ⟨hg2, (chart (1 : U A)).injOn hg2.2 hg h3, ?_⟩
    obtain ⟨L, hL⟩ := hO₁ _ hg2.1.2
    have h4 := 𝓔.contDiffAt_φ hg2.2
    have h5 : HasFDerivAt e (L : skew A →L[ℝ] skew A) (e.symm (chart 1 g)) := by
      rw [hL]; exact (h4.differentiableAt (by simp)).hasFDerivAt
    exact ContMDiffAt.comp g (e.contDiffAt_symm hg1 h5 h4).contMDiffAt (contMDiffAt_chart hg)

/-- An open neighbourhood `B` of `0` in `skewC` such that `c` maps `B` injectively to the cosets of
`subgroup E`. -/
lemma exists_ball {O : Set (skew A)} {R : U A → skew A} (hO : IsOpen O) (h0 : 0 ∈ O)
    (hR : ∀ z ∈ O, R (𝓔.Ψ z) = z) : ∃ B : Set 𝓔.skewC, IsOpen B ∧ 0 ∈ B ∧ (∀ x ∈ B, (x : skew A) ∈ O) ∧
      ∀ x ∈ B, ∀ y ∈ B, ∀ σ ∈ 𝓔.subgroup, σ * cg (y : skew A) = cg (x : skew A) → x = y := by
  have hc : Continuous fun x : 𝓔.skewC => cg (x : skew A) :=
    contMDiff_cg.continuous.comp continuous_subtype_val
  have hδ : Continuous fun p : 𝓔.skewC × 𝓔.skewC => cg (p.1 : skew A) * (cg (p.2 : skew A))⁻¹ :=
    (hc.comp continuous_fst).mul (hc.comp continuous_snd).inv
  have hδ0 : cg (((0 : 𝓔.skewC × 𝓔.skewC).1 : 𝓔.skewC) : skew A) *
      (cg (((0 : 𝓔.skewC × 𝓔.skewC).2 : 𝓔.skewC) : skew A))⁻¹ = 1 := by
    simp [cg_zero]
  have h1 : ∀ᶠ p : 𝓔.skewC × 𝓔.skewC in 𝓝 0,
      cg (p.1 : skew A) * (cg (p.2 : skew A))⁻¹ ∈ (chart (1 : U A)).source :=
    hδ.continuousAt.eventually ((chart (1 : U A)).open_source.mem_nhds
      (by change cg _ * (cg _)⁻¹ ∈ _; rw [hδ0]; exact self_mem_source 1))
  have h2 : ContinuousAt (fun p : 𝓔.skewC × 𝓔.skewC =>
      chart 1 (cg (p.1 : skew A) * (cg (p.2 : skew A))⁻¹) + (p.2 : skew A)) 0 := by
    refine ContinuousAt.add ?_ (continuous_subtype_val.comp continuous_snd).continuousAt
    refine ContinuousAt.comp (g := chart (1 : U A)) ?_ hδ.continuousAt
    rw [hδ0]; exact (chart (1 : U A)).continuousAt (self_mem_source 1)
  have h3 : ∀ᶠ p : 𝓔.skewC × 𝓔.skewC in 𝓝 0,
      chart 1 (cg (p.1 : skew A) * (cg (p.2 : skew A))⁻¹) + (p.2 : skew A) ∈ O := by
    refine h2.eventually (hO.mem_nhds ?_)
    change chart 1 (cg _ * (cg _)⁻¹) + _ ∈ O
    rw [hδ0, chart_self, zero_add]
    exact h0
  obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.1 (h1.and h3)
  have h4 : u ∩ v ∩ (Subtype.val ⁻¹' O) ∈ 𝓝 (0 : 𝓔.skewC) :=
    Filter.inter_mem (Filter.inter_mem hu hv)
      ((hO.preimage continuous_subtype_val).mem_nhds (by simpa using h0))
  obtain ⟨B, hB, hBo, hB0⟩ := mem_nhds_iff.1 h4
  refine ⟨B, hBo, hB0, fun x hx => (hB hx).2, fun x hx y hy σ hσ h => ?_⟩
  obtain ⟨h5, h6⟩ := huv (mk_mem_prod (hB hx).1.1 (hB hy).1.2)
  have h7 : cg (x : skew A) * (cg (y : skew A))⁻¹ = σ := by rw [← h, mul_inv_cancel_right]
  simp only [h7] at h5 h6
  have h8 := 𝓔.ed_chart h5 hσ
  have hx0 : 𝓔.ed (x : skew A) = 0 := x.2
  have hy0 : 𝓔.ed (y : skew A) = 0 := y.2
  have h9 : 𝓔.Ψ (chart 1 σ + (y : skew A)) = 𝓔.Ψ (x : skew A) := by
    rw [𝓔.Ψ_add h8 hy0, 𝓔.Ψ_of_mem hx0, cg_chart h5, h]
  have h10 : chart 1 σ + (y : skew A) = (x : skew A) := by
    rw [← hR _ h6, h9, hR _ (hB hx).2]
  have h11 := congrArg 𝓔.ed h10
  rw [map_add, h8, hx0, hy0, add_zero] at h11
  rw [h11, zero_add] at h10
  exact Subtype.ext h10.symm

/-- **The slice of `U A ∩ D` in `U A`.** -/
theorem exists_slice : Nonempty (Slice 𝓘(ℝ, skew A) 𝓔.subgroup 𝓔.skewC) := by
  obtain ⟨O, T, R, hO, hT, h0, hR, hR'⟩ := 𝓔.exists_local_inverse
  obtain ⟨B, hB, hB0, hBO, hinj⟩ := 𝓔.exists_ball hO h0 fun z hz => (hR z hz).2
  let W : Set (U A) := {g | ∃ x ∈ B, ∃ σ ∈ 𝓔.subgroup, σ * g = cg (x : skew A)}
  -- near a point of `W` the coordinate is given by the local inverse
  have hloc : ∀ g ∈ W, ∃ r : U A → 𝓔.skewC, ContMDiffAt 𝓘(ℝ, skew A) 𝓘(ℝ, 𝓔.skewC) ∞ r g ∧
      ∀ᶠ h in 𝓝 g, r h ∈ B ∧ ∃ σ ∈ 𝓔.subgroup, σ * h = cg (r h : skew A) := by
    rintro g ⟨x, hx, σ, hσ, h⟩
    have hx0 : 𝓔.ed (x : skew A) = 0 := x.2
    have h1 : σ * g = 𝓔.Ψ (x : skew A) := by rw [h, 𝓔.Ψ_of_mem hx0]
    have h2 : σ * g ∈ T := by rw [h1]; exact (hR _ (hBO x hx)).1
    have hm : ContMDiff 𝓘(ℝ, skew A) 𝓘(ℝ, skew A) ∞ (σ * · : U A → U A) := contMDiff_mul_left
    have h3 : ContMDiffAt 𝓘(ℝ, skew A) 𝓘(ℝ, 𝓔.skewC) ∞ (fun h => 𝓔.q (R (σ * h))) g :=
      ContMDiffAt.comp (I' := 𝓘(ℝ, skew A)) g (𝓔.q.contDiff.contMDiff _)
        (ContMDiffAt.comp g (hR' _ h2).2.2 (hm g))
    refine ⟨_, h3, ?_⟩
    have h4 : 𝓔.q (R (σ * g)) = x := by
      rw [h1, (hR _ (hBO x hx)).2]
      refine Subtype.ext ?_
      rw [q_coe, hx0, sub_zero]
    have h5 := h3.continuousAt.eventually (hB.mem_nhds (h4.symm ▸ hx : 𝓔.q (R (σ * g)) ∈ B))
    have h6 := hm.continuous.continuousAt.eventually (hT.mem_nhds h2)
    filter_upwards [h5, h6] with k hk hk'
    refine ⟨hk, (cg (𝓔.ed (R (σ * k))))⁻¹ * σ,
      𝓔.subgroup.mul_mem (𝓔.subgroup.inv_mem (𝓔.cg_mem (𝓔.ed_ed _))) hσ, ?_⟩
    have h7 : cg (𝓔.ed (R (σ * k))) * cg (𝓔.q (R (σ * k)) : skew A) = σ * k := (hR' _ hk').2.1
    rw [mul_assoc]; exact inv_mul_eq_iff_eq_mul.2 h7.symm
  have hW : IsOpen W := isOpen_iff_mem_nhds.2 fun g hg => by
    obtain ⟨r, -, h⟩ := hloc g hg
    filter_upwards [h] with k hk
    exact ⟨r k, hk⟩
  have hβ : ∀ g : U A, ∃ x : 𝓔.skewC, g ∈ W → x ∈ B ∧ ∃ σ ∈ 𝓔.subgroup, σ * g = cg (x : skew A) :=
    fun g => by
      by_cases hg : g ∈ W
      · obtain ⟨x, hx⟩ := hg; exact ⟨x, fun _ => hx⟩
      · exact ⟨0, fun h => (hg h).elim⟩
  choose β hβ using hβ
  -- the coordinate is determined by the coset
  have huniq : ∀ g ∈ W, ∀ x ∈ B, ∀ σ ∈ 𝓔.subgroup, σ * g = cg (x : skew A) → β g = x := by
    intro g hg x hx σ hσ h
    obtain ⟨h1, τ, hτ, h2⟩ := hβ g hg
    refine hinj _ h1 _ hx (τ * σ⁻¹) (𝓔.subgroup.mul_mem hτ (𝓔.subgroup.inv_mem hσ)) ?_
    rw [← h, ← h2, mul_assoc, inv_mul_cancel_left]
  have hmul : ∀ σ ∈ 𝓔.subgroup, ∀ g ∈ W, σ * g ∈ W := by
    rintro σ hσ g ⟨x, hx, τ, hτ, h⟩
    exact ⟨x, hx, τ * σ⁻¹, 𝓔.subgroup.mul_mem hτ (𝓔.subgroup.inv_mem hσ), by
      rw [mul_assoc, inv_mul_cancel_left, h]⟩
  have hs : ∀ x ∈ B, cg (x : skew A) ∈ W := fun x hx => ⟨x, hx, 1, 𝓔.subgroup.one_mem, one_mul _⟩
  exact ⟨{
    W := W
    B := B
    β := β
    s := fun x => cg (x : skew A)
    isOpen_W := hW
    isOpen_B := hB
    one_mem := ⟨0, hB0, 1, 𝓔.subgroup.one_mem, by simp [cg_zero]⟩
    mul_mem := hmul
    β_mul := fun σ hσ g hg => by
      obtain ⟨h1, τ, hτ, h2⟩ := hβ g hg
      exact huniq _ (hmul σ hσ g hg) _ h1 (τ * σ⁻¹)
        (𝓔.subgroup.mul_mem hτ (𝓔.subgroup.inv_mem hσ)) (by rw [mul_assoc, inv_mul_cancel_left, h2])
    s_mem := hs
    β_s := fun x hx => huniq _ (hs x hx) x hx 1 𝓔.subgroup.one_mem (one_mul _)
    β_mem := fun g hg => (hβ g hg).1
    s_β := fun g hg => by
      obtain ⟨-, σ, hσ, h⟩ := hβ g hg
      rw [← h, mul_inv_cancel_right]; exact hσ
    smooth_β := fun g hg => by
      obtain ⟨r, h1, h2⟩ := hloc g hg
      refine (h1.congr_of_eventuallyEq ?_).contMDiffWithinAt
      filter_upwards [h2, hW.mem_nhds hg] with k hk hkW
      obtain ⟨h3, σ, hσ, h4⟩ := hk
      exact huniq k hkW _ h3 σ hσ h4
    smooth_s := (contMDiff_cg.comp 𝓔.skewC.subtypeL.contDiff.contMDiff).contMDiffOn }⟩

end Expectation

end FothLeitner2003.UnitaryLie
