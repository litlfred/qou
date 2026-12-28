import QOU.Transcendental.MathlibExt.KhesinClosed.CurveRegularity.RegSmul

/-!
# Curves with a bounded derivative off a countable set, and their straightening: `Reg.sum`

One step towards `exists_straight`; see `CurveRegularity.lean`.

Archimedean step: T1 Reg.sum
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {a : ℝ} {η η' : ℝ → E3}

lemma Reg.sum {ι : Type*} (T : Finset ι) {f : ι → ℝ → E3} (h : ∀ i ∈ T, Reg a (f i)) :
    Reg a fun t => ∑ i ∈ T, f i t := by
  induction T using Finset.cons_induction with
  | empty => simpa using Reg.of_contDiff a (contDiff_const (c := (0 : E3)))
  | cons i T hi ih =>
    simp only [Finset.sum_cons]
    exact (h i (Finset.mem_cons_self i T)).add
      (ih fun j hj => h j (Finset.mem_cons_of_mem hj))

end MathlibExt.KhesinClosed
