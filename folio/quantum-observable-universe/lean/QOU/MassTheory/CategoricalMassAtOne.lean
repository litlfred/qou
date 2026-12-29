import Mathlib.GroupTheory.GroupAction.Quotient
import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Categorical mass at `q = 1`, and the cut-based energy-to-mass reading of the `n`–`p` cell

Pure combinatorial and `[CommRing K]` / strict-ordered-ring layer (§7c, owner ruling 2026-11-27;
division is `Ring.inverse`, with the divisors assumed units) (`0` `ℝ`/`ℂ` imports, `0 sorry`)
used in `docs/audits/2026-11-22-np-gap-at-q-one-unit-map.md`:

* **Part A:** `FixedColouring`, `Components`, `fixedColouringEquiv`, `card_fixedColouring`,
  `mass_at_one`, `mass_at_one_eq_of_components`, and `[CommRing K]` `framing_factor_at_one`.
* **Part B (algebraic & cut-based over strict ordered commutative rings `K`):** `e0_eq`, `cell_mass_eq_of_cut`,
  `hbar_cut_bounds`, and `cell_energy_ratio_ge_of_cut` for any symbol `L : K` satisfying the
  convexity cut `(q - 1) q⁻¹ ≤ L ≤ q - 1`. The `Real.log q` instantiation lives behind
  `QOU/Transcendental/MassTheory/CategoricalMassAtOneReal.lean`.
* **Part C:** `onesCount`, `zerosCount`, `fixedColouringSwap`, `card_fixed_ones_eq_zeros`.
-/

namespace QOU.MassTheory.CategoricalMassAtOne

/-! ## Part A -/

variable {n : ℕ}

/-- Colourings of `n` strands by `Fin 2` fixed by `π ∈ S_n`. -/
def FixedColouring (π : Equiv.Perm (Fin n)) : Type :=
  {f : Fin n → Fin 2 // ∀ i, f (π i) = f i}

/-- Orbits of `⟨π⟩` on the strands (components of the braid closure). -/
abbrev Components (π : Equiv.Perm (Fin n)) : Type :=
  Quotient (MulAction.orbitRel (Subgroup.zpowers π) (Fin n))

lemma fixed_zpow {π : Equiv.Perm (Fin n)} (f : Fin n → Fin 2)
    (hf : ∀ i, f (π i) = f i) (k : ℤ) (i : Fin n) : f ((π ^ k) i) = f i := by
  induction k using Int.induction_on generalizing i with
  | zero => simp
  | succ k ih =>
      rw [zpow_add_one, Equiv.Perm.mul_apply, ih, hf]
  | pred k ih =>
      rw [zpow_sub_one, Equiv.Perm.mul_apply, ih]
      have h := hf (π⁻¹ i)
      rw [show π (π⁻¹ i) = i from Equiv.apply_symm_apply π i] at h
      exact h.symm

/-- A fixed colouring is equivalent to a colouring of the closure components. -/
noncomputable def fixedColouringEquiv (π : Equiv.Perm (Fin n)) :
    FixedColouring π ≃ (Components π → Fin 2) where
  toFun f := Quotient.lift f.1 (by
    intro a b hab
    have hab' : a ∈ MulAction.orbit (Subgroup.zpowers π) b := hab
    obtain ⟨⟨g, hg⟩, rfl⟩ := hab'
    obtain ⟨k, rfl⟩ := Subgroup.mem_zpowers_iff.mp hg
    exact fixed_zpow f.1 f.2 k b)
  invFun g := ⟨fun i => g ⟦i⟧, by
    intro i
    have h : π i ∈ MulAction.orbit (Subgroup.zpowers π) i :=
      ⟨⟨π, Subgroup.mem_zpowers π⟩, rfl⟩
    exact congrArg g (Quotient.sound h)⟩
  left_inv _ := rfl
  right_inv g := by
    funext x
    induction x using Quotient.inductionOn
    rfl

/-- **Fixed-colouring count:** `Nat.card (FixedColouring π) = 2 ^ Nat.card (Components π)`. -/
theorem card_fixedColouring (π : Equiv.Perm (Fin n)) :
    Nat.card (FixedColouring π) = 2 ^ Nat.card (Components π) := by
  rw [Nat.card_congr (fixedColouringEquiv π), Nat.card_fun, Nat.card_eq_fintype_card,
    Fintype.card_fin]

/-- **Mass at `q = 1`:** framing factor `2^n` times `(fixed count) / 2^n` equals `2^c`. -/
theorem mass_at_one (π : Equiv.Perm (Fin n)) :
    (2 : ℚ) ^ n * ((Nat.card (FixedColouring π) : ℚ) / 2 ^ n)
      = 2 ^ Nat.card (Components π) := by
  rw [card_fixedColouring]
  push_cast
  exact mul_div_cancel₀ _ (pow_ne_zero _ two_ne_zero)

/-- **Equal masses at `q = 1`:** braids with equal closure component counts have equal mass at `q = 1`. -/
theorem mass_at_one_eq_of_components {m : ℕ} (π : Equiv.Perm (Fin n))
    (π' : Equiv.Perm (Fin m)) (h : Nat.card (Components π) = Nat.card (Components π')) :
    (2 : ℚ) ^ n * ((Nat.card (FixedColouring π) : ℚ) / 2 ^ n)
      = (2 : ℚ) ^ m * ((Nat.card (FixedColouring π') : ℚ) / 2 ^ m) := by
  rw [mass_at_one, mass_at_one, h]

/-- Framing factor `(1 + q²)^n q^(-n-2w)` at `q = 1` (`q` a unit) equals `2^n` over any
commutative ring `K`. -/
theorem framing_factor_at_one {K : Type*} [CommRing K] (w : ℤ) :
    ((1 : K) + 1 ^ 2) ^ n * (((1 : Kˣ) ^ (-(n : ℤ) - 2 * w) : Kˣ) : K) = 2 ^ n := by
  norm_num

/-! ## Part B (Algebraic & Cut-Based over `[CommRing K] [LinearOrder K] [IsStrictOrderedRing K]`) -/

/-- `E₀ = m c_q² ℏ_q = m / (q (q - 1))` over any commutative ring `K` (`q`, `q - 1` units). -/
theorem e0_eq {K : Type*} [CommRing K] (m q : K) (hq0 : IsUnit q) (hq1 : IsUnit (q - 1)) :
    m * Ring.inverse (q - 1) ^ 2 * (1 - Ring.inverse q) = m * Ring.inverse (q * (q - 1)) := by
  have e0 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq0
  have e1 : (q - 1) * Ring.inverse (q - 1) = 1 := Ring.mul_inverse_cancel _ hq1
  rw [Ring.mul_inverse_rev]
  · linear_combination (-m*Ring.inverse (q - 1)*(q*Ring.inverse q*Ring.inverse (q - 1)
      - Ring.inverse q*Ring.inverse (q - 1) - Ring.inverse q + Ring.inverse (q - 1))) * e0
      + (q*m*Ring.inverse q^2*Ring.inverse (q - 1)) * e1

/-- Dividing `2 E₀ L` by `c_q² = ((q - 1)⁻¹)²` gives `2 m (1 - q⁻¹) L` (`q - 1` a unit). -/
theorem cell_mass_eq_of_cut {K : Type*} [CommRing K] (m q L : K) (hq1 : IsUnit (q - 1)) :
    (2 * (m * Ring.inverse (q - 1) ^ 2 * (1 - Ring.inverse q)) * L) *
        Ring.inverse (Ring.inverse (q - 1) ^ 2)
      = 2 * m * (1 - Ring.inverse q) * L := by
  have e1 : (q - 1) * Ring.inverse (q - 1) = 1 := Ring.mul_inverse_cancel _ hq1
  have hy : Ring.inverse (q - 1) ^ 2 * (q - 1) ^ 2 = 1 := by
    linear_combination (Ring.inverse (q - 1) * (q - 1) + 1) * e1
  have hinv : Ring.inverse (Ring.inverse (q - 1) ^ 2) = (q - 1) ^ 2 := by
    have := Ring.inverse_mul_cancel_left (Ring.inverse (q - 1) ^ 2) ((q - 1) ^ 2)
      (hq1.ringInverse.pow 2)
    rwa [hy, mul_one] at this
  rw [hinv]
  linear_combination (2 * m * (1 - Ring.inverse q) * L) * (Ring.inverse (q - 1) * (q - 1) + 1) * e1

/-- In a strict ordered ring the inverse of a positive unit is positive. -/
theorem inverse_pos_of_unit {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {x : K} (hx : 0 < x) (hu : IsUnit x) : 0 < Ring.inverse x := by
  have e : x * Ring.inverse x = 1 := Ring.mul_inverse_cancel _ hu
  by_contra hn; push_neg at hn; nlinarith

/-- Over any strict ordered commutative ring `K`, if `1 ≤ q` (`q` a unit) and `0 ≤ L ≤ q - 1`,
then `0 ≤ (1 - q⁻¹) * L ≤ (q - 1)²`. -/
theorem hbar_cut_bounds {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {q L : K} (hq : 1 ≤ q) (hu : IsUnit q) (hL0 : 0 ≤ L) (hL1 : L ≤ q - 1) :
    0 ≤ (1 - Ring.inverse q) * L ∧ (1 - Ring.inverse q) * L ≤ (q - 1) ^ 2 := by
  have hq0 : 0 < q := by linarith
  have hi := inverse_pos_of_unit hq0 hu
  have e : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hu
  have hh0 : 0 ≤ 1 - Ring.inverse q := by nlinarith
  have hh1 : 1 - Ring.inverse q ≤ q - 1 := by nlinarith
  refine ⟨mul_nonneg hh0 hL0, ?_⟩
  calc (1 - Ring.inverse q) * L ≤ (q - 1) * (q - 1) :=
        mul_le_mul hh1 hL1 hL0 (by linarith)
    _ = (q - 1) ^ 2 := by ring

/-- Over any strict ordered commutative ring `K`, if `1 < q` (`q`, `q - 1` units) and
`(q - 1) q⁻¹ ≤ L`, then `2 q⁻² ≤ 2 L (q (q - 1))⁻¹`. -/
theorem cell_energy_ratio_ge_of_cut {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] {q L : K} (hq : 1 < q) (hu : IsUnit q) (hu1 : IsUnit (q - 1))
    (hL : (q - 1) * Ring.inverse q ≤ L) :
    2 * Ring.inverse (q ^ 2) ≤ 2 * L * Ring.inverse (q * (q - 1)) := by
  have ha := inverse_pos_of_unit (by linarith : (0 : K) < q) hu
  have hb := inverse_pos_of_unit (by linarith : (0 : K) < q - 1) hu1
  have eb : (q - 1) * Ring.inverse (q - 1) = 1 := Ring.mul_inverse_cancel _ hu1
  rw [Ring.mul_inverse_rev, ← Ring.inverse_pow]
  have key := mul_le_mul_of_nonneg_right hL
    (by positivity : (0 : K) ≤ 2 * Ring.inverse q * Ring.inverse (q - 1))
  linear_combination key - 2 * Ring.inverse q ^ 2 * eb

/-! ## Part C: Weight Grading at `q = 1` -/

/-- Number of strands coloured `1`. -/
def onesCount (f : Fin n → Fin 2) : ℕ := (Finset.univ.filter (fun i => f i = 1)).card

/-- Number of strands coloured `0`. -/
def zerosCount (f : Fin n → Fin 2) : ℕ := (Finset.univ.filter (fun i => f i = 0)).card

lemma onesCount_rev (f : Fin n → Fin 2) : onesCount (fun i => Fin.rev (f i)) = zerosCount f := by
  unfold onesCount zerosCount
  congr 1
  apply Finset.filter_congr
  intro i _
  have h : ∀ a : Fin 2, Fin.rev a = 1 ↔ a = 0 := by decide
  exact h (f i)

/-- Swapping colours is a bijection between fixed colourings with `k` ones and `k` zeros. -/
def fixedColouringSwap (π : Equiv.Perm (Fin n)) (k : ℕ) :
    {f : FixedColouring π // onesCount f.1 = k} ≃ {f : FixedColouring π // zerosCount f.1 = k} where
  toFun f := ⟨⟨fun i => Fin.rev (f.1.1 i), fun i => by show Fin.rev (f.1.1 (π i)) = Fin.rev (f.1.1 i); rw [f.1.2 i]⟩, by
    have h := onesCount_rev f.1.1
    have h2 : zerosCount (fun i => Fin.rev (f.1.1 i)) = onesCount f.1.1 := by
      have := onesCount_rev (fun i => Fin.rev (f.1.1 i))
      simpa [Fin.rev_rev] using this.symm
    simpa [h2] using f.2⟩
  invFun f := ⟨⟨fun i => Fin.rev (f.1.1 i), fun i => by show Fin.rev (f.1.1 (π i)) = Fin.rev (f.1.1 i); rw [f.1.2 i]⟩, by
    simpa [onesCount_rev] using f.2⟩
  left_inv f := by
    apply Subtype.ext; apply Subtype.ext; funext i; simp [Fin.rev_rev]
  right_inv f := by
    apply Subtype.ext; apply Subtype.ext; funext i; simp [Fin.rev_rev]

theorem card_fixed_ones_eq_zeros (π : Equiv.Perm (Fin n)) (k : ℕ) :
    Nat.card {f : FixedColouring π // onesCount f.1 = k}
      = Nat.card {f : FixedColouring π // zerosCount f.1 = k} :=
  Nat.card_congr (fixedColouringSwap π k)

end QOU.MassTheory.CategoricalMassAtOne
