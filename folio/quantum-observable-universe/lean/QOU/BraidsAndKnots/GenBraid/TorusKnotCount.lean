import QOU.BraidsAndKnots.GenBraid.TorusKnotTypes
import Mathlib.Data.Set.Card
import Mathlib.Tactic.IntervalCases

/-!
# The number of torus knots of genus at most `N`

`torusTypes N` is the set of the torus knots `T(p, q)` in `ℝ³` with `p, q` coprime and `(p - 1)(q - 1) ≤ 2 N`. It is the set of
the torus knots of genus at most `N` (`mem_torusTypes_iff`).

* `torusTypes_eq`: its elements are the unknot and the knots `T(m, n)` with `(m, n)` in the finite list `pairs N`.
* `ncard_torusTypes`: these knots are different, so their number is one more than the length of the list.
* `torus_knots_genus_le_four`: for `N = 4` there are seven: the unknot, `T(2,3)`, `T(2,5)`, `T(2,7)`, `T(2,9)`, `T(3,4)`, `T(3,5)`.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL.GeomBraid

open QOU.LinkCarrier (pos torusWord)

/-- The pairs `2 ≤ m < n`, coprime, with `(m - 1)(n - 1) ≤ 2 N`. -/
def pairs (N : ℕ) : Finset (ℕ × ℕ) :=
  (Finset.range (2 * N + 2) ×ˢ Finset.range (2 * N + 2)).filter fun x =>
    2 ≤ x.1 ∧ x.1 < x.2 ∧ x.1.Coprime x.2 ∧ (x.1 - 1) * (x.2 - 1) ≤ 2 * N

/-- The bound on the product bounds both numbers. -/
theorem mem_pairs {N m n : ℕ} : (m, n) ∈ pairs N ↔ 2 ≤ m ∧ m < n ∧ m.Coprime n ∧ (m - 1) * (n - 1) ≤ 2 * N := by
  rw [pairs, Finset.mem_filter, and_iff_right_iff_imp]
  rintro ⟨h1, h2, -, h4⟩
  dsimp only at h1 h2 h4
  have h5 : 1 * (n - 1) ≤ (m - 1) * (n - 1) := Nat.mul_le_mul_right _ (by omega)
  rw [Finset.mem_product, Finset.mem_range, Finset.mem_range]
  constructor <;> dsimp only <;> omega

/-- `T(1, q)` is the unknot. -/
theorem torusType_one (q : ℕ) : torusType 1 q = torusType 1 0 := by
  have h : torusWord 0 q = torusWord 0 0 := by simp [torusWord]
  exact congrArg (fun w => braidLink 0 (QOU.LinkCarrier.wordBraid (pos w))) h

theorem genus_unknot : LinkClass.genus (torusType 1 0) = 0 := by
  have := two_mul_genus_torusType (p := 1) (q := 1) le_rfl le_rfl (by norm_num)
  rw [torusType_one] at this
  omega

/-- **A torus knot has genus zero only if it is the unknot.** -/
theorem torusType_eq_unknot_iff {p q : ℕ} (hp : 1 ≤ p) (h : p.Coprime q) : torusType p q = torusType 1 0 ↔ p = 1 ∨ q = 1 := by
  constructor
  · intro e
    rcases Nat.eq_zero_or_pos q with rfl | hq
    · exact .inl (by simpa using h)
    have g := two_mul_genus_torusType hp hq h
    rw [e, genus_unknot, mul_zero] at g
    rcases Nat.mul_eq_zero.1 g.symm with a | a <;> omega
  · rintro (rfl | rfl)
    · exact torusType_one q
    · rw [torusType_symm hp le_rfl, torusType_one]

/-- `torusTypes N` is the set of the torus knots of genus at most `N`. -/
theorem mem_torusTypes_iff (N : ℕ) (c : LinkClass) :
    c ∈ torusTypes N ↔ (∃ p q : ℕ, 1 ≤ p ∧ p.Coprime q ∧ c = torusType p q) ∧ LinkClass.genus c ≤ N := by
  have key : ∀ {p q : ℕ}, 1 ≤ p → p.Coprime q → (LinkClass.genus (torusType p q) ≤ N ↔ (p - 1) * (q - 1) ≤ 2 * N) := by
    intro p q hp h
    rcases Nat.eq_zero_or_pos q with rfl | hq
    · obtain rfl : p = 1 := by simpa using h
      rw [genus_unknot]; simp
    · have := two_mul_genus_torusType hp hq h
      omega
  constructor
  · rintro ⟨p, q, hp, h, hN, rfl⟩
    exact ⟨⟨p, q, hp, h, rfl⟩, (key hp h).2 hN⟩
  · rintro ⟨⟨p, q, hp, h, rfl⟩, hN⟩
    exact ⟨p, q, hp, h, (key hp h).1 hN, rfl⟩

/-- **The list of the torus knots of genus at most `N`.** -/
theorem torusTypes_eq (N : ℕ) :
    torusTypes N = insert (torusType 1 0) ((fun x : ℕ × ℕ => torusType x.1 x.2) '' (pairs N : Set (ℕ × ℕ))) := by
  ext c
  constructor
  · rintro ⟨p, q, hp, h, hN, rfl⟩
    by_cases h1 : p = 1 ∨ q = 1
    · exact .inl ((torusType_eq_unknot_iff hp h).2 h1)
    have hq : q ≠ 0 := by
      rintro rfl
      exact h1 (.inl (by simpa using h))
    refine .inr ?_
    rcases lt_trichotomy p q with l | rfl | l
    · exact ⟨(p, q), mem_pairs.2 ⟨by omega, l, h, hN⟩, rfl⟩
    · rw [Nat.coprime_self] at h; omega
    · exact ⟨(q, p), mem_pairs.2 ⟨by omega, l, h.symm, by rwa [mul_comm]⟩, torusType_symm (by omega) hp⟩
  · rintro (rfl | ⟨⟨m, n⟩, h, rfl⟩)
    · exact ⟨1, 0, le_rfl, by norm_num, by simp, rfl⟩
    · obtain ⟨h1, -, h3, h4⟩ := mem_pairs.1 h
      exact ⟨m, n, by omega, h3, h4, rfl⟩

/-- **The number of the torus knots of genus at most `N`.** -/
theorem ncard_torusTypes (N : ℕ) : (torusTypes N).Finite ∧ (torusTypes N).ncard = (pairs N).card + 1 := by
  rw [torusTypes_eq]
  have hf := (pairs N).finite_toSet.image fun x : ℕ × ℕ => torusType x.1 x.2
  refine ⟨hf.insert _, ?_⟩
  rw [Set.ncard_insert_of_notMem ?_ hf, Set.ncard_image_of_injOn ?_, Set.ncard_coe_finset]
  · rintro ⟨m, n⟩ h ⟨m', n'⟩ h' e
    obtain ⟨h1, h2, h3, -⟩ := mem_pairs.1 h
    obtain ⟨h1', h2', h3', -⟩ := mem_pairs.1 h'
    have := (torusType_eq_iff h1 (by omega) h3 h1' (by omega) h3').1 e
    exact Prod.ext (by dsimp only; omega) (by dsimp only; omega)
  · rintro ⟨⟨m, n⟩, h, e⟩
    obtain ⟨h1, h2, h3, -⟩ := mem_pairs.1 h
    have := (torusType_eq_unknot_iff (by omega) h3).1 e
    omega

/-- **The torus knots that fit the genus bound of Bring's surface.** Links are links in `ℝ³`.

1. For every `N`, a torus knot `T(p, q)` lies in `torusTypes N` exactly when its genus is at most `N`.
2. For every `N` there are finitely many, one more than the number of coprime pairs `2 ≤ m < n` with `(m - 1)(n - 1) ≤ 2 N`.
3. For coprime `1 < m < n`, `T(m, n)` has genus at most `4` exactly when `(m, n)` is one of `(2,3)`, `(2,5)`, `(2,7)`, `(2,9)`,
   `(3,4)`, `(3,5)`.
4. The torus knots of genus at most `4` are these six and the unknot `T(1, 0)`, and there are seven of them. -/
theorem torus_knots_genus_le_four :
    (∀ (N : ℕ) (c : LinkClass), c ∈ torusTypes N ↔
      (∃ p q : ℕ, 1 ≤ p ∧ p.Coprime q ∧ c = torusType p q) ∧ LinkClass.genus c ≤ N) ∧
    (∀ N : ℕ, (torusTypes N).Finite ∧ (torusTypes N).ncard = (pairs N).card + 1) ∧
    (∀ m n : ℕ, 1 < m → m < n → m.Coprime n → (LinkClass.genus (torusType m n) ≤ 4 ↔
      (m, n) ∈ ({(2, 3), (2, 5), (2, 7), (2, 9), (3, 4), (3, 5)} : Finset (ℕ × ℕ)))) ∧
    torusTypes 4 = {torusType 1 0, torusType 2 3, torusType 2 5, torusType 2 7, torusType 2 9, torusType 3 4, torusType 3 5} ∧
    (torusTypes 4).ncard = 7 := by
  have hp : pairs 4 = {(2, 3), (2, 5), (2, 7), (2, 9), (3, 4), (3, 5)} := by decide
  refine ⟨mem_torusTypes_iff, ncard_torusTypes, fun m n h1 h2 h3 => ?_, ?_, ?_⟩
  · have := two_mul_genus_torusType (by omega) (by omega) h3
    rw [← hp, mem_pairs]
    constructor
    · exact fun h => ⟨h1, h2, h3, by omega⟩
    · rintro ⟨-, -, -, h⟩; omega
  · rw [torusTypes_eq, hp]
    simp only [Finset.coe_insert, Finset.coe_singleton, Set.image_insert_eq, Set.image_singleton]
  · rw [(ncard_torusTypes 4).2, hp]; decide

end QOU.MathlibExt.PL.GeomBraid
