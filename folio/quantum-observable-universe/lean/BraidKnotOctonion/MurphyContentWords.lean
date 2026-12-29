import BraidKnotOctonion.MurphyCharacter
import BraidKnotOctonion.MurphyCrystal
import HeckeTemperleyLieb.ContentWordCount

/-!
# Multiplicities of cell modules in terms of bead diagrams

Let `q` be a unit of a commutative ring with quantum characteristic `e`. The eigenvalue of the
Jucys–Murphy element of place `l` at a standard tableau `s` is the quantum integer of the content of
the box with the entry `l + 1` (`cont_eq`), and two quantum integers are equal exactly when their
arguments agree modulo `e` (`qInt_eq_iff_cast`). So the multiplicity in `S^λ` of the word with the
letters `[w l]` is `words W (n + 1) β w` times the length of the ring, with `β` the bead diagram of
`λ` (`chS_cellModule_words`).
-/

set_option autoImplicit false

namespace QOU.BraidKnot.MurphyContents

open Equiv ModularBranching MisraMiwa MisraMiwa.Rows
open QOU.BraidKnot.TableauPerm QOU.BraidKnot.SpechtStandardBasis
open QOU.BraidKnot.HeckeCellularCorollary38 (D)
open QOU.BraidKnot.CompositionYoung QOU.BraidKnot.HeckeCellularYoungBridge
open QOU.BraidKnot.HeckeCellularGarnirComposition (rowOf)
open QOU.BraidKnot.MurphyCellular QOU.BraidKnot.MurphyRestricted
open QOU.Mathlib (card_hasWord HasWord)

variable {n : ℕ} {K : Type*} [CommRing K] {q : K} [Invertible q]

/-- The eigenvalue at `s` for the place `l` belongs to the content of the box with entry `l + 1`. -/
theorem cont_eq (p : Nat.Partition (n + 1))
    (s : QOU.Mathlib.StandardYoungTableau (QOU.Mathlib.partitionShape p)) {c : ℕ × ℕ}
    (hc : c ∈ QOU.Mathlib.partitionShape p) :
    cont K q p s (s.entry c.1 c.2 - 1) = qInt q (⅟q) ((c.2 : ℤ) - c.1) := by
  have hb := mathlibEntry_bounds s hc
  have hcard : (QOU.Mathlib.partitionShape p).cells.card = n + 1 := (shape p).2
  have hl : s.entry c.1 c.2 - 1 < n + 1 := by omega
  set l := s.entry c.1 c.2 - 1 with hl'
  let c' : (QOU.Mathlib.partitionShape p).cells := ⟨c, (YoungDiagram.mem_cells _).2 hc⟩
  let X' := (refTab (QOU.Mathlib.partitionShape p)).symm c'
  let X : Fin (n + 1) := finCongr (shape p).2 X'
  have h1 : dS p s X = ⟨l, hl⟩ := by
    refine Fin.ext ?_
    show ((sytToTableau (toBraidKnotSYT s)).symm
      (refTab _ ((finCongr (shape p).2).symm (finCongr (shape p).2 X'))) : ℕ) = l
    rw [Equiv.symm_apply_apply, Equiv.apply_symm_apply, sytToTableau, Equiv.symm_symm]
    show (toBraidKnotSYT s).entry c.1 c.2 = l
    exact if_pos hc
  have h2 : (dS p s)⁻¹ ⟨l, hl⟩ = X := by rw [← h1, Perm.inv_def, Equiv.symm_apply_apply]
  have h3 : (X : ℕ) = rowPrefix (QOU.Mathlib.partitionShape p) c.1 + c.2 := refTab_symm_apply hc
  have h4 := YoungDiagram.mem_iff_lt_rowLen.1 (show (c.1, c.2) ∈ _ from hc)
  have h6 := rowPrefix_succ (QOU.Mathlib.partitionShape p) c.1
  have h7 : rowPrefix (QOU.Mathlib.partitionShape p) c.1 ≤ X := by omega
  have h8 : (X : ℕ) < rowPrefix (QOU.Mathlib.partitionShape p) (c.1 + 1) := by omega
  have h5 : rowOf (shape p).2 X = c.1 := (rowOf_eq_iff _ _ _).2 ⟨h7, h8⟩
  rw [cont, dif_pos hl, h2, refContent, h5, h3]
  congr 1
  push_cast
  ring

section Char

variable {e : ℕ} (he : IsQChar q e)

include he

/-- **Quantum integers are equal exactly when their arguments agree modulo `e`.** -/
theorem qInt_eq_iff_cast (a b : ℤ) :
    qInt q (⅟q) a = qInt q (⅟q) b ↔ (a : ZMod e) = b := by
  have hu := invOf_mul_self q
  have key : ∀ (b : ℤ) (m : ℕ), qInt q (⅟q) (b + m) = qInt q (⅟q) b ↔ ((b + m : ℤ) : ZMod e) = b :=
      by
    intro b m
    rw [qInt_eq_iff hu, qInt_natCast, Int.cast_add, add_eq_left, Int.cast_natCast,
      ZMod.natCast_eq_zero_iff]
    have h0 : ∀ m, 1 ≤ m → (∑ i ∈ Finset.range m, q ^ i = 0 ↔ QOU.BraidKnot.RowWords.qn q m = 0) :=
      fun m _ => Iff.rfl
    rcases he with ⟨rfl, h⟩ | ⟨h1, h2, h3⟩
    · rw [zero_dvd_iff]
      refine ⟨fun h4 => ?_, fun h4 => by rw [h4]; rfl⟩
      by_contra h5
      exact h m (by omega) h4
    · have hper : ∀ r : ℕ, qInt q (⅟q) ((r : ℤ) * e) = 0 := fun r => by
        induction r with
        | zero => simp
        | succ r ih =>
          rw [show (((r + 1 : ℕ) : ℤ) * e) = (r : ℤ) * e + (e : ℕ) by push_cast; ring,
            (qInt_eq_iff hu _ _).2 (by rw [qInt_natCast]; exact h2), ih]
      have h4 := qInt_natCast_add hu ((m / e : ℕ) * (e : ℤ)) (m % e)
      have h5 : ((m / e : ℕ) : ℤ) * e + (m % e : ℕ) = (m : ℤ) := by
        exact_mod_cast Nat.div_add_mod' m e
      constructor
      · intro h6
        by_contra h7
        have h8 : 1 ≤ m % e := Nat.pos_of_ne_zero fun h => h7 (Nat.dvd_of_mod_eq_zero h)
        refine h3 _ h8 (Nat.mod_lt _ h1) ?_
        have h9 := (qInt_eq_iff hu (((m / e : ℕ) : ℤ) * e) (m % e)).1
          (by rw [h5, hper, qInt_natCast]; exact h6)
        rwa [qInt_natCast] at h9
      · rintro ⟨r, rfl⟩
        have := hper r
        rw [show (r : ℤ) * e = ((e * r : ℕ) : ℤ) by push_cast; ring, qInt_natCast] at this
        exact this
  rcases le_total a b with h | h
  · obtain ⟨m, rfl⟩ := Int.le.dest h
    rw [eq_comm, key, eq_comm]
  · obtain ⟨m, rfl⟩ := Int.le.dest h
    exact key b m

end Char

section Mult

variable [DecidableEq K] [IsNoetherianRing K] [IsArtinianRing K] {S : Finset K} [Separated S]
  {N e : ℕ}

/-- **The multiplicity of a content word in a cell module.** -/
theorem chS_cellModule_words (he : IsQChar q e) (p : Nat.Partition (n + 1))
    (hS : ∀ s, ∀ l < n + 1, cont K q p s l ∈ S)
    (h : Good S N (LL K q n (cellModule K q p)) (n + 1)) {W : Finset ℤ}
    (hW : ∀ x : ℤ, x.natAbs < n + 1 → x ∈ W) (w : ℕ → ℤ) :
    ((chS S N (LL K q n (cellModule K q p)) (n + 1) (fun l => qInt q (⅟q) (w l)) ⊤ : ℕ) : ℤ)
      = words W (n + 1) (ofDiagram (QOU.Mathlib.partitionShape p)).maya.bead
          (fun l => (w l : ZMod e)) * len (⊤ : Submodule K K) := by
  have hcard : (QOU.Mathlib.partitionShape p).cells.card = n + 1 := (shape p).2
  rw [chS_cellModule p hS h, Nat.cast_mul, card_hasWord W (n + 1) _ hcard hW,
      ← Fintype.card_subtype,
    ← Nat.card_eq_fintype_card]
  congr 2
  refine Nat.card_congr (Equiv.subtypeEquivRight fun s => ⟨fun h1 c hc => ?_, fun h1 l hl => ?_⟩)
  · have hb := mathlibEntry_bounds s hc
    rw [← qInt_eq_iff_cast he, ← cont_eq (K := K) p s hc]
    exact h1 _ (by omega)
  · obtain ⟨c, hc, h2⟩ := s.bijOn.surjOn (show l + 1 ∈ Set.Icc 1 _ from ⟨by omega, by omega⟩)
    have hc' : c ∈ QOU.Mathlib.partitionShape p := (YoungDiagram.mem_cells _).1 hc
    have h3 : s.entry c.1 c.2 = l + 1 := h2
    have h4 := (qInt_eq_iff_cast he _ _).2 (h1 c hc')
    rw [← cont_eq (K := K) p s hc', h3] at h4
    exact h4

end Mult

end QOU.BraidKnot.MurphyContents
