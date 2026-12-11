import Mathlib.Algebra.Ring.Units
import Mathlib.Algebra.Group.Invertible.Basic
import Mathlib.Tactic.Ring
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination

/-!
# Q_β energy scale: per-Hecke-step energy and the counit closed form

Companion to `QOU/Interactions/qbeta_counit_vs_trace.lean` and the audit
`docs/audits/2026-06-16-q-beta-path-a-counit-transition-resolution.md`.

The β-decay Q-value is the framework's relation
`Q_β = ε(Δ) · 𝔈₀`, where

* `ε(Δ)` is the **coordinate-sum functional** `σ ↦ 1` (not a counit: it is not
  multiplicative) evaluated on the neutron−proton normal-form difference (the
  *net reduction content*), and
* `𝔈₀` is the **energy of one Hecke reduction step** `σ² → hσ + 𝟙`
  (`content/.../particle-interactions/energy-scale-planck.md`):
  `𝔈₀ = m_e · c_q² · ℏ_q^E` with information-speed-squared
  `c_q² = 1/(q−1)²` and action-per-tick `ℏ_q^E = (q−1)/q`.

So `Q_β = (net reduction content) × (energy per Hecke step)` — a
**coordinate-sum (transition) observable**, categorically distinct from the
Markov-trace (static loop / partition-function) mass. These lemmas pin the
two algebraic facts the resolution rests on:

1. `𝔈₀` factorises to `m_e / (q(q−1))`;
2. `ε(Δ) · 𝔈₀` is the closed form `m_e (q+1)(q²−2q−1) / (2q³)`.

`ℏ_q^E = (q−1)/q` (energy-scale action-per-tick) is **distinct** from the
Hecke parameter `h = q − q⁻¹`; they are kept separate here.

## Base ring (AGENTS.md §7c)

Generic `[CommRing R]` — **not** a field.  Nothing here is archimedean (no
ordering, no `Real.*`), and every division the narrative writes is a division
by a quantity the old statements already had to assume nonzero.  Each is
therefore carried as an invertible datum instead, which is the exact
`CommRing` analogue of that side condition:

| old field hypothesis | §7c replacement |
|---|---|
| `q ≠ 0` | `q : Rˣ`, so `1/q` is the ring element `↑q⁻¹` |
| `q - 1 ≠ 0` | `d : Rˣ` with `hd : ↑d = q − 1` |
| `(2 : R) ≠ 0` | `[Invertible (2 : R)]`, so `1/2` is `⅟(2 : R)` |

Over a field "nonzero" and "invertible" coincide, so no generality is lost
and the old statements are recovered with `Units.mk0` / `invertibleOfNonzero`.
-/

namespace QOU.Interactions.QBetaEnergyScale

variable {R : Type*} [CommRing R]

/-- Information speed squared in `q`-Planck units, `c_q² = 1/(q−1)²`, with
    the temporal weight `q − 1` carried as the unit `d : Rˣ`. -/
def cqSq (d : Rˣ) : R := (↑d⁻¹ : R) ^ 2

/-- Action per Planck tick (energy-scale convention), `ℏ_q^E = (q−1)/q`.
    Distinct from the Hecke parameter `h = q − q⁻¹`. -/
def hbarE (q d : Rˣ) : R := (d : R) * (↑q⁻¹ : R)

/-- Energy of one Hecke reduction step `σ² → hσ + 𝟙`, in units of `m_e`:
    `𝔈₀ = m_e · c_q² · ℏ_q^E`. -/
def E0 (me : R) (q d : Rˣ) : R := me * cqSq d * hbarE q d

/-- **`𝔈₀` factorisation.** The per-Hecke-step energy collapses to
    `m_e / (q(q−1))` — here in its division-free form `m_e · q⁻¹ · d⁻¹`,
    the form derived from CAL-1 (`m_e`) + CAL-2 (`q₀`). -/
theorem E0_eq (me : R) (q d : Rˣ) :
    E0 me q d = me * (↑q⁻¹ : R) * (↑d⁻¹ : R) := by
  have hdi : (↑d⁻¹ : R) * (d : R) = 1 := Units.inv_mul d
  calc E0 me q d
      = me * (↑d⁻¹ : R) ^ 2 * ((d : R) * (↑q⁻¹ : R)) := rfl
    _ = me * (↑q⁻¹ : R) * (↑d⁻¹ : R) * ((↑d⁻¹ : R) * (d : R)) := by ring
    _ = me * (↑q⁻¹ : R) * (↑d⁻¹ : R) := by rw [hdi, mul_one]

variable [Invertible (2 : R)]

/-- Coordinate sum (`σ ↦ 1`, not a counit) of the `N=0` neutron−proton NF difference,
    in `q` (via `h = q − q⁻¹`): `ε(Δ) = (q²−1)(q²−2q−1) / (2q²)`. That this is the
    coordinate sum of `Δ = NF(n) − NF(p)` is `coordSum_nfDelta_eq_epsNPq`. -/
def epsNPq (q : Rˣ) : R :=
  ((q : R) ^ 2 - 1) * ((q : R) ^ 2 - 2 * (q : R) - 1) * ⅟(2 : R) * (↑q⁻¹ : R) ^ 2

/-- **Q_β closed form.** The β-decay Q-value as *(net reduction content)*
    `×` *(per-Hecke-step energy)*:
    `Q_β = ε(Δ) · 𝔈₀ = m_e (q+1)(q²−2q−1) / (2q³)`. -/
theorem Qbeta_closed (me : R) (q d : Rˣ) (hd : (d : R) = (q : R) - 1) :
    epsNPq q * E0 me q d
      = me * ((q : R) + 1) * ((q : R) ^ 2 - 2 * (q : R) - 1) * ⅟(2 : R)
          * (↑q⁻¹ : R) ^ 3 := by
  have hdi : (↑d⁻¹ : R) * (d : R) = 1 := Units.inv_mul d
  have hq2 : (q : R) ^ 2 - 1 = (d : R) * ((q : R) + 1) := by rw [hd]; ring
  calc epsNPq q * E0 me q d
      = ((q : R) ^ 2 - 1) * ((q : R) ^ 2 - 2 * (q : R) - 1) * ⅟(2 : R)
            * (↑q⁻¹ : R) ^ 2
          * (me * (↑d⁻¹ : R) ^ 2 * ((d : R) * (↑q⁻¹ : R))) := rfl
    _ = (d : R) * ((q : R) + 1) * ((q : R) ^ 2 - 2 * (q : R) - 1) * ⅟(2 : R)
            * (↑q⁻¹ : R) ^ 2
          * (me * (↑d⁻¹ : R) ^ 2 * ((d : R) * (↑q⁻¹ : R))) := by rw [hq2]
    _ = me * ((q : R) + 1) * ((q : R) ^ 2 - 2 * (q : R) - 1) * ⅟(2 : R)
            * (↑q⁻¹ : R) ^ 3
          * (((↑d⁻¹ : R) * (d : R)) * ((↑d⁻¹ : R) * (d : R))) := by ring
    _ = me * ((q : R) + 1) * ((q : R) ^ 2 - 2 * (q : R) - 1) * ⅟(2 : R)
            * (↑q⁻¹ : R) ^ 3 := by rw [hdi, mul_one, mul_one]

/-! ## The difference element `Δ = NF(n) − NF(p)` and its coordinate sum -/

/-- Product `(a₀ + a₁σ₀)(b₀ + b₁σ₁)` in `H₃(q)`, in the normal-form basis
    `(1, σ₀, σ₁, σ₀σ₁, σ₁σ₀, σ₀σ₁σ₀)`. No Hecke reduction is needed: `σ₀σ₁` is a basis word. -/
def linProd (a0 a1 b0 b1 : R) : Fin 6 → R := ![a0 * b0, a1 * b0, a0 * b1, a1 * b1, 0, 0]

/-- Single-wrap proton normal form `NF(p) = σ₀(σ₁ − h/2)`. -/
def nfProton (h : R) : Fin 6 → R := linProd 0 1 (-(h * ⅟(2 : R))) 1

/-- Single-wrap neutron normal form `NF(n) = (σ₀ − h/2)(σ₁ − h)`. -/
def nfNeutron (h : R) : Fin 6 → R := linProd (-(h * ⅟(2 : R))) 1 (-h) 1

/-- `Δ = NF(n) − NF(p)`. -/
def nfDelta (h : R) : Fin 6 → R := nfNeutron h - nfProton h

/-- Coordinate-sum functional `σ ↦ 1` on the normal-form basis. -/
def coordSum (v : Fin 6 → R) : R := v 0 + v 1 + v 2 + v 3 + v 4 + v 5

/-- The shared `σ₀σ₁` term cancels: `Δ = (h²/2)·1 − (h/2)σ₀ − (h/2)σ₁`. -/
theorem nfDelta_eq (h : R) :
    nfDelta h = ![h ^ 2 * ⅟(2 : R), -(h * ⅟(2 : R)), -(h * ⅟(2 : R)), 0, 0, 0] := by
  have h2 : (2 : R) * ⅟(2 : R) = 1 := mul_invOf_self 2
  funext i
  fin_cases i <;> simp [nfDelta, nfNeutron, nfProton, linProd] <;>
    first | ring1 | linear_combination h * h2

/-- `ε(Δ) = h²/2 − h`. -/
theorem coordSum_nfDelta (h : R) : coordSum (nfDelta h) = h ^ 2 * ⅟(2 : R) - h := by
  simp [coordSum, nfDelta, nfNeutron, nfProton, linProd]
  ring

/-- With `h = q − q⁻¹`, `ε(Δ) = (q²−1)(q²−2q−1)/(2q²)`. -/
theorem coordSum_nfDelta_eq_epsNPq (q : Rˣ) :
    coordSum (nfDelta ((q : R) - (↑q⁻¹ : R))) = epsNPq q := by
  rw [coordSum_nfDelta]
  have hqi : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
  have h2 : (2 : R) * ⅟(2 : R) = 1 := mul_invOf_self 2
  unfold epsNPq
  linear_combination ((q : R) - (↑q⁻¹ : R)) * h2
    - ⅟(2 : R) * (((q : R) - (↑q⁻¹ : R)) * ((q : R) - 2) + (q : R) * ((q : R) - 2 - (↑q⁻¹ : R))
      + (q : R) * ((q : R) - 2) * ((q : R) * (↑q⁻¹ : R) - 1)) * hqi

/-- **`prop:qbeta-counit-closed-form`.** For the single-wrap typed-crossing normal forms,
    the coordinate sum of `Δ = NF(n) − NF(p)` times the per-Hecke-step energy is
    `ε(Δ) · 𝔈₀ = m_e (q+1)(q²−2q−1) / (2q³)`. -/
theorem Qbeta_closed_of_typed_crossings (me : R) (q d : Rˣ) (hd : (d : R) = (q : R) - 1) :
    coordSum (nfDelta ((q : R) - (↑q⁻¹ : R))) * E0 me q d
      = me * ((q : R) + 1) * ((q : R) ^ 2 - 2 * (q : R) - 1) * ⅟(2 : R)
          * (↑q⁻¹ : R) ^ 3 := by
  rw [coordSum_nfDelta_eq_epsNPq, Qbeta_closed me q d hd]

end QOU.Interactions.QBetaEnergyScale
