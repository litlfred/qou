import QOU.Core.LayeredGluing.Bend
import QOU.Core.LayeredGluing.FoldedShapes
import Mathlib.GroupTheory.QuotientGroup.Basic
import Mathlib.Algebra.Order.Archimedean.Basic

/-!
# Angle structures of the layered triangulation of a 2-bridge link

As for a cyclic word, every layer has a number `W i`, half the angle by which a surface bends at the edge that the layer adds. A fold is a layer of
thickness zero, and the surface is folded flat, so its number is a quarter turn `h`. The angles of a layer follow from its number and the numbers of its
two neighbours (`bendAngle`).

* `exists_foldedLabels`: modulo the full turn, the angles are the exponents of labels of the edges.
* `isAngled_foldedAngle`: so if all angles are positive, then they add up to the full turn around every edge.

-- Ref: [gueritaud2006] F. Guéritaud, On canonical triangulations of once-punctured torus bundles and two-bridge link complements,
--   Geom. Topol. 10 (2006) 1239-1284, § 5 and the appendix by D. Futer.
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.IdealGluingCycles

variable {m : ℕ} {R : Type*} [CommRing R]

/-- The numbers of the layers with the numbers `h` of the two folds: the layer `i` has the number `i + 1`. -/
def bends (h : R) (W : Fin m → R) : ℕ → R
  | 0 => h
  | n + 1 => if hn : n < m then W ⟨n, hn⟩ else h

/-- **The three angles of the layer `i`**, for the quarter turn `h`. -/
def foldAngle (w : Fin (m + 1) → Bool) (h : R) (W : Fin m → R) (i : ℕ) : Fin 3 → R :=
  bendAngle (h + h) (letterAt w i) (letterAt w (i + 1)) (bends h W i) (bends h W (i + 1)) (bends h W (i + 2))

/-- The angles of the layers, for the two tetrahedra of every layer. -/
def foldedAngle (w : Fin (m + 1) → Bool) (h : R) (W : Fin m → R) (x : Fin (m * 2) × Fin 3) : R :=
  foldAngle w h W (finProdFinEquiv.symm x.1).1 x.2

theorem sum_foldAngle (w : Fin (m + 1) → Bool) (h : R) (W : Fin m → R) (i : ℕ) : ∑ j, foldAngle w h W i j = h + h := by
  rw [Fin.sum_univ_three]
  cases h1 : letterAt w i <;> cases h2 : letterAt w (i + 1) <;> simp [foldAngle, bendAngle, upBend, lowBend, h1, h2] <;> ring

/-- The signs of the two slopes, from the signs in the first layer. -/
def signAt (w : Fin (m + 1) → Bool) (x : Bool × Bool) : ℕ → Bool × Bool
  | 0 => x
  | n + 1 => bif letterAt w (n + 1) then ((signAt w x n).1, xor (signAt w x n).1 (signAt w x n).2)
      else (xor (signAt w x n).1 (signAt w x n).2, (signAt w x n).2)

/-- **There is a linear form** that is not zero on the slope of the first fold and on a given slope in the layer `n`. -/
theorem exists_sign (w : Fin (m + 1) → Bool) (n : ℕ) :
    (∃ x : Bool × Bool, (bif letterAt w 0 then x.2 else x.1) = true ∧ (signAt w x n).1 = true) ∧
    (∃ x : Bool × Bool, (bif letterAt w 0 then x.2 else x.1) = true ∧ (signAt w x n).2 = true) ∧
    ∃ x : Bool × Bool, (bif letterAt w 0 then x.2 else x.1) = true ∧ xor (signAt w x n).1 (signAt w x n).2 = true := by
  induction n with
  | zero =>
    simp only [signAt]
    generalize letterAt w 0 = L
    revert L; decide
  | succ n ih =>
    obtain ⟨⟨x, a, b⟩, ⟨y, c, d⟩, ⟨z, e, f⟩⟩ := ih
    cases h : letterAt w (n + 1)
    · refine ⟨⟨z, e, ?_⟩, ⟨y, c, ?_⟩, ⟨x, a, ?_⟩⟩ <;> simp only [signAt, h, cond_false]
      · exact f
      · exact d
      · rw [Bool.xor_assoc, Bool.xor_self, Bool.xor_false, b]
    · refine ⟨⟨x, a, ?_⟩, ⟨z, e, ?_⟩, ⟨y, c, ?_⟩⟩ <;> simp only [signAt, h, cond_true]
      · exact b
      · exact f
      · rw [← Bool.xor_assoc, Bool.xor_self, Bool.false_xor, d]

/-- The labels `a`, `b`, `d` of a layer, from the numbers of the layers. -/
def bendLabel (w : Fin (m + 1) → Bool) (V : ℕ → R) : ℕ → R × R × R
  | 0 => bif letterAt w 0 then (0, -V 1, -V 0) else (V 1, 0, V 0)
  | n + 1 => bif letterAt w (n + 1) then ((bendLabel w V n).1, (bendLabel w V n).1 - V (n + 2), (bendLabel w V n).2.1)
      else ((bendLabel w V n).2.1 + V (n + 2), (bendLabel w V n).2.1, (bendLabel w V n).1)

theorem bendLabel_eq (w : Fin (m + 1) → Bool) (V : ℕ → R) (n : ℕ) : (bendLabel w V n).2.1 = (bendLabel w V n).1 - V (n + 1) ∧
    (bendLabel w V n).2.2 = bif letterAt w n then (bendLabel w V n).1 - V n else (bendLabel w V n).2.1 + V n := by
  induction n with
  | zero => cases h : letterAt w 0 <;> simp [bendLabel, h]
  | succ n ih =>
    obtain ⟨h1, -⟩ := ih
    cases h : letterAt w (n + 1) <;> simp [bendLabel, h, h1]

/-- **Modulo the full turn, the angles are the exponents of labels of the edges.** Here `π` is an additive map that is zero on the full turn. -/
theorem exists_foldedLabels (w : Fin (m + 1) → Bool) (h : R) (W : Fin m → R) {Q : Type*} [AddCommGroup Q] (π : R →+ Q)
    (hs : π h + π h + (π h + π h) = 0) : ∃ ℓ : FoldedLabels w (π h), ∀ x, ℓ.exponent x = π (foldedAngle w h W x) := by
  let V := bends h W
  let u := bendLabel w V
  obtain ⟨x, hx, hx'⟩ : ∃ x : Bool × Bool, (bif letterAt w 0 then x.2 else x.1) = true ∧
      (bif letterAt w m then (signAt w x (m - 1)).2 else (signAt w x (m - 1)).1) = true := by
    obtain ⟨h1, h2, -⟩ := exists_sign w (m - 1)
    cases letterAt w m
    · exact h1
    · exact h2
  let sg : Bool → Q := fun b => bif b then π h + π h else 0
  have sg_xor : ∀ a b, sg (xor a b) = sg a + sg b := by
    intro a b
    cases a <;> cases b <;> simp [sg]
    exact hs.symm
  have sg_two : ∀ a, sg a + sg a = 0 := by
    intro a
    cases a
    · exact add_zero 0
    · exact hs
  have hu := bendLabel_eq w V
  have hd : ∀ i, i + 1 = m → V (i + 2) = h := fun i hi => by
    change (if hn : i + 1 < m then W ⟨i + 1, hn⟩ else h) = h
    rw [dif_neg (by omega)]
  let ℓ : FoldedLabels w (π h) :=
    { a := fun i => π (u i).1
      b := fun i => π (u i).2.1
      d := fun i => π (u i).2.2
      e := fun i => π (bif letterAt w (i + 1) then (u i).1 - V (i + 2) else (u i).2.1 + V (i + 2))
      α := fun i => sg (signAt w x i).1
      β := fun i => sg (signAt w x i).2
      a_next := fun i => by simp only [u, bendLabel]; cases letterAt w (i + 1) <;> rfl
      b_next := fun i => by simp only [u, bendLabel]; cases letterAt w (i + 1) <;> rfl
      d_next := fun i => by simp only [u, bendLabel]; cases letterAt w (i + 1) <;> rfl
      α_next := fun i => by simp only [signAt]; cases letterAt w (i + 1) <;> simp only [cond_true, cond_false, sg_xor]
      β_next := fun i => by simp only [signAt]; cases letterAt w (i + 1) <;> simp only [cond_true, cond_false, sg_xor]
      sign := hs
      α_sign := sg_two _
      β_sign := sg_two _
      bottom := by
        have e := (hu 0).2
        change (u 0).2.2 = bif letterAt w 0 then (u 0).1 - h else (u 0).2.1 + h at e
        rw [e]
        cases letterAt w 0
        · exact .inl (map_add π _ _)
        · exact .inr ((map_sub π _ _).trans (sub_eq_add_neg _ _))
      bottom_sign := by
        change (bif letterAt w 0 then sg x.2 else sg x.1) = _
        revert hx
        cases letterAt w 0 <;> intro hx <;> simp only [cond_true, cond_false] at hx ⊢ <;> rw [hx] <;> rfl
      top := fun i hi => by
        rw [hd i hi, hi]
        cases letterAt w m
        · exact .inl (map_add π _ _)
        · exact .inr ((map_sub π _ _).trans (sub_eq_add_neg _ _))
      top_sign := fun i hi => by
        obtain rfl : i = m - 1 := by omega
        revert hx'
        cases letterAt w m <;> intro hx' <;> simp only [cond_true, cond_false] at hx' ⊢ <;> rw [hx'] <;> rfl }
  refine ⟨ℓ, ?_⟩
  rintro ⟨t, j⟩
  obtain ⟨i, c, rfl⟩ := exists_cell t
  have e1 : foldedAngle w h W (cell i c, j) = foldAngle w h W i j := by simp only [foldedAngle, cell, Equiv.symm_apply_apply]
  have e2 : ℓ.exponent (cell i c, j) = ![π h + π h + 2 • ℓ.b i - 2 • ℓ.a i, 2 • ℓ.a i - ℓ.d i - ℓ.e i, ℓ.d i + ℓ.e i - 2 • ℓ.b i] j := by
    simp only [FoldedLabels.exponent, cell, Equiv.symm_apply_apply]
  rw [e1, e2]
  obtain ⟨g1, g2⟩ := hu i
  change _ = π _
  have e3 : foldAngle w h W i j = ![h + h + 2 • (u i).2.1 - 2 • (u i).1,
      2 • (u i).1 - (u i).2.2 - (bif letterAt w (i + 1) then (u i).1 - V (i + 2) else (u i).2.1 + V (i + 2)),
      (u i).2.2 + (bif letterAt w (i + 1) then (u i).1 - V (i + 2) else (u i).2.1 + V (i + 2)) - 2 • (u i).2.1] j := by
    change bendAngle (h + h) (letterAt w i) (letterAt w (i + 1)) (V i) (V (i + 1)) (V (i + 2)) j = _
    rw [show (u i).2.2 = _ from g2, show (u i).2.1 = _ from g1]
    cases letterAt w i <;> cases letterAt w (i + 1) <;> fin_cases j <;> simp [bendAngle, upBend, lowBend] <;> ring
  rw [e3]
  fin_cases j
  · change π h + π h + 2 • π _ - 2 • π _ = π (_ + _ + _ - _)
    simp only [map_add, map_sub, map_nsmul]
  · change 2 • π _ - π _ - π _ = π (_ - _ - _)
    simp only [map_sub, map_nsmul]
  · change π _ + π _ - 2 • π _ = π (_ + _ - _)
    simp only [map_add, map_sub, map_nsmul]

/-- **An angle structure**: if the angles of all layers are positive, then they add up to the full turn around every edge. -/
theorem isAngled_foldedAngle [LinearOrder R] [IsStrictOrderedRing R] {w : Fin (m + 1) → Bool} {h : R} {W : Fin m → R} (hm : 0 < m)
    (hpos : ∀ i < m, ∀ j, 0 < foldAngle w h W i j) : IsAngled (folded w) (h + h) (foldedAngle w h W) := by
  have ht : ∀ t, ∑ j, foldedAngle w h W (t, j) = h + h := fun t => sum_foldAngle w h W _
  have hp : ∀ t j, 0 < foldedAngle w h W (t, j) := fun t j => hpos _ (finProdFinEquiv.symm t).1.2 j
  obtain ⟨e, he, hd⟩ := exists_onDifferentEdges (w := w) hm
  refine ⟨hp, ht, edgeSum_eq_of_le folded_wellFormed hp ht he hd fun φ hφ => ?_⟩
  have hπ : 0 < 2 * (h + h) := by
    rw [← ht φ.1]
    exact mul_pos two_pos (Finset.sum_pos (fun j _ => hp _ j) Finset.univ_nonempty)
  let π : R →+ R ⧸ AddSubgroup.zmultiples (2 * (h + h)) := QuotientAddGroup.mk' _
  obtain ⟨ℓ, hℓ⟩ := exists_foldedLabels w h W π (by
    simp only [← map_add]
    exact (QuotientAddGroup.eq_zero_iff _).2 (AddSubgroup.mem_zmultiples_iff.2 ⟨1, by rw [one_zsmul, two_mul]⟩))
  have h1 := ℓ.edgeSum_exponent hφ
  rw [edgeSum, cycleSum_eq_sum_range] at h1
  simp only [hℓ, ← map_sum] at h1
  rw [← cycleSum_eq_sum_range] at h1
  obtain ⟨n, hn⟩ := AddSubgroup.mem_zmultiples_iff.1 ((QuotientAddGroup.eq_zero_iff _).1 h1)
  have h2 : 0 < edgeSum (folded w) (foldedAngle w h W) φ := by
    rw [edgeSum, cycleSum_eq_sum_range]
    exact Finset.sum_pos (fun j _ => hp _ _) (Finset.nonempty_range_iff.2 (minimalPeriod_pos folded_wellFormed φ).ne')
  change n • (2 * (h + h)) = edgeSum (folded w) (foldedAngle w h W) φ at hn
  rw [← hn] at h2 ⊢
  have h3 : 0 < n := by
    rw [zsmul_eq_mul] at h2
    exact_mod_cast pos_of_mul_pos_left h2 hπ.le
  calc 2 * (h + h) = (1 : ℤ) • (2 * (h + h)) := (one_zsmul _).symm
    _ ≤ n • (2 * (h + h)) := zsmul_le_zsmul_left hπ.le h3

end QOU.Core.LayeredGluing
