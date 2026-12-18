import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring

/-!
# The colour junction on rank-2 strands, and colour as a Deligne factor

Context (owner ruling, 2026-12-18): the observability axiom that the vacuum ring is
Noetherian is equivalent to the fibre having rank `n = 2`, so each strand carries the
2-dimensional representation `V` of `U_q(sl₂)`. Result A12 (the spider-functor note
`a12-spider-functor.md`, obstruction O2) is that the SU(3) colour junction, a trivalent
invariant `ε ∈ (W^{⊗3})^*`, cannot be realised on `V`-strands, because the space of
`U_q(sl₂)`-invariants in `V^{⊗3}` is zero.

## §1 Proved: odd tensor powers of `V` carry no `K`-invariant vector

We model only the Cartan generator `K`. A basis vector of `V^{⊗n}` is a sign pattern
`s : Fin n → Bool`, its weight is `w(s) = Σᵢ (±1) ∈ ℤ`, and `K` acts diagonally by `q^{w(s)}`.
A vector is a function `v : (Fin n → Bool) → R`, and `K`-invariance is the coordinatewise
equation `v s * (q^{w(s)} - 1) = 0`.

* `weight_eq` : `w(s) = 2·#{i | s i} - n`, so `w(s) ≡ n (mod 2)`;
* `weight_ne_zero_of_odd` : for odd `n`, `w(s) ≠ 0`;
* `no_K_invariant_odd_tensor` : if `q` is not a root of unity and `R` is a domain, every
  `K`-invariant vector of an odd tensor power is zero;
* `no_trivalent_vertex_rank_two` : the case `n = 3`.

**Scope, stated honestly.** This shows only that `K`-invariants vanish. It says nothing
about `E`, `F` or the coproduct. That is enough for the A12 obstruction, because a
`U_q(sl₂)`-invariant vector is in particular `K`-invariant, so the trivalent vertex, which
would be such an invariant on three `V`-strands, is zero.

## §2 Conjecture: colour enters as a Deligne factor

`RankTwoColourIsDeligneFactor` (no instance) states that a braided crossing on the quark
strand `U = V ⊗ W`, compatible with the rank-2 fibre gauge on the `V` side and the colour
gauge on the `W` side, is a scalar multiple of a product crossing `λ · (X ⊗ Y)`.

It is stated on tensor products of modules, so it is post-transcription (stage `T3`) and
lives in the tracked `T3` module `QOU.BraidsAndKnots.ColourFlavourMirror`, beside the
product braiding `Ř_colour ⊗ B` of the colour–flavour strand, under its own namespace
`QOU.StandardModel.RankTwoColourJunction`. This file keeps §1, which needs only a
commutative ring (stage `T2`).
-/

namespace QOU.StandardModel.RankTwoColourJunction

open Finset

/-! ### §1 Weights on `V^{⊗n}` -/

/-- The `K`-weight of the basis vector `s` of `V^{⊗n}`: `+1` per `true` factor, `-1` per
`false` factor. -/
def weight {n : ℕ} (s : Fin n → Bool) : ℤ :=
  ∑ i, if s i then (1 : ℤ) else -1

/-- `w(s) = 2·#{i | s i} - n`. -/
theorem weight_eq {n : ℕ} (s : Fin n → Bool) :
    weight s = 2 * ((univ.filter fun i => s i = true).card : ℤ) - n := by
  have h : ∀ i : Fin n, (if s i then (1 : ℤ) else -1) =
      2 * (if s i = true then (1 : ℤ) else 0) - 1 := by
    intro i; cases s i <;> simp
  unfold weight
  rw [Finset.sum_congr rfl (fun i _ => h i), Finset.sum_sub_distrib, ← Finset.mul_sum,
    Finset.sum_boole]
  simp

/-- The weight has the parity of `n`: `w(s) ≡ n (mod 2)`. -/
theorem weight_parity {n : ℕ} (s : Fin n → Bool) :
    ∃ k : ℤ, weight s = (n : ℤ) + 2 * k := by
  refine ⟨((univ.filter fun i => s i = true).card : ℤ) - n, ?_⟩
  rw [weight_eq]; ring

/-- For odd `n`, every weight is odd. -/
theorem weight_odd_of_odd {n : ℕ} (hn : Odd n) (s : Fin n → Bool) : Odd (weight s) := by
  obtain ⟨k, hk⟩ := weight_parity s
  obtain ⟨m, rfl⟩ := hn
  exact ⟨m + k, by rw [hk]; push_cast; ring⟩

/-- For odd `n`, no weight vanishes. -/
theorem weight_ne_zero_of_odd {n : ℕ} (hn : Odd n) (s : Fin n → Bool) : weight s ≠ 0 := by
  intro h
  have := weight_odd_of_odd hn s
  rw [h] at this
  rw [Int.odd_iff] at this
  simp at this

/-- `K`-invariance of `v : (Fin n → Bool) → R`, where `K` acts on the basis vector `s` by
`q ^ weight s` (`q` a unit of `R`). -/
def IsKInvariant {R : Type*} [CommRing R] (q : Rˣ) {n : ℕ} (v : (Fin n → Bool) → R) : Prop :=
  ∀ s, v s * (((q ^ weight s : Rˣ) : R) - 1) = 0

/-- **No `K`-invariant vector in an odd tensor power of the rank-2 fibre.** If `q` is not a
root of unity and `R` is a domain, a `K`-invariant vector of `V^{⊗n}` with `n` odd is zero.

This is a statement about `K`-invariants only; since a `U_q(sl₂)`-invariant is in particular
`K`-invariant, it rules out every `U_q(sl₂)`-invariant vector as well. -/
theorem no_K_invariant_odd_tensor {R : Type*} [CommRing R] [IsDomain R] (q : Rˣ)
    (hq : ∀ k : ℤ, k ≠ 0 → q ^ k ≠ 1) {n : ℕ} (hn : Odd n)
    (v : (Fin n → Bool) → R) (hv : IsKInvariant q v) : v = 0 := by
  funext s
  have hne : ((q ^ weight s : Rˣ) : R) - 1 ≠ 0 := by
    intro h
    apply hq (weight s) (weight_ne_zero_of_odd hn s)
    exact Units.ext (by simpa [sub_eq_zero] using h)
  exact (mul_eq_zero.mp (hv s)).resolve_right hne

/-- **No trivalent vertex on rank-2 strands** (A12, obstruction O2, `K`-part). The
`K`-invariant subspace of `V^{⊗3}` is zero for `q` not a root of unity, so the colour
junction `ε` cannot be realised by a `U_q(sl₂)`-invariant vector on three `V`-strands. -/
theorem no_trivalent_vertex_rank_two {R : Type*} [CommRing R] [IsDomain R] (q : Rˣ)
    (hq : ∀ k : ℤ, k ≠ 0 → q ^ k ≠ 1) (v : (Fin 3 → Bool) → R) (hv : IsKInvariant q v) :
    v = 0 :=
  no_K_invariant_odd_tensor q hq ⟨1, rfl⟩ v hv

end QOU.StandardModel.RankTwoColourJunction
