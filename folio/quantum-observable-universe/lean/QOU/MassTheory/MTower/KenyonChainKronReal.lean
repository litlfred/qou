import QOU.MassTheory.MTower.KenyonChainKron
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# The rhombic strip of the colour ladder never straightens — evaluation layer (`ℝ`)

Archimedean half (§7c) of `KenyonChainKron.lean`, bean `qou-mx0b`. F3c's closure probe
(`computations/probes/mtower/f3c_closure_probe.out.txt`, C1) tested the two-rail rhombic strip of
the colour ladder at `q₀` only: the products `tan α_{k−1} tan α_k` came out `> 1` for `k = 2..5`,
and the boundary turning `τ_k = 2(α_{k−1} + α_k) − π` approached `2 gd(ln q)`. Here these become
theorems for every `q > 1`.

The step angle is `α_k = arctan √([k+2]/[k])` for `k ≥ 1`; it satisfies the corpus definition
`cos² α_k = [k]/([2][k+1])` (`cos_sq_stepAngle`).

* `stepAngle_add_gt`: `α_k + α_{k+1} > π/2`, so the turning `τ_{k+1} > 0` at every rung vertex
  (`turning_pos`); a straight strip (`τ = 0`) never occurs. The gap is exact:
  `tan² α_k tan² α_{k+1} − 1 = [2][2k+3]/([k][k+1])` (`flat_strip_gap`).
* `stepAngle_strictAnti`: `α_{k+1} < α_k` (from `[k+1][k+2] − [k][k+3] = [2]`), so `τ` strictly
  decreases.
* `turning_tendsto`: `τ_k → 4 arctan q − π = 2 gd(ln q)` (from `[k+2] − q²[k] = [2] q⁻ᵏ`), and
  `4 arctan q − π > 0` (`turning_limit_pos`). The turning never reaches `0`.

No `sorry`, no axiom.
-/

namespace QOU.MassTheory.MTower.KenyonChainKron

open MathlibExt.Electrical.Ladder Filter Topology Real

variable {q : ℝ}

/-- For `q > 1`: `[k+1] − [k] ≥ 1` and `[k] ≥ 0` (induction on the three-term recurrence). -/
theorem qIntBal_incr (hq : 1 < q) (k : ℕ) :
    1 ≤ qIntBal q (k + 1) - qIntBal q k ∧ 0 ≤ qIntBal q k := by
  have hq0 : q ≠ 0 := by positivity
  have hqi : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hq1 : q - q⁻¹ ≠ 0 := by linarith
  have hm : 0 ≤ q + q⁻¹ - 2 := unknot_series_nonneg (by linarith)
  induction k with
  | zero => simp [qIntBal, hq1]
  | succ k ih =>
    obtain ⟨h1, h2⟩ := ih
    have t := qIntBal_three_term q hq0 hq1 k
    have h3 : 0 ≤ qIntBal q (k + 1) := by linarith
    refine ⟨?_, h3⟩
    show 1 ≤ qIntBal q (k + 2) - qIntBal q (k + 1)
    rw [t]
    nlinarith [mul_nonneg hm h3]

theorem qIntBal_one_le (hq : 1 < q) (k : ℕ) : 1 ≤ qIntBal q (k + 1) := by
  have := qIntBal_incr hq k; linarith

theorem qIntBal_pos (hq : 1 < q) (k : ℕ) : 0 < qIntBal q (k + 1) :=
  lt_of_lt_of_le one_pos (qIntBal_one_le hq k)

/-- The squared step tangent `[k+2]/[k]` (used for `k ≥ 1`). -/
noncomputable def stepRatio (q : ℝ) (k : ℕ) : ℝ := qIntBal q (k + 2) / qIntBal q k

/-- The step angle `α_k = arctan √([k+2]/[k])`. -/
noncomputable def stepAngle (q : ℝ) (k : ℕ) : ℝ := Real.arctan (Real.sqrt (stepRatio q k))

theorem stepRatio_pos (hq : 1 < q) (k : ℕ) : 0 < stepRatio q (k + 1) :=
  div_pos (qIntBal_pos hq _) (qIntBal_pos hq _)

/-- The step angle is the corpus one: `cos² α_k = [k]/([2][k+1])`. -/
theorem cos_sq_stepAngle (hq : 1 < q) (k : ℕ) :
    Real.cos (stepAngle q (k + 1)) ^ 2 =
      qIntBal q (k + 1) / ((q + q⁻¹) * qIntBal q (k + 2)) := by
  have hq0 : q ≠ 0 := by positivity
  have hq1 : q - q⁻¹ ≠ 0 := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith
  have hk := (qIntBal_pos hq k).ne'
  have hk2 := (qIntBal_pos hq (k + 1)).ne'
  rw [stepAngle, Real.cos_sq_arctan, Real.sq_sqrt (stepRatio_pos hq k).le, stepRatio]
  have h := one_add_tan_sq_step q hq0 hq1 (k + 1) hk
  rw [h]
  have h2 : (q + q⁻¹) ≠ 0 := by positivity
  field_simp

/-- `arctan a + arctan b > π/2` when `a, b > 0` and `a b > 1`. -/
theorem arctan_add_gt {a b : ℝ} (ha : 0 < a) (hab : 1 < a * b) :
    π / 2 < Real.arctan a + Real.arctan b := by
  have h := Real.arctan_inv_of_pos ha
  have hb : a⁻¹ < b := by
    rw [inv_lt_iff_one_lt_mul₀' ha]; linarith
  have := Real.arctan_strictMono hb
  linarith

/-- **No straight strip.** `α_k + α_{k+1} > π/2` for every `k ≥ 1` and `q > 1`. -/
theorem stepAngle_add_gt (hq : 1 < q) (k : ℕ) :
    π / 2 < stepAngle q (k + 1) + stepAngle q (k + 2) := by
  have hq0 : q ≠ 0 := by positivity
  have r1 := stepRatio_pos hq k
  have r2 := stepRatio_pos hq (k + 1)
  apply arctan_add_gt (Real.sqrt_pos.mpr r1)
  rw [← Real.sqrt_mul r1.le]
  rw [show (1 : ℝ) = Real.sqrt 1 from Real.sqrt_one.symm]
  apply Real.sqrt_lt_sqrt zero_le_one
  have g := flat_strip_gap q hq0 (k + 1)
  have p1 := qIntBal_pos hq k
  have p2 := qIntBal_pos hq (k + 1)
  have p3 := qIntBal_pos hq (k + 2)
  have p4 := qIntBal_pos hq (k + 3)
  have p5 := qIntBal_pos hq (2 * (k + 1) + 2)
  have p6 := qIntBal_pos hq 1
  simp only [stepRatio]
  rw [div_mul_div_comm, one_lt_div (mul_pos p1 p2)]
  have e1 : k + 1 + 2 = k + 3 := rfl
  have e2 : k + 1 + 1 + 2 = k + 4 := rfl
  have e3 : k + 1 + 3 = k + 4 := rfl
  have e4 : 2 * (k + 1) + 3 = 2 * (k + 1) + 2 + 1 := rfl
  rw [e4] at g
  rw [e1, e2] at *
  rw [e3] at g
  nlinarith [mul_pos p6 p5]

/-- The boundary turning `τ_{k+1} = 2(α_k + α_{k+1}) − π` at rung vertex `k + 1` (`k ≥ 1`). -/
noncomputable def turning (q : ℝ) (k : ℕ) : ℝ := 2 * (stepAngle q k + stepAngle q (k + 1)) - π

theorem turning_pos (hq : 1 < q) (k : ℕ) : 0 < turning q (k + 1) := by
  have := stepAngle_add_gt hq k
  unfold turning; linarith

/-- **The step angle strictly decreases:** `α_{k+1} < α_k` for `k ≥ 1`. -/
theorem stepAngle_lt (hq : 1 < q) (k : ℕ) : stepAngle q (k + 2) < stepAngle q (k + 1) := by
  have hq0 : q ≠ 0 := by positivity
  apply Real.arctan_strictMono
  apply Real.sqrt_lt_sqrt (stepRatio_pos hq (k + 1)).le
  have g := step_decrease_gap q hq0 (by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith) (k + 1)
  have p1 := qIntBal_pos hq k
  have p2 := qIntBal_pos hq (k + 1)
  have p6 := qIntBal_pos hq 1
  simp only [stepRatio]
  rw [div_lt_div_iff₀ p2 p1]
  have e1 : k + 2 + 2 = k + 1 + 3 := rfl
  have e2 : k + 1 + 2 = k + 1 + 1 + 1 := rfl
  rw [e1]
  nlinarith

/-- `[k+2]/[k] → q²`. -/
theorem stepRatio_tendsto (hq : 1 < q) :
    Tendsto (fun k => stepRatio q (k + 1)) atTop (𝓝 (q ^ 2)) := by
  have hq0 : q ≠ 0 := by positivity
  -- `[k+3]/[k+1] = q² + [2] q^{-(k+1)}/[k+1]`
  have key : ∀ k : ℕ, stepRatio q (k + 1) =
      q ^ 2 + qIntBal q 2 * ((q ^ (k + 1))⁻¹ / qIntBal q (k + 1)) := by
    intro k
    have g := step_limit_gap q hq0 (k + 1)
    have p := (qIntBal_pos hq k).ne'
    simp only [stepRatio]
    rw [← mul_div_assoc, ← g]
    field_simp
    ring
  simp_rw [key]
  have hpow : Tendsto (fun k : ℕ => (q ^ (k + 1))⁻¹) atTop (𝓝 0) :=
    (tendsto_inv_atTop_zero.comp (tendsto_pow_atTop_atTop_of_one_lt hq)).comp
      (tendsto_add_atTop_nat 1)
  have hsmall : Tendsto (fun k : ℕ => (q ^ (k + 1))⁻¹ / qIntBal q (k + 1)) atTop (𝓝 0) := by
    apply squeeze_zero (fun k => ?_) (fun k => ?_) hpow
    · exact div_nonneg (inv_nonneg.mpr (by positivity)) (qIntBal_pos hq k).le
    · exact div_le_self (inv_nonneg.mpr (by positivity)) (qIntBal_one_le hq k)
  simpa using (tendsto_const_nhds (x := q ^ 2)).add (hsmall.const_mul (qIntBal q 2))

/-- `α_k → arctan q`. -/
theorem stepAngle_tendsto (hq : 1 < q) :
    Tendsto (fun k => stepAngle q (k + 1)) atTop (𝓝 (Real.arctan q)) := by
  have h := ((Real.continuous_sqrt.tendsto _).comp (stepRatio_tendsto hq))
  rw [Real.sqrt_sq (by linarith)] at h
  exact (Real.continuous_arctan.tendsto _).comp h

/-- **The turning tends to `4 arctan q − π = 2 gd(ln q)`.** -/
theorem turning_tendsto (hq : 1 < q) :
    Tendsto (fun k => turning q (k + 1)) atTop (𝓝 (4 * Real.arctan q - π)) := by
  have h1 := stepAngle_tendsto hq
  have h2 : Tendsto (fun k => stepAngle q (k + 1 + 1)) atTop (𝓝 (Real.arctan q)) :=
    h1.comp (tendsto_add_atTop_nat 1)
  have := ((h1.add h2).const_mul 2).sub_const π
  unfold turning
  convert this using 2
  ring

/-- The limiting turning is positive: `4 arctan q − π > 0` for `q > 1`. -/
theorem turning_limit_pos (hq : 1 < q) : 0 < 4 * Real.arctan q - π := by
  have := Real.arctan_strictMono hq
  rw [Real.arctan_one] at this
  linarith

/-! ### Grounded direct-rung class (H4)

Each rail edge `v_k v_{k+1}` (conductance `1`, half-angle `π/4`) bounds a face whose other edges
are the rungs to ground at its ends (conductance `m²`, half-angle `arctan m²`) and ground–ground
edges. Isoradial face closure (`Σ θ = (n − 2)π/2` over the face's `n` edges, each `θ < π/2`)
needs `π/4 + 2 arctan m² ≥ π/2`. This fails whenever `m⁴ + 2m² < 1`
(`direct_rung_closure_fails`), in particular for `1 < q ≤ 3/2`, which contains `q₀`
(`direct_rung_closure_fails_q`). -/

theorem direct_rung_closure_fails {x : ℝ} (hx : 0 ≤ x) (h : x ^ 2 + 2 * x < 1) :
    Real.arctan 1 + 2 * Real.arctan x < π / 2 := by
  have hxx : x * x < 1 := by nlinarith
  have hsum := Real.arctan_add hxx
  have hden : 0 < 1 - x * x := by linarith
  have hy : (x + x) / (1 - x * x) < 1 := by
    rw [div_lt_one hden]; nlinarith
  have h1 : (1 : ℝ) * ((x + x) / (1 - x * x)) < 1 := by linarith
  have := Real.arctan_add_arctan_lt_pi_div_two h1
  rw [← hsum] at this
  linarith

theorem direct_rung_closure_fails_q (hq : 1 < q) (hq2 : q ≤ 3 / 2) :
    Real.arctan 1 + 2 * Real.arctan (q + q⁻¹ - 2) < π / 2 := by
  have hq0 : 0 < q := by linarith
  have hm : q + q⁻¹ - 2 = (q - 1) ^ 2 / q := by field_simp; ring
  have hm0 : 0 ≤ q + q⁻¹ - 2 := by rw [hm]; positivity
  have hm1 : q + q⁻¹ - 2 ≤ 1 / 4 := by
    rw [hm, div_le_iff₀ hq0]; nlinarith
  apply direct_rung_closure_fails hm0
  nlinarith

/-! ### The strip angle (K4)

The critical rectangular strip of `KenyonChainKron.lean` (K4) needs `2 tan² θ = [2] − 2`. For
`q > 1` the root `t = √(([2] − 2)/2) > 0` exists (`stripTan_pos`, `stripTan_mass`), and the angle
`θ = arctan t` has `cos² θ = 2/[2] = 1/cosh(ln q)` (`cos_sq_stripAngle`): `cos² θ = sin Π(λ)`,
with `Π` the angle of parallelism of the block's item 3 (`sin Π(λ) = sech λ`). -/

/-- `t = √(([2] − 2)/2)`. -/
noncomputable def stripTan (q : ℝ) : ℝ := Real.sqrt ((q + q⁻¹ - 2) / 2)

theorem stripTan_mass (hq : 1 < q) : 2 * stripTan q ^ 2 = q + q⁻¹ - 2 := by
  have h := unknot_series_nonneg (show 0 < q by linarith)
  rw [stripTan, Real.sq_sqrt (by linarith)]; ring

theorem stripTan_pos (hq : 1 < q) : 0 < stripTan q := by
  have hq0 : 0 < q := by linarith
  have hm : q + q⁻¹ - 2 = (q - 1) ^ 2 / q := by field_simp; ring
  apply Real.sqrt_pos.mpr
  rw [hm]
  have : 0 < q - 1 := by linarith
  positivity

theorem cos_sq_stripAngle (hq : 1 < q) :
    Real.cos (Real.arctan (stripTan q)) ^ 2 = 2 / (q + q⁻¹) ∧
      Real.cos (Real.arctan (stripTan q)) ^ 2 = 1 / Real.cosh (Real.log q) := by
  have hq0 : 0 < q := by linarith
  have hsum : 0 < q + q⁻¹ := by positivity
  have h1 : Real.cos (Real.arctan (stripTan q)) ^ 2 = 2 / (q + q⁻¹) := by
    rw [Real.cos_sq_arctan]
    have := stripTan_mass hq
    rw [show stripTan q ^ 2 = (q + q⁻¹ - 2) / 2 by linarith]
    have hden : (1 + (q + q⁻¹ - 2) / 2) = (q + q⁻¹) / 2 := by ring
    rw [hden, one_div_div]
  refine ⟨h1, ?_⟩
  rw [h1, Real.cosh_log hq0]
  field_simp

end QOU.MassTheory.MTower.KenyonChainKron
