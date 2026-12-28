import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Series.ProdPFormula
import MathlibExt.BringSchottkyCoefficients.Identities
import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Families.IsFamE

/-!
# Evaluation of convergent series: `evl_eq`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `evl_eq`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology PowerSeries Asymptotics BringSchottkyRelation
open MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

/-- The integral power series that converge on the unit disc. -/
def convS : Subring (PowerSeries ℤ) where
  carrier := {f | ∃ F, Ev f F}
  mul_mem' := fun ⟨_, h⟩ ⟨_, h'⟩ => ⟨_, h.mul h'⟩
  one_mem' := ⟨_, by simpa using ev_int 1⟩
  add_mem' := fun ⟨_, h⟩ ⟨_, h'⟩ => ⟨_, h.add h'⟩
  zero_mem' := ⟨_, by simpa using ev_int 0⟩
  neg_mem' := fun {f} ⟨_, h⟩ => ⟨_, by simpa using (ev_int 0).sub h⟩

/-- The sum of a convergent series at a point of the disc. -/
theorem tsum_eq_of_ev {z : ℂ} (hz : ‖z‖ < 1) {f : PowerSeries ℤ} {F : ℂ → ℂ} (h : Ev f F) :
    ∑' n, ((coeff n f : ℤ) : ℂ) * z ^ n = F z := (h z hz).tsum_eq

/-- Evaluation at a point of the disc. -/
def evl (z : ℂ) (hz : ‖z‖ < 1) : convS →+* ℂ where
  toFun f := ∑' n, ((coeff n f.1 : ℤ) : ℂ) * z ^ n
  map_one' := by simpa using tsum_eq_of_ev hz (ev_int 1)
  map_zero' := by simp
  map_mul' := fun ⟨f, F, h⟩ ⟨g, G, h'⟩ => by
    simp only [Subring.coe_mul, tsum_eq_of_ev hz h, tsum_eq_of_ev hz h',
      tsum_eq_of_ev hz (h.mul h')]
  map_add' := fun ⟨f, F, h⟩ ⟨g, G, h'⟩ => by
    simp only [Subring.coe_add, tsum_eq_of_ev hz h, tsum_eq_of_ev hz h',
      tsum_eq_of_ev hz (h.add h')]

theorem evl_eq {z : ℂ} (hz : ‖z‖ < 1) {f : PowerSeries ℤ} {F : ℂ → ℂ} (h : Ev f F) :
    evl z hz ⟨f, F, h⟩ = F z := (h z hz).tsum_eq

end

end MathlibExt.BringSchottkyZeros
