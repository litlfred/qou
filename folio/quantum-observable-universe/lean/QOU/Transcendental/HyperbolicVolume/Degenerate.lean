import QOU.Transcendental.HyperbolicVolume.Lorentz

set_option autoImplicit false

open MeasureTheory Set Complex QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-! ### Linear functionals on Hermitian matrices, and the null sets they cut out -/

/-- The linear functional `(a, w, c) ↦ x₀ a + x₁ Re w + x₂ Im w + x₃ c`. -/
def lin (x : Fin 4 → ℝ) (X : ℝ × ℂ × ℝ) : ℝ :=
  x 0 * X.1 + x 1 * X.2.1.re + x 2 * X.2.1.im + x 3 * X.2.2

theorem lin_add (x : Fin 4 → ℝ) (X Y : ℝ × ℂ × ℝ) : lin x (X + Y) = lin x X + lin x Y := by
  simp only [lin, Prod.fst_add, Prod.snd_add, Complex.add_re, Complex.add_im]; ring

theorem lin_smul (x : Fin 4 → ℝ) (s : ℝ) (X : ℝ × ℂ × ℝ) : lin x (s • X) = s * lin x X := by
  simp only [lin, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, Complex.smul_re, Complex.smul_im]
  ring

theorem lin_sum (x : Fin 4 → ℝ) (μ : Fin 4 → ℝ) (Y : Fin 4 → ℝ × ℂ × ℝ) :
    lin x (∑ i, μ i • Y i) = ∑ i, μ i * lin x (Y i) := by
  simp only [Fin.sum_univ_four, lin_add, lin_smul]

/-- The coordinates of `(a, w, c)` in `ℝ⁴`. -/
def rowV (X : ℝ × ℂ × ℝ) : Fin 4 → ℝ := ![X.1, X.2.1.re, X.2.1.im, X.2.2]

/-- The `4 × 4` matrix whose rows are four Hermitian matrices. -/
def rowsM (Y : Fin 4 → ℝ × ℂ × ℝ) : Matrix (Fin 4) (Fin 4) ℝ := Matrix.of fun i j => rowV (Y i) j

theorem rowsM_mulVec (Y : Fin 4 → ℝ × ℂ × ℝ) (x : Fin 4 → ℝ) :
    Matrix.mulVec (rowsM Y) x = fun i => lin x (Y i) := by
  funext i
  simp only [rowsM, Matrix.mulVec, dotProduct, Matrix.of_apply, Fin.sum_univ_four, rowV, lin,
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three]
  simp only [Matrix.vecHead, Matrix.vecTail, Function.comp, Matrix.cons_val_succ,
    Matrix.cons_val_zero]
  ring

/-- Four linearly dependent vectors are all killed by one nonzero functional. -/
theorem exists_lin_kill {Y : Fin 4 → ℝ × ℂ × ℝ} (h : (rowsM Y).det = 0) :
    ∃ x : Fin 4 → ℝ, x ≠ 0 ∧ ∀ i, lin x (Y i) = 0 := by
  obtain ⟨x, hx, hM⟩ := Matrix.exists_mulVec_eq_zero_iff.2 h
  refine ⟨x, hx, fun i => ?_⟩
  have := congr_fun hM i
  rw [rowsM_mulVec] at this; exact this

/-- **A sphere, plane or empty set in `H³` has volume zero**: for `x ≠ 0`, the set
`x₀(|z|² + t²) + x₁ Re z + x₂ Im z + x₃ = 0`. -/
theorem vol_lin_null {x : Fin 4 → ℝ} (hx : x ≠ 0) : H3.vol {p : H3 | lin x (liftH p) = 0} = 0 := by
  set A : Set (ℂ × ℝ) :=
    {q | x 0 * (‖q.1‖ ^ 2 + q.2 ^ 2) + x 1 * q.1.re + x 2 * q.1.im + x 3 = 0} with hAdef
  have hA : MeasurableSet A :=
    (isClosed_eq (by fun_prop) continuous_const).measurableSet
  rw [H3.vol, H3.measurableEmbedding_coords.comap_apply]
  have hM : H3.coords '' {p : H3 | lin x (liftH p) = 0} ⊆ A := by
    rintro _ ⟨p, hp, rfl⟩
    simp only [mem_setOf_eq, lin, liftH] at hp
    simp only [hAdef, mem_setOf_eq, H3.coords]
    linarith
  refine measure_mono_null hM ?_
  suffices h0 : (volume.prod volume : Measure (ℂ × ℝ)) A = 0 from
    withDensity_absolutelyContinuous _ _ h0
  rw [Measure.measure_prod_null hA]
  by_cases h0 : x 0 = 0
  · -- `x₀ = 0`: the slice over `z` is all of `ℝ` on a line, and empty off it
    have hline : volume {w : ℂ | x 1 * w.re + x 2 * w.im + x 3 = 0} = 0 := by
      by_cases h12 : x 1 = 0 ∧ x 2 = 0
      · have h3 : x 3 ≠ 0 := by
          intro h3; apply hx; funext i; fin_cases i
          · exact h0
          · exact h12.1
          · exact h12.2
          · exact h3
        have : {w : ℂ | x 1 * w.re + x 2 * w.im + x 3 = 0} = ∅ := by
          ext w; simp [h12.1, h12.2, h3]
        rw [this, measure_empty]
      · set a : ℂ := ⟨x 2, -x 1⟩
        have ha : a ≠ 0 := by
          intro h; apply h12
          have h1 := congrArg Complex.re h; have h2 := congrArg Complex.im h
          simp [a] at h1 h2; exact ⟨h2, h1⟩
        have hn : 0 < x 1 ^ 2 + x 2 ^ 2 := by
          rcases not_and_or.1 h12 with h | h
          · have := pow_pos (abs_pos.2 h) 2; rw [sq_abs] at this; nlinarith [sq_nonneg (x 2)]
          · have := pow_pos (abs_pos.2 h) 2; rw [sq_abs] at this; nlinarith [sq_nonneg (x 1)]
        set k := -x 3 / (x 1 ^ 2 + x 2 ^ 2)
        have hk : k * (x 1 ^ 2 + x 2 ^ 2) = -x 3 := div_mul_cancel₀ _ hn.ne'
        have : {w : ℂ | x 1 * w.re + x 2 * w.im + x 3 = 0}
            = {w : ℂ | cross a (w - ⟨k * x 1, k * x 2⟩) = 0} := by
          ext w; simp only [mem_setOf_eq, cross_eq, sub_re, sub_im, a]
          constructor <;> intro h <;> linarith
        rw [this]; exact volume_line ha _
    rw [Filter.EventuallyEq, ae_iff]
    refine measure_mono_null (fun z hz => ?_) hline
    simp only [mem_setOf_eq, Pi.zero_apply] at hz ⊢
    by_contra hne
    apply hz
    have : Prod.mk z ⁻¹' A = ∅ := by
      ext t; simp only [hAdef, mem_preimage, mem_setOf_eq, h0, zero_mul, zero_add,
        mem_empty_iff_false, iff_false]
      intro h; exact hne (by linarith)
    rw [this, measure_empty]
  · -- `x₀ ≠ 0`: each slice has at most two points
    refine Filter.Eventually.of_forall fun z => ?_
    set r := -(x 0 * ‖z‖ ^ 2 + x 1 * z.re + x 2 * z.im + x 3) / x 0
    have hsub : Prod.mk z ⁻¹' A ⊆ {Real.sqrt r, -Real.sqrt r} := by
      intro t ht
      simp only [hAdef, mem_preimage, mem_setOf_eq] at ht
      have htr : t ^ 2 = r := by
        rw [eq_div_iff h0]; linarith
      have hr : 0 ≤ r := htr ▸ sq_nonneg t
      have : t ^ 2 = Real.sqrt r ^ 2 := by rw [Real.sq_sqrt hr, htr]
      rcases sq_eq_sq_iff_eq_or_eq_neg.1 this with h | h
      · exact Or.inl h
      · exact Or.inr h
    exact measure_mono_null hsub ((Set.toFinite _).measure_zero _)

/-- The cone on four vectors that one nonzero functional kills lies in a null set. -/
theorem cone_subset_lin {Y : Fin 4 → ℝ × ℂ × ℝ} {x : Fin 4 → ℝ} (h : ∀ i, lin x (Y i) = 0) :
    {p : H3 | ∃ μ : Fin 4 → ℝ, liftH p = ∑ i, μ i • Y i} ⊆ {p | lin x (liftH p) = 0} := by
  rintro p ⟨μ, hμ⟩
  show lin x (liftH p) = 0
  rw [hμ, lin_sum]; simp [h]

/-- **A flat ideal tetrahedron has volume zero**: one whose four null vectors are linearly
dependent (coincident vertices, or four vertices on one circle). -/
theorem vol_idealTet_eq_zero_of_det {v : Fin 4 → Option ℂ} (h : (rowsM (liftB ∘ v)).det = 0) :
    H3.vol (idealTet v) = 0 := by
  obtain ⟨x, hx, hk⟩ := exists_lin_kill h
  refine measure_mono_null (fun p hp => ?_) (vol_lin_null hx)
  obtain ⟨μ, -, hμ⟩ := hp
  exact cone_subset_lin hk ⟨μ, hμ⟩

/-- **An ideal tetrahedron with two coincident vertices has volume zero.** -/
theorem vol_idealTet_eq_zero_of_not_injective {v : Fin 4 → Option ℂ}
    (h : ¬ Function.Injective v) : H3.vol (idealTet v) = 0 := by
  simp only [Function.Injective, not_forall] at h
  obtain ⟨i, j, hij, hne⟩ := h
  refine vol_idealTet_eq_zero_of_det (Matrix.det_zero_of_row_eq hne ?_)
  funext k; simp [rowsM, hij]

/-- **Only the regular tetrahedron has volume `v₃`**: an ideal tetrahedron of volume `v₃` has
four distinct vertices (and then, by `vol_idealTet_eq_iff`, cross-ratio `e^{±iπ/3}`). -/
theorem injective_of_vol_idealTet_eq {v : Fin 4 → Option ℂ}
    (h : H3.vol (idealTet v) = ENNReal.ofReal (QOU.Archimedean.FiveTermProof.blochD ω)) :
    Function.Injective v := by
  by_contra hn
  rw [vol_idealTet_eq_zero_of_not_injective hn] at h
  have := (ENNReal.ofReal_eq_zero.1 h.symm)
  linarith [blochD_ω_pos]

end QOU.HyperbolicVolume
