import MathlibExt.TowerColimitStates
import HeckeTemperleyLieb.TemperleyLiebMarkovNondegenerate

/-!
# A Markov trace is a tracial functional on the Temperley–Lieb colimit

A `MarkovTower δ ε` is a family of traces `τ n` on `TL_{n+1}(δ)` with `τ (n+1) ∘ incl = τ n`. By
the colimit duality (`AlgebraTowerColimit.stateEquiv`) it is the same as one linear functional
`markovState T` on the colimit `TL_∞ = colim_n TL_{n+1}(δ)`, whose value on a level-`n` element is
`τ n` of it (`markovState_of`). That functional is tracial on the whole colimit
(`markovState_comm`): any two observables are resolved together at one finite level, where the
level trace is cyclic.

`TLSpinChainMarkovTrace.spinMarkovTower` is an instance, at every `δ = q + q⁻¹` with `q ≠ 0`,
`δ ≠ 0`.

Generic commutative ring; no measured value, no axiom.

-- Ref: [jones1983] https://doi.org/10.1007/BF01389127
-/

namespace QOU.MathlibExt.TemperleyLiebMarkov

open QOU.MathlibExt.TemperleyLieb AlgebraTowerColimit

variable {K : Type*} [CommRing K] {δ ε : K} (T : MarkovTower δ ε)

/-- The Markov traces as a compatible family on the tower. -/
def MarkovTower.family : CompatibleFamily (TLFin K δ) (incl δ) K := ⟨T.τ, T.tr_incl⟩

/-- **The Markov trace on the colimit.** -/
noncomputable def MarkovTower.markovState : Lim (TLFin K δ) (incl δ) →ₗ[K] K :=
  (stateEquiv (TLFin K δ) (incl δ) K).symm T.family

@[simp] theorem MarkovTower.markovState_of (n : ℕ) (x : TLFin K δ n) :
    T.markovState (ofₐ (TLFin K δ) (incl δ) n x) = T.τ n x := rfl

/-- Two observables of the colimit come from one common level. -/
theorem exists_common_level (x y : Lim (TLFin K δ) (incl δ)) :
    ∃ n a b, ofₐ (TLFin K δ) (incl δ) n a = x ∧ ofₐ (TLFin K δ) (incl δ) n b = y := by
  obtain ⟨i, a, rfl⟩ := exists_ofₐ (TLFin K δ) (incl δ) x
  obtain ⟨j, b, rfl⟩ := exists_ofₐ (TLFin K δ) (incl δ) y
  refine ⟨max i j, inclLE (TLFin K δ) (incl δ) i (max i j) (le_max_left i j) a,
    inclLE (TLFin K δ) (incl δ) j (max i j) (le_max_right i j) b, ?_, ?_⟩ <;>
    exact ofₐ_comp _ _ _ _

/-- **The Markov state is tracial on the whole colimit.** -/
theorem MarkovTower.markovState_comm (x y : Lim (TLFin K δ) (incl δ)) :
    T.markovState (x * y) = T.markovState (y * x) := by
  obtain ⟨n, a, b, rfl, rfl⟩ := exists_common_level x y
  rw [← map_mul, ← map_mul, T.markovState_of, T.markovState_of, T.tr_comm]

/-- The Markov state is normalised on the unit of the colimit. -/
theorem MarkovTower.markovState_one : T.markovState 1 = 1 := by
  rw [← map_one (ofₐ (TLFin K δ) (incl δ) 0), T.markovState_of, T.tr_one]

end QOU.MathlibExt.TemperleyLiebMarkov
