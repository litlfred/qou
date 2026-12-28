import QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking.OoEq
import QOU.Transcendental.MathlibExt.AsymptoticLinking.HelicityAsymptoticLinking

/-!
# `TrackLinking`, step 22 of 23: `n1_linking_sub_le`

Split from `QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 n1_linking_sub_le
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set Real
open scoped ENNReal
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
namespace Track
variable {G : MFlow μ} (Q : Track G) (P : ShortPaths)
variable [IsFiniteMeasure μ]

/-- **The short paths do not matter.** -/
lemma n1_linking_sub_le (hF : Integrable Q.pair (μ.prod μ)) {M : ℝ≥0∞} (hMt : M ≠ ⊤)
    (hM : ∀ a b : E3, ∫⁻ ω, Q.seg P a b ω ∂μ ≤ M)
    {S T : ℝ} (hS : 0 < S) (hT : 0 < T) :
    n1 (μ.prod μ) (fun p => Q.linking P S T p / (S * T) - Q.mean S T p) ≤
      ENNReal.ofReal (S * T)⁻¹ * (M * μ univ * ENNReal.ofReal S + M * μ univ * ENNReal.ofReal T +
        P.B * (μ.prod μ) univ) := by
  have hST : 0 < S * T := mul_pos hS hT
  have hm := Q.measurable_dens P S T
  have hms : ∀ R : Set (ℝ × ℝ), Measurable fun p => ∫⁻ q in R, ‖Q.dens P S T p q‖ₑ :=
    Q.measurable_part P S T
  set oo := Ioc 0 S ×ˢ Ioc 0 T
  set oc := Ioc 0 S ×ˢ Ioc T (T + 1)
  set co := Ioc S (S + 1) ×ˢ Ioc 0 T
  set cc := Ioc S (S + 1) ×ˢ Ioc T (T + 1)
  have boc := Q.lintegral_oc_le P hM S T
  have bco := Q.lintegral_co_le P hM S T
  have bcc : ∫⁻ p, (∫⁻ q in cc, ‖Q.dens P S T p q‖ₑ) ∂(μ.prod μ) ≤
      P.B * (μ.prod μ) univ :=
    (lintegral_mono fun p => Q.lintegral_cc_le P S T p).trans (le_of_eq (lintegral_const _))
  have hfm : ∀ r : ℝ, M * μ univ * ENNReal.ofReal r < ⊤ := fun r =>
    ENNReal.mul_lt_top (ENNReal.mul_lt_top hMt.lt_top (measure_lt_top _ _)) ENNReal.ofReal_lt_top
  have fin : ∀ R : Set (ℝ × ℝ), ∫⁻ p, (∫⁻ q in R, ‖Q.dens P S T p q‖ₑ) ∂(μ.prod μ) < ⊤ →
      ∀ᵐ p ∂(μ.prod μ), IntegrableOn (Q.dens P S T p) R := fun R hR => by
    filter_upwards [ae_lt_top (hms R) hR.ne] with p hp
    exact ⟨(hm.comp measurable_prodMk_left).aestronglyMeasurable, hp⟩
  have key : ∀ᵐ p ∂(μ.prod μ), ‖Q.linking P S T p / (S * T) - Q.mean S T p‖ₑ ≤
      ENNReal.ofReal (S * T)⁻¹ * ((∫⁻ q in oc, ‖Q.dens P S T p q‖ₑ) + (∫⁻ q in co, ‖Q.dens P S T p q‖ₑ)
        + ∫⁻ q in cc, ‖Q.dens P S T p q‖ₑ) := by
    filter_upwards [fin oo (Q.lintegral_oo_lt P hF S T), fin oc (boc.trans_lt (hfm S)),
      fin co (bco.trans_lt (hfm T)), fin cc (bcc.trans_lt (ENNReal.mul_lt_top P.B_ne.lt_top
        (measure_lt_top _ _)))] with p ioo ioc ico icc
    have hS1 : Ioc 0 (S + 1) = Ioc 0 S ∪ Ioc S (S + 1) :=
      (Ioc_union_Ioc_eq_Ioc hS.le (by linarith)).symm
    have hT1 : Ioc 0 (T + 1) = Ioc 0 T ∪ Ioc T (T + 1) :=
      (Ioc_union_Ioc_eq_Ioc hT.le (by linarith)).symm
    have hdS : Disjoint (Ioc 0 S) (Ioc S (S + 1)) := Ioc_disjoint_Ioc_of_le le_rfl
    have hdT : Disjoint (Ioc 0 T) (Ioc T (T + 1)) := Ioc_disjoint_Ioc_of_le le_rfl
    have mc : MeasurableSet cc := measurableSet_Ioc.prod measurableSet_Ioc
    have moc : MeasurableSet oc := measurableSet_Ioc.prod measurableSet_Ioc
    have hsplit : Q.linking P S T p = (∫ q in oo, Q.dens P S T p q) + (∫ q in oc, Q.dens P S T p q)
        + ((∫ q in co, Q.dens P S T p q) + ∫ q in cc, Q.dens P S T p q) := by
      rw [Q.linking_eq P, hS1, hT1, union_prod, prod_union, prod_union]
      rw [setIntegral_union _ ((measurableSet_Ioc.prod measurableSet_Ioc).union mc)
          (ioo.union ioc) (ico.union icc),
        setIntegral_union (disjoint_prod.2 (Or.inr hdT)) moc ioo ioc,
        setIntegral_union (disjoint_prod.2 (Or.inr hdT)) mc ico icc]
      rw [← prod_union, ← prod_union]
      exact disjoint_prod.2 (Or.inl hdS)
    have e : Q.linking P S T p / (S * T) - Q.mean S T p = (S * T)⁻¹ *
        ((∫ q in oc, Q.dens P S T p q) + (∫ q in co, Q.dens P S T p q)
          + ∫ q in cc, Q.dens P S T p q) := by
      rw [hsplit, Q.oo_eq P hS hT ioo]
      field_simp
      ring
    rw [e, enorm_mul, Real.enorm_eq_ofReal (inv_nonneg.2 hST.le)]
    gcongr
    refine (enorm_add_le _ _).trans (add_le_add ((enorm_add_le _ _).trans (add_le_add ?_ ?_)) ?_)
    all_goals exact enorm_integral_le_lintegral_enorm _
  refine (lintegral_mono_ae key).trans ?_
  rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top, lintegral_add_right _ (hms cc),
    lintegral_add_right _ (hms co)]
  gcongr

end Track

end MathlibExt.ArnoldSphere
