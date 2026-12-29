import QOU.MassTheory.FiveTwoShapeBlochClass

/-!
# The `(−2,3,7)` pretzel class in the Bloch group, and the `5₂` class

The level-2 state integral of the `(−2,3,7)` pretzel has potential
`V(z) = z² + 2 Li₂(−e^z) + Li₂(e^{2z})` at `x = 1`. Its critical equation, written in
`w = e^z`, is `w = ± (1 + w)² (1 − w)`. With the sign `+` it is the cubic
`w³ + w² − 1 = 0` (`pretzel_saddle_cubic`): the geometric saddle is the unit `ε` of
`QOU.Archimedean.FiveTwoShapeBloch`, the same unit that carries the `5₂` class `6[ε]`.
(With the sign `−` it is `w³ + w² − 2w − 1`, the `2cos(2π/7)` cubic of the three real
saddles.)

The dilogarithm terms of `V` give the **pretzel class** `2[−ε] + [ε²]` in `P(F)`. This
file proves, over every commutative ring and with no analysis:

* `2[−ε] + [ε²] ∈ B(F)`, exactly in `Λ²_ℤ F^×` (`pretzelClass_mem_blochGroup`):
  `1 − ε² = ε³` and `1 + ε = ε⁻²`, so both shapes are powers of `ε` up to sign.
* `6 · (2[−ε] + [ε²] + 6[ε]) = 0` in `P(F)` (`six_smul_pretzelClass_add`): eleven
  five-term relations, each among shapes of the form `±ε^k`, combine to it.
* Exactly, `2[−ε] + [ε²] + 6[ε] = −([ε] + [1 − ε])` in `P(F)`
  (`pretzelClass_add_eq_neg_refl`), again from eleven five-term relations among `±ε^k`.

So the pretzel class is minus the `5₂` class `3[y] = 6[ε]`, minus the reflection element
`[ε] + [1 − ε]` (`pretzelClass_add_fiveTwo_eq_neg_refl`). Six times that element is a
combination of the same five-term relations, which is where the factor `6` of the first
statement comes from. Any regulator into a torsion-free group (the Bloch–Wigner function
is one) gives the two classes opposite values; that step lives in `QOU/Transcendental/` and
is not taken here.

## Scope

Pre-Archimedean: no `ℝ`, `ℂ`, limit or regulator. The identification of the potential's
dilogarithm terms with the class `2[−ε] + [ε²]` is the definition `pretzelClass`; the
state integral itself is not formalised here.

-- Ref: [suslin1991] Suslin, K_3 of a field, and the Bloch group, Trudy Mat. Inst. Steklova 183 (1991) 217-239.
-- Ref: [zagier-dilogarithm] Zagier, The dilogarithm function, in Frontiers in Number Theory, Physics and Geometry II (2007), §II.
-- Ref: [garoufalidis-zagier-2024] Garoufalidis, Zagier, Knots, perturbative series and quantum modularity, SIGMA 20 (2024) 055, arXiv:2111.06645.
-/

namespace QOU.Archimedean.PretzelBloch

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.TriangulationBlochClass
  QOU.Archimedean.FiveTwoShapeBloch

set_option linter.unusedSectionVars false

noncomputable section

variable {F : Type*} [CommRing F] [Nontrivial F] [DecidableEq F]

/-- **The saddle equation.** If `w = (1 + w)² (1 − w)`, then `w³ + w² − 1 = 0`. -/
theorem pretzel_saddle_cubic {w : F} (hw : w = (1 + w) ^ 2 * (1 - w)) :
    w ^ 3 + w ^ 2 - 1 = 0 := by
  linear_combination hw

/-- **The other sign** gives the `2cos(2π/7)` cubic. -/
theorem pretzel_saddle_cubic_neg {w : F} (hw : w = -((1 + w) ^ 2 * (1 - w))) :
    w ^ 3 + w ^ 2 - 2 * w - 1 = 0 := by
  linear_combination -hw

/-- **A five-term relation with explicit inverses.** If `x x' = 1`, `y y' = 1`,
`(1 − y) w = 1`, `(1 − y') w' = 1`, and `1 − x`, `x − y` are units, then Suslin's
relation at `(x, y)` reads `[x] + [y x'] + [(1 − x) w] = [y] + [(1 − x') w']`. -/
theorem five_term_of {x y x' y' w w' a b c : F} (hx : x * x' = 1) (hy : y * y' = 1)
    (hw : (1 - y) * w = 1) (hw' : (1 - y') * w' = 1) (hx1 : IsUnit (1 - x))
    (hxy : IsUnit (x - y)) (ha : y * x' = a) (hb : (1 - x) * w = b)
    (hc : (1 - x') * w' = c) : cls x + cls a + cls b = cls y + cls c := by
  have adm : Admissible x y :=
    ⟨IsUnit.of_mul_eq_one (a := _) _ hx, hx1, IsUnit.of_mul_eq_one (a := _) _ hy,
      IsUnit.of_mul_eq_one (a := _) _ hw, hxy⟩
  have h5 := three_eq_two adm
  rw [QOU.Core.RingInverse.inverse_eq_of_mul_eq_one hx, QOU.Core.RingInverse.inverse_eq_of_mul_eq_one hy,
    QOU.Core.RingInverse.inverse_eq_of_mul_eq_one hw, QOU.Core.RingInverse.inverse_eq_of_mul_eq_one hw', ha, hb, hc] at h5
  exact h5

/-- **The pretzel class** `2[−w] + [w²]`, read off the dilogarithm terms
`2 Li₂(−e^z) + Li₂(e^{2z})` of the potential. -/
def pretzelClass (w : F) : PreBloch F := (2 : ℕ) • cls (-w) + cls (w ^ 2)

section Eps

variable {ε : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0)
include h

/-- **The pretzel class is a Bloch class**, exactly: `[ε²]` has `1 − ε² = ε³`, and
`−ε = (−1)·ε`, `1 + ε = ε⁻²`. -/
theorem pretzelClass_mem_blochGroup : pretzelClass ε ∈ BlochGroup F := by
  refine add_mem ?_ ?_
  · refine two_smul_cls_mem_blochGroup_of_pow (-1) 1 (epsUnit h) 1 (-2) (by simp) (by simp)
      (by simp) ?_
    rw [zpow_neg, one_mul, show ((epsUnit h) ^ (2 : ℤ))⁻¹ = ((epsUnit h)⁻¹) ^ 2 by
        rw [zpow_ofNat, inv_pow],
      Units.val_pow_eq_pow_val,
      show ((epsUnit h)⁻¹ : Fˣ) = ⟨ε + ε ^ 2, ε, by linear_combination h,
        by linear_combination h⟩ from rfl]
    simp only
    linear_combination (-1 - ε) * h
  · exact cls_mem_blochGroup_of_pow (epsUnit h) 2 3
      (by rw [zpow_ofNat, Units.val_pow_eq_pow_val, epsUnit_val])
      (by rw [zpow_ofNat, Units.val_pow_eq_pow_val, epsUnit_val]; linear_combination (-1 : F) * h)

set_option maxHeartbeats 1000000 in
/-- **`6 · (2[−ε] + [ε²] + 6[ε]) = 0` in `P(F)`.** Eleven five-term relations among
shapes `±ε^k` (`ε⁻¹ = ε + ε²`). -/
theorem six_smul_pretzelClass_add :
    (6 : ℕ) • (pretzelClass ε + (6 : ℕ) • cls ε) = 0 := by
  have r0 : cls (-(ε + ε ^ 2) ^ 4) + cls (ε ^ 3) + cls ((ε + ε ^ 2) ^ 2) = cls (-(ε + ε ^ 2)) + cls (ε) :=
    five_term_of (x' := -ε ^ 4) (y' := -ε) (w := ε ^ 3) (w' := ε ^ 2)
      (by linear_combination (ε ^ 9 + 3*ε ^ 8 + 3*ε ^ 7 + 2*ε ^ 6 + 2*ε ^ 5 + ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h) (by linear_combination (1) * h)
      (by linear_combination (ε ^ 2 + 1) * h) (by linear_combination (1) * h)
      (IsUnit.of_mul_eq_one (a := _) (ε ^ 5) (by linear_combination (ε ^ 10 + 3*ε ^ 9 + 3*ε ^ 8 + 2*ε ^ 7 + 2*ε ^ 6 + ε ^ 5 + ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h))
      (IsUnit.of_mul_eq_one (a := _) (-ε ^ 2) (by linear_combination (ε ^ 7 + 3*ε ^ 6 + 3*ε ^ 5 + 2*ε ^ 4 + 2*ε ^ 3 + ε ^ 2 + 1) * h))
      (by linear_combination (ε ^ 3) * h) (by linear_combination (ε ^ 8 + 3*ε ^ 7 + 3*ε ^ 6 + 2*ε ^ 5 + 2*ε ^ 4 + ε ^ 3 + ε ^ 2) * h) (by linear_combination (ε ^ 3 - ε ^ 2 + ε) * h)
  have r1 : cls (-(ε + ε ^ 2)) + cls (ε ^ 2) + cls ((ε + ε ^ 2)) = cls (-ε) + cls (ε) :=
    five_term_of (x' := -ε) (y' := -(ε + ε ^ 2)) (w := ε ^ 2) (w' := ε ^ 3)
      (by linear_combination (1) * h) (by linear_combination (1) * h)
      (by linear_combination (1) * h) (by linear_combination (ε ^ 2 + 1) * h)
      (IsUnit.of_mul_eq_one (a := _) (ε ^ 3) (by linear_combination (ε ^ 2 + 1) * h))
      (IsUnit.of_mul_eq_one (a := _) (-(ε + ε ^ 2) ^ 2) (by linear_combination (ε ^ 3 + ε ^ 2 + 1) * h))
      (by ring) (by linear_combination (ε) * h) (by linear_combination (ε) * h)
  have r2 : cls (-(ε + ε ^ 2)) + cls (-(ε + ε ^ 2) ^ 4) + cls (-ε) = cls ((ε + ε ^ 2) ^ 5) + cls ((ε + ε ^ 2) ^ 3) :=
    five_term_of (x' := -ε) (y' := ε ^ 5) (w := -ε ^ 4) (w' := (ε + ε ^ 2))
      (by linear_combination (1) * h) (by linear_combination (ε ^ 12 + 4*ε ^ 11 + 6*ε ^ 10 + 5*ε ^ 9 + 4*ε ^ 8 + 3*ε ^ 7 + 2*ε ^ 6 + 2*ε ^ 5 + ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h)
      (by linear_combination (ε ^ 11 + 4*ε ^ 10 + 6*ε ^ 9 + 5*ε ^ 8 + 4*ε ^ 7 + 3*ε ^ 6 + 2*ε ^ 5 + 2*ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h) (by linear_combination (-ε ^ 4 - ε + 1) * h)
      (IsUnit.of_mul_eq_one (a := _) (ε ^ 3) (by linear_combination (ε ^ 2 + 1) * h))
      (IsUnit.of_mul_eq_one (a := _) (-ε ^ 6) (by linear_combination (ε ^ 13 + 4*ε ^ 12 + 6*ε ^ 11 + 5*ε ^ 10 + 4*ε ^ 9 + 3*ε ^ 8 + 2*ε ^ 7 + 2*ε ^ 6 + 2*ε ^ 5 + ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h))
      (by linear_combination (-ε ^ 8 - 4*ε ^ 7 - 6*ε ^ 6 - 4*ε ^ 5 - ε ^ 4) * h) (by linear_combination (-ε ^ 3 - ε) * h) (by linear_combination (-ε ^ 3 - 2*ε ^ 2 - ε) * h)
  have r3 : cls (-(ε + ε ^ 2)) + cls (-ε ^ 4) + cls ((ε + ε ^ 2) ^ 5) = cls (ε ^ 3) + cls (-(ε + ε ^ 2)) :=
    five_term_of (x' := -ε) (y' := (ε + ε ^ 2) ^ 3) (w := (ε + ε ^ 2) ^ 2) (w' := -ε)
      (by linear_combination (1) * h) (by linear_combination (ε ^ 6 + 2*ε ^ 5 + ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h)
      (by linear_combination (-ε ^ 4 - ε ^ 3 + 1) * h) (by linear_combination (ε ^ 4 + 2*ε ^ 3 + ε ^ 2 + ε + 1) * h)
      (IsUnit.of_mul_eq_one (a := _) (ε ^ 3) (by linear_combination (ε ^ 2 + 1) * h))
      (IsUnit.of_mul_eq_one (a := _) (-ε ^ 2) (by linear_combination (ε ^ 2 + 1) * h))
      (by ring) (by linear_combination (-ε ^ 7 - 4*ε ^ 6 - 6*ε ^ 5 - 5*ε ^ 4 - 3*ε ^ 3 - ε ^ 2) * h) (by ring)
  have r4 : cls (-ε) + cls ((ε + ε ^ 2) ^ 5) + cls (ε ^ 3) = cls (-(ε + ε ^ 2) ^ 4) + cls ((ε + ε ^ 2) ^ 2) :=
    five_term_of (x' := -(ε + ε ^ 2)) (y' := -ε ^ 4) (w := ε ^ 5) (w' := ε)
      (by linear_combination (1) * h) (by linear_combination (ε ^ 9 + 3*ε ^ 8 + 3*ε ^ 7 + 2*ε ^ 6 + 2*ε ^ 5 + ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h)
      (by linear_combination (ε ^ 10 + 3*ε ^ 9 + 3*ε ^ 8 + 2*ε ^ 7 + 2*ε ^ 6 + ε ^ 5 + ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h) (by linear_combination (ε ^ 2 - ε + 1) * h)
      (IsUnit.of_mul_eq_one (a := _) (ε ^ 2) (by linear_combination (1) * h))
      (IsUnit.of_mul_eq_one (a := _) (ε ^ 3) (by linear_combination (ε ^ 8 + 3*ε ^ 7 + 3*ε ^ 6 + 2*ε ^ 5 + 2*ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h))
      (by ring) (by linear_combination (ε ^ 3) * h) (by linear_combination (-ε) * h)
  have r5 : cls (-ε) + cls (ε ^ 3) + cls ((ε + ε ^ 2)) = cls (-ε ^ 4) + cls (ε ^ 2) :=
    five_term_of (x' := -(ε + ε ^ 2)) (y' := -(ε + ε ^ 2) ^ 4) (w := ε) (w' := ε ^ 5)
      (by linear_combination (1) * h) (by linear_combination (ε ^ 9 + 3*ε ^ 8 + 3*ε ^ 7 + 2*ε ^ 6 + 2*ε ^ 5 + ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h)
      (by linear_combination (ε ^ 2 - ε + 1) * h) (by linear_combination (ε ^ 10 + 3*ε ^ 9 + 3*ε ^ 8 + 2*ε ^ 7 + 2*ε ^ 6 + ε ^ 5 + ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h)
      (IsUnit.of_mul_eq_one (a := _) (ε ^ 2) (by linear_combination (1) * h))
      (IsUnit.of_mul_eq_one (a := _) (-(ε + ε ^ 2) ^ 3) (by linear_combination (-ε ^ 7 - 2*ε ^ 6 - ε ^ 5 + ε ^ 3 + ε ^ 2 + 1) * h))
      (by linear_combination (ε ^ 3) * h) (by ring) (by linear_combination (ε ^ 4 + ε ^ 2) * h)
  have r6 : cls ((ε + ε ^ 2) ^ 5) + cls (ε ^ 2) + cls ((ε + ε ^ 2) ^ 3) = cls ((ε + ε ^ 2) ^ 3) + cls ((ε + ε ^ 2)) :=
    five_term_of (x' := ε ^ 5) (y' := ε ^ 3) (w := -ε) (w' := (ε + ε ^ 2) ^ 2)
      (by linear_combination (ε ^ 12 + 4*ε ^ 11 + 6*ε ^ 10 + 5*ε ^ 9 + 4*ε ^ 8 + 3*ε ^ 7 + 2*ε ^ 6 + 2*ε ^ 5 + ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h) (by linear_combination (ε ^ 6 + 2*ε ^ 5 + ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h)
      (by linear_combination (ε ^ 4 + 2*ε ^ 3 + ε ^ 2 + ε + 1) * h) (by linear_combination (-ε ^ 4 - ε ^ 3 + 1) * h)
      (IsUnit.of_mul_eq_one (a := _) (-ε ^ 4) (by linear_combination (ε ^ 11 + 4*ε ^ 10 + 6*ε ^ 9 + 5*ε ^ 8 + 4*ε ^ 7 + 3*ε ^ 6 + 2*ε ^ 5 + 2*ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h))
      (IsUnit.of_mul_eq_one (a := _) (ε ^ 2) (by linear_combination (ε ^ 9 + 4*ε ^ 8 + 6*ε ^ 7 + 5*ε ^ 6 + 3*ε ^ 5 + ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h))
      (by linear_combination (ε ^ 8 + 2*ε ^ 7 + ε ^ 6 + ε ^ 5 + ε ^ 4 + ε ^ 2) * h) (by linear_combination (ε ^ 8 + 4*ε ^ 7 + 6*ε ^ 6 + 5*ε ^ 5 + 4*ε ^ 4 + 2*ε ^ 3 + ε) * h) (by linear_combination (-ε ^ 6 - ε ^ 5 - ε ^ 3 + ε) * h)
  have r7 : cls ((ε + ε ^ 2) ^ 3) + cls (ε) + cls ((ε + ε ^ 2) ^ 2) = cls ((ε + ε ^ 2) ^ 2) + cls ((ε + ε ^ 2)) :=
    five_term_of (x' := ε ^ 3) (y' := ε ^ 2) (w := -(ε + ε ^ 2)) (w' := (ε + ε ^ 2) ^ 3)
      (by linear_combination (ε ^ 6 + 2*ε ^ 5 + ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h) (by linear_combination (ε ^ 3 + ε ^ 2 + 1) * h)
      (by linear_combination (ε ^ 3 + 2*ε ^ 2 + ε + 1) * h) (by linear_combination (-ε ^ 5 - 2*ε ^ 4 + ε ^ 2 + 1) * h)
      (IsUnit.of_mul_eq_one (a := _) (-ε) (by linear_combination (ε ^ 4 + 2*ε ^ 3 + ε ^ 2 + ε + 1) * h))
      (IsUnit.of_mul_eq_one (a := _) ((ε + ε ^ 2) ^ 2) (by linear_combination (ε ^ 7 + 4*ε ^ 6 + 5*ε ^ 5 + 2*ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h))
      (by linear_combination (ε ^ 4 + ε ^ 3 + ε) * h) (by linear_combination (ε ^ 5 + 3*ε ^ 4 + 3*ε ^ 3 + 2*ε ^ 2 + ε) * h) (by linear_combination (-ε ^ 6 - 2*ε ^ 5 - ε ^ 4 + ε ^ 2 + ε) * h)
  have r8 : cls ((ε + ε ^ 2)) + cls ((ε + ε ^ 2)) + cls (ε ^ 3) = cls ((ε + ε ^ 2) ^ 2) + cls (ε ^ 2) :=
    five_term_of (x' := ε) (y' := ε ^ 2) (w := -(ε + ε ^ 2)) (w' := (ε + ε ^ 2) ^ 3)
      (by linear_combination (1) * h) (by linear_combination (ε ^ 3 + ε ^ 2 + 1) * h)
      (by linear_combination (ε ^ 3 + 2*ε ^ 2 + ε + 1) * h) (by linear_combination (-ε ^ 5 - 2*ε ^ 4 + ε ^ 2 + 1) * h)
      (IsUnit.of_mul_eq_one (a := _) (-(ε + ε ^ 2) ^ 4) (by linear_combination (ε ^ 7 + 4*ε ^ 6 + 5*ε ^ 5 + 2*ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h))
      (IsUnit.of_mul_eq_one (a := _) (-(ε + ε ^ 2) ^ 3) (by linear_combination (ε ^ 7 + 4*ε ^ 6 + 5*ε ^ 5 + 2*ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h))
      (by linear_combination (ε ^ 2 + ε) * h) (by linear_combination (ε) * h) (by linear_combination (-ε ^ 4 - ε ^ 3 + ε ^ 2) * h)
  have r9 : cls (ε) + cls (ε ^ 2) + cls (ε ^ 3) = cls (ε ^ 3) + cls (ε ^ 5) :=
    five_term_of (x' := (ε + ε ^ 2)) (y' := (ε + ε ^ 2) ^ 3) (w := (ε + ε ^ 2) ^ 2) (w' := -ε)
      (by linear_combination (1) * h) (by linear_combination (ε ^ 6 + 2*ε ^ 5 + ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h)
      (by linear_combination (-ε ^ 4 - ε ^ 3 + 1) * h) (by linear_combination (ε ^ 4 + 2*ε ^ 3 + ε ^ 2 + ε + 1) * h)
      (IsUnit.of_mul_eq_one (a := _) ((ε + ε ^ 2) ^ 5) (by linear_combination (-ε ^ 8 - 3*ε ^ 7 - 2*ε ^ 6 + ε ^ 5 + ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h))
      (IsUnit.of_mul_eq_one (a := _) ((ε + ε ^ 2) ^ 4) (by linear_combination (-ε ^ 8 - 3*ε ^ 7 - 2*ε ^ 6 + ε ^ 5 + ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h))
      (by linear_combination (ε ^ 2) * h) (by linear_combination (-ε ^ 2) * h) (by linear_combination (-ε ^ 2 + ε) * h)
  have r10 : cls (ε ^ 2) + cls (ε ^ 3) + cls (ε ^ 2) = cls (ε ^ 5) + cls (ε ^ 5) :=
    five_term_of (x' := (ε + ε ^ 2) ^ 2) (y' := (ε + ε ^ 2) ^ 5) (w := (ε + ε ^ 2)) (w' := -ε ^ 4)
      (by linear_combination (ε ^ 3 + ε ^ 2 + 1) * h) (by linear_combination (ε ^ 12 + 4*ε ^ 11 + 6*ε ^ 10 + 5*ε ^ 9 + 4*ε ^ 8 + 3*ε ^ 7 + 2*ε ^ 6 + 2*ε ^ 5 + ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h)
      (by linear_combination (-ε ^ 4 - ε + 1) * h) (by linear_combination (ε ^ 11 + 4*ε ^ 10 + 6*ε ^ 9 + 5*ε ^ 8 + 4*ε ^ 7 + 3*ε ^ 6 + 2*ε ^ 5 + 2*ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h)
      (IsUnit.of_mul_eq_one (a := _) ((ε + ε ^ 2) ^ 3) (by linear_combination (-ε ^ 5 - 2*ε ^ 4 + ε ^ 2 + 1) * h))
      (IsUnit.of_mul_eq_one (a := _) ((ε + ε ^ 2) ^ 4) (by linear_combination (-ε ^ 10 - 3*ε ^ 9 - 3*ε ^ 8 - ε ^ 7 + ε ^ 6 + 2*ε ^ 5 + ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h))
      (by linear_combination (ε ^ 6 + ε ^ 5 + ε ^ 3) * h) (by linear_combination (-ε) * h) (by linear_combination (ε ^ 5 + ε ^ 4) * h)
  have key : (6 : ℕ) • (pretzelClass ε + (6 : ℕ) • cls ε) =
      (13 : ℤ) • ((cls (-(ε + ε ^ 2) ^ 4) + cls (ε ^ 3) + cls ((ε + ε ^ 2) ^ 2)) - (cls (-(ε + ε ^ 2)) + cls (ε))) + (8 : ℤ) • ((cls (-(ε + ε ^ 2)) + cls (ε ^ 2) + cls ((ε + ε ^ 2))) - (cls (-ε) + cls (ε))) + (5 : ℤ) • ((cls (-(ε + ε ^ 2)) + cls (-(ε + ε ^ 2) ^ 4) + cls (-ε)) - (cls ((ε + ε ^ 2) ^ 5) + cls ((ε + ε ^ 2) ^ 3))) + (-3 : ℤ) • ((cls (-(ε + ε ^ 2)) + cls (-ε ^ 4) + cls ((ε + ε ^ 2) ^ 5)) - (cls (ε ^ 3) + cls (-(ε + ε ^ 2)))) + (18 : ℤ) • ((cls (-ε) + cls ((ε + ε ^ 2) ^ 5) + cls (ε ^ 3)) - (cls (-(ε + ε ^ 2) ^ 4) + cls ((ε + ε ^ 2) ^ 2))) + (-3 : ℤ) • ((cls (-ε) + cls (ε ^ 3) + cls ((ε + ε ^ 2))) - (cls (-ε ^ 4) + cls (ε ^ 2))) + (-10 : ℤ) • ((cls ((ε + ε ^ 2) ^ 5) + cls (ε ^ 2) + cls ((ε + ε ^ 2) ^ 3)) - (cls ((ε + ε ^ 2) ^ 3) + cls ((ε + ε ^ 2)))) + (5 : ℤ) • ((cls ((ε + ε ^ 2) ^ 3) + cls (ε) + cls ((ε + ε ^ 2) ^ 2)) - (cls ((ε + ε ^ 2) ^ 2) + cls ((ε + ε ^ 2)))) + (-5 : ℤ) • ((cls ((ε + ε ^ 2)) + cls ((ε + ε ^ 2)) + cls (ε ^ 3)) - (cls ((ε + ε ^ 2) ^ 2) + cls (ε ^ 2))) + (52 : ℤ) • ((cls (ε) + cls (ε ^ 2) + cls (ε ^ 3)) - (cls (ε ^ 3) + cls (ε ^ 5))) + (-26 : ℤ) • ((cls (ε ^ 2) + cls (ε ^ 3) + cls (ε ^ 2)) - (cls (ε ^ 5) + cls (ε ^ 5))) := by
    simp only [pretzelClass]; abel
  rw [key, sub_eq_zero.mpr r0, sub_eq_zero.mpr r1, sub_eq_zero.mpr r2, sub_eq_zero.mpr r3, sub_eq_zero.mpr r4, sub_eq_zero.mpr r5, sub_eq_zero.mpr r6, sub_eq_zero.mpr r7, sub_eq_zero.mpr r8, sub_eq_zero.mpr r9, sub_eq_zero.mpr r10]
  simp

set_option maxHeartbeats 1000000 in
/-- **Exact form: `2[−ε] + [ε²] + 6[ε] = −([ε] + [1 − ε])` in `P(F)`.** Here
`1 − ε = ε⁵`, so `[ε] + [ε⁵]` is the reflection element `[x] + [1 − x]` at `x = ε`.
Eleven five-term relations among shapes `±ε^k`. -/
theorem pretzelClass_add_eq_neg_refl :
    pretzelClass ε + (6 : ℕ) • cls ε + (cls ε + cls (ε ^ 5)) = 0 := by
  have r0 : cls (-(ε + ε ^ 2) ^ 4) + cls (ε ^ 3) + cls ((ε + ε ^ 2) ^ 2) = cls (-(ε + ε ^ 2)) + cls (ε) :=
    five_term_of (x' := -ε ^ 4) (y' := -ε) (w := ε ^ 3) (w' := ε ^ 2)
      (by linear_combination (ε ^ 9 + 3*ε ^ 8 + 3*ε ^ 7 + 2*ε ^ 6 + 2*ε ^ 5 + ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h) (by linear_combination (1) * h)
      (by linear_combination (ε ^ 2 + 1) * h) (by linear_combination (1) * h)
      (IsUnit.of_mul_eq_one (a := _) (ε ^ 5) (by linear_combination (ε ^ 10 + 3*ε ^ 9 + 3*ε ^ 8 + 2*ε ^ 7 + 2*ε ^ 6 + ε ^ 5 + ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h))
      (IsUnit.of_mul_eq_one (a := _) (-ε ^ 2) (by linear_combination (ε ^ 7 + 3*ε ^ 6 + 3*ε ^ 5 + 2*ε ^ 4 + 2*ε ^ 3 + ε ^ 2 + 1) * h))
      (by linear_combination (ε ^ 3) * h) (by linear_combination (ε ^ 8 + 3*ε ^ 7 + 3*ε ^ 6 + 2*ε ^ 5 + 2*ε ^ 4 + ε ^ 3 + ε ^ 2) * h) (by linear_combination (ε ^ 3 - ε ^ 2 + ε) * h)
  have r1 : cls (-(ε + ε ^ 2)) + cls (ε ^ 2) + cls ((ε + ε ^ 2)) = cls (-ε) + cls (ε) :=
    five_term_of (x' := -ε) (y' := -(ε + ε ^ 2)) (w := ε ^ 2) (w' := ε ^ 3)
      (by linear_combination (1) * h) (by linear_combination (1) * h)
      (by linear_combination (1) * h) (by linear_combination (ε ^ 2 + 1) * h)
      (IsUnit.of_mul_eq_one (a := _) (ε ^ 3) (by linear_combination (ε ^ 2 + 1) * h))
      (IsUnit.of_mul_eq_one (a := _) (-(ε + ε ^ 2) ^ 2) (by linear_combination (ε ^ 3 + ε ^ 2 + 1) * h))
      (by ring) (by linear_combination (ε) * h) (by linear_combination (ε) * h)
  have r2 : cls (-(ε + ε ^ 2)) + cls (-(ε + ε ^ 2) ^ 4) + cls (-ε) = cls ((ε + ε ^ 2) ^ 5) + cls ((ε + ε ^ 2) ^ 3) :=
    five_term_of (x' := -ε) (y' := ε ^ 5) (w := -ε ^ 4) (w' := (ε + ε ^ 2))
      (by linear_combination (1) * h) (by linear_combination (ε ^ 12 + 4*ε ^ 11 + 6*ε ^ 10 + 5*ε ^ 9 + 4*ε ^ 8 + 3*ε ^ 7 + 2*ε ^ 6 + 2*ε ^ 5 + ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h)
      (by linear_combination (ε ^ 11 + 4*ε ^ 10 + 6*ε ^ 9 + 5*ε ^ 8 + 4*ε ^ 7 + 3*ε ^ 6 + 2*ε ^ 5 + 2*ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h) (by linear_combination (-ε ^ 4 - ε + 1) * h)
      (IsUnit.of_mul_eq_one (a := _) (ε ^ 3) (by linear_combination (ε ^ 2 + 1) * h))
      (IsUnit.of_mul_eq_one (a := _) (-ε ^ 6) (by linear_combination (ε ^ 13 + 4*ε ^ 12 + 6*ε ^ 11 + 5*ε ^ 10 + 4*ε ^ 9 + 3*ε ^ 8 + 2*ε ^ 7 + 2*ε ^ 6 + 2*ε ^ 5 + ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h))
      (by linear_combination (-ε ^ 8 - 4*ε ^ 7 - 6*ε ^ 6 - 4*ε ^ 5 - ε ^ 4) * h) (by linear_combination (-ε ^ 3 - ε) * h) (by linear_combination (-ε ^ 3 - 2*ε ^ 2 - ε) * h)
  have r3 : cls (-(ε + ε ^ 2)) + cls (-ε ^ 4) + cls ((ε + ε ^ 2) ^ 5) = cls (ε ^ 3) + cls (-(ε + ε ^ 2)) :=
    five_term_of (x' := -ε) (y' := (ε + ε ^ 2) ^ 3) (w := (ε + ε ^ 2) ^ 2) (w' := -ε)
      (by linear_combination (1) * h) (by linear_combination (ε ^ 6 + 2*ε ^ 5 + ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h)
      (by linear_combination (-ε ^ 4 - ε ^ 3 + 1) * h) (by linear_combination (ε ^ 4 + 2*ε ^ 3 + ε ^ 2 + ε + 1) * h)
      (IsUnit.of_mul_eq_one (a := _) (ε ^ 3) (by linear_combination (ε ^ 2 + 1) * h))
      (IsUnit.of_mul_eq_one (a := _) (-ε ^ 2) (by linear_combination (ε ^ 2 + 1) * h))
      (by ring) (by linear_combination (-ε ^ 7 - 4*ε ^ 6 - 6*ε ^ 5 - 5*ε ^ 4 - 3*ε ^ 3 - ε ^ 2) * h) (by ring)
  have r4 : cls (-ε) + cls ((ε + ε ^ 2) ^ 5) + cls (ε ^ 3) = cls (-(ε + ε ^ 2) ^ 4) + cls ((ε + ε ^ 2) ^ 2) :=
    five_term_of (x' := -(ε + ε ^ 2)) (y' := -ε ^ 4) (w := ε ^ 5) (w' := ε)
      (by linear_combination (1) * h) (by linear_combination (ε ^ 9 + 3*ε ^ 8 + 3*ε ^ 7 + 2*ε ^ 6 + 2*ε ^ 5 + ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h)
      (by linear_combination (ε ^ 10 + 3*ε ^ 9 + 3*ε ^ 8 + 2*ε ^ 7 + 2*ε ^ 6 + ε ^ 5 + ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h) (by linear_combination (ε ^ 2 - ε + 1) * h)
      (IsUnit.of_mul_eq_one (a := _) (ε ^ 2) (by linear_combination (1) * h))
      (IsUnit.of_mul_eq_one (a := _) (ε ^ 3) (by linear_combination (ε ^ 8 + 3*ε ^ 7 + 3*ε ^ 6 + 2*ε ^ 5 + 2*ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h))
      (by ring) (by linear_combination (ε ^ 3) * h) (by linear_combination (-ε) * h)
  have r5 : cls (-ε) + cls (ε ^ 3) + cls ((ε + ε ^ 2)) = cls (-ε ^ 4) + cls (ε ^ 2) :=
    five_term_of (x' := -(ε + ε ^ 2)) (y' := -(ε + ε ^ 2) ^ 4) (w := ε) (w' := ε ^ 5)
      (by linear_combination (1) * h) (by linear_combination (ε ^ 9 + 3*ε ^ 8 + 3*ε ^ 7 + 2*ε ^ 6 + 2*ε ^ 5 + ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h)
      (by linear_combination (ε ^ 2 - ε + 1) * h) (by linear_combination (ε ^ 10 + 3*ε ^ 9 + 3*ε ^ 8 + 2*ε ^ 7 + 2*ε ^ 6 + ε ^ 5 + ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h)
      (IsUnit.of_mul_eq_one (a := _) (ε ^ 2) (by linear_combination (1) * h))
      (IsUnit.of_mul_eq_one (a := _) (-(ε + ε ^ 2) ^ 3) (by linear_combination (-ε ^ 7 - 2*ε ^ 6 - ε ^ 5 + ε ^ 3 + ε ^ 2 + 1) * h))
      (by linear_combination (ε ^ 3) * h) (by ring) (by linear_combination (ε ^ 4 + ε ^ 2) * h)
  have r6 : cls ((ε + ε ^ 2) ^ 5) + cls (ε ^ 2) + cls ((ε + ε ^ 2) ^ 3) = cls ((ε + ε ^ 2) ^ 3) + cls ((ε + ε ^ 2)) :=
    five_term_of (x' := ε ^ 5) (y' := ε ^ 3) (w := -ε) (w' := (ε + ε ^ 2) ^ 2)
      (by linear_combination (ε ^ 12 + 4*ε ^ 11 + 6*ε ^ 10 + 5*ε ^ 9 + 4*ε ^ 8 + 3*ε ^ 7 + 2*ε ^ 6 + 2*ε ^ 5 + ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h) (by linear_combination (ε ^ 6 + 2*ε ^ 5 + ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h)
      (by linear_combination (ε ^ 4 + 2*ε ^ 3 + ε ^ 2 + ε + 1) * h) (by linear_combination (-ε ^ 4 - ε ^ 3 + 1) * h)
      (IsUnit.of_mul_eq_one (a := _) (-ε ^ 4) (by linear_combination (ε ^ 11 + 4*ε ^ 10 + 6*ε ^ 9 + 5*ε ^ 8 + 4*ε ^ 7 + 3*ε ^ 6 + 2*ε ^ 5 + 2*ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h))
      (IsUnit.of_mul_eq_one (a := _) (ε ^ 2) (by linear_combination (ε ^ 9 + 4*ε ^ 8 + 6*ε ^ 7 + 5*ε ^ 6 + 3*ε ^ 5 + ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h))
      (by linear_combination (ε ^ 8 + 2*ε ^ 7 + ε ^ 6 + ε ^ 5 + ε ^ 4 + ε ^ 2) * h) (by linear_combination (ε ^ 8 + 4*ε ^ 7 + 6*ε ^ 6 + 5*ε ^ 5 + 4*ε ^ 4 + 2*ε ^ 3 + ε) * h) (by linear_combination (-ε ^ 6 - ε ^ 5 - ε ^ 3 + ε) * h)
  have r7 : cls ((ε + ε ^ 2) ^ 3) + cls (ε) + cls ((ε + ε ^ 2) ^ 2) = cls ((ε + ε ^ 2) ^ 2) + cls ((ε + ε ^ 2)) :=
    five_term_of (x' := ε ^ 3) (y' := ε ^ 2) (w := -(ε + ε ^ 2)) (w' := (ε + ε ^ 2) ^ 3)
      (by linear_combination (ε ^ 6 + 2*ε ^ 5 + ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h) (by linear_combination (ε ^ 3 + ε ^ 2 + 1) * h)
      (by linear_combination (ε ^ 3 + 2*ε ^ 2 + ε + 1) * h) (by linear_combination (-ε ^ 5 - 2*ε ^ 4 + ε ^ 2 + 1) * h)
      (IsUnit.of_mul_eq_one (a := _) (-ε) (by linear_combination (ε ^ 4 + 2*ε ^ 3 + ε ^ 2 + ε + 1) * h))
      (IsUnit.of_mul_eq_one (a := _) ((ε + ε ^ 2) ^ 2) (by linear_combination (ε ^ 7 + 4*ε ^ 6 + 5*ε ^ 5 + 2*ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h))
      (by linear_combination (ε ^ 4 + ε ^ 3 + ε) * h) (by linear_combination (ε ^ 5 + 3*ε ^ 4 + 3*ε ^ 3 + 2*ε ^ 2 + ε) * h) (by linear_combination (-ε ^ 6 - 2*ε ^ 5 - ε ^ 4 + ε ^ 2 + ε) * h)
  have r8 : cls ((ε + ε ^ 2)) + cls ((ε + ε ^ 2)) + cls (ε ^ 3) = cls ((ε + ε ^ 2) ^ 2) + cls (ε ^ 2) :=
    five_term_of (x' := ε) (y' := ε ^ 2) (w := -(ε + ε ^ 2)) (w' := (ε + ε ^ 2) ^ 3)
      (by linear_combination (1) * h) (by linear_combination (ε ^ 3 + ε ^ 2 + 1) * h)
      (by linear_combination (ε ^ 3 + 2*ε ^ 2 + ε + 1) * h) (by linear_combination (-ε ^ 5 - 2*ε ^ 4 + ε ^ 2 + 1) * h)
      (IsUnit.of_mul_eq_one (a := _) (-(ε + ε ^ 2) ^ 4) (by linear_combination (ε ^ 7 + 4*ε ^ 6 + 5*ε ^ 5 + 2*ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h))
      (IsUnit.of_mul_eq_one (a := _) (-(ε + ε ^ 2) ^ 3) (by linear_combination (ε ^ 7 + 4*ε ^ 6 + 5*ε ^ 5 + 2*ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h))
      (by linear_combination (ε ^ 2 + ε) * h) (by linear_combination (ε) * h) (by linear_combination (-ε ^ 4 - ε ^ 3 + ε ^ 2) * h)
  have r9 : cls (ε) + cls (ε ^ 2) + cls (ε ^ 3) = cls (ε ^ 3) + cls (ε ^ 5) :=
    five_term_of (x' := (ε + ε ^ 2)) (y' := (ε + ε ^ 2) ^ 3) (w := (ε + ε ^ 2) ^ 2) (w' := -ε)
      (by linear_combination (1) * h) (by linear_combination (ε ^ 6 + 2*ε ^ 5 + ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h)
      (by linear_combination (-ε ^ 4 - ε ^ 3 + 1) * h) (by linear_combination (ε ^ 4 + 2*ε ^ 3 + ε ^ 2 + ε + 1) * h)
      (IsUnit.of_mul_eq_one (a := _) ((ε + ε ^ 2) ^ 5) (by linear_combination (-ε ^ 8 - 3*ε ^ 7 - 2*ε ^ 6 + ε ^ 5 + ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h))
      (IsUnit.of_mul_eq_one (a := _) ((ε + ε ^ 2) ^ 4) (by linear_combination (-ε ^ 8 - 3*ε ^ 7 - 2*ε ^ 6 + ε ^ 5 + ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h))
      (by linear_combination (ε ^ 2) * h) (by linear_combination (-ε ^ 2) * h) (by linear_combination (-ε ^ 2 + ε) * h)
  have r10 : cls (ε ^ 2) + cls (ε ^ 3) + cls (ε ^ 2) = cls (ε ^ 5) + cls (ε ^ 5) :=
    five_term_of (x' := (ε + ε ^ 2) ^ 2) (y' := (ε + ε ^ 2) ^ 5) (w := (ε + ε ^ 2)) (w' := -ε ^ 4)
      (by linear_combination (ε ^ 3 + ε ^ 2 + 1) * h) (by linear_combination (ε ^ 12 + 4*ε ^ 11 + 6*ε ^ 10 + 5*ε ^ 9 + 4*ε ^ 8 + 3*ε ^ 7 + 2*ε ^ 6 + 2*ε ^ 5 + ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h)
      (by linear_combination (-ε ^ 4 - ε + 1) * h) (by linear_combination (ε ^ 11 + 4*ε ^ 10 + 6*ε ^ 9 + 5*ε ^ 8 + 4*ε ^ 7 + 3*ε ^ 6 + 2*ε ^ 5 + 2*ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h)
      (IsUnit.of_mul_eq_one (a := _) ((ε + ε ^ 2) ^ 3) (by linear_combination (-ε ^ 5 - 2*ε ^ 4 + ε ^ 2 + 1) * h))
      (IsUnit.of_mul_eq_one (a := _) ((ε + ε ^ 2) ^ 4) (by linear_combination (-ε ^ 10 - 3*ε ^ 9 - 3*ε ^ 8 - ε ^ 7 + ε ^ 6 + 2*ε ^ 5 + ε ^ 4 + ε ^ 3 + ε ^ 2 + 1) * h))
      (by linear_combination (ε ^ 6 + ε ^ 5 + ε ^ 3) * h) (by linear_combination (-ε) * h) (by linear_combination (ε ^ 5 + ε ^ 4) * h)
  have key : pretzelClass ε + (6 : ℕ) • cls ε + (cls ε + cls (ε ^ 5)) =
      (3 : ℤ) • ((cls (-(ε + ε ^ 2) ^ 4) + cls (ε ^ 3) + cls ((ε + ε ^ 2) ^ 2)) - (cls (-(ε + ε ^ 2)) + cls (ε))) + (2 : ℤ) • ((cls (-(ε + ε ^ 2)) + cls (ε ^ 2) + cls ((ε + ε ^ 2))) - (cls (-ε) + cls (ε))) + (1 : ℤ) • ((cls (-(ε + ε ^ 2)) + cls (-(ε + ε ^ 2) ^ 4) + cls (-ε)) - (cls ((ε + ε ^ 2) ^ 5) + cls ((ε + ε ^ 2) ^ 3))) + (-1 : ℤ) • ((cls (-(ε + ε ^ 2)) + cls (-ε ^ 4) + cls ((ε + ε ^ 2) ^ 5)) - (cls (ε ^ 3) + cls (-(ε + ε ^ 2)))) + (4 : ℤ) • ((cls (-ε) + cls ((ε + ε ^ 2) ^ 5) + cls (ε ^ 3)) - (cls (-(ε + ε ^ 2) ^ 4) + cls ((ε + ε ^ 2) ^ 2))) + (-1 : ℤ) • ((cls (-ε) + cls (ε ^ 3) + cls ((ε + ε ^ 2))) - (cls (-ε ^ 4) + cls (ε ^ 2))) + (-2 : ℤ) • ((cls ((ε + ε ^ 2) ^ 5) + cls (ε ^ 2) + cls ((ε + ε ^ 2) ^ 3)) - (cls ((ε + ε ^ 2) ^ 3) + cls ((ε + ε ^ 2)))) + (1 : ℤ) • ((cls ((ε + ε ^ 2) ^ 3) + cls (ε) + cls ((ε + ε ^ 2) ^ 2)) - (cls ((ε + ε ^ 2) ^ 2) + cls ((ε + ε ^ 2)))) + (-1 : ℤ) • ((cls ((ε + ε ^ 2)) + cls ((ε + ε ^ 2)) + cls (ε ^ 3)) - (cls ((ε + ε ^ 2) ^ 2) + cls (ε ^ 2))) + (11 : ℤ) • ((cls (ε) + cls (ε ^ 2) + cls (ε ^ 3)) - (cls (ε ^ 3) + cls (ε ^ 5))) + (-6 : ℤ) • ((cls (ε ^ 2) + cls (ε ^ 3) + cls (ε ^ 2)) - (cls (ε ^ 5) + cls (ε ^ 5))) := by
    simp only [pretzelClass]; abel
  rw [key, sub_eq_zero.mpr r0, sub_eq_zero.mpr r1, sub_eq_zero.mpr r2, sub_eq_zero.mpr r3, sub_eq_zero.mpr r4, sub_eq_zero.mpr r5, sub_eq_zero.mpr r6, sub_eq_zero.mpr r7, sub_eq_zero.mpr r8, sub_eq_zero.mpr r9, sub_eq_zero.mpr r10]
  simp

end Eps

/-- **The pretzel class against the `5₂` class.** For a root `y` of
`y³ − 2y² + 3y − 1` and `ε = y² − y + 1`: `6 · (2[−ε] + [ε²] + 3[y]) = 0` in `P(F)`. -/
theorem six_smul_pretzelClass_add_fiveTwo {y : F} (hy : y ^ 3 - 2 * y ^ 2 + 3 * y - 1 = 0) :
    (6 : ℕ) • (pretzelClass (y ^ 2 - y + 1) + fiveTwoClass y) = 0 := by
  rw [fiveTwoClass_eq_six_smul hy]
  exact six_smul_pretzelClass_add (eps_cubic hy)

/-- **Exact form against the `5₂` class.** For a root `y` of `y³ − 2y² + 3y − 1` and
`ε = y² − y + 1`: `2[−ε] + [ε²] + 3[y] + ([ε] + [1 − ε]) = 0` in `P(F)`. -/
theorem pretzelClass_add_fiveTwo_eq_neg_refl {y : F}
    (hy : y ^ 3 - 2 * y ^ 2 + 3 * y - 1 = 0) :
    pretzelClass (y ^ 2 - y + 1) + fiveTwoClass y +
      (cls (y ^ 2 - y + 1) + cls (1 - (y ^ 2 - y + 1))) = 0 := by
  have h := eps_cubic hy
  rw [fiveTwoClass_eq_six_smul hy, one_sub_eps h]
  exact pretzelClass_add_eq_neg_refl h

/-- **Bundled statement of `prop:pre-archimedean-pretzel-237-bloch-class`.** For `ε` a root
of `w³ + w² − 1` in a commutative ring: (1) the saddle equation `w = (1 + w)²(1 − w)` of
the pretzel potential is that cubic, and the other sign gives `w³ + w² − 2w − 1`; (2) the pretzel class `2[−ε] + [ε²]` lies in `B(F)`;
(3) `6 · (2[−ε] + [ε²] + 6[ε]) = 0` in `P(F)`; (4) exactly,
`2[−ε] + [ε²] + 6[ε] + ([ε] + [1 − ε]) = 0` in `P(F)`. -/
theorem pretzel_bloch_class_statement {ε : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) :
    (∀ w : F, w = (1 + w) ^ 2 * (1 - w) → w ^ 3 + w ^ 2 - 1 = 0) ∧
    (∀ w : F, w = -((1 + w) ^ 2 * (1 - w)) → w ^ 3 + w ^ 2 - 2 * w - 1 = 0) ∧
    pretzelClass ε ∈ BlochGroup F ∧
    (6 : ℕ) • (pretzelClass ε + (6 : ℕ) • cls ε) = 0 ∧
    pretzelClass ε + (6 : ℕ) • cls ε + (cls ε + cls (1 - ε)) = 0 :=
  ⟨fun _ hw => pretzel_saddle_cubic hw, fun _ hw => pretzel_saddle_cubic_neg hw,
    pretzelClass_mem_blochGroup h,
    six_smul_pretzelClass_add h, by rw [one_sub_eps h]; exact pretzelClass_add_eq_neg_refl h⟩

end

end QOU.Archimedean.PretzelBloch

#print axioms QOU.Archimedean.PretzelBloch.pretzel_bloch_class_statement
#print axioms QOU.Archimedean.PretzelBloch.six_smul_pretzelClass_add_fiveTwo
#print axioms QOU.Archimedean.PretzelBloch.pretzelClass_add_fiveTwo_eq_neg_refl
