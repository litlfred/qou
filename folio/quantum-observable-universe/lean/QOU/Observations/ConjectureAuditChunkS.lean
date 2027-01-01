import QOU.Observations.StandardPart
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Perm

/-!
# Conjecture audit, chunk S — sanity theorems (2026-11-28)

Audit doc: `docs/audits/2026-11-28-conjecture-audit-S.md`.

Counterexamples and collapses: short theorems showing that a block's
statement, read literally, is false or reduces to the strict case. Nothing here
is an `instance` or an `axiom`.

Each declaration states in words, in its docstring, exactly what the Lean says
(Carl's ruling 2026-11-28: Lean counts only with a human semantic equivalent).
-/

namespace QOU.ConjectureAudit.ChunkS

open QOU.AppendixSurreals
open QOU.AppendixSurreals.SurrealField

/-! ## `prop:infinitesimal-relaxations-collapse`, part 2 -/

/-- **In words.** In an ordered field, if a natural number `n` satisfies
`n ≤ ε` for some `ε < 1`, then `n = 0`.

So the block's relaxed axiom `dim Hom(1, Ad A) ≤ ε` (with `ε` a positive
infinitesimal, hence `ε < 1`) forces `dim Hom(1, Ad A) = 0`: it is the strict
observability axiom, not a relaxation of it. -/
theorem natCast_le_infinitesimal_eq_zero {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] (n : ℕ) (ε : K) (hn : (n : K) ≤ ε) (hε : ε < 1) :
    n = 0 := by
  rcases Nat.eq_zero_or_pos n with h0 | hpos
  · exact h0
  · exfalso
    have h1 : (1 : K) ≤ (n : K) := by exact_mod_cast hpos
    linarith

/-! ## `prop:infinitesimal-relaxations-collapse`, part 3 -/

universe u

/-- **In words.** In a surreal field `K`, if `δ` is infinitesimal and
`ofReal r + δ` is infinitesimal, then the real number `r` is `0`.

The block asks `ε(x)` to be infinitesimal (item 2) and also writes
`q(x) = 1 + (q₀ − 1) + δ(x)` with `δ(x)` infinitesimal, i.e.
`ε(x) = ofReal (q₀ − 1) + δ(x)`. By this theorem the two together force
`q₀ = 1`, contradicting `q₀ − 1 ≈ 0.11`. -/
theorem realShift_infinitesimal_eq_zero {K : Type u} [QOU.AppendixSurreals.SurrealBase K] (r : ℝ) (δ : K)
    (hδ : IsInfinitesimal δ) (h : IsInfinitesimal (SurrealField.ofReal (K := K) r + δ)) :
    r = 0 := by
  have hsum : standardPart (SurrealField.ofReal (K := K) r + δ) = r := by
    rw [standardPart_add (ofReal_isFinite r) hδ.isFinite, standardPart_ofReal,
      standardPart_of_infinitesimal hδ, add_zero]
  rw [← hsum]
  exact standardPart_of_infinitesimal h

/-! ## `conj:graded-baer-star-Hq` -/

/-- **In words.** In a ring `R`, let `p i` (for `i ∈ s`) and `r j` (for `j ∈ t`)
be elements with `p i * r j = 0` for all `i, j`. If `(∑ p i) * x = x` and
`(∑ r j) * x = x`, then `x = 0`.

The block asks for projection families at depths `0` and `1` that are mutually
orthogonal, with `∑ᵢ p₀ⁱ = id` on `G⁽⁰⁾` and `∑ⱼ p₁ʲ = id` on `G⁽¹⁾ ⊇ G⁽⁰⁾`.
Applied to any `x ∈ G⁽⁰⁾`, this theorem gives `x = 0`; since the block says
`G⁽⁰⁾` is a field, the system cannot exist. -/
theorem orthogonal_projection_systems_degenerate {R : Type*} [Ring R]
    {ι κ : Type*} (s : Finset ι) (t : Finset κ) (p : ι → R) (r : κ → R)
    (horth : ∀ i ∈ s, ∀ j ∈ t, p i * r j = 0) (x : R)
    (hp : (∑ i ∈ s, p i) * x = x) (hr : (∑ j ∈ t, r j) * x = x) : x = 0 := by
  calc x = (∑ i ∈ s, p i) * ((∑ j ∈ t, r j) * x) := by rw [hr, hp]
    _ = (∑ i ∈ s, ∑ j ∈ t, p i * r j) * x := by
        rw [← mul_assoc, Finset.sum_mul_sum]
    _ = 0 := by
        rw [Finset.sum_eq_zero (fun i hi => Finset.sum_eq_zero
          (fun j hj => horth i hi j hj)), zero_mul]

/-! ## `prop:infinitesimal-relaxations-collapse`, part 4 -/

/-- **In words.** Let `p ≥ 2`. For any finite type `Cells` that is the image of
the symmetric group `S₁` (one element) under some surjection, there is no
bijection from `Cells` to a set of `p¹` elements.

Kazhdan–Lusztig cells of `H₁` partition `S₁`, so there is at most one cell,
while the block's "nimbers of depth ≤ 1" number `p ≥ 2`. The claimed bijection
fails already at `n = 1`. -/
theorem no_cell_nimber_bijection_n1 (p : ℕ) (hp : 2 ≤ p) (Cells : Type)
    [Fintype Cells] (π : Equiv.Perm (Fin 1) → Cells) (hπ : Function.Surjective π) :
    ¬ ∃ φ : Cells → Fin (p ^ 1), Function.Bijective φ := by
  rintro ⟨φ, hφ⟩
  have h1 : Fintype.card Cells ≤ Fintype.card (Equiv.Perm (Fin 1)) :=
    Fintype.card_le_of_surjective π hπ
  have h2 : Fintype.card Cells = Fintype.card (Fin (p ^ 1)) :=
    Fintype.card_of_bijective hφ
  rw [Fintype.card_perm, Fintype.card_fin] at h1
  rw [Fintype.card_fin, pow_one] at h2
  simp at h1
  omega

end QOU.ConjectureAudit.ChunkS
