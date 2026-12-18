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

end QOU.StandardModel.WeakAxialCabibboCayleyStructure
