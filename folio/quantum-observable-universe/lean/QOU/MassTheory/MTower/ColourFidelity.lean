import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# The mass tower in the colour–fidelity chart (`def:mass-tower-colour-fidelity`)

Owner, 2026-11-30: "i thought polylog work would update mass tower defintion so not jsut the two
terms...". This file carries the definition

  `M(W) = Σ_k w_k · f(x_k(W))`,  `w_k = τ(P_k) = [k+1]/[2]^k`,  `f(x) = h Σ_m ln(1 + x q^{−(2m+1)})`,

with `x_k = 1/R̂_k ∈ [0, 1]` supplied as data (the paired-word fidelities of the colour tower are
computed by the probes, not here), and its unconditional analytic facts:

* `colourWeight_hasSum`: the colour weights sum to `[2]²` (finite measure). Ported from
  `computations/probes/mtower/f11_consistency_audit.lean` (`trace_measure_hasSum`, front F11c).
* `colourWeight_pos`: each weight is positive.
* `slotF_nonneg`, `slotF_le_self`: `0 ≤ f(x) ≤ x` for `x ≥ 0` (ported from F11 `verma_le_self`).
* `inv_ratio_mem`: `R ≥ 1 ⇒ 1/R ∈ (0, 1]` (the orientation the Cauchy–Schwarz bound forces).
* `towerMass_summable`, `towerMass_nonneg`, `towerMass_le`: for fidelities in `[0, 1]` the
  defining series converges and `0 ≤ M ≤ [2]²`.

What is a CHOICE and not derived (stated in the paper block): the weights `w_k` (the only tested
candidate meeting the derived constraints, not forced), and the vacuum convention (`towerMass`
unsubtracted vs `towerMassSubtracted`). The functional `f` is derived conditionally on premise P
(prop:mtower-radial-trace-log). Provisionally adopted for production (owner, 2026-11-30), with `towerMass` (form F). No `sorry`, no axiom.
-/

namespace QOU.MTower.ColourFidelity

/-- The colour weight `w_k = τ(P_k) = [k+1]/[2]^k`. -/
noncomputable def colourWeight (q : ℝ) (k : ℕ) : ℝ :=
  ((q ^ (k + 1) - (q⁻¹) ^ (k + 1)) / (q - q⁻¹)) / (q + q⁻¹) ^ k

/-- The slot functional `f(x) = h Σ_m ln(1 + x q^{−(2m+1)}) = −Li₂^q(−x)`. -/
noncomputable def slotF (q x : ℝ) : ℝ :=
  (q - q⁻¹) * ∑' m : ℕ, Real.log (1 + x * (q ^ (2 * m + 1))⁻¹)

/-- **`def:mass-tower-colour-fidelity`** (unsubtracted): `M = Σ_k w_k f(x_k)`. -/
noncomputable def towerMass (q : ℝ) (x : ℕ → ℝ) : ℝ :=
  ∑' k : ℕ, colourWeight q k * slotF q (x k)

/-- The vacuum-subtracted variant `M − f(1) Σ_k w_k = Σ_k w_k (f(x_k) − f(1))`. -/
noncomputable def towerMassSubtracted (q : ℝ) (x : ℕ → ℝ) : ℝ :=
  towerMass q x - slotF q 1 * (q + q⁻¹) ^ 2

theorem colourWeight_hasSum {q : ℝ} (hq : 1 < q) :
    HasSum (colourWeight q) ((q + q⁻¹) ^ 2) := by
  unfold colourWeight
  have hq0 : 0 < q := by linarith
  have hqi : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hqi0 : 0 < q⁻¹ := inv_pos.mpr hq0
  have hb : 0 < q + q⁻¹ := by linarith
  have hh : q - q⁻¹ ≠ 0 := by linarith
  set b := q + q⁻¹ with hbdef
  have r1lt : q / b < 1 := by rw [div_lt_one hb]; linarith
  have r2lt : q⁻¹ / b < 1 := by rw [div_lt_one hb]; linarith
  have g1 := (hasSum_geometric_of_lt_one (by positivity) r1lt).mul_left (q / (q - q⁻¹))
  have g2 := (hasSum_geometric_of_lt_one (by positivity) r2lt).mul_left (q⁻¹ / (q - q⁻¹))
  have hs := g1.sub g2
  convert hs using 1
  · funext k
    rw [div_pow, div_pow, pow_succ, pow_succ]
    field_simp
  · have e1 : 1 - q / b ≠ 0 := by linarith
    have e2 : 1 - q⁻¹ / b ≠ 0 := by linarith
    have e3 : q ^ 2 - 1 ≠ 0 := by nlinarith
    have e4 : -1 + q ^ 2 ≠ 0 := by nlinarith
    rw [hbdef] at e1 e2 ⊢
    field_simp
    ring

theorem colourWeight_pos {q : ℝ} (hq : 1 < q) (k : ℕ) : 0 < colourWeight q k := by
  have hq0 : 0 < q := by linarith
  have hqi : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hh : 0 < q - q⁻¹ := by linarith
  have hlt : (q⁻¹) ^ (k + 1) < q ^ (k + 1) :=
    lt_trans (pow_lt_one₀ (by positivity) hqi (by omega)) (one_lt_pow₀ hq (by omega))
  unfold colourWeight
  have : 0 < q ^ (k + 1) - (q⁻¹) ^ (k + 1) := by linarith
  positivity

theorem verma_weights_hasSum {q : ℝ} (hq : 1 < q) :
    HasSum (fun m : ℕ => (q ^ (2 * m + 1))⁻¹) (1 / (q - q⁻¹)) := by
  have hq0 : 0 < q := by linarith
  have hr0 : 0 ≤ (q ^ 2)⁻¹ := by positivity
  have hr1 : (q ^ 2)⁻¹ < 1 := inv_lt_one_of_one_lt₀ (one_lt_pow₀ hq (by norm_num))
  have hg := (hasSum_geometric_of_lt_one hr0 hr1).mul_left q⁻¹
  have hfun : (fun m : ℕ => q⁻¹ * ((q ^ 2)⁻¹) ^ m) = fun m : ℕ => (q ^ (2 * m + 1))⁻¹ := by
    funext m; rw [inv_pow, ← pow_mul, pow_succ, mul_inv, mul_comm]
  rw [hfun] at hg
  convert hg using 1
  have hq2 : q ^ 2 - 1 ≠ 0 := by nlinarith
  field_simp

theorem slotF_nonneg {q : ℝ} (hq : 1 < q) {x : ℝ} (hx : 0 ≤ x) : 0 ≤ slotF q x := by
  have hq0 : 0 < q := by linarith
  have hh : 0 ≤ q - q⁻¹ := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith
  unfold slotF
  refine mul_nonneg hh (tsum_nonneg fun m => Real.log_nonneg ?_)
  have : 0 ≤ x * (q ^ (2 * m + 1))⁻¹ := by positivity
  linarith

theorem slotF_le_self {q : ℝ} (hq : 1 < q) {x : ℝ} (hx : 0 ≤ x) : slotF q x ≤ x := by
  have hq0 : 0 < q := by linarith
  have hh : 0 < q - q⁻¹ := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith
  have hw := verma_weights_hasSum hq
  have hwx : HasSum (fun m : ℕ => x * (q ^ (2 * m + 1))⁻¹) (x * (1 / (q - q⁻¹))) := hw.mul_left x
  have hnn : ∀ m : ℕ, 0 ≤ Real.log (1 + x * (q ^ (2 * m + 1))⁻¹) := fun m =>
    Real.log_nonneg (by have : 0 ≤ x * (q ^ (2 * m + 1))⁻¹ := by positivity
                        linarith)
  have hle : ∀ m : ℕ, Real.log (1 + x * (q ^ (2 * m + 1))⁻¹) ≤ x * (q ^ (2 * m + 1))⁻¹ := by
    intro m
    have hpos : 0 < 1 + x * (q ^ (2 * m + 1))⁻¹ := by
      have : 0 ≤ x * (q ^ (2 * m + 1))⁻¹ := by positivity
      linarith
    have := Real.log_le_sub_one_of_pos hpos
    linarith
  have hs : Summable (fun m : ℕ => Real.log (1 + x * (q ^ (2 * m + 1))⁻¹)) :=
    Summable.of_nonneg_of_le hnn hle hwx.summable
  have htsum : ∑' m : ℕ, Real.log (1 + x * (q ^ (2 * m + 1))⁻¹) ≤ x * (1 / (q - q⁻¹)) :=
    hs.tsum_le_of_sum_le fun s => (sum_le_hasSum s (fun m _ => by positivity) hwx).trans' <|
      Finset.sum_le_sum fun m _ => hle m
  unfold slotF
  calc (q - q⁻¹) * ∑' m : ℕ, Real.log (1 + x * (q ^ (2 * m + 1))⁻¹)
      ≤ (q - q⁻¹) * (x * (1 / (q - q⁻¹))) := mul_le_mul_of_nonneg_left htsum hh.le
    _ = x := by rw [mul_one_div, mul_div_assoc', mul_comm, mul_div_assoc, div_self hh.ne', mul_one]

/-- The orientation forced by Cauchy–Schwarz: a fidelity ratio `R ≥ 1` gives `1/R ∈ (0, 1]`. -/
theorem inv_ratio_mem {R : ℝ} (hR : 1 ≤ R) : 0 < 1 / R ∧ 1 / R ≤ 1 := by
  have hR0 : 0 < R := by linarith
  exact ⟨by positivity, by rw [div_le_one hR0]; exact hR⟩

/-- **Convergence.** For fidelities `x_k ∈ [0, 1]` the defining series of the tower mass converges
(finite colour measure, bounded slot terms). -/
theorem towerMass_summable {q : ℝ} (hq : 1 < q) {x : ℕ → ℝ} (hx : ∀ k, 0 ≤ x k ∧ x k ≤ 1) :
    Summable (fun k => colourWeight q k * slotF q (x k)) := by
  refine Summable.of_norm_bounded ((colourWeight_hasSum hq).summable.mul_right 1) fun k => ?_
  rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (colourWeight_pos hq k).le,
    abs_of_nonneg (slotF_nonneg hq (hx k).1)]
  exact mul_le_mul_of_nonneg_left ((slotF_le_self hq (hx k).1).trans (hx k).2)
    (colourWeight_pos hq k).le

/-- With fidelities in `[0, 1]` the unsubtracted tower mass is non-negative. -/
theorem towerMass_nonneg {q : ℝ} (hq : 1 < q) {x : ℕ → ℝ} (hx : ∀ k, 0 ≤ x k ∧ x k ≤ 1) :
    0 ≤ towerMass q x :=
  tsum_nonneg fun k => mul_nonneg (colourWeight_pos hq k).le (slotF_nonneg hq (hx k).1)

/-- With fidelities in `[0, 1]`, `M ≤ Σ_k w_k = [2]²`. -/
theorem towerMass_le {q : ℝ} (hq : 1 < q) {x : ℕ → ℝ} (hx : ∀ k, 0 ≤ x k ∧ x k ≤ 1) :
    towerMass q x ≤ (q + q⁻¹) ^ 2 := by
  have hw := colourWeight_hasSum hq
  unfold towerMass
  refine (towerMass_summable hq hx).tsum_le_of_sum_le fun s => ?_
  calc ∑ k ∈ s, colourWeight q k * slotF q (x k) ≤ ∑ k ∈ s, colourWeight q k :=
        Finset.sum_le_sum fun k _ => by
          have h1 := (slotF_le_self hq (hx k).1).trans (hx k).2
          nlinarith [(colourWeight_pos hq k).le]
    _ ≤ (q + q⁻¹) ^ 2 := sum_le_hasSum s (fun k _ => (colourWeight_pos hq k).le) hw

/-- Summability of the slot series for `x ≥ 0`. -/
theorem slotF_summable {q : ℝ} (hq : 1 < q) {x : ℝ} (hx : 0 ≤ x) :
    Summable (fun m : ℕ => Real.log (1 + x * (q ^ (2 * m + 1))⁻¹)) := by
  have hq0 : 0 < q := by linarith
  have hwx := (verma_weights_hasSum hq).mul_left x
  refine Summable.of_nonneg_of_le (fun m => Real.log_nonneg ?_) (fun m => ?_) hwx.summable
  · have : 0 ≤ x * (q ^ (2 * m + 1))⁻¹ := by positivity
    linarith
  · have hpos : 0 < 1 + x * (q ^ (2 * m + 1))⁻¹ := by
      have : 0 ≤ x * (q ^ (2 * m + 1))⁻¹ := by positivity
      linarith
    have := Real.log_le_sub_one_of_pos hpos
    linarith

/-- The slot functional is monotone on `[0, ∞)`. -/
theorem slotF_mono {q : ℝ} (hq : 1 < q) {x y : ℝ} (hx : 0 ≤ x) (hxy : x ≤ y) :
    slotF q x ≤ slotF q y := by
  have hq0 : 0 < q := by linarith
  have hh : 0 ≤ q - q⁻¹ := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith
  unfold slotF
  refine mul_le_mul_of_nonneg_left ?_ hh
  refine Summable.tsum_le_tsum (fun m => ?_) (slotF_summable hq hx)
    (slotF_summable hq (hx.trans hxy))
  have hpos : 0 < 1 + x * (q ^ (2 * m + 1))⁻¹ := by
    have : 0 ≤ x * (q ^ (2 * m + 1))⁻¹ := by positivity
    linarith
  refine Real.log_le_log hpos ?_
  have : x * (q ^ (2 * m + 1))⁻¹ ≤ y * (q ^ (2 * m + 1))⁻¹ :=
    mul_le_mul_of_nonneg_right hxy (by positivity)
  linarith

/-- **The ruled vacuum form `D`** (owner, 2026-11-30, "D = −S, masses ≥ 0"):
`D(W) = Σ_k w_k (f(1) − f(x_k))`. -/
noncomputable def towerMassD (q : ℝ) (x : ℕ → ℝ) : ℝ :=
  ∑' k : ℕ, colourWeight q k * (slotF q 1 - slotF q (x k))

/-- The vacuum (all fidelities `1`, the unknot) has `D = 0`. -/
theorem towerMassD_vacuum (q : ℝ) : towerMassD q (fun _ => 1) = 0 := by
  simp [towerMassD]

/-- With fidelities in `[0, 1]`, `0 ≤ D ≤ f(1)·[2]²`. -/
theorem towerMassD_bounds {q : ℝ} (hq : 1 < q) {x : ℕ → ℝ} (hx : ∀ k, 0 ≤ x k ∧ x k ≤ 1) :
    0 ≤ towerMassD q x ∧ towerMassD q x ≤ slotF q 1 * (q + q⁻¹) ^ 2 := by
  have hw := colourWeight_hasSum hq
  have hterm : ∀ k, 0 ≤ slotF q 1 - slotF q (x k) ∧ slotF q 1 - slotF q (x k) ≤ slotF q 1 :=
    fun k => ⟨by linarith [slotF_mono hq (hx k).1 (hx k).2],
      by linarith [slotF_nonneg hq (hx k).1]⟩
  have hs : Summable (fun k => colourWeight q k * (slotF q 1 - slotF q (x k))) :=
    Summable.of_nonneg_of_le (fun k => mul_nonneg (colourWeight_pos hq k).le (hterm k).1)
      (fun k => mul_le_mul_of_nonneg_left (hterm k).2 (colourWeight_pos hq k).le)
      (hw.summable.mul_right _)
  refine ⟨tsum_nonneg fun k => mul_nonneg (colourWeight_pos hq k).le (hterm k).1, ?_⟩
  unfold towerMassD
  calc ∑' k, colourWeight q k * (slotF q 1 - slotF q (x k))
      ≤ ∑' k, colourWeight q k * slotF q 1 :=
        Summable.tsum_le_tsum (fun k => mul_le_mul_of_nonneg_left (hterm k).2
          (colourWeight_pos hq k).le) hs (hw.summable.mul_right _)
    _ = slotF q 1 * (q + q⁻¹) ^ 2 := by rw [(hw.mul_right _).tsum_eq, mul_comm]

/-- The scored vacuum form **S** (owner ruling 2026-12-01, consistent with the stretch principle):
`S = Σ_k w_k (f(x_k) − f(1)) ≤ 0`, masses measured downward from the vacuum. `D` (= −S) and the unsubtracted
`towerMass` are kept as backups. -/
noncomputable def towerMassS (q : ℝ) (x : ℕ → ℝ) : ℝ :=
  ∑' k : ℕ, colourWeight q k * (slotF q (x k) - slotF q 1)

theorem towerMassS_eq_neg_D (q : ℝ) (x : ℕ → ℝ) : towerMassS q x = -towerMassD q x := by
  unfold towerMassS towerMassD
  rw [← tsum_neg]
  congr 1
  funext k
  ring

/-- The vacuum (all fidelities `1`, the unknot) has `S = 0`. -/
theorem towerMassS_vacuum (q : ℝ) : towerMassS q (fun _ => 1) = 0 := by
  simp [towerMassS]

/-- With fidelities in `[0, 1]`, `−f(1)·[2]² ≤ S ≤ 0`. -/
theorem towerMassS_bounds {q : ℝ} (hq : 1 < q) {x : ℕ → ℝ} (hx : ∀ k, 0 ≤ x k ∧ x k ≤ 1) :
    -(slotF q 1 * (q + q⁻¹) ^ 2) ≤ towerMassS q x ∧ towerMassS q x ≤ 0 := by
  rw [towerMassS_eq_neg_D]
  obtain ⟨h0, h1⟩ := towerMassD_bounds hq hx
  exact ⟨by linarith, by linarith⟩

end QOU.MTower.ColourFidelity
