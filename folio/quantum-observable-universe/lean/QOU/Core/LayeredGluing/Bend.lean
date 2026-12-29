import QOU.Core.AngledGluingCount
import QOU.Core.AngledGluingTangent
import QOU.Core.LayeredGluing.Shapes
import Mathlib.Data.ZMod.Basic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Angle structures of a layered triangulation

Between two layers of a layered triangulation lies a pleated surface. Give every layer `i` a number `W i`, half the angle by which this surface bends at the
edge that the layer adds. The surface between two layers then bends by `-2 W i` at the edge that the lower layer added, by `2 W j` at the edge that
the upper layer `j` removes, and by `2 W i - 2 W j` at the third edge. The difference of the two bends at an edge, above and below a layer, gives the angles
of the layer. So the angles around every edge add up to a multiple of `2 π`. There are as many edges as tetrahedra, so if all angles are positive then
the sum is `2 π`.

For the three neighbours `a = W (i - 1)`, `b = W i`, `c = W (i + 1)` the angles are `π - 2 b` at the edges that the layer adds and removes, and, in the
order of the slopes, `a + b - c` and `b + c - a` if the letters before and after the layer are `R L`, and `a + c` and `2 b - a - c` if they are `R R`. If `R` and
`L` are exchanged, then the last two angles are exchanged.

-- Ref: [gueritaud2006] F. Guéritaud, On canonical triangulations of once-punctured torus bundles and two-bridge link complements,
--   Geom. Topol. 10 (2006) 1239-1284, § 5.
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.IdealGluingCycles

variable {m : ℕ} {σ : Equiv.Perm (Fin m)} {w : Fin m → Bool} {R : Type*} [CommRing R]

/-- Half the bends of the surface below a layer, at the edges with the three labels. The letter `p` is the letter before the layer. -/
def lowBend (p : Bool) (a b : R) : Fin 3 → R := ![b, bif p then -a else a - b, bif p then a - b else -a]

/-- Half the bends of the surface above a layer. The letter `q` is the letter after the layer. -/
def upBend (q : Bool) (b c : R) : Fin 3 → R := ![-b, bif q then c else b - c, bif q then b - c else c]

/-- **The three angles of a layer**, with the half turn `π`, from the letters before and after it and from the numbers of the three layers. -/
def bendAngle (π : R) (p q : Bool) (a b c : R) : Fin 3 → R :=
  ![π - 2 * b, upBend q b c 1 - lowBend p a b 1, upBend q b c 2 - lowBend p a b 2]

/-- The angles of the layer `i`. -/
def layerAngle (σ : Equiv.Perm (Fin m)) (w : Fin m → Bool) (π : R) (W : Fin m → R) (i : Fin m) : Fin 3 → R :=
  bendAngle π (w (σ.symm i)) (w i) (W (σ.symm i)) (W i) (W (σ i))

/-- The angles of the layers, for the two tetrahedra of every layer. -/
def layeredAngle (σ : Equiv.Perm (Fin m)) (w : Fin m → Bool) (π : R) (W : Fin m → R) (x : Fin (m * 2) × Fin 3) : R :=
  layerAngle σ w π W (finProdFinEquiv.symm x.1).1 x.2

theorem sum_layerAngle (π : R) (W : Fin m → R) (i : Fin m) : ∑ j, layerAngle σ w π W i j = π := by
  rw [Fin.sum_univ_three]
  cases h : w (σ.symm i) <;> cases h' : w i <;> simp [layerAngle, bendAngle, upBend, lowBend, h, h'] <;> ring

/-- **The angles around an edge** add up to `π` for every layer that adds or removes the edge. -/
theorem edgeSum_layeredAngle (π : R) (W : Fin m → R) {φ : Flag (m * 2)} (hφ : φ.2.1 ≠ φ.2.2) :
    edgeSum (layered σ w) (layeredAngle σ w π W) φ = edgeSum (layered σ w) (fun x => if x.2 = 0 then π else 0) φ := by
  let G := layered σ w
  -- half the bend of the surface through which the walk around the edge enters
  let f : Flag (m * 2) → R := fun φ =>
    let i := (finProdFinEquiv.symm φ.1).1
    bif isTop φ.2.2 then -upBend (w i) (W i) (W (σ i)) (edgeLabel φ.2.1 φ.2.2)
    else lowBend (w (σ.symm i)) (W (σ.symm i)) (W i) (edgeLabel φ.2.1 φ.2.2)
  have key : ∀ (L : Bool) (c : Fin 2) (k l : Fin 4), k ≠ l → (cross L c k).2 l ≠ (cross L c k).2 k ∧
      isTop ((cross L c k).2 k) = !isTop k ∧
      (∀ x y : R, isTop k = true → lowBend L x y (edgeLabel ((cross L c k).2 l) ((cross L c k).2 k)) = upBend L x y (edgeLabel k l)) ∧
      (∀ x y : R, isTop k = false → upBend L x y (edgeLabel ((cross L c k).2 l) ((cross L c k).2 k)) = lowBend L x y (edgeLabel k l)) := by
    intro L c k l
    have h1 : ∀ (L : Bool) (c : Fin 2) (k l : Fin 4), k ≠ l → (cross L c k).2 l ≠ (cross L c k).2 k ∧
        isTop ((cross L c k).2 k) = !isTop k := by decide
    refine fun h => ⟨(h1 L c k l h).1, (h1 L c k l h).2, ?_, ?_⟩ <;> intro x y hk <;> revert h hk <;> cases L <;> fin_cases c <;> fin_cases k <;>
      fin_cases l <;> simp [isTop, cross, edgeLabel, lowBend, upBend]
  have hf : ∀ φ : Flag (m * 2), φ.2.1 ≠ φ.2.2 → (G.next φ).2.1 ≠ (G.next φ).2.2 ∧
      f (G.next φ) = f φ + (layeredAngle σ w π W (edgeKey φ) - if (edgeKey φ).2 = 0 then π else 0) := by
    rintro ⟨t, k, l⟩ hkl
    obtain ⟨i, c, rfl⟩ := exists_cell t
    obtain ⟨h1, h2, h3, h4⟩ := key (letter σ w i k) c k l hkl
    rw [next_cell]
    refine ⟨h1, ?_⟩
    have hc : ∀ (i : Fin m) (c : Fin 2), (finProdFinEquiv.symm (cell i c)).1 = i := fun i c => by rw [cell, Equiv.symm_apply_apply]
    have h5 : ∀ k l : Fin 4, k ≠ l → (isTop k = isTop l ↔ edgeLabel k l = 0) := by decide
    have h6 : ∀ (p q : Bool) (a b c : R) (j : Fin 3), bendAngle π p q a b c j - (if j = 0 then π else 0) =
        if j = 0 then -2 * b else upBend q b c j - lowBend p a b j := by
      intro p q a b c j
      fin_cases j <;> simp [bendAngle]
    have h0 : ∀ (q : Bool) (b c : R), upBend q b c 0 = -b ∧ lowBend q b c 0 = c := fun q b c => ⟨rfl, rfl⟩
    simp only [f, hc, h2, edgeKey, layeredAngle, layerAngle, h6]
    cases hk : isTop k <;> cases hl : isTop l <;> have h7 := h5 k l hkl <;> rw [hk, hl] at h7
    · rw [h7.1 rfl] at h4 ⊢
      simp only [beyond, letter, hk, Bool.not_false, cond_true, cond_false, if_true, Equiv.apply_symm_apply] at h4 ⊢
      rw [h4 _ _ trivial, (h0 _ _ _).2]; ring
    · rw [if_neg fun h => Bool.false_ne_true (h7.2 h)]
      simp only [beyond, letter, hk, Bool.not_false, cond_true, cond_false, Equiv.apply_symm_apply] at h4 ⊢
      rw [h4 _ _ trivial]; ring
    · rw [if_neg fun h => Bool.false_ne_true (h7.2 h).symm]
      simp only [beyond, letter, hk, Bool.not_true, cond_true, cond_false, Equiv.symm_apply_apply] at h3 ⊢
      rw [h3 _ _ trivial]; ring
    · rw [h7.1 rfl] at h3 ⊢
      simp only [beyond, letter, hk, Bool.not_true, cond_true, cond_false, if_true, Equiv.symm_apply_apply] at h3 ⊢
      rw [h3 _ _ trivial, (h0 _ _ _).1]; ring
  have : ∀ n, (G.next^[n] φ).2.1 ≠ (G.next^[n] φ).2.2 ∧ f (G.next^[n] φ) = f φ + ∑ j ∈ Finset.range n,
      (layeredAngle σ w π W (edgeKey (G.next^[j] φ)) - if (edgeKey (G.next^[j] φ)).2 = 0 then π else 0) := by
    intro n
    induction n with
    | zero => exact ⟨hφ, by simp⟩
    | succ n ih =>
      rw [Function.iterate_succ_apply', Finset.sum_range_succ, ← add_assoc, ← ih.2]
      exact hf _ ih.1
  have e := (this (Function.minimalPeriod G.next φ)).2
  rw [Function.iterate_minimalPeriod] at e
  rw [edgeSum, cycleSum_eq_sum_range, edgeSum, cycleSum_eq_sum_range, ← sub_eq_zero, ← Finset.sum_sub_distrib]
  exact left_eq_add.1 e

/-- **An angle structure**: if the angles of all layers are positive, then they add up to `2 π` around every edge. -/
theorem isAngled_layeredAngle [LinearOrder R] [IsStrictOrderedRing R] {π : R} {W : Fin m → R} (hpos : ∀ i j, 0 < layerAngle σ w π W i j) :
    IsAngled (layered σ w) π (layeredAngle σ w π W) := by
  have ht : ∀ t, ∑ j, layeredAngle σ w π W (t, j) = π := fun t => sum_layerAngle π W _
  refine ⟨fun t j => hpos _ j, ht, edgeSum_eq_of_le layered_wellFormed (fun t j => hpos _ j) ht (e := topEdge)
    (fun _ => show (0 : Fin 4) ≠ 1 by decide) onDifferentEdges_topEdge fun φ hφ => ?_⟩
  have hπ : 0 < π := by
    rw [← ht φ.1]
    exact Finset.sum_pos (fun j _ => hpos _ j) Finset.univ_nonempty
  -- the number of layers that add or remove the edge is even
  let N : ℤ := edgeSum (layered σ w) (fun x => if x.2 = 0 then 1 else 0) φ
  have e1 : edgeSum (layered σ w) (layeredAngle σ w π W) φ = N * π := by
    rw [edgeSum_layeredAngle π W hφ]
    simp only [N, edgeSum, cycleSum_eq_sum_range, Int.cast_sum, Finset.sum_mul]
    refine Finset.sum_congr rfl fun j _ => ?_
    split_ifs <;> simp
  have e2 : (N : ZMod 2) = 0 := by
    let ℓ : Labels σ w (ZMod 2) := ⟨0, 0, 0, 0, fun i => by simp, fun i => by simp, fun i => by simp⟩
    rw [← ℓ.edgeSum_exponent (s := 1) (by decide) hφ]
    simp only [N, edgeSum, cycleSum_eq_sum_range, Int.cast_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    generalize edgeKey ((layered σ w).next^[j] φ) = x
    obtain ⟨t, j⟩ := x
    fin_cases j <;> simp [Labels.exponent, ℓ]
  have e3 : 0 < (N : R) * π := by
    rw [← e1, edgeSum, cycleSum_eq_sum_range]
    refine Finset.sum_pos (fun j _ => hpos _ _) (Finset.nonempty_range_iff.2 ?_)
    exact (minimalPeriod_pos layered_wellFormed φ).ne'
  have e4 : 0 < N := by exact_mod_cast pos_of_mul_pos_left e3 hπ.le
  have e5 : (2 : ℤ) ∣ N := (ZMod.intCast_zmod_eq_zero_iff_dvd N 2).1 e2
  have e6 : (2 : ℤ) ≤ N := Int.le_of_dvd e4 e5
  rw [e1]
  exact mul_le_mul_of_nonneg_right (by exact_mod_cast e6) hπ.le

end QOU.Core.LayeredGluing
