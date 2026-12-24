import QOU.Core.QGammaStep

/-!
# QOU.Core.QGammaAtlas — the q-Gamma atlas: sheets, poles, no accumulation

Owner, 2026-12-04 (Carl, tnz1 thread: "Holomorphic means no excluded points
and no accumulations"; the card's option "Γ atlas with poles", done here for
`Γ_q`). This is the continuation of `G_q(a) = Π_{k≥0}(1 − q^{k+1})/(1 − a q^k)`
(`QOU.Core.QGammaStep`) from the patch `0 ≤ a ≤ q` to every `a ≥ 0` except the
poles. With `a = q^x` this is `Γ_q` on `x ∈ ℝ` minus the poles `x = 0, −1, −2, …`.

* **Sheet `j`** (`sheetStep`): the points with `a·q^j ≤ q` and
  `c_j(a) = Π_{i<j}(1 − a qⁱ) ≠ 0`. On it the value is
  `G_q(a) = G_q(a qʲ)/c_j(a)`, the patch value at `a qʲ` divided by a polynomial.
* **Excluded points**: `a = q^{−i}`, the zeros of the `c_j`.
* **Overlaps**: two sheets agree (`sheet_agree`) by iterating the
  q-functional equation `G_q(qa) = (1 − a) G_q(a)` on cuts.
* **`qGammaAtlas_meromorphic`**: the atlas is single-valued (no branch cut),
  its excluded set is non-empty (`a = 1`, i.e. `x = 0`), and every bounded region
  `a ≤ B` meets only finitely many excluded points (`ExcludedDiscrete`). So `Γ_q`
  is *q-meromorphic*, not holomorphic. Its poles sit on one q-spiral and
  accumulate only at `a = ∞`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.QGammaAtlas

open QOU.Core.LawvereCut QOU.Core.ArchimedeanStep QOU.Core.Atlas QOU.Core.QGammaStep
open QOU.Core.OddPowerStep Finset

/-- Scaling preserves agreement. -/
theorem Agree.const_mul {s t : ℕ → ℚ} (c : ℚ) (h : Agree s t) :
    Agree (fun n => c * s n) (fun n => c * t n) := by
  intro ε hε
  obtain ⟨N, hN⟩ := h (ε / (|c| + 1)) (by positivity)
  refine ⟨N, fun n hn => ?_⟩
  have h1 := hN n hn
  have hc : 0 < |c| + 1 := by positivity
  rw [← mul_sub, abs_mul]
  calc |c| * |s n - t n| ≤ (|c| + 1) * (ε / (|c| + 1)) :=
        mul_le_mul (by linarith) h1 (abs_nonneg _) hc.le
    _ = ε := mul_div_cancel₀ ε hc.ne'

variable {q : ℚ}

/-- `c_j(a) = Π_{i<j}(1 − a qⁱ)`. -/
def c (q : ℚ) (j : ℕ) (a : ℚ) : ℚ := ∏ i ∈ range j, (1 - a * q ^ i)

/-- The sheet-`j` stages `Pₙ(a qʲ)/c_j(a)`. -/
def sheet (q : ℚ) (j : ℕ) (a : ℚ) (n : ℕ) : ℚ := P q (a * q ^ j) n / c q j a

/-- **Sheet `j` of `G_q`, in adelic form.** -/
def sheetStep (h0 : 0 < q) (h1 : q < 1) (j : ℕ) (a : ℚ) (ha0 : 0 ≤ a) (hj : a * q ^ j ≤ q)
    (hc : c q j a ≠ 0) : AdelicStep ℚ ℚ where
  tower := unitTower (sheet q j a)
  real := RingHom.id ℚ
  rate n := gRate q n / |c q j a|
  tail n m hnm := by
    show |sheet q j a m - sheet q j a n| ≤ gRate q n / |c q j a|
    rw [sheet, sheet, ← sub_div, abs_div]
    exact div_le_div_of_nonneg_right
      (abs_P_sub_le h0 h1 (mul_nonneg ha0 (pow_nonneg h0.le j)) hj hnm) (abs_nonneg _)
  rate_small ε hε := by
    have hcp : 0 < |c q j a| := abs_pos.mpr hc
    obtain ⟨n, hn⟩ := gRate_small h0 h1 (ε * |c q j a|) (by positivity)
    exact ⟨n, (div_lt_iff₀ hcp).mpr hn⟩

/-- One step along the q-spiral: sheets `j` and `j + 1` agree. -/
theorem sheet_agree_succ (h0 : 0 < q) (h1 : q < 1) {j : ℕ} {a : ℚ} (ha0 : 0 ≤ a)
    (hj : a * q ^ j ≤ q) (hc : c q (j + 1) a ≠ 0) :
    Agree (sheet q j a) (sheet q (j + 1) a) := by
  have hcs : c q (j + 1) a = c q j a * (1 - a * q ^ j) := by rw [c, c, prod_range_succ]
  have hcj : c q j a ≠ 0 := by rw [hcs] at hc; exact left_ne_zero_of_mul hc
  have hfac : 1 - a * q ^ j ≠ 0 := by rw [hcs] at hc; exact right_ne_zero_of_mul hc
  have hfe := qgamma_fe_agree h0 h1 (mul_nonneg ha0 (pow_nonneg h0.le j)) hj
  have hpow : q * (a * q ^ j) = a * q ^ (j + 1) := by rw [pow_succ]; ring
  rw [hpow] at hfe
  have h2 := Agree.const_mul (c q (j + 1) a)⁻¹ hfe
  refine Agree.symm ?_
  convert h2 using 1
  · funext n; rw [sheet, div_eq_inv_mul]
  · funext n
    rw [sheet, hcs, mul_inv, div_eq_mul_inv, mul_assoc, ← mul_assoc (1 - a * q ^ j)⁻¹,
      inv_mul_cancel₀ hfac, one_mul, mul_comm]

/-- **Overlaps agree**: sheets `j ≤ k` agree at every point of both. -/
theorem sheet_agree (h0 : 0 < q) (h1 : q < 1) {j k : ℕ} (hjk : j ≤ k) {a : ℚ} (ha0 : 0 ≤ a)
    (hj : a * q ^ j ≤ q) (hc : c q k a ≠ 0) : Agree (sheet q j a) (sheet q k a) := by
  induction k, hjk using Nat.le_induction with
  | base => exact Agree.refl _
  | succ k hk ih =>
    have hcs : c q (k + 1) a = c q k a * (1 - a * q ^ k) := by rw [c, c, prod_range_succ]
    have hck : c q k a ≠ 0 := by rw [hcs] at hc; exact left_ne_zero_of_mul hc
    have hkq : a * q ^ k ≤ q := by
      have : q ^ k ≤ q ^ j := pow_le_pow_of_le_one h0.le h1.le hk
      nlinarith
    exact (ih hck).trans (sheet_agree_succ h0 h1 ha0 hkq hc)

/-- Points of the sheet `j` for `a ≥ 0`. -/
def dom (q : ℚ) (j : ℕ) (a : ℚ≥0) : Prop := (a : ℚ) * q ^ j ≤ q ∧ c q j a ≠ 0

/-- The poles `a = q^{−i}`. -/
def poles (q : ℚ) : Set ℚ≥0 := {a | ∃ i, (a : ℚ) * q ^ i = 1}

/-- **The q-Gamma atlas** on `a ≥ 0`. -/
def qGammaAtlas (h0 : 0 < q) (h1 : q < 1) : CutAtlas ℚ ℚ≥0 where
  Patch := ℕ
  dom j a := dom q j a
  step j a h := sheetStep h0 h1 j a a.2 h.1 h.2
  excluded := poles q
  covers a ha := by
    obtain ⟨j, hj⟩ := pow_small h1 (q / ((a : ℚ) + 1)) (div_pos h0 (by linarith [NNRat.cast_nonneg (α := ℚ) a]))
    refine ⟨j, ?_, ?_⟩
    · have ha : (0 : ℚ) ≤ a := a.2
      have h2 : q ^ j * ((a : ℚ) + 1) < q := (lt_div_iff₀ (by positivity)).mp hj
      nlinarith [pow_nonneg h0.le j]
    · rw [c, prod_ne_zero_iff]
      intro i _ hi
      exact ha ⟨i, by linarith⟩
  avoids j a h := by
    rintro ⟨i, hi⟩
    rcases lt_or_ge i j with hij | hij
    · exact h.2 (prod_eq_zero (mem_range.mpr hij) (by linarith))
    · have : q ^ i ≤ q ^ j := pow_le_pow_of_le_one h0.le h1.le hij
      have ha : (0 : ℚ) ≤ a := a.2
      nlinarith [h.1]
  jump _ _ _ := 0
  overlap j k a hj hk := by
    simp only [add_zero]
    show Agree (sheet q j a) (sheet q k a)
    rcases le_total j k with hjk | hkj
    · exact sheet_agree h0 h1 hjk a.2 hj.1 hk.2
    · exact (sheet_agree h0 h1 hkj a.2 hk.1 hj.2).symm

/-- `q^{−i} ≤ B` for only finitely many `i` (Bernoulli: `(1/q)ⁱ ≥ 1 + i(1/q − 1)`). -/
theorem poles_bounded (h0 : 0 < q) (h1 : q < 1) (B : ℚ) :
    {a ∈ poles q | (a : ℚ) ≤ B} ⊆ (fun i : ℕ => (⟨(q ^ i)⁻¹, by positivity⟩ : ℚ≥0)) ''
      (Set.Iio (⌈B / (q⁻¹ - 1)⌉₊ + 1)) := by
  rintro a ⟨⟨i, hi⟩, haB⟩
  have hqi : 0 < q ^ i := pow_pos h0 i
  have ha : (a : ℚ) = (q ^ i)⁻¹ := eq_inv_of_mul_eq_one_left hi
  refine ⟨i, ?_, NNRat.ext (by simp [ha])⟩
  have hr : 0 < q⁻¹ - 1 := by
    have : 1 < q⁻¹ := (one_lt_inv₀ h0).mpr h1
    linarith
  have hbern : 1 + (i : ℚ) * (q⁻¹ - 1) ≤ (q⁻¹) ^ i := by
    have := one_add_mul_le_pow (a := q⁻¹ - 1) (by linarith [hr]) i
    rwa [add_sub_cancel] at this
  rw [inv_pow] at hbern
  have hiB : (i : ℚ) ≤ B / (q⁻¹ - 1) := by
    rw [le_div_iff₀ hr]; linarith
  have := Nat.le_ceil (B / (q⁻¹ - 1))
  have : i ≤ ⌈B / (q⁻¹ - 1)⌉₊ := by exact_mod_cast hiB.trans this
  exact Set.mem_Iio.mpr (by omega)

/-- **`Γ_q` is q-meromorphic.** The atlas has no branch cut and at least one pole
(`a = 1`, i.e. `x = 0`), and its poles do not accumulate at any finite `a`. -/
theorem qGammaAtlas_meromorphic (h0 : 0 < q) (h1 : q < 1) :
    (qGammaAtlas h0 h1).SingleValued ∧ (qGammaAtlas h0 h1).excluded.Nonempty ∧
      (qGammaAtlas h0 h1).ExcludedDiscrete (fun a => (a : ℚ)) := by
  refine ⟨fun _ _ => Agree.refl _, ⟨1, 0, by simp⟩, fun B => ?_⟩
  exact ((Set.finite_Iio _).image _).subset (poles_bounded h0 h1 B)

/-- **Not holomorphic**: the excluded set is not empty. -/
theorem qGammaAtlas_not_holomorphic (h0 : 0 < q) (h1 : q < 1) :
    ¬ (qGammaAtlas h0 h1).Holomorphic := fun h => by
  obtain ⟨x, hx⟩ := (qGammaAtlas_meromorphic h0 h1).2.1
  rw [h.1] at hx
  exact hx

end QOU.Core.QGammaAtlas
