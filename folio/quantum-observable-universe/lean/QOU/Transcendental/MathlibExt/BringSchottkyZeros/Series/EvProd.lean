import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Series.EvInt

/-!
# Convergence of the theta constants: `Ev.prod`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `Ev.prod`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology PowerSeries BringSiegelFixedLine BringSchottkyRelation
  MathlibExt.BringSchottkyCoefficients
open MathlibExt.SingularModuli
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

variable {f g : PowerSeries ℤ} {F G : ℂ → ℂ}

theorem Ev.prod {ι : Type*} {s : Finset ι} {f : ι → PowerSeries ℤ} {F : ι → ℂ → ℂ}
    (h : ∀ i ∈ s, Ev (f i) (F i)) : Ev (∏ i ∈ s, f i) fun z => ∏ i ∈ s, F i z := by
  induction s using Finset.cons_induction_on with
  | empty => simpa using ev_int 1
  | cons i s hi ih =>
    simp only [Finset.prod_cons]
    exact (h i (Finset.mem_cons_self i s)).mul (ih fun j hj => h j (Finset.mem_cons_of_mem hj))

end

end MathlibExt.BringSchottkyZeros
