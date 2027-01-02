import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Series.SummableSq

/-!
# Convergence of the theta constants: `summable_sq4`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `summable_sq4`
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

theorem summable_sq4 (e : Fin 4 → ℤ) {r : ℝ} (h0 : 0 ≤ r) (h1 : r < 1) :
    Summable fun n : Fin 4 → ℤ => ∏ i, r ^ ((2 * n i + e i) ^ 2).toNat := by
  have s := fun i => summable_sq (e i) h0 h1
  have p : ∀ i, 0 ≤ fun n : ℤ => r ^ ((2 * n + e i) ^ 2).toNat := fun i n => by
    show (0 : ℝ) ≤ _; positivity
  have h := (s 0).mul_of_nonneg ((s 1).mul_of_nonneg ((s 2).mul_of_nonneg (s 3) (p 2) (p 3))
    (p 1) fun q => mul_nonneg (p 2 _) (p 3 _)) (p 0)
    fun q => mul_nonneg (p 1 _) (mul_nonneg (p 2 _) (p 3 _))
  have hi : Function.Injective fun n : Fin 4 → ℤ => (n 0, n 1, n 2, n 3) := fun a b hab => by
    simp only [Prod.mk.injEq] at hab
    funext i; fin_cases i
    exacts [hab.1, hab.2.1, hab.2.2.1, hab.2.2.2]
  refine (h.comp_injective hi).congr fun n => ?_
  simp only [Function.comp_apply, Fin.prod_univ_four, mul_assoc]

end

end MathlibExt.BringSchottkyZeros
