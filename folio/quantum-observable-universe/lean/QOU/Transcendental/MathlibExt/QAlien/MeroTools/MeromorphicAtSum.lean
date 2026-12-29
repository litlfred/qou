import QOU.Transcendental.MathlibExt.QAlien.MeroTools.MeromorphicAtClm

/-!
# Meromorphic functions with values in an algebra: `meromorphicAt_sum`

A step of `MeroTools`.

Archimedean step: T1 meromorphicAt_sum
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] {B : Type*} [NormedRing B]
  [NormedAlgebra ℂ B]

/-- A finite sum of meromorphic functions is meromorphic. -/
theorem meromorphicAt_sum {ι : Type*} {s : Finset ι} {f : ι → ℂ → E} {x : ℂ}
    (h : ∀ i ∈ s, MeromorphicAt (f i) x) : MeromorphicAt (fun z => ∑ i ∈ s, f i z) x := by
  induction s using Finset.cons_induction with
  | empty => simpa using MeromorphicAt.const (0 : E) x
  | cons a s ha ih =>
    simp only [Finset.sum_cons]
    exact (h a (Finset.mem_cons_self a s)).add (ih fun i hi => h i (Finset.mem_cons_of_mem hi))

end MathlibExt.QAlien
