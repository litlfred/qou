import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.Probability.Independence.InfinitePi
import Mathlib.Probability.Independence.Integration
import MathlibExt.InjectionMeasurable
import MathlibExt.InjectionPairs
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.Defs
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.IIndepFunArrayLaw
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.IntegralEvalEdges

/-!
# Sums over injections: the strong law

Archimedean step: T3 `integral_mul_eq_zero`

-- Ref: [blitvic2012-clt] §3, proof of Theorem 2 (arXiv:1205.4003v1)
-/

open MeasureTheory ProbabilityTheory Filter Topology
open InjectionPairs

namespace InjectionStrongLaw

variable {I : Type*} [Fintype I] [LinearOrder I]
variable (ν : MeasureTheory.Measure ℝ) [IsProbabilityMeasure ν]

/-- Terms whose edges are disjoint are uncorrelated. -/
theorem integral_mul_eq_zero {g g' : I ↪ ℕ} (h : ∀ e e', edgeLabel g e ≠ edgeLabel g' e')
    {F F' : (Edge I → ℝ) → ℝ} (hF : Measurable F) (hF' : Measurable F')
    (h0 : ∫ z, F z ∂(Measure.pi fun _ : Edge I => ν) = 0) :
    ∫ y, F (fun e => y (edgeLabel g e)) * F' (fun e => y (edgeLabel g' e)) ∂(arrayLaw ν) = 0 := by
  let s : Finset OffDiagPair := Finset.univ.image (edgeLabel g)
  let t : Finset OffDiagPair := Finset.univ.image (edgeLabel g')
  have hst : Disjoint s t := by
    refine Finset.disjoint_left.2 fun x hx hx' => ?_
    obtain ⟨e, -, rfl⟩ := Finset.mem_image.1 hx
    obtain ⟨e', -, h2⟩ := Finset.mem_image.1 hx'
    exact h e e' h2.symm
  have hi := (iIndepFun_arrayLaw ν).indepFun_finset s t hst fun _ => measurable_pi_apply _
  let φ : (s → ℝ) → ℝ := fun z => F fun e => z ⟨edgeLabel g e, Finset.mem_image_of_mem _ (Finset.mem_univ e)⟩
  let ψ : (t → ℝ) → ℝ := fun z =>
    F' fun e => z ⟨edgeLabel g' e, Finset.mem_image_of_mem _ (Finset.mem_univ e)⟩
  have hφ : Measurable φ := hF.comp (measurable_pi_lambda _ fun _ => measurable_pi_apply _)
  have hψ : Measurable ψ := hF'.comp (measurable_pi_lambda _ fun _ => measurable_pi_apply _)
  have h2 := (hi.comp hφ hψ).integral_fun_mul_eq_mul_integral
    (hF.comp (measurable_eval_edges g)).aestronglyMeasurable
    (hF'.comp (measurable_eval_edges g')).aestronglyMeasurable
  refine h2.trans (mul_eq_zero_of_left ?_ _)
  exact (integral_eval_edges ν g hF).trans h0

end InjectionStrongLaw
