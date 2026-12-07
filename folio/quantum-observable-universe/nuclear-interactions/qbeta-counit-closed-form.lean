import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import QOU.Confinement.qbeta_energy_scale

/-!
# Closed form of `ε(Δ)·𝔈₀`, derived from the typed crossings

-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/qbeta-counit-closed-form.md

The library theorem `QOU.Interactions.QBetaEnergyScale.Qbeta_closed` multiplies
an already-given value `epsNPq q = (q²-1)(q²-2q-1)/(2q²)` by `𝔈₀`. This file
derives that value from the element `Δ = NF(n) - NF(p)` itself, as the proof
of `prop:qbeta-counit-closed-form` does:

* `delta_eq` — in any `R`-algebra, `NF(n) - NF(p) = (h²/2)·1 - (h/2)σ₀ - (h/2)σ₁`
  for `NF(p) = σ₀(σ₁ - h/2)`, `NF(n) = (σ₀ - h/2)(σ₁ - h)`;
* `functional_delta` — any `R`-linear functional with values `a, b, c` on
  `1, σ₀, σ₁` sends `Δ` to `(h²/2)a - (h/2)(b + c)`; hence the coordinate sum
  (`1, 1, 1`) gives `ε(Δ) = h²/2 - h` and the Markov trace (`1, z, z`) gives
  `tr(Δ) = h²/2 - hz` (`eps_delta`, `trace_delta`), equal at `z = 1`;
* `eps_in_q` — with `h = q - q⁻¹`, `h²/2 - h = (q²-1)(q²-2q-1)/(2q²)`;
* `qbeta_counit_closed_form` — `ε(Δ)·𝔈₀ = m_e (q+1)(q²-2q-1)/(2q³)`.

Ring-first: `R` a commutative ring with `2` invertible, `q : Rˣ`, and the
temporal weight `q - 1` carried as a unit `d`. `m_e` is a ring element; no
measured value enters.
-/

namespace QOU.Nuclear.QbetaCounitClosedForm

open QOU.Interactions.QBetaEnergyScale

variable {R A : Type*} [CommRing R] [Invertible (2 : R)] [Ring A] [Algebra R A]

/-- Typed-crossing normal form of the proton `[u,u,d]`: `σ₀(σ₁ - h/2)`. -/
def nfP (σ₀ σ₁ : A) (h : R) : A := σ₀ * (σ₁ - (h * ⅟(2 : R)) • (1 : A))

/-- Typed-crossing normal form of the neutron `[u,d,d]`: `(σ₀ - h/2)(σ₁ - h)`. -/
def nfN (σ₀ σ₁ : A) (h : R) : A := (σ₀ - (h * ⅟(2 : R)) • (1 : A)) * (σ₁ - h • (1 : A))

/-- **The difference element.** The shared `σ₀σ₁` cancels. -/
theorem delta_eq (σ₀ σ₁ : A) (h : R) :
    nfN σ₀ σ₁ h - nfP σ₀ σ₁ h
      = (h ^ 2 * ⅟(2 : R)) • (1 : A) - (h * ⅟(2 : R)) • σ₀ - (h * ⅟(2 : R)) • σ₁ := by
  have h2 : (2 : R) * ⅟(2 : R) = 1 := mul_invOf_self 2
  unfold nfN nfP
  simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one, one_mul]
  have e : (h * ⅟(2 : R)) • σ₀ = (h - h * ⅟(2 : R)) • σ₀ := by
    congr 1; linear_combination h * h2
  conv_rhs => rw [e]
  module

/-- **Any linear functional on `Δ`**, from its values on `1, σ₀, σ₁`. -/
theorem functional_delta (φ : A →ₗ[R] R) (σ₀ σ₁ : A) (h a b c : R)
    (h1 : φ 1 = a) (h0 : φ σ₀ = b) (h1' : φ σ₁ = c) :
    φ (nfN σ₀ σ₁ h - nfP σ₀ σ₁ h) = h ^ 2 * ⅟(2 : R) * a - h * ⅟(2 : R) * (b + c) := by
  rw [delta_eq, map_sub, map_sub, map_smul, map_smul, map_smul, h1, h0, h1', smul_eq_mul,
    smul_eq_mul, smul_eq_mul]
  ring

/-- **The coordinate sum** (`1, σ₀, σ₁ ↦ 1`) gives `ε(Δ) = h²/2 - h`. -/
theorem eps_delta (ε : A →ₗ[R] R) (σ₀ σ₁ : A) (h : R)
    (h1 : ε 1 = 1) (h0 : ε σ₀ = 1) (h1' : ε σ₁ = 1) :
    ε (nfN σ₀ σ₁ h - nfP σ₀ σ₁ h) = h ^ 2 * ⅟(2 : R) - h := by
  have h2 : (2 : R) * ⅟(2 : R) = 1 := mul_invOf_self 2
  rw [functional_delta ε σ₀ σ₁ h 1 1 1 h1 h0 h1']
  linear_combination (-h) * h2

/-- **The Markov trace** (`tr 1 = 1`, `tr σᵢ = z`) gives `tr(Δ) = h²/2 - hz`;
at `z = 1` it coincides with `ε(Δ)`. -/
theorem trace_delta (tr : A →ₗ[R] R) (σ₀ σ₁ : A) (h z : R)
    (h1 : tr 1 = 1) (h0 : tr σ₀ = z) (h1' : tr σ₁ = z) :
    tr (nfN σ₀ σ₁ h - nfP σ₀ σ₁ h) = h ^ 2 * ⅟(2 : R) - h * z := by
  have h2 : (2 : R) * ⅟(2 : R) = 1 := mul_invOf_self 2
  rw [functional_delta tr σ₀ σ₁ h 1 z z h1 h0 h1']
  linear_combination (-(h * z)) * h2

omit [Invertible (2 : R)] in
private theorem aux1 (q : Rˣ) : ((q : R) ^ 2 - 1) * (↑q⁻¹ : R) = (q : R) - (↑q⁻¹ : R) := by
  have hqi : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
  linear_combination (q : R) * hqi

omit [Invertible (2 : R)] in
private theorem aux2 (q : Rˣ) :
    ((q : R) ^ 2 - 2 * (q : R) - 1) * (↑q⁻¹ : R) = (q : R) - 2 - (↑q⁻¹ : R) := by
  have hqi : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
  linear_combination ((q : R) - 2) * hqi

/-- **`ε(Δ)` in `q`**: with `h = q - q⁻¹`, `h²/2 - h = (q²-1)(q²-2q-1)/(2q²)`. -/
theorem eps_in_q (q : Rˣ) :
    ((q : R) - (↑q⁻¹ : R)) ^ 2 * ⅟(2 : R) - ((q : R) - (↑q⁻¹ : R)) = epsNPq q := by
  have h2 : (2 : R) * ⅟(2 : R) = 1 := mul_invOf_self 2
  unfold epsNPq
  have e : ((q : R) ^ 2 - 1) * ((q : R) ^ 2 - 2 * (q : R) - 1) * ⅟(2 : R) * (↑q⁻¹ : R) ^ 2
      = (((q : R) ^ 2 - 1) * (↑q⁻¹ : R)) * (((q : R) ^ 2 - 2 * (q : R) - 1) * (↑q⁻¹ : R))
          * ⅟(2 : R) := by ring
  rw [e, aux1, aux2]
  linear_combination ((q : R) - (↑q⁻¹ : R)) * h2

/-- **`prop:qbeta-counit-closed-form`.** For the coordinate-sum functional `ε` on the
neutron–proton difference of typed-crossing normal forms, with `h = q - q⁻¹`,
`ε(Δ)·𝔈₀ = m_e (q+1)(q²-2q-1)/(2q³)` (`𝔈₀ = m_e/(q(q-1))`, `d = q - 1`). -/
theorem qbeta_counit_closed_form (ε : A →ₗ[R] R) (σ₀ σ₁ : A) (me : R) (q d : Rˣ)
    (hd : (d : R) = (q : R) - 1)
    (h1 : ε 1 = 1) (h0 : ε σ₀ = 1) (h1' : ε σ₁ = 1) :
    ε (nfN σ₀ σ₁ ((q : R) - (↑q⁻¹ : R)) - nfP σ₀ σ₁ ((q : R) - (↑q⁻¹ : R))) * E0 me q d
      = me * ((q : R) + 1) * ((q : R) ^ 2 - 2 * (q : R) - 1) * ⅟(2 : R)
          * (↑q⁻¹ : R) ^ 3 := by
  rw [eps_delta ε σ₀ σ₁ _ h1 h0 h1', eps_in_q q]
  exact Qbeta_closed me q d hd

end QOU.Nuclear.QbetaCounitClosedForm
