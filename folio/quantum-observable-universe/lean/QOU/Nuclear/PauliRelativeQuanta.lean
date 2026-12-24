import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# The oscillator quanta that the Pauli principle forces on added nucleons

Oscillator shell `N` holds `(N+1)(N+2)` nucleons of one species. If a daughter nucleus fills every
shell below `n`, a nucleon added to it lies in shell `n` or higher. So `k` added nucleons carry at
least `n·k` quanta. For an α (two protons, two neutrons, no internal quanta) all of these belong to
its motion relative to the daughter.

* `three_mul_filled`: the shells below `n` hold `n(n+1)(n+2)/3` nucleons.
* `added_quanta_ge`: the bound for any occupation that contains the daughter.
* `alpha_quanta_ge`: with proton shells filled below `5` and neutron shells below `6` (70 and 112
  nucleons), an added α carries at least `22` quanta.

This is the counting step of the Wildermuth rule. The oscillator shells and the undisturbed daughter
are hypotheses. No measured value appears.
-/

namespace QOU.Nuclear.PauliRelativeQuanta

open Finset

/-- Places for one species in oscillator shell `N`, with spin. -/
def shellCapacity (N : ℕ) : ℕ := (N + 1) * (N + 2)

/-- Places in all shells below `n`. -/
def filled (n : ℕ) : ℕ := ∑ N ∈ range n, shellCapacity N

theorem three_mul_filled (n : ℕ) : 3 * filled n = n * (n + 1) * (n + 2) := by
  induction n with
  | zero => simp [filled]
  | succ n ih =>
    have h : filled (n + 1) = filled n + shellCapacity n := sum_range_succ _ _
    rw [h, mul_add, ih, shellCapacity]
    ring

/-- **Pauli bound.** The parent occupation is the daughter's `d` plus the added `a`, and no shell is
overfull. If `d` fills all shells below `n`, the added nucleons carry at least `n` quanta each. -/
theorem added_quanta_ge {n M : ℕ} {d a : ℕ → ℕ} (hcap : ∀ N, d N + a N ≤ shellCapacity N)
    (hd : ∀ N < n, d N = shellCapacity N) :
    n * ∑ N ∈ range M, a N ≤ ∑ N ∈ range M, N * a N := by
  rw [mul_sum]
  refine sum_le_sum fun N _ => ?_
  rcases lt_or_ge N n with h | h
  · have h0 : a N = 0 := by have := hcap N; have := hd N h; omega
    simp [h0]
  · exact Nat.mul_le_mul_right _ h

theorem filled_five : filled 5 = 70 := by decide

theorem filled_six : filled 6 = 112 := by decide

/-- **An α added to a heavy daughter carries at least 22 quanta.** -/
theorem alpha_quanta_ge {M : ℕ} {dp ap dn an : ℕ → ℕ}
    (hp : ∀ N, dp N + ap N ≤ shellCapacity N) (hn : ∀ N, dn N + an N ≤ shellCapacity N)
    (hdp : ∀ N < 5, dp N = shellCapacity N) (hdn : ∀ N < 6, dn N = shellCapacity N)
    (h2p : ∑ N ∈ range M, ap N = 2) (h2n : ∑ N ∈ range M, an N = 2) :
    22 ≤ ∑ N ∈ range M, N * ap N + ∑ N ∈ range M, N * an N := by
  have h1 := added_quanta_ge (M := M) hp hdp
  have h2 := added_quanta_ge (M := M) hn hdn
  rw [h2p] at h1
  rw [h2n] at h2
  omega

end QOU.Nuclear.PauliRelativeQuanta
