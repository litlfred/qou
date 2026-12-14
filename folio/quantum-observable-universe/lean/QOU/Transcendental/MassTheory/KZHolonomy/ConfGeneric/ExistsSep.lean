import QOU.Transcendental.MassTheory.KZHolonomy.ConfGeneric.TieLApply

/-!
# `ConfGeneric`, step 2 of 9: `exists_sep`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.ConfGeneric` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ConfGeneric.lean`.

Archimedean step: T1 exists_sep
-/

set_option autoImplicit false
namespace KZHolonomy

open Set Complex MeasureTheory Metric

variable {m : ℕ}
/-- Two distinct unordered pairs of distinct indices. -/
def PairPair (m : ℕ) : Type :=
  {q : Fin (m + 1) × Fin (m + 1) × Fin (m + 1) × Fin (m + 1) //
    q.1 ≠ q.2.1 ∧ q.2.2.1 ≠ q.2.2.2 ∧
      ¬ ((q.1 = q.2.2.1 ∧ q.2.1 = q.2.2.2) ∨ (q.1 = q.2.2.2 ∧ q.2.1 = q.2.2.1))}

instance : Finite (PairPair m) := Subtype.finite

/-- At most one unordered pair of points has equal real parts. -/
def Generic (z : Fin (m + 1) → ℂ) : Prop :=
  ∀ q : PairPair m, ¬ (tieL q.1.1 q.1.2.1 z = 0 ∧ tieL q.1.2.2.1 q.1.2.2.2 z = 0)

lemma exists_sep {a b c d : Fin (m + 1)} (hab : a ≠ b) (hcd : c ≠ d)
    (hne : ¬ ((a = c ∧ b = d) ∨ (a = d ∧ b = c))) :
    ∃ e : Fin (m + 1) → ℂ, tieL a b e = 1 ∧ tieL c d e = 0 := by
  by_cases ha : a ≠ c ∧ a ≠ d
  · refine ⟨Pi.single a 1, ?_, ?_⟩
    · simp [tieL_apply, hab.symm]
    · simp [tieL_apply, Ne.symm ha.1, Ne.symm ha.2]
  · by_cases hb : b ≠ c ∧ b ≠ d
    · refine ⟨-Pi.single b 1, ?_, ?_⟩
      · simp [tieL_apply, hab]
      · simp [tieL_apply, Ne.symm hb.1, Ne.symm hb.2]
    · exfalso
      apply hne
      by_cases hac : a = c
      · subst hac
        left; refine ⟨rfl, ?_⟩
        by_contra hbd
        exact hb ⟨fun h => hab h.symm, hbd⟩
      · have had : a = d := by by_contra h; exact ha ⟨hac, h⟩
        subst had
        right; refine ⟨rfl, ?_⟩
        by_contra hbc
        exact hb ⟨hbc, fun h => hab h.symm⟩

end KZHolonomy
