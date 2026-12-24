import Mathlib.RingTheory.Derivation.Basic
import Mathlib.Algebra.Order.Floor.Semiring
import Mathlib.Algebra.Order.Floor.Ring
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Beth–Uhlenbeck from box counting (`qou-dn2m`, stage 6‴)

Owner card 2026-12-11 ("Yes, Lean lemma on PR 13543"; "can we do over Comm Ring R?").

A particle in a well, enclosed in a sphere of radius `L` with `u(L) = 0`, has allowed momenta given by
`k L − l π/2 + δ_l(k) = n π`. Measured in units of `π`, the level index is the phase
`θ(k) = k L + d(k) − l/2`, with `d = δ/π`. The free problem has `d = 0`.

* **Ring part (any commutative ring `R`).** The box term `k L` cancels: `θ − θ_free = d`. For any
  derivation `D`, the `(2l+1)`-weighted sum of `D(θ_l − θ_l^free)` equals that of `D d_l`. This is the
  Beth–Uhlenbeck relation `g − g_free = (1/π) Σ (2l+1) dδ_l/dE` with phases in units of `π`. No `π`
  and no order are used. The half `l/2` enters only as a given ring element.
* **Ordered part (linearly ordered commutative ring with floor, e.g. ℤ, ℚ).** The number of box states with index at
  most `θ` is `⌊θ⌋₊`, and two such counts whose phases differ by `d` differ by `d` up to an error of
  less than one.

No measured value enters.
-/

namespace QOU.Nuclear.BethUhlenbeckBoxCount

section Ring

variable {R : Type*} [CommRing R]

/-- Box quantisation phase in units of `π`: `θ = k L + d − l/2` (`lHalf` stands for `l/2`). -/
def phase (k L d lHalf : R) : R := k * L + d - lHalf

/-- The box size cancels: the phase shift over the free phase is `d = δ/π`, whatever `L` is. -/
theorem phase_sub_free (k L d lHalf : R) : phase k L d lHalf - phase k L 0 lHalf = d := by
  unfold phase
  ring

/-- Beth–Uhlenbeck, ring form: for any derivation `D` (the energy derivative), the
`(2l+1)`-weighted change of the level index equals the weighted derivative of `δ/π`. -/
theorem beth_uhlenbeck_ring (D : Derivation ℤ R R) (s : Finset ℕ) (k L : R) (d lHalf : ℕ → R) :
    ∑ l ∈ s, ((2 * l + 1 : ℕ) : R) * D (phase k L (d l) (lHalf l) - phase k L 0 (lHalf l))
      = ∑ l ∈ s, ((2 * l + 1 : ℕ) : R) * D (d l) := by
  simp only [phase_sub_free]

end Ring

section Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [FloorRing K]

/-- The box states with index at most `θ` are `n = 1, …, ⌊θ⌋₊`. -/
theorem mem_states_iff (θ : K) (hθ : 0 ≤ θ) (n : ℕ) :
    n ∈ Finset.Icc 1 ⌊θ⌋₊ ↔ 1 ≤ n ∧ (n : K) ≤ θ := by
  rw [Finset.mem_Icc, Nat.le_floor_iff hθ]

/-- Their number is `⌊θ⌋₊`. -/
theorem card_states (θ : K) : (Finset.Icc 1 ⌊θ⌋₊).card = ⌊θ⌋₊ := by
  simp

/-- Counting: when the phase is shifted by `d` (both phases nonnegative), the number of box states
changes by `d` up to an error of less than one. -/
theorem count_shift_close (θ d : K) (hθ : 0 ≤ θ) (hθd : 0 ≤ θ + d) :
    |((⌊θ + d⌋₊ : K) - (⌊θ⌋₊ : K)) - d| < 1 := by
  have h1 := Nat.floor_le hθd
  have h2 := Nat.lt_floor_add_one (θ + d)
  have h3 := Nat.floor_le hθ
  have h4 := Nat.lt_floor_add_one θ
  rw [abs_lt]
  constructor <;> linarith

end Ordered

end QOU.Nuclear.BethUhlenbeckBoxCount
