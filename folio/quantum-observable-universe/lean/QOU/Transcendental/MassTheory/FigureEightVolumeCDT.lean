import Mathlib.Analysis.SumOverResidueClass
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import QOU.Transcendental.MassTheory.VolumeIrrationalityStatements

/-!
# The figure-eight volume and `L(2, χ₋₃)`: what Calegari–Dimitrov–Tang give

Status of `Vol(S³ ∖ 4₁)`:

* `Vol(4₁) = 2 Cl₂(π/3)` (Milnor/Thurston, cited in
  `VolumeIrrationalityStatements`).
* **Proved here (no hypothesis):** the series identity
  `Cl₂(π/3) = (3√3/4) · L(2, χ₋₃)`, where
  `L(2, χ₋₃) = ∑_{n ≥ 0} (1/(3n+1)² − 1/(3n+2)²)`.  Hence
  `volFigureEightSeries = (3√3/2) · L(2, χ₋₃)`.
* **Cited literature theorem, taken as a named hypothesis:**
  Calegari–Dimitrov–Tang, *The linear independence of 1, ζ(2), and
  L(2, χ₋₃)* (arXiv:2408.15403), Theorem A: `1, π², L(2, χ₋₃)` are
  linearly independent over `ℚ`.  It is a proved mathematical theorem, not an
  empirical input; it is a hypothesis here only because its proof is far
  beyond what is formalised.  Stated as `CDTTheoremA`.
* **Consequence (conditional on `CDTTheoremA` only):** `√3 · Vol(4₁)` and
  `Vol(4₁)/√3` are irrational, and `1, π², √3 · Vol(4₁)` are `ℚ`-linearly
  independent.  This is a direct corollary of CDT; it is not new mathematics.
* **Still open:** `Vol(4₁) ∉ ℚ` itself.  CDT state that their result has no
  direct implication for it.  `figureEightVolumeIrrational_iff_L_not_rat_sqrt3`
  reduces it exactly to `L(2, χ₋₃) ∉ ℚ·√3`, and `CDTOverQSqrt3` (the
  `ℚ(√3)`-analogue of Theorem A, open) implies it.

Nothing here uses surreal numbers: a real number is transcendental (or
irrational) in `No` exactly when it is in `ℝ`, so the surreal carrier adds
no Diophantine information.
-/

namespace QOU.Transcendental.Volumes

open Real

/-- `L(2, χ₋₃) = ∑_{n ≥ 0} (1/(3n+1)² − 1/(3n+2)²) = 0.78130…`. -/
noncomputable def dirichletLChiMinus3Two : ℝ :=
  ∑' n : ℕ, (1 / ((3 * (n : ℝ) + 1) ^ 2) - 1 / ((3 * (n : ℝ) + 2) ^ 2))

/-! ## Summability of `1/(a m + b)²` -/

/-- `1/(a m + b)²` is summable for naturals `a, b ≥ 1`. -/
lemma summable_inv_affine_sq (a b : ℕ) (ha : 1 ≤ a) (hb : 1 ≤ b) :
    Summable (fun m : ℕ => 1 / (((a : ℝ) * m + b) ^ 2)) := by
  refine Summable.of_nonneg_of_le (fun m => by positivity) (fun m => ?_)
    summable_inv_succ_sq
  have ha' : (1 : ℝ) ≤ a := by exact_mod_cast ha
  have hb' : (1 : ℝ) ≤ b := by exact_mod_cast hb
  have hm : (0 : ℝ) ≤ m := Nat.cast_nonneg m
  have hle : (m : ℝ) + 1 ≤ a * m + b := by nlinarith
  have hpos : (0 : ℝ) < (m : ℝ) + 1 := by positivity
  apply one_div_le_one_div_of_le (by positivity)
  exact pow_le_pow_left₀ hpos.le hle 2

/-- `T b = ∑_{m ≥ 0} 1/(6m + b)²`. -/
noncomputable def sixTail (b : ℕ) : ℝ := ∑' m : ℕ, 1 / ((6 * (m : ℝ) + b) ^ 2)

lemma summable_sixTail (b : ℕ) (hb : 1 ≤ b) :
    Summable (fun m : ℕ => 1 / ((6 * (m : ℝ) + b) ^ 2)) := by
  simpa using summable_inv_affine_sq 6 b (by norm_num) hb

/-! ## `L = T₁ − T₂ + T₄ − T₅` and `T₂ − T₄ = L/4` -/

lemma summable_L_terms :
    Summable (fun n : ℕ => 1 / ((3 * (n : ℝ) + 1) ^ 2) - 1 / ((3 * (n : ℝ) + 2) ^ 2)) := by
  have h1 := summable_inv_affine_sq 3 1 (by norm_num) le_rfl
  have h2 := summable_inv_affine_sq 3 2 (by norm_num) (by norm_num)
  simpa using h1.sub h2

theorem dirichletL_eq_sixTails :
    dirichletLChiMinus3Two = sixTail 1 - sixTail 2 + (sixTail 4 - sixTail 5) := by
  unfold dirichletLChiMinus3Two
  rw [← tsum_even_add_odd]
  · congr 1
    · unfold sixTail
      rw [← (summable_sixTail 1 le_rfl).tsum_sub (summable_sixTail 2 (by norm_num))]
      congr 1; funext m; push_cast; ring_nf
    · unfold sixTail
      rw [← (summable_sixTail 4 (by norm_num)).tsum_sub (summable_sixTail 5 (by norm_num))]
      congr 1; funext m; push_cast; ring_nf
  · exact summable_L_terms.comp_injective (fun a b h => by simpa using h)
  · exact summable_L_terms.comp_injective (fun a b h => by simpa using h)

theorem sixTail_two_sub_four :
    sixTail 2 - sixTail 4 = dirichletLChiMinus3Two / 4 := by
  unfold sixTail dirichletLChiMinus3Two
  rw [← (summable_sixTail 2 (by norm_num)).tsum_sub (summable_sixTail 4 (by norm_num)),
    div_eq_mul_inv, ← tsum_mul_right]
  congr 1; funext m
  have h1 : (0 : ℝ) < 3 * m + 1 := by positivity
  have h2 : (0 : ℝ) < 3 * m + 2 := by positivity
  push_cast
  field_simp
  ring

/-! ## `Cl₂(π/3) = (√3/2)(T₁ + T₂ − T₄ − T₅)` -/

/-- The six values `sin((r+1)π/3)` for `r = 0, …, 5`. -/
lemma sin_residue (r : ℕ) (hr : r < 6) (m : ℕ) :
    Real.sin ((((6 * m + r : ℕ) : ℝ) + 1) * π / 3) =
      (![√3 / 2, √3 / 2, 0, -(√3 / 2), -(√3 / 2), 0] : Fin 6 → ℝ) ⟨r, hr⟩ := by
  have hshift : (((6 * m + r : ℕ) : ℝ) + 1) * π / 3 =
      ((r : ℝ) + 1) * π / 3 + (m : ℤ) * (2 * π) := by push_cast; ring
  rw [hshift, Real.sin_add_int_mul_two_pi]
  have s3 : Real.sin (π / 3) = √3 / 2 := Real.sin_pi_div_three
  interval_cases r
  · simp [s3]
  · have : ((1 : ℕ) + 1 : ℝ) * π / 3 = π - π / 3 := by push_cast; ring
    rw [this, Real.sin_pi_sub, s3]; rfl
  · have : ((2 : ℕ) + 1 : ℝ) * π / 3 = π := by push_cast; ring
    rw [this, Real.sin_pi]; rfl
  · have : ((3 : ℕ) + 1 : ℝ) * π / 3 = π / 3 + π := by push_cast; ring
    rw [this, Real.sin_add_pi, s3]; rfl
  · have h5 : ((4 : ℕ) + 1 : ℝ) * π / 3 = -(π / 3) + 2 * π := by push_cast; ring
    rw [h5, Real.sin_add_two_pi, Real.sin_neg, s3]; rfl
  · have : ((5 : ℕ) + 1 : ℝ) * π / 3 = 2 * π := by push_cast; ring
    rw [this, Real.sin_two_pi]; rfl

/-- The `Cl₂(π/3)` terms, indexed as in `clausenPiThird`. -/
noncomputable def clTerm (k : ℕ) : ℝ := Real.sin (((k : ℝ) + 1) * π / 3) / (((k : ℝ) + 1) ^ 2)

theorem clausenPiThird_eq_sixTails :
    clausenPiThird = √3 / 2 * (sixTail 1 + sixTail 2 - sixTail 4 - sixTail 5) := by
  have hs : Summable clTerm := clausenPiThird_summable
  have hres := Nat.sumByResidueClasses hs 6
  have hcl : clausenPiThird = ∑' k, clTerm k := rfl
  rw [hcl, hres]
  show ∑ j : Fin 6, ∑' m : ℕ, clTerm (j.val + 6 * m) = _
  rw [Fin.sum_univ_six]
  have hterm : ∀ (r : ℕ) (hr : r < 6),
      ∑' m : ℕ, clTerm (r + 6 * m) =
        (![√3 / 2, √3 / 2, 0, -(√3 / 2), -(√3 / 2), 0] : Fin 6 → ℝ) ⟨r, hr⟩ *
          sixTail (r + 1) := by
    intro r hr
    unfold sixTail
    rw [← tsum_mul_left]
    congr 1; funext m
    unfold clTerm
    have := sin_residue r hr m
    rw [show r + 6 * m = 6 * m + r by ring, this]
    push_cast
    ring_nf
  have e0 := hterm 0 (by norm_num)
  have e1 := hterm 1 (by norm_num)
  have e2 := hterm 2 (by norm_num)
  have e3 := hterm 3 (by norm_num)
  have e4 := hterm 4 (by norm_num)
  have e5 := hterm 5 (by norm_num)
  simp only [Fin.val_zero, Fin.val_one, Fin.val_two] at *
  rw [show ((3 : Fin 6) : ℕ) = 3 from rfl, show ((4 : Fin 6) : ℕ) = 4 from rfl,
    show ((5 : Fin 6) : ℕ) = 5 from rfl]
  rw [e0, e1, e2, e3, e4, e5]
  norm_num
  ring

/-! ## The identity `Cl₂(π/3) = (3√3/4) L(2, χ₋₃)` -/

/-- **Proved (no hypothesis):** `Cl₂(π/3) = (3√3/4) · L(2, χ₋₃)`. -/
theorem clausenPiThird_eq_L :
    clausenPiThird = 3 * √3 / 4 * dirichletLChiMinus3Two := by
  rw [clausenPiThird_eq_sixTails]
  have hL := dirichletL_eq_sixTails
  have h24 := sixTail_two_sub_four
  -- T₁ + T₂ − T₄ − T₅ = (L + (T₂ − T₄)) + (T₂ − T₄) = L + L/2 = 3L/2
  have hsum : sixTail 1 + sixTail 2 - sixTail 4 - sixTail 5 =
      3 / 2 * dirichletLChiMinus3Two := by linarith
  rw [hsum]; ring

/-- **Proved (no hypothesis):** `volFigureEightSeries = (3√3/2) · L(2, χ₋₃)`. -/
theorem volFigureEightSeries_eq_L :
    volFigureEightSeries = 3 * √3 / 2 * dirichletLChiMinus3Two := by
  unfold volFigureEightSeries
  rw [clausenPiThird_eq_L]; ring

/-- `√3 · Vol(4₁) = (9/2) · L(2, χ₋₃)`. -/
theorem sqrt3_mul_volFigureEight :
    √3 * volFigureEightSeries = 9 / 2 * dirichletLChiMinus3Two := by
  rw [volFigureEightSeries_eq_L]
  have h3 : √3 * √3 = 3 := Real.mul_self_sqrt (by norm_num)
  linear_combination (3 / 2 * dirichletLChiMinus3Two) * h3

/-! ## Calegari–Dimitrov–Tang Theorem A as a cited hypothesis -/

/-- **Calegari–Dimitrov–Tang, Theorem A** (arXiv:2408.15403, proved 2024):
    `1, π², L(2, χ₋₃)` are linearly independent over `ℚ`.  A published
    mathematical theorem, used here as a named hypothesis because its proof
    (arithmetic holonomy bounds) is not formalised. -/
def CDTTheoremA : Prop :=
  LinearIndependent ℚ ![(1 : ℝ), π ^ 2, dirichletLChiMinus3Two]

/-- Under CDT Theorem A, `L(2, χ₋₃)` is irrational. -/
theorem irrational_L_of_CDT (h : CDTTheoremA) : Irrational dirichletLChiMinus3Two := by
  rintro ⟨q, hq⟩
  rw [CDTTheoremA, Fintype.linearIndependent_iff] at h
  have h0 := h ![-q, 0, 1] (by
    simp [Fin.sum_univ_three, ← hq])
  simpa using h0 2

/-- **Corollary of CDT (not new mathematics):** `1, π², √3 · Vol(4₁)` are
    `ℚ`-linearly independent. -/
theorem linearIndependent_sqrt3_vol_of_CDT (h : CDTTheoremA) :
    LinearIndependent ℚ ![(1 : ℝ), π ^ 2, √3 * volFigureEightSeries] := by
  rw [CDTTheoremA, Fintype.linearIndependent_iff] at h
  rw [Fintype.linearIndependent_iff]
  intro g hg
  have hz := h ![g 0, g 1, (9 / 2 : ℚ) * g 2] (by
    rw [Fin.sum_univ_three] at hg ⊢
    rw [sqrt3_mul_volFigureEight] at hg
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons, Rat.smul_def] at hg ⊢
    push_cast
    linear_combination hg)
  intro i
  fin_cases i
  · simpa using hz 0
  · simpa using hz 1
  · have := hz 2
    simp at this
    simpa using this

/-- **Corollary of CDT:** `√3 · Vol(4₁)` is irrational. -/
theorem irrational_sqrt3_mul_vol_of_CDT (h : CDTTheoremA) :
    Irrational (√3 * volFigureEightSeries) := by
  rw [sqrt3_mul_volFigureEight]
  have hL := irrational_L_of_CDT h
  simpa using hL.ratCast_mul (q := (9 / 2 : ℚ)) (by norm_num)

/-- **Corollary of CDT:** `Vol(4₁)/√3 = L(2, χ₋₃)/2` is irrational, i.e.
    `Vol(4₁) ∉ ℚ · √3`. -/
theorem irrational_vol_div_sqrt3_of_CDT (h : CDTTheoremA) :
    Irrational (volFigureEightSeries / √3) := by
  have hs : (√3 : ℝ) ≠ 0 := by positivity
  have hq : volFigureEightSeries / √3 = 1 / 3 * (√3 * volFigureEightSeries) := by
    field_simp
    rw [Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 3)]
  rw [hq]
  simpa using (irrational_sqrt3_mul_vol_of_CDT h).ratCast_mul (q := (1 / 3 : ℚ)) (by norm_num)

/-! ## The open part: `Vol(4₁) ∉ ℚ`, reduced to a `ℚ(√3)` statement -/

/-- **Exact reduction (proved):** `Vol(4₁)` is irrational iff
    `L(2, χ₋₃) ∉ ℚ · √3`. -/
theorem figureEightVolumeIrrational_iff_L_not_rat_sqrt3 :
    FigureEightVolumeIrrational ↔ ∀ r : ℚ, dirichletLChiMinus3Two ≠ (r : ℝ) * √3 := by
  have h3 : √3 * √3 = (3 : ℝ) := Real.mul_self_sqrt (by norm_num)
  have hs : (√3 : ℝ) ≠ 0 := by positivity
  unfold FigureEightVolumeIrrational
  rw [volFigureEightSeries_eq_L]
  constructor
  · intro hirr r hr
    apply hirr
    refine ⟨9 / 2 * r, ?_⟩
    rw [hr]; push_cast
    linear_combination (-(3 / 2 * (r : ℝ))) * h3
  · rintro hne ⟨s, hs'⟩
    apply hne (2 * s / 9)
    have hc : (3 * √3 / 2 : ℝ) ≠ 0 := by positivity
    apply mul_left_cancel₀ hc
    rw [← hs']; push_cast
    linear_combination (-(s : ℝ) / 3) * h3

/-- **Open target** (the `ℚ(√3)` analogue of CDT for `{1, L}`):
    `1, L(2, χ₋₃)` are linearly independent over `ℚ(√3)`, written as
    `ℚ`-linear independence of `1, √3, L, √3·L`.  Not known. -/
def LOneIndepOverQSqrt3 : Prop :=
  LinearIndependent ℚ ![(1 : ℝ), √3, dirichletLChiMinus3Two, √3 * dirichletLChiMinus3Two]

/-- **The open target would settle `Vol(4₁) ∉ ℚ` (proved implication).** -/
theorem figureEightVolumeIrrational_of_LOneIndepOverQSqrt3 (h : LOneIndepOverQSqrt3) :
    FigureEightVolumeIrrational := by
  rw [figureEightVolumeIrrational_iff_L_not_rat_sqrt3]
  intro r hr
  rw [LOneIndepOverQSqrt3, Fintype.linearIndependent_iff] at h
  have h0 := h ![0, r, -1, 0] (by
    simp [Fin.sum_univ_four, hr, Rat.smul_def])
  simpa using h0 2

end QOU.Transcendental.Volumes
