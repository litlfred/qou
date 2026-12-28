import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Series.EvProd

/-!
# Convergence of the theta constants: `Ev.norm3`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `Ev.norm3`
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

theorem Ev.norm3 {a b c : PowerSeries ℤ} {A B D : ℂ → ℂ} (ha : Ev a A) (hb : Ev b B) (hc : Ev c D) :
    Ev (norm3 a b c) fun z => norm3 (A z) (B z) (D z) := by
  have h := ((((ha.mul ha).add (hb.mul hb)).add (hc.mul hc)).sub
    ((ev_int 2).mul (((ha.mul hb).add (hb.mul hc)).add (hc.mul ha))))
  have e1 : BringSchottkyRelation.norm3 a b c =
      a * a + b * b + c * c - C 2 * (a * b + b * c + c * a) := by
    rw [BringSchottkyRelation.norm3, show (C 2 : PowerSeries ℤ) = 2 from map_ofNat _ 2]; ring
  rw [e1]
  convert h using 2
  rw [BringSchottkyRelation.norm3]; push_cast; ring

end

end MathlibExt.BringSchottkyZeros
