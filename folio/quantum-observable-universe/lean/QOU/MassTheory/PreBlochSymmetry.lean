import QOU.MassTheory.TriangulationBlochClass

/-!
# The symmetry relations of the pre-Bloch group over a commutative ring

In the pre-Bloch group `P(F)` put `σ(x) = [x] + [1 − x]` (`reflSum`) and
`⟨x⟩ = [x] + [x⁻¹]` (`invSum`). Dupont and Sah, and Suslin, prove for a field that `σ(x)` does
not depend on `x`, that `⟨·⟩` is multiplicative with values in the `2`-torsion, and that both
vanish when the field is algebraically closed, so that `[x] = −[x⁻¹] = −[1 − x] = [1 − x⁻¹]`.
Here `F` is any commutative ring, and each statement asks only for the units that occur in it.

* `reflSum_eq`: `σ(x) = σ(y)` for every admissible pair. The five-term relations at `(x, y)` and
  `(1 − y, 1 − x)` have three terms in common.
* `invSum_mul`: `⟨a⟩ + ⟨b⟩ = ⟨ab⟩` when `a, b, 1 − a, 1 − b, 1 − ab` are units. The arguments `y/x`
  and `(1 − x)/(1 − y)` of a five-term relation can be prescribed, and the third is their product.
* `invSum_sq`, `two_smul_invSum`: `⟨b²⟩ = 0` and `2⟨b⟩ = 0` when `b` and `1 − b²` are units.
* `three_smul_reflSum`: `3σ(x) = ⟨x⟩ + ⟨1 − x⟩ + ⟨1 − x⁻¹⟩`; `six_smul_reflSum`: `6σ(x) = 0`.
* `two_smul_reflSum_of_phi6`: `2σ(ζ) = 0` if `ζ² − ζ + 1 = 0`; `reflSum_of_phi6`: `σ(ζ) = 0` if
  moreover `−1` is a square.
* `cls_one_sub_inv_of_sq`: `[1 − x⁻¹] = [x]` when `x` is a square and `σ(x) = 0`.

-- Ref: [suslin1991] Suslin, K_3 of a field, and the Bloch group, Trudy Mat. Inst. Steklova 183 (1991) 217-239.
-- Ref: [dupont-sah1982] Dupont, Sah, Scissors congruences II, J. Pure Appl. Algebra 25 (1982) 159-195.
-/

namespace QOU.Archimedean.PreBlochSymmetry

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.TriangulationBlochClass

noncomputable section

variable {F : Type*} [CommRing F] [Nontrivial F] [DecidableEq F]

omit [Nontrivial F] [DecidableEq F] in
theorem inverse_eq {a b : F} (h : a * b = 1) : Ring.inverse a = b := by
  have ha : IsUnit a := IsUnit.of_mul_eq_one (a := a) b h
  calc Ring.inverse a = Ring.inverse a * (a * b) := by rw [h, mul_one]
    _ = b := by rw [← mul_assoc, Ring.inverse_mul_cancel _ ha, one_mul]

/-- The five-term relation with its three composite arguments given by their equations:
`t = y/x`, `s = (1 − x)/(1 − y)`, and the fourth argument is `t·s`. -/
theorem five_term {x y t s : F} (h : Admissible x y) (ht : t * x = y)
    (hs : s * (1 - y) = 1 - x) : cls x + cls t + cls s = cls y + cls (t * s) := by
  have e := three_eq_two h
  obtain ⟨hx, -, hy, hy1, -⟩ := h
  have eX := Ring.mul_inverse_cancel x hx
  have eY := Ring.mul_inverse_cancel y hy
  have eB := Ring.mul_inverse_cancel _ hy1
  have h3 : y * Ring.inverse x = t := by linear_combination (-Ring.inverse x) * ht + t * eX
  have h5 : (1 - x) * Ring.inverse (1 - y) = s := by
    linear_combination (-Ring.inverse (1 - y)) * hs + s * eB
  have hw : (1 - Ring.inverse y) * (-(y * Ring.inverse (1 - y))) = 1 := by
    linear_combination Ring.inverse (1 - y) * eY + eB
  have h4 : (1 - Ring.inverse x) * Ring.inverse (1 - Ring.inverse y) = t * s := by
    rw [inverse_eq hw, ← h3, ← h5]
    linear_combination (y * Ring.inverse (1 - y)) * eX
  rwa [h3, h4, h5] at e

theorem cls_one : cls (1 : F) = 0 := by
  simp [cls, gen]

/-- `σ(x) = [x] + [1 − x]`. -/
def reflSum (x : F) : PreBloch F := cls x + cls (1 - x)

/-- `⟨x⟩ = [x] + [x⁻¹]`. -/
def invSum (x : F) : PreBloch F := cls x + cls (Ring.inverse x)

theorem reflSum_one_sub (x : F) : reflSum (1 - x) = reflSum x := by
  simp only [reflSum, sub_sub_cancel, add_comm]

theorem invSum_eq {x x' : F} (h : x * x' = 1) : invSum x = cls x + cls x' := by
  rw [invSum, inverse_eq h]

theorem invSum_inv {x x' : F} (h : x * x' = 1) : invSum x' = invSum x := by
  rw [invSum_eq h, invSum_eq ((mul_comm _ _).trans h), add_comm]

omit [Nontrivial F] [DecidableEq F] in
theorem Admissible.symm {x y : F} (h : Admissible x y) : Admissible y x :=
  ⟨h.2.2.1, h.2.2.2.1, h.1, h.2.1, by simpa using h.2.2.2.2.neg⟩

/-- **`[x] + [1 − x]` does not depend on `x`.** -/
theorem reflSum_eq {x y : F} (h : Admissible x y) : reflSum x = reflSum y := by
  obtain ⟨hx, hx1, hy, hy1, he⟩ := id h
  have eX := Ring.mul_inverse_cancel x hx
  have eB := Ring.mul_inverse_cancel _ hy1
  have e1 := five_term h (t := y * Ring.inverse x) (s := (1 - x) * Ring.inverse (1 - y))
    (by linear_combination y * eX) (by linear_combination (1 - x) * eB)
  have h' : Admissible (1 - y) (1 - x) :=
    ⟨hy1, by simpa using hy, hx1, by simpa using hx, by simpa using he⟩
  have e2 := five_term h' (t := (1 - x) * Ring.inverse (1 - y)) (s := y * Ring.inverse x)
    (by linear_combination (1 - x) * eB) (by linear_combination y * eX)
  rw [mul_comm ((1 - x) * _)] at e2
  unfold reflSum
  linear_combination (norm := module) e1 - e2

/-- **`⟨a⟩ + ⟨b⟩ = ⟨ab⟩`.** -/
theorem invSum_mul {a b : F} (ha : IsUnit a) (hb : IsUnit b) (ha1 : IsUnit (1 - a))
    (hb1 : IsUnit (1 - b)) (hab : IsUnit (1 - a * b)) :
    invSum a + invSum b = invSum (a * b) := by
  obtain ⟨d, hd⟩ := hab.exists_right_inv
  obtain ⟨a', ha'⟩ := ha.exists_right_inv
  obtain ⟨b', hb'⟩ := hb.exists_right_inv
  have hdu : IsUnit d := IsUnit.of_mul_eq_one (a := _) (1 - a * b) ((mul_comm _ _).trans hd)
  have e1 : 1 - (1 - b) * d = b * (1 - a) * d := by linear_combination -hd
  have e2 : 1 - a * ((1 - b) * d) = (1 - a) * d := by linear_combination -hd
  have h : Admissible ((1 - b) * d) (a * ((1 - b) * d)) := by
    refine ⟨hb1.mul hdu, ?_, ha.mul (hb1.mul hdu), ?_, ?_⟩
    · rw [e1]; exact (hb.mul ha1).mul hdu
    · rw [e2]; exact ha1.mul hdu
    · rw [show (1 - b) * d - a * ((1 - b) * d) = (1 - a) * ((1 - b) * d) by ring]
      exact ha1.mul (hb1.mul hdu)
  have r1 := five_term h (t := a) (s := b) rfl (by rw [e1, e2]; ring)
  have r2 := five_term (Admissible.symm h) (t := a') (s := b')
    (by linear_combination ((1 - b) * d) * ha')
    (by rw [e1, e2]; linear_combination ((1 - a) * d) * hb')
  rw [invSum_eq ha', invSum_eq hb',
    invSum_eq (show a * b * (a' * b') = 1 by linear_combination (b * b') * ha' + hb')]
  linear_combination (norm := module) r1 + r2

/-- **`2⟨b⟩ = 0`**, given one unit `a` with `1 − a` and `1 − ab` units: `⟨a⟩ + ⟨b⟩ = ⟨ab⟩` and
`⟨ab⟩ + ⟨b⁻¹⟩ = ⟨a⟩`. -/
theorem two_smul_invSum_of_aux {a b : F} (ha : IsUnit a) (hb : IsUnit b) (ha1 : IsUnit (1 - a))
    (hb1 : IsUnit (1 - b)) (hab : IsUnit (1 - a * b)) : (2 : ℕ) • invSum b = 0 := by
  obtain ⟨c, hc⟩ := hb.exists_right_inv
  have hc' : IsUnit c := IsUnit.of_mul_eq_one (a := _) b ((mul_comm _ _).trans hc)
  have e : a * b * c = a := by linear_combination a * hc
  have r1 := invSum_mul ha hb ha1 hb1 hab
  have r2 := invSum_mul (ha.mul hb) hc' hab
    (by rw [show 1 - c = -(1 - b) * c by linear_combination -hc]; exact hb1.neg.mul hc')
    (by rwa [e])
  rw [e, invSum_inv hc] at r2
  linear_combination (norm := module) r1 + r2

section Square

variable {b : F} (hb : IsUnit b) (hb2 : IsUnit (1 - b ^ 2))
include hb hb2

omit [Nontrivial F] [DecidableEq F] hb in
theorem isUnit_one_sub_of_sq : IsUnit (1 - b) :=
  isUnit_of_mul_isUnit_left (y := 1 + b) (by convert hb2 using 1; ring)

/-- **`⟨b²⟩ = 0`**: `⟨b²⟩ + ⟨b⁻¹⟩ = ⟨b⟩`. -/
theorem invSum_sq : invSum (b ^ 2) = 0 := by
  obtain ⟨c, hc⟩ := hb.exists_right_inv
  have hc' : IsUnit c := IsUnit.of_mul_eq_one (a := _) b ((mul_comm _ _).trans hc)
  have h1 := isUnit_one_sub_of_sq hb2
  have e : b ^ 2 * c = b := by linear_combination b * hc
  have h := invSum_mul (hb.pow 2) hc' hb2
    (by rw [show 1 - c = -(1 - b) * c by linear_combination -hc]; exact h1.neg.mul hc')
    (by rwa [e])
  rw [e, invSum_inv hc] at h
  exact add_eq_right.1 h

/-- **`2⟨b⟩ = 0`.** -/
theorem two_smul_invSum : (2 : ℕ) • invSum b = 0 := by
  have h1 := isUnit_one_sub_of_sq hb2
  have h := invSum_mul hb hb h1 h1 (by rwa [← sq])
  rw [← sq, invSum_sq hb hb2] at h
  rwa [two_nsmul]

end Square

/-- `σ(x) = σ(x⁻¹)`. -/
theorem reflSum_inv {x x' : F} (h : x * x' = 1) (hx : IsUnit (1 - x ^ 2)) :
    reflSum x' = reflSum x := by
  have hu : IsUnit x := IsUnit.of_mul_eq_one (a := _) x' h
  have hu' : IsUnit x' := IsUnit.of_mul_eq_one (a := _) x ((mul_comm _ _).trans h)
  have h1 := isUnit_one_sub_of_sq hx
  refine reflSum_eq ⟨hu', ?_, hu, h1, ?_⟩
  · rw [show 1 - x' = -(1 - x) * x' by linear_combination -h]; exact h1.neg.mul hu'
  · rw [show x' - x = (1 - x ^ 2) * x' by linear_combination x * h]; exact hx.mul hu'

section Orbit

variable {x : F} (h1 : IsUnit x) (h2 : IsUnit (1 - x ^ 2)) (h3 : IsUnit (1 - (1 - x) ^ 2))
include h1 h2 h3

/-- **`3σ(x) = ⟨x⟩ + ⟨1 − x⟩ + ⟨1 − x⁻¹⟩`.** -/
theorem three_smul_reflSum :
    (3 : ℕ) • reflSum x = invSum x + invSum (1 - x) + invSum (1 - Ring.inverse x) := by
  have h1' := isUnit_one_sub_of_sq h2
  obtain ⟨a, ha⟩ := h1.exists_right_inv
  obtain ⟨b, hb⟩ := h1'.exists_right_inv
  have r1 := reflSum_inv ha h2
  have r2 := reflSum_inv hb h3
  rw [reflSum_one_sub] at r2
  rw [inverse_eq ha, invSum_eq ha, invSum_eq hb,
    invSum_eq (show (1 - a) * (1 - b) = 1 by linear_combination a * hb + b * ha)]
  simp only [reflSum] at r1 r2 ⊢
  linear_combination (norm := module) -r1 - r2

/-- **`6σ(x) = 0`.** -/
theorem six_smul_reflSum (h4 : IsUnit (1 - (1 - Ring.inverse x) ^ 2)) :
    (6 : ℕ) • reflSum x = 0 := by
  have h1' := isUnit_one_sub_of_sq h2
  have hi : IsUnit (1 - Ring.inverse x) := by
    rw [show 1 - Ring.inverse x = -(1 - x) * Ring.inverse x by
      linear_combination -Ring.mul_inverse_cancel x h1]
    exact h1'.neg.mul h1.ringInverse
  rw [show 6 = 2 * 3 from rfl, mul_smul, three_smul_reflSum h1 h2 h3, smul_add, smul_add,
    two_smul_invSum h1 h2, two_smul_invSum h1' h3, two_smul_invSum hi h4]
  simp

end Orbit

section SixthRoot

variable {ζ : F} (h : ζ ^ 2 - ζ + 1 = 0)
include h

theorem reflSum_phi6 : reflSum ζ = invSum ζ := by
  rw [reflSum, invSum_eq (show ζ * (1 - ζ) = 1 by linear_combination -h)]

/-- **`2σ(ζ) = 0`** for a root `ζ` of `x² − x + 1`, as soon as `F` has one unit `a` with `1 − a`
and `1 − aζ` units. -/
theorem two_smul_reflSum_of_phi6 {a : F} (ha : IsUnit a) (ha1 : IsUnit (1 - a))
    (hab : IsUnit (1 - a * ζ)) : (2 : ℕ) • reflSum ζ = 0 := by
  have hz : ζ * (1 - ζ) = 1 := by linear_combination -h
  rw [reflSum_phi6 h]
  exact two_smul_invSum_of_aux ha (IsUnit.of_mul_eq_one (a := _) _ hz) ha1
    (IsUnit.of_mul_eq_one (a := _) ζ ((mul_comm _ _).trans hz)) hab

/-- **`σ(ζ) = 0`** when `ζ² − ζ + 1 = 0` and `−1` is a square: `ζ = (iζ²)²`. -/
theorem reflSum_of_phi6 {i : F} (hi : i ^ 2 = -1) : reflSum ζ = 0 := by
  have hz : ζ * (1 - ζ) = 1 := by linear_combination -h
  have hu : IsUnit ζ := IsUnit.of_mul_eq_one (a := _) _ hz
  have e : ζ = (i * ζ ^ 2) ^ 2 := by linear_combination (-ζ ^ 4) * hi + (ζ ^ 2 + ζ) * h
  rw [reflSum_phi6 h, e]
  refine invSum_sq ((IsUnit.of_mul_eq_one (a := _) (-i) (by linear_combination -hi)).mul (hu.pow 2)) ?_
  rw [← e]
  exact IsUnit.of_mul_eq_one (a := _) ζ ((mul_comm _ _).trans hz)

end SixthRoot

/-- **The symmetry `[1 − x⁻¹] = [x]`** for a square `x = b²` with `σ(x) = 0`. -/
theorem cls_one_sub_inv_of_sq {b x' : F} (h : b ^ 2 * x' = 1) (h2 : IsUnit (1 - (b ^ 2) ^ 2))
    (hσ : reflSum (b ^ 2) = 0) :
    cls (1 - x') = cls (b ^ 2) ∧ cls x' = -cls (b ^ 2) ∧ cls (1 - b ^ 2) = -cls (b ^ 2) := by
  have hu : IsUnit (b ^ 2) := IsUnit.of_mul_eq_one (a := _) _ h
  have r1 := reflSum_inv h h2
  have r2 := invSum_sq (isUnit_pow_iff two_ne_zero |>.1 hu) (isUnit_one_sub_of_sq h2)
  rw [invSum_eq h] at r2
  rw [hσ] at r1
  simp only [reflSum] at r1 hσ
  refine ⟨?_, ?_, ?_⟩
  · linear_combination (norm := module) r1 - r2
  · linear_combination (norm := module) r2
  · linear_combination (norm := module) hσ

end

end QOU.Archimedean.PreBlochSymmetry
