import QOU.MassTheory.NucleonPSDDominant

/-!
# Trace-dominant and PSD-dominant blocks: every item in one theorem

`dominant_blocks_every_item` states together, over an ordered commutative ring with `q > 0`: both
kinds of dominant block exist, the one-row partition is the only trace-dominant one, no block is of
both kinds for a product of an odd number of weighted crossings, and in particular for the nuclear
braid of any nucleons in any order, and for one nucleon at `q > 1` the partition `(2, 1)` is the
only PSD-dominant one.
-/

namespace QOU.MassTheory.DominantBlocks

open QOU.Archimedean (Nucleon)
open QOU.BraidKnot.BlockLowerBound
open QOU.BraidKnot.CellModuleRowColumn
open QOU.BraidKnot.HookModuleThree
open QOU.MassTheory.NucleusTraceOrthogonality QOU.MassTheory.NucleonPSDDominant

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **The two kinds of dominant block never meet.** -/
theorem dominant_blocks_every_item {q : R} [Invertible q] (hq : 0 < q) :
    (∀ (n : ℕ) (p : Nat.Partition (n + 1)), IsTraceDominant q p ↔ p = rowPart n) ∧
    (∀ (n : ℕ) (x : QOU.Hecke.IwahoriHecke R (q ^ 2) n),
      ∃ p : Nat.Partition (n + 1), IsPSDDominant q x p) ∧
    (∀ (n : ℕ) (w : List (Crossing R × Fin n)), (∀ c ∈ w, c.1.Proper) → Odd w.length →
      ∀ p : Nat.Partition (n + 1),
        ¬ (IsTraceDominant q p ∧ IsPSDDominant q (wordElt q w) p)) ∧
    (∀ half t : R, half + half = 1 → 0 ≤ t → t ≤ 1 →
      (∀ (m : ℕ) (c : Fin (m + 1) → Nucleon) (p : Nat.Partition (3 * m + 2 + 1)),
        ¬ (IsTraceDominant q p ∧ IsPSDDominant q (nucleusElt q half t c) p)) ∧
      (1 < q → ∀ (c : Nucleon) (p : Nat.Partition (2 + 1)),
        IsPSDDominant q (nucleusElt q half t (m := 0) (fun _ => c)) p ↔ p = hook)) :=
  ⟨fun _ p => isTraceDominant_iff hq p, fun _ x => exists_isPSDDominant hq x,
    fun _ w hw ho => (traceOrthogonal hq w hw ho).2.2,
    fun _ _ hh h0 h1 => ⟨fun _ c => (nucleus_traceOrthogonal hq hh h0 h1 c).2.2,
      fun h c p => nucleon_isPSDDominant_iff h hh h0 h1 c p⟩⟩

end QOU.MassTheory.DominantBlocks
