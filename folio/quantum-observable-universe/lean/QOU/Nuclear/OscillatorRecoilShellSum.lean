import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.Ring

/-!
# Oscillator shell sums and the centre-of-mass recoil

Closed shells of the 3D harmonic oscillator: shell `N` holds `2(N+1)(N+2)` nucleons
(spin and isospin), each with oscillator quantum number `N + 3/2`. Written without
fractions (ring-first): `shellCount K` is the nucleon number of `K` full shells and
`shellQuanta K` is twice the summed `(N + 3/2)`.
-/

namespace QOU.Nuclear.HORecoil

open Finset

/-- Nucleons in the first `K` oscillator shells. -/
def shellCount (K : ℕ) : ℕ := ∑ N ∈ range K, 2 * (N + 1) * (N + 2)

/-- Twice the summed oscillator quanta `N + 3/2` over the first `K` shells. -/
def shellQuanta (K : ℕ) : ℕ := ∑ N ∈ range K, 2 * (N + 1) * (N + 2) * (2 * N + 3)

/-- `3 · A(K) = 2 K (K+1) (K+2)`. -/
theorem three_mul_shellCount (K : ℕ) :
    3 * shellCount K = 2 * K * (K + 1) * (K + 2) := by
  induction K with
  | zero => simp [shellCount]
  | succ k ih =>
    simp only [shellCount, sum_range_succ] at ih ⊢
    rw [mul_add, ih]; ring

/-- `shellQuanta K = K (K+1)² (K+2)`, i.e. the summed `N + 3/2` is `K(K+1)²(K+2)/2`. -/
theorem shellQuanta_closed (K : ℕ) :
    shellQuanta K = K * (K + 1) ^ 2 * (K + 2) := by
  induction K with
  | zero => simp [shellQuanta]
  | succ k ih =>
    simp only [shellQuanta, sum_range_succ] at ih ⊢
    rw [ih]; ring

/-- The 4He shell (`K = 1`): four nucleons, summed quanta `6` (twice: `12`). -/
example : shellCount 1 = 4 ∧ shellQuanta 1 = 12 := by decide

/-- The 16O shells (`K = 2`): sixteen nucleons, summed quanta `36` (twice: `72`). -/
example : shellCount 2 = 16 ∧ shellQuanta 2 = 72 := by decide

/-- **Reading, no instance.** A nucleus of `A` nucleons in oscillator shells with
summed quanta `S` (here doubled, `S2 = 2S`), intrinsic mean-square radius `r2`, and
`hb2m = ħ²/m`, has oscillator energy `ħω` fixed by the intrinsic virial relation
`2 ħω · A · r2 = hb2m · (S2 − 3)` (the `−3` is twice the `3/2` of the centre of mass),
and its centre-of-mass kinetic energy `Ecm` obeys `4 Ecm = 3 ħω`. Stated over a
commutative ring; it is the hypothesis the recoil probe tests, not a result. -/
class OscillatorRecoil (R : Type*) [CommRing R] (A S2 r2 hb2m hw Ecm : R) : Prop where
  virial : 2 * hw * A * r2 = hb2m * (S2 - 3)
  recoil : 4 * Ecm = 3 * hw

end QOU.Nuclear.HORecoil
