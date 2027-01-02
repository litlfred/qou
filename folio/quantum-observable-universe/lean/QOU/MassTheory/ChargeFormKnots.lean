import QOU.Core.ChargeForm
import QOU.Core.ExtendedBlochTurn

/-!
# The charge forms of the knots `4₁` and `5₂`

Two charge forms (`QOU.Core.ChargeForm`) with a point over every commutative ring that has the units they
need. The logarithms are integer vectors, so no function is evaluated.

* `fig8`: the charge form of the braid word `(σ₁ σ₂⁻¹)²`, whose closure is `4₁`. It has one line for each of
  the six regions and five tiles for each of the four crossings. The form is read off the word.
  `fig8Point` is a point over every ring with `ζ² − ζ + 1 = 0` in which `2` and `1 + ζ` are units.
* `fiveTwo`: the charge form of the double sum for `5₂` in `TwistKnotNahm`, with the shapes `X`, `XY`, `X/Y`,
  the multiplicities `3, −1, −1` and the form `diag(0, −5)`. `fiveTwoPoint` is a point over every ring with
  `ε³ + ε² = 1` in which `1 + ε²` is a unit.
* `fig8_mem`, `fiveTwo_mem`: both classes are in the extended Bloch group.

That the closure of the word is `4₁`, and that the double sum is an invariant of `5₂`, are not proved here.

-- Ref: [cho-murakami2013] Cho, Murakami, Optimistic limits of the colored Jones polynomials, J. Korean Math. Soc. 50 (2013) 641-693.
-- Ref: [masbaum2003] Masbaum, Skein-theoretical derivation of some formulas of Habiro, Algebr. Geom. Topol. 3 (2003) 537-556, Thm 3.2.
-/

set_option autoImplicit false

namespace QOU.Archimedean.ChargeFormKnots

open QOU.Core.ExtendedBlochRing QOU.Core.ChargeForm

noncomputable section

variable {R : Type*} [CommRing R]

/-! ### Logarithms in a lattice of units -/

/-- **The logarithms of a family of units**: the vector `n` is the logarithm of `∏_i v_i ^ n_i`. -/
def latticeLog {n : ℕ} (v : Fin n → Rˣ) (S : Subgroup Rˣ) : LogData R (Fin n → ℤ) where
  ex := AddMonoidHom.mk' (fun e => Additive.ofMul (∏ i, v i ^ e i)) fun e e' => by
    rw [← ofMul_mul, ← Finset.prod_mul_distrib]
    exact congrArg _ (Finset.prod_congr rfl fun i _ => zpow_add _ _ _)
  sgn := S

/-- The unit with a given logarithm. -/
def mono {n : ℕ} (v : Fin n → Rˣ) (e : Fin n → ℤ) : Rˣ := ∏ i, v i ^ e i

theorem isLog_mono {n : ℕ} (v : Fin n → Rˣ) (S : Subgroup Rˣ) (e : Fin n → ℤ) :
    (latticeLog v S).IsLog e (mono v e : R) := ⟨1, one_mem _, by rw [one_mul]; rfl⟩

theorem mono_mul {n : ℕ} (v : Fin n → Rˣ) {e : Fin n → ℤ} (g h : Fin n → ℕ) (hg : ∀ i, e i + g i = h i) :
    (mono v e : R) * ∏ i, (v i : R) ^ g i = ∏ i, (v i : R) ^ h i := by
  have h1 : mono v e * ∏ i, v i ^ g i = ∏ i, v i ^ h i := by
    rw [mono, ← Finset.prod_mul_distrib]
    exact Finset.prod_congr rfl fun i _ => by
      rw [← zpow_natCast, ← zpow_natCast, ← zpow_add, hg]
  simpa using congrArg Units.val h1

/-- A logarithm of `1 − z`, by an identity without denominators. -/
theorem isLog_compl {n : ℕ} {v : Fin n → Rˣ} {S : Subgroup Rˣ} (e f : Fin n → ℤ) (g h k : Fin n → ℕ)
    (hh : ∀ i, e i + g i = h i) (hk : ∀ i, f i + g i = k i)
    (H : ∏ i, (v i : R) ^ k i = ∏ i, (v i : R) ^ g i - ∏ i, (v i : R) ^ h i) :
    (latticeLog v S).IsLog f (1 - (mono v e : R)) := by
  refine (isLog_mono v S f).congr ?_
  have hu : IsUnit (∏ i, (v i : R) ^ g i) := by
    have h1 : ((∏ i, v i ^ g i : Rˣ) : R) = ∏ i, (v i : R) ^ g i := by simp
    exact h1 ▸ Units.isUnit _
  refine hu.mul_right_cancel ?_
  rw [mono_mul v g k hk, H, sub_mul, one_mul, mono_mul v g h hh]

/-! ### `4₁` from the braid word `(σ₁ σ₂⁻¹)²` -/

/-- **The crossings of the closed braid `(σ₁ σ₂⁻¹)²`.** The regions are `0` on the left, `1, 2` between the
first two strands, `3, 4` between the last two, and `5` on the right. A crossing has its left region at
`j`, the region below at `k`, its right region at `l` and the region above at `m`. -/
def fig8Crossings : Fin 4 → Crossing (Fin 6) :=
  ![⟨0, 1, 3, 2, 1⟩, ⟨2, 3, 5, 4, -1⟩, ⟨0, 2, 4, 1, 1⟩, ⟨1, 4, 5, 3, -1⟩]

/-- **The charge form of `4₁`.** -/
def fig8 : ChargeForm (Fin 4 × Fin 5) (Fin 6) := diagram fig8Crossings

/-- The logarithms of the six regions, on the units `ζ`, `2`, `1 + ζ`. -/
def fig8U : Fin 6 → Fin 3 → ℤ :=
  ![![0, 0, 0], ![1, 1, 0], ![4, 0, 1], ![4, 1, 0], ![0, 0, 1], ![-1, 0, 0]]

/-- The logarithms of the twenty shapes. -/
def fig8E : Fin 4 → Fin 5 → Fin 3 → ℤ :=
  ![![![0, 1, -1], ![3, 0, 0], ![-1, 0, -1], ![4, 0, 1], ![1, 1, 0]],
    ![![-1, 0, -1], ![-5, -1, 0], ![-1, -1, 0], ![-4, 0, 0], ![0, 1, -1]],
    ![![-1, -1, 1], ![-4, 0, 0], ![-5, -1, 0], ![1, 1, 0], ![4, 0, 1]],
    ![![-5, -1, 0], ![-1, 0, -1], ![-4, 0, -1], ![3, 0, 0], ![-1, -1, 1]]]

/-- The logarithms of the twenty complements. -/
def fig8F : Fin 4 → Fin 5 → Fin 3 → ℤ :=
  ![![![-16, 0, -1], ![0, 1, 0], ![-5, 1, -1], ![1, 1, 0], ![4, 0, 1]],
    ![![-5, 1, -1], ![-1, -1, 1], ![0, -1, 1], ![5, 0, 1], ![2, 0, -1]],
    ![![1, -1, 0], ![5, 0, 1], ![5, -1, 1], ![4, 0, 1], ![1, 1, 0]],
    ![![5, -1, 1], ![1, 1, -1], ![0, 1, -1], ![0, 1, 0], ![1, -1, 0]]]

theorem fig8_tileLog (a : Fin 4 × Fin 5) : fig8.tileLog fig8U a = fig8E a.1 a.2 := by
  revert a
  decide +kernel

theorem fig8_rows (k : Fin 6) :
    ∑ a : Fin 4 × Fin 5, (fig8.s a * fig8.l a k) • fig8F a.1 a.2 = ∑ j, fig8.B k j • fig8U j := by
  revert k
  decide +kernel

section Fig8

variable {ζ : R} (h : ζ ^ 2 - ζ + 1 = 0) (two w : Rˣ) (h2 : (two : R) = 2) (hw : (w : R) = 1 + ζ)

/-- The units `ζ`, `2`, `1 + ζ`. -/
def gens : Fin 3 → Rˣ :=
  ![⟨ζ, 1 - ζ, by linear_combination -h, by linear_combination -h⟩, two, w]

include h2 hw in
theorem fig8_compl (S : Subgroup Rˣ) (x : Fin 4) (i : Fin 5) :
    (latticeLog (gens h two w) S).IsLog (fig8F x i) (1 - (mono (gens h two w) (fig8E x i) : R)) := by
  have gens_z : ((gens h two w 0 : Rˣ) : R) = ζ := rfl
  have gens_two : ((gens h two w 1 : Rˣ) : R) = 2 := h2
  have gens_w : ((gens h two w 2 : Rˣ) : R) = 1 + ζ := hw
  fin_cases x <;> fin_cases i
  · exact isLog_compl _ _ ![16, 0, 1] ![16, 1, 0] ![0, 0, 0] (by decide) (by decide) (by
      simp only [Fin.prod_univ_three, gens_z, gens_two, gens_w]
      change ζ ^ 0 * 2 ^ 0 * (1 + ζ) ^ 0 =
        ζ ^ 16 * 2 ^ 0 * (1 + ζ) ^ 1 - ζ ^ 16 * 2 ^ 1 * (1 + ζ) ^ 0
      linear_combination ((1) * ζ ^ 0 + (1) * ζ ^ 1 + (-1) * ζ ^ 3 + (-1) * ζ ^ 4 + (1) * ζ ^ 6 + (1) * ζ ^ 7 + (-1) * ζ ^ 9 + (-1) * ζ ^ 10 + (1) * ζ ^ 12 + (1) * ζ ^ 13 + (-1) * ζ ^ 15) * h)
  · exact isLog_compl _ _ ![0, 0, 0] ![3, 0, 0] ![0, 1, 0] (by decide) (by decide) (by
      simp only [Fin.prod_univ_three, gens_z, gens_two, gens_w]
      change ζ ^ 0 * 2 ^ 1 * (1 + ζ) ^ 0 =
        ζ ^ 0 * 2 ^ 0 * (1 + ζ) ^ 0 - ζ ^ 3 * 2 ^ 0 * (1 + ζ) ^ 0
      linear_combination ((1) * ζ ^ 0 + (1) * ζ ^ 1) * h)
  · exact isLog_compl _ _ ![5, 0, 1] ![4, 0, 0] ![0, 1, 0] (by decide) (by decide) (by
      simp only [Fin.prod_univ_three, gens_z, gens_two, gens_w]
      change ζ ^ 0 * 2 ^ 1 * (1 + ζ) ^ 0 =
        ζ ^ 5 * 2 ^ 0 * (1 + ζ) ^ 1 - ζ ^ 4 * 2 ^ 0 * (1 + ζ) ^ 0
      linear_combination ((2) * ζ ^ 0 + (2) * ζ ^ 1 + (-2) * ζ ^ 3 + (-1) * ζ ^ 4) * h)
  · exact isLog_compl _ _ ![0, 0, 0] ![4, 0, 1] ![1, 1, 0] (by decide) (by decide) (by
      simp only [Fin.prod_univ_three, gens_z, gens_two, gens_w]
      change ζ ^ 1 * 2 ^ 1 * (1 + ζ) ^ 0 =
        ζ ^ 0 * 2 ^ 0 * (1 + ζ) ^ 0 - ζ ^ 4 * 2 ^ 0 * (1 + ζ) ^ 1
      linear_combination ((-1) * ζ ^ 0 + (1) * ζ ^ 1 + (2) * ζ ^ 2 + (1) * ζ ^ 3) * h)
  · exact isLog_compl _ _ ![0, 0, 0] ![1, 1, 0] ![4, 0, 1] (by decide) (by decide) (by
      simp only [Fin.prod_univ_three, gens_z, gens_two, gens_w]
      change ζ ^ 4 * 2 ^ 0 * (1 + ζ) ^ 1 =
        ζ ^ 0 * 2 ^ 0 * (1 + ζ) ^ 0 - ζ ^ 1 * 2 ^ 1 * (1 + ζ) ^ 0
      linear_combination ((-1) * ζ ^ 0 + (1) * ζ ^ 1 + (2) * ζ ^ 2 + (1) * ζ ^ 3) * h)
  · exact isLog_compl _ _ ![5, 0, 1] ![4, 0, 0] ![0, 1, 0] (by decide) (by decide) (by
      simp only [Fin.prod_univ_three, gens_z, gens_two, gens_w]
      change ζ ^ 0 * 2 ^ 1 * (1 + ζ) ^ 0 =
        ζ ^ 5 * 2 ^ 0 * (1 + ζ) ^ 1 - ζ ^ 4 * 2 ^ 0 * (1 + ζ) ^ 0
      linear_combination ((2) * ζ ^ 0 + (2) * ζ ^ 1 + (-2) * ζ ^ 3 + (-1) * ζ ^ 4) * h)
  · exact isLog_compl _ _ ![5, 1, 0] ![0, 0, 0] ![4, 0, 1] (by decide) (by decide) (by
      simp only [Fin.prod_univ_three, gens_z, gens_two, gens_w]
      change ζ ^ 4 * 2 ^ 0 * (1 + ζ) ^ 1 =
        ζ ^ 5 * 2 ^ 1 * (1 + ζ) ^ 0 - ζ ^ 0 * 2 ^ 0 * (1 + ζ) ^ 0
      linear_combination ((1) * ζ ^ 0 + (1) * ζ ^ 1 + (-1) * ζ ^ 3) * h)
  · exact isLog_compl _ _ ![1, 1, 0] ![0, 0, 0] ![1, 0, 1] (by decide) (by decide) (by
      simp only [Fin.prod_univ_three, gens_z, gens_two, gens_w]
      change ζ ^ 1 * 2 ^ 0 * (1 + ζ) ^ 1 =
        ζ ^ 1 * 2 ^ 1 * (1 + ζ) ^ 0 - ζ ^ 0 * 2 ^ 0 * (1 + ζ) ^ 0
      linear_combination ((1) * ζ ^ 0) * h)
  · exact isLog_compl _ _ ![4, 0, 0] ![0, 0, 0] ![9, 0, 1] (by decide) (by decide) (by
      simp only [Fin.prod_univ_three, gens_z, gens_two, gens_w]
      change ζ ^ 9 * 2 ^ 0 * (1 + ζ) ^ 1 =
        ζ ^ 4 * 2 ^ 0 * (1 + ζ) ^ 0 - ζ ^ 0 * 2 ^ 0 * (1 + ζ) ^ 0
      linear_combination ((1) * ζ ^ 0 + (1) * ζ ^ 1 + (-1) * ζ ^ 3 + (-2) * ζ ^ 4 + (-1) * ζ ^ 5 + (1) * ζ ^ 6 + (2) * ζ ^ 7 + (1) * ζ ^ 8) * h)
  · exact isLog_compl _ _ ![0, 0, 1] ![0, 1, 0] ![2, 0, 0] (by decide) (by decide) (by
      simp only [Fin.prod_univ_three, gens_z, gens_two, gens_w]
      change ζ ^ 2 * 2 ^ 0 * (1 + ζ) ^ 0 =
        ζ ^ 0 * 2 ^ 0 * (1 + ζ) ^ 1 - ζ ^ 0 * 2 ^ 1 * (1 + ζ) ^ 0
      linear_combination ((1) * ζ ^ 0) * h)
  · exact isLog_compl _ _ ![1, 1, 0] ![0, 0, 1] ![2, 0, 0] (by decide) (by decide) (by
      simp only [Fin.prod_univ_three, gens_z, gens_two, gens_w]
      change ζ ^ 2 * 2 ^ 0 * (1 + ζ) ^ 0 =
        ζ ^ 1 * 2 ^ 1 * (1 + ζ) ^ 0 - ζ ^ 0 * 2 ^ 0 * (1 + ζ) ^ 1
      linear_combination ((1) * ζ ^ 0) * h)
  · exact isLog_compl _ _ ![4, 0, 0] ![0, 0, 0] ![9, 0, 1] (by decide) (by decide) (by
      simp only [Fin.prod_univ_three, gens_z, gens_two, gens_w]
      change ζ ^ 9 * 2 ^ 0 * (1 + ζ) ^ 1 =
        ζ ^ 4 * 2 ^ 0 * (1 + ζ) ^ 0 - ζ ^ 0 * 2 ^ 0 * (1 + ζ) ^ 0
      linear_combination ((1) * ζ ^ 0 + (1) * ζ ^ 1 + (-1) * ζ ^ 3 + (-2) * ζ ^ 4 + (-1) * ζ ^ 5 + (1) * ζ ^ 6 + (2) * ζ ^ 7 + (1) * ζ ^ 8) * h)
  · exact isLog_compl _ _ ![5, 1, 0] ![0, 0, 0] ![10, 0, 1] (by decide) (by decide) (by
      simp only [Fin.prod_univ_three, gens_z, gens_two, gens_w]
      change ζ ^ 10 * 2 ^ 0 * (1 + ζ) ^ 1 =
        ζ ^ 5 * 2 ^ 1 * (1 + ζ) ^ 0 - ζ ^ 0 * 2 ^ 0 * (1 + ζ) ^ 0
      linear_combination ((1) * ζ ^ 0 + (1) * ζ ^ 1 + (-1) * ζ ^ 3 + (-1) * ζ ^ 4 + (-2) * ζ ^ 5 + (-1) * ζ ^ 6 + (1) * ζ ^ 7 + (2) * ζ ^ 8 + (1) * ζ ^ 9) * h)
  · exact isLog_compl _ _ ![0, 0, 0] ![1, 1, 0] ![4, 0, 1] (by decide) (by decide) (by
      simp only [Fin.prod_univ_three, gens_z, gens_two, gens_w]
      change ζ ^ 4 * 2 ^ 0 * (1 + ζ) ^ 1 =
        ζ ^ 0 * 2 ^ 0 * (1 + ζ) ^ 0 - ζ ^ 1 * 2 ^ 1 * (1 + ζ) ^ 0
      linear_combination ((-1) * ζ ^ 0 + (1) * ζ ^ 1 + (2) * ζ ^ 2 + (1) * ζ ^ 3) * h)
  · exact isLog_compl _ _ ![0, 0, 0] ![4, 0, 1] ![1, 1, 0] (by decide) (by decide) (by
      simp only [Fin.prod_univ_three, gens_z, gens_two, gens_w]
      change ζ ^ 1 * 2 ^ 1 * (1 + ζ) ^ 0 =
        ζ ^ 0 * 2 ^ 0 * (1 + ζ) ^ 0 - ζ ^ 4 * 2 ^ 0 * (1 + ζ) ^ 1
      linear_combination ((-1) * ζ ^ 0 + (1) * ζ ^ 1 + (2) * ζ ^ 2 + (1) * ζ ^ 3) * h)
  · exact isLog_compl _ _ ![5, 1, 0] ![0, 0, 0] ![10, 0, 1] (by decide) (by decide) (by
      simp only [Fin.prod_univ_three, gens_z, gens_two, gens_w]
      change ζ ^ 10 * 2 ^ 0 * (1 + ζ) ^ 1 =
        ζ ^ 5 * 2 ^ 1 * (1 + ζ) ^ 0 - ζ ^ 0 * 2 ^ 0 * (1 + ζ) ^ 0
      linear_combination ((1) * ζ ^ 0 + (1) * ζ ^ 1 + (-1) * ζ ^ 3 + (-1) * ζ ^ 4 + (-2) * ζ ^ 5 + (-1) * ζ ^ 6 + (1) * ζ ^ 7 + (2) * ζ ^ 8 + (1) * ζ ^ 9) * h)
  · exact isLog_compl _ _ ![1, 0, 1] ![0, 0, 0] ![2, 1, 0] (by decide) (by decide) (by
      simp only [Fin.prod_univ_three, gens_z, gens_two, gens_w]
      change ζ ^ 2 * 2 ^ 1 * (1 + ζ) ^ 0 =
        ζ ^ 1 * 2 ^ 0 * (1 + ζ) ^ 1 - ζ ^ 0 * 2 ^ 0 * (1 + ζ) ^ 0
      linear_combination ((1) * ζ ^ 0) * h)
  · exact isLog_compl _ _ ![4, 0, 1] ![0, 0, 0] ![4, 1, 0] (by decide) (by decide) (by
      simp only [Fin.prod_univ_three, gens_z, gens_two, gens_w]
      change ζ ^ 4 * 2 ^ 1 * (1 + ζ) ^ 0 =
        ζ ^ 4 * 2 ^ 0 * (1 + ζ) ^ 1 - ζ ^ 0 * 2 ^ 0 * (1 + ζ) ^ 0
      linear_combination ((1) * ζ ^ 0 + (1) * ζ ^ 1 + (-1) * ζ ^ 3) * h)
  · exact isLog_compl _ _ ![0, 0, 0] ![3, 0, 0] ![0, 1, 0] (by decide) (by decide) (by
      simp only [Fin.prod_univ_three, gens_z, gens_two, gens_w]
      change ζ ^ 0 * 2 ^ 1 * (1 + ζ) ^ 0 =
        ζ ^ 0 * 2 ^ 0 * (1 + ζ) ^ 0 - ζ ^ 3 * 2 ^ 0 * (1 + ζ) ^ 0
      linear_combination ((1) * ζ ^ 0 + (1) * ζ ^ 1) * h)
  · exact isLog_compl _ _ ![1, 1, 0] ![0, 0, 1] ![2, 0, 0] (by decide) (by decide) (by
      simp only [Fin.prod_univ_three, gens_z, gens_two, gens_w]
      change ζ ^ 2 * 2 ^ 0 * (1 + ζ) ^ 0 =
        ζ ^ 1 * 2 ^ 1 * (1 + ζ) ^ 0 - ζ ^ 0 * 2 ^ 0 * (1 + ζ) ^ 1
      linear_combination ((1) * ζ ^ 0) * h)

/-- **A point of the charge form of `4₁`** over every commutative ring with `ζ² − ζ + 1 = 0` in which `2` and
`1 + ζ` are units. -/
def fig8Point (S : Subgroup Rˣ) : Point (latticeLog (gens h two w) S) fig8 where
  u := fig8U
  z a := mono (gens h two w) (fig8E a.1 a.2)
  f a := fig8F a.1 a.2
  hz a := by rw [fig8_tileLog]; exact isLog_mono _ _ _
  hf a := fig8_compl h two w h2 hw S a.1 a.2
  rows := fig8_rows

/-- **The class of the braid word is in the extended Bloch group.** -/
theorem fig8_mem (S : Subgroup Rˣ) :
    (fig8Point h two w h2 hw S).extClass ∈ ExtBloch (latticeLog (gens h two w) S) :=
  Point.extClass_mem _

end Fig8

/-! ### `5₂` from its double sum -/

/-- **The charge form of the double sum for `5₂`**: the shapes `X`, `XY`, `X/Y` with the multiplicities
`3, −1, −1`, and the form `diag(0, −5)`. -/
def fiveTwo : ChargeForm (Fin 3) (Fin 2) where
  l := ![![1, 0], ![1, 1], ![1, -1]]
  s := ![3, -1, -1]
  B := ![![0, 0], ![0, -5]]
  symm := by decide

section FiveTwo

variable {ε : R} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (x : Rˣ) (hx : (x : R) = 1 + ε ^ 2)

/-- The units `1 + ε²` and `ε`. -/
def gens52 : Fin 2 → Rˣ :=
  ![x, ⟨ε, ε + ε ^ 2, by linear_combination h, by linear_combination h⟩]

/-- The logarithms of `X = 1 + ε²` and `Y = ε²`. -/
def fiveTwoU : Fin 2 → Fin 2 → ℤ := ![![1, 0], ![0, 2]]

/-- The logarithms of the shapes. -/
def fiveTwoE : Fin 3 → Fin 2 → ℤ := ![![1, 0], ![1, 2], ![1, -2]]

/-- The logarithms of the complements `−ε²`, `ε⁸`, `−ε⁻²`, up to sign. -/
def fiveTwoF : Fin 3 → Fin 2 → ℤ := ![![0, 2], ![0, 8], ![0, -2]]

include hx in
theorem fiveTwo_compl (a : Fin 3) : (latticeLog (gens52 h x) (signs R)).IsLog (fiveTwoF a)
    (1 - (mono (gens52 h x) (fiveTwoE a) : R)) := by
  have g0 : ((gens52 h x 0 : Rˣ) : R) = 1 + ε ^ 2 := hx
  have g1 : ((gens52 h x 1 : Rˣ) : R) = ε := rfl
  have hu : IsUnit ε := (gens52 h x 1).isUnit
  fin_cases a
  · refine ((isLog_mono _ _ _).neg_right neg_one_mem_signs).congr ?_
    have e1 := mono_mul (gens52 h x) (e := ![0, 2]) ![0, 0] ![0, 2] (by decide)
    have e2 := mono_mul (gens52 h x) (e := ![1, 0]) ![0, 0] ![1, 0] (by decide)
    simp only [Fin.prod_univ_two, g0, g1] at e1 e2
    change -((mono (gens52 h x) ![0, 2] : Rˣ) : R) = 1 - ((mono (gens52 h x) ![1, 0] : Rˣ) : R)
    norm_num at e1 e2
    rw [e1, e2]
    ring
  · refine isLog_compl (fiveTwoE 1) (fiveTwoF 1) ![0, 0] ![1, 2] ![0, 8] (by decide) (by decide) ?_
    simp only [Fin.prod_univ_two, g0, g1]
    norm_num
    linear_combination ((1) * ε ^ 0 + (1) * ε ^ 3 + (-1) * ε ^ 4 + (1) * ε ^ 5) * h
  · refine ((isLog_mono _ _ _).neg_right neg_one_mem_signs).congr ?_
    have e1 := mono_mul (gens52 h x) (e := ![0, -2]) ![0, 2] ![0, 0] (by decide)
    have e2 := mono_mul (gens52 h x) (e := ![1, -2]) ![0, 2] ![1, 0] (by decide)
    simp only [Fin.prod_univ_two, g0, g1] at e1 e2
    change -((mono (gens52 h x) ![0, -2] : Rˣ) : R) = 1 - ((mono (gens52 h x) ![1, -2] : Rˣ) : R)
    norm_num at e1 e2
    refine (hu.pow 2).mul_right_cancel ?_
    linear_combination e2 - e1

/-- **A point of the charge form of `5₂`** over every commutative ring with `ε³ + ε² = 1` in which `1 + ε²`
is a unit. -/
def fiveTwoPoint : Point (latticeLog (gens52 h x) (signs R)) fiveTwo where
  u := fiveTwoU
  z a := mono (gens52 h x) (fiveTwoE a)
  f := fiveTwoF
  hz a := by
    have e : ∀ a, fiveTwo.tileLog fiveTwoU a = fiveTwoE a := by decide +kernel
    rw [e]
    exact isLog_mono _ _ _
  hf := fiveTwo_compl h x hx
  rows := by decide +kernel

/-- **The class of the double sum for `5₂` is in the extended Bloch group.** -/
theorem fiveTwo_mem :
    (fiveTwoPoint h x hx).extClass ∈ ExtBloch (latticeLog (gens52 h x) (signs R)) :=
  Point.extClass_mem _

end FiveTwo

end

end QOU.Archimedean.ChargeFormKnots
