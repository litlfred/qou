import QOU.Transcendental.MathlibExt.SingularModuli.Series.IsSerPow

/-!
# Power series with coefficients in a ring: `IsSer.prod`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `IsSer.prod`
-/

set_option autoImplicit false
open Filter Topology Finset

namespace MathlibExt.SingularModuli

noncomputable section

variable {A : Subring ℂ} {f g : ℂ → ℂ}

theorem IsSer.prod {ι : Type*} {s : Finset ι} {F : ι → ℂ → ℂ} (h : ∀ i ∈ s, IsSer A (F i)) :
    IsSer A fun z => ∏ i ∈ s, F i z := by
  induction s using Finset.cons_induction_on with
  | empty => simpa using isSer_const A.one_mem
  | cons i s hi ih =>
    simp only [Finset.prod_cons]
    exact (h i (by simp)).mul (ih fun j hj => h j (by simp [hj]))

end

end MathlibExt.SingularModuli
