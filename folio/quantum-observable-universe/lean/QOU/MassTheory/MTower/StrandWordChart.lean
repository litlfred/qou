import CompactQuantumMetrics.OqSLCentre
import QOU.MassTheory.MTower.StrandBindingCostGeneral

/-!
# The chart of a word, built from the word

**Human statement.** Take `M + 1` copies of a strand with `n` basis states, over a commutative ring
in which the quantum integers up to `M + 1` are units. Let `A` be the algebra of the crossings. For
each shape `l` with at most `n` rows let `D l` be its quantum dimension and `d l` the number of its
standard tableaux. If each such `d l` is a unit too, every word `w` in `A` has a centre average.
It is `Σ (t l / d l) p l`, where the `p l` are the channels and `t l` is the trace of `w` on the
multiplicity space of `l`. So the chart of `w` is the chart of numbers that are computed from `w`.

* `crossTrace`: the weighted trace on `A`. `crossTrace_isTrace`: it is a trace.
  `crossTrace_eq_qtr`: for the weights `q^(n-1-2i)` it is the quantum trace.
* `exists_word_chart`: the centre average of every word, and its chart.

The unit condition on `d l` does not follow from the one on the quantum integers: three strands of
shape `(2,1)` have `d = 2`. The words here are words on the strand itself. Words on a colour, where
each strand is replaced by a cable with a projector, are not treated.

-- Ref: [leitner2026] docs/audits/2027-01-01-general-binding-cost.md
-/

set_option autoImplicit false

namespace QOU.MTower.StrandBindingCost

open Finset QOU.AlgebraicSubstrate.OqMat.WordTower QOU.AlgebraicSubstrate.OqMat
open QOU.Mathlib (StandardYoungTableau partitionShape)
open QOU.Mathlib.RSSYTSchur (bsum)

variable {n M : ℕ} {R : Type*} [CommRing R]

/-- The additive maps of a ring `A` to `R`. -/
abbrev AddFunctional (A R : Type*) [Ring A] [CommRing R] := A →+ R

/-- The weighted trace on the algebra of the crossings of `M + 1` strands. -/
def crossTrace (q : Rˣ) (x : Fin n → R) : AddFunctional (BB n q (M + 1)) R where
  toFun X := wtr x X.1
  map_zero' := map_zero (wtrₗ x)
  map_add' X Y := wtr_add x X.1 Y.1

theorem crossTrace_apply (q : Rˣ) (x : Fin n → R) (X : BB n q (M + 1)) :
    crossTrace q x X = wtr x X.1 := rfl

/-- With the weights `q^(n-1-2i)` this is the quantum trace. -/
theorem crossTrace_eq_qtr (q : Rˣ) (X : BB n q (M + 1)) :
    crossTrace q (fun i : Fin n => ((q ^ ((n : ℤ) - 1 - 2 * (i : ℕ)) : Rˣ) : R)) X = qtr q X.1 :=
  (qtr_eq_wtr q X.1).symm

theorem crossTrace_isTrace (q : Rˣ) (x : Fin n → R) :
    IsTrace (crossTrace (M := M) q x) where
  smul c a := wtr_smul x c a.1
  comm := by
    rintro ⟨a, ha⟩ ⟨b, hb⟩
    rw [← range_tau] at ha hb
    obtain ⟨a, rfl⟩ := ha
    obtain ⟨b, rfl⟩ := hb
    change wtr x (tau n q M a * tau n q M b) = wtr x (tau n q M b * tau n q M a)
    rw [← map_mul, ← map_mul, wtr_tau_cyclic]

/-- The shapes of `M + 1` boxes with at most `n` rows. -/
noncomputable def shapes (n M : ℕ) : Finset (Nat.Partition (M + 1)) :=
  univ.filter fun l => (partitionShape l).colLen 0 ≤ n

/-- **The chart of every word in the crossings.** The channels `p l` are the same for all words and
all weights. The numbers `t l` are the traces of the word on the multiplicity spaces. -/
theorem exists_word_chart (n : ℕ) {q : Rˣ} (h : QUnits q M)
    (hd : ∀ l ∈ shapes n M, IsUnit (Fintype.card (StandardYoungTableau (partitionShape l)) : R)) :
    ∃ p : Nat.Partition (M + 1) → BB n q (M + 1),
      (∑ l ∈ shapes n M, p l = 1) ∧
      (∀ l m, p l * p m = if l = m then p l else 0) ∧
      (∀ x : Fin n → R, ∀ l, crossTrace q x (p l) =
        bsum (partitionShape l) n x * Fintype.card (StandardYoungTableau (partitionShape l))) ∧
      ∀ w : BB n q (M + 1), ∃ t : Nat.Partition (M + 1) → R,
        ∀ x : Fin n → R,
          (∀ l, crossTrace q x (p l * w) = bsum (partitionShape l) n x * t l) ∧
          IsCentreAverage (crossTrace q x) w (∑ l ∈ shapes n M,
            (t l * Ring.inverse (Fintype.card (StandardYoungTableau (partitionShape l)) : R)) • p l) ∧
          ∀ y : R, IsCentreChart (crossTrace q x) (∑ l ∈ shapes n M,
            (t l * Ring.inverse (Fintype.card (StandardYoungTableau (partitionShape l)) : R)) • p l) y ↔
            IsChart (shapes n M) (fun l => bsum (partitionShape l) n x)
              (fun l => Ring.inverse (Fintype.card (StandardYoungTableau (partitionShape l)) : R))
              t (crossTrace (M := M) q x 1) y := by
  classical
  obtain ⟨E, hE, h1, -, hX, htr, h0, -, hcen, hco⟩ := exists_shape_channels n h
  let p : Nat.Partition (M + 1) → BB n q (M + 1) := fun l => ⟨∑ s, E l s s, sum_mem fun s _ => hE l s s⟩
  have hp0 : ∀ l, l ∉ shapes n M → p l = 0 := fun l hl => Subtype.ext <|
    sum_eq_zero fun s _ => h0 l s s (by simpa [shapes] using hl)
  have hsum : ∑ l, p l = 1 := Subtype.ext (by simpa [p] using h1)
  have hres : ∀ c : Nat.Partition (M + 1) → R, ∑ l, c l • p l = ∑ l ∈ shapes n M, c l • p l :=
    fun c => (sum_subset (subset_univ _) fun l _ hl => by rw [hp0 l hl, smul_zero]).symm
  have hc : ∀ l, ∀ a : BB n q (M + 1), a * p l = p l * a := fun l a => Subtype.ext <|
    ((hcen (p l).1 (p l).2).2 ⟨Pi.single l 1, by simp [p, Pi.single_apply]⟩ a.1 a.2).symm
  have hne : ∀ l m, l ≠ m → p l * p m = 0 := fun l m hlm => Subtype.ext <| by
    change (∑ s, E l s s) * ∑ t, E m t t = 0
    rw [sum_mul_sum]
    exact sum_eq_zero fun s _ => sum_eq_zero fun t _ => by
      simpa using (hX 1 (one_mem _)).2 l m hlm s t
  have horth : ∀ l m, p l * p m = if l = m then p l else 0 := fun l m => by
    split_ifs with hlm
    · subst hlm
      conv_rhs => rw [← mul_one (p l), ← hsum, mul_sum]
      exact (sum_eq_single l (fun m _ hm => hne l m hm.symm) (by simp)).symm
    · exact hne l m hlm
  have hD : ∀ x : Fin n → R, ∀ l, crossTrace q x (p l) =
      bsum (partitionShape l) n x * Fintype.card (StandardYoungTableau (partitionShape l)) := by
    intro x l
    change wtrₗ x (∑ s, E l s s) = _
    rw [map_sum, sum_congr rfl fun s _ => show wtrₗ x (E l s s) = _ from htr x l s, sum_const, nsmul_eq_mul, card_univ, mul_comm]
  refine ⟨p, ?_, horth, hD, fun w => ?_⟩
  · simpa [hsum] using (hres fun _ => 1).symm
  obtain ⟨r, -, hr⟩ := hco w.1 w.2
  refine ⟨fun l => ∑ s, r l s s, fun x => ⟨hr x, ?_, fun y => ?_⟩⟩
  · refine channel_isCentreAverage _ (crossTrace_isTrace q x) p _ _ _ _
      (fun l hl => Ring.mul_inverse_cancel _ (hd l hl)) (fun l _ => hc l) (fun l _ m _ => horth l m)
      (fun z hz => ?_) (fun l _ => hD x l) fun l _ => hr x l
    obtain ⟨c, hc'⟩ := (hcen z.1 z.2).1 fun Y hY => (congrArg Subtype.val (hz ⟨Y, hY⟩)).symm
    exact ⟨c, by rw [← hres]; exact Subtype.ext (by simpa [p] using hc')⟩
  · exact isCentreChart_iff_isChart _ (crossTrace_isTrace q x) p _ _ _ _
      (fun l hl => Ring.mul_inverse_cancel _ (hd l hl)) (fun l _ m _ => horth l m) fun l _ => hD x l

end QOU.MTower.StrandBindingCost
