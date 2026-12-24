import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.GroupTheory.Perm.Cycle.Type
import QOU.StandardModel.EmExponentTraceForm
import Mathlib.Tactic

/-!
# Four electroweak rules restated with strands and braidings

Companion to `BraidedCarrierSelection` (carriers are powers of the full twist
`β ≫ β` on two strands, framing `f`, closure `T(2, 2f)`).

1. **Sector / spin involution as the mirror.** Reversing the braiding sends the
   full twist to its inverse (`fullTwist_mirror_inv`), so framing `f` goes to
   `-f`. On the Hecke channels the twist eigenvalue `q^{2f}` goes to `q^{-2f}`,
   and no carrier with `f ≠ 0` is fixed (`mirror_fixes_no_carrier`). So the
   sector of a carrier is **not** read off the carrier: a bar-even (`A₊`)
   carrier must be the symmetrised pair `t^f + t^{-f}`, and which of `f = 2, 3, 4`
   is symmetrised is still a choice. Scope (b) for "the braided structure alone
   selects the singlet", with the invariant `q^{4f} ≠ 1`.
2. **EM exponent.** The Cartan part of the double braiding acts on a pair of
   weights by `q^{2(x, y)}`. Its exponent splits along the charge line
   (`monodromy_split`), and the charge-line piece is the factor
   `q^{2a Q₁Q₂}` with `a = 1/(Q, Q)`, as ruled.
3. **Two-component rule (N12).** The full twist is a pure braid: its permutation
   is the identity (`fullTwist_perm_pure`). So every carrier closes to two
   components and every odd power of `σ` closes to a knot
   (`odd_power_connected`). N12's two-component rule is automatic for
   full-twist powers, not an extra condition.
4. **W/Z mass ordering.** For `1 < q` the twist eigenvalue `q^{2f}` increases
   strictly with framing (`twist_eigenvalue_strictMono`). If the mass is an
   increasing function of the twist eigenvalue, and the charged boson is the
   lighter one (Weinberg mixing), the charged slot is framing `2`
   (`charged_framing_forced`).

No `sorry`.
-/

namespace QOU.StandardModel.BraidedRestatements

open CategoryTheory MonoidalCategory

/-! ## 1. Mirror -/

section Mirror

variable {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C]

/-- The full twist on two strands of `X`. -/
def fullTwist (X : C) : X ⊗ X ⟶ X ⊗ X := (β_ X X).hom ≫ (β_ X X).hom

/-- The full twist of the reversed (mirror) braiding. -/
def mirrorTwist (X : C) : X ⊗ X ⟶ X ⊗ X := (β_ X X).inv ≫ (β_ X X).inv

/-- **Mirror inverts the full twist**, so framing `f` goes to `-f`. -/
theorem fullTwist_mirror_inv (X : C) :
    fullTwist X ≫ mirrorTwist X = 𝟙 _ ∧ mirrorTwist X ≫ fullTwist X = 𝟙 _ := by
  unfold fullTwist mirrorTwist
  constructor <;> simp

end Mirror

/-- **The mirror fixes no nontrivial carrier.** If `q` has infinite order, the
    twist eigenvalue `q^{2f}` equals its mirror `q^{-2f}` only for `f = 0`. -/
theorem mirror_fixes_no_carrier {G : Type*} [CommGroup G] {q : G}
    (hq : ∀ n : ℕ, 0 < n → q ^ n ≠ 1) {f : ℤ}
    (h : q ^ (2 * f) = q ^ (-(2 * f))) : f = 0 := by
  have h4 : q ^ (4 * f) = 1 := by
    have : q ^ (2 * f) * q ^ (2 * f) = 1 := by
      calc q ^ (2 * f) * q ^ (2 * f) = q ^ (2 * f) * q ^ (-(2 * f)) := by rw [← h]
        _ = 1 := by rw [← zpow_add]; simp
    rw [← zpow_add] at this; rw [show 4 * f = 2 * f + 2 * f by ring]; exact this
  by_contra hf
  have hpos : 0 < (4 * f).natAbs := by omega
  apply hq _ hpos
  rcases Int.natAbs_eq (4 * f) with he | he
  · rw [← zpow_natCast, ← he]; exact h4
  · have : q ^ (-(4 * f)) = 1 := by rw [zpow_neg, h4, inv_one]
    rw [← zpow_natCast, show ((4 * f).natAbs : ℤ) = -(4 * f) by omega]; exact this

/-! ## 2. EM exponent from the double braiding -/

open QOU.StandardModel.EmExponentTraceForm in
/-- **Monodromy split.** The Cartan exponent `2(x, y)` of the double braiding,
    scaled by `(Q, Q)²`, is the charge-line piece `2(Q,Q)(x,Q)(y,Q)` plus the
    orthogonal piece. Written multiplicatively in any commutative group. -/
theorem monodromy_split {n : ℕ} {G : Type*} [CommGroup G] (q : G)
    (Q x y : Fin n → ℤ) :
    q ^ (2 * (form Q Q ^ 2 * form x y)) =
      q ^ (2 * (form Q Q * form x Q * form y Q)) *
        q ^ (2 * form (perp Q x) (perp Q y)) := by
  rw [projection_identity, ← zpow_add]; ring_nf

/-! ## 3. Pure full twist -/

/-- **The full twist is a pure braid**: its strand permutation is trivial, for
    every framing. -/
theorem fullTwist_perm_pure (f : ℕ) :
    (Equiv.swap (0 : Fin 2) 1) ^ (2 * f) = 1 := by
  rw [pow_mul, sq, Equiv.swap_mul_self, one_pow]

/-- So every carrier closes to two components (both strands are fixed). -/
theorem carrier_two_components (f : ℕ) (i : Fin 2) :
    ((Equiv.swap (0 : Fin 2) 1) ^ (2 * f)) i = i := by
  rw [fullTwist_perm_pure]; rfl

/-- An odd power of `σ` on two strands swaps them: its closure is a knot. -/
theorem odd_power_connected (f : ℕ) :
    (Equiv.swap (0 : Fin 2) 1) ^ (2 * f + 1) = Equiv.swap 0 1 := by
  rw [pow_succ, fullTwist_perm_pure, one_mul]

/-! ## 4. Mass ordering by twist eigenvalue -/

/-- For `1 < q` the twist eigenvalue increases strictly with framing. -/
theorem twist_eigenvalue_strictMono {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {q : R} (hq : 1 < q) {a b : ℕ} (hab : a < b) :
    q ^ (2 * a) < q ^ (2 * b) :=
  pow_lt_pow_right₀ hq (by omega)

/-- **Charged slot from the twist order.** Let the mass be a strictly increasing
    function of the twist eigenvalue, and let the charged boson be lighter than
    the neutral one. If exactly one of framings `2, 3` is charged, it is `2`. -/
theorem charged_framing_forced {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {q : R} (hq : 1 < q) (mass : R → R)
    (hmono : StrictMono mass) (c n : ℕ) (hslots : (c = 2 ∧ n = 3) ∨ (c = 3 ∧ n = 2))
    (hlighter : mass (q ^ (2 * c)) < mass (q ^ (2 * n))) : c = 2 ∧ n = 3 := by
  rcases hslots with h | ⟨rfl, rfl⟩
  · exact h
  · have : mass (q ^ (2 * 2)) < mass (q ^ (2 * 3)) :=
      hmono (twist_eigenvalue_strictMono hq (by norm_num))
    exact absurd (lt_trans hlighter this) (lt_irrefl _)

end QOU.StandardModel.BraidedRestatements
