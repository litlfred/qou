import QOU.Transcendental.QCalculus.GaroufalidisWheelerCocycleExtension.Defs

/-!
# `GaroufalidisWheelerCocycleExtension`, step 1 of 3: `regularAt_mul`

One archimedean step per module; the overview is in `GaroufalidisWheelerCocycleExtension.lean`.

Archimedean step: T2 regularAt_mul
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerSlash

open Complex
open scoped MatrixGroups


variable {P A ι : Type*} [NormedAddCommGroup P] [NormedSpace ℂ P]

/-- Products of regular functions are regular. -/
theorem regularAt_mul [Mul A] [Fintype ι] {entry : ι → ι → A → ℂ}
    (hentry : ∀ i k a b, entry i k (a * b) = ∑ l, entry i l a * entry l k b)
    {good mer : ℂ × P × ℂ → Prop} {F G : ℂ × P × ℂ → A} {x : ℂ × P × ℂ}
    (hF : RegularAt entry good mer F x) (hG : RegularAt entry good mer G x) :
    RegularAt entry good mer (fun y => F y * G y) x := by
  have sum : ∀ {f : ι → ℂ → ℂ} {z : ℂ}, (∀ l, MeromorphicAt (f l) z) →
      MeromorphicAt (fun w => ∑ l, f l w) z := by
    intro f z h
    classical
    refine Finset.induction_on (motive := fun s => MeromorphicAt (fun w => ∑ l ∈ s, f l w) z)
      Finset.univ (by simpa using MeromorphicAt.const (0 : ℂ) z) fun a s ha ih => ?_
    simpa only [Finset.sum_insert ha] using (h a).add ih
  simp only [RegularAt, hentry]
  exact ⟨fun h i k => Finset.analyticAt_fun_sum _ fun l _ => (hF.1 h i l).mul (hG.1 h l k),
    fun h i k => sum fun l => (hF.2 h i l).mul (hG.2 h l k)⟩

end QOU.QCalculus.GaroufalidisWheelerSlash
