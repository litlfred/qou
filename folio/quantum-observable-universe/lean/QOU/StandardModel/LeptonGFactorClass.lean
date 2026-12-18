/-
  Copyright (c) 2026 litlfred. All rights reserved.
  Audit: docs/audits/2026-12-18-muon-g2-six-step.md

  Class-level magnetic responses of the leptons (a no-go). Labels D4c, C5u, T1 are those of
  `computations/probes/muon_g2_2026_12_18/attackA1{,prime}/PREREGISTRATION.md`.

  Ring-first: `[CommRing R]` (plus `[NoZeroDivisors R]` where a cancellation is needed),
  no ℝ, no division, no `Matrix`. `q` is a unit of `R`, given with its inverse `qi` and
  `q * qi = 1`. A 2×2 block element is a 4-tuple of entries; `mul2`/`tr2` are written out.

  Contents.
  * `tr_electron_21`: in the `(2,1)` block, `tr(S₀S₁S₀) = 0` (electron `e = σ₀σ₁σ₀`).
  * `tr_muon_21`: `tr(S₀⁴S₁⁻¹) = −h(1+h²)(h²+3)`, `h = q − qi` (muon `σ₀⁴σ₁⁻¹`).
  * `class_response_universal_forces_scalar` (no-go): if a central magnetic vertex
    `z₃E₍₃₎ + z₂₁E₍₂,₁₎` gives the electron and the muon the same reduced response `κ`
    (stated without division: `F(ℓ,V) = κ·m(ℓ)`), then `z₃ = z₂₁ = κ`: the vertex is a scalar.
  * `character_double_commutator`: every trace kills `[X,[X,V]]`, so the A1 conjugation
    dressing (D4c) gives `c ≡ 0` for every class-level response.
  * `quadratic_response_unit`: for a unit `u` (any braid), `u * u⁻¹ = 1`, so the bar-unitary
    quadratic response of C5u equals the mass for EVERY photon direction (vacuous T1 pass).
-/
import Mathlib.Algebra.Algebra.Defs
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.GroupWithZero.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

namespace QOU.StandardModel.LeptonGFactorClass

section Blocks

variable {R : Type*} [CommRing R]

/-- 2×2 product on 4-tuples `(a₁₁, a₁₂, a₂₁, a₂₂)`. -/
def mul2 (A B : R × R × R × R) : R × R × R × R :=
  (A.1 * B.1 + A.2.1 * B.2.2.1, A.1 * B.2.1 + A.2.1 * B.2.2.2,
   A.2.2.1 * B.1 + A.2.2.2 * B.2.2.1, A.2.2.1 * B.2.1 + A.2.2.2 * B.2.2.2)

/-- 2×2 trace. -/
def tr2 (A : R × R × R × R) : R := A.1 + A.2.2.2

/-- `(2,1)` block of `σ₀` (A1 probe, Lean `s1m`): `[[q,0],[1,−q⁻¹]]`. -/
def S0 (q qi : R) : R × R × R × R := (q, 0, 1, -qi)
/-- `(2,1)` block of `σ₁`: `[[−q⁻¹,1],[0,q]]`. -/
def S1 (q qi : R) : R × R × R × R := (-qi, 1, 0, q)
/-- `(2,1)` block of `σ₁⁻¹ = σ₁ − h`: `[[−q,1],[0,q⁻¹]]`. -/
def S1inv (q qi : R) : R × R × R × R := (-q, 1, 0, qi)

theorem S1_mul_S1inv (q qi : R) (hq : q * qi = 1) :
    mul2 (S1 q qi) (S1inv q qi) = (1, 0, 0, 1) := by
  simp only [mul2, S1, S1inv, Prod.mk.injEq]
  refine ⟨by linear_combination hq, by ring, by ring, by linear_combination hq⟩

/-- **Electron, block `(2,1)`:** `tr(S₀S₁S₀) = 0` for every `q`. -/
theorem tr_electron_21 (q qi : R) (hq : q * qi = 1) :
    tr2 (mul2 (mul2 (S0 q qi) (S1 q qi)) (S0 q qi)) = 0 := by
  simp only [tr2, mul2, S0, S1]
  linear_combination (qi - q) * hq

/-- **Muon, block `(2,1)`:** `tr(S₀⁴S₁⁻¹) = −h(1+h²)(h²+3)` with `h = q − qi`. -/
theorem tr_muon_21 (q qi : R) (hq : q * qi = 1) :
    tr2 (mul2 (mul2 (mul2 (mul2 (S0 q qi) (S0 q qi)) (S0 q qi)) (S0 q qi)) (S1inv q qi))
      = -((q - qi) * (1 + (q - qi) ^ 2) * ((q - qi) ^ 2 + 3)) := by
  simp only [tr2, mul2, S0, S1inv]
  linear_combination (-(q - qi) * (5 * q ^ 2 - 5 * q * qi + 5 * qi ^ 2 + 3)) * hq

/-- `tr(S₀S₁⁻¹) = 1 − q² − qi²`, so `χ₍₂,₁₎(V)/2 ≠ 1` unless `q² + q⁻² = −1` (`[3]_q = 0`). -/
theorem tr_V_21 (q qi : R) :
    tr2 (mul2 (S0 q qi) (S1inv q qi)) = 1 - q ^ 2 - qi ^ 2 := by
  simp only [tr2, mul2, S0, S1inv]; ring

end Blocks

section NoGo

variable {R : Type*} [CommRing R] [NoZeroDivisors R]

/-- **No-go for central magnetic vertices (two-row Markov trace).**
Block data: the mass of a lepton is `y₃a + y₂₁b` (`a`, `b` its rescaled `(3)` and `(2,1)`
characters); a central vertex `z₃E₍₃₎ + z₂₁E₍₂,₁₎` gives the response `y₃z₃a + y₂₁z₂₁b`.
The electron has `b = 0` (`tr_electron_21`). If the electron and the muon both have reduced
response `κ` (written `F = κ·m`, no division), and `y₃a_e ≠ 0`, `y₂₁b_μ ≠ 0`, then
`z₃ = κ` and `z₂₁ = κ`: the only lepton-universal central vertex is the scalar `κ·1`. -/
theorem class_response_universal_forces_scalar (y3 y21 ae amu bmu z3 z21 k : R)
    (he : y3 * ae ≠ 0) (hmu : y21 * bmu ≠ 0)
    (Te : y3 * z3 * ae = k * (y3 * ae))
    (Tmu : y3 * z3 * amu + y21 * z21 * bmu = k * (y3 * amu + y21 * bmu)) :
    z3 = k ∧ z21 = k := by
  have h3 : (y3 * ae) * (z3 - k) = 0 := by linear_combination Te
  have hz3 : z3 = k := by
    rcases mul_eq_zero.mp h3 with h | h
    · exact absurd h he
    · exact sub_eq_zero.mp h
  subst hz3
  have h21 : (y21 * bmu) * (z21 - z3) = 0 := by linear_combination Tmu
  refine ⟨rfl, ?_⟩
  rcases mul_eq_zero.mp h21 with h | h
  · exact absurd h hmu
  · exact sub_eq_zero.mp h

end NoGo

section Traces

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- **D4c is invisible to every class-level response:** a trace (any `R`-linear map with
`tr (x y) = tr (y x)`) kills the double commutator `XXV − (XVX + XVX) + VXX`. Products are kept in
the written order; only cyclicity is used. -/
theorem character_double_commutator (tr : A →ₗ[R] R)
    (hcyc : ∀ x y : A, tr (x * y) = tr (y * x)) (X V : A) :
    tr (X * X * V - (X * V * X + X * V * X) + V * X * X) = 0 := by
  have h1 : tr (X * X * V) = tr (X * V * X) := by
    rw [mul_assoc, hcyc]
  have h2 : tr (V * X * X) = tr (X * V * X) := by
    rw [hcyc, ← mul_assoc]
  rw [map_add, map_sub, map_add, h1, h2]
  ring

/-- **C5u is vacuous:** for any unit `u` of `A` (any braid, magnetic or electric direction),
`u · u⁻¹ = 1`, so every response of the form `F(ℓ, u u†)` with `u† = u⁻¹` equals `F(ℓ, 1)`. -/
theorem quadratic_response_unit {S : Type*} (F : A → A → S) (l : A) (u : Aˣ) :
    F l ((u : A) * ((u⁻¹ : Aˣ) : A)) = F l 1 := by
  rw [Units.mul_inv]

end Traces

end QOU.StandardModel.LeptonGFactorClass
