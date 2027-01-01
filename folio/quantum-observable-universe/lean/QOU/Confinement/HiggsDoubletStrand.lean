import QOU.Confinement.IsospinUnderInsertion

/-!
# The Higgs doublet as one strand

Bean `qou-wkcd`. The Higgs pair has a left strand `l` and a right strand `r`.

* `one_strand_doublet`: when isospin acts on the left strand only, every state of the pair has `2 T³ = ± 1`. So the left
  strand is the doublet.
* `power_not_left`: for `q > 1` no power `σ ^ (k + 1)` of the crossing of the two strands commutes with isospin on the
  left strand only. The mass word is `k = 7`.
* `power_diagonal`: every combination of the crossing and `1` commutes with isospin acting on both strands, the diagonal
  one.
* `diagonal_weights`: under the diagonal action the pair has `2 T³ ∈ {2, 0, -2}`, so it contains no doublet.
* `higgs_doublet_one_strand`: the four statements together.
-/

set_option autoImplicit false

namespace QOU.Confinement.HiggsDoubletStrand

open Finset IsospinUnderInsertion

variable {X : Type*} [DecidableEq X]

omit [DecidableEq X] in
theorem one_strand_doublet (l : X) (s : X → Bool) : weightOn {l} s = 1 ∨ weightOn {l} s = -1 := by
  cases h : s l <;> simp [weightOn, IsospinUnderInsertion.val, h]

theorem diagonal_weights {l r : X} (hlr : l ≠ r) (s : X → Bool) :
    weightOn {l, r} s = 2 ∨ weightOn {l, r} s = 0 ∨ weightOn {l, r} s = -2 := by
  cases h : s l <;> cases h' : s r <;> simp [weightOn, IsospinUnderInsertion.val, h, h', sum_pair hlr]

section

variable {R : Type*} [CommRing R]

theorem power_not_left [LinearOrder R] [IsStrictOrderedRing R] [Fintype X] {q : Rˣ} (hq : (1 : R) < q) {h : R}
    (hh : 0 < h) (k : ℕ) {l r : X} (hlr : l ≠ r) :
    ¬ Invariant q {l} {l} (letter q h (coeffs h (k + 1)).1 (coeffs h (k + 1)).2 l r) := fun hT => by
  have := (power_all_or_none hq hh k hlr hT).mp (mem_singleton_self l)
  exact hlr (mem_singleton.mp this).symm

theorem power_diagonal [Fintype X] (q : Rˣ) (h a b : R) (l r : X) :
    Invariant q {l, r} {l, r} (letter q h a b l r) := fun s t => by
  by_cases e : t = s
  · rw [e]
  by_cases e' : s l ≠ s r ∧ t = s ∘ Equiv.swap l r
  · rw [e'.2, (swap_weight {l, r} s e'.1).mpr (by simp)]
  · simp [letter, e, e']

/-- **The Higgs doublet is one strand of the pair.** The four statements together. -/
theorem higgs_doublet_one_strand [LinearOrder R] [IsStrictOrderedRing R] [Fintype X] {q : Rˣ} (hq : (1 : R) < q)
    {h : R} (hh : 0 < h) {l r : X} (hlr : l ≠ r) :
    (∀ s : X → Bool, weightOn {l} s = 1 ∨ weightOn {l} s = -1) ∧
      (∀ s : X → Bool, weightOn {l, r} s = 2 ∨ weightOn {l, r} s = 0 ∨ weightOn {l, r} s = -2) ∧
      (∀ a b : R, Invariant q {l, r} {l, r} (letter q h a b l r)) ∧
      ∀ k : ℕ, ¬ Invariant q {l} {l} (letter q h (coeffs h (k + 1)).1 (coeffs h (k + 1)).2 l r) :=
  ⟨one_strand_doublet l, diagonal_weights hlr, fun a b => power_diagonal q h a b l r,
    fun k => power_not_left hq hh k hlr⟩

end

#print axioms higgs_doublet_one_strand
#print axioms power_not_left
#print axioms power_diagonal
#print axioms diagonal_weights
end QOU.Confinement.HiggsDoubletStrand
