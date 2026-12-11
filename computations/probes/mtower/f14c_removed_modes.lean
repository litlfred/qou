import Mathlib.Tactic

/-!
# M_tower F14c: binding from removed modes — the decisive inequalities

Probe-side Lean for `computations/probes/mtower/f14c_removed_modes_probe.py` (bean `qou-5a9z`, register
`briefs/f14c_removed_modes_register.md`), written before the numerics (owner rule #10604, formalise first).

Set-up. A level of the production slot functional is `ln det X`, `X = 1 + ε M`, `M ⪰ 0`. Grounding (Dirichlet-
clamping) a set `D` of sites deletes those rows and columns; by the Schur identity the energy removed is
`ln det X − ln det X_RR = −ln det (Y_DD)`, `Y = X⁻¹`, `0 < Y ⪯ 1`. In terms of the entries of `Y`:

* `removal_one_nonneg` (L1, one site): `0 < y ≤ 1 → 0 ≤ −ln y`.
* `removal_two_nonneg` (L1, two sites): for a positive-definite 2×2 block with diagonal `≤ 1`,
  `0 ≤ −ln (y_ii y_jj − y_ij²)`.
* `two_site_excess` (L2): `−ln det Y_{ij} = (−ln y_ii) + (−ln y_jj) + (−ln (1 − r²))`,
  `r² = y_ij² / (y_ii y_jj)`, and `two_site_excess_nonneg`: the last term is `≥ 0`. Two clamps on one nucleon
  are super-additive.
* `stretch_nonpos`: since the removed energy is `≥ 0`, the stretch-orientation binding
  `F(nucleus) − Σ F(pieces) = −E_rem` is `≤ 0`: removed modes cannot give the stretch-rule binding.
* `same_site_subpairwise`, `distinct_site_superpairwise` (L3): the ratio algebra of the register.
-/

namespace QOU.MTowerF14c

open Real

/-- L1, one site. -/
theorem removal_one_nonneg {y : ℝ} (hy : 0 < y) (hy1 : y ≤ 1) : 0 ≤ -Real.log y := by
  have := Real.log_nonpos hy.le hy1
  linarith

/-- L1, two sites: the 2×2 principal block of `Y` has determinant in `(0, 1]`. -/
theorem removal_two_nonneg {a b c : ℝ} (ha : 0 < a) (_hb : 0 < b) (ha1 : a ≤ 1) (hb1 : b ≤ 1)
    (hdet : 0 < a * b - c ^ 2) : 0 ≤ -Real.log (a * b - c ^ 2) := by
  have h1 : a * b - c ^ 2 ≤ 1 := by
    have : a * b ≤ 1 := by nlinarith
    nlinarith [sq_nonneg c]
  have := Real.log_nonpos hdet.le h1
  linarith

/-- L2: the two-site removal splits into the two one-site removals plus the excess `−ln(1 − r²)`. -/
theorem two_site_excess {a b c : ℝ} (ha : 0 < a) (hb : 0 < b) (hdet : 0 < a * b - c ^ 2) :
    -Real.log (a * b - c ^ 2) = -Real.log a + -Real.log b + -Real.log (1 - c ^ 2 / (a * b)) := by
  have hab : 0 < a * b := mul_pos ha hb
  have hr : 0 < 1 - c ^ 2 / (a * b) := by
    rw [sub_pos, div_lt_one hab]; linarith
  have : a * b - c ^ 2 = a * b * (1 - c ^ 2 / (a * b)) := by
    field_simp
  rw [this, Real.log_mul hab.ne' hr.ne', Real.log_mul ha.ne' hb.ne']
  ring

theorem two_site_excess_nonneg {a b c : ℝ} (ha : 0 < a) (hb : 0 < b) (hdet : 0 < a * b - c ^ 2) :
    0 ≤ -Real.log (1 - c ^ 2 / (a * b)) := by
  have hab : 0 < a * b := mul_pos ha hb
  have hr : 0 < 1 - c ^ 2 / (a * b) := by
    rw [sub_pos, div_lt_one hab]; linarith
  have hr1 : 1 - c ^ 2 / (a * b) ≤ 1 := by
    have : 0 ≤ c ^ 2 / (a * b) := div_nonneg (sq_nonneg c) hab.le
    linarith
  have := Real.log_nonpos hr.le hr1
  linarith

/-- The slot functional is a positive combination of levels (`h > 0`), so a nonnegative removed energy at
every level gives a nonpositive stretch-orientation binding. -/
theorem stretch_nonpos {ι : Type*} (s : Finset ι) (h : ℝ) (hh : 0 < h) (Erem : ι → ℝ)
    (hE : ∀ m ∈ s, 0 ≤ Erem m) : -(h * ∑ m ∈ s, Erem m) ≤ 0 := by
  have : 0 ≤ ∑ m ∈ s, Erem m := Finset.sum_nonneg hE
  have : 0 ≤ h * ∑ m ∈ s, Erem m := mul_nonneg hh.le this
  linarith

/-- L3, same contact site for every partner: `E(A) = A b` against the pairwise sum `A (A−1) b`. -/
theorem same_site_subpairwise (A : ℕ) (hA : 2 ≤ A) {b : ℝ} (hb : 0 ≤ b) :
    (A : ℝ) * b ≤ ((A.choose 2 : ℕ) : ℝ) * (2 * b) := by
  have hc : ((A.choose 2 : ℕ) : ℝ) * 2 = (A : ℝ) * ((A : ℝ) - 1) := by
    rw [Nat.cast_choose_two]; ring
  have h1 : (1 : ℝ) ≤ (A : ℝ) - 1 := by
    have : (2 : ℝ) ≤ A := by exact_mod_cast hA
    linarith
  have hA0 : (0 : ℝ) ≤ A := by positivity
  calc (A : ℝ) * b = (A : ℝ) * b * 1 := by ring
    _ ≤ (A : ℝ) * b * ((A : ℝ) - 1) := mul_le_mul_of_nonneg_left h1 (mul_nonneg hA0 hb)
    _ = ((A.choose 2 : ℕ) : ℝ) * 2 * b := by rw [hc]; ring
    _ = ((A.choose 2 : ℕ) : ℝ) * (2 * b) := by ring

/-- L3, distinct contact sites (A = 3): each nucleon loses two sites, `E(3) = 3 (2b + u)`, against the
pairwise sum `3 · E(2) = 3 · 2b`; super-pairwise by exactly `3u ≥ 0`. -/
theorem distinct_site_superpairwise {b u : ℝ} (hu : 0 ≤ u) : 3 * (2 * b) ≤ 3 * (2 * b + u) := by
  linarith

end QOU.MTowerF14c
