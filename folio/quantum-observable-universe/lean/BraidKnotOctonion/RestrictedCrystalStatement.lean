import BraidKnotOctonion.MurphyCrystal

/-!
# The crystal of the restricted partitions: one theorem for the page

`Rows` are the partitions, `Rows.Low l i l'` says `f̃_i l = l'`, and `e = 0` stands for `e = ∞`.

**Status:** no sorry; no axioms beyond Lean's standard three.
-/

namespace QOU.BraidKnot.MurphyRestricted

open Finset MisraMiwa
open QOU.BraidKnot.MurphyWords QOU.BraidKnot.RowWords QOU.BraidKnot.MurphySimple
open QOU.BraidKnot.HeckeCellularYoungBridge QOU.BraidKnot.MurphyCellular

/-- **Good nodes read from both sides.** `f̃_i l = l'` says that `l'` is `l` with the node of the first
remaining `+` of `l`; equivalently, `l` is `l'` without the node of the last remaining `-` of `l'`. -/
theorem rows_low_iff {e : ℕ} (he : e ≠ 1) {l l' : Rows} {i : ZMod e} :
    Rows.Low l i l' ↔ ∃ j, Rows.Adds l j l' ∧ IsHigh (Maya.sig l'.maya i) (l.pos j) := by
  rw [← Rows.low_maya_iff, Maya.low_iff he]
  constructor
  · rintro ⟨p, h1, h2⟩
    obtain ⟨j, l'', rfl, h3, h4⟩ := Rows.exists_adds h1
    obtain rfl := Rows.maya_injective h4
    exact ⟨j, h3, h2⟩
  · rintro ⟨j, h1, h2⟩
    exact ⟨_, h1.moves, h2⟩

/-- **The crystal of the restricted partitions.** (1) `f̃_i` and `ẽ_i` are partial maps inverse to each other.
(2) `ẽ_i` can be applied exactly `ε` times and `f̃_i` exactly `φ` times, and
`φ - ε = δ_{i0} - ∑ a_{i,c-r}`, the sum over the nodes in row `r` and column `c`. (3) The operators preserve
the `e`-restricted partitions, and these are the partitions reached from the empty one. (4) The simple
modules of the Hecke algebra are labelled by the partitions that are reached. -/
theorem restricted_partitions_crystal {e : ℕ} (he : e ≠ 1) :
    ((∀ (l l' : Rows) (i : ZMod e),
        Rows.Low l i l' ↔ ∃ j, Rows.Adds l j l' ∧ IsHigh (Maya.sig l'.maya i) (l.pos j)) ∧
      (∀ (l l' l'' : Rows) (i : ZMod e), Rows.Low l i l' → Rows.Low l i l'' → l' = l'') ∧
      ∀ (l l' l'' : Rows) (i : ZMod e), Rows.Low l i l'' → Rows.Low l' i l'' → l = l') ∧
    (∀ (l : Rows) (i : ZMod e), ∃ ε φ : ℕ, (∀ k, (∃ l', Rows.Chain i l' k l) ↔ k ≤ ε) ∧
      (∀ k, (∃ l', Rows.Chain i l k l') ↔ k ≤ φ) ∧ ∀ n, l.len n = 0 →
        (φ : ℤ) - ε = (if (0 : ZMod e) = i then 1 else 0) -
          ∑ r ∈ range n, ∑ c ∈ range (l.len r), Rows.cartan i ((c - r : ℤ) : ZMod e)) ∧
    ((∀ (l l' : Rows) (i : ZMod e), Rows.Low l i l' → (Rows.Restricted e l ↔ Rows.Restricted e l')) ∧
      ∀ l : Rows, Rows.Restricted e l ↔ Rows.Reach e Rows.empty l) ∧
    ∀ {K : Type*} [CommRing K] {q : K} [Invertible q] (n : ℕ), IsField K → IsQChar q e →
      (∀ p : Nat.Partition (n + 1), Rows.Reach e Rows.empty (Rows.ofDiagram (shape p).1) →
        IsSimpleModule (QOU.Hecke.IwahoriHecke K q n) (simpleHead K q p)) ∧
      (∀ p r : Nat.Partition (n + 1), Rows.Reach e Rows.empty (Rows.ofDiagram (shape p).1) →
        Rows.Reach e Rows.empty (Rows.ofDiagram (shape r).1) →
        Nonempty (simpleHead K q p ≃ₗ[QOU.Hecke.IwahoriHecke K q n] simpleHead K q r) → p = r) ∧
      (∀ (L : Type*) [AddCommGroup L] [Module (QOU.Hecke.IwahoriHecke K q n) L],
        IsSimpleModule (QOU.Hecke.IwahoriHecke K q n) L →
        ∃ p : Nat.Partition (n + 1), Rows.Reach e Rows.empty (Rows.ofDiagram (shape p).1) ∧
          Nonempty (simpleHead K q p ≃ₗ[QOU.Hecke.IwahoriHecke K q n] L)) := by
  refine ⟨⟨fun l l' i => rows_low_iff he, fun _ _ _ _ h h' => h.unique h',
    fun _ _ _ _ h h' => h.unique_left he h'⟩, fun l i => ?_,
    ⟨fun _ _ _ h => h.restricted_iff he, fun l => (Rows.reach_iff he).symm⟩,
    fun n hK h => simple_classification_crystal hK h⟩
  obtain ⟨m, n, hs⟩ := l.exists_supp (e := e)
  obtain ⟨a, b, h1, h2, h3⟩ := l.exists_strings he i (hs i)
  refine ⟨a, b, h1, h2, fun N hN => ?_⟩
  have hw : ∀ x : ℤ, x < -N → Maya.sig l.maya i x = 0 := fun x hx => by
    have hb : ∀ y : ℤ, y ≤ -N → l.maya.bead y = true := fun y hy => l.bead_iff.2 ⟨(-y).toNat, by
      have h5 : l.len (-y).toNat = 0 := Nat.le_zero.1 (hN ▸ l.anti (by omega))
      unfold Rows.pos; rw [h5]; push_cast; omega⟩
    unfold Maya.sig
    rw [hb x hx.le, hb (x + 1) (by omega)]; simp
  have hw' : ∀ x : ℤ, (l.len 0 : ℤ) < x → Maya.sig l.maya i x = 0 := fun x hx => by
    have hb : ∀ y : ℤ, (l.len 0 : ℤ) < y → l.maya.bead y = false := fun y hy =>
      l.bead_false_iff.2 fun j hj => by
        have := l.anti (Nat.zero_le j)
        unfold Rows.pos at hj; omega
    unfold Maya.sig
    rw [hb x hx, hb (x + 1) (by omega)]; simp
  have hs' : Supp (Maya.sig l.maya i) (-N) (l.len 0 + 1) :=
    ⟨by omega, hw, fun x hx => hw' x (by omega)⟩
  obtain ⟨a', b', h1', h2', h3'⟩ := l.exists_strings he i hs'
  rw [l.total_eq i hN (by omega)] at h3'
  have ha : a = a' := le_antisymm ((h1' a).1 ((h1 a).2 le_rfl)) ((h1 a').1 ((h1' a').2 le_rfl))
  have hb : b = b' := le_antisymm ((h2' b).1 ((h2 b).2 le_rfl)) ((h2 b').1 ((h2' b').2 le_rfl))
  rw [ha, hb, h3']

end QOU.BraidKnot.MurphyRestricted
