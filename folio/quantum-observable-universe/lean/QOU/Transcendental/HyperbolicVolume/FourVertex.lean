import QOU.Transcendental.HyperbolicVolume.Cone
import QOU.Transcendental.HyperbolicVolume.Shape
import QOU.Transcendental.MassTheory.BlochRigidity.Instance.BlochDConj
import QOU.Transcendental.MassTheory.BlochRigidity.Instance.BlochDInv
import QOU.Transcendental.BraidKnotOctonion.BlochWignerPositive

set_option autoImplicit false

open MeasureTheory Set Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume

/-- **A flat tetrahedron has volume zero**: when its three finite vertices are collinear. -/
theorem vol_idealTet_infty_flat {u1 u2 u3 : ℂ} (h12 : u1 ≠ u2)
    (hκ : cross (u2 - u1) (u3 - u1) = 0) :
    H3.vol (idealTet ![none, some u1, some u2, some u3]) = 0 := by
  have hsub : idealTet ![none, some u1, some u2, some u3] ⊆
      {p : H3 | cross (u2 - u1) (p.z - u1) = 0} := by
    intro p hp
    rw [mem_idealTet_infty] at hp
    obtain ⟨μ0, _, a, _, b, _, c, _, _, hz, hs⟩ := hp
    have hzr : p.z.re = a * u1.re + b * u2.re + c * u3.re := by rw [hz]; simp
    have hzi : p.z.im = a * u1.im + b * u2.im + c * u3.im := by rw [hz]; simp
    obtain rfl : a = 1 - b - c := by linarith
    rw [cross_eq] at hκ
    show cross (u2 - u1) (p.z - u1) = 0
    rw [cross_eq]
    simp only [sub_re, sub_im, hzr, hzi] at hκ ⊢
    linear_combination c * hκ
  refine measure_mono_null hsub ?_
  rw [H3.vol, H3.measurableEmbedding_coords.comap_apply]
  have hM : H3.coords '' {p : H3 | cross (u2 - u1) (p.z - u1) = 0} ⊆
      {w : ℂ | cross (u2 - u1) (w - u1) = 0} ×ˢ (univ : Set ℝ) := by
    rintro _ ⟨p, hp, rfl⟩; exact ⟨hp, trivial⟩
  refine measure_mono_null hM ?_
  have h0 : (volume.prod volume : Measure (ℂ × ℝ))
      ({w : ℂ | cross (u2 - u1) (w - u1) = 0} ×ˢ (univ : Set ℝ)) = 0 := by
    rw [Measure.prod_prod, volume_line (sub_ne_zero.2 h12.symm), zero_mul]
  exact withDensity_absolutelyContinuous _ _ h0

theorem exists_angle_mod (θ1 θ : ℝ) :
    ∃ δ : ℝ, 0 ≤ δ ∧ δ < 2 * π ∧ exp (((θ1 + δ : ℝ) : ℂ) * I) = exp ((θ : ℂ) * I) := by
  refine ⟨toIcoMod Real.two_pi_pos 0 (θ - θ1), (toIcoMod_mem_Ico' _ _).1,
    by simpa using (toIcoMod_mem_Ico' Real.two_pi_pos (θ - θ1)).2, ?_⟩
  have h := toIcoMod_add_toIcoDiv_zsmul Real.two_pi_pos 0 (θ - θ1)
  set n := toIcoDiv Real.two_pi_pos 0 (θ - θ1)
  have e : ((θ1 + toIcoMod Real.two_pi_pos 0 (θ - θ1) : ℝ) : ℂ) * I
      = (θ : ℂ) * I + (-n : ℤ) * (2 * π * I) := by
    have h' : toIcoMod Real.two_pi_pos 0 (θ - θ1) = θ - θ1 - n * (2 * π) := by
      rw [zsmul_eq_mul] at h; linarith
    rw [h']; push_cast; ring
  rw [e, Complex.exp_add, exp_int_mul_two_pi_mul_I, mul_one]

/-- The circumcentre of a positively oriented triangle. -/
noncomputable def circumcenter (u1 u2 u3 : ℂ) : ℂ :=
  u1 + ⟨(‖u2 - u1‖ ^ 2 * (u3 - u1).im - ‖u3 - u1‖ ^ 2 * (u2 - u1).im) / (2 * cross (u2 - u1) (u3 - u1)),
    ((u2 - u1).re * ‖u3 - u1‖ ^ 2 - (u3 - u1).re * ‖u2 - u1‖ ^ 2) / (2 * cross (u2 - u1) (u3 - u1))⟩

theorem norm_sub_circumcenter {u1 u2 u3 : ℂ} (hκ : cross (u2 - u1) (u3 - u1) ≠ 0) :
    ‖u2 - circumcenter u1 u2 u3‖ = ‖u1 - circumcenter u1 u2 u3‖ ∧
    ‖u3 - circumcenter u1 u2 u3‖ = ‖u1 - circumcenter u1 u2 u3‖ := by
  rw [cross_eq] at hκ
  simp only [sub_re, sub_im] at hκ
  have h2 : ‖u2 - circumcenter u1 u2 u3‖ ^ 2 = ‖u1 - circumcenter u1 u2 u3‖ ^ 2 := by
    simp only [circumcenter, sq_norm_eq, cross_eq, sub_re, sub_im, add_re, add_im]
    field_simp
    ring
  have h3 : ‖u3 - circumcenter u1 u2 u3‖ ^ 2 = ‖u1 - circumcenter u1 u2 u3‖ ^ 2 := by
    simp only [circumcenter, sq_norm_eq, cross_eq, sub_re, sub_im, add_re, add_im]
    field_simp
    ring
  exact ⟨(sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).1 h2,
    (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).1 h3⟩

theorem cross_sub_self (a : ℂ) : cross a 0 = 0 := by simp [cross_eq]

/-- **The tetrahedron `∞, u₁, u₂, u₃`, positively oriented, has volume `D(z)`**, where
`z = (u₃ − u₁)/(u₂ − u₁)`. -/
theorem vol_idealTet_infty_pos {u1 u2 u3 : ℂ} (hκ : 0 < cross (u2 - u1) (u3 - u1)) :
    H3.vol (idealTet ![none, some u1, some u2, some u3])
      = ENNReal.ofReal (blochD ((u3 - u1) / (u2 - u1))) := by
  set o := circumcenter u1 u2 u3
  set R := ‖u1 - o‖ with hRdef
  obtain ⟨hR2, hR3⟩ := norm_sub_circumcenter hκ.ne'
  have hu21 : u2 ≠ u1 := fun h => by rw [h, sub_self, cross_eq] at hκ; simp at hκ
  have hu31 : u3 ≠ u1 := fun h => by rw [h, sub_self, cross_sub_self] at hκ; exact lt_irrefl _ hκ
  have hRpos : 0 < R := by
    rcases (norm_nonneg (u1 - o)).lt_or_eq with h | h
    · exact h
    · exfalso
      have h1 : u1 = o := sub_eq_zero.1 (norm_eq_zero.1 h.symm)
      have h2 : u2 = o := sub_eq_zero.1 (norm_eq_zero.1 (hR2.trans h.symm))
      exact hu21 (h2.trans h1.symm)
  have hpol : ∀ u : ℂ, ‖u - o‖ = R → (R : ℂ) * exp ((arg (u - o) : ℂ) * I) = u - o := by
    intro u hu; rw [← hu]; exact norm_mul_exp_arg_mul_I _
  obtain ⟨δ2, h20, h22, he2⟩ := exists_angle_mod (arg (u1 - o)) (arg (u2 - o))
  obtain ⟨δ3, h30, h32, he3⟩ := exists_angle_mod (arg (u1 - o)) (arg (u3 - o))
  set ψ1 := arg (u1 - o)
  have hv1 : o + (R : ℂ) * exp ((ψ1 : ℂ) * I) = u1 := by rw [hpol u1 rfl]; ring
  have hv2 : o + (R : ℂ) * exp (((ψ1 + δ2 : ℝ) : ℂ) * I) = u2 := by rw [he2, hpol u2 hR2]; ring
  have hv3 : o + (R : ℂ) * exp (((ψ1 + δ3 : ℝ) : ℂ) * I) = u3 := by rw [he3, hpol u3 hR3]; ring
  have hδ2 : 0 < δ2 := by
    rcases h20.lt_or_eq with h | h
    · exact h
    · exfalso; apply hu21; rw [← hv2, ← hv1, ← h, add_zero]
  have hδ3 : 0 < δ3 := by
    rcases h30.lt_or_eq with h | h
    · exact h
    · exfalso; apply hu31; rw [← hv3, ← hv1, ← h, add_zero]
  have hκ' : cross (u2 - u1) (u3 - u1) =
      R ^ 2 * (4 * Real.sin (δ2 / 2) * Real.sin ((δ3 - δ2) / 2) * Real.sin (δ2 / 2 + (δ3 - δ2) / 2)) := by
    rw [cross_edge o u1 u2 u3, ← sin_add_sin_sub_sin]
    rw [show u1 - o = (R : ℂ) * exp ((ψ1 : ℂ) * I) by rw [← hv1]; ring,
      show u2 - o = (R : ℂ) * exp (((ψ1 + δ2 : ℝ) : ℂ) * I) by rw [← hv2]; ring,
      show u3 - o = (R : ℂ) * exp (((ψ1 + δ3 : ℝ) : ℂ) * I) by rw [← hv3]; ring,
      cross_exp, cross_exp, cross_exp]
    rw [show ψ1 + δ3 - (ψ1 + δ2) = 2 * ((δ3 - δ2) / 2) by ring,
      show ψ1 + δ3 - ψ1 = 2 * (δ2 / 2) + 2 * ((δ3 - δ2) / 2) by ring,
      show ψ1 + δ2 - ψ1 = 2 * (δ2 / 2) by ring]
    ring
  have hs2 : 0 < Real.sin (δ2 / 2) := Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hs3 : 0 < Real.sin (δ2 / 2 + (δ3 - δ2) / 2) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have h23 : δ2 < δ3 := by
    by_contra hc; push_neg at hc
    have : Real.sin ((δ3 - δ2) / 2) ≤ 0 := by
      have := Real.sin_nonneg_of_nonneg_of_le_pi (x := -((δ3 - δ2) / 2)) (by linarith) (by linarith)
      rw [Real.sin_neg] at this; linarith
    have : cross (u2 - u1) (u3 - u1) ≤ 0 := by
      rw [hκ']
      have : 0 ≤ R ^ 2 * (4 * Real.sin (δ2 / 2) * Real.sin (δ2 / 2 + (δ3 - δ2) / 2)) := by positivity
      nlinarith
    linarith
  have hT := idealTet_infty_eq (o := o) (R := R) rfl hR2 hR3 hκ
  have hM := vol_idealTetrahedron_eq_blochD (o := o) (R := R) (ψ1 := ψ1) (ψ2 := ψ1 + δ2)
    (ψ3 := ψ1 + δ3) hRpos (by linarith) (by linarith) (by linarith)
  rw [idealTetrahedron, hv1, hv2, hv3] at hM
  rw [hT, hM, shape]

theorem im_div_eq_cross (d2 d3 : ℂ) : (d3 / d2).im = cross d2 d3 / Complex.normSq d2 := by
  rw [Complex.div_im, cross_eq]; ring

theorem blochD_pos' {z : ℂ} (hz : 0 < z.im) : 0 < blochD z := by
  rw [blochD_eq_lob hz]; exact QOU.Archimedean.BlochWignerPositive.blochWigner_lob_pos hz

theorem blochD_neg_of_im_neg {z : ℂ} (hz : z.im < 0) : blochD z < 0 := by
  have h := blochD_pos' (z := (starRingEnd ℂ) z) (by simpa using hz)
  rw [blochD_conj] at h; linarith

/-- **Every ideal tetrahedron with a vertex at `∞`**: its volume is `|D(z)|`, with
`z = (u₃ − u₁)/(u₂ − u₁)`; the sign of `D(z)` is the orientation of `u₁, u₂, u₃`. -/
theorem vol_idealTet_infty {u1 u2 u3 : ℂ} (h12 : u1 ≠ u2) :
    H3.vol (idealTet ![none, some u1, some u2, some u3])
      = ENNReal.ofReal |blochD ((u3 - u1) / (u2 - u1))| := by
  have hn : 0 < Complex.normSq (u2 - u1) := Complex.normSq_pos.2 (sub_ne_zero.2 h12.symm)
  rcases lt_trichotomy (cross (u2 - u1) (u3 - u1)) 0 with hκ | hκ | hκ
  · have hσ : (![none, some u1, some u3, some u2] : Fin 4 → Option ℂ) ∘ Equiv.swap 2 3
        = ![none, some u1, some u2, some u3] := by
      funext i; fin_cases i <;> rfl
    have hκ' : 0 < cross (u3 - u1) (u2 - u1) := by
      rw [cross_eq] at hκ ⊢; linarith
    have him : ((u3 - u1) / (u2 - u1)).im < 0 := by
      rw [im_div_eq_cross]; exact div_neg_of_neg_of_pos hκ hn
    rw [← hσ, idealTet_perm, vol_idealTet_infty_pos hκ',
      show (u2 - u1) / (u3 - u1) = ((u3 - u1) / (u2 - u1))⁻¹ by rw [inv_div], blochD_inv,
      abs_of_neg (blochD_neg_of_im_neg him)]
  · have hre : (u3 - u1) / (u2 - u1) = (((u3 - u1) / (u2 - u1)).re : ℂ) := by
      apply Complex.ext
      · simp
      · rw [im_div_eq_cross, hκ, zero_div]; simp
    rw [vol_idealTet_infty_flat h12 hκ, hre, blochD_ofReal, abs_zero, ENNReal.ofReal_zero]
  · have him : 0 < ((u3 - u1) / (u2 - u1)).im := by
      rw [im_div_eq_cross]; exact div_pos hκ hn
    rw [vol_idealTet_infty_pos hκ, abs_of_pos (blochD_pos' him)]

theorem smul_eq_conj_inv {x : ℂ} (_hx : x ≠ 0) : (‖x‖ ^ 2)⁻¹ • x = ((starRingEnd ℂ) x)⁻¹ := by
  rw [Complex.inv_def, Complex.real_smul, Complex.conj_conj, Complex.normSq_conj,
    Complex.sq_norm, mul_comm]

/-- **The volume of an ideal tetrahedron with four finite vertices** `a, b, c, d` is
`|D(z)|`, `z` their cross-ratio `(a − c)(b − d)/((a − b)(c − d))`. -/
theorem vol_idealTet {a b c d : ℂ} (hab : a ≠ b) (had : a ≠ d) (hbd : b ≠ d) (hcd : c ≠ d) :
    H3.vol (idealTet ![some a, some b, some c, some d])
      = ENNReal.ofReal |blochD ((a - c) * (b - d) / ((a - b) * (c - d)))| := by
  have ha : a - d ≠ 0 := sub_ne_zero.2 had
  have hb : b - d ≠ 0 := sub_ne_zero.2 hbd
  have hc : c - d ≠ 0 := sub_ne_zero.2 hcd
  set A := ((starRingEnd ℂ) (a - d))⁻¹
  set B := ((starRingEnd ℂ) (b - d))⁻¹
  set C := ((starRingEnd ℂ) (c - d))⁻¹
  have h1 : (fun i => ((![some a, some b, some c, some d] : Fin 4 → Option ℂ) i).map (· + -d))
      = ![some (a - d), some (b - d), some (c - d), some 0] := by
    funext i; fin_cases i <;> simp [sub_eq_add_neg]
  have h2 : bInv ∘ (![some (a - d), some (b - d), some (c - d), some 0] : Fin 4 → Option ℂ)
      = ![some A, some B, some C, none] := by
    funext i; fin_cases i
    · show bInv (some (a - d)) = some A
      simp only [bInv, if_neg ha, smul_eq_conj_inv ha, A]
    · show bInv (some (b - d)) = some B
      simp only [bInv, if_neg hb, smul_eq_conj_inv hb, B]
    · show bInv (some (c - d)) = some C
      simp only [bInv, if_neg hc, smul_eq_conj_inv hc, C]
    · show bInv (some 0) = none
      simp [bInv]
  have h3 : (![some A, some B, some C, none] : Fin 4 → Option ℂ) ∘ (finRotate 4).symm
      = ![none, some A, some B, some C] := by
    funext i; fin_cases i <;> rfl
  have hAB : A ≠ B := by
    intro h
    apply hab
    have := congrArg (fun w => (starRingEnd ℂ) w⁻¹) h
    simp only [inv_inv, Complex.conj_conj, A, B] at this
    linear_combination this
  rw [← vol_idealTet_map_add (-d), h1, ← vol_idealTet_bInv, h2, ← idealTet_perm _ (finRotate 4).symm,
    h3, vol_idealTet_infty hAB]
  have hz : (C - A) / (B - A) = (starRingEnd ℂ) ((a - c) * (b - d) / ((a - b) * (c - d))) := by
    have ha' : (starRingEnd ℂ) (a - d) ≠ 0 := (map_ne_zero _).2 ha
    have hb' : (starRingEnd ℂ) (b - d) ≠ 0 := (map_ne_zero _).2 hb
    have hc' : (starRingEnd ℂ) (c - d) ≠ 0 := (map_ne_zero _).2 hc
    have hab' : (starRingEnd ℂ) (a - b) ≠ 0 := (map_ne_zero _).2 (sub_ne_zero.2 hab)
    simp only [A, B, C, map_div₀, map_mul, map_sub] at hab' ha' hb' hc' ⊢
    generalize (starRingEnd ℂ) a = x at *
    generalize (starRingEnd ℂ) b = y at *
    generalize (starRingEnd ℂ) c = w at *
    generalize (starRingEnd ℂ) d = u at *
    have e1 : x - u ≠ 0 := ha'
    have e2 : y - u ≠ 0 := hb'
    have e3 : w - u ≠ 0 := hc'
    have e4 : x - y ≠ 0 := hab'
    rw [div_eq_div_iff (by
        intro h; apply e4
        have : (y - u)⁻¹ = (x - u)⁻¹ := sub_eq_zero.1 h
        rw [inv_inj] at this; linear_combination -this) (mul_ne_zero e4 e3)]
    field_simp
    ring
  rw [hz, blochD_conj, abs_neg]

end QOU.HyperbolicVolume
