import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic

/-!
# QOU.Observations.CalibrationTriple — the three calibration inputs (definition)

`def:three-calibration-discipline` names the three external calibration
inputs and **defines** the substrate parameter `q₀` from the second one:

* CAL-1 `m_e` — the mass unit;
* CAL-2 — the substrate parameter `q₀`, defined as the unique `q > 1` with
  `protonPin V q = m_p/m_e`, where
  `protonPin V q = 2V/(1 - q⁻¹)² · t(q) · (1 + q⁻²)(1 + q⁻² + q⁻⁴) - 12`,
  `t(q) = (4 + h² - 3h⁴ - h⁶)/(h² + 4)` is the Markov trace of the Borromean
  word, `h = q - q⁻¹`, and `V` is the volume of the figure-eight knot. The
  offset `12` is a fitted input (bean qou-694w);
* CAL-3 `m_π` — the meson-sector scale.

This file states that definition and proves what makes it a definition: for
every `V > 0` and `m > -12` the equation has exactly one root `q > 1`
(`protonPin_existsUnique`). The trace enters with its sign; with its absolute
value the equation can have a second root beyond the sign change.

The older pin on the muon ratio, `(1 - q⁻¹)² = Vol(4₁)/(m_μ/m_e)`, is on hold.
Its root is `calibratedQ`, kept below as the alternative.

It asserts nothing about how masses factor through the three inputs. That
claim is `conj:three-calibration-inputs`. Nor does it assert that the three
inputs are the three real moduli of `H¹(Bring)`; that is
`conj:calibration-cohomology-alignment`. Until 2026-11-20 this block carried
the factorisation claim as an assumed class field (bean qou-tm3c).

**Ground ring**: `ℝ`. The construction uses the intermediate value theorem,
`Real.sqrt` and the ordering `1 < q`, all archimedean (AGENTS.md §7c).

Ref: [leitner2026] knots-particles-confinement/three-calibration-discipline
-/

namespace QOU.Observations

/-! ### The proton pin -/

/-- `(4 + x - 3x² - x³)/(x + 4)` at `x = (q - q⁻¹)²`. -/
noncomputable def borTrace (q : ℝ) : ℝ :=
  (4 + (q - q⁻¹) ^ 2 - 3 * (q - q⁻¹) ^ 4 - (q - q⁻¹) ^ 6) / ((q - q⁻¹) ^ 2 + 4)

/-- The proton relation: `V` is the volume, `q` the deformation parameter. -/
noncomputable def protonPin (V q : ℝ) : ℝ :=
  2 * V / (1 - q⁻¹) ^ 2 * borTrace q * ((1 + q⁻¹ ^ 2) * (1 + q⁻¹ ^ 2 + q⁻¹ ^ 4)) - 12

/-- The trace factor in `x = h²`. -/
private noncomputable def g (x : ℝ) : ℝ := (4 + x - 3 * x ^ 2 - x ^ 3) / (x + 4)

private theorem g_anti {x y : ℝ} (hx : 0 ≤ x) (hxy : x < y) : g y < g x := by
  unfold g
  rw [div_lt_div_iff₀ (by linarith) (by linarith)]
  have hy : 0 < y := by linarith
  have hd : 0 < y - x := by linarith
  have key : (4 + x - 3 * x ^ 2 - x ^ 3) * (y + 4) - (4 + y - 3 * y ^ 2 - y ^ 3) * (x + 4)
      = (y - x) * (12 * (x + y) + 3 * x * y + 4 * (x ^ 2 + x * y + y ^ 2) + x * y * (x + y)) := by
    ring
  have : 0 < (y - x) * (12 * (x + y) + 3 * x * y + 4 * (x ^ 2 + x * y + y ^ 2)
      + x * y * (x + y)) := by
    have hs : 0 < x + y := by linarith
    have hm : 0 ≤ x * y := mul_nonneg hx hy.le
    have hr : 0 ≤ x * y * (x + y) := mul_nonneg hm hs.le
    refine mul_pos hd ?_
    nlinarith [sq_nonneg x, sq_nonneg y]
  linarith

private theorem borTrace_eq (q : ℝ) : borTrace q = g ((q - q⁻¹) ^ 2) := by
  unfold borTrace g; ring_nf

private theorem facts {a b : ℝ} (ha : 1 < a) (hab : a < b) :
    0 < b⁻¹ ∧ b⁻¹ < a⁻¹ ∧ a⁻¹ < 1 :=
  ⟨inv_pos.mpr (by linarith), inv_strictAnti₀ (by linarith) hab, inv_lt_one_of_one_lt₀ ha⟩

/-- The trace factor falls strictly on `q > 1`. -/
theorem borTrace_strictAnti {a b : ℝ} (ha : 1 < a) (hab : a < b) : borTrace b < borTrace a := by
  obtain ⟨h1, h2, h3⟩ := facts ha hab
  rw [borTrace_eq, borTrace_eq]
  refine g_anti (sq_nonneg _) ?_
  exact pow_lt_pow_left₀ (by linarith) (by linarith) two_ne_zero

/-- The positive prefactor. -/
private noncomputable def w (V q : ℝ) : ℝ :=
  2 * V / (1 - q⁻¹) ^ 2 * ((1 + q⁻¹ ^ 2) * (1 + q⁻¹ ^ 2 + q⁻¹ ^ 4))

private theorem pin_eq (V q : ℝ) : protonPin V q = w V q * borTrace q - 12 := by
  unfold protonPin w; ring

private theorem w_pos {V q : ℝ} (hV : 0 < V) (hq : 1 < q) : 0 < w V q := by
  have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have : 0 < 1 - q⁻¹ := by linarith
  unfold w; positivity

private theorem w_anti {V a b : ℝ} (hV : 0 < V) (ha : 1 < a) (hab : a < b) : w V b < w V a := by
  obtain ⟨h1, h2, h3⟩ := facts ha hab
  have ha0 : 0 < a⁻¹ := by linarith
  have h4 : 0 < 1 - a⁻¹ := by linarith
  have p2 : b⁻¹ ^ 2 < a⁻¹ ^ 2 := pow_lt_pow_left₀ h2 h1.le two_ne_zero
  have p4 : b⁻¹ ^ 4 < a⁻¹ ^ 4 := pow_lt_pow_left₀ h2 h1.le (by norm_num)
  unfold w
  apply mul_lt_mul''
  · apply div_lt_div_of_pos_left (by linarith) (by positivity)
    exact pow_lt_pow_left₀ (by linarith) h4.le two_ne_zero
  · apply mul_lt_mul'' <;> first | linarith | positivity
  · have : 0 < 1 - b⁻¹ := by linarith
    positivity
  · positivity

/-- **At most one root**: `protonPin V q = m` has at most one solution `q > 1` when `m > -12`. -/
theorem protonPin_unique {V m a b : ℝ} (hV : 0 < V) (hm : -12 < m) (ha : 1 < a) (hb : 1 < b)
    (ea : protonPin V a = m) (eb : protonPin V b = m) : a = b := by
  have key : ∀ {a b : ℝ}, 1 < a → a < b → protonPin V a = m → protonPin V b = m → False := by
    intro a b ha hab ea eb
    rw [pin_eq] at ea eb
    have hb : 1 < b := by linarith
    have pb : 0 < borTrace b :=
      pos_of_mul_pos_right (by linarith : 0 < w V b * borTrace b) (w_pos hV hb).le
    have := mul_lt_mul'' (w_anti hV ha hab) (borTrace_strictAnti ha hab) (w_pos hV hb).le pb.le
    linarith
  rcases lt_trichotomy a b with h | h | h
  · exact (key ha h ea eb).elim
  · exact h
  · exact (key hb h eb ea).elim

private theorem pin_cont (V : ℝ) : ContinuousOn (protonPin V) (Set.Ioi 1) := by
  have hq : ∀ q ∈ Set.Ioi (1 : ℝ), q ≠ 0 := fun q hq => by
    have : (1 : ℝ) < q := hq
    linarith
  have hi : ContinuousOn (fun q : ℝ => q⁻¹) (Set.Ioi 1) := continuousOn_inv₀.mono hq
  unfold protonPin borTrace
  refine ((((continuousOn_const.div ((continuousOn_const.sub hi).pow 2) ?_).mul
    (ContinuousOn.div ?_ ?_ ?_)).mul ?_).sub continuousOn_const)
  · intro q h
    have h' : (1 : ℝ) < q := h
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ h'
    exact pow_ne_zero _ (by intro h0; simp only [Pi.sub_apply] at h0; linarith)
  · have := continuousOn_id.sub hi
    exact (((continuousOn_const.add (this.pow 2)).sub (continuousOn_const.mul (this.pow 4))).sub
      (this.pow 6))
  · exact ((continuousOn_id.sub hi).pow 2).add continuousOn_const
  · intro q _; positivity
  · exact (continuousOn_const.add (hi.pow 2)).mul
      ((continuousOn_const.add (hi.pow 2)).add (hi.pow 4))

/-- At `q = 2` the pin lies below `-12`. -/
private theorem pin_two {V : ℝ} (hV : 0 < V) : protonPin V 2 < -12 := by
  have : borTrace 2 < 0 := by unfold borTrace; norm_num
  rw [pin_eq]
  have := mul_neg_of_pos_of_neg (w_pos hV (by norm_num : (1:ℝ) < 2)) this
  linarith

/-- Near `q = 1` the pin exceeds any bound. -/
private theorem pin_large {V : ℝ} (hV : 0 < V) (m : ℝ) : ∃ q, 1 < q ∧ q < 2 ∧ m < protonPin V q := by
  -- take `q = 1 + t` with `t ≤ 1/4` and `V / t² > m + 12`
  obtain ⟨t, ht0, ht1, ht⟩ : ∃ t : ℝ, 0 < t ∧ t ≤ 1 / 4 ∧ m + 12 < V / t := by
    have hM : 0 < |m + 12| + 1 := by positivity
    refine ⟨min (1 / 4) (V / (|m + 12| + 1)), by positivity, min_le_left _ _, ?_⟩
    rw [lt_div_iff₀ (by positivity)]
    calc (m + 12) * min (1 / 4) (V / (|m + 12| + 1))
        ≤ |m + 12| * (V / (|m + 12| + 1)) :=
          mul_le_mul (le_abs_self _) (min_le_right _ _) (by positivity) (abs_nonneg _)
      _ < (|m + 12| + 1) * (V / (|m + 12| + 1)) := by
          apply mul_lt_mul_of_pos_right (by linarith) (by positivity)
      _ = V := by field_simp
  refine ⟨1 + t, by linarith, by linarith, ?_⟩
  have hq : (1 : ℝ) < 1 + t := by linarith
  have hi : (1 + t)⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hi0 : 0 < (1 + t)⁻¹ := by positivity
  have e : 1 - (1 + t)⁻¹ = t / (1 + t) := by field_simp; ring
  -- the trace factor at `5/4` bounds it below
  have hB : 1 / 2 < borTrace (1 + t) := by
    have h54 : 1 / 2 < borTrace (5 / 4) := by unfold borTrace; norm_num
    rcases lt_or_eq_of_le (show 1 + t ≤ 5 / 4 by linarith) with h | h
    · linarith [borTrace_strictAnti hq h]
    · rw [h]; exact h54
  have hw : 2 * V / t < w V (1 + t) := by
    have hs : 2 * V / t < 2 * V / (1 - (1 + t)⁻¹) ^ 2 := by
      apply div_lt_div_of_pos_left (by linarith)
      · rw [e]; positivity
      · rw [e]
        have h1 : t / (1 + t) < t := div_lt_self ht0 hq
        have h2 : 0 < t / (1 + t) := by positivity
        nlinarith
    unfold w
    have hp : 1 ≤ (1 + (1 + t)⁻¹ ^ 2) * (1 + (1 + t)⁻¹ ^ 2 + (1 + t)⁻¹ ^ 4) := by
      have a2 : 0 ≤ (1 + t)⁻¹ ^ 2 := by positivity
      have a4 : 0 ≤ (1 + t)⁻¹ ^ 4 := by positivity
      nlinarith [mul_nonneg a2 a2, mul_nonneg a2 a4]
    have : 0 < 2 * V / (1 - (1 + t)⁻¹) ^ 2 := lt_trans (by positivity) hs
    nlinarith
  rw [pin_eq]
  have hVt : 0 < V / t := by positivity
  have : 2 * V / t = 2 * (V / t) := by ring
  nlinarith

/-- **Exactly one root.** For `V > 0` and `m > -12` there is exactly one `q > 1` with
`protonPin V q = m`. -/
theorem protonPin_existsUnique {V m : ℝ} (hV : 0 < V) (hm : -12 < m) :
    ∃! q : ℝ, 1 < q ∧ protonPin V q = m := by
  obtain ⟨a, ha, ha2, hma⟩ := pin_large hV m
  have hc : ContinuousOn (protonPin V) (Set.Icc a 2) :=
    (pin_cont V).mono fun x hx => lt_of_lt_of_le ha hx.1
  obtain ⟨q, hq, e⟩ := intermediate_value_Icc' ha2.le hc
    ⟨((pin_two hV).trans hm).le, hma.le⟩
  have h1 : 1 < q := lt_of_lt_of_le ha hq.1
  exact ⟨q, ⟨h1, e⟩, fun y hy => protonPin_unique hV hm hy.1 h1 hy.2 e⟩

/-! ### The muon pin (on hold) -/

/-- The root `q = 1 / (1 - √r)` of `(1 - q⁻¹)² = r`. -/
noncomputable def calibratedQ (r : ℝ) : ℝ := 1 / (1 - Real.sqrt r)

/-- For `0 < r < 1`, `calibratedQ r` exceeds `1` and solves `(1 - q⁻¹)² = r`. -/
theorem calibratedQ_spec {r : ℝ} (hr0 : 0 < r) (hr1 : r < 1) :
    1 < calibratedQ r ∧ (1 - (calibratedQ r)⁻¹) ^ 2 = r := by
  have hs0 : 0 < Real.sqrt r := Real.sqrt_pos.mpr hr0
  have hs1 : Real.sqrt r < 1 := by
    rw [show (1 : ℝ) = Real.sqrt 1 from Real.sqrt_one.symm]
    exact Real.sqrt_lt_sqrt hr0.le hr1
  have hd : 0 < 1 - Real.sqrt r := by linarith
  refine ⟨?_, ?_⟩
  · unfold calibratedQ
    rw [lt_div_iff₀ hd]
    linarith
  · unfold calibratedQ
    rw [one_div, inv_inv, sub_sub_cancel, Real.sq_sqrt hr0.le]

/-- Uniqueness: any `q > 1` with `(1 - q⁻¹)² = r` equals `calibratedQ r`. -/
theorem calibratedQ_unique {r q : ℝ} (hq : 1 < q) (h : (1 - q⁻¹) ^ 2 = r) :
    q = calibratedQ r := by
  have hq0 : 0 < q := by linarith
  have hinv : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hpos : 0 ≤ 1 - q⁻¹ := by linarith
  have hsq : Real.sqrt r = 1 - q⁻¹ := by
    rw [← h]; exact Real.sqrt_sq hpos
  unfold calibratedQ
  rw [hsq, sub_sub_cancel, one_div, inv_inv]

/-! ### The three inputs -/

/-- **The calibration triple** (`def:three-calibration-discipline`).

    The three external inputs, with the substrate parameter `q₀` defined
    from the CAL-2 input. `vol41` is the hyperbolic volume of the
    figure-eight knot, `2·Cl₂(π/3)`, supplied as data. -/
structure CalibrationTriple where
  /-- CAL-1: the mass unit `m_e`. -/
  m_e : ℝ
  m_e_pos : 0 < m_e
  /-- CAL-2: the proton-to-electron mass ratio `m_p/m_e`. -/
  p_over_e : ℝ
  p_over_e_pos : 0 < p_over_e
  /-- CAL-3: the meson-sector scale `m_π`, in the units of `m_e`. -/
  m_pi : ℝ
  m_pi_pos : 0 < m_pi
  /-- The figure-eight volume `Vol(4₁)`. -/
  vol41 : ℝ
  vol41_pos : 0 < vol41

namespace CalibrationTriple

private theorem root (c : CalibrationTriple) :
    ∃! q : ℝ, 1 < q ∧ protonPin c.vol41 q = c.p_over_e :=
  protonPin_existsUnique c.vol41_pos (by linarith [c.p_over_e_pos])

/-- The substrate parameter `q₀` defined by CAL-2:
    the root `q > 1` of `protonPin Vol(4₁) q = m_p/m_e`. -/
noncomputable def q0 (c : CalibrationTriple) : ℝ := c.root.choose

/-- `q₀ > 1` and it solves the CAL-2 equation. -/
theorem q0_spec (c : CalibrationTriple) :
    1 < c.q0 ∧ protonPin c.vol41 c.q0 = c.p_over_e :=
  c.root.choose_spec.1

/-- `q₀` is the only `q > 1` solving the CAL-2 equation. -/
theorem q0_unique (c : CalibrationTriple) {q : ℝ} (hq : 1 < q)
    (h : protonPin c.vol41 q = c.p_over_e) : q = c.q0 :=
  c.root.choose_spec.2 q ⟨hq, h⟩

end CalibrationTriple

end QOU.Observations
