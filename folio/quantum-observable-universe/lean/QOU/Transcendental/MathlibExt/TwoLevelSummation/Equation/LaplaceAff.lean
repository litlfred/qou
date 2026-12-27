import QOU.Transcendental.MathlibExt.TwoLevelSummation.Equation.AvoidsTotalEq₁

/-!
# The two transforms and their difference equations: `laplace_aff`

A step of `Equation`.

Archimedean step: T2 laplace_aff
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel.LaplaceKernel

open MeasureTheory Filter Topology Finset

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} {L : LaplaceKernel S μ}

theorem laplace_aff {w : ℂ} (hw : w ∈ L.D) {h : ℂ → ℂ} (hh : L.Bdd h) (a b : ℂ) :
    L.laplace (fun u => h u + (a + b * Complex.exp u)) w = L.laplace h w +
        (a + b * Complex.exp w) := by
  have j0 := integrable_K_mul hw (Bdd.const (L := L) a)
  have j1 : Integrable (fun t => L.K (L.ω t - w) * (b * Complex.exp (L.ω t))) μ :=
    ((integrable_exp_pow_mul hw (Bdd.const (L := L) b) 1)).congr
      (.of_forall fun t => by simp only [pow_one]; ring)
  have e : L.laplace (fun _ => a) w = a := by
    have := laplace_const_mul (L := L) a (fun _ => 1) w
    simpa only [laplace_one hw, mul_one] using this
  have j : Integrable (fun t => L.K (L.ω t - w) * (a + b * Complex.exp (L.ω t))) μ :=
    (j0.add j1).congr (.of_forall fun t => (mul_add _ _ _).symm)
  rw [laplace_add_fun h (fun u => a + b * Complex.exp u) (integrable_K_mul hw hh) j,
    laplace_add_fun (fun _ => a) (fun u => b * Complex.exp u) j0 j1, laplace_const_mul,
        laplace_exp hw, e]

end MathlibExt.TwoLevel.LaplaceKernel
