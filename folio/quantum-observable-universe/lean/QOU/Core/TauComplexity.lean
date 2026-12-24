import MathlibExt.AlgebraicComplexity.Valiant

/-!
# QOU.Core.TauComplexity — Pochhammer versus q-Pochhammer under the τ-conjecture

Owner, 2026-12-04 (Carl, 21:33–21:42Z): a natural growth formulation for
P vs NP; "add mathlib infra — Bürgisser showed this implies VP ≠ VNP"; "our
q-Pochhammer (q;q)_n sits right next to it".

The infrastructure (straight-line programs, τ, constant-free circuits, the
permanent, VP⁰/VNP⁰, and the cited Bürgisser and Valiant statements) is in
`MathlibExt/AlgebraicComplexity/`. This file compares the two Pochhammer
products.

## Human-readable statements

* `wilk n = (X − 1)(X − 2)⋯(X − n) ∈ ℤ[X]` has exactly `n` distinct integer
  roots (`card_roots_wilk`). So under the τ-conjecture its τ-complexity grows
  at least like `n^{1/c} − 1` (`wilk_hard`). This is the Shub–Smale hardness
  mechanism: many *integer* roots force a long program.
* `qPoch n = (1 − X)(1 − X²)⋯(1 − Xⁿ) = (X;X)_n` has at most two distinct
  integer roots, `1` and `−1` (`roots_qPoch_subset`, `card_roots_qPoch_le`).
  Its other roots are roots of unity, which the τ-conjecture does not count.
  So **the τ-conjecture gives no lower bound for the q-Pochhammer product**.
  The integers `1, …, n` are where Pochhammer is hard; the roots of unity are
  where `(q;q)_n` lives. They are the two places the comparison splits.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.TauComplexity

open Polynomial MathlibExt.AlgebraicComplexity

/-- The integers `1, …, n`. -/
def wilkRoots (n : ℕ) : Finset ℤ := (Finset.range n).image fun k : ℕ => (k : ℤ) + 1

theorem card_wilkRoots (n : ℕ) : (wilkRoots n).card = n := by
  rw [wilkRoots, Finset.card_image_of_injective _ (fun a b h => by simpa using h)]
  simp

/-- The Pochhammer (Wilkinson) polynomial `(X − 1)(X − 2)⋯(X − n)`. -/
noncomputable def wilk (n : ℕ) : ℤ[X] := ∏ a ∈ wilkRoots n, (X - C a)

theorem wilk_ne_zero (n : ℕ) : wilk n ≠ 0 :=
  (monic_prod_of_monic _ _ fun a _ => monic_X_sub_C a).ne_zero

theorem card_roots_wilk (n : ℕ) : (wilk n).roots.toFinset.card = n := by
  rw [wilk, roots_prod_X_sub_C, Finset.val_toFinset, card_wilkRoots]

/-- **Pochhammer is hard under the τ-conjecture.** -/
theorem wilk_hard (h : TauConjecture) :
    ∃ c : ℕ, ∀ n s : ℕ, TauLE (wilk n) s → n ≤ (1 + s) ^ c := by
  obtain ⟨c, hc⟩ := h
  refine ⟨c, fun n s hs => ?_⟩
  have := hc (wilk n) (wilk_ne_zero n) s hs
  rwa [card_roots_wilk] at this

/-- The q-Pochhammer product `(X;X)_n = ∏_{k=1}^{n} (1 − X^k)`. -/
noncomputable def qPoch (n : ℕ) : ℤ[X] := ∏ k ∈ Finset.range n, (1 - X ^ (k + 1))

theorem qPoch_ne_zero (n : ℕ) : qPoch n ≠ 0 := by
  rw [qPoch, Finset.prod_ne_zero_iff]
  intro k _ h
  have := congrArg (fun p : ℤ[X] => p.eval 0) h
  simp at this

/-- The integer roots of `(X;X)_n` are among `±1`. -/
theorem roots_qPoch_subset (n : ℕ) : (qPoch n).roots.toFinset ⊆ {1, -1} := by
  intro a ha
  rw [Multiset.mem_toFinset, mem_roots (qPoch_ne_zero n), IsRoot, qPoch, eval_prod,
    Finset.prod_eq_zero_iff] at ha
  obtain ⟨k, -, hk⟩ := ha
  simp only [eval_sub, eval_one, eval_pow, eval_X, sub_eq_zero] at hk
  have h1 : a ^ (k + 1) = 1 := hk.symm
  rcases Int.isUnit_iff.1 (IsUnit.of_pow_eq_one h1 (Nat.succ_ne_zero k)) with h | h <;>
    simp [h]

theorem card_roots_qPoch_le (n : ℕ) : (qPoch n).roots.toFinset.card ≤ 2 :=
  (Finset.card_le_card (roots_qPoch_subset n)).trans (Finset.card_le_two)

end QOU.Core.TauComplexity
