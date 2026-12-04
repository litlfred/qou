import QOU.Core.LawvereCut
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp

/-!
# QOU.Core.AlgebraicRootCut — algebraic numbers as root-isolation cuts

**Owner, 2026-12-04 21:56Z** (Carl: "Cuts and or solutions to algebraic eqns?"):
what is algebraic stays algebraic; its real place is reached by isolating a root
with rational sign tests, which is still algebra. Only `log` and `π` are
genuine (transcendental) cuts. Bean `qou-tnz2`.

Given `P ∈ ℚ[X]` and rationals `a ≤ b` with `P(a)·P(b) ≤ 0`, rational bisection
keeps a sign change in `[aₙ, bₙ]` with `bₙ − aₙ = (b − a)/2ⁿ`. The cut
`rootCut P a b` takes the left ends as lower probes and the right ends as upper
probes. It is located with the explicit rate `(b − a)/2ⁿ` (`rootCut_located`),
no analysis and no `[Coev]`.

That the real point is a root of `P` is the intermediate-value step; it is in
`QOU/Transcendental/Realisation/AlgebraicRootRealisation.lean`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.AlgebraicRootCut

open QOU.Core.LawvereCut Polynomial

/-- One bisection step: keep the half that still has a sign change. -/
def step (P : ℚ[X]) (I : ℚ × ℚ) : ℚ × ℚ :=
  if P.eval I.1 * P.eval ((I.1 + I.2) / 2) ≤ 0 then (I.1, (I.1 + I.2) / 2)
  else ((I.1 + I.2) / 2, I.2)

/-- The `n`-th isolating interval. -/
def interval (P : ℚ[X]) (a b : ℚ) : ℕ → ℚ × ℚ
  | 0 => (a, b)
  | n + 1 => step P (interval P a b n)

theorem step_fst_le (P : ℚ[X]) (I : ℚ × ℚ) (h : I.1 ≤ I.2) :
    I.1 ≤ (step P I).1 ∧ (step P I).1 ≤ (step P I).2 ∧ (step P I).2 ≤ I.2 ∧
      (step P I).2 - (step P I).1 = (I.2 - I.1) / 2 := by
  unfold step
  split_ifs <;> simp only <;> refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

theorem step_sign (P : ℚ[X]) (I : ℚ × ℚ) (h : P.eval I.1 * P.eval I.2 ≤ 0) :
    P.eval (step P I).1 * P.eval (step P I).2 ≤ 0 := by
  unfold step
  split_ifs with hm
  · exact hm
  · push_neg at hm
    simp only
    set m := P.eval ((I.1 + I.2) / 2)
    have key : (P.eval I.1 * m) * (m * P.eval I.2) = (P.eval I.1 * P.eval I.2) * m ^ 2 := by ring
    have h2 : (P.eval I.1 * P.eval I.2) * m ^ 2 ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg h (sq_nonneg m)
    by_contra hpos
    push_neg at hpos
    have : 0 < (P.eval I.1 * m) * (m * P.eval I.2) := mul_pos hm hpos
    linarith

variable (P : ℚ[X]) {a b : ℚ}

theorem interval_props (hab : a ≤ b) (n : ℕ) :
    (interval P a b n).1 ≤ (interval P a b n).2 ∧
      (interval P a b n).2 - (interval P a b n).1 = (b - a) / 2 ^ n := by
  induction n with
  | zero => simp [interval, hab]
  | succ n ih =>
    obtain ⟨-, h2, -, h4⟩ := step_fst_le P _ ih.1
    refine ⟨h2, ?_⟩
    show (step P (interval P a b n)).2 - (step P (interval P a b n)).1 = _
    rw [h4, ih.2, pow_succ]
    field_simp

theorem interval_sign (hs : P.eval a * P.eval b ≤ 0) (n : ℕ) :
    P.eval (interval P a b n).1 * P.eval (interval P a b n).2 ≤ 0 := by
  induction n with
  | zero => simpa [interval] using hs
  | succ n ih => exact step_sign P _ ih

theorem interval_mono (hab : a ≤ b) {n m : ℕ} (hnm : n ≤ m) :
    (interval P a b n).1 ≤ (interval P a b m).1 ∧ (interval P a b m).2 ≤ (interval P a b n).2 := by
  induction m, hnm using Nat.le_induction with
  | base => exact ⟨le_rfl, le_rfl⟩
  | succ m _ ih =>
    obtain ⟨h1, -, h3, -⟩ := step_fst_le P _ (interval_props P hab m).1
    exact ⟨ih.1.trans h1, h3.trans ih.2⟩

/-- Every left end is below every right end. -/
theorem left_le_right (hab : a ≤ b) (n m : ℕ) :
    (interval P a b n).1 ≤ (interval P a b m).2 := by
  rcases le_total n m with h | h
  · exact (interval_mono P hab h).1.trans (interval_props P hab m).1
  · exact (interval_props P hab n).1.trans (interval_mono P hab h).2

/-- **The root-isolation cut.** -/
def rootCut (hab : a ≤ b) : Cut ℚ where
  lower r := ∃ n, r ≤ (interval P a b n).1
  upper r := ∃ n, (interval P a b n).2 ≤ r
  lower_down _ _ h := fun ⟨n, hn⟩ => ⟨n, h.trans hn⟩
  upper_up _ _ h := fun ⟨n, hn⟩ => ⟨n, hn.trans h⟩
  ev _ _ := fun ⟨n, hn⟩ ⟨m, hm⟩ => hn.trans ((left_le_right P hab n m).trans hm)

/-- **Located, with rate `(b − a)/2ⁿ`.** -/
theorem rootCut_withinResolution (hab : a ≤ b) (n : ℕ) :
    (rootCut P hab).WithinResolution ((b - a) / 2 ^ n) :=
  ⟨_, _, ⟨n, le_rfl⟩, ⟨n, le_rfl⟩, (interval_props P hab n).2.le⟩

theorem rootCut_located (hab : a ≤ b) : (rootCut P hab).Located := by
  intro ε hε
  by_cases hba : b - a ≤ 0
  · exact (rootCut_withinResolution P hab 0).mono (by simp; linarith)
  push_neg at hba
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt ((b - a) / ε) (by norm_num : (1 : ℚ) < 2)
  refine (rootCut_withinResolution P hab n).mono ?_
  rw [div_le_iff₀ (by positivity)]
  rw [div_lt_iff₀ hε] at hn
  linarith

end QOU.Core.AlgebraicRootCut
