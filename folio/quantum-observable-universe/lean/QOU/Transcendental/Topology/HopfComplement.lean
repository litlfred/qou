import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Topology.Constructions

/-!
# The complement of the Hopf link in `S³`

`S³ = {(z, w) ∈ ℂ² : |z|² + |w|² = 1}` contains the Hopf link as the two great
circles `{z = 0}` and `{w = 0}`. Its complement is homeomorphic to
`S¹ × S¹ × (0, 1)` by `(z, w) ↦ (z/|z|, w/|w|, |z|²)`, with inverse
`(u, v, t) ↦ (√t · u, √(1 − t) · v)` (`hopfComplementHomeo`).

Archimedean by construction (norms, square roots), so it sits under
`QOU/Transcendental/`.
-/

namespace QOU.Transcendental.Topology.HopfComplement

open Complex

/-- The unit circle `S¹ ⊂ ℂ`. -/
abbrev S1 : Set ℂ := Metric.sphere 0 1

/-- The complement of the Hopf link in `S³ ⊂ ℂ²`. -/
def hopfComplement : Set (ℂ × ℂ) :=
  {p | ‖p.1‖ ^ 2 + ‖p.2‖ ^ 2 = 1 ∧ p.1 ≠ 0 ∧ p.2 ≠ 0}

/-- The model `S¹ × S¹ × (0, 1)`. -/
abbrev Model := S1 × S1 × Set.Ioo (0 : ℝ) 1

theorem norm_div_norm {z : ℂ} (hz : z ≠ 0) : ‖z / (‖z‖ : ℂ)‖ = 1 := by
  rw [norm_div, Complex.norm_real, norm_norm, div_self (norm_ne_zero_iff.mpr hz)]

/-- Forward map. -/
noncomputable def toModel (p : hopfComplement) : Model :=
  (⟨p.1.1 / (‖p.1.1‖ : ℂ), by simp [div_self (norm_ne_zero_iff.mpr p.2.2.1)]⟩,
   ⟨p.1.2 / (‖p.1.2‖ : ℂ), by simp [div_self (norm_ne_zero_iff.mpr p.2.2.2)]⟩,
   ⟨‖p.1.1‖ ^ 2, by
      have h1 := p.2.1
      have h2 : 0 < ‖p.1.2‖ := norm_pos_iff.mpr p.2.2.2
      have h3 : 0 < ‖p.1.1‖ := norm_pos_iff.mpr p.2.2.1
      constructor <;> nlinarith⟩)

/-- Inverse map. -/
noncomputable def ofModel (m : Model) : hopfComplement :=
  ⟨((Real.sqrt m.2.2.1 : ℂ) * m.1.1, (Real.sqrt (1 - m.2.2.1) : ℂ) * m.2.1.1), by
    obtain ⟨⟨u, hu⟩, ⟨v, hv⟩, ⟨t, ht0, ht1⟩⟩ := m
    have hu' : ‖u‖ = 1 := by simpa using hu
    have hv' : ‖v‖ = 1 := by simpa using hv
    refine ⟨?_, ?_, ?_⟩
    · simp only [norm_mul, Complex.norm_real, Real.norm_eq_abs, hu', hv', mul_one,
        sq_abs, Real.sq_sqrt ht0.le, Real.sq_sqrt (by linarith : (0:ℝ) ≤ 1 - t)]
      ring
    · refine mul_ne_zero ?_ (by rintro rfl; simp at hu')
      exact_mod_cast (Real.sqrt_pos.mpr ht0).ne'
    · refine mul_ne_zero ?_ (by rintro rfl; simp at hv')
      exact_mod_cast (Real.sqrt_pos.mpr (by linarith)).ne'⟩

theorem ofModel_toModel (p : hopfComplement) : ofModel (toModel p) = p := by
  obtain ⟨⟨z, w⟩, h1, hz, hw⟩ := p
  have hz' : (‖z‖ : ℂ) ≠ 0 := by exact_mod_cast norm_ne_zero_iff.mpr hz
  have hw' : (‖w‖ : ℂ) ≠ 0 := by exact_mod_cast norm_ne_zero_iff.mpr hw
  have e1 : Real.sqrt (‖z‖ ^ 2) = ‖z‖ := Real.sqrt_sq (norm_nonneg _)
  have e2 : Real.sqrt (1 - ‖z‖ ^ 2) = ‖w‖ := by
    rw [show 1 - ‖z‖ ^ 2 = ‖w‖ ^ 2 by linarith]; exact Real.sqrt_sq (norm_nonneg _)
  apply Subtype.ext
  simp only [ofModel, toModel, e1, e2]
  ext <;> simp only [] <;> field_simp

theorem toModel_ofModel (m : Model) : toModel (ofModel m) = m := by
  obtain ⟨⟨u, hu⟩, ⟨v, hv⟩, ⟨t, ht0, ht1⟩⟩ := m
  have hu' : ‖u‖ = 1 := by simpa using hu
  have hv' : ‖v‖ = 1 := by simpa using hv
  have hs : 0 < Real.sqrt t := Real.sqrt_pos.mpr ht0
  have hs' : 0 < Real.sqrt (1 - t) := Real.sqrt_pos.mpr (by linarith)
  have n1 : ‖(Real.sqrt t : ℂ) * u‖ = Real.sqrt t := by
    rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hs, hu', mul_one]
  have n2 : ‖(Real.sqrt (1 - t) : ℂ) * v‖ = Real.sqrt (1 - t) := by
    rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hs', hv', mul_one]
  have c1 : (Real.sqrt t : ℂ) ≠ 0 := by exact_mod_cast hs.ne'
  have c2 : (Real.sqrt (1 - t) : ℂ) ≠ 0 := by exact_mod_cast hs'.ne'
  simp only [toModel, ofModel, n1, n2]
  refine Prod.ext (Subtype.ext ?_) (Prod.ext (Subtype.ext ?_) (Subtype.ext ?_))
  · simp only []; field_simp
  · simp only []; field_simp
  · simp only []; exact Real.sq_sqrt ht0.le

theorem continuous_toModel : Continuous toModel := by
  have hz : Continuous fun p : hopfComplement => p.1.1 := continuous_fst.comp continuous_subtype_val
  have hw : Continuous fun p : hopfComplement => p.1.2 := continuous_snd.comp continuous_subtype_val
  refine Continuous.prodMk (Continuous.subtype_mk ?_ _)
    (Continuous.prodMk (Continuous.subtype_mk ?_ _) (Continuous.subtype_mk ?_ _))
  · exact hz.div (Complex.continuous_ofReal.comp hz.norm) fun p => by
      exact_mod_cast norm_ne_zero_iff.mpr p.2.2.1
  · exact hw.div (Complex.continuous_ofReal.comp hw.norm) fun p => by
      exact_mod_cast norm_ne_zero_iff.mpr p.2.2.2
  · exact hz.norm.pow 2

theorem continuous_ofModel : Continuous ofModel := by
  have hu : Continuous fun m : Model => (m.1.1 : ℂ) := continuous_subtype_val.comp continuous_fst
  have hv : Continuous fun m : Model => (m.2.1.1 : ℂ) :=
    continuous_subtype_val.comp (continuous_fst.comp continuous_snd)
  have ht : Continuous fun m : Model => (m.2.2.1 : ℝ) :=
    continuous_subtype_val.comp (continuous_snd.comp continuous_snd)
  refine Continuous.subtype_mk (Continuous.prodMk ?_ ?_) _
  · exact (Complex.continuous_ofReal.comp ht.sqrt).mul hu
  · exact (Complex.continuous_ofReal.comp (continuous_const.sub ht).sqrt).mul hv

/-- **The Hopf-link complement is `S¹ × S¹ × (0, 1)`.** -/
noncomputable def hopfComplementHomeo : hopfComplement ≃ₜ Model where
  toFun := toModel
  invFun := ofModel
  left_inv := ofModel_toModel
  right_inv := toModel_ofModel
  continuous_toFun := continuous_toModel
  continuous_invFun := continuous_ofModel

end QOU.Transcendental.Topology.HopfComplement
