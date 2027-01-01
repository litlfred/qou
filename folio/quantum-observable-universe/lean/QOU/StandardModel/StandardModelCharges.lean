import QOU.StandardModel.StrandGrid
import Mathlib.Tactic.Ring
import Mathlib.Tactic.TFAE
import Mathlib.Tactic.FinCases
import Mathlib.Algebra.BigOperators.Fin

/-!
# What fixes the charges of one generation, and which half feels the weak force

A strand of `W` carries the charge `a` and a strand of `V` the charge `b`, so the position `(i, j)` has
charge `i a + j b`. Three `W` and two `V` together carry `3 a + 2 b`.

* `anomalies`: each anomaly sum of the sixteen states is a multiple of `3 a + 2 b`, over every ring.
* `antiparticles_iff`: the other half of the grid contains the antiparticle of every matter state exactly
  when `3 a + 2 b = 0`.
* `one_higgs_iff`: one doublet and its dual give all four mass pairs exactly when `3 a + 2 b = 0`.
* `charges_of_neutral`: then `(a, b) = k (-2, 3)`.
* `charges_fixed`: these conditions are equivalent.
* `handedness`: every matter position has a partner in a mass pair, and in each pair exactly one of the
  two is a weak doublet. The only matter state that is its own antiparticle is the one at `(0, 0)`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.StrandGrid

section Ring

variable {R : Type*} [CommRing R]

/-- The charge of a position. -/
def charge (a b : R) (p : Position) : R := (p.1.val : R) * a + (p.2.val : R) * b

set_option maxRecDepth 4000 in
/-- **Every anomaly sum is a multiple of the charge of three `W` and two `V`**: the gravitational one, the
cubic one, the one with two gluons (levels `1` and `2` of `W`) and the one with two weak carriers
(level `1` of `V`). -/
theorem anomalies (a b : R) :
    (∑ p : Position, if Matter p then (size p : R) * charge a b p else 0) = 8 * (3 * a + 2 * b) ∧
    (∑ p : Position, if Matter p then (size p : R) * charge a b p ^ 3 else 0)
      = (3 * a + 2 * b) * (4 * (9 * a ^ 2 + 6 * a * b + 5 * b ^ 2)) ∧
    (∑ p : Position, if Matter p ∧ (p.1 = 1 ∨ p.1 = 2) then
      (Nat.choose 2 p.2.val : R) * charge a b p else 0) = 2 * (3 * a + 2 * b) ∧
    (∑ p : Position, if Matter p ∧ p.2 = 1 then
      (Nat.choose 3 p.1.val : R) * charge a b p else 0) = 2 * (3 * a + 2 * b) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
    simp [Fintype.sum_prod_type, Fin.sum_univ_succ, Matter, size, charge, Nat.choose] <;>
    ring

end Ring

/-- What a position is as an object: its colour part and its weak part up to the two determinants, and its
charge. Levels `0` and `3` of `W` are both the vacuum, and so are levels `0` and `2` of `V`. -/
def kind (a b : ℤ) (p : Position) : ℕ × ℕ × ℤ := (p.1.val % 3, p.2.val % 2, charge a b p)

/-- The dual object. -/
def dualKind (a b : ℤ) (p : Position) : ℕ × ℕ × ℤ :=
  ((3 - p.1.val) % 3, (2 - p.2.val) % 2, - charge a b p)

/-- **The other half is the antimatter exactly when three `W` and two `V` are neutral together.** -/
theorem antiparticles_iff (a b : ℤ) :
    (∀ p, Matter p → ∃ p', ¬ Matter p' ∧ kind a b p' = dualKind a b p) ↔ 3 * a + 2 * b = 0 := by
  constructor
  · intro h
    obtain ⟨⟨i, j⟩, m, e⟩ := h (0, 0) (by decide)
    obtain ⟨⟨i', j'⟩, m', e'⟩ := h (0, 2) (by decide)
    fin_cases i <;> fin_cases j <;> simp [kind, dualKind, charge, Matter] at e m <;>
    fin_cases i' <;> fin_cases j' <;> simp [kind, dualKind, charge, Matter] at e' m' <;> omega
  · rintro h ⟨i, j⟩ m
    refine ⟨(i.rev, j.rev), ((antimatter (i, j)).1.1 m), ?_⟩
    fin_cases i <;> fin_cases j <;> simp [kind, dualKind, charge, Fin.rev] <;> omega

/-- **One Higgs doublet.** When `V` carries charge, one charge `h` and its opposite cover all four mass pairs exactly
when three `W` and two `V` are neutral together. -/
theorem one_higgs_iff (a b : ℤ) (hb : b ≠ 0) :
    (∃ h : ℤ, ∀ p p' : Position, Matter p → Matter p' → ColourFree p p' → Doublet p p' →
      charge a b p + charge a b p' = h ∨ charge a b p + charge a b p' = -h) ↔ 3 * a + 2 * b = 0 := by
  constructor
  · rintro ⟨h, H⟩
    have h1 := H (3, 1) (0, 0) (by decide) (by decide) (by decide) (by decide)
    have h2 := H (3, 1) (0, 2) (by decide) (by decide) (by decide) (by decide)
    simp [charge] at h1 h2
    omega
  · intro h
    refine ⟨3 * a + b, ?_⟩
    rintro ⟨i, j⟩ ⟨i', j'⟩ m m' c d
    fin_cases i <;> fin_cases j <;> first | (exfalso; revert m; decide) | skip
    all_goals
      fin_cases i' <;> fin_cases j' <;>
        first | (exfalso; revert m' c d; decide) | (simp [charge]; done) | (simp [charge]; omega)

/-- The charges are the hypercharges up to one whole number: `-1/3` and `1/2` in units of `1/6`. -/
theorem charges_of_neutral {a b : ℤ} (h : 3 * a + 2 * b = 0) : ∃ k : ℤ, a = -2 * k ∧ b = 3 * k :=
  ⟨a + b, by omega, by omega⟩

/-- **What fixes the charges.** The other half is the antimatter, three `W` and two `V` are neutral together, the
charges of the sixteen states add up to zero, and the charges are `k (-2, 3)`: these four are equivalent. If `V`
carries charge, one Higgs doublet is enough exactly then. -/
theorem charges_fixed (a b : ℤ) :
    List.TFAE [∀ p, Matter p → ∃ p', ¬ Matter p' ∧ kind a b p' = dualKind a b p,
      3 * a + 2 * b = 0,
      (∑ p : Position, if Matter p then (size p : ℤ) * charge a b p else 0) = 0,
      ∃ k : ℤ, a = -2 * k ∧ b = 3 * k] ∧
    (b ≠ 0 → ((∃ h : ℤ, ∀ p p' : Position, Matter p → Matter p' → ColourFree p p' → Doublet p p' →
      charge a b p + charge a b p' = h ∨ charge a b p + charge a b p' = -h) ↔ 3 * a + 2 * b = 0)) := by
  refine ⟨?_, one_higgs_iff a b⟩
  tfae_have 1 ↔ 2 := antiparticles_iff a b
  tfae_have 2 ↔ 3 := by rw [(anomalies a b).1]; omega
  tfae_have 2 → 4 := charges_of_neutral
  tfae_have 4 → 2 := by rintro ⟨k, rfl, rfl⟩; ring
  tfae_finish

/-- **Left and right.** Every matter position has a partner with which it forms a mass pair, and in every
mass pair exactly one of the two is a weak doublet. If the charges are not zero, the only matter state whose
antiparticle is a matter state is the neutral one at `(0, 0)`. -/
theorem handedness :
    (∀ p : Position, Matter p → ∃ p', Matter p' ∧ ColourFree p p' ∧ Doublet p p') ∧
    (∀ p p' : Position, Matter p → Matter p' → ColourFree p p' → Doublet p p' →
      ((p.2 = 1 ∧ p'.2 ≠ 1) ∨ (p.2 ≠ 1 ∧ p'.2 = 1))) ∧
    (∀ k : ℤ, k ≠ 0 → ∀ p p' : Position, Matter p → Matter p' →
      (kind (-2 * k) (3 * k) p' = dualKind (-2 * k) (3 * k) p ↔ p = (0, 0) ∧ p' = (0, 0))) := by
  refine ⟨by decide, by decide, ?_⟩
  rintro k hk ⟨i, j⟩ ⟨i', j'⟩ m m'
  fin_cases i <;> fin_cases j <;> first | (exfalso; revert m; decide) | skip
  all_goals
    fin_cases i' <;> fin_cases j' <;>
      first | (exfalso; revert m'; decide) | (simp [kind, dualKind, charge]; try omega)

end QOU.StandardModel.StrandGrid
