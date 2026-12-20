/-
Copyright (c) 2026 litlfred. All rights reserved.

# The Markov trace of the Borromean braid, computed in `H₃(q)`

`prop:borromean-markov-trace-closed-form`. The Borromean braid
`β_Bor = (σ₁⁻¹σ₂)³` (here `(σ₀⁻¹σ₁)³`, generators indexed from 0) is
multiplied out in the normal-form algebra of
`HeckeTemperleyLieb.MarkovTraceOnHecke` (`σ² = hσ + 1`, so
`σ⁻¹ = σ − h`), and its Markov trace `trM z h` is evaluated at the
paper's Markov parameter, `(q² + 1) z = q³`, with `h = q − q⁻¹`
written ring-first as `h = q − qi`, `q · qi = 1`. The result is the
closed form `(h² + 4) · tr_M(β_Bor) = 4 + h² − 3h⁴ − h⁶`.

No Jones polynomial enters: the trace is computed from the Hecke
relation and the Markov property alone.
-/
import HeckeTemperleyLieb.MarkovTraceOnHecke
import Mathlib.Tactic.LinearCombination

namespace QOU.MassTheory.Backing.BorromeanHeckeTrace

open QOU.Machinery.H3

variable {R : Type*} [CommRing R]

/-- The unit `1 ∈ H₃(q)` in normal-form coordinates. -/
def nfOne : Fin 6 → R := ![1, 0, 0, 0, 0, 0]

/-- Right multiplication by `σ₀⁻¹ = σ₀ − h`. -/
def mulσ₀inv (h : R) (v : Fin 6 → R) : Fin 6 → R := mulσ₀ h v - h • v

/-- Right multiplication by `σ₀⁻¹ σ₁`. -/
def mulStep (h : R) (v : Fin 6 → R) : Fin 6 → R := mulσ₁ h (mulσ₀inv h v)

/-- The Borromean braid `(σ₀⁻¹σ₁)³` in normal-form coordinates. -/
def borromeanNF (h : R) : Fin 6 → R := mulStep h (mulStep h (mulStep h nfOne))

/-- `σ₀ · σ₀⁻¹ = 1`: the right action `mulσ₀inv` inverts `mulσ₀`. -/
theorem mulσ₀inv_mulσ₀ (h : R) (v : Fin 6 → R) : mulσ₀inv h (mulσ₀ h v) = v := by
  funext i
  fin_cases i <;> simp [mulσ₀inv, mulσ₀]

/-- One factor `σ₀⁻¹σ₁`, multiplied out. -/
theorem step_one (h : R) : mulStep h (nfOne : Fin 6 → R) = ![0, 0, -h, 0, 1, 0] := by
  funext i
  fin_cases i <;> simp [mulStep, mulσ₀inv, mulσ₀, mulσ₁, nfOne]

/-- Two factors `(σ₀⁻¹σ₁)²`, multiplied out. -/
theorem step_two (h : R) :
    mulStep h (![0, 0, -h, 0, 1, 0] : Fin 6 → R) = ![h ^ 2, -h, h ^ 3, 1, -h ^ 2, 0] := by
  funext i
  fin_cases i <;> simp [mulStep, mulσ₀inv, mulσ₀, mulσ₁] <;> ring

/-- Three factors: the Borromean braid `(σ₀⁻¹σ₁)³` in normal form,
`(1 − h⁴)·1 + h³σ₀ − (h⁵ + h³)σ₁ − h²·L₊ + (h⁴ + h²)·L₋`, with no `e⁻`
component. -/
theorem borromeanNF_eq (h : R) :
    borromeanNF h = ![1 - h ^ 4, h ^ 3, -h ^ 5 - h ^ 3, -h ^ 2, h ^ 4 + h ^ 2, 0] := by
  rw [borromeanNF, step_one, step_two]
  funext i
  fin_cases i <;> simp [mulStep, mulσ₀inv, mulσ₀, mulσ₁] <;> ring

/-- The Markov trace of the Borromean braid for a general Markov
parameter `z`: `tr_M(β_Bor) = 1 − h⁴ − h⁵ z + h⁴ z²`. -/
theorem trM_borromeanNF (z h : R) :
    trM z h (borromeanNF h) = 1 - h ^ 4 - h ^ 5 * z + h ^ 4 * z ^ 2 := by
  rw [borromeanNF_eq]
  simp [trM, TRM, Fin.sum_univ_six]
  ring

/-- **`prop:borromean-markov-trace-closed-form`.** At the Markov parameter
`(q² + 1) z = q³`, with `h = q − qi` and `q · qi = 1`, the Markov trace of
the Borromean braid `(σ₀⁻¹σ₁)³ ∈ H₃(q)` satisfies
`(h² + 4) · tr_M(β_Bor) = 4 + h² − 3h⁴ − h⁶`. -/
theorem borromean_hecke_trace (q qi z : R) (hq : q * qi = 1)
    (hz : (q ^ 2 + 1) * z = q ^ 3) :
    ((q - qi) ^ 2 + 4) * trM z (q - qi) (borromeanNF (q - qi))
      = 4 + (q - qi) ^ 2 - 3 * (q - qi) ^ 4 - (q - qi) ^ 6 := by
  -- `s = q + qi` satisfies `s z = q²` and `s (z − h) = qi²`.
  have ha : (q + qi) * z = q ^ 2 := by
    linear_combination qi * hz - (q * z - q ^ 2) * hq
  have hb : (q + qi) * (z - (q - qi)) = qi ^ 2 := by
    linear_combination ha
  -- Hence `(h² + 4) z (z − h) = s² z (z − h) = q² qi² = 1`.
  have key : ((q - qi) ^ 2 + 4) * (z * (z - (q - qi))) = 1 := by
    linear_combination (q + qi) * (z - (q - qi)) * ha + q ^ 2 * hb
      - 4 * z * (z - (q - qi)) * hq + (q * qi + 1) * hq
  rw [trM_borromeanNF]
  linear_combination (q - qi) ^ 4 * key

end QOU.MassTheory.Backing.BorromeanHeckeTrace
