import QOU.Transcendental.MathlibExt.KhesinClosed.Punctures.IsVarZero

/-!
# The winding number on a disc with finitely many punctures: `IsVar.prod`

One step towards `isVar_punctured`; see `Punctures.lean`.

Archimedean step: T2 IsVar.prod
-/

set_option autoImplicit false
open Filter Topology Set Real
open QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

namespace MathlibExt.KhesinClosed

lemma IsVar.prod {ι : Type*} (Z : Finset ι) {f : ι → ℝ → Circle} {w : ι → ℝ} {s t : ℝ}
    (h : ∀ i ∈ Z, IsVar (f i) s t (w i)) :
    IsVar (fun u => ∏ i ∈ Z, f i u) s t (∑ i ∈ Z, w i) := by
  induction Z using Finset.cons_induction with
  | empty => simpa using IsVar.const 1 s t
  | cons i Z hi ih =>
    simp only [Finset.prod_cons, Finset.sum_cons]
    exact (h i (Finset.mem_cons_self i Z)).mul
      (ih fun j hj => h j (Finset.mem_cons_of_mem hj))

end MathlibExt.KhesinClosed
