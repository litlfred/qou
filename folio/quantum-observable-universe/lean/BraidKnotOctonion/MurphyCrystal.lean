import BraidKnotOctonion.MurphyRestricted
import MathlibExt.MisraMiwa.Diagram

/-!
# The labels of the simple Hecke modules form a component of the crystal of partitions

Let `e` be the least number `≥ 1` with `1 + q + ⋯ + q^{e-1} = 0`, and `e = 0` if there is none. The
simple modules of `H_{n+1}(q)` over a field are labelled by the partitions that are restricted for
`q`.

* `restricted_iff_reach`: `λ` is restricted for `q` exactly when it is reached from the empty
  partition by adding good nodes (for the residues modulo `e`);
* `simple_classification_crystal`: the simple modules of `H_{n+1}(q)` are labelled by the
  partitions of `n + 1` in the component of the empty partition.

-- Ref: [dipper-james1986] R. Dipper, G. James, Representations of Hecke algebras of general linear
--   groups, Theorem 6.3 and Theorem 7.6
-- Ref: [ariki2007finite] S. Ariki, Theorems 3.27 to 3.31
-/

set_option autoImplicit false

namespace QOU.BraidKnot.MurphyRestricted

open QOU.BraidKnot.MurphyWords QOU.BraidKnot.RowWords QOU.BraidKnot.MurphySimple
open QOU.BraidKnot.HeckeCellularYoungBridge QOU.BraidKnot.MurphyCellular MisraMiwa

variable {n : ℕ} {K : Type*} [CommRing K] {q : K}

/-- `e` is the quantum characteristic of `q`: the least `e ≥ 1` with `1 + q + ⋯ + q^{e-1} = 0`,
or `0` if there is none. -/
def IsQChar (q : K) (e : ℕ) : Prop :=
  (e = 0 ∧ ∀ m, 1 ≤ m → qn q m ≠ 0) ∨
    (1 ≤ e ∧ qn q e = 0 ∧ ∀ m, 1 ≤ m → m < e → qn q m ≠ 0)

theorem exists_isQChar (q : K) : ∃ e, IsQChar q e := by
  by_cases h : ∃ m, 1 ≤ m ∧ qn q m = 0
  · obtain ⟨e, he, hmin⟩ := WellFounded.has_min wellFounded_lt {m | 1 ≤ m ∧ qn q m = 0} h
    exact ⟨e, .inr ⟨he.1, he.2, fun m h1 h2 h3 => hmin m ⟨h1, h3⟩ h2⟩⟩
  · push Not at h
    exact ⟨0, .inl ⟨rfl, h⟩⟩

theorem IsQChar.ne_one [Nontrivial K] {e : ℕ} (h : IsQChar q e) : e ≠ 1 := by
  rintro rfl
  rcases h with h | h
  · exact absurd h.1 (by decide)
  · exact one_ne_zero (α := K) (by simpa [qn] using h.2.1)

/-- **The restricted partitions are the component of the empty partition.** -/
theorem restricted_iff_reach [Nontrivial K] {e : ℕ} (he : IsQChar q e)
    (p : Nat.Partition (n + 1)) :
    Restricted q p ↔ Rows.Reach e Rows.empty (Rows.ofDiagram (shape p).1) := by
  rw [Rows.reach_iff he.ne_one, Rows.restricted_ofDiagram_iff]
  rcases he with ⟨rfl, h⟩ | ⟨h1, h2, h3⟩
  · exact iff_of_true (restricted_of_forall p h) (.inl rfl)
  · rw [restricted_iff p h1 h2 h3, or_iff_right (by omega)]

/-- **The simple modules of `H_{n+1}(q)` are labelled by the partitions of `n + 1` in the component
of the empty partition**, at any unit `q` of a field. -/
theorem simple_classification_crystal [Invertible q] (hK : IsField K) {e : ℕ}
    (he : IsQChar q e) :
    (∀ p : Nat.Partition (n + 1), Rows.Reach e Rows.empty (Rows.ofDiagram (shape p).1) →
      IsSimpleModule (QOU.Hecke.IwahoriHecke K q n) (simpleHead K q p)) ∧
    (∀ p r : Nat.Partition (n + 1), Rows.Reach e Rows.empty (Rows.ofDiagram (shape p).1) →
      Rows.Reach e Rows.empty (Rows.ofDiagram (shape r).1) →
      Nonempty (simpleHead K q p ≃ₗ[QOU.Hecke.IwahoriHecke K q n] simpleHead K q r) → p = r) ∧
    (∀ (L : Type*) [AddCommGroup L] [Module (QOU.Hecke.IwahoriHecke K q n) L],
      IsSimpleModule (QOU.Hecke.IwahoriHecke K q n) L →
      ∃ p : Nat.Partition (n + 1), Rows.Reach e Rows.empty (Rows.ofDiagram (shape p).1) ∧
        Nonempty (simpleHead K q p ≃ₗ[QOU.Hecke.IwahoriHecke K q n] L)) := by
  haveI : Nontrivial K := hK.nontrivial
  simp only [← restricted_iff_reach he]
  exact simple_classification hK

end QOU.BraidKnot.MurphyRestricted
