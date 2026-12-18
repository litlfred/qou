import Mathlib.Algebra.Star.Basic
import QOU.StandardModel.WeakDecayKMSPassivityAndCouplings

/-!
# `QOU.StandardModel.WeakAxialCabibboCayleyStructure` — what `WeakAxialAndCabibboCayleyClass` says

Consequences and reformulations of the zero-instance hypothesis class
`WeakAxialAndCabibboCayleyClass` (`conj:weak-axial-cabibbo-cayley`, bean `qou-wk5c`).
Everything is over a commutative ring `R` (ring-first, no fractions, no `ℝ`), with no `sorry`,
no axiom and no instance. No measured value enters any statement.

1. **Temperley–Lieb reading of the axial clause (standard math).** On two strands
   `TL₂ = span{1, U}` with `U² = δ U` and the Markov trace `tr(1) = 1`, `tr(U) = δ⁻¹`
   (Jones 1983/1987), the `δ`-scaled Jones–Wenzl projector `δ f₂ = δ·1 − U` satisfies
   `(δ f₂)² = δ (δ f₂)` and `δ² tr(δ f₂) = δ (δ² − 1)`. With `δ = [2]_q`, the axial clause of the
   class is equivalent to `3 g_num · [2]_q = 5 · δ² tr(δ f₂)`, i.e. `g_A^{(0)} = (5/3) tr(f₂)`:
   the "(2,1) reflection-block depletion" is `5/3` times the Markov trace of the two-strand
   Jones–Wenzl projector (equivalently `1 − tr(e₁)`, `e₁ = U/[2]_q`).
2. **Classical limit.** At `q = 1` the class forces `12 g_num = 15 g_den` (`g_A^{(0)} = 5/4`)
   and `4 |V_us|² = 0`: the Cabibbo angle of this conjecture is a pure `q`-effect.
3. **`q`-free sum rule.** Eliminating `q` between the two clauses:
   `|V_ud|² (48 g_num − 55 g_den) = 5 g_den` and `|V_us|² (48 g_num − 55 g_den) = 20 (g_den − 4)`.
4. **Three generations.** If the class's weights are the first-row moduli `V₁₁ V₁₁*`,
   `V₁₂ V₁₂*` of a `3 × 3` matrix whose first row has unit norm, then `V₁₃ V₁₃* = 0`; in a
   `*`-ring where `x x* = 0 → x = 0` this is `V_ub = 0`, and orthogonality of rows 1 and 2 then
   makes the Jarlskog quartet `V₁₁ V₂₂ V₁₂* V₂₁*` self-adjoint (`J_CP = 0`). The class does not
   force `V_cb = 0` (explicit witness over `ℤ`).
5. **Selection-rule test.** The nucleon's own data select weight `1/2`, not `tr f₂`.
6. **The Markov property forces the state (observability, `n = 2`).** On `TL₃(δ)`, `δ` a unit,
   every trace is a block combination `a χ₍₃₎ + b χ₍₂,₁₎`; the normalised Markov one is unique
   (the Jones trace) and gives `[2]² tr f₂ = [3]`. The nucleon block state is Markov iff
   `q⁴ + 1 = 0`, and the current-inserted loop state iff `2 = 0`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.WeakAxialCabibboCayleyStructure

open QOU.StandardModel

/-! ## Section 1: Temperley–Lieb `TL₂` and the Jones–Wenzl reading of the axial clause -/

section TL2

variable {R : Type*} [CommRing R]

/-- Product in `TL₂ = span{1, U}` (`U² = δ U`), elements written as pairs `(a, b) = a·1 + b·U`. -/
def tl2Mul (δ : R) (x y : R × R) : R × R :=
  (x.1 * y.1, x.1 * y.2 + x.2 * y.1 + δ * (x.2 * y.2))

/-- `δ²`-cleared Markov trace on `TL₂`: `δ² · tr(a·1 + b·U) = a δ² + b δ`
(`tr(1) = 1`, `tr(U) = δ⁻¹`). -/
def tl2TraceCleared (δ : R) (x : R × R) : R :=
  x.1 * δ ^ 2 + x.2 * δ

/-- `δ`-scaled Jones–Wenzl projector `δ f₂ = δ·1 − U`. -/
def jw2Scaled (δ : R) : R × R := (δ, -1)

/-- The generator obeys `U² = δ U`. -/
theorem tl2_U_sq (δ : R) : tl2Mul δ (0, 1) (0, 1) = (0, δ) := by
  simp [tl2Mul]

/-- `(δ f₂)² = δ (δ f₂)`: over a ring where `δ` is a unit, `f₂` is idempotent. -/
theorem jw2Scaled_sq (δ : R) :
    tl2Mul δ (jw2Scaled δ) (jw2Scaled δ) = (δ * δ, δ * (-1)) := by
  unfold tl2Mul jw2Scaled
  ext <;> simp

/-- `δ f₂` annihilates `U`: `(δ f₂) U = 0`. -/
theorem jw2Scaled_mul_U (δ : R) : tl2Mul δ (jw2Scaled δ) (0, 1) = (0, 0) := by
  simp only [tl2Mul, jw2Scaled, Prod.mk.injEq]
  constructor <;> ring

/-- Cleared Markov trace of the scaled Jones–Wenzl projector: `δ² tr(δ f₂) = δ (δ² − 1)`. -/
theorem tl2TraceCleared_jw2Scaled (δ : R) :
    tl2TraceCleared δ (jw2Scaled δ) = δ * (δ ^ 2 - 1) := by
  simp only [tl2TraceCleared, jw2Scaled]; ring

/-- Cleared Markov trace of `δ·1`: `δ² tr(δ·1) = δ³`. -/
theorem tl2TraceCleared_scalar (δ : R) : tl2TraceCleared δ (δ, 0) = δ * δ ^ 2 := by
  simp only [tl2TraceCleared]; ring

/-- **Axial clause = `5/3` times the Jones–Wenzl Markov trace.** For a unit `[2]_q`, the axial
numerator clause `3 g_num = 5([2]_q² − 1)` holds iff
`3 g_num · [2]_q = 5 · [2]_q² tr([2]_q f₂)`; and the denominator clause `g_den = [2]_q²` holds iff
`g_den · [2]_q = [2]_q² tr([2]_q · 1)`. Together: `g_num / g_den = (5/3) tr(f₂)`. -/
theorem axial_clause_iff_jonesWenzl_trace (q : Rˣ) (hq2 : IsUnit (qTwoUnit q)) (gANum gADen : R) :
    (3 * gANum = 5 * ((qTwoUnit q) ^ 2 - 1) ↔
      3 * gANum * qTwoUnit q = 5 * tl2TraceCleared (qTwoUnit q) (jw2Scaled (qTwoUnit q))) ∧
    (gADen = (qTwoUnit q) ^ 2 ↔
      gADen * qTwoUnit q = tl2TraceCleared (qTwoUnit q) (qTwoUnit q, 0)) := by
  rw [tl2TraceCleared_jw2Scaled, tl2TraceCleared_scalar]
  constructor
  · constructor
    · intro h; rw [h]; ring
    · intro h
      have h' : (3 * gANum) * qTwoUnit q = (5 * ((qTwoUnit q) ^ 2 - 1)) * qTwoUnit q := by
        rw [h]; ring
      exact hq2.mul_right_cancel h'
  · constructor
    · intro h; rw [h]; ring
    · intro h
      have h' : gADen * qTwoUnit q = (qTwoUnit q) ^ 2 * qTwoUnit q := by rw [h]; ring
      exact hq2.mul_right_cancel h'

/-- Under the class, the axial coupling is `5/3` times the two-strand Jones–Wenzl Markov trace
(cleared form). -/
theorem axial_eq_five_thirds_jonesWenzl_trace (q : Rˣ) (gANum gADen vUd vUs : R)
    [inst : WeakAxialAndCabibboCayleyClass R q gANum gADen vUd vUs] :
    3 * gANum * qTwoUnit q = 5 * tl2TraceCleared (qTwoUnit q) (jw2Scaled (qTwoUnit q)) ∧
      gADen * qTwoUnit q = tl2TraceCleared (qTwoUnit q) (qTwoUnit q, 0) := by
  rw [tl2TraceCleared_jw2Scaled, tl2TraceCleared_scalar, inst.axial_den_sq]
  refine ⟨?_, by ring⟩
  rw [inst.axial_num_depletion]; ring

end TL2

/-! ## Section 2: Classical limit `q = 1` -/

/-- **Classical limit.** At `q = 1` the class forces `12 g_num = 15 g_den` (`g_A^{(0)} = 5/4`,
not the `SU(6)` value `5/3`) and `4 |V_us|² = 0` (no Cabibbo mixing). This is the class-level,
inverse-free form of `QOU.Nuclear.BetaDecayConjectureAudit.gAZero_one` and `cabibbo_one`, which state
the same limit for the defined quantities `gAZero`, `vUdSq`, `vUsSq`. -/
theorem classical_limit {R : Type*} [CommRing R] (gANum gADen vUd vUs : R)
    [inst : WeakAxialAndCabibboCayleyClass R 1 gANum gADen vUd vUs] :
    12 * gANum = 15 * gADen ∧ 4 * vUs = 0 ∧ 4 * vUd = 4 := by
  have hh : hSkeinUnit (1 : Rˣ) = 0 := by simp [hSkeinUnit]
  have h2 : qTwoUnit (1 : Rˣ) = 2 := by simp [qTwoUnit]; norm_num
  obtain ⟨_, hexc, _⟩ := weak_axial_and_cabibbo_derived (1 : Rˣ) gANum gADen vUd vUs
  have hud := inst.cabibbo_ud_cayley
  have hus := inst.cabibbo_us_cayley
  rw [hh] at hexc hus hud
  rw [h2] at hud hus
  unfold cabibboCayleyDen at hud hus
  refine ⟨by linear_combination hexc, by linear_combination hus, by linear_combination hud⟩

/-! ## Section 3: The `q`-free sum rule linking `g_A^{(0)}` and `|V_ud|` -/

/-- The cleared Cayley denominator in terms of `[2]_q` alone: `[2]² + 4h² = 5[2]² − 16`. -/
theorem cabibboCayleyDen_eq_five_qTwo_sq_sub_sixteen {R : Type*} [CommRing R] (q : Rˣ) :
    cabibboCayleyDen (qTwoUnit q) (hSkeinUnit q) = 5 * (qTwoUnit q) ^ 2 - 16 := by
  unfold cabibboCayleyDen qTwoUnit hSkeinUnit
  have hq : (q : R) * ↑q⁻¹ = 1 := Units.mul_inv q
  linear_combination (-16 : R) * hq

/-- **`q`-free sum rule.** Under the class, `48 g_num − 55 g_den = 5 ([2]² + 4h²)`, hence
`|V_ud|² (48 g_num − 55 g_den) = 5 g_den` and `|V_us|² (48 g_num − 55 g_den) = 20 (g_den − 4)`.
Over a field: `5 / |V_ud|² = 48 g_A^{(0)} − 55`. -/
theorem q_free_sum_rule {R : Type*} [CommRing R] (q : Rˣ) (gANum gADen vUd vUs : R)
    [inst : WeakAxialAndCabibboCayleyClass R q gANum gADen vUd vUs] :
    48 * gANum - 55 * gADen = 5 * cabibboCayleyDen (qTwoUnit q) (hSkeinUnit q) ∧
      vUd * (48 * gANum - 55 * gADen) = 5 * gADen ∧
      vUs * (48 * gANum - 55 * gADen) = 20 * (gADen - 4) := by
  have hD := cabibboCayleyDen_eq_five_qTwo_sq_sub_sixteen q
  have hnum := inst.axial_num_depletion
  have hden := inst.axial_den_sq
  have hud := inst.cabibbo_ud_cayley
  have hus := inst.cabibbo_us_cayley
  have hDh := cabibboCayleyDen_eq_five_hSkein_sq_add_four q
  have key : 48 * gANum - 55 * gADen = 5 * cabibboCayleyDen (qTwoUnit q) (hSkeinUnit q) := by
    rw [hD]; linear_combination 16 * hnum - 55 * hden
  refine ⟨key, ?_, ?_⟩
  · rw [key]; linear_combination 5 * hud - 5 * hden
  · rw [key]
    -- `4 h² = 4 ([2]² − 4)` from the two forms of the denominator
    have h4 : (hSkeinUnit q) ^ 2 = (qTwoUnit q) ^ 2 - 4 := by
      unfold hSkeinUnit qTwoUnit
      have hq : (q : R) * ↑q⁻¹ = 1 := Units.mul_inv q
      linear_combination (-4 : R) * hq
    linear_combination 5 * hus + 20 * h4 - 20 * hden

/-! ## Section 4: Three generations — `V_ub = 0` and `J_CP = 0` are forced -/

section ThreeGen

variable {R : Type*} [CommRing R] [StarRing R]

/-- The Jarlskog quartet `V₁₁ V₂₂ V₁₂* V₂₁*` of a `3 × 3` array (`Fin 3` indices `0,1,2`). -/
def jarlskogQuartet (V : Fin 3 → Fin 3 → R) : R :=
  V 0 0 * V 1 1 * star (V 0 1) * star (V 1 0)

/-- **Standard lemma (any commutative `*`-ring).** If `V₁₃ = 0` and rows 1 and 2 are orthogonal,
the Jarlskog quartet equals `−|V₁₂|² |V₂₂|²` and is self-adjoint, i.e. `J_CP = Im(quartet) = 0`. -/
theorem jarlskogQuartet_selfAdjoint_of_vub_zero (V : Fin 3 → Fin 3 → R)
    (hub : V 0 2 = 0)
    (horth : V 0 0 * star (V 1 0) + V 0 1 * star (V 1 1) + V 0 2 * star (V 1 2) = 0) :
    jarlskogQuartet V = -(V 0 1 * star (V 0 1) * (V 1 1 * star (V 1 1))) ∧
      star (jarlskogQuartet V) = jarlskogQuartet V := by
  rw [hub, zero_mul, add_zero] at horth
  have hq : jarlskogQuartet V = -(V 0 1 * star (V 0 1) * (V 1 1 * star (V 1 1))) := by
    unfold jarlskogQuartet
    linear_combination (V 1 1 * star (V 0 1)) * horth
  refine ⟨hq, ?_⟩
  rw [hq, star_neg, star_mul', star_mul', star_mul', star_star, star_star]
  ring

/-- **Three-generation consequence of the class.** If the class's Cabibbo weights are the
first-row moduli `V₁₁ V₁₁*`, `V₁₂ V₁₂*`, the Cayley denominator is a unit and the first row has
unit norm, then `V₁₃ V₁₃* = 0`. If moreover `x x* = 0 → x = 0` and rows 1, 2 are orthogonal,
then `V_ub = V₁₃ = 0` and the Jarlskog quartet is self-adjoint (`J_CP = 0`). -/
theorem cabibbo_cayley_three_generation {R : Type*} [CommRing R] [StarRing R]
    (q : Rˣ) (gANum gADen : R) (V : Fin 3 → Fin 3 → R)
    [inst : WeakAxialAndCabibboCayleyClass R q gANum gADen
      (V 0 0 * star (V 0 0)) (V 0 1 * star (V 0 1))]
    (hden : IsUnit (cabibboCayleyDen (qTwoUnit q) (hSkeinUnit q)))
    (hrow : V 0 0 * star (V 0 0) + V 0 1 * star (V 0 1) + V 0 2 * star (V 0 2) = 1) :
    V 0 2 * star (V 0 2) = 0 ∧
      ((∀ x : R, x * star x = 0 → x = 0) →
        V 0 0 * star (V 1 0) + V 0 1 * star (V 1 1) + V 0 2 * star (V 1 2) = 0 →
        V 0 2 = 0 ∧ star (jarlskogQuartet V) = jarlskogQuartet V) := by
  obtain ⟨_, _, hunit⟩ := weak_axial_and_cabibbo_derived q gANum gADen
    (V 0 0 * star (V 0 0)) (V 0 1 * star (V 0 1))
  obtain ⟨u, hu⟩ := hden
  have hsum : V 0 0 * star (V 0 0) + V 0 1 * star (V 0 1) - 1 = 0 := by
    have h' : (u : R) * (V 0 0 * star (V 0 0) + V 0 1 * star (V 0 1) - 1) = (u : R) * 0 := by
      rw [hu, mul_zero]; exact hunit
    exact (Units.mul_right_inj u).mp h'
  have hub2 : V 0 2 * star (V 0 2) = 0 := by linear_combination hrow - hsum
  refine ⟨hub2, fun hpos horth => ?_⟩
  have hub : V 0 2 = 0 := hpos _ hub2
  exact ⟨hub, (jarlskogQuartet_selfAdjoint_of_vub_zero V hub horth).2⟩

/-- **The class permits `V_cb ≠ 0`.** Over `ℤ` (trivial `*`) at `q = 1`, the permutation matrix
swapping generations 2 and 3 realises the class with first-row weights `(1, 0)`, `V_ub = 0`,
and `V_cb = 1`. So the conjecture forces `V_ub = 0` and `J_CP = 0` but not `V_cb = 0`. -/
theorem cabibbo_cayley_permits_vcb_nonzero :
    ∃ (V : Fin 3 → Fin 3 → ℤ) (gANum gADen : ℤ),
      WeakAxialAndCabibboCayleyClass ℤ 1 gANum gADen
        (V 0 0 * star (V 0 0)) (V 0 1 * star (V 0 1)) ∧ V 0 2 = 0 ∧ V 1 2 = 1 := by
  refine ⟨![![1, 0, 0], ![0, 0, 1], ![0, 1, 0]], 5, 4, ?_, rfl, rfl⟩
  constructor <;> simp [qTwoUnit, hSkeinUnit, cabibboCayleyDen]

end ThreeGen


/-! ## Section 5: Does the nucleon select `tr f₂`? (owner card 2026-12-18, "Look for a selection rule first")

Two corpus-internal candidate rules, both evaluated here, select weight `1/2`, not `tr f₂`
(classical value `3/4`). (a) In the nucleon's own spin-flavour state `SpinFlavour.pUp`, the
spin-exchange of a spectator pair has expectation `0`, so the pair is spin-symmetric with
probability exactly `1/2`. (b) On the `(2,1)` block of `TL₃` (the nucleon's spin-`1/2` block,
the standard module `W₃,₁` with cup basis), `δ f₂ = δ·1 − U₁` has trace `δ`, half the trace `2δ`
of `δ·1`, for every `δ`: the block-restricted weight is `1/2` identically in `q`.
`tr f₂` is the weight of the full tracial (Markov) state on three strands, which averages the
nucleon block with the spin-`3/2` block; see the dossier for the probe of all five rules. -/

section SelectionRule

open QOU.QFTMath.SpinFlavour

/-- Exchange of the spins of slots 1 and 2 (flavours stay in their slots). -/
def spinSwap12 (x : Q3) : Q3 := ((x.2.1.1, x.1.2), (x.1.1, x.2.1.2), x.2.2)

/-- **(a) Nucleon pair statistic.** `⟨p↑| P₁₂^spin |p↑⟩ = 0`, so the probability that a spectator
pair is spin-symmetric, `(1 + ⟨P₁₂^spin⟩/⟨p|p⟩)/2`, is `1/2` in the nucleon state. Cleared:
`2 · Σ ψ (1 + P)ψ = Σ ψψ` with the swap term `0`. -/
theorem nucleon_spectator_pair_spinSwap_zero :
    ∑ x : Q3, pUp x * pUp (spinSwap12 x) = 0 := by decide

variable {R : Type*} [CommRing R]

/-- `U₁` on the standard module `W₃,₁` of `TL₃` (cup basis), entries `(i, j)`. -/
def stdU1 (δ : R) : Fin 2 → Fin 2 → R := ![![δ, 1], ![0, 0]]

/-- `U₂` on the standard module `W₃,₁`. -/
def stdU2 (δ : R) : Fin 2 → Fin 2 → R := ![![0, 0], ![1, δ]]

/-- `2 × 2` product, written out (no `Matrix`). -/
def mul2 (A B : Fin 2 → Fin 2 → R) : Fin 2 → Fin 2 → R :=
  fun i j => A i 0 * B 0 j + A i 1 * B 1 j

/-- The standard module is a `TL₃` module: `U₁² = δ U₁` and `U₁ U₂ U₁ = U₁`. -/
theorem stdU1_relations (δ : R) :
    mul2 (stdU1 δ) (stdU1 δ) = (fun i j => δ * stdU1 δ i j) ∧
      mul2 (mul2 (stdU1 δ) (stdU2 δ)) (stdU1 δ) = stdU1 δ := by
  constructor <;> funext i j <;> fin_cases i <;> fin_cases j <;>
    simp [mul2, stdU1, stdU2]

/-- **(b) Block-restricted weight is `1/2`.** On the nucleon block, the trace of `δ f₂ = δ·1 − U₁`
is `δ`, and the trace of `δ·1` is `2δ`: `2 · Tr(δ f₂) = Tr(δ·1)` for every `δ`, so the Markov
weight of `f₂` restricted to the `(2,1)` block is `1/2`, not `[3]_q/[2]_q²`. -/
theorem nucleon_block_jw2_trace_half (δ : R) :
    2 * ((δ - stdU1 δ 0 0) + (δ - stdU1 δ 1 1)) = δ + δ := by
  simp [stdU1]; ring

end SelectionRule


/-! ## Section 6: The Markov property forces the state; the nucleon block and the current loop fail it

Owner ruling 2026-12-18 (observability, fibre rank `n = 2`). Under `n = 2` the three-strand Hecke
algebra acts through `TL₃(δ)`, `δ = [2]_q`: the `(1,1,1)` block dies and the Ocneanu parameter is
fixed (`z [2]_q = q²`). That half is already proved on main, in
`QOU.BraidsAndKnots.twoDimFibre_pins_h3_weights` (`BraidKnotOctonion/FibreDimensionForcesTL.lean`) and
`QOU.BraidsAndKnots.markovWeights_eq_jones_of_threeRow_eq_zero`
(`HeckeTemperleyLieb/MarkovTraceTLUniqueness.lean`). This section works on `TL₃` itself, over any
commutative ring with `δ` a unit, and separates three questions.

* `tl3_trace_eq_blocks`: every trace on `TL₃` is `a χ₍₃₎ + b χ₍₂,₁₎`. Normalised traces form a
  one-parameter family; the trace property alone does not fix the state.
* `tl3_markov_trace_unique`: a normalised trace with the Markov property `δ t(U₂) = t(1)` (the
  closure property of the categorical trace `τ`, whose values lie in the vacuum ring) is the Jones
  trace, and then `[2]² tr(f₂) = [3]` (`tl3_markov_jw2`). So among `τ`-compatible states the
  depletion weight is forced.
* `nucleonBlock_markov_iff`: the nucleon's `(2,1)` block character is a trace, and it is Markov iff
  `δ² = 2`; with `δ = [2]_q` that is `q⁴ + 1 = 0` (`nucleonBlock_markov_iff_q`). So the nucleon
  block state is not `τ`-compatible at any `q` with `q⁴ + 1 ≠ 0`.
* `currentLoop_not_markov`: the current-inserted loop of `WeakCurrentInsertedTrace.lean`, as a state
  on `TL₃`, has block weights `([2]², 1)` (probe `observability_markov_probe.py`, exact); it is a
  trace but is Markov iff `2 = 0`, and its value on `f₂` is `([2]² + 1)/([2]² + 2)` (`5/6` at
  `q = 1`), not `tr f₂`.

What is not forced: that the axial matrix element is read in a `τ`-compatible state at all. That
is the one premise left after observability. -/

section MarkovState

/-- The five basis words of `TL₃`: `1, U₁, U₂, U₁U₂, U₂U₁`. -/
inductive TL3Word
  | one | u1 | u2 | u12 | u21
  deriving DecidableEq

open TL3Word

/-- Product of two basis words, `w w' = δ^k w''`, returned as `(k, w'')` (`k ∈ {0, 1}`). -/
def tl3Mul : TL3Word → TL3Word → ℕ × TL3Word
  | one, w => (0, w)
  | w, one => (0, w)
  | u1, u1 => (1, u1)   | u1, u2 => (0, u12)  | u1, u12 => (1, u12) | u1, u21 => (0, u1)
  | u2, u1 => (0, u21)  | u2, u2 => (1, u2)   | u2, u12 => (0, u2)  | u2, u21 => (1, u21)
  | u12, u1 => (0, u1)  | u12, u2 => (1, u12) | u12, u12 => (0, u12) | u12, u21 => (1, u1)
  | u21, u1 => (1, u21) | u21, u2 => (0, u2)  | u21, u12 => (1, u2) | u21, u21 => (0, u21)

variable {R : Type*} [CommRing R]

/-- The nucleon block (standard module `W₃,₁`, cup basis of §5) as a representation of the words. -/
def stdWord (δ : R) : TL3Word → Fin 2 → Fin 2 → R
  | one => fun i j => if i = j then 1 else 0
  | u1 => stdU1 δ
  | u2 => stdU2 δ
  | u12 => mul2 (stdU1 δ) (stdU2 δ)
  | u21 => mul2 (stdU2 δ) (stdU1 δ)

/-- **The multiplication table is `TL₃`'s.** It is realised on the nucleon block: for all words,
`ρ(w) ρ(w') = δ^k ρ(w'')`. (With the trivial block, where `U_i = 0`, the two blocks are the whole
semisimple `TL₃` at generic `δ`; the table is also checked on `(ℂ²)^{⊗3}` by the probe.) -/
theorem tl3Mul_std (δ : R) (a b : TL3Word) :
    mul2 (stdWord δ a) (stdWord δ b) =
      fun i j => δ ^ (tl3Mul a b).1 * stdWord δ (tl3Mul a b).2 i j := by
  cases a <;> cases b <;> funext i j <;> fin_cases i <;> fin_cases j <;>
    simp [tl3Mul, stdWord, mul2, stdU1, stdU2]

/-- A linear functional on `TL₃`, given by its values on the basis words, is a **trace** iff
`t(w w') = t(w' w)` for all basis words (bilinearity reduces the trace property to the basis). -/
def IsTL3Trace (δ : R) (t : TL3Word → R) : Prop :=
  ∀ a b : TL3Word, δ ^ (tl3Mul a b).1 * t (tl3Mul a b).2 = δ ^ (tl3Mul b a).1 * t (tl3Mul b a).2

/-- The character of the trivial (`(3)`, spin `3/2`) block: `U_i ↦ 0`. -/
def chi3 : TL3Word → R
  | one => 1 | _ => 0

/-- The character of the nucleon `(2,1)` block: `(2, δ, δ, 1, 1)` (traces of `stdWord`). -/
def chi21 (δ : R) : TL3Word → R
  | one => 2 | u1 => δ | u2 => δ | u12 => 1 | u21 => 1

theorem chi21_eq_trace (δ : R) (w : TL3Word) :
    chi21 δ w = stdWord δ w 0 0 + stdWord δ w 1 1 := by
  cases w <;> simp [chi21, stdWord, mul2, stdU1, stdU2]; norm_num

theorem chi3_isTrace (δ : R) : IsTL3Trace δ (chi3 : TL3Word → R) := by
  intro a b; cases a <;> cases b <;> simp [tl3Mul, chi3]

theorem chi21_isTrace (δ : R) : IsTL3Trace δ (chi21 δ) := by
  intro a b; cases a <;> cases b <;> simp [tl3Mul, chi21]

/-- **Every trace is a block combination** (`δ` a unit): `t = (t 1 − 2 t(U₁U₂)) χ₍₃₎ + t(U₁U₂) χ₍₂,₁₎`.
So the traces form a two-dimensional space, and the normalised ones a one-parameter family. -/
theorem tl3_trace_eq_blocks (δ δi : R) (hδ : δ * δi = 1) (t : TL3Word → R)
    (ht : IsTL3Trace δ t) (w : TL3Word) :
    t w = (t one - 2 * t u12) * chi3 w + t u12 * chi21 δ w := by
  have h1 := ht u12 u21   -- δ t(U₁) = δ t(U₂)
  have h2 := ht u1 u2     -- t(U₁U₂) = t(U₂U₁)
  have h3 := ht u1 u12    -- δ t(U₁U₂) = t(U₁)
  simp only [tl3Mul, pow_one, pow_zero, one_mul] at h1 h2 h3
  have h12 : t u1 = t u2 := by linear_combination δi * h1 + (t u2 - t u1) * hδ
  cases w <;> simp only [chi3, chi21] <;>
    first
    | ring1
    | linear_combination -h3
    | linear_combination -h3 - h12
    | linear_combination -h2

/-- The Jones (Markov) trace on `TL₃`: `t(U_i) = δ⁻¹`, `t(U₁U₂) = t(U₂U₁) = δ⁻²`. -/
def jonesTL3 (δi : R) : TL3Word → R
  | one => 1 | u1 => δi | u2 => δi | u12 => δi ^ 2 | u21 => δi ^ 2

theorem jonesTL3_isTrace (δ δi : R) (hδ : δ * δi = 1) : IsTL3Trace δ (jonesTL3 δi) := by
  intro a b; cases a <;> cases b <;> simp [tl3Mul, jonesTL3] <;>
    first
    | ring1
    | linear_combination δi * hδ
    | linear_combination -δi * hδ

/-- **Uniqueness of the Markov state on `TL₃`.** A trace with `t(1) = 1` and the Markov property
`δ t(U₂) = t(1)` (the only independent instance of `t(x U₂) = δ⁻¹ t(x)`, `x ∈ TL₂`; the instance
`x = U₁` follows from the trace property, `tl3_trace_eq_blocks`) is the Jones trace. -/
theorem tl3_markov_trace_unique (δ δi : R) (hδ : δ * δi = 1) (t : TL3Word → R)
    (ht : IsTL3Trace δ t) (hn : t one = 1) (hM : δ * t u2 = t one) :
    t = jonesTL3 δi := by
  have hb := tl3_trace_eq_blocks δ δi hδ t ht
  have hu2 := hb u2
  simp [chi3, chi21] at hu2
  -- `t(U₂) = δ t(U₁U₂)` and `δ t(U₂) = 1` give `δ² t(U₁U₂) = 1`
  have hc : t u12 = δi ^ 2 := by
    have : δ ^ 2 * t u12 = 1 := by rw [← hn, ← hM, hu2]; ring
    linear_combination δi ^ 2 * this - (t u12 * (δ * δi + 1)) * hδ
  funext w
  have hw := hb w
  cases w <;> simp [chi3, chi21, jonesTL3, hc, hn] at hw ⊢ <;> rw [hw] <;>
    linear_combination δi * hδ

/-- **The depletion weight under the Markov state**: for the Markov state, the `δ`-scaled
Jones–Wenzl projector `δ f₂ = δ·1 − U₁` has `δ² · δ t(f₂) = δ (δ² − 1)`, i.e. `[2]² tr f₂ = [3]`. -/
theorem tl3_markov_jw2 (δ δi : R) (hδ : δ * δi = 1) (t : TL3Word → R)
    (ht : IsTL3Trace δ t) (hn : t one = 1) (hM : δ * t u2 = t one) :
    δ ^ 2 * (δ * t one - t u1) = δ * (δ ^ 2 - 1) := by
  rw [tl3_markov_trace_unique δ δi hδ t ht hn hM]
  simp [jonesTL3]; linear_combination -δ * hδ

/-- With `δ = [2]_q` for a unit `q`: `[2]_q² · ([2]_q t(1) − t(U₁)) = [2]_q · [3]_q`. -/
theorem tl3_markov_jw2_q (q : Rˣ) (δi : R) (hδ : qTwoUnit q * δi = 1) (t : TL3Word → R)
    (ht : IsTL3Trace (qTwoUnit q) t) (hn : t one = 1) (hM : qTwoUnit q * t u2 = t one) :
    (qTwoUnit q) ^ 2 * (qTwoUnit q * t one - t u1) = qTwoUnit q * qThreeUnit q := by
  rw [tl3_markov_jw2 _ δi hδ t ht hn hM, qTwoUnit_sq_sub_one]

/-- **The nucleon block state is Markov iff `δ² = 2`.** -/
theorem nucleonBlock_markov_iff (δ : R) : δ * chi21 δ u2 = chi21 δ one ↔ δ ^ 2 = 2 := by
  simp [chi21]; constructor <;> intro h <;> linear_combination h

/-- With `δ = [2]_q`, `q` a unit: the nucleon block state is Markov iff `q⁴ + 1 = 0`. -/
theorem nucleonBlock_markov_iff_q (q : Rˣ) :
    qTwoUnit q * chi21 (qTwoUnit q) u2 = chi21 (qTwoUnit q) one ↔ (q : R) ^ 4 + 1 = 0 := by
  rw [nucleonBlock_markov_iff]
  have hq : (q : R) * ↑q⁻¹ = 1 := Units.mul_inv q
  -- `[2]² − 2 = q² + q⁻²` and `q² (q² + q⁻²) = q⁴ + 1`
  have key : (q : R) ^ 2 * ((qTwoUnit q) ^ 2 - 2) = (q : R) ^ 4 + 1 := by
    unfold qTwoUnit
    linear_combination (2 * (q : R) ^ 2 + (q : R) * ↑q⁻¹ + 1) * hq
  constructor <;> intro h
  · rw [← key, h]; ring
  · have h2 : (↑q⁻¹ : R) ^ 2 * (q : R) ^ 2 = 1 := by
      linear_combination ((q : R) * ↑q⁻¹ + 1) * hq
    have : (q : R) ^ 2 * ((qTwoUnit q) ^ 2 - 2) = 0 := by rw [key, h]
    linear_combination (↑q⁻¹ : R) ^ 2 * this - ((qTwoUnit q) ^ 2 - 2) * h2

/-- The current-inserted loop of `WeakCurrentInsertedTrace.lean` as a functional on `TL₃`
(block weights `[2]²` on `χ₍₃₎`, `1` on `χ₍₂,₁₎`; these are the loop eigenvalues `J_w`, `J_perp`). -/
def currentLoopState (δ : R) (w : TL3Word) : R := δ ^ 2 * chi3 w + chi21 δ w

theorem currentLoopState_isTrace (δ : R) : IsTL3Trace δ (currentLoopState δ) := by
  intro a b
  have h3 := chi3_isTrace (R := R) δ a b
  have h21 := chi21_isTrace δ a b
  simp only [currentLoopState]
  linear_combination δ ^ 2 * h3 + h21

/-- **The current loop is not the Markov state**: it satisfies the Markov property iff `2 = 0`. -/
theorem currentLoop_not_markov (δ : R) :
    δ * currentLoopState δ u2 = currentLoopState δ one ↔ (2 : R) = 0 := by
  simp [currentLoopState, chi3, chi21]; constructor <;> intro h <;> linear_combination -h

/-- **Its value on `f₂`**: with `S = φ_J(1) = δ² + 2`, `δ φ_J(f₂) · … ` cleared:
`δ · (δ φ_J(1) − φ_J(U₁)) = δ (δ² + 1)` and `φ_J(1) = δ² + 2`, so `φ_J(f₂)/φ_J(1) = (δ² + 1)/(δ² + 2)`
(`5/6` at `δ = 2`), against the Markov value `(δ² − 1)/δ²` (`3/4`). -/
theorem currentLoop_jw2 (δ : R) :
    δ * currentLoopState δ one - currentLoopState δ u1 = δ * (δ ^ 2 + 1) ∧
      currentLoopState δ one = δ ^ 2 + 2 := by
  refine ⟨?_, ?_⟩ <;> simp [currentLoopState, chi3, chi21]
  ring1

end MarkovState

end QOU.StandardModel.WeakAxialCabibboCayleyStructure
