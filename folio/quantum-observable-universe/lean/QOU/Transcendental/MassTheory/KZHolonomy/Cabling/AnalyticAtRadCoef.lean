import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.EventuallyChamber

/-!
# The KZ coefficient in the radial direction

`radCoef ε` is `ε ω(cfg ε)(ζ)`, extended to `ε = 0`. It is analytic at `0`, and its value there is the residue of
the collision: `κ` times the sum of `Ω_xy` over the pairs in one cluster.

Archimedean step: T3 `analyticAt_radCoef`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open Set Filter Topology General

variable {N n : ℕ} {b : Fin N → Fin n} {ζ : Fin N → ℝ}
  {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]
  {Ω : Fin N → Fin N → A}

/-- The coefficient `ε ω(cfg ε)(ζ)`, extended to `ε = 0`. -/
noncomputable def radCoef (b : Fin N → Fin n) (ζ : Fin N → ℝ) (Ω : Fin N → Fin N → A) (κ : ℂ)
    (ε : ℂ) : A :=
  κ • General.kzOpOf Ω fun x y => if b x = b y then (if x = y then 0 else 1 : ℂ)
    else ε * (ζ x - ζ y) / ((b x : ℕ) - (b y : ℕ) + ε * (ζ x - ζ y))

/-- **The radial coefficient is analytic at cluster size `0`**, and its value is the collision residue. -/
theorem analyticAt_radCoef (κ : ℂ) : AnalyticAt ℂ (radCoef b ζ Ω κ) 0 ∧
    radCoef b ζ Ω κ 0 = κ • clusterSum b Ω := by
  constructor
  · unfold radCoef General.kzOpOf
    refine AnalyticAt.fun_const_smul (c := κ) (Finset.analyticAt_fun_sum _ fun x _ =>
      Finset.analyticAt_fun_sum _ fun y _ => AnalyticAt.fun_smul (𝕜 := ℂ) (A := ℂ) (E := ℂ) (F := A) ?_ analyticAt_const)
    by_cases h : b x = b y
    · simp only [h, if_true]; exact analyticAt_const
    · simp only [h, if_false]
      refine AnalyticAt.div (by fun_prop) (by fun_prop) ?_
      rw [zero_mul, add_zero, sub_ne_zero]
      exact fun e => h (Fin.ext (by exact_mod_cast e))
  · unfold radCoef General.kzOpOf clusterSum
    congr 1
    refine Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun y _ => ?_
    by_cases h : b x = b y <;> by_cases h' : x = y <;> simp [h, h']

end KZHolonomy.Cabling
