import QOU.BringsSurface.BringCone
import QOU.BringsSurface.BringConeSplit

/-!
# The Reeb quaternionic twist, as one statement

`lem:bring-cone-reeb-quaternionic-twist` asserts, on the quaternionic model of the
cone, the three brackets `[M_i, M_j] = 2 M_k` and cyclic, and, on the split
quaternions, the same three brackets with one sign flipped, the two being distinct.
`BringCone.lean` and `BringConeSplit.lean` prove the pieces; this file bundles them so
that the block's `lean.ref` names the whole statement.

Pure algebra over a generic `CommRing`; distinctness needs `CharZero` (it uses
`4 ≠ 0`). No archimedean input.
-/

namespace QOU.Tetraplectic

variable {R : Type*} [CommRing R]

/-- **The compact triad.** On `BringCone R = Quaternion R`, right multiplication by the
imaginary units satisfies `[M_i, M_j] = 2 M_k`, `[M_j, M_k] = 2 M_i`,
`[M_k, M_i] = 2 M_j`, with `[M_x, M_y] := M_y ∘ M_x − M_x ∘ M_y`. -/
theorem reeb_twist_compact_triad :
    (∀ p : BringCone R, reebM_j (reebM_i p) - reebM_i (reebM_j p) = (2 : R) • reebM_k p)
    ∧ (∀ p : BringCone R, reebM_k (reebM_j p) - reebM_j (reebM_k p) = (2 : R) • reebM_i p)
    ∧ (∀ p : BringCone R, reebM_i (reebM_k p) - reebM_k (reebM_i p) = (2 : R) • reebM_j p) :=
  ⟨reeb_twist_ij, reeb_twist_jk, reeb_twist_ki⟩

/-- **The lemma in full.** The compact triad; the split triad, `[M_i, M_j] = 2 M_k`,
`[M_j, M_k] = −2 M_i`, `[M_k, M_i] = 2 M_j`; and, in characteristic zero, the split
`[M_j, M_k]` differs from the compact one (already at `p = 1`). -/
theorem reeb_twist_compact_and_split [CharZero R] :
    ((∀ p : BringCone R, reebM_j (reebM_i p) - reebM_i (reebM_j p) = (2 : R) • reebM_k p)
      ∧ (∀ p : BringCone R, reebM_k (reebM_j p) - reebM_j (reebM_k p) = (2 : R) • reebM_i p)
      ∧ (∀ p : BringCone R, reebM_i (reebM_k p) - reebM_k (reebM_i p) = (2 : R) • reebM_j p))
    ∧ ((∀ p : Split.SplitBringCone R, Split.M_j (Split.M_i p) - Split.M_i (Split.M_j p)
          = (2 : R) • Split.M_k p)
      ∧ (∀ p : Split.SplitBringCone R, Split.M_k (Split.M_j p) - Split.M_j (Split.M_k p)
          = -((2 : R) • Split.M_i p))
      ∧ (∀ p : Split.SplitBringCone R, Split.M_i (Split.M_k p) - Split.M_k (Split.M_i p)
          = (2 : R) • Split.M_j p))
    ∧ Split.M_k (Split.M_j (1 : Split.SplitBringCone R)) - Split.M_j (Split.M_k 1)
        ≠ (2 : R) • Split.M_i 1 :=
  ⟨reeb_twist_compact_triad, ⟨Split.twist_ij, Split.twist_jk, Split.twist_ki⟩,
    Split.split_ne_compact⟩

end QOU.Tetraplectic
