import QOU.EightfoldWay.TorusGenusIndexReading
import QOU.BraidsAndKnots.GenBraid.TorusKnotTypes

/-!
# The torus knots of a given genus and the indices `9` and `3`

`T(p, q)` is the closure in `ℝ³` of the braid `(σ_0 ⋯ σ_{p-2})^q` (`torusType p q`), and the genus is the least genus of a Seifert
surface. `TorusGenusIndexReading` works with the number `(p - 1)(q - 1)/2`; here the statements are about the knots.

* `genus_one_iff`: the trefoil is the only torus knot of genus `1`.
* `two_strand_unique_iff`: `T(2, 2g + 1)` is the only torus knot of genus `g` exactly when `2 g` is not a product `a b` with
  `2 ≤ a < b` and `a + 1`, `b + 1` coprime.
* `torus_genus_index_every_item`: all the statements of the remark.

*Proof.* By the genus formula `2 g = (p - 1)(q - 1)`, a torus knot of genus `g` is a factorisation of `2 g`. The factor `1` gives
`T(2, 2g + 1)`. By the classification of torus knots, any other factorisation gives a different knot. ∎
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.TorusGenusIndexKnots

open QOU.MathlibExt.PL QOU.MathlibExt.PL.GeomBraid QOU.EightfoldWay.ParabolicPairFamily QOU.EightfoldWay.TorusGenusIndexReading
open QOU.StandardModel.AlphaEmParabolicCosetDim (qIntU)

/-- `T(2, r)` has genus `g` exactly when `r = 2 g + 1`. -/
theorem genus_two_strand_iff {r : ℕ} (hr : 1 ≤ r) (h : Nat.Coprime 2 r) (g : ℕ) :
    LinkClass.genus (torusType 2 r) = g ↔ r = 2 * g + 1 := by
  have := two_mul_genus_torusType (p := 2) (by norm_num) hr h
  omega

theorem coprime_two_odd (g : ℕ) : Nat.Coprime 2 (2 * g + 1) := by simp

/-- **When the 2-strand knot is the only torus knot of its genus.** -/
theorem two_strand_unique_iff {g : ℕ} (hg : 1 ≤ g) :
    (∀ p q : ℕ, 1 ≤ p → 1 ≤ q → p.Coprime q → LinkClass.genus (torusType p q) = g →
      torusType p q = torusType 2 (2 * g + 1)) ↔
      ¬ ∃ a b : ℕ, 2 ≤ a ∧ a < b ∧ (a + 1).Coprime (b + 1) ∧ a * b = 2 * g := by
  constructor
  · rintro H ⟨a, b, ha, hab, hc, e⟩
    have h2 := two_mul_genus_torusType (p := a + 1) (q := b + 1) (by omega) (by omega) hc
    rw [Nat.add_sub_cancel, Nat.add_sub_cancel, e] at h2
    have h3 := H (a + 1) (b + 1) (by omega) (by omega) hc (by omega)
    have := (torusType_eq_iff (by omega) (by omega) hc le_rfl (by omega) (coprime_two_odd g)).1 h3
    omega
  · intro H p q hp hq hc e
    have h2 := two_mul_genus_torusType hp hq hc
    rw [e] at h2
    obtain ⟨a, rfl⟩ := Nat.exists_eq_add_of_le' hp
    obtain ⟨b, rfl⟩ := Nat.exists_eq_add_of_le' hq
    rw [Nat.add_sub_cancel, Nat.add_sub_cancel] at h2
    have ha : a ≠ 0 := by rintro rfl; omega
    have hb : b ≠ 0 := by rintro rfl; omega
    by_cases a1 : a = 1
    · subst a1
      rw [show b + 1 = 2 * g + 1 by omega]
    by_cases b1 : b = 1
    · subst b1
      rw [show a + 1 = 2 * g + 1 by omega]
      exact torusType_symm (by omega) (by omega)
    exfalso
    rcases lt_trichotomy a b with l | rfl | l
    · exact H ⟨a, b, by omega, l, hc, h2.symm⟩
    · rw [Nat.coprime_self] at hc; omega
    · exact H ⟨b, a, by omega, l, hc.symm, by rw [mul_comm]; exact h2.symm⟩

/-- **Genus `1`:** the trefoil is the only torus knot. -/
theorem genus_one_iff {p q : ℕ} (hp : 1 ≤ p) (hq : 1 ≤ q) (h : p.Coprime q) :
    LinkClass.genus (torusType p q) = 1 ↔ torusType p q = torusType 2 3 := by
  refine ⟨fun e => (two_strand_unique_iff le_rfl).2 ?_ p q hp hq h e, fun e => ?_⟩
  · rintro ⟨a, b, ha, hab, -, e⟩
    nlinarith
  · rw [e, genus_two_strand_iff (by norm_num) (by norm_num)]

/-- **The remark on the genus of the index knots.** `T(p, q)` is the closure of `(σ_0 ⋯ σ_{p-2})^q` in `ℝ³` and `g` its
Seifert genus.

1. For coprime `p, q ≥ 1`: `2 g = (p - 1)(q - 1)`.
2. `T(p, q)` has genus `4` exactly when it is `T(2, 9)` or `T(3, 5)`, and these two are different knots.
3. `T(p, q)` has genus `1` exactly when it is the trefoil `T(2, 3)`.
4. For odd `r ≥ 1`, `T(2, r)` has genus `g` exactly when `r = 2 g + 1`.
5. For `g ≥ 1`, `T(2, 2 g + 1)` is the only torus knot of genus `g` exactly when `2 g` is not a product `a b` with `2 ≤ a < b` and
   `a + 1`, `b + 1` coprime. For `g = 4` it is not the only one.
6. Put `N(g) = 2 g + 1`. Then `N(4) = 9` and `N(1) = 3`, and over a commutative ring with a unit `q`, `P_{N(4)} = [9]_q [10]_q` and
   `P_{N(1)} = [3]_q [4]_q`. -/
theorem torus_genus_index_every_item :
    (∀ p q : ℕ, 1 ≤ p → 1 ≤ q → p.Coprime q → 2 * LinkClass.genus (torusType p q) = (p - 1) * (q - 1)) ∧
    ((∀ p q : ℕ, 1 ≤ p → 1 ≤ q → p.Coprime q →
      (LinkClass.genus (torusType p q) = 4 ↔ torusType p q = torusType 2 9 ∨ torusType p q = torusType 3 5)) ∧
      torusType 2 9 ≠ torusType 3 5) ∧
    (∀ p q : ℕ, 1 ≤ p → 1 ≤ q → p.Coprime q → (LinkClass.genus (torusType p q) = 1 ↔ torusType p q = torusType 2 3)) ∧
    (∀ r g : ℕ, 1 ≤ r → Nat.Coprime 2 r → (LinkClass.genus (torusType 2 r) = g ↔ r = 2 * g + 1)) ∧
    ((∀ g : ℕ, 1 ≤ g → ((∀ p q : ℕ, 1 ≤ p → 1 ≤ q → p.Coprime q → LinkClass.genus (torusType p q) = g →
        torusType p q = torusType 2 (2 * g + 1)) ↔ ¬ ∃ a b : ℕ, 2 ≤ a ∧ a < b ∧ (a + 1).Coprime (b + 1) ∧ a * b = 2 * g)) ∧
      LinkClass.genus (torusType 2 9) = 4 ∧ LinkClass.genus (torusType 3 5) = 4) ∧
    genusIndex 4 = 9 ∧ genusIndex 1 = 3 ∧
    ∀ (R : Type*) [CommRing R] (q : Rˣ), pairProduct q (genusIndex 4) = qIntU q 9 * qIntU q 10 ∧
      pairProduct q (genusIndex 1) = qIntU q 3 * qIntU q 4 := by
  have g35 := two_mul_genus_torusType (p := 3) (q := 5) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨fun p q => two_mul_genus_torusType, ⟨torus_genus_four_every_item.1, torus_genus_four_every_item.2.1⟩,
    fun p q => genus_one_iff, fun r g hr h => genus_two_strand_iff hr h g, ⟨fun g => two_strand_unique_iff,
    (genus_two_strand_iff (by norm_num) (by norm_num) 4).2 rfl, by omega⟩, rfl, rfl,
    fun R _ q => (genusIndex_reading q).2.2⟩

end QOU.EightfoldWay.TorusGenusIndexKnots
