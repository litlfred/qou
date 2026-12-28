import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Evaluation.EvlLe

/-!
# Evaluation of convergent series: `evl_isBigO`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `evl_isBigO`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology PowerSeries Asymptotics BringSchottkyRelation
open MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

theorem evl_isBigO {f : convS} {N : ℕ} (h : X ^ N ∣ (f : PowerSeries ℤ)) {G : ℂ → ℂ}
    (hG : ∀ τ : ℂ, ∀ hτ : 0 < τ.im, G τ = evl (par 4 τ) (norm_par_lt (by norm_num) hτ) f) :
    G =O[comap Complex.im atTop] fun τ => par 4 τ ^ N := by
  obtain ⟨C, hC⟩ := evl_le h
  refine IsBigO.of_bound C ?_
  have h1 : ∀ᶠ τ : ℂ in comap Complex.im atTop, 4 ≤ τ.im :=
    (tendsto_comap (f := Complex.im)).eventually (eventually_ge_atTop _)
  filter_upwards [h1] with τ h2
  have hτ : 0 < τ.im := by linarith
  rw [hG τ hτ, norm_pow]
  refine hC _ _ ?_
  rw [norm_par]
  have : Real.exp (-(π * τ.im / (4 : ℕ))) ≤ Real.exp (-1) := by
    refine Real.exp_le_exp.2 ?_
    have := Real.two_le_pi
    push_cast
    nlinarith
  refine this.trans ?_
  rw [Real.exp_neg, one_div]
  exact inv_anti₀ two_pos (by have := Real.add_one_le_exp (1 : ℝ); linarith)

end

end MathlibExt.BringSchottkyZeros
