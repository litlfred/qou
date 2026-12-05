import QOU.Core.GammaStep
import Mathlib.Algebra.BigOperators.GroupWithZero.Finset

/-!
# QOU.Core.GammaAtlas — the classical Γ atlas on `ℚ`: sheets, poles at `0, −1, −2, …`

Owner, 2026-12-04 (Carl, tnz1 thread: "Holomorphic means no excluded points
and no accumulations"; the card's option "Γ atlas with poles"; "Go" 22:59Z). This is the
classical companion of `QOU.Core.QGammaAtlas`. `QOU.Core.GammaStep` puts `Γ(x)` on cuts at
every rational `x > 0` (Gauss products at `n = m^q`). Here the functional
equation `Γ(x+1) = xΓ(x)`, read backwards, continues it to every rational except
the poles.

* **`scaleStep`**: an adelic step divided by a non-zero rational is an adelic step,
  with stages `sᵢ/c` and rate `rᵢ/|c|`.
* **Sheet `j`** (`sheetStep`): the rationals with `x + j > 0` and
  `c_j(x) = x(x+1)⋯(x+j−1) ≠ 0`. On it `Γ(x) = Γ(x + j)/c_j(x)`. The denominator is
  `q = den x` and `p = num x + j·den x` (`P`).
* **Overlaps** (`sheet_agree`): sheets agree on overlaps by iterating
  `gammaStep_add_one_agree`, the functional equation on cuts.
* **`gammaAtlas_meromorphic`**: the atlas is single-valued, the poles are
  `{0, −1, −2, …}`, and every ball `|x| ≤ B` meets only finitely many of them. So Γ
  is meromorphic and not holomorphic (`gammaAtlas_not_holomorphic`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.GammaAtlas

open QOU.Core.LawvereCut QOU.Core.ArchimedeanStep QOU.Core.Atlas QOU.Core.GammaStep
open Finset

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

/-- **An adelic step divided by a non-zero rational.** -/
def scaleStep {R : Type*} [CommRing R] (S : AdelicStep R ℚ) (c : ℚ) (hc : c ≠ 0) :
    AdelicStep ℚ ℚ where
  tower := unitTower fun i => S.realStage i / c
  real := RingHom.id ℚ
  rate i := S.rate i / |c|
  tail n m hnm := by
    show |S.realStage m / c - S.realStage n / c| ≤ S.rate n / |c|
    rw [← sub_div, abs_div]
    exact div_le_div_of_nonneg_right (S.tail n m hnm) (abs_nonneg _)
  rate_small ε hε := by
    have hcp : 0 < |c| := abs_pos.mpr hc
    obtain ⟨n, hn⟩ := S.rate_small (ε * |c|) (by positivity)
    exact ⟨n, (div_lt_iff₀ hcp).mpr hn⟩

theorem scaleStep_realStage {R : Type*} [CommRing R] (S : AdelicStep R ℚ) (c : ℚ) (hc : c ≠ 0)
    (i : ℕ) : (scaleStep S c hc).realStage i = S.realStage i / c := rfl

/-! ## Sheets -/

/-- `c_j(x) = x(x+1)⋯(x+j−1)`. -/
def c (j : ℕ) (x : ℚ) : ℚ := ∏ i ∈ range j, (x + i)

/-- The numerator `num x + j·den x` of `x + j` over `den x`. -/
def P (x : ℚ) (j : ℕ) : ℕ := (x.num + j * x.den).natAbs

theorem den_mul (x : ℚ) (j : ℕ) : (x.den : ℚ) * (x + j) = x.num + j * x.den := by
  have h := Rat.mul_den_eq_num x
  rw [mul_add, mul_comm (x.den : ℚ) x, h, mul_comm]

theorem num_add_pos {x : ℚ} {j : ℕ} (h : 0 < x + j) : 0 < x.num + (j : ℤ) * x.den := by
  have h1 := den_mul x j
  have h2 : (0 : ℚ) < (x.den : ℚ) * (x + j) := mul_pos (by exact_mod_cast x.den_pos) h
  rw [h1] at h2
  exact_mod_cast h2

theorem hqx {x : ℚ} {j : ℕ} (h : 0 < x + j) : (x.den : ℚ) * (x + j) = (P x j : ℚ) := by
  rw [den_mul, P, Nat.cast_natAbs, abs_of_pos (num_add_pos h)]
  push_cast; ring

theorem P_succ {x : ℚ} {j : ℕ} (h : 0 < x + j) : P x (j + 1) = P x j + x.den := by
  have h1 := num_add_pos h
  have e : x.num + ((j + 1 : ℕ) : ℤ) * x.den = (x.num + (j : ℤ) * x.den) + (x.den : ℤ) := by
    push_cast; ring
  rw [P, P, e, Int.natAbs_add_of_nonneg h1.le (Int.natCast_nonneg _), Int.natAbs_natCast]

/-- The sheet-`j` stages `Γ-stage(x + j)/c_j(x)`. -/
def sheet (x : ℚ) (j : ℕ) (i : ℕ) : ℚ := gaussStage (x + j) (P x j) x.den (i + 1) / c j x

/-- **Sheet `j` of Γ, in adelic form.** -/
noncomputable def sheetStep (x : ℚ) (j : ℕ) (hpos : 0 < x + j) (hc : c j x ≠ 0) :
    AdelicStep ℚ ℚ :=
  scaleStep (gammaStep (x + j) (P x j) x.den hpos x.den_pos (hqx hpos)) (c j x) hc

theorem sheetStep_realStage (x : ℚ) (j : ℕ) (hpos : 0 < x + j) (hc : c j x ≠ 0) (i : ℕ) :
    (sheetStep x j hpos hc).realStage i = sheet x j i := rfl

/-- One step along the functional equation: sheets `j` and `j + 1` agree. -/
theorem sheet_agree_succ {x : ℚ} {j : ℕ} (hpos : 0 < x + j) (_hc : c (j + 1) x ≠ 0) :
    Agree (sheet x j) (sheet x (j + 1)) := by
  have hcs : c (j + 1) x = c j x * (x + j) := by rw [c, c, prod_range_succ]
  have hfac : x + j ≠ 0 := hpos.ne'
  have hfe := gammaStep_add_one_agree hpos x.den_pos (hqx hpos)
    (by push_cast; rw [← hqx hpos]; ring)
  have h2 := Agree.const_mul (c (j + 1) x)⁻¹ hfe
  refine Agree.symm ?_
  convert h2 using 1
  · funext i
    rw [sheet, gammaStep_realStage, P_succ hpos, div_eq_inv_mul]
    congr 2
    push_cast; ring
  · funext i
    rw [sheet, gammaStep_realStage, hcs, mul_inv, div_eq_mul_inv, mul_assoc,
      ← mul_assoc (x + j)⁻¹, inv_mul_cancel₀ hfac, one_mul, mul_comm]

/-- **Overlaps agree**: sheets `j ≤ k` agree at every point of both. -/
theorem sheet_agree {j k : ℕ} (hjk : j ≤ k) {x : ℚ} (hj : 0 < x + j) (hc : c k x ≠ 0) :
    Agree (sheet x j) (sheet x k) := by
  induction k, hjk using Nat.le_induction with
  | base => exact Agree.refl _
  | succ k hk ih =>
    have hcs : c (k + 1) x = c k x * (x + k) := by rw [c, c, prod_range_succ]
    have hck : c k x ≠ 0 := by rw [hcs] at hc; exact left_ne_zero_of_mul hc
    have hkpos : 0 < x + k := by
      have : (j : ℚ) ≤ k := by exact_mod_cast hk
      linarith
    exact (ih hck).trans (sheet_agree_succ hkpos hc)

/-! ## The atlas -/

/-- Points of sheet `j`. -/
def dom (j : ℕ) (x : ℚ) : Prop := 0 < x + j ∧ c j x ≠ 0

/-- The poles `0, −1, −2, …`. -/
def poles : Set ℚ := {x | ∃ n : ℕ, x = -n}

/-- **The Γ atlas** on `ℚ`. -/
noncomputable def gammaAtlas : CutAtlas ℚ ℚ where
  Patch := ℕ
  dom := dom
  step j x h := sheetStep x j h.1 h.2
  excluded := poles
  covers x hx := by
    refine ⟨⌈-x⌉₊ + 1, ?_, ?_⟩
    · have := Nat.le_ceil (-x)
      push_cast; linarith
    · rw [c, prod_ne_zero_iff]
      intro i _ hi
      exact hx ⟨i, by linarith⟩
  avoids j x h := by
    rintro ⟨n, rfl⟩
    rcases lt_or_ge n j with hnj | hnj
    · exact h.2 (prod_eq_zero (mem_range.mpr hnj) (by ring))
    · have : (j : ℚ) ≤ n := by exact_mod_cast hnj
      linarith [h.1]
  jump _ _ _ := 0
  overlap j k x hj hk := by
    simp only [add_zero]
    show Agree (sheet x j) (sheet x k)
    rcases le_total j k with hjk | hkj
    · exact sheet_agree hjk hj.1 hk.2
    · exact (sheet_agree hkj hk.1 hj.2).symm

theorem poles_bounded (B : ℚ) :
    {x ∈ poles | |x| ≤ B} ⊆ (fun n : ℕ => -(n : ℚ)) '' Set.Iio (⌈B⌉₊ + 1) := by
  rintro _ ⟨⟨n, rfl⟩, hB⟩
  refine ⟨n, ?_, rfl⟩
  rw [abs_neg, Nat.abs_cast] at hB
  have := (Nat.cast_le (α := ℚ)).mp (hB.trans (Nat.le_ceil B))
  exact Set.mem_Iio.mpr (by omega)

/-- **Γ is meromorphic on the atlas.** It is single-valued, it has poles (at `0`), and
they do not accumulate at any finite point. -/
theorem gammaAtlas_meromorphic :
    gammaAtlas.SingleValued ∧ gammaAtlas.excluded.Nonempty ∧
      gammaAtlas.ExcludedDiscrete (fun x => |x|) := by
  refine ⟨fun _ _ => Agree.refl _, ⟨0, 0, by simp⟩, fun B => ?_⟩
  exact ((Set.finite_Iio _).image _).subset (poles_bounded B)

theorem gammaAtlas_not_holomorphic : ¬ gammaAtlas.Holomorphic := fun h => by
  obtain ⟨x, hx⟩ := gammaAtlas_meromorphic.2.1
  rw [h.1] at hx
  exact hx

end QOU.Core.GammaAtlas
