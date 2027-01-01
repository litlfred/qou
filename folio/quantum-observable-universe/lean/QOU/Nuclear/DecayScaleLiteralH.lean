import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-!
# The decay energy scale compares the split with the electron's rewrite channel

`def:decay-energy-scale` takes `m_n − m_p = |ε|·Λ` with the covariant unit
`Λ·m_rw = m_e·[2]²·T`, where `m_rw = [2](q − q⁻¹)q⁻²` is the electron's rewrite channel.
Premise H (owner, 2026-12-07), read literally, compares two physical masses through their whole
class masses, and the electron's whole class mass is `[4]/q³`.

`c3_contradicts_literal_H`: literal H, premise N (`𝔪_n − 𝔪_p = κ·T·ε`), the electron class mass
`κ·[4]q⁻³` and C3 with the covariant unit cannot all hold at any `q > 0` (with `m_e, T, ε, κ ≠ 0`).
So the definition uses H channel-wise: a mass difference first order in `q − q⁻¹` is compared with the
electron's first-order channel. Owner card 2027-01-01 22:06:50Z, "Name channel-wise H".

Ring-first: an ordered commutative ring, `q⁻¹` as `qi` with `q * qi = 1`, no fractions,
no measured value.
-/

namespace QOU.Nuclear.DecayScaleLiteralH

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- `(q + q⁻¹)²(q² + q⁻²) = q² − 1` has no solution with `q > 0`: the difference is
`q⁴ + q² + 3 + 2q⁻² + q⁻⁴`. -/
theorem no_sol {q qi : R} (hq : q * qi = 1) (h0 : 0 < q) :
    (q + qi) ^ 2 * (q ^ 2 + qi ^ 2) ≠ q ^ 2 - 1 := by
  intro h
  have hqi : 0 < qi := by
    by_contra hc
    push Not at hc
    nlinarith
  have h2 : (q*qi)^2 = 1 := by rw [hq]; ring
  have hp : 0 < q^4 + q^2 + 3 + 2*qi^2 + qi^4 := by positivity
  nlinarith [h2]

/-- Literal H, premise N, the electron class mass `[4]/q³` and C3 with the covariant
rewrite-channel unit and count `[2]²` cannot all hold at any `q > 0`. -/
theorem c3_contradicts_literal_H {q qi Δ me Me mn mp κ T ε Λ : R}
    (hq : q * qi = 1) (h0 : 0 < q)
    (hH : Δ * Me = me * (mn - mp))
    (hN : mn - mp = κ * T * ε)
    (hMe : Me = κ * ((q + qi) * (q ^ 2 + qi ^ 2) * qi ^ 3))
    (hC3 : Δ = ε * Λ)
    (hΛ : Λ * ((q + qi) * (q - qi) * qi ^ 2) = me * (q + qi) ^ 2 * T)
    (hme : me ≠ 0) (hT : T ≠ 0) (hε : ε ≠ 0) (hκ : κ ≠ 0) : False := by
  have hqi : 0 < qi := by
    by_contra hc
    push Not at hc
    nlinarith
  have hs : 0 < q + qi := by linarith
  set mrw := (q + qi) * (q - qi) * qi ^ 2 with hmrw
  set c := (q + qi) ^ 2 with hc
  -- C3 ∧ N ∧ H force E: Me·c = κ·mrw
  have h1 : ε * (Λ * Me) = ε * (me * κ * T) := by
    calc ε * (Λ * Me) = Δ * Me := by rw [hC3]; ring
      _ = me * (κ * T * ε) := by rw [hH, hN]
      _ = ε * (me * κ * T) := by ring
  have h2 : Λ * Me = me * κ * T := mul_left_cancel₀ hε h1
  have h3 : (me * T) * (Me * c) = (me * T) * (κ * mrw) := by
    calc (me * T) * (Me * c) = (me * c * T) * Me := by ring
      _ = (Λ * mrw) * Me := by rw [hΛ]
      _ = (Λ * Me) * mrw := by ring
      _ = (me * κ * T) * mrw := by rw [h2]
      _ = (me * T) * (κ * mrw) := by ring
  have hE : Me * c = κ * mrw := mul_left_cancel₀ (mul_ne_zero hme hT) h3
  rw [hMe, mul_assoc] at hE
  have hE' : ((q + qi) * (q ^ 2 + qi ^ 2) * qi ^ 3) * c = mrw := mul_left_cancel₀ hκ hE
  -- multiply by q³ and cancel (q + qi)
  have h4 : (q + qi) * ((q + qi) ^ 2 * (q ^ 2 + qi ^ 2)) = (q + qi) * (q ^ 2 - 1) := by
    have e : q ^ 3 * (((q + qi) * (q ^ 2 + qi ^ 2) * qi ^ 3) * c) = q ^ 3 * mrw := by rw [hE']
    have l : q ^ 3 * (((q + qi) * (q ^ 2 + qi ^ 2) * qi ^ 3) * c)
        = (q + qi) * ((q + qi) ^ 2 * (q ^ 2 + qi ^ 2)) * (q * qi) ^ 3 := by rw [hc]; ring
    have r : q ^ 3 * mrw = (q + qi) * (q ^ 2 * (q * qi) ^ 2 - (q * qi) ^ 3) := by rw [hmrw]; ring
    rw [l, r, hq] at e
    simpa using e
  exact no_sol hq h0 (mul_left_cancel₀ hs.ne' h4)

end QOU.Nuclear.DecayScaleLiteralH
