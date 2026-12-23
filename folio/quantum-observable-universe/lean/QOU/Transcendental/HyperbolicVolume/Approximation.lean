import QOU.Transcendental.HyperbolicVolume.Degenerate

set_option autoImplicit false

open MeasureTheory Set Complex QOU.FluidDynamics Filter Topology

namespace QOU.HyperbolicVolume

/-! ### Finite simplices exhausting an ideal tetrahedron -/

/-- The point of `H³` on the ray of a future timelike vector. -/
noncomputable def ptOf (X : ℝ × ℂ × ℝ) (hQ : 0 < Q X) (hc : 0 < X.2.2) : H3 :=
  ⟨X.2.1 / X.2.2, Real.sqrt (Q X) / X.2.2, div_pos (Real.sqrt_pos.2 hQ) hc⟩

theorem liftH_ptOf (X : ℝ × ℂ × ℝ) (hQ : 0 < Q X) (hc : 0 < X.2.2) :
    liftH (ptOf X hQ hc) = (X.2.2)⁻¹ • X := by
  obtain ⟨a, w, c⟩ := X
  simp only at hc
  simp only [liftH, ptOf, Prod.smul_mk, smul_eq_mul, Prod.mk.injEq]
  refine ⟨?_, ?_, ?_⟩
  · rw [div_pow, Real.sq_sqrt hQ.le, norm_div, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hc, Q]
    simp only
    field_simp; ring
  · rw [Complex.real_smul, div_eq_inv_mul]; push_cast; ring
  · field_simp

theorem Bf_liftB_pos {b b' : Option ℂ} (h : b ≠ b') : 0 < Bf (liftB b) (liftB b') := by
  cases b with
  | none =>
    cases b' with
    | none => exact absurd rfl h
    | some z' => simp [Bf, liftB]
  | some z =>
    cases b' with
    | none => simp [Bf, liftB]
    | some z' =>
      have hz : z - z' ≠ 0 := sub_ne_zero.2 (fun e => h (by rw [e]))
      have := Complex.normSq_pos.2 hz
      simp only [Bf, liftB, mul_one, sq_norm_eq]
      rw [Complex.normSq_apply, sub_re, sub_im] at this
      nlinarith

section Exhaust

variable {v : Fin 4 → Option ℂ}

/-- The barycentre `O = Σ Nᵢ` of an ideal tetrahedron. -/
noncomputable def bary (v : Fin 4 → Option ℂ) : ℝ × ℂ × ℝ := ∑ i, liftB (v i)

/-- The vertex `Nᵢ + ε O`: the point at parameter `ε` on the ray from the barycentre to the
`i`-th ideal vertex (it tends to the ideal vertex as `ε → 0`). -/
noncomputable def inVert (v : Fin 4 → Option ℂ) (ε : ℝ) (i : Fin 4) : ℝ × ℂ × ℝ :=
  liftB (v i) + ε • bary v

theorem causal_bary (v : Fin 4 → Option ℂ) : Causal (bary v) :=
  causal_sum _ (fun _ => causal_liftB _) _

theorem Q_bary_pos (hv : Function.Injective v) : 0 < Q (bary v) := by
  have h01 : v 0 ≠ v 1 := fun h => absurd (hv h) (by decide)
  have hb : bary v = (liftB (v 0) + liftB (v 1)) + (liftB (v 2) + liftB (v 3)) := by
    simp only [bary, Fin.sum_univ_four]; abel
  rw [hb]
  have h1 := Q_add_ge ((causal_liftB (v 0)).add (causal_liftB (v 1)))
    ((causal_liftB (v 2)).add (causal_liftB (v 3)))
  have h2 : Q (liftB (v 0) + liftB (v 1)) = 2 * Bf (liftB (v 0)) (liftB (v 1)) := by
    rw [Q_add, Q_liftB, Q_liftB]; ring
  have := Bf_liftB_pos h01
  linarith

theorem causal_inVert {ε : ℝ} (hε : 0 ≤ ε) (i : Fin 4) : Causal (inVert v ε i) :=
  (causal_liftB _).add ((causal_bary v).smul hε)

theorem Q_inVert_pos (hv : Function.Injective v) {ε : ℝ} (hε : 0 < ε) (i : Fin 4) :
    0 < Q (inVert v ε i) := by
  rw [inVert, Q_add, Q_liftB]
  have hs : Q (ε • bary v) = ε ^ 2 * Q (bary v) := by
    simp only [Q_eq, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, Complex.smul_re,
      Complex.smul_im]; ring
  have := Bf_nonneg (causal_liftB (v i)) ((causal_bary v).smul hε.le)
  have := Q_bary_pos hv
  rw [hs]; nlinarith [sq_pos_of_pos hε]

theorem inVert_c_pos (hv : Function.Injective v) {ε : ℝ} (hε : 0 < ε) (i : Fin 4) :
    0 < (inVert v ε i).2.2 :=
  (pos_of_Q_pos (causal_inVert hε.le i) (Q_inVert_pos hv hε i)).2

/-- The finite vertices of the truncated tetrahedron. -/
noncomputable def truncPt (hv : Function.Injective v) {ε : ℝ} (hε : 0 < ε) (i : Fin 4) : H3 :=
  ptOf (inVert v ε i) (Q_inVert_pos hv hε i) (inVert_c_pos hv hε i)

/-- A geodesic simplex with finite vertices is the cone on any positive multiples of their
lifts. -/
theorem geodSimplex_inl_eq {P : Fin 4 → H3} {Y : Fin 4 → ℝ × ℂ × ℝ} {κ : Fin 4 → ℝ}
    (hκ : ∀ i, 0 < κ i) (hY : ∀ i, liftH (P i) = κ i • Y i) :
    geodSimplex (Sum.inl ∘ P) = {p | ∃ μ : Fin 4 → ℝ, (∀ i, 0 ≤ μ i) ∧
      liftH p = ∑ i, μ i • Y i} := by
  ext p; constructor
  · rintro ⟨μ, hμ, h⟩
    refine ⟨fun i => μ i * κ i, fun i => mul_nonneg (hμ i) (hκ i).le, ?_⟩
    rw [h]; refine Finset.sum_congr rfl fun i _ => ?_
    simp only [Function.comp, lift, hY, smul_smul]
  · rintro ⟨μ, hμ, h⟩
    refine ⟨fun i => μ i * (κ i)⁻¹, fun i => mul_nonneg (hμ i) (inv_pos.2 (hκ i)).le, ?_⟩
    rw [h]; refine Finset.sum_congr rfl fun i _ => ?_
    simp only [Function.comp, lift, hY, smul_smul, mul_assoc, inv_mul_cancel₀ (hκ i).ne',
      mul_one]

theorem truncSimplex_eq (hv : Function.Injective v) {ε : ℝ} (hε : 0 < ε) :
    geodSimplex (Sum.inl ∘ truncPt hv hε) = {p | ∃ μ : Fin 4 → ℝ, (∀ i, 0 ≤ μ i) ∧
      liftH p = ∑ i, μ i • inVert v ε i} :=
  geodSimplex_inl_eq (fun i => inv_pos.2 (inVert_c_pos hv hε i))
    (fun _ => liftH_ptOf _ _ _)

/-- Moving in from `ε` to `ε' ≤ ε`: `N_j + ε O = (N_j + ε' O) + d Σᵢ (Nᵢ + ε' O)`. -/
theorem inVert_eq_comb {ε ε' : ℝ} (hε' : 0 ≤ ε') (j : Fin 4) :
    inVert v ε j = inVert v ε' j + ((ε - ε') / (1 + 4 * ε')) • ∑ i, inVert v ε' i := by
  have hd : (1 + 4 * ε') ≠ 0 := by linarith
  have hs : ∑ i, inVert v ε' i = (1 + 4 * ε') • bary v := by
    simp only [inVert, Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ,
      Fintype.card_fin]
    rw [show (∑ i, liftB (v i)) = bary v from rfl]
    rw [← Nat.cast_smul_eq_nsmul ℝ, smul_smul, add_smul, one_smul]; push_cast; ring_nf
  rw [hs, smul_smul, div_mul_cancel₀ _ hd]
  simp only [inVert]; module

theorem truncSet_mono (hv : Function.Injective v) {ε ε' : ℝ} (hε : 0 < ε) (hε' : 0 < ε')
    (h : ε' ≤ ε) : geodSimplex (Sum.inl ∘ truncPt hv hε) ⊆ geodSimplex (Sum.inl ∘ truncPt hv hε') := by
  rw [truncSimplex_eq, truncSimplex_eq]
  rintro p ⟨μ, hμ, hp⟩
  set d := (ε - ε') / (1 + 4 * ε')
  have hd : 0 ≤ d := div_nonneg (by linarith) (by linarith)
  refine ⟨fun i => μ i + d * ∑ j, μ j, fun i => add_nonneg (hμ i)
    (mul_nonneg hd (Finset.sum_nonneg fun j _ => hμ j)), ?_⟩
  rw [hp]
  simp only [inVert_eq_comb (ε := ε) hε'.le, smul_add, Finset.sum_add_distrib, smul_smul,
    add_smul, Finset.smul_sum]
  congr 1
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [← Finset.sum_smul, ← Finset.sum_mul, mul_comm]

theorem truncSet_subset (hv : Function.Injective v) {ε : ℝ} (hε : 0 < ε) :
    geodSimplex (Sum.inl ∘ truncPt hv hε) ⊆ idealTet v := by
  rw [truncSimplex_eq]
  rintro p ⟨μ, hμ, hp⟩
  refine ⟨fun i => μ i + ε * ∑ j, μ j, fun i => add_nonneg (hμ i)
    (mul_nonneg hε.le (Finset.sum_nonneg fun j _ => hμ j)), ?_⟩
  rw [hp]
  simp only [inVert, bary, smul_add, Finset.sum_add_distrib, smul_smul, add_smul,
    Finset.smul_sum]
  congr 1
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [← Finset.sum_smul, ← Finset.sum_mul, mul_comm]

/-- An interior point (all barycentric weights positive) lies in a truncated tetrahedron. -/
theorem mem_truncSet_of_pos (hv : Function.Injective v) {p : H3} {lam : Fin 4 → ℝ}
    (hlam : ∀ i, 0 < lam i) (hp : liftH p = ∑ i, lam i • liftB (v i)) :
    ∃ n : ℕ, p ∈ geodSimplex (Sum.inl ∘ truncPt hv (Nat.one_div_pos_of_nat (n := n))) := by
  set L := ∑ i, lam i
  have hL : 0 < L := Finset.sum_pos (fun i _ => hlam i) Finset.univ_nonempty
  set m := Finset.univ.inf' Finset.univ_nonempty lam
  have hm : 0 < m := (Finset.lt_inf'_iff _).2 fun i _ => hlam i
  have hmi : ∀ i, m ≤ lam i := fun i => Finset.inf'_le _ (Finset.mem_univ i)
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (div_pos hm hL)
  refine ⟨n, ?_⟩
  set ε : ℝ := 1 / ((n : ℝ) + 1)
  have hε : 0 < ε := Nat.one_div_pos_of_nat
  rw [truncSimplex_eq]
  set C := L / (1 + 4 * ε)
  have hC : C ≤ L := div_le_self hL.le (by linarith)
  have hεC : ε * C ≤ m := by
    have : ε * L < m := by rwa [lt_div_iff₀ hL] at hn
    nlinarith
  refine ⟨fun i => lam i - ε * C, fun i => by linarith [hmi i], ?_⟩
  rw [hp]
  have hsum : ∑ i, (lam i - ε * C) = C := by
    rw [Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
      nsmul_eq_mul]
    simp only [C]; field_simp; ring
  simp only [inVert, bary, smul_add, Finset.sum_add_distrib, smul_smul, Finset.smul_sum]
  rw [Finset.sum_comm (f := fun i j => ((lam i - ε * C) * ε) • liftB (v j))]
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [← Finset.sum_smul, ← add_smul]
  congr 1
  rw [← Finset.sum_mul, hsum]; ring

/-- The faces of an ideal tetrahedron are null. -/
theorem vol_faces_null (v : Fin 4 → Option ℂ) (j : Fin 4) :
    H3.vol {p : H3 | ∃ μ : Fin 4 → ℝ, (∀ i, 0 ≤ μ i) ∧ μ j = 0 ∧
      liftH p = ∑ i, μ i • liftB (v i)} = 0 := by
  set Y := Function.update (fun i => liftB (v i)) j 0
  have hdet : (rowsM Y).det = 0 := by
    refine Matrix.det_eq_zero_of_row_eq_zero j fun k => ?_
    simp only [rowsM, Y, rowV, Matrix.of_apply, Function.update_self, Prod.fst_zero,
      Prod.snd_zero, Complex.zero_re, Complex.zero_im]
    fin_cases k <;> rfl
  obtain ⟨x, hx, hk⟩ := exists_lin_kill hdet
  refine measure_mono_null (fun p hp => ?_) (vol_lin_null hx)
  obtain ⟨μ, -, hj, hμ⟩ := hp
  refine cone_subset_lin hk ⟨μ, ?_⟩
  rw [hμ]; refine Finset.sum_congr rfl fun i _ => ?_
  by_cases hij : i = j
  · subst hij; simp [hj, Y]
  · simp [Y, Function.update_of_ne hij]

/-- **Finite simplices exhaust an ideal tetrahedron.** Truncating along the rays from the
barycentre (`ε = 1/(n+1)`) gives simplices with all four vertices in `H³`, increasing in `n`,
inside the ideal tetrahedron, with volumes tending to its volume. -/
theorem tendsto_vol_truncSimplex (hv : Function.Injective v) :
    Tendsto (fun n : ℕ => H3.vol (geodSimplex (Sum.inl ∘
      truncPt hv (Nat.one_div_pos_of_nat (n := n))))) atTop (𝓝 (H3.vol (idealTet v))) := by
  set S : ℕ → Set H3 := fun n => geodSimplex (Sum.inl ∘ truncPt hv (Nat.one_div_pos_of_nat (n := n)))
  have hmono : Monotone S := by
    intro m n hmn
    refine truncSet_mono hv _ _ ?_
    gcongr
  have hlim := tendsto_measure_iUnion_atTop (μ := H3.vol) hmono
  suffices h : H3.vol (⋃ n, S n) = H3.vol (idealTet v) by rw [← h]; exact hlim
  refine le_antisymm (measure_mono (iUnion_subset fun n => truncSet_subset hv _)) ?_
  set F : Set H3 := ⋃ j : Fin 4, {p : H3 | ∃ μ : Fin 4 → ℝ, (∀ i, 0 ≤ μ i) ∧ μ j = 0 ∧
      liftH p = ∑ i, μ i • liftB (v i)}
  have hF : H3.vol F = 0 := measure_iUnion_null fun j => vol_faces_null v j
  have hsub : idealTet v ⊆ (⋃ n, S n) ∪ F := by
    rintro p ⟨μ, hμ, hp⟩
    by_cases hpos : ∀ i, 0 < μ i
    · obtain ⟨n, hn⟩ := mem_truncSet_of_pos hv hpos hp
      exact Or.inl (mem_iUnion.2 ⟨n, hn⟩)
    · push_neg at hpos
      obtain ⟨j, hj⟩ := hpos
      exact Or.inr (mem_iUnion.2 ⟨j, μ, hμ, le_antisymm hj (hμ j), hp⟩)
  calc H3.vol (idealTet v) ≤ H3.vol ((⋃ n, S n) ∪ F) := measure_mono hsub
    _ ≤ H3.vol (⋃ n, S n) + H3.vol F := measure_union_le _ _
    _ = H3.vol (⋃ n, S n) := by rw [hF, add_zero]

end Exhaust

end QOU.HyperbolicVolume

namespace QOU.HyperbolicVolume

/-- **The regular ideal tetrahedron is exhausted by finite simplices**: their volumes tend to
`v₃ = Cl₂(π/3)`. -/
theorem tendsto_vol_truncSimplex_regular :
    let v : Fin 4 → Option ℂ := ![none, some 0, some 1, some ω]
    ∃ hv : Function.Injective v,
      Tendsto (fun n : ℕ => H3.vol (geodSimplex (Sum.inl ∘
        truncPt hv (Nat.one_div_pos_of_nat (n := n))))) atTop
        (𝓝 (ENNReal.ofReal (ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3)))) := by
  intro v
  have h01 : (0 : ℂ) ≠ 1 := zero_ne_one
  have hω0 : ω ≠ 0 := fun h => by have := ω_im; rw [h, Complex.zero_im] at this; exact lt_irrefl _ this
  have hω1 : ω ≠ 1 := fun h => by have := ω_im; rw [h, Complex.one_im] at this; exact lt_irrefl _ this
  have hv : Function.Injective v := by
    intro i j h
    fin_cases i <;> fin_cases j <;> simp_all [v, eq_comm]
  refine ⟨hv, ?_⟩
  have := tendsto_vol_truncSimplex hv
  rwa [show idealTet v = idealTet ![none, some 0, some 1, some (exp (((Real.pi / 3 : ℝ) : ℂ) * I))]
    from rfl, vol_regular_idealTet] at this

end QOU.HyperbolicVolume
