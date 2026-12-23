import QOU.Transcendental.HyperbolicVolume.MaxVolume
import QOU.Core.HyperbolicVolume.LorentzForm

set_option autoImplicit false

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof

namespace QOU.HyperbolicVolume

/-! ### The Lorentz form on Hermitian `2 × 2` matrices

`(a, w, c)` is the matrix `[[a, w], [w̄, c]]`; its determinant `Q = a c − |w|²` is the Lorentz
form (`QOU.Core.HyperbolicVolume.LorentzForm`), `liftH p` is timelike (`Q = t²`) and `liftB b`
is null. -/

/-- The Lorentz form with the archimedean absolute value, `|w|² = ‖w‖²`. -/
theorem Q_eq_norm (X : ℝ × ℂ × ℝ) : Q X = X.1 * X.2.2 - ‖X.2.1‖ ^ 2 := by
  rw [Q, Complex.normSq_eq_norm_sq]

theorem Q_liftH (p : H3) : Q (liftH p) = p.t ^ 2 := by
  simp [Q_eq_norm, liftH]

theorem Q_liftB (b : Option ℂ) : Q (liftB b) = 0 := by
  cases b <;> simp [Q_eq_norm, liftB]

theorem causal_liftH (p : H3) : Causal (liftH p) :=
  ⟨by rw [Q_liftH]; positivity, by simp only [liftH]; positivity, by simp [liftH]⟩

theorem causal_liftB (b : Option ℂ) : Causal (liftB b) := by
  refine ⟨by rw [Q_liftB], ?_, ?_⟩ <;> cases b <;> simp [liftB]

/-- **A future causal vector is a nonnegative combination of two ideal points**, `∞` and
`w/c`: `(a, w, c) = (Q/c)·(1, 0, 0) + c·(|w/c|², w/c, 1)`. -/
theorem causal_eq_comb {X : ℝ × ℂ × ℝ} (hX : Causal X) :
    ∃ l₁ l₂ : ℝ, 0 ≤ l₁ ∧ 0 ≤ l₂ ∧ ∃ b : Option ℂ,
      X = l₁ • liftB none + l₂ • liftB b := by
  obtain ⟨hq, ha, hc⟩ := hX
  rcases hc.lt_or_eq with hc | hc
  · refine ⟨Q X / X.2.2, X.2.2, div_nonneg hq hc.le, hc.le, some (X.2.1 / X.2.2), ?_⟩
    have hc0 : X.2.2 ≠ 0 := hc.ne'
    obtain ⟨a, w, c⟩ := X
    simp only at hc0 ⊢
    simp only [liftB, Prod.smul_mk, smul_eq_mul, Prod.mk_add_mk, mul_one, mul_zero,
      zero_add, Prod.mk.injEq]
    refine ⟨?_, ?_, trivial⟩
    · rw [Q_eq_norm, norm_div, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hc]
      field_simp; ring
    · rw [smul_zero, zero_add, Complex.real_smul, mul_div_cancel₀ _ (by exact_mod_cast hc0)]
  · have hw : X.2.1 = 0 := by
      rw [Q_eq_norm, ← hc, mul_zero, zero_sub, neg_nonneg] at hq
      exact norm_eq_zero.1 (pow_eq_zero_iff (n := 2) (by norm_num) |>.1
        (le_antisymm hq (sq_nonneg _)))
    refine ⟨X.1, 0, ha, le_refl _, none, ?_⟩
    obtain ⟨a, w, c⟩ := X
    simp only at hw hc ⊢
    simp [liftB, hw, ← hc]

/-- A future null vector is a nonnegative multiple of one ideal point. -/
theorem null_eq_smul {X : ℝ × ℂ × ℝ} (hX : Causal X) (h0 : Q X = 0) :
    ∃ κ : ℝ, 0 ≤ κ ∧ ∃ b : Option ℂ, X = κ • liftB b := by
  obtain ⟨-, ha, hc⟩ := hX
  rcases hc.lt_or_eq with hc | hc
  · refine ⟨X.2.2, hc.le, some (X.2.1 / X.2.2), ?_⟩
    have hc0 : X.2.2 ≠ 0 := hc.ne'
    obtain ⟨a, w, c⟩ := X
    simp only at hc0 h0 ⊢
    simp only [liftB, Prod.smul_mk, smul_eq_mul, mul_one, Prod.mk.injEq]
    refine ⟨?_, ?_, trivial⟩
    · rw [Q_eq_norm] at h0
      rw [norm_div, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hc]
      field_simp; simp only at h0; linarith
    · rw [Complex.real_smul, mul_div_cancel₀ _ (by exact_mod_cast hc0)]
  · have hw : X.2.1 = 0 := by
      rw [Q_eq_norm, ← hc, mul_zero, zero_sub, neg_eq_zero] at h0
      exact norm_eq_zero.1 (pow_eq_zero_iff (n := 2) (by norm_num) |>.1 h0)
    refine ⟨X.1, ha, none, ?_⟩
    obtain ⟨a, w, c⟩ := X
    simp only at hw hc ⊢
    simp [liftB, hw, ← hc]

/-! ### Pushing a vertex out to the sphere at infinity -/

section Push

variable {X O : ℝ × ℂ × ℝ}

/-- The first `s ≥ 0` at which `X − s O` leaves the future cone. -/
noncomputable def pushT (X O : ℝ × ℂ × ℝ) : ℝ := (Bf X O - Real.sqrt (disc X O)) / Q O

/-- If `X − s₀ O` is not timelike, then the discriminant is `≥ 0` and `pushT ≤ s₀`. -/
theorem pushT_le (hO : 0 < Q O) (s₀ : ℝ) (h : Q (X - s₀ • O) ≤ 0) :
    0 ≤ disc X O ∧ pushT X O ≤ s₀ := by
  have h1 := Q_push_mul (X := X) (O := O) s₀
  have hle : (Q O * s₀ - Bf X O) ^ 2 ≤ disc X O := by nlinarith
  refine ⟨le_trans (sq_nonneg _) hle, ?_⟩
  have := Real.abs_le_sqrt hle
  rw [pushT, div_le_iff₀ hO]
  linarith [le_abs_self (Q O * s₀ - Bf X O), neg_abs_le (Q O * s₀ - Bf X O)]

theorem pushT_nonneg (hX : Causal X) (hOc : Causal O) (hO : 0 < Q O) : 0 ≤ pushT X O := by
  have hB := Bf_nonneg hX hOc
  have : Real.sqrt (disc X O) ≤ Bf X O := by
    rw [← Real.sqrt_sq hB]
    exact Real.sqrt_le_sqrt (by rw [disc]; nlinarith [hX.1])
  exact div_nonneg (by linarith) hO.le

/-- The pushed vertex `X − pushT·O` is future null. -/
theorem push_causal_null (hOc : Causal O) (hO : 0 < Q O) :
    Causal (X - pushT X O • O) ∧ Q (X - pushT X O • O) = 0 := by
  have hOa : 0 < O.1 := by
    rcases hOc.2.1.lt_or_eq with h | h
    · exact h
    · rw [Q_eq_norm, ← h, zero_mul] at hO; nlinarith [sq_nonneg ‖O.2.1‖]
  have hOd : 0 < O.2.2 := by
    rcases hOc.2.2.lt_or_eq with h | h
    · exact h
    · rw [Q_eq_norm, ← h, mul_zero] at hO; nlinarith [sq_nonneg ‖O.2.1‖]
  -- at `s = X.c / O.c` the `c` entry vanishes, so `Q ≤ 0`; the same for `a`
  have hc : Q (X - (X.2.2 / O.2.2) • O) ≤ 0 := by
    have : (X - (X.2.2 / O.2.2) • O).2.2 = 0 := by
      simp only [Prod.snd_sub, Prod.smul_snd, smul_eq_mul]; field_simp; ring
    rw [Q_eq_norm, this, mul_zero]; nlinarith [sq_nonneg ‖(X - (X.2.2 / O.2.2) • O).2.1‖]
  have ha : Q (X - (X.1 / O.1) • O) ≤ 0 := by
    have : (X - (X.1 / O.1) • O).1 = 0 := by
      simp only [Prod.fst_sub, Prod.smul_fst, smul_eq_mul]; field_simp; ring
    rw [Q_eq_norm, this, zero_mul]; nlinarith [sq_nonneg ‖(X - (X.1 / O.1) • O).2.1‖]
  obtain ⟨hD, hsc⟩ := pushT_le hO _ hc
  obtain ⟨-, hsa⟩ := pushT_le hO _ ha
  have hnull : Q (X - pushT X O • O) = 0 := by
    have h1 := Q_push_mul (X := X) (O := O) (pushT X O)
    have h2 : Q O * pushT X O - Bf X O = -Real.sqrt (disc X O) := by
      rw [pushT, mul_div_cancel₀ _ hO.ne']; ring
    rw [h2, neg_sq, Real.sq_sqrt hD, sub_self] at h1
    exact (mul_eq_zero.1 h1).resolve_left hO.ne'
  refine ⟨⟨hnull.ge, ?_, ?_⟩, hnull⟩
  · simp only [Prod.fst_sub, Prod.smul_fst, smul_eq_mul]
    rw [le_div_iff₀ hOa] at hsa; linarith
  · simp only [Prod.snd_sub, Prod.smul_snd, smul_eq_mul]
    rw [le_div_iff₀ hOd] at hsc; linarith

end Push

/-! ### Geodesic simplices -/

/-- A vertex in `H³ ∪ ∂H³`: a point of `H³` or an ideal point. -/
noncomputable def lift : H3 ⊕ Option ℂ → ℝ × ℂ × ℝ
  | .inl p => liftH p
  | .inr b => liftB b

theorem causal_lift (x : H3 ⊕ Option ℂ) : Causal (lift x) := by
  cases x with
  | inl p => exact causal_liftH p
  | inr b => exact causal_liftB b

/-- **The geodesic simplex** with vertices `P₀, …, P₃` in `H³ ∪ ∂H³`: the points whose vector
is a nonnegative combination of the vertices' vectors (the hyperbolic convex hull). The
straight simplex of the straightening map is the case where all four vertices are in `H³`. -/
def geodSimplex (P : Fin 4 → H3 ⊕ Option ℂ) : Set H3 :=
  {p | ∃ μ : Fin 4 → ℝ, (∀ i, 0 ≤ μ i) ∧ liftH p = ∑ i, μ i • lift (P i)}

theorem geodSimplex_inr (v : Fin 4 → Option ℂ) : geodSimplex (Sum.inr ∘ v) = idealTet v := rfl

/-- **Every geodesic simplex lies in an ideal tetrahedron.** Push each vertex out along the
ray from the barycentre `O = Σ Xᵢ` to the sphere at infinity: `Nᵢ = Xᵢ − sᵢ O` is null, and
`Σ Nᵢ = (1 − Σ sᵢ) O`, so each `Xᵢ` is a nonnegative combination of the `Nᵢ`. -/
theorem geodSimplex_subset_idealTet (P : Fin 4 → H3 ⊕ Option ℂ) :
    ∃ v : Fin 4 → Option ℂ, geodSimplex P ⊆ idealTet v := by
  by_cases hfin : ∃ k p, P k = .inl p
  swap
  · push_neg at hfin
    have hb : ∀ i, ∃ b, P i = .inr b := fun i => by
      cases h : P i with
      | inl p => exact absurd h (hfin i p)
      | inr b => exact ⟨b, rfl⟩
    choose v hv using hb
    refine ⟨v, ?_⟩
    rw [show P = Sum.inr ∘ v from funext hv, geodSimplex_inr]
  obtain ⟨k, pk, hk⟩ := hfin
  set X : Fin 4 → ℝ × ℂ × ℝ := fun i => lift (P i) with hXdef
  have hXc : ∀ i, Causal (X i) := fun i => causal_lift _
  set O := ∑ i, X i with hOdef
  have hOc : Causal O := causal_sum X hXc _
  have hO : 0 < Q O := by
    have h1 : O = X k + ∑ i ∈ Finset.univ.erase k, X i :=
      (Finset.add_sum_erase _ _ (Finset.mem_univ k)).symm
    have h2 := Q_add_ge (hXc k) (causal_sum X hXc (Finset.univ.erase k))
    have h3 : Q (X k) = pk.t ^ 2 := by simp only [X, hk, lift, Q_liftH]
    have h4 : 0 < pk.t ^ 2 := by have := pk.pos; positivity
    rw [h1]; linarith
  set s : Fin 4 → ℝ := fun i => pushT (X i) O with hsdef
  set N : Fin 4 → ℝ × ℂ × ℝ := fun i => X i - s i • O with hNdef
  have hN : ∀ i, Causal (N i) ∧ Q (N i) = 0 := fun i => push_causal_null hOc hO
  have hs : ∀ i, 0 ≤ s i := fun i => pushT_nonneg (hXc i) hOc hO
  have hXN : ∀ i, X i = N i + s i • O := fun i => by simp [N]
  set S := ∑ i, s i with hSdef
  have hsumN : ∑ i, N i = (1 - S) • O := by
    simp only [N, Finset.sum_sub_distrib, ← Finset.sum_smul, sub_smul, one_smul, hOdef, hSdef]
  choose κ hκ b hb using fun i => null_eq_smul (hN i).1 (hN i).2
  have hlift : ∀ μ : Fin 4 → ℝ, ∑ i, μ i • lift (P i) = ∑ i, μ i • N i + (∑ i, μ i * s i) • O := by
    intro μ
    calc ∑ i, μ i • lift (P i) = ∑ i, μ i • (N i + s i • O) :=
          Finset.sum_congr rfl fun i _ => by rw [← hXN i]
      _ = ∑ i, μ i • N i + (∑ i, μ i * s i) • O := by
          simp only [smul_add, Finset.sum_add_distrib, smul_smul, Finset.sum_smul]
  by_cases hS : S < 1
  · refine ⟨b, ?_⟩
    rintro q ⟨μ, hμ, hq⟩
    set c := (∑ i, μ i * s i) * (1 - S)⁻¹ with hcdef
    have hc : 0 ≤ c := mul_nonneg (Finset.sum_nonneg fun i _ => mul_nonneg (hμ i) (hs i))
      (inv_nonneg.2 (by linarith))
    refine ⟨fun i => (μ i + c) * κ i, fun i => mul_nonneg (add_nonneg (hμ i) hc) (hκ i), ?_⟩
    have hO' : O = (1 - S)⁻¹ • ∑ i, N i := by
      rw [hsumN, smul_smul, inv_mul_cancel₀ (by linarith), one_smul]
    rw [hq, hlift]
    calc ∑ i, μ i • N i + (∑ i, μ i * s i) • O = ∑ i, μ i • N i + c • ∑ i, N i := by
          rw [hO', smul_smul]
      _ = ∑ i, (μ i + c) • N i := by
          rw [Finset.smul_sum, ← Finset.sum_add_distrib]; simp only [add_smul]
      _ = ∑ i, ((μ i + c) * κ i) • liftB (b i) :=
          Finset.sum_congr rfl fun i _ => by rw [hb i, smul_smul]
  · -- every pushed vertex is `0`: all vertices are multiples of `O`
    obtain ⟨hOa, hOd⟩ := pos_of_Q_pos hOc hO
    have hd := congrArg (fun Y : ℝ × ℂ × ℝ => Y.2.2) hsumN
    have ha := congrArg (fun Y : ℝ × ℂ × ℝ => Y.1) hsumN
    simp only [Prod.snd_sum, Prod.fst_sum, Prod.smul_snd, Prod.smul_fst, smul_eq_mul] at hd ha
    have hd0 : ∀ i ∈ (Finset.univ : Finset (Fin 4)), 0 ≤ (N i).2.2 := fun i _ => (hN i).1.2.2
    have ha0 : ∀ i ∈ (Finset.univ : Finset (Fin 4)), 0 ≤ (N i).1 := fun i _ => (hN i).1.2.1
    have hsd : ∑ i, (N i).2.2 = 0 := le_antisymm (by rw [hd]; nlinarith)
      (Finset.sum_nonneg hd0)
    have hS1 : 1 - S = 0 := by
      rw [hsd] at hd; exact (mul_eq_zero.1 hd.symm).resolve_right hOd.ne'
    rw [hS1, zero_mul] at ha
    have hNd := (Finset.sum_eq_zero_iff_of_nonneg hd0).1 hsd
    have hNa := (Finset.sum_eq_zero_iff_of_nonneg ha0).1 ha
    have hN0 : ∀ i, N i = 0 := by
      intro i
      have hq := (hN i).2
      rw [Q_eq_norm, hNa i (Finset.mem_univ _), zero_mul, zero_sub, neg_eq_zero] at hq
      have hw : (N i).2.1 = 0 := norm_eq_zero.1 (pow_eq_zero_iff (n := 2) (by norm_num) |>.1 hq)
      exact Prod.ext (hNa i (Finset.mem_univ _)) (Prod.ext hw (hNd i (Finset.mem_univ _)))
    obtain ⟨l₁, l₂, hl₁, hl₂, b0, hb0⟩ := causal_eq_comb hOc
    refine ⟨![none, b0, none, none], ?_⟩
    rintro q ⟨μ, hμ, hq⟩
    obtain ⟨t, htdef⟩ : ∃ t, ∑ i, μ i * s i = t := ⟨_, rfl⟩
    have ht : 0 ≤ t := htdef ▸ Finset.sum_nonneg fun i _ => mul_nonneg (hμ i) (hs i)
    refine ⟨![t * l₁, t * l₂, 0, 0], ?_, ?_⟩
    · intro i; fin_cases i <;> simp [mul_nonneg ht hl₁, mul_nonneg ht hl₂]
    · rw [hq, hlift, htdef]
      simp only [hN0, smul_zero, Finset.sum_const_zero, zero_add, hb0, smul_add, smul_smul,
        Fin.sum_univ_four]
      simp

/-- **Every geodesic simplex in `H³` has volume at most `v₃`**, the volume of the regular
ideal tetrahedron, whatever its vertices in `H³ ∪ ∂H³`. -/
theorem vol_geodSimplex_le (P : Fin 4 → H3 ⊕ Option ℂ) :
    H3.vol (geodSimplex P) ≤ ENNReal.ofReal (blochD ωReg) := by
  obtain ⟨v, hv⟩ := geodSimplex_subset_idealTet P
  exact (measure_mono hv).trans (vol_idealTet_le v)

end QOU.HyperbolicVolume
