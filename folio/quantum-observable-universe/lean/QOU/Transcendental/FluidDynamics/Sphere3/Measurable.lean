import QOU.Transcendental.FluidDynamics.Sphere3.DeTurckGluck
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Measurability
import Mathlib.MeasureTheory.Function.SpecialFunctions.Inner

/-!
# The transport and the gradient of the distance on the 3-sphere are measurable

Both are given by continuous functions of the coordinates in `ℝ⁴`, outside the closed set of the
antipodal pairs.

Archimedean step: T2 `sphereSpace_isMeasurable`
-/

set_option autoImplicit false

open MeasureTheory Real

namespace QOU.FluidDynamics.S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

lemma continuous_v : Continuous v := isEmbedding_v.continuous

instance : SecondCountableTopology S3 := isEmbedding_v.secondCountableTopology

section

variable {α : Type*} [MeasurableSpace α] {x y v : α → E4} {a : α → T3}

lemma measurable_coord {n : ℕ} {w : α → EuclideanSpace ℝ (Fin n)} (hw : Measurable w) (i : Fin n) :
    Measurable fun p => w p i :=
  (EuclideanSpace.proj (𝕜 := ℝ) i).continuous.measurable.comp hw

lemma measurable_of_coord {n : ℕ} {w : α → EuclideanSpace ℝ (Fin n)}
    (hw : ∀ i, Measurable fun p => w p i) : Measurable w :=
  (PiLp.continuous_toLp 2 _).measurable.comp (measurable_pi_lambda _ hw)

lemma measurable_frame (hx : Measurable x) (ha : Measurable a) :
    Measurable fun p => frame (x p) (a p) := by
  have h1 := measurable_coord hx
  have h2 := measurable_coord ha
  refine measurable_of_coord fun i => ?_
  fin_cases i
  · exact (((h1 1).mul (h2 0)).neg.sub ((h1 2).mul (h2 1))).sub ((h1 3).mul (h2 2))
  · exact (((h1 0).mul (h2 0)).sub ((h1 3).mul (h2 1))).add ((h1 2).mul (h2 2))
  · exact (((h1 3).mul (h2 0)).add ((h1 0).mul (h2 1))).sub ((h1 1).mul (h2 2))
  · exact (((h1 2).mul (h2 0)).neg.add ((h1 1).mul (h2 1))).add ((h1 0).mul (h2 2))

lemma measurable_comp (hy : Measurable y) (hv : Measurable v) :
    Measurable fun p => comp (y p) (v p) := by
  have h1 := measurable_coord hy
  have h2 := measurable_coord hv
  refine measurable_of_coord fun i => ?_
  fin_cases i
  · exact ((((h1 1).mul (h2 0)).neg.add ((h1 0).mul (h2 1))).add ((h1 3).mul (h2 2))).sub
      ((h1 2).mul (h2 3))
  · exact ((((h1 2).mul (h2 0)).neg.sub ((h1 3).mul (h2 1))).add ((h1 0).mul (h2 2))).add
      ((h1 1).mul (h2 3))
  · exact ((((h1 3).mul (h2 0)).neg.add ((h1 2).mul (h2 1))).sub ((h1 1).mul (h2 2))).add
      ((h1 0).mul (h2 3))

lemma measurable_ambient (hx : Measurable x) (hy : Measurable y) (hv : Measurable v) :
    Measurable fun p => ambient (x p) (y p) (v p) := by
  simp only [ambient_apply]
  exact hv.sub (((hy.inner hv).div (measurable_const.add (hx.inner hy))).smul (hx.add hy))

end

lemma measurableSet_antipodal : MeasurableSet {p : S3 × S3 | ⟪p.1.v, p.2.v⟫ = -1} :=
  (isClosed_eq ((continuous_v.comp continuous_fst).inner (continuous_v.comp continuous_snd))
    continuous_const).measurableSet

lemma measurable_gradDist : Measurable fun p : S3 × S3 => gradDist p.1 p.2 := by
  unfold gradDist
  refine Measurable.ite measurableSet_antipodal measurable_const ?_
  have h1 : Measurable fun p : S3 × S3 => p.1.v := continuous_v.measurable.comp measurable_fst
  have h2 : Measurable fun p : S3 × S3 => p.2.v := continuous_v.measurable.comp measurable_snd
  exact (continuous_sin.comp continuous_dist).measurable.inv.smul (measurable_comp h2 h1.neg)

lemma measurable_transport :
    Measurable fun p : (S3 × S3) × T3 => transport p.1.2 p.1.1 p.2 := by
  have e : (fun p : (S3 × S3) × T3 => transport p.1.2 p.1.1 p.2) =
      fun p => if ⟪p.1.1.v, p.1.2.v⟫ = -1 then p.2 else
        comp p.1.2.v (ambient p.1.1.v p.1.2.v (frame p.1.1.v p.2)) := by
    funext p
    split_ifs with h
    · rw [transport, dif_pos h, LinearIsometryEquiv.coe_refl, id]
    · exact transport_apply (fun h1 => h ((inner_eq_neg_one_iff _ _).2 h1)) _
  have hS : MeasurableSet {p : (S3 × S3) × T3 | ⟪p.1.1.v, p.1.2.v⟫ = -1} :=
    measurable_fst measurableSet_antipodal
  have h1 : Measurable fun p : (S3 × S3) × T3 => p.1.1.v :=
    continuous_v.measurable.comp measurable_fst.fst
  have h2 : Measurable fun p : (S3 × S3) × T3 => p.1.2.v :=
    continuous_v.measurable.comp measurable_fst.snd
  rw [e]
  exact Measurable.ite hS measurable_snd
    (measurable_comp h2 (measurable_ambient h1 h2 (measurable_frame h1 measurable_snd)))

end QOU.FluidDynamics.S3

namespace QOU.FluidDynamics.DeTurckGluck

/-- The parallel transport and the gradient of the distance of the 3-sphere are measurable. -/
theorem sphereSpace_isMeasurable : sphereSpace.IsMeasurable :=
  ⟨S3.measurable_transport, S3.measurable_gradDist⟩

end QOU.FluidDynamics.DeTurckGluck
