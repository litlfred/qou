import QOU.Nuclear.NoGluonLeastAction

/-!
# The order of the states of the nucleon core with one pair

A pair of quark strands carries colour and isospin. It can be active in colour (the octet, a gluon), in isospin (the
triplet), or in both. The core `V³` is joined to the pair so that the whole is colourless and has isospin `1/2`.

* `isoWays`: the Clebsch–Gordan rule for the number of ways to join two isospins, put in as a definition.
* `pairAction q g t`: the colour factor with `g` octets times the isospin factor with a pair of isospin `t/2`.
* `pairAction_values`: the four values `χ`, `χ + 1`, `χ²`, `χ (χ + 1)`, with `χ = 2 - 3h⁴ - h⁶`.
* `pair_order`: for `1 ≤ q ≤ 7/5` the state with no active pair is least and the one active in both is greatest. The
  triplet comes before the octet exactly when `χ + 1 < χ²`; this holds for `q ≤ 13/10` and is reversed for `q ≥ 4/3`.

That these numbers are the full trace of the paper is a reading, as in `NoGluonLeastAction`. No measured value is used.
-/

namespace QOU.ActivePairOrder

open QOU.NoGluonLeastAction QOU.QBeta.GluonVertexPurePower

/-- The number of ways to join isospins `a/2` and `b/2` to `c/2`: one if `|a - b| ≤ c ≤ a + b` with the right parity. -/
def isoWays (a b c : ℕ) : ℕ := if a ≤ b + c ∧ b ≤ a + c ∧ c ≤ a + b ∧ (a + b + c) % 2 = 0 then 1 else 0

variable {R : Type*} [CommRing R]

/-- The action of the core with `g` octets and a pair of isospin `t/2`, for total isospin `1/2`. The core is `χ` on quarks of
isospin `1/2` and `1` on quarks of isospin `3/2`. -/
noncomputable def pairAction (q : R) (g t : ℕ) : R :=
  wordAction (s q 3) 1 g * (isoWays 1 t 1 * s q 3 + isoWays 3 t 1)

theorem pairAction_values (q : R) :
    pairAction q 0 0 = s q 3 ∧ pairAction q 0 2 = s q 3 + 1 ∧ pairAction q 1 0 = s q 3 * s q 3 ∧
      pairAction q 1 2 = s q 3 * (s q 3 + 1) := by
  simp [pairAction, wordAction, ways, isoWays]

variable [LinearOrder R] [IsStrictOrderedRing R]

theorem step_bounds {q : R} (hq : IsUnit q) (h1 : 1 ≤ q) :
    (10 * q ≤ 13 → 1690 * step q ≤ 897) ∧ (4 ≤ 3 * q → 7 ≤ 12 * step q) := by
  have hp : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  have hq0 : 0 < q := by linarith
  have hp0 : 0 < Ring.inverse q := pos_of_mul_pos_right (by rw [hp]; exact one_pos) hq0.le
  unfold step
  constructor <;> intro h
  · nlinarith
  · nlinarith

/-- **The order of the four states.** -/
theorem pair_order {q : R} (hq : IsUnit q) (h1 : 1 ≤ q) (h2 : 5 * q ≤ 7) :
    pairAction q 0 0 < pairAction q 0 2 ∧ pairAction q 0 0 < pairAction q 1 0 ∧
      pairAction q 0 2 < pairAction q 1 2 ∧ pairAction q 1 0 < pairAction q 1 2 ∧
      (pairAction q 0 2 < pairAction q 1 0 ↔ s q 3 + 1 < s q 3 * s q 3) ∧
      (10 * q ≤ 13 → pairAction q 0 2 < pairAction q 1 0) ∧
      (4 ≤ 3 * q → pairAction q 1 0 < pairAction q 0 2) := by
  obtain ⟨v1, v2, v3, v4⟩ := pairAction_values q
  have hc := chi_core hq
  have hs := small_step hq h1 h2
  have c1 : 1 < s q 3 := by rw [hc]; linarith
  obtain ⟨b1, b2⟩ := step_bounds hq h1
  have h0 : 0 ≤ step q := by
    have hp : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
    unfold step; nlinarith
  rw [v1, v2, v3, v4]
  refine ⟨by linarith, by nlinarith, by nlinarith, by nlinarith, Iff.rfl, fun h => ?_, fun h => ?_⟩
  · have b := b1 h
    have x2 : 100 * step q ^ 2 ≤ 29 := by nlinarith
    have x4 : 100 * step q ^ 4 ≤ 9 := by nlinarith [sq_nonneg (step q)]
    have x6 : 100 * step q ^ 6 ≤ 3 := by
      have : step q ^ 6 = step q ^ 2 * step q ^ 4 := by ring
      nlinarith [sq_nonneg (step q), sq_nonneg (step q ^ 2)]
    have : 170 ≤ 100 * s q 3 := by rw [hc]; linarith
    nlinarith
  · have b := b2 h
    have x2 : 49 ≤ 144 * step q ^ 2 := by nlinarith
    have x4 : 2401 ≤ 20736 * step q ^ 4 := by nlinarith [sq_nonneg (step q)]
    have x6 : 117649 ≤ 2985984 * step q ^ 6 := by
      have : step q ^ 6 = step q ^ 2 * step q ^ 4 := by ring
      nlinarith [sq_nonneg (step q), sq_nonneg (step q ^ 2)]
    have : 1000 * s q 3 ≤ 1614 := by rw [hc]; linarith
    nlinarith

/-- **The order of the states**: by the number of gluons, and, with one pair, by what the pair is active in. -/
theorem active_pair_order {q : R} (hq : IsUnit q) (h1 : 1 ≤ q) (h2 : 5 * q ≤ 7) :
    StrictMono (wordAction (s q 3) 1) ∧
      (pairAction q 0 0 = s q 3 ∧ pairAction q 0 2 = s q 3 + 1 ∧ pairAction q 1 0 = s q 3 * s q 3 ∧
        pairAction q 1 2 = s q 3 * (s q 3 + 1)) ∧ s q 3 = 2 - 3 * step q ^ 4 - step q ^ 6 ∧
      pairAction q 0 0 < pairAction q 0 2 ∧ pairAction q 0 0 < pairAction q 1 0 ∧
      pairAction q 0 2 < pairAction q 1 2 ∧ pairAction q 1 0 < pairAction q 1 2 ∧
      (pairAction q 0 2 < pairAction q 1 0 ↔ s q 3 + 1 < s q 3 * s q 3) ∧
      (10 * q ≤ 13 → pairAction q 0 2 < pairAction q 1 0) ∧
      (4 ≤ 3 * q → pairAction q 1 0 < pairAction q 0 2) :=
  ⟨core_strictMono hq h1 h2, pairAction_values q, chi_core hq, pair_order hq h1 h2⟩

end QOU.ActivePairOrder
