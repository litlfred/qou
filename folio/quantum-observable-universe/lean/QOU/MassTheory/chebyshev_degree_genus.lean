import Mathlib.Algebra.Polynomial.Basic
import Mathlib.Algebra.Polynomial.Degree.Definitions
import Mathlib.Algebra.Polynomial.Degree.Lemmas
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Algebra.Polynomial.Monic
import Mathlib.Algebra.Polynomial.Expand
import Mathlib.Data.Nat.Prime.Defs

/-!
# QOU.Archimedean.chebyshev_degree_genus — Chebyshev degree equals Seifert genus

**Lemma** ([`lem:chebyshev-degree-genus`](../../../quantum-observable-universe/brings-surface/chebyshev-degree-genus.md)).

*Let `a : ℕ → Polynomial ℤ` be the Hecke recurrence*

```
  a 0       = 0
  a 1       = 1
  a (n + 2) = s · a (n+1) + a n          (s = Polynomial.X)
```

*Substituting `u = s²`, for every odd positive `p`, the polynomial
`a p` is a polynomial in `u` of degree `(p − 1) / 2 = g(T_{2,p})` with
leading coefficient `1`.*

## Lean structure — derived, not axiomatised

This file **proves** the lemma by strong induction on the recurrence
depth; there is no §3b-cond axiom projecting the conclusion.  The key
lemma `hecke_deg_monic` shows the *stronger* unconditional fact that
**for every `n ≥ 1`** the polynomial `a n` is monic of `natDegree
n − 1` (the odd-`p` restriction in the `.md` is only the genus
interpretation `g(T_{2,p}) = (p − 1)/2`; the degree / leading-coeff
statement holds for all `n ≥ 1`).  The inductive step uses that
`X · a(n+1)` is monic of degree `(n+1)` while `a n` has strictly
smaller degree (`hecke_deg_le`), so the sum is monic of degree `n+1`.

The exported `chebyshev_degree_genus` then specialises to odd positive
`p`, matching the manuscript statement, and `leadingCoeff = 1` follows
from monicity.  Working in `natDegree`, `natDegree(a p) = p − 1 = 2g`,
i.e. the `u = s²` re-expression has degree `(p − 1)/2 = g`.

## References

- [leitner2026] brings-surface/chebyshev-degree-genus.md.
- [kassel2008] Kassel–Turaev, *Braid Groups* (GTM 247), §4.
-/

namespace QOU.Archimedean

open Polynomial

/-- The Hecke recurrence `a` over `Polynomial ℤ`, indexed by ℕ.

    `a 0 = 0`, `a 1 = 1`, `a (n+2) = X · a (n+1) + a n`.
    These are the Chebyshev-like polynomials whose specialisation at
    `s = q^{1/2} + q^{-1/2}` recovers the Markov-trace evaluations of
    the torus-knot family `T_{2,n}` in the Iwahori–Hecke algebra. -/
noncomputable def heckeRecurrence : ℕ → Polynomial ℤ
  | 0          => 0
  | 1          => 1
  | (n + 2)    => Polynomial.X * heckeRecurrence (n + 1) + heckeRecurrence n

/-- Degree upper bound: `natDegree (a n) ≤ n − 1` for every `n`.

    Used in the inductive step of `hecke_deg_monic` to show that the
    `a n` term is strictly dominated by `X · a (n+1)`. -/
theorem hecke_deg_le : ∀ n : ℕ, (heckeRecurrence n).natDegree ≤ n - 1 := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    match n with
    | 0 => simp [heckeRecurrence]
    | 1 => simp [heckeRecurrence]
    | (m + 2) =>
        unfold heckeRecurrence
        have h1 := ih (m + 1) (by omega)
        have h0 := ih m (by omega)
        calc (X * heckeRecurrence (m + 1) + heckeRecurrence m).natDegree
            ≤ max (X * heckeRecurrence (m + 1)).natDegree
                  (heckeRecurrence m).natDegree :=
              natDegree_add_le _ _
          _ ≤ m + 1 := by
              apply max_le
              · calc (X * heckeRecurrence (m + 1)).natDegree
                    ≤ (X : Polynomial ℤ).natDegree
                        + (heckeRecurrence (m + 1)).natDegree :=
                      natDegree_mul_le
                  _ ≤ 1 + (m + 1 - 1) := by rw [natDegree_X]; omega
                  _ ≤ m + 1 := by omega
              · omega

/-- **Degree / monicity of the Hecke recurrence** (the substantive
    content).  For every `n ≥ 1`, `a n` is monic with
    `natDegree (a n) = n − 1`.  Proved by strong induction:
    `X · a (n+1)` is monic of degree `n+1`, and `a n` has strictly
    smaller degree, so their sum is monic of degree `n+1`. -/
theorem hecke_deg_monic : ∀ n : ℕ, 0 < n →
    (heckeRecurrence n).natDegree = n - 1 ∧ (heckeRecurrence n).Monic := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    match n with
    | 0 => intro h; exact absurd h (lt_irrefl 0)
    | 1 =>
        intro _
        refine ⟨by simp [heckeRecurrence], ?_⟩
        unfold heckeRecurrence; exact monic_one
    | (m + 2) =>
        intro _
        obtain ⟨hdeg1, hmon1⟩ := ih (m + 1) (by omega) (by omega)
        have hX : (X : Polynomial ℤ).Monic := monic_X
        have hXmul_mon : (X * heckeRecurrence (m + 1)).Monic := hX.mul hmon1
        have hXmul_deg : (X * heckeRecurrence (m + 1)).natDegree = m + 1 := by
          rw [natDegree_mul X_ne_zero hmon1.ne_zero, natDegree_X, hdeg1]; omega
        have hsmall_nat :
            (heckeRecurrence m).natDegree
              < (X * heckeRecurrence (m + 1)).natDegree := by
          have := hecke_deg_le m; rw [hXmul_deg]; omega
        have hsmall_deg :
            (heckeRecurrence m).degree < (X * heckeRecurrence (m + 1)).degree :=
          degree_lt_degree hsmall_nat
        have hsum_mon :
            (X * heckeRecurrence (m + 1) + heckeRecurrence m).Monic :=
          hXmul_mon.add_of_left hsmall_deg
        refine ⟨?_, ?_⟩
        · unfold heckeRecurrence
          rw [natDegree_add_eq_left_of_degree_lt hsmall_deg, hXmul_deg]
          omega
        · unfold heckeRecurrence; exact hsum_mon

/-- **Chebyshev degree equals Seifert genus** ([`lem:chebyshev-degree-genus`]).

    For every odd positive `p`, the Hecke recurrence polynomial `a p`
    has `natDegree (a p) = p − 1` (twice the Seifert genus
    `g(T_{2,p}) = (p − 1)/2`) and leading coefficient `1`.

    **Derived** from `hecke_deg_monic` (degree + monicity); the `odd`
    hypothesis fixes the torus-knot family `T_{2,p}` for the genus
    interpretation. -/
-- Ref: [leitner2026] brings-surface/chebyshev-degree-genus.md
-- Ref: [kassel2008] Braid Groups (GTM 247), §4 (Hecke recurrence)
theorem chebyshev_degree_genus
    (p : ℕ) (_hp_odd : Odd p) (hp_pos : 0 < p) :
    (heckeRecurrence p).natDegree = p - 1 ∧
    (heckeRecurrence p).leadingCoeff = 1 := by
  obtain ⟨hdeg, hmon⟩ := hecke_deg_monic p hp_pos
  exact ⟨hdeg, hmon⟩

/-- Even/odd parts of the Hecke recurrence: `a (2k+1) = E_k(s²)` and
    `a (2k) = s · O_k(s²)`, with `E_0 = 1`, `O_0 = 0`,
    `O_{k+1} = E_k + O_k`, `E_{k+1} = u · O_{k+1} + E_k`. -/
noncomputable def heckeEvenOdd : ℕ → Polynomial ℤ × Polynomial ℤ
  | 0 => (1, 0)
  | (k + 1) =>
      let E := (heckeEvenOdd k).1
      let O := (heckeEvenOdd k).2
      (X * (E + O) + E, E + O)

/-- **Parity split.** Odd-index terms are polynomials in `u = s²`; even-index
    terms are `s` times polynomials in `u`. -/
theorem hecke_split (k : ℕ) :
    heckeRecurrence (2 * k + 1) = expand ℤ 2 (heckeEvenOdd k).1 ∧
    heckeRecurrence (2 * k) = X * expand ℤ 2 (heckeEvenOdd k).2 := by
  induction k with
  | zero => simp [heckeRecurrence, heckeEvenOdd]
  | succ k ih =>
    obtain ⟨h1, h0⟩ := ih
    have e2 : heckeRecurrence (2 * (k + 1))
        = X * heckeRecurrence (2 * k + 1) + heckeRecurrence (2 * k) := by
      rw [show 2 * (k + 1) = 2 * k + 2 by ring]; rfl
    have e3 : heckeRecurrence (2 * (k + 1) + 1)
        = X * heckeRecurrence (2 * (k + 1)) + heckeRecurrence (2 * k + 1) := by
      rw [show 2 * (k + 1) + 1 = (2 * k + 1) + 2 by ring]; rfl
    have hE : heckeRecurrence (2 * (k + 1))
        = X * expand ℤ 2 ((heckeEvenOdd (k + 1)).2) := by
      rw [e2, h1, h0]; simp [heckeEvenOdd, map_add]; ring
    refine ⟨?_, hE⟩
    rw [e3, hE, h1]; simp [heckeEvenOdd, map_add, map_mul, expand_X]; ring

/-- **Chebyshev degree equals Seifert genus, in `u = s²`**
    ([`lem:chebyshev-degree-genus`]).  For odd `p`, `a p = g(s²)` for a
    monic `g ∈ ℤ[u]` of degree `(p − 1)/2 = g(T_{2,p})`. -/
-- Ref: [leitner2026] brings-surface/chebyshev-degree-genus.md
theorem chebyshev_degree_genus_in_u (p : ℕ) (hp : Odd p) :
    ∃ g : Polynomial ℤ, heckeRecurrence p = expand ℤ 2 g ∧
      g.natDegree = (p - 1) / 2 ∧ g.Monic := by
  obtain ⟨k, rfl⟩ := hp
  obtain ⟨hdeg, hmon⟩ := hecke_deg_monic (2 * k + 1) (by omega)
  have hs := (hecke_split k).1
  refine ⟨(heckeEvenOdd k).1, hs, ?_, ?_⟩
  · rw [hs, natDegree_expand] at hdeg
    omega
  · rw [hs] at hmon
    unfold Monic at hmon ⊢
    rwa [leadingCoeff_expand two_pos] at hmon

end QOU.Archimedean
