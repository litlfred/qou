import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Group.Basic
import Mathlib.Tactic.Group
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The crossing of a nuclear bond is not fixed by its mirror-symmetric data (bean qou-6ldx)

Two nucleons cross by `T`, with isospin crossing by `q` and spin by the inverse. On the pair of spin 1 and isospin 0 (the deuteron kind) `T` is
`-p ^ 2`, on the pair of spin 0 and isospin 1 (two neutrons) it is `-q ^ 2`, and on the two other kinds it is `1`. Here `p = q⁻¹`.

* `difference`: for a bond `a + b T + c T⁻¹` the two kinds differ by `(b - c) (q ^ 2 - p ^ 2)`.
* `equal_iff`: so for `q > 1` they are equal exactly when both crossings count alike.
* `mirror`: exchanging `b` and `c` exchanges the two kinds.
* `core_mirror`: in the braid group on three strands the mirror image of `(σ₀ σ₁⁻¹)³` is conjugate to it, so the word of a nucleon
  does not single out a direction.
* `undecided`: a rule that treats a state and its mirror image alike cannot prefer one of them strictly.
-/

namespace QOU.Nuclear.BondCrossingFree

section Values

variable {R : Type*} [CommRing R]

/-- The value of `a + b T + c T⁻¹` on the deuteron kind. -/
def deuteron (q p a b c : R) : R := a + b * (-p ^ 2) + c * (-q ^ 2)

/-- The value on two neutrons. -/
def neutrons (q p a b c : R) : R := a + b * (-q ^ 2) + c * (-p ^ 2)

/-- `-p ^ 2` and `-q ^ 2` are inverse to each other. -/
theorem values_inverse {q p : R} (h : q * p = 1) : (-p ^ 2) * (-q ^ 2) = 1 := by
  linear_combination (q * p + 1) * h

theorem difference (q p a b c : R) :
    deuteron q p a b c - neutrons q p a b c = (b - c) * (q ^ 2 - p ^ 2) := by
  unfold deuteron neutrons; ring

/-- **The mirror image exchanges the two kinds.** -/
theorem mirror (q p a b c : R) : deuteron q p a c b = neutrons q p a b c := by
  unfold deuteron neutrons; ring

/-- **The two kinds are equal exactly when both crossings count alike.** -/
theorem equal_iff [LinearOrder R] [IsStrictOrderedRing R] {q p : R} (h : q * p = 1) (hq : 1 < q) (a b c : R) :
    deuteron q p a b c = neutrons q p a b c ↔ b = c := by
  have hp : p < 1 := by
    by_contra hn
    have := mul_lt_mul_of_pos_right hq (lt_of_lt_of_le one_pos (not_lt.mp hn))
    rw [h, one_mul] at this
    exact hn this
  have hp0 : 0 < p := pos_of_mul_pos_right (by rw [h]; exact one_pos) (one_pos.trans hq).le
  have hne : q ^ 2 - p ^ 2 ≠ 0 :=
    (sub_pos.mpr (pow_lt_pow_left₀ (hp.trans hq) hp0.le two_ne_zero)).ne'
  constructor
  · intro e
    have := difference q p a b c
    rw [e, sub_self, eq_comm] at this
    exact sub_eq_zero.mp ((mul_eq_zero.mp this).resolve_right hne)
  · rintro rfl; unfold deuteron neutrons; ring

end Values

/-- **The word of a nucleon is conjugate to its mirror image**, from the braid relation alone. -/
theorem core_mirror {G : Type*} [Group G] {a b : G} (h : a * b * a = b * a * b) :
    ∃ g : G, g * (a * b⁻¹) ^ 3 * g⁻¹ = (a⁻¹ * b) ^ 3 := by
  have ha : (a * b * a) * a = b * (a * b * a) := by
    calc a * b * a * a = b * a * b * a := by rw [h]
      _ = b * (a * b * a) := by group
  have hb : (a * b * a) * b = a * (a * b * a) := by
    calc a * b * a * b = a * (b * a * b) := by group
      _ = a * (a * b * a) := by rw [← h]
  have ha' : (a * b * a) * a * (a * b * a)⁻¹ = b := by rw [ha]; group
  have hb' : (a * b * a) * b * (a * b * a)⁻¹ = a := by rw [hb]; group
  refine ⟨a⁻¹ * (a * b * a), ?_⟩
  have key : (a * b * a) * (a * b⁻¹) ^ 3 * (a * b * a)⁻¹ = (b * a⁻¹) ^ 3 := by
    have e : (a * b * a) * (a * b⁻¹) * (a * b * a)⁻¹ = b * a⁻¹ := by
      calc _ = ((a * b * a) * a * (a * b * a)⁻¹) * ((a * b * a) * b * (a * b * a)⁻¹)⁻¹ := by group
        _ = _ := by rw [ha', hb']
    rw [← e]; simp only [pow_succ, pow_zero, one_mul]; group
  calc _ = a⁻¹ * ((a * b * a) * (a * b⁻¹) ^ 3 * (a * b * a)⁻¹) * a := by group
    _ = _ := by rw [key]; simp only [pow_succ, pow_zero, one_mul]; group

/-- **A rule that is blind to the mirror image decides nothing**: if `m` carries allowed states to allowed states and keeps the cost, no
state is strictly cheaper than its image. -/
theorem undecided {S C : Type*} [Preorder C] (m : S → S) (cost : S → C) (hc : ∀ s, cost (m s) = cost s) (s : S) :
    ¬ cost s < cost (m s) ∧ ¬ cost (m s) < cost s := by
  rw [hc]; exact ⟨lt_irrefl _, lt_irrefl _⟩

end QOU.Nuclear.BondCrossingFree
