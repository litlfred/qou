import Mathlib.Tactic.Ring
import Mathlib.Algebra.Order.AbsoluteValue.Basic
import Mathlib.Algebra.Order.Ring.Abs
import QOU.Nuclear.NucleonSplitScale

/-!
# C3 reduces exactly to two premises, N and E

Proof attempt for `conj:decay-energy-scale` (bean `qou-tcnr`), preregistration
`computations/probes/np_c3_proof/PREREGISTRATION.md` (commit `8bdcd8f26`).

The carrier `QOU.Nuclear.SplitScale.NucleonSplitScale` says `Δ_np = |ε|·Λ`, with the covariant unit
`Λ·m_rw = m_e·c·T` (`c = [2]²`, the per-state electron count K2; `T` the tower). Premise H (owner
2026-12-07) compares physical masses through class masses `𝔪_n, 𝔪_p, 𝔪_e`, here in cleared form
`Δ·𝔪_e = m_e·(𝔪_n − 𝔪_p)`. This file proves that, under H:

* `c3_of_N_E`: (N) `𝔪_n − 𝔪_p = κ·T·ε` and (E) `𝔪_e·c = κ·m_rw` give `Δ = ε·Λ`, for any
  normalisation `κ ≠ 0` of the class masses (κ cancels: degree 0).
* `E_of_c3_N`: conversely, C3 and N force E. So, given H and N, C3 *is* E.
* `cell_eq`: the channel identity. With `3ε = h·t` and `m_rw = [2]·h·q⁻²` (`h = q − q⁻¹`), the
  dimensionless cell is `3·(Δ/(m_e T)) = [2]·q²·t`; the `h` of the nucleon K-jump cancels the `h` of
  the electron's rewrite channel.

Neither N nor E follows from `def:mass-identity` (the production functional is a whole-space trace and
takes no sector label; literal H with the whole electron class mass `[4]/q³` gives a zero classical split).
They are the two premises C3 rests on. Ring-first: no fractions, inverses as `q * qi = 1`; no measured value.
-/

namespace QOU.Nuclear.NPSplitScaleReduction

variable {R : Type*} [CommRing R]

/-- **N ∧ E ⇒ C3 (cleared).** Premise H in cleared form, N, E and the covariant unit give `Δ = ε·Λ`. -/
theorem c3_of_N_E [IsDomain R] {Δ me meCl mn mp κ T ε c mrw Λ : R}
    (hH : Δ * meCl = me * (mn - mp)) (hN : mn - mp = κ * T * ε) (hE : meCl * c = κ * mrw)
    (hΛ : Λ * mrw = me * c * T) (hκ : κ ≠ 0) (hrw : mrw ≠ 0) : Δ = ε * Λ := by
  have h1 : (Δ * mrw) * κ = (ε * Λ * mrw) * κ := by
    calc (Δ * mrw) * κ = Δ * (meCl * c) := by rw [hE]; ring
      _ = (Δ * meCl) * c := by ring
      _ = me * (κ * T * ε) * c := by rw [hH, hN]
      _ = ε * (me * c * T) * κ := by ring
      _ = (ε * Λ * mrw) * κ := by rw [← hΛ]; ring
  have h2 : Δ * mrw = ε * Λ * mrw := mul_right_cancel₀ hκ h1
  exact mul_right_cancel₀ hrw h2

/-- **C3 ∧ N ⇒ E.** Under H, if C3 holds with the covariant unit and N holds, the electron's class
mass is (κ times) its per-state rewrite channel. So E is necessary, not only sufficient. -/
theorem E_of_c3_N [IsDomain R] {Δ me meCl mn mp κ T ε c mrw Λ : R}
    (hH : Δ * meCl = me * (mn - mp)) (hN : mn - mp = κ * T * ε) (hC3 : Δ = ε * Λ)
    (hΛ : Λ * mrw = me * c * T) (hme : me ≠ 0) (hT : T ≠ 0) (hε : ε ≠ 0) :
    meCl * c = κ * mrw := by
  have h1 : ε * (Λ * meCl) = ε * (me * κ * T) := by
    calc ε * (Λ * meCl) = Δ * meCl := by rw [hC3]; ring
      _ = me * (κ * T * ε) := by rw [hH, hN]
      _ = ε * (me * κ * T) := by ring
  have h2 : Λ * meCl = me * κ * T := mul_left_cancel₀ hε h1
  have h3 : (me * T) * (meCl * c) = (me * T) * (κ * mrw) := by
    calc (me * T) * (meCl * c) = (me * c * T) * meCl := by ring
      _ = (Λ * mrw) * meCl := by rw [hΛ]
      _ = (Λ * meCl) * mrw := by ring
      _ = (me * κ * T) * mrw := by rw [h2]
      _ = (me * T) * (κ * mrw) := by ring
  exact mul_left_cancel₀ (mul_ne_zero hme hT) h3

/-- **The carrier from N and E.** With `|ε| = ε` (the doublet orientation of the 2026-12-05 label
ruling) and `0 < Λ`, N and E under H give an instance of the C3 carrier. -/
theorem nucleonSplitScale_of_N_E [LinearOrder R] [IsDomain R] {Δ me meCl mn mp κ T ε c mrw Λ : R}
    (hH : Δ * meCl = me * (mn - mp)) (hN : mn - mp = κ * T * ε) (hE : meCl * c = κ * mrw)
    (hΛ : Λ * mrw = me * c * T) (hκ : κ ≠ 0) (hrw : mrw ≠ 0) (habs : |ε| = ε) (hpos : 0 < Λ) :
    QOU.Nuclear.SplitScale.NucleonSplitScale Λ Δ ε where
  scale_pos := hpos
  split_eq := by rw [habs]; exact c3_of_N_E hH hN hE hΛ hκ hrw

/-- **Channel identity.** With `3ε = h·t` (per-state K-jump on equal nucleon traces,
`SectorStateNormalisation.perState_equal_traces`), the electron's rewrite channel
`m_rw = [2]·h·qi²` (T12b), and the cell `X` defined by `X·m_rw = ε·[2]²`, the `h` cancels:
`3X = [2]·q²·t`. -/
theorem cell_eq [IsDomain R] {q qi ε t X : R} (hq : q * qi = 1) (h3 : 3 * ε = (q - qi) * t)
    (hX : X * ((q + qi) * (q - qi) * qi ^ 2) = ε * (q + qi) ^ 2)
    (hh : q - qi ≠ 0) (h2 : q + qi ≠ 0) :
    3 * X = (q + qi) * q ^ 2 * t := by
  have h1 : ((q + qi) * (q - qi)) * (3 * X * qi ^ 2) = ((q + qi) * (q - qi)) * ((q + qi) * t) := by
    calc ((q + qi) * (q - qi)) * (3 * X * qi ^ 2)
        = 3 * (X * ((q + qi) * (q - qi) * qi ^ 2)) := by ring
      _ = 3 * (ε * (q + qi) ^ 2) := by rw [hX]
      _ = (3 * ε) * (q + qi) ^ 2 := by ring
      _ = ((q + qi) * (q - qi)) * ((q + qi) * t) := by rw [h3]; ring
  have h4 : 3 * X * qi ^ 2 = (q + qi) * t := mul_left_cancel₀ (mul_ne_zero h2 hh) h1
  calc 3 * X = 3 * X * (q * qi) ^ 2 := by rw [hq]; ring
    _ = (3 * X * qi ^ 2) * q ^ 2 := by ring
    _ = (q + qi) * q ^ 2 * t := by rw [h4]; ring

/-- **Literal H gives no classical split.** At the classical point `q = qi = 1` the K-jump vanishes,
so `3ε = 0`: divided by the whole electron class mass (`[4]/q³ ↦ 4`, a unit away from zero) the cell
is zero. Only a denominator with a matching zero (the rewrite channel) leaves a finite nonzero value. -/
theorem literalH_classical_zero {q qi ε t : R} (h3 : 3 * ε = (q - qi) * t) (h1 : q = 1) (h1' : qi = 1) :
    3 * ε = 0 := by
  rw [h3, h1, h1']; ring

end QOU.Nuclear.NPSplitScaleReduction
