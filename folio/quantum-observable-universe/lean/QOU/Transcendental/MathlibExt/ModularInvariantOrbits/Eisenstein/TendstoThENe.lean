import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Eisenstein.IsFormEqMulThD

/-!
# `G₄` and `G₆` in theta nullvalues: `tendsto_thE_ne`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `tendsto_thE_ne`
-/

set_option autoImplicit false
open MathlibExt.SingularModuli
open Complex hiding I
open Complex (I)
open Filter Topology Set Asymptotics EisensteinSeries
open scoped Real

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {k : ℕ} {f g : ℂ → ℂ}

theorem tendsto_thE_ne : ∃ c : ℂ, c ≠ 0 ∧ Tendsto thE (comap Complex.im atTop) (𝓝 c) := by
  have h1 : Tendsto (fun τ => 2 * serW (nome τ)) (comap Complex.im atTop) (𝓝 (2 * serW 0)) :=
    ((isSer_serW (A := ⊤)).continuousAt.tendsto.comp tendsto_nome).const_mul 2
  refine ⟨_, ?_, h1.congr' ?_⟩
  · simp [serW, serX_zero, oct]
  · filter_upwards [eventually_im_pos] with τ h
    have e : cexp (π * I * τ / 4) ^ 8 = nome τ ^ 2 := by
      rw [nome, ← Complex.exp_nat_mul, ← Complex.exp_nat_mul]; congr 1; push_cast; ring
    have ho : ∀ x : ℂ, (1 + 2 * x) ^ 8 = 1 + 2 * oct x := fun x => by rw [oct]; ring
    rw [thE, th3_eq h, th4_eq h, th2_eq h, ser3, ser3, ho, ho, mul_pow, mul_pow, e, serW]; ring

end

end MathlibExt.ModularInvariantOrbits
