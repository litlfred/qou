import QOU.MassTheory.MTower.SuqHaar
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# M_tower front F10 — Archimedean Jackson Moments & Symmetric `q`-Difference (`ℝ`): the archimedean step

The real-exponent lemma `rpow_inj`-style injectivity formerly in `QOU.Core.SuqHaarReal` was not algebraic (it
rests on `Real.rpow_le_rpow_left_iff`); it is back here, with the rest of the real-power content.

The real place enters through `jackson_moment_hasSum` (kept with it, because their statements or proofs are analytic or use it: `IsWoronowiczHaarSpectral`, `haar_moment`, `towerSum`, `summable_log_geom`, `towerSum_symm_qdiff`, `verma_qdim_hasSum`, `haar_vs_dilation_summand`, `bar_prefactor_iff`, `colour_weight_hasSum`). Every declaration whose statement and proof are algebraic lives in Core.

`bar_selects_rho` and `stabilisation_forces_framing` are in `QOU.MassTheory.MTower.SuqHaar`, stated
for any injective exponential; the real case is `bar_selects_rho (E := fun x : ℝ => q ^ x)
(fun _ _ h => rpow_inj_of_one_lt hq h)`.

Archimedean step: T2 jackson_moment_hasSum
-/

set_option autoImplicit false

namespace QOU.MTowerF10

/-- The real power `x ↦ q ^ x` is injective for `q > 1`: the instance that the F10c selections in
`QOU.MassTheory.MTower.SuqHaar` take as their injective exponential. -/
theorem rpow_inj_of_one_lt {q x y : ℝ} (hq : 1 < q) (h : q ^ x = q ^ y) : x = y :=
  le_antisymm ((Real.rpow_le_rpow_left_iff hq).mp h.le) ((Real.rpow_le_rpow_left_iff hq).mp h.ge)

theorem jackson_moment_hasSum {p : ℝ} (hp0 : 0 ≤ p) (hp1 : p < 1) (n : ℕ) :
    HasSum (fun k : ℕ => (1 - p) * p ^ k * (p ^ k) ^ n) ((1 - p) / (1 - p ^ (n + 1))) := by
  have hpn0 : 0 ≤ p ^ (n + 1) := pow_nonneg hp0 _
  have hpn1 : p ^ (n + 1) < 1 := pow_lt_one₀ hp0 hp1 (Nat.succ_ne_zero n)
  have hg := (hasSum_geometric_of_lt_one hpn0 hpn1).mul_left (1 - p)
  convert hg using 1
  funext k
  ring

/-- Woronowicz's theorem (1987; Klimyk–Schmüdgen §4.3), as a **named hypothesis**. -/
def IsWoronowiczHaarSpectral (p : ℝ) (haar : (ℝ → ℝ) → ℝ) : Prop :=
  ∀ g : ℝ → ℝ, Summable (fun k : ℕ => (1 - p) * p ^ k * g (p ^ k)) →
    haar g = ∑' k : ℕ, (1 - p) * p ^ k * g (p ^ k)

theorem haar_moment {p : ℝ} (hp0 : 0 ≤ p) (hp1 : p < 1) {haar : (ℝ → ℝ) → ℝ}
    (hW : IsWoronowiczHaarSpectral p haar) (n : ℕ) :
    haar (fun t => t ^ n) = (1 - p) / (1 - p ^ (n + 1)) := by
  have hs := jackson_moment_hasSum hp0 hp1 n
  rw [hW (fun t => t ^ n) hs.summable, hs.tsum_eq]

/-- The code's tower term: `F(x) = h Σₘ ln(1 + x q^{−(2m+1)}) = −Li₂^q(−x)`. -/
noncomputable def towerSum (q x : ℝ) : ℝ :=
  (q - q⁻¹) * ∑' m : ℕ, Real.log (1 + x * q⁻¹ ^ (2 * m + 1))

theorem summable_log_geom {q x : ℝ} (hq : 1 < q) (hx : 0 ≤ x) (j : ℕ) :
    Summable (fun m : ℕ => Real.log (1 + x * q⁻¹ ^ (2 * m + j))) := by
  have hu0 : 0 ≤ q⁻¹ := by positivity
  have hu1 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hg : Summable (fun m : ℕ => x * q⁻¹ ^ j * (q⁻¹ ^ 2) ^ m) :=
    (summable_geometric_of_lt_one (by positivity) (by nlinarith)).mul_left _
  refine Summable.of_nonneg_of_le (fun m => Real.log_nonneg (by
      have : 0 ≤ x * q⁻¹ ^ (2 * m + j) := by positivity
      linarith)) (fun m => ?_) hg
  have hpos : 0 < 1 + x * q⁻¹ ^ (2 * m + j) := by
    have : 0 ≤ x * q⁻¹ ^ (2 * m + j) := by positivity
    linarith
  calc Real.log (1 + x * q⁻¹ ^ (2 * m + j)) ≤ 1 + x * q⁻¹ ^ (2 * m + j) - 1 :=
        Real.log_le_sub_one_of_pos hpos
    _ = x * q⁻¹ ^ j * (q⁻¹ ^ 2) ^ m := by ring

/-- Cited result: arxiv-math-0311245v7#equation:51 (Fock–Goncharov 2009, eqs. (51)–(52)). -/
theorem towerSum_symm_qdiff {q x : ℝ} (hq : 1 < q) (hx : 0 ≤ x) :
    towerSum q (q * x) - towerSum q (x / q) = (q - q⁻¹) * Real.log (1 + x) := by
  have hq0 : q ≠ 0 := by positivity
  set b : ℕ → ℝ := fun m => Real.log (1 + x * q⁻¹ ^ (2 * m)) with hb
  have hqu : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0
  have hA : ∀ m : ℕ, Real.log (1 + q * x * q⁻¹ ^ (2 * m + 1)) = b m := by
    intro m
    simp only [hb]
    congr 2
    linear_combination (x * q⁻¹ ^ (2 * m)) * hqu
  have hB : ∀ m : ℕ, Real.log (1 + x / q * q⁻¹ ^ (2 * m + 1)) = b (m + 1) := by
    intro m
    simp only [hb]
    congr 2
    rw [div_eq_mul_inv]
    ring
  have hbs : Summable b := by
    have := summable_log_geom hq hx 0
    simpa only [add_zero] using this
  unfold towerSum
  simp_rw [hA, hB]
  rw [hbs.tsum_eq_zero_add]
  simp [hb]
  ring

theorem verma_qdim_hasSum {q : ℝ} (hq : 1 < q) :
    HasSum (fun m : ℕ => q⁻¹ ^ (2 * m + 1)) (1 / (q - q⁻¹)) := by
  have hu0 : 0 ≤ q⁻¹ ^ 2 := by positivity
  have hu1 : q⁻¹ ^ 2 < 1 := by
    have h1 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    have h0 : 0 < q⁻¹ := by positivity
    nlinarith
  have hg := (hasSum_geometric_of_lt_one hu0 hu1).mul_left q⁻¹
  have hq0 : q ≠ 0 := by positivity
  have hd : q - q⁻¹ ≠ 0 := by
    have : q⁻¹ < q := lt_trans (inv_lt_one_of_one_lt₀ hq) hq
    linarith
  have hd2 : 1 - q⁻¹ ^ 2 ≠ 0 := by linarith
  convert hg using 1
  · funext m; rw [pow_add, pow_mul]; ring
  · have hqu : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0
    rw [eq_comm, ← div_eq_mul_inv, div_eq_div_iff hd2 hd]
    linear_combination hqu

theorem haar_vs_dilation_summand {p x : ℝ} (k : ℕ) (hx : x ≠ 0) (hp : p ≠ 0) :
    x * ((1 - p) * p ^ k * Real.log (1 + x * p ^ k)) =
      (1 - p) * (x * p ^ k) * Real.log (1 + x * p ^ k) ∧
    (1 - p) * Real.log (1 + x * p ^ k) =
      (1 - p) * (x * p ^ k) * (Real.log (1 + x * p ^ k) / (x * p ^ k)) := by
  refine ⟨by ring, ?_⟩
  have : x * p ^ k ≠ 0 := mul_ne_zero hx (pow_ne_zero _ hp)
  field_simp

theorem bar_prefactor_iff {q a : ℝ} (hq : 1 < q) :
    (1 + q⁻¹ ^ 2) * q ^ (-a) = (1 + q ^ 2) * q ^ a ↔ a = -1 := by
  have hq0 : 0 < q := by linarith
  have hk : 1 + q⁻¹ ^ 2 = q ^ (-2 : ℝ) * (1 + q ^ 2) := by
    rw [Real.rpow_neg hq0.le, show ((2 : ℝ)) = ((2 : ℕ) : ℝ) by norm_num, Real.rpow_natCast]
    field_simp
    ring
  have hpos : 0 < 1 + q ^ 2 := by positivity
  rw [hk]
  constructor
  · intro h
    have h' : q ^ (-2 - a) = q ^ a := by
      rw [show (-2 - a) = (-2 : ℝ) + -a by ring, Real.rpow_add hq0]
      have := h
      field_simp at this ⊢
      nlinarith [this]
    have := rpow_inj_of_one_lt hq h'
    linarith
  · rintro rfl
    have h2 : q ^ (-2 : ℝ) = (q ^ 2)⁻¹ := by
      rw [Real.rpow_neg hq0.le, show (2 : ℝ) = ((2 : ℕ) : ℝ) by norm_num, Real.rpow_natCast]
    rw [neg_neg, Real.rpow_one, Real.rpow_neg_one, h2]
    field_simp

theorem colour_weight_hasSum {q : ℝ} (hq : 1 < q) :
    HasSum (fun k : ℕ => (q ^ (k + 1) - q⁻¹ ^ (k + 1)) / (q - q⁻¹) / (q + q⁻¹) ^ k)
      ((q + q⁻¹) ^ 2) := by
  have hq0 : 0 < q := by linarith
  have hqi : 0 < q⁻¹ := inv_pos.mpr hq0
  have hs : 0 < q + q⁻¹ := by positivity
  have hd : q - q⁻¹ ≠ 0 := by
    have : q⁻¹ < q := lt_trans (inv_lt_one_of_one_lt₀ hq) hq
    linarith
  set a := q / (q + q⁻¹) with ha
  set b := q⁻¹ / (q + q⁻¹) with hb
  have ha0 : 0 ≤ a := by positivity
  have hb0 : 0 ≤ b := by positivity
  have ha1 : a < 1 := by rw [ha, div_lt_one hs]; linarith
  have hb1 : b < 1 := by rw [hb, div_lt_one hs]; linarith
  have hA := (hasSum_geometric_of_lt_one ha0 ha1).mul_left (q / (q - q⁻¹))
  have hB := (hasSum_geometric_of_lt_one hb0 hb1).mul_left (q⁻¹ / (q - q⁻¹))
  have hAB := hA.sub hB
  have hqq0 : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0.ne'
  have hq2 : -1 + q ^ 2 ≠ 0 := by nlinarith
  convert hAB using 1
  · funext k
    rw [ha, hb, div_pow, div_pow]
    have hsk : (q + q⁻¹) ^ k ≠ 0 := pow_ne_zero _ hs.ne'
    field_simp
    ring_nf
    linear_combination (-(q⁻¹ ^ k * (-1 + q ^ 2)⁻¹)) * hqq0
  · have h1 : 1 - a ≠ 0 := by linarith
    have h2 : 1 - b ≠ 0 := by linarith
    have e1 : 1 - a = q⁻¹ / (q + q⁻¹) := by
      rw [ha]; field_simp; ring
    have e2 : 1 - b = q / (q + q⁻¹) := by
      rw [hb]; field_simp; ring
    rw [e1, e2]
    field_simp
    ring_nf
    field_simp
    ring


/-- The real-power instance of `bar_selects_rho`. -/
example {q l : ℝ} (hq : 1 < q) : q ^ (-(l + 1)) = q ^ (l + 1) ↔ l = -1 :=
  bar_selects_rho (E := fun x : ℝ => q ^ x) (fun _ _ h => rpow_inj_of_one_lt hq h)

/-- The real-power instance of `stabilisation_forces_framing`. -/
example {q a b : ℝ} (hq : 1 < q) (hpos : q ^ (a + b) = q ^ (-3 : ℝ))
    (hneg : q ^ (a - b) = q ^ (1 : ℝ)) : a = -1 ∧ b = -2 :=
  stabilisation_forces_framing (E := fun x : ℝ => q ^ x) (fun _ _ h => rpow_inj_of_one_lt hq h)
    hpos hneg

end QOU.MTowerF10
