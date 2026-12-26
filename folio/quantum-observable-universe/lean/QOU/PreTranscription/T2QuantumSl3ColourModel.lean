/-
Copyright (c) 2026 litlfred. Released under CC BY 4.0.

# A model of the colour clauses: the Jimbo braiding on a rank-three object

On `W = R³` (basis `e₀, e₁, e₂`), with `q * qi = 1` and `h = q - qi`, the Jimbo braiding
`Ř (eᵢ⊗eᵢ) = q eᵢ⊗eᵢ`, `Ř (eᵢ⊗eⱼ) = eⱼ⊗eᵢ` (`i < j`), `Ř (eⱼ⊗eᵢ) = eᵢ⊗eⱼ + h eⱼ⊗eᵢ` (`i < j`):

* satisfies the Hecke relation `(Ř - q)(Ř + qi) = 0` (`hecke`);
* satisfies the braid relation on `W ⊗ W ⊗ W` (`braid`);
* is chiral: `Ř²` has off-diagonal coefficient `h` (`chiral_coeff`), so it is not a scalar
  wherever `h ≠ 0`;
* one HOMFLYPT skein relation `X - X⁻¹ = q - qi` fixes the Hecke parameter up to the deck map
  (`same_skein_same_q`);
* its `-qi`-eigenvectors `eⱼ⊗eᵢ - q eᵢ⊗eⱼ` (`i < j`) are, up to units, the partial derivatives of
  the `q`-volume form `w = Σ_σ (-qi)^{ℓ(σ)} e_{σ₀}e_{σ₁}e_{σ₂}` (`partial_vol`), so the colour vacuum
  ring of clause 4 is the quantum polynomial ring `xⱼ xᵢ = q xᵢ xⱼ`.

Tensors are coefficient functions; ring-first; no `Matrix`, no fractions.
-/
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

namespace QOU.PreTranscription.T2QuantumSl3ColourModel

open Finset

variable {R : Type*} [CommRing R]

/-- Two-fold tensors on `R³` as coefficient functions. -/
abbrev T2 (R : Type*) := Fin 3 → Fin 3 → R
/-- Three-fold tensors on `R³`. -/
abbrev T3 (R : Type*) := Fin 3 → Fin 3 → Fin 3 → R

/-- The braiding on coefficients: `(Ř t) a b`. -/
def br (q qi : R) (t : T2 R) : T2 R := fun a b =>
  if a = b then q * t a a
  else if a < b then t b a
  else t b a + (q - qi) * t a b

/-- `Ř` on the first two factors. -/
def br12 (q qi : R) (t : T3 R) : T3 R := fun a b c => br q qi (fun x y => t x y c) a b
/-- `Ř` on the last two factors. -/
def br23 (q qi : R) (t : T3 R) : T3 R := fun a b c => br q qi (fun x y => t a x y) b c

theorem hecke (q qi : R) (hq : q * qi = 1) (t : T2 R) :
    br q qi (br q qi t) = fun a b => (q - qi) * br q qi t a b + t a b := by
  funext a b
  fin_cases a <;> fin_cases b <;> simp [br] <;> grind

theorem braid (q qi : R) (hq : q * qi = 1) (t : T3 R) :
    br12 q qi (br23 q qi (br12 q qi t)) = br23 q qi (br12 q qi (br23 q qi t)) := by
  funext a b c
  fin_cases a <;> fin_cases b <;> fin_cases c <;> simp [br12, br23, br] <;> grind

/-- The basis tensor `eᵢ ⊗ eⱼ`. -/
def basis2 (i j : Fin 3) : T2 R := fun a b => if a = i ∧ b = j then 1 else 0

theorem chiral_coeff (q qi : R) : br q qi (br q qi (basis2 1 0)) 0 1 = q - qi := by
  simp [br, basis2]

/-- The `q`-volume form `Σ_σ (-qi)^{ℓ(σ)} e_{σ₀} ⊗ e_{σ₁} ⊗ e_{σ₂}`, by coefficients. -/
def vol (qi : R) : T3 R := fun a b c =>
  if (a, b, c) = (0, 1, 2) then 1
  else if (a, b, c) = (1, 0, 2) ∨ (a, b, c) = (0, 2, 1) then -qi
  else if (a, b, c) = (1, 2, 0) ∨ (a, b, c) = (2, 0, 1) then qi ^ 2
  else if (a, b, c) = (2, 1, 0) then -qi ^ 3
  else 0

/-- The relation tensor `eⱼ ⊗ eᵢ - q eᵢ ⊗ eⱼ`. -/
def rel (q : R) (i j : Fin 3) : T2 R := fun a b => basis2 j i a b - q * basis2 i j a b

/-- The relations are `-qi`-eigenvectors of the braiding. -/
theorem br_rel (q qi : R) (hq : q * qi = 1) (i j : Fin 3) (hij : i < j) :
    br q qi (rel q i j) = fun a b => -qi * rel q i j a b := by
  funext a b
  fin_cases i <;> fin_cases j <;> simp at hij <;> fin_cases a <;> fin_cases b <;>
    simp [br, rel, basis2] <;> grind

/-- The partial derivatives of the volume form are the relations, up to units:
`∂₀ w = -qi·(e₂⊗e₁ - q e₁⊗e₂)`, `∂₁ w = qi²·(e₂⊗e₀ - q e₀⊗e₂)`, `∂₂ w = -qi³·(e₁⊗e₀ - q e₀⊗e₁)`. -/
theorem partial_vol (q qi : R) (hq : q * qi = 1) :
    vol qi 0 = (fun a b => -qi * rel q 1 2 a b) ∧
    vol qi 1 = (fun a b => qi ^ 2 * rel q 0 2 a b) ∧
    vol qi 2 = (fun a b => -qi ^ 3 * rel q 0 1 a b) := by
  refine ⟨?_, ?_, ?_⟩ <;> funext a b <;> fin_cases a <;> fin_cases b <;>
    simp [vol, rel, basis2] <;> grind

/-- **One skein relation fixes `q` up to the deck map.** If a strand's braiding satisfies the
HOMFLYPT skein relation `X - X⁻¹ = z` with the same `z = q - qi` as the aether's, its own Hecke
parameter `p` (with `p * pi = 1`) is `q` or `-qi`: `(p - q) * (1 + pi * qi) = 0`. -/
theorem same_skein_same_q (q qi p pi : R) (hq : q * qi = 1) (hp : p * pi = 1)
    (hz : p - pi = q - qi) : (p - q) * (1 + pi * qi) = 0 := by
  linear_combination hz + qi * hp - pi * hq

end QOU.PreTranscription.T2QuantumSl3ColourModel
