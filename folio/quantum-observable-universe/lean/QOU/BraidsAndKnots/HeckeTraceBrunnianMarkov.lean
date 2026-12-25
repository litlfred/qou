/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.HeckeTraceCommutator
import QOU.BraidsAndKnots.HeckeTraceMarkovCycles
import Mathlib.Data.Fintype.Perm

/-!
# The exact order of `τ(β₄) − τ(1)` from the Markov condition

`HeckeTraceCommutator.trace_brunnian4_exact` assumes `hw`: modulo `h`, the trace of every word
in `σ₁, σ₂, σ₃` is `z^{4 − #cycles}` of its permutation. Here `hw` is derived (`markov_hw`) as
the case of four strands of `HeckeTraceMarkovCycles.markov_trace_cycles`, which proves it for
every number of strands from the trace property and the Markov condition alone. The exact order
then needs only those (`trace_brunnian4_exact_markov`).

The only computation is that two cycle counts on `Fin 4` agree (`ncyc_eq_cycleCount`, by
`decide`): `ncyc` counts the least points of the cycles, `cycleCount` the cycles.
-/

namespace QOU.BraidsAndKnots.HeckeTraceBrunnianMarkov

open QOU.BraidsAndKnots.HeckeLowerCentralFiltration QOU.BraidsAndKnots.HeckeTraceCommutator
open QOU.BraidsAndKnots.HeckeTraceMarkovCycles QOU.Hecke.SymmetricCoxeter CoxeterMatrix

theorem ncyc_eq_cycleCount : ∀ p : Equiv.Perm (Fin 4), ncyc ⇑p = cycleCount p := by decide

/-- The permutation of a word. -/
def wperm (l : List (Fin 3)) : Equiv.Perm (Fin 4) := (l.map (s 3)).prod

theorem permOf_eq (l : List (Fin 3)) : permOf l = ⇑(wperm l) := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    rw [permOf, ih]; simp only [wperm, List.map_cons, List.prod_cons, Equiv.Perm.coe_mul]; rfl

/-- The Coxeter word of a list. -/
def cw (l : List (Fin 3)) : (CoxeterMatrix.A 3).Group := (l.map (CoxeterMatrix.simple (CoxeterMatrix.A 3))).prod

theorem toPerm_cw (l : List (Fin 3)) : toPerm 3 (cw l) = wperm l := by
  induction l with
  | nil => simp [cw, wperm]
  | cons i l ih =>
    have e : cw (i :: l) = CoxeterMatrix.simple (CoxeterMatrix.A 3) i * cw l := by
      simp only [cw, List.map_cons, List.prod_cons]
    rw [e, map_mul, toPerm_simple, ih]
    simp only [wperm, List.map_cons, List.prod_cons]

variable {A R R₀ : Type*} [Ring A] [CommRing R] [CommRing R₀]

/-- `σ₁, σ₂, σ₃` as an `ℕ`-indexed family. -/
def sig (s₁ s₂ s₃ : A) (i : ℕ) : A := if i = 0 then s₁ else if i = 1 then s₂ else s₃

omit [Ring A] in
theorem sig_fin (s₁ s₂ s₃ : A) (i : Fin 3) : sig s₁ s₂ s₃ i = gen s₁ s₂ s₃ i := by
  fin_cases i <;> rfl

section Main

variable (hA : A) (hc : ∀ x : A, hA * x = x * hA) (s₁ s₂ s₃ : A)
  (q₁ : s₁ * s₁ = 1 + hA * s₁) (q₂ : s₂ * s₂ = 1 + hA * s₂) (q₃ : s₃ * s₃ = 1 + hA * s₃)
  (br : s₂ * s₁ * s₂ = s₁ * s₂ * s₁) (br₂₃ : s₃ * s₂ * s₃ = s₂ * s₃ * s₂)
  (c₁₃ : s₁ * s₃ = s₃ * s₁)

include q₁ q₂ q₃ in
theorem sig_q : ∀ i, i < 3 → sig s₁ s₂ s₃ i * sig s₁ s₂ s₃ i = 1 + hA * sig s₁ s₂ s₃ i := by
  intro i hi
  interval_cases i <;> simpa [sig]

include br br₂₃ in
theorem sig_br : ∀ i, i + 1 < 3 → sig s₁ s₂ s₃ (i + 1) * sig s₁ s₂ s₃ i * sig s₁ s₂ s₃ (i + 1) =
    sig s₁ s₂ s₃ i * sig s₁ s₂ s₃ (i + 1) * sig s₁ s₂ s₃ i := by
  intro i hi
  have : i < 2 := by omega
  interval_cases i <;> simpa [sig]

include c₁₃ in
theorem sig_cm : ∀ i j, i + 1 < j → j < 3 → sig s₁ s₂ s₃ i * sig s₁ s₂ s₃ j =
    sig s₁ s₂ s₃ j * sig s₁ s₂ s₃ i := by
  intro i j hij hj
  have hi : i = 0 := by omega
  have hj' : j = 2 := by omega
  subst hi hj'; simpa [sig]

theorem mk_wordProd (l : List (Fin 3)) :
    mk hA hc (wordProd s₁ s₂ s₃ l) =
      ((phi hA hc (sig s₁ s₂ s₃) 3 (sig_q hA s₁ s₂ s₃ q₁ q₂ q₃) (sig_br s₁ s₂ s₃ br br₂₃)
        (sig_cm s₁ s₂ s₃ c₁₃) le_rfl (cw l) : (Q hA hc)ˣ) : Q hA hc) := by
  induction l with
  | nil => simp [wordProd, cw]
  | cons i l ih =>
    have e : cw (i :: l) = CoxeterMatrix.simple (CoxeterMatrix.A 3) i * cw l := by
      simp only [cw, List.map_cons, List.prod_cons]
    rw [wordProd, map_mul, ih, e, map_mul, Units.val_mul, phi_simple,
      uu_val _ _ _ _ _ i.2, sig_fin]

include hc q₁ q₂ q₃ br br₂₃ c₁₃ in
/-- **The four-strand word traces, from the Markov condition.** -/
theorem markov_hw (h : R) (T : TraceData A R hA h) (π : R →+* R₀) (hπ : π h = 0) (z₀ : R₀)
    (τ0 : π (T.τ 1) = 1)
    (hM : ∀ n, n < 3 → ∀ x ∈ Subring.closure (sig s₁ s₂ s₃ '' {i | i < n}),
      π (T.τ (x * sig s₁ s₂ s₃ n)) = z₀ * π (T.τ x))
    (l : List (Fin 3)) :
    π (T.τ (wordProd s₁ s₂ s₃ l)) = z₀ ^ (4 - ncyc (permOf l)) := by
  rw [← tbar_mk hA hc h T π hπ, mk_wordProd hA hc s₁ s₂ s₃ q₁ q₂ q₃ br br₂₃ c₁₃,
    markov_trace_cycles hA hc _ 3 _ _ _ h T π hπ z₀ τ0 hM 3 le_rfl, toPerm_cw, permOf_eq,
    ncyc_eq_cycleCount]

include hc q₁ q₂ q₃ br br₂₃ c₁₃ in
/-- **The exact `h`-adic order of `τ(β₄) − τ(1)`, from the trace property and the Markov
condition**: `trace_brunnian4_exact` with its word hypothesis derived by `markov_hw`. -/
theorem trace_brunnian4_exact_markov (h : R) (T : TraceData A R hA h) (π : R →+* R₀)
    (hπ : π h = 0) (z₀ : R₀) (τ0 : π (T.τ 1) = 1)
    (hM : ∀ n, n < 3 → ∀ x ∈ Subring.closure (sig s₁ s₂ s₃ '' {i | i < n}),
      π (T.τ (x * sig s₁ s₂ s₃ n)) = z₀ * π (T.τ x))
    (hz : 2 * (1 - z₀ ^ 2) ≠ 0) (hreg : ∀ x y : R, h * x = h * y → x = y) :
    let β := (s₁ * s₁) * (s₂ * s₂) * ((s₁ - hA) * (s₁ - hA)) * ((s₂ - hA) * (s₂ - hA)) *
        (s₃ * s₃) * ((s₂ * s₂) * (s₁ * s₁) * ((s₂ - hA) * (s₂ - hA)) * ((s₁ - hA) * (s₁ - hA))) *
        ((s₃ - hA) * (s₃ - hA))
    (∃ s : R, T.τ β - T.τ 1 = h ^ 6 * s) ∧ ¬ ∃ t : R, T.τ β - T.τ 1 = h ^ 7 * t :=
  trace_brunnian4_exact hA hc s₁ s₂ s₃ q₁ q₂ q₃ h T br π hπ z₀
    (markov_hw hA hc s₁ s₂ s₃ q₁ q₂ q₃ br br₂₃ c₁₃ h T π hπ z₀ τ0 hM) hz hreg

end Main

end QOU.BraidsAndKnots.HeckeTraceBrunnianMarkov
