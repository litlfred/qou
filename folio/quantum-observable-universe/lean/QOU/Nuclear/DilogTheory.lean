import MathlibExt.FiveTwoFiveTermArguments
import Mathlib.Tactic

/-!
# Dilogarithm theories — the functional equations as one class

Categorify audit 2026-11-15, item 1. Every dilogarithm identity in the 5₂ ladder was proved for
the concrete Rogers `L` by "derivative zero, then a boundary limit". The downstream algebra
(`FiveTwoFiveTermArguments.numerators_of_abel`) already worked for an arbitrary `L`; this file
names the class it needs.

* **Part A, `RogersDilogTheory K`** (`K` an ordered field): `L` with reflection and Abel's
  five-term relation on `(0,1)`. `RogersDilogTheory.numerators` gives the level-7 numerators
  `(17, 5, −1)` for **every** instance. `rogers` (in `DilogTheoryArchimedean`, split per §7c) is the real instance; its analytic content is
  exactly `rogersL_reflection` and `rogersL_fiveTerm`.
* **Part B, `SuslinDilogTheory F A`** (`F` any field, `A` any abelian group): oddness under
  `z ↦ 1/z` plus Suslin's five-term relation, in the orientation of PR #7946
  (the corpus's `PentagonCoherent` uses the inverted orientation and forces `D = 0`).
  `SuslinDilogTheory.anharmonic` derives the whole anharmonic orbit (including the Landen-type
  `D(z/(z−1)) = −D z`) by algebra, given reflection oddness. The Bloch–Wigner instance and the
  rigidity of continuous instances over `ℂ` are in `DilogTheoryArchimedean`.

-- Ref: [leitner2026] /mnt/project-files/qou-categorify-audit/analytic-steps-ranked-2026-11-15.md item 1
-/
namespace QOU.QBeta.DilogTheory

/-! ## Part A — Rogers-type theories on `(0,1)` of an ordered field -/

/-- **A Rogers-type dilogarithm theory** on an ordered field `K`: a function `L` with
reflection and Abel's five-term relation on the open unit interval. -/
structure RogersDilogTheory (K : Type*) [Field K] [LinearOrder K] [IsStrictOrderedRing K] where
  L : K → K
  L1 : K
  reflection : ∀ x : K, 0 < x → x < 1 → L x + L (1 - x) = L1
  abel : ∀ x y : K, 0 < x → x < 1 → 0 < y → y < 1 →
    L x + L y - L (x * y) - L (x * (1 - y) / (1 - x * y)) - L (y * (1 - x) / (1 - x * y)) = 0

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

theorem root_bounds {x : K} (hlo : 1 / 2 < x) (hhi : x < 1) :
    (0 < 1 / (2 - x) ∧ 1 / (2 - x) < 1) ∧ (0 < x / (x + 1) ∧ x / (x + 1) < 1)
      ∧ (0 < (1 - x) / x ∧ (1 - x) / x < 1) := by
  have hx0 : (0 : K) < x := lt_trans (by norm_num) hlo
  have h2 : (0 : K) < 2 - x := by linarith
  have h1 : (0 : K) < x + 1 := by linarith
  have h1x : (0 : K) < 1 - x := by linarith
  refine ⟨⟨by positivity, ?_⟩, ⟨by positivity, ?_⟩, ⟨by positivity, ?_⟩⟩
  · rw [div_lt_one h2]; linarith
  · rw [div_lt_one h1]; linarith
  · rw [div_lt_one hx0]
    have : (1 : K) < 2 * x := by
      have := mul_lt_mul_of_pos_left hlo (by norm_num : (0 : K) < 2)
      simpa using this
    linarith

/-- **The level-7 numerators `(17, 5, −1)` hold in every Rogers-type theory.**
No analysis: the inputs are the two fields of the structure and the cubic. -/
theorem RogersDilogTheory.numerators (T : RogersDilogTheory K) {x : K}
    (hx : x ^ 3 - 2 * x ^ 2 - x + 1 = 0) (hlo : 1 / 2 < x) (hhi : x < 1) :
    (7 * (2 * T.L1 + 2 * T.L x - T.L (1 / (2 - x))) = 17 * T.L1)
      ∧ (7 * (2 * T.L x - T.L (x / (x + 1))) = 5 * T.L1)
      ∧ (7 * (-(2 * T.L1) + 2 * T.L x + T.L ((1 - x) / x)) = -T.L1) := by
  obtain ⟨⟨hq0, hq1⟩, ⟨hr0, hr1⟩, ⟨hs0, hs1⟩⟩ := root_bounds hlo hhi
  have hx0 : (0 : K) < x := lt_trans (by norm_num) hlo
  have h2' : (0 : K) < 2 - x := by linarith
  have h1 : (0 : K) < x + 1 := by linarith
  have hxx : (1 : K) - x * x ≠ 0 := by nlinarith
  have hq : (1 / (2 - x)) * (2 - x) = 1 := by rw [one_div, inv_mul_cancel₀ h2'.ne']
  have hr : (x / (x + 1)) * (x + 1) = x := div_mul_cancel₀ x h1.ne'
  have hs : ((1 - x) / x) * x = 1 - x := div_mul_cancel₀ (1 - x) hx0.ne'
  have one_sub : ∀ t : K, 0 < t → t < 1 → T.L (1 - t) = T.L1 - T.L t := fun t h0 h1 => by
    have := T.reflection t h0 h1; linear_combination this
  exact FiveTwoFiveTermArguments.numerators_of_abel T.L T.L1 hx hq hr hs hxx
    (one_sub x hx0 hhi) (one_sub _ hq0 hq1) (one_sub _ hr0 hr1) (one_sub _ hs0 hs1)
    (T.abel x x hx0 hhi hx0 hhi)
    (T.abel (1 - x) (1 / (2 - x)) (by linarith) (by linarith) hq0 hq1)
    (T.abel x ((1 - x) / x) hx0 hhi hs0 hs1)

/-! ## Part B — Bloch–Wigner-type theories on a commutative ring (Suslin orientation) -/

/-- **A Bloch–Wigner-type dilogarithm theory** on a commutative ring `F` with values in an
abelian group `A`: oddness under `z ↦ z⁻¹` and Suslin's five-term relation, in the orientation
of `QOU.Archimedean.SuslinFiveTerm` (PR #7946). The corpus's `PentagonCoherent` uses the inverted
orientation and forces `D = 0`. Inverses are `Ring.inverse`, and the non-vanishing conditions of
the field form (`x ≠ 0`, `x ≠ 1`, …) are unit conditions; over a field the two agree
(`SuslinDilogTheory.ofField`, `SuslinDilogTheory.inv_odd`, `SuslinDilogTheory.five`). -/
structure SuslinDilogTheory (F : Type*) [CommRing F] (A : Type*) [AddCommGroup A] where
  D : F → A
  inv_odd_unit : ∀ z : F, IsUnit z → D (Ring.inverse z) = -D z
  five_unit : ∀ x y : F, IsUnit x → IsUnit (1 - x) → IsUnit y → IsUnit (1 - y) → IsUnit (x - y) →
    D x - D y + D (y * Ring.inverse x)
      - D ((1 - Ring.inverse x) * Ring.inverse (1 - Ring.inverse y))
      + D ((1 - x) * Ring.inverse (1 - y)) = 0

section RingForm

variable {F : Type*} [CommRing F] {A : Type*} [AddCommGroup A]

/-- **The anharmonic orbit, ring form**, given reflection oddness `D(1 − z) = −D z`: for `z` and
`1 - z` units, the six cross-ratio images of `z` carry `±D z`. -/
theorem SuslinDilogTheory.anharmonic_unit (T : SuslinDilogTheory F A)
    (hrefl : ∀ z : F, T.D (1 - z) = -T.D z) {z : F} (hz0 : IsUnit z) (hz1 : IsUnit (1 - z)) :
    T.D (Ring.inverse (1 - z)) = T.D z ∧ T.D ((z - 1) * Ring.inverse z) = T.D z ∧
      T.D (z * Ring.inverse (z - 1)) = -T.D z := by
  have hA : T.D (Ring.inverse (1 - z)) = T.D z := by
    rw [T.inv_odd_unit _ hz1, hrefl, neg_neg]
  have ez : z * Ring.inverse z = 1 := Ring.mul_inverse_cancel _ hz0
  have hsplit : (z - 1) * Ring.inverse z = 1 - Ring.inverse z := by
    linear_combination ez
  have hB : T.D ((z - 1) * Ring.inverse z) = T.D z := by
    rw [hsplit, hrefl, T.inv_odd_unit _ hz0, neg_neg]
  refine ⟨hA, hB, ?_⟩
  have hz1' : IsUnit (z - 1) := by
    have : z - 1 = -(1 - z) := by ring
    rw [this]; exact hz1.neg
  have hu : IsUnit ((z - 1) * Ring.inverse z) := hz1'.mul hz0.ringInverse
  have hinv : z * Ring.inverse (z - 1) = Ring.inverse ((z - 1) * Ring.inverse z) := by
    have hii : Ring.inverse (Ring.inverse z) = z := by
      calc Ring.inverse (Ring.inverse z) = Ring.inverse (Ring.inverse z) * (Ring.inverse z * z) := by
            rw [Ring.inverse_mul_cancel _ hz0, mul_one]
        _ = z := by rw [← mul_assoc, Ring.inverse_mul_cancel _ hz0.ringInverse, one_mul]
    rw [Ring.mul_inverse_rev, hii]
  rw [hinv, T.inv_odd_unit _ hu, hB]

end RingForm

section FieldForm

/-! ### Field form: over a field the theory is the original division form -/

variable {F : Type*} [Field F] {A : Type*} [AddCommGroup A]

/-- Build the theory from the field-form data (`D (1/z) = -D z` for `z ≠ 0`, and Suslin's
five-term relation for `x, y ∉ {0, 1}`, `x ≠ y`). -/
def SuslinDilogTheory.ofField (D : F → A) (inv_odd : ∀ z : F, z ≠ 0 → D (1 / z) = -D z)
    (five : ∀ x y : F, x ≠ 0 → x ≠ 1 → y ≠ 0 → y ≠ 1 → x ≠ y →
      D x - D y + D (y / x) - D ((1 - x⁻¹) / (1 - y⁻¹)) + D ((1 - x) / (1 - y)) = 0) :
    SuslinDilogTheory F A where
  D := D
  inv_odd_unit z hz := by rw [Ring.inverse_eq_inv', ← one_div]; exact inv_odd z hz.ne_zero
  five_unit x y hx hx1 hy hy1 hxy := by
    have := five x y hx.ne_zero (fun h => hx1.ne_zero (by rw [h, sub_self]))
      hy.ne_zero (fun h => hy1.ne_zero (by rw [h, sub_self])) (sub_ne_zero.mp hxy.ne_zero)
    simpa only [Ring.inverse_eq_inv', div_eq_mul_inv] using this

/-- Field form of `inv_odd_unit`: `D (1/z) = -D z` for `z ≠ 0`. -/
theorem SuslinDilogTheory.inv_odd (T : SuslinDilogTheory F A) :
    ∀ z : F, z ≠ 0 → T.D (1 / z) = -T.D z := fun z hz => by
  rw [one_div, ← Ring.inverse_eq_inv']; exact T.inv_odd_unit z hz.isUnit

/-- Field form of `five_unit`: Suslin's five-term relation for `x, y ∉ {0, 1}`, `x ≠ y`. -/
theorem SuslinDilogTheory.five (T : SuslinDilogTheory F A) :
    ∀ x y : F, x ≠ 0 → x ≠ 1 → y ≠ 0 → y ≠ 1 → x ≠ y →
      T.D x - T.D y + T.D (y / x) - T.D ((1 - x⁻¹) / (1 - y⁻¹)) + T.D ((1 - x) / (1 - y)) = 0 :=
  fun x y hx hx1 hy hy1 hxy => by
    have := T.five_unit x y hx.isUnit (sub_ne_zero.mpr (Ne.symm hx1)).isUnit hy.isUnit
      (sub_ne_zero.mpr (Ne.symm hy1)).isUnit (sub_ne_zero.mpr hxy).isUnit
    simpa only [Ring.inverse_eq_inv', div_eq_mul_inv] using this

/-- **The anharmonic orbit**, given reflection oddness `D(1 − z) = −D z`: the six cross-ratio
images of `z` carry `±D z`. Pure algebra (corollary of `anharmonic_unit`). Reflection is a
hypothesis here, not a field: it is proved for the Bloch–Wigner instance in
`FiveTermProof.blochD_one_sub`; see `blochWigner_anharmonic`. -/
theorem SuslinDilogTheory.anharmonic (T : SuslinDilogTheory F A)
    (hrefl : ∀ z : F, T.D (1 - z) = -T.D z) {z : F} (hz0 : z ≠ 0) (hz1 : z ≠ 1) :
    T.D (1 / (1 - z)) = T.D z ∧ T.D ((z - 1) / z) = T.D z ∧ T.D (z / (z - 1)) = -T.D z := by
  have := T.anharmonic_unit hrefl hz0.isUnit (sub_ne_zero.mpr (Ne.symm hz1)).isUnit
  simpa only [Ring.inverse_eq_inv', div_eq_mul_inv, one_mul] using this

end FieldForm

end QOU.QBeta.DilogTheory
