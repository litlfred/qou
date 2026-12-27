import MathlibExt.LocalWeightRatio
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Measure.Haar.Unique
import QOU.Transcendental.Confinement.CompactGaugeHaarModel

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Averaging over one link with Haar measure

For a compact group `G`, `linkAverage` packages the Haar integral over all links with the Haar
integral over a single link: `A l F` at `U` is the mean of `F` over all multiples of the link `l`
of `U`. Two facts connect them. The one-link mean is unchanged by right multiplication, because a
compact group is unimodular, so `A l F` does not depend on the link `l`. And the mean of `A l F`
over all links is the mean of `F`, by exchanging two integrals and left invariance.

Archimedean step: T3 `haar_right_invariant`
-/

namespace QOU.Transcendental.Confinement.HeatBath

open MeasureTheory Finset LocalWeightRatio
open QOU.Transcendental.Confinement.CompactGaugeHaarModel

variable {E G : Type*} [DecidableEq E] [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

theorem haar_right_invariant (G : Type*) [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G] (F : C(G, ℝ)) (a : G) : letI := borel G; haveI : BorelSpace G := ⟨rfl⟩
      ∫ g, F (g * a) ∂(Measure.haarMeasure (⊤ : TopologicalSpace.PositiveCompacts G)) =
        ∫ g, F g ∂(Measure.haarMeasure (⊤ : TopologicalSpace.PositiveCompacts G)) := by
  letI := borel G; haveI : BorelSpace G := ⟨rfl⟩
  set μ := Measure.haarMeasure (⊤ : TopologicalSpace.PositiveCompacts G) with hμ
  haveI : IsFiniteMeasure μ := inferInstanceAs (IsFiniteMeasure (Measure.haarMeasure ⊤))
  let ν := Measure.map (fun g => g * a) μ
  have hm : Measurable fun g : G => g * a := (continuous_id.mul continuous_const).measurable
  haveI : ν.IsMulLeftInvariant := inferInstance
  haveI : IsFiniteMeasure ν := inferInstance
  have h1 := Measure.isMulInvariant_eq_smul_of_compactSpace ν μ
  have h2 : Measure.haarScalarFactor ν μ = 1 := by
    have h3 := congrArg (fun m : Measure G => m Set.univ) h1
    have h4 : ν Set.univ = μ Set.univ := by
      change Measure.map _ μ Set.univ = _
      rw [Measure.map_apply hm MeasurableSet.univ, Set.preimage_univ]
    have h5 : μ Set.univ = 1 := Measure.haarMeasure_self (K₀ := ⊤)
    simp only [h4, h5, Measure.smul_apply] at h3
    have h6 : (1 : ENNReal) = (Measure.haarScalarFactor ν μ : ENNReal) := by
      simpa [ENNReal.smul_def] using h3
    exact_mod_cast h6.symm
  rw [h2, one_smul] at h1
  calc ∫ g, F (g * a) ∂μ = ∫ g, F g ∂ν :=
        (integral_map hm.aemeasurable F.continuous.aestronglyMeasurable).symm
    _ = _ := by rw [h1]

/-- The values of `F` as the link `l` of `U` is multiplied by `g`. -/
def slice (l : E) (U : E → G) (F : C(E → G, ℝ)) : C(G, ℝ) :=
  ⟨fun g => F (upd l g U), F.continuous.comp (continuous_pi fun j => by
    unfold upd
    split_ifs
    · exact continuous_id.mul continuous_const
    · exact continuous_const)⟩

/-- A mean over all links together with means over single links. -/
structure LinkAverage (E G : Type*) [DecidableEq E] [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] where
  /-- the mean over all links -/
  I : LinkMean E G
  /-- the mean over the group -/
  m : C(G, ℝ) →+ ℝ
  m_nonneg : ∀ f, 0 ≤ f → 0 ≤ m f
  m_pos : ∀ f : C(G, ℝ), (∀ g, 0 < f g) → 0 < m f
  m_smul : ∀ (k : ℝ) (f), m (algebraMap ℝ C(G, ℝ) k * f) = k * m f
  /-- the mean over one link -/
  A : E → C(E → G, ℝ) → C(E → G, ℝ)
  A_apply : ∀ l F U, A l F U = m (slice l U F)
  indep : ∀ l F U U', (∀ j, j ≠ l → U j = U' j) → A l F U = A l F U'
  I_A : ∀ l F, I.mean (A l F) = I.mean F
  I_pos : ∀ F : C(E → G, ℝ), (∀ U, 0 < F U) → 0 < I.mean F

/-- The average with Haar measure. -/
noncomputable def linkAverage (E G : Type*) [Countable E] [DecidableEq E] [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G] [FirstCountableTopology G] :
    LinkAverage E G :=
  letI := borel G; haveI : BorelSpace G := ⟨rfl⟩
  letI := borel (E → G); haveI : BorelSpace (E → G) := ⟨rfl⟩
  let μ : Measure G := Measure.haarMeasure ⊤
  haveI : IsFiniteMeasure μ := inferInstanceAs (IsFiniteMeasure (Measure.haarMeasure ⊤))
  haveI : μ.IsMulLeftInvariant := inferInstanceAs ((Measure.haarMeasure ⊤).IsMulLeftInvariant)
  haveI : IsFiniteMeasure (linkHaar E G) := inferInstanceAs (IsFiniteMeasure (Measure.haarMeasure ⊤))
  have hi : ∀ f : C(G, ℝ), Integrable f μ := fun f =>
    f.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hi' : ∀ f : C(E → G, ℝ), Integrable f (linkHaar E G) := fun f =>
    f.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have one : ∫ _ : G, (1 : ℝ) ∂μ = 1 := by
    have h : μ Set.univ = 1 := Measure.haarMeasure_self (K₀ := ⊤)
    rw [integral_const, smul_eq_mul, mul_one, Measure.real, h, ENNReal.toReal_one]
  have hc : ∀ (l : E) (F : C(E → G, ℝ)), Continuous (Function.uncurry fun (U : E → G) (g : G) =>
      F (upd l g U)) := fun l F => F.continuous.comp (continuous_pi fun j => by
    unfold upd
    split_ifs
    · exact continuous_snd.mul ((continuous_apply j).comp continuous_fst)
    · exact continuous_const.mul ((continuous_apply j).comp continuous_fst))
  { I := linkMean E G
    m :=
      { toFun := fun f => ∫ g, f g ∂μ
        map_zero' := by simp
        map_add' := fun f g => integral_add (hi f) (hi g) }
    m_nonneg := fun f hf => integral_nonneg fun U => hf U
    m_pos := fun f hf => by
      obtain ⟨g₀, -, h₀⟩ := isCompact_univ.exists_isMinOn Set.univ_nonempty f.continuous.continuousOn
      have h1 : ∫ _ : G, f g₀ ∂μ ≤ ∫ g, f g ∂μ :=
        integral_mono (integrable_const _) (hi f) fun g => h₀ (Set.mem_univ g)
      have h2 : ∫ _ : G, f g₀ ∂μ = f g₀ := by
        have := integral_const_mul (μ := μ) (f g₀) fun _ : G => (1 : ℝ)
        rw [one, mul_one] at this; simpa only [mul_one] using this
      exact lt_of_lt_of_le (hf g₀) (h2.symm.le.trans h1)
    m_smul := fun k f => integral_const_mul k fun U => f U
    A := fun l F => ⟨fun U => ∫ g, F (upd l g U) ∂μ, by
      have := continuous_parametric_integral_of_continuous (μ := μ) (hc l F) isCompact_univ
      simpa only [Measure.restrict_univ] using this⟩
    A_apply := fun l F U => rfl
    indep := fun l F U U' h => by
      change ∫ g, F (upd l g U) ∂μ = ∫ g, F (upd l g U') ∂μ
      have h1 := haar_right_invariant G (slice l U' F) (U l * (U' l)⁻¹)
      refine Eq.trans (integral_congr_ae (Filter.Eventually.of_forall fun g => ?_)) h1
      change F (upd l g U) = F (upd l (g * (U l * (U' l)⁻¹)) U')
      congr 1
      funext j
      by_cases hj : j = l
      · subst hj; simp [upd, mul_assoc]
      · simp [upd, hj, h j hj]
    I_A := fun l F => by
      change ∫ U, ∫ g, F (upd l g U) ∂μ ∂(linkHaar E G) = ∫ U, F U ∂(linkHaar E G)
      rw [integral_integral_swap_of_hasCompactSupport (hc l F) (HasCompactSupport.of_compactSpace _)]
      have h1 : ∀ g : G, ∫ U, F (upd l g U) ∂(linkHaar E G) = ∫ U, F U ∂(linkHaar E G) := fun g =>
        (linkMean E G).shift_eq (fun j => if j = l then g else 1) F
      rw [integral_congr_ae (Filter.Eventually.of_forall h1)]
      have := integral_const_mul (μ := μ) (∫ U, F U ∂(linkHaar E G)) fun _ : G => (1 : ℝ)
      rw [one, mul_one] at this; simpa only [mul_one] using this
    I_pos := fun F hF => by
      obtain ⟨U₀, -, h₀⟩ := isCompact_univ.exists_isMinOn Set.univ_nonempty F.continuous.continuousOn
      have h1 := (linkMean E G).nonneg (F - algebraMap ℝ C(E → G, ℝ) (F U₀) * 1) fun U => by
        change 0 ≤ F U - F U₀ * 1
        rw [mul_one]; exact sub_nonneg.2 (h₀ (Set.mem_univ U))
      rw [map_sub, (linkMean E G).smul, (linkMean E G).one, mul_one] at h1
      exact lt_of_lt_of_le (hF U₀) (sub_nonneg.1 h1) }

end QOU.Transcendental.Confinement.HeatBath
