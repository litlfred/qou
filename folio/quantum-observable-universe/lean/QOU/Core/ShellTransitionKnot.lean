import Mathlib.Tactic
import HeckeTemperleyLieb.BorromeanBrunnianMarkovClosure

/-!
# Magic numbers from a lowered sub-shell (`conj:shell-transition-knot`)

The oscillator shells have sizes `s_N = (N+1)(N+2)` and closures `C_N = (N+1)(N+2)(N+3)/3`.
Lowering the sub-shell `j = N + 1/2`, of `2(N+1)` states, from level `t` on changes the closures
to `C_{N-1} + 2(N+1)` for `N ≥ t`.

* `three_mul_shellClosure`: the closed form.
* `shellClosure_eq_stabilityPairs_iff`: the first seven closures are
  `{2, 8, 20, 28, 50, 82, 126}` exactly when `t = 3`.
* `spinOrbit_criterion_iff`: the criterion `3N(N+1) > 2(N+1)` holds from `N = 1`, so it does not
  give `t = 3`.
* `shellClosure_borromean_strands`: the strand count of the Borromean braid is three.

That the strand count sets the threshold is the conjecture. It is a statement about nuclear
dynamics with no formal counterpart here, so nothing below proves it.
-/

namespace QOU.Conjectures

/-- 3-D harmonic-oscillator shell size at level `N`: `(N+1)(N+2)`. -/
def hoShellSize (N : ℕ) : ℕ := (N + 1) * (N + 2)

/-- Cumulative HO closure at level `N`:
    `C_N = ∑_{k=0}^{N} (k+1)(k+2) = (N+1)(N+2)(N+3)/3`. -/
def hoClosure (N : ℕ) : ℕ := (N + 1) * (N + 2) * (N + 3) / 3

/-- The cumulative closure equals the explicit running sum of the shell
    sizes across the first seven levels (the standard HO bookkeeping over
    the range that produces the magic-number candidates). -/
theorem hoClosure_eq_sum_first_seven :
    (List.range 7).map hoClosure =
      (List.range 7).map (fun N => (Finset.range (N + 1)).sum hoShellSize) := by
  decide

/-- The first three HO closures are the (uncorrected) values
    `{2, 8, 20}` — these already match the first three magic numbers. -/
theorem hoClosure_first_three :
    hoClosure 0 = 2 ∧ hoClosure 1 = 8 ∧ hoClosure 2 = 20 := by decide

/-- Without spin–orbit coupling the closures continue `{40, 70, 112, …}`,
    which do **not** match the observed `{28, 50, 82, …}` — the gap the
    spin–orbit correction must close. -/
theorem hoClosure_uncorrected_mismatch :
    hoClosure 3 = 40 ∧ hoClosure 4 = 70 ∧ hoClosure 5 = 112 := by decide

/-- The seven observed nuclear stability pairs (magic numbers). -/
def stabilityPairs : List ℕ := [2, 8, 20, 28, 50, 82, 126]

/-! ### Closures with one lowered sub-shell

At oscillator level `N` the sub-shell `j = N + 1/2` has `2(N+1)` states. If it drops below the gap
for every `N ≥ t`, the closure at level `N ≥ t` is `C_{N-1} + 2(N+1)`. The threshold `t` is an
input here; nothing in this file derives it. -/

/-- Closure at level `N` when the sub-shell `j = N + 1/2` is lowered from level `t` on. -/
def shellClosure (t N : ℕ) : ℕ :=
  if N < t then hoClosure N else hoClosure (N - 1) + 2 * (N + 1)

/-- Closed form at and above the threshold: `3 (closure) = N(N+1)(N+2) + 6(N+1)`. -/
theorem three_mul_shellClosure {t N : ℕ} (ht : 1 ≤ t) (h : t ≤ N) :
    3 * shellClosure t N = N * (N + 1) * (N + 2) + 6 * (N + 1) := by
  obtain ⟨M, rfl⟩ : ∃ M, N = M + 1 := ⟨N - 1, by omega⟩
  have hd : 3 ∣ (M + 1) * (M + 2) * (M + 3) :=
    dvd_trans (by decide : (3 : ℕ) ∣ Nat.factorial 3)
      (by simpa [Nat.ascFactorial, mul_comm, mul_assoc, mul_left_comm] using
        Nat.factorial_dvd_ascFactorial (M + 1) 3)
  have hc : 3 * hoClosure M = (M + 1) * (M + 2) * (M + 3) := Nat.mul_div_cancel' hd
  rw [shellClosure, if_neg (by omega), Nat.add_sub_cancel, mul_add, hc]
  ring

/-- With threshold three the first seven closures are the stability pairs. -/
theorem shellClosure_three : (List.range 7).map (shellClosure 3) = stabilityPairs := by decide

/-- Three is the only threshold that gives the stability pairs. -/
theorem shellClosure_eq_stabilityPairs_iff (t : ℕ) :
    (List.range 7).map (shellClosure t) = stabilityPairs ↔ t = 3 := by
  constructor
  · intro h
    rcases Nat.lt_or_ge t 7 with ht | ht
    · revert h; interval_cases t <;> decide
    · have h3 : shellClosure t 3 = 28 := by
        have := congrArg (fun l => l.getD 3 0) h
        simpa [stabilityPairs, List.range_succ] using this
      rw [shellClosure, if_pos (by omega)] at h3
      exact absurd h3 (by decide)
  · rintro rfl; exact shellClosure_three

/-- **The spin–orbit criterion at `q = 1` does not give the threshold**: `3N(N+1) > 2(N+1)` holds
exactly from `N = 1`. -/
theorem spinOrbit_criterion_iff (N : ℕ) : 2 * (N + 1) < 3 * (N * (N + 1)) ↔ 1 ≤ N := by
  constructor
  · intro h; rcases N with _ | N
    · simp at h
    · omega
  · intro h; nlinarith

/-! ### The three of the Borromean braid

The corpus Borromean link is the closure of `(σ₀σ₁⁻¹)³`. It has six crossings and three strands. -/

open HeckeTemperleyLieb.BorromeanBrunnianMarkovClosure in
/-- The corpus Borromean diagram `(σ₀σ₁⁻¹)³` has six crossings. -/
theorem borromeanClosedBraid_crossings : borromeanClosedBraid.word.length = 6 := rfl

open HeckeTemperleyLieb.BorromeanBrunnianMarkovClosure in
/-- It has three strands (= components, the braid being pure). -/
theorem borromeanClosedBraid_strands : borromeanClosedBraid.strands = 3 := rfl

open HeckeTemperleyLieb.BorromeanBrunnianMarkovClosure in
/-- If the threshold is the strand count, the closures are the stability pairs. The premise, that
the strand count sets the threshold, is the conjecture; it is not formalised. -/
theorem shellClosure_borromean_strands :
    (List.range 7).map (shellClosure borromeanClosedBraid.strands) = stabilityPairs :=
  shellClosure_three

end QOU.Conjectures
