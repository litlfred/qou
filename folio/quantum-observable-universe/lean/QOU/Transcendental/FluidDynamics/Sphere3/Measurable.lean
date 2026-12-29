import QOU.Transcendental.FluidDynamics.Sphere3.DeTurckGluck
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Measurability
import Mathlib.MeasureTheory.Function.SpecialFunctions.Inner

/-!
# The transport and the gradient of the distance on the 3-sphere are measurable

Both are given by continuous functions of the coordinates in `ℝ⁴`, outside the closed set of the
antipodal pairs.
-/

set_option autoImplicit false

open MeasureTheory

namespace QOU.FluidDynamics.DeTurckGluck

open S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

instance : SecondCountableTopology sphereSpace.M := isEmbedding_v.secondCountableTopology

/-- The parallel transport and the gradient of the distance of the 3-sphere are measurable. -/
instance : sphereSpace.IsMeasurable := by
  haveI : SecondCountableTopology S3 := isEmbedding_v.secondCountableTopology
  have hv : Continuous S3.v := isEmbedding_v.continuous
  -- a vector is measurable when its coordinates are, and conversely
  have crd : ∀ {α : Type} [MeasurableSpace α] {n : ℕ} {w : α → EuclideanSpace ℝ (Fin n)},
      Measurable w → ∀ i, Measurable fun p => w p i := fun hw i =>
    (EuclideanSpace.proj (𝕜 := ℝ) i).continuous.measurable.comp hw
  have ofc : ∀ {α : Type} [MeasurableSpace α] {n : ℕ} {w : α → EuclideanSpace ℝ (Fin n)},
      (∀ i, Measurable fun p => w p i) → Measurable w := fun hw =>
    (PiLp.continuous_toLp 2 _).measurable.comp (measurable_pi_iff.mpr hw)
  have hcomp : ∀ {α : Type} [MeasurableSpace α] {y w : α → E4}, Measurable y → Measurable w →
      Measurable fun p => comp (y p) (w p) := by
    intro α _ y w hy hw
    have h1 := crd hy
    have h2 := crd hw
    refine ofc fun i => ?_
    fin_cases i
    · exact ((((h1 1).mul (h2 0)).neg.add ((h1 0).mul (h2 1))).add ((h1 3).mul (h2 2))).sub
        ((h1 2).mul (h2 3))
    · exact ((((h1 2).mul (h2 0)).neg.sub ((h1 3).mul (h2 1))).add ((h1 0).mul (h2 2))).add
        ((h1 1).mul (h2 3))
    · exact ((((h1 3).mul (h2 0)).neg.add ((h1 2).mul (h2 1))).sub ((h1 1).mul (h2 2))).add
        ((h1 0).mul (h2 3))
  have hS : MeasurableSet {p : S3 × S3 | ⟪p.1.v, p.2.v⟫ = -1} :=
    (isClosed_eq ((hv.comp continuous_fst).inner (hv.comp continuous_snd))
      continuous_const).measurableSet
  refine ⟨?_, ?_⟩
  · change Measurable fun p : (S3 × S3) × T3 => S3.transport p.1.2 p.1.1 p.2
    have e : (fun p : (S3 × S3) × T3 => S3.transport p.1.2 p.1.1 p.2) =
        fun p => if ⟪p.1.1.v, p.1.2.v⟫ = -1 then p.2 else
          comp p.1.2.v (ambient p.1.1.v p.1.2.v (frame p.1.1.v p.2)) := by
      funext p
      split_ifs with h
      · rw [S3.transport, dif_pos h, LinearIsometryEquiv.coe_refl, id]
      · exact transport_apply (fun h1 => h ((inner_eq_neg_one_iff _ _).2 h1)) _
    have h1 : Measurable fun p : (S3 × S3) × T3 => p.1.1.v :=
      hv.measurable.comp measurable_fst.fst
    have h2 : Measurable fun p : (S3 × S3) × T3 => p.1.2.v :=
      hv.measurable.comp measurable_fst.snd
    have hf : Measurable fun p : (S3 × S3) × T3 => frame p.1.1.v p.2 := by
      have c1 := crd h1
      have c2 := crd (measurable_snd (α := S3 × S3) (β := T3))
      refine ofc fun i => ?_
      fin_cases i
      · exact (((c1 1).mul (c2 0)).neg.sub ((c1 2).mul (c2 1))).sub ((c1 3).mul (c2 2))
      · exact (((c1 0).mul (c2 0)).sub ((c1 3).mul (c2 1))).add ((c1 2).mul (c2 2))
      · exact (((c1 3).mul (c2 0)).add ((c1 0).mul (c2 1))).sub ((c1 1).mul (c2 2))
      · exact (((c1 2).mul (c2 0)).neg.add ((c1 1).mul (c2 1))).add ((c1 0).mul (c2 2))
    have ha : Measurable fun p : (S3 × S3) × T3 =>
        ambient p.1.1.v p.1.2.v (frame p.1.1.v p.2) := by
      simp only [ambient_apply]
      exact hf.sub (((h2.inner (𝕜 := ℝ) hf).fun_div (measurable_const.fun_add (h1.inner (𝕜 := ℝ) h2))).fun_smul (h1.fun_add h2))
    rw [e]
    exact Measurable.ite (measurable_fst hS) measurable_snd (hcomp h2 ha)
  · change Measurable fun p : S3 × S3 => S3.gradDist p.1 p.2
    unfold S3.gradDist
    refine Measurable.ite hS measurable_const ?_
    exact (Real.continuous_sin.comp continuous_dist).measurable.inv.smul
      (hcomp (hv.measurable.comp measurable_snd) (hv.measurable.comp measurable_fst).neg)

end QOU.FluidDynamics.DeTurckGluck
