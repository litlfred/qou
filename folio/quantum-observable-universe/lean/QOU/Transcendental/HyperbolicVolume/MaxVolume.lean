import QOU.Transcendental.HyperbolicVolume.RegularTetrahedron
import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum.VolChartIsMaxOnRegular

set_option autoImplicit false

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume

open IdealTetrahedronConcavity BlochWignerLobachevsky ClausenFunctionMathlibFiller

/-- The first two dihedral angles of the tetrahedron of shape `z`. -/
noncomputable def anglePair (z : ℂ) : ℝ × ℝ := (tetAngle₁ z, tetAngle₂ z)

theorem anglePair_mem {z : ℂ} (hz : 0 < z.im) : anglePair z ∈ angleSimplex := by
  obtain ⟨h2, h3⟩ := tet_im_pos z hz
  have hs := tetAngles_sum_eq_pi z hz
  have a1 := arg_mem_Ioo_of_im_pos z hz
  have a2 := arg_mem_Ioo_of_im_pos _ h2
  have a3 := arg_mem_Ioo_of_im_pos _ h3
  simp only [tetAngle₁, tetAngle₂, tetAngle₃] at hs
  refine ⟨a1.1, a2.1, ?_⟩
  show z.arg + (1 / (1 - z)).arg < π
  linarith [a3.1]

/-- In the upper half plane `D(z)` is the Lobachevsky volume chart at the dihedral angles. -/
theorem blochD_eq_volChart {z : ℂ} (hz : 0 < z.im) : blochD z = volChart (anglePair z) := by
  rw [blochD_eq_lob hz, BlochWigner_lob, volChart]
  have hs := tetAngles_sum_eq_pi z hz
  simp only [anglePair]
  rw [show tetAngle₃ z = π - tetAngle₁ z - tetAngle₂ z by linarith]

theorem regular_mem : ((π / 3, π / 3) : ℝ × ℝ) ∈ angleSimplex :=
  ⟨by positivity, by positivity, by show π / 3 + π / 3 < π; linarith [Real.pi_pos]⟩

/-- The regular shape `ωReg = e^{iπ/3}`. -/
noncomputable def ωReg : ℂ := exp (((π / 3 : ℝ) : ℂ) * I)

theorem ω_eq : ωReg = (1 / 2 : ℂ) + (Real.sqrt 3 / 2 : ℝ) * I := by
  rw [ωReg, ← Complex.cos_add_sin_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin,
    Real.cos_pi_div_three, Real.sin_pi_div_three]
  push_cast; ring

theorem ω_im : 0 < ωReg.im := by
  rw [ω_eq]; simp

theorem arg_ω : ωReg.arg = π / 3 := by
  rw [ωReg, Complex.arg_exp_mul_I, toIocMod_eq_self]
  constructor <;> linarith [Real.pi_pos]

theorem one_div_one_sub_ω : 1 / (1 - ωReg) = ωReg := by
  have h3 : (Real.sqrt 3 : ℂ) ^ 2 = 3 := by
    rw [← Complex.ofReal_pow, Real.sq_sqrt (by norm_num)]; norm_num
  have hne : (1 : ℂ) - ωReg ≠ 0 := by
    intro h; have := congrArg Complex.im h
    rw [Complex.sub_im, Complex.one_im, Complex.zero_im] at this; linarith [ω_im]
  rw [div_eq_iff hne, ω_eq]
  push_cast
  linear_combination (1 / 4 : ℂ) * I ^ 2 * h3 + (3 / 4 : ℂ) * Complex.I_sq

theorem anglePair_ω : anglePair ωReg = (π / 3, π / 3) := by
  simp only [anglePair, tetAngle₁, tetAngle₂]; rw [one_div_one_sub_ω, arg_ω]

/-- `D(ωReg) = Л(π/3) + Л(π/3) + Л(π/3)`, the value of the chart at the regular angles. -/
theorem blochD_ω : blochD ωReg = volChart (π / 3, π / 3) := by
  rw [blochD_eq_volChart ω_im, anglePair_ω]

theorem blochD_ω_pos : 0 < blochD ωReg := blochD_pos' ω_im

/-- **`|D(z)| ≤ D(e^{iπ/3})` for every `z`.** -/
theorem abs_blochD_le (z : ℂ) : |blochD z| ≤ blochD ωReg := by
  rcases lt_trichotomy z.im 0 with h | h | h
  · have hc : 0 < ((starRingEnd ℂ) z).im := by simpa using h
    have := blochD_pos' hc
    rw [blochD_conj] at this
    rw [abs_of_neg (by linarith), ← neg_neg (blochD z), ← blochD_conj (z := z) , neg_neg,
      blochD_eq_volChart hc, blochD_ω]
    exact volChart_isMaxOn_regular (anglePair_mem hc)
  · have hz : z = (z.re : ℂ) := Complex.ext (by simp) (by simp [h])
    rw [hz, blochD_ofReal, abs_zero]; exact blochD_ω_pos.le
  · rw [abs_of_pos (blochD_pos' h), blochD_eq_volChart h, blochD_ω]
    exact volChart_isMaxOn_regular (anglePair_mem h)

/-- In the upper half plane, the two dihedral angles `π/3, π/3` force the shape `ωReg`. -/
theorem eq_ω_of_anglePair {z : ℂ} (hz : 0 < z.im) (ha : anglePair z = (π / 3, π / 3)) :
    z = ωReg := by
  simp only [anglePair, tetAngle₁, tetAngle₂, Prod.mk.injEq] at ha
  obtain ⟨h1, h2⟩ := ha
  obtain ⟨hw, -⟩ := tet_im_pos z hz
  set w := 1 / (1 - z) with hwdef
  have hw0 : w ≠ 0 := by intro h; rw [h, Complex.zero_im] at hw; exact lt_irrefl _ hw
  have hz1 : (1 : ℂ) - z ≠ 0 := by
    intro h; have := congrArg Complex.im h
    rw [Complex.sub_im, Complex.one_im, Complex.zero_im] at this; linarith
  have ez : z = (‖z‖ : ℂ) * ωReg := by
    conv_lhs => rw [← Complex.norm_mul_exp_arg_mul_I z]
    rw [h1, ωReg]
  have ew : w = (‖w‖ : ℂ) * ωReg := by
    conv_lhs => rw [← Complex.norm_mul_exp_arg_mul_I w]
    rw [h2, ωReg]
  have hprod : (1 - z) * w = 1 := by rw [hwdef]; field_simp
  have hω : ωReg * (1 - ωReg) = 1 := by
    have := one_div_one_sub_ω
    have hne : (1 : ℂ) - ωReg ≠ 0 := by
      intro h; rw [h, div_zero] at this
      have := congrArg Complex.im this
      rw [Complex.zero_im] at this; linarith [ω_im]
    rw [div_eq_iff hne] at this; exact this.symm
  set r := ‖z‖; set s := ‖w‖
  rw [ez, ew] at hprod
  have key : ((s * (1 - r) : ℝ) : ℂ) * ωReg = ((1 - r * s : ℝ) : ℂ) := by
    push_cast; linear_combination hprod - ((r : ℂ) * s) * hω
  have him := congrArg Complex.im key
  rw [Complex.im_ofReal_mul, Complex.ofReal_im] at him
  have hs : s ≠ 0 := norm_ne_zero_iff.2 hw0
  have hr : r = 1 := by
    rcases mul_eq_zero.1 him with h | h
    · rcases mul_eq_zero.1 h with h | h
      · exact absurd h hs
      · linarith
    · exact absurd h (ne_of_gt ω_im)
  rw [ez, hr]; simp

/-- **Equality case:** `|D(z)| = D(ωReg)` exactly for `z = ωReg` and `z = ωReḡ`. -/
theorem abs_blochD_eq_iff (z : ℂ) :
    |blochD z| = blochD ωReg ↔ z = ωReg ∨ z = (starRingEnd ℂ) ωReg := by
  have up : ∀ {u : ℂ}, 0 < u.im → blochD u = blochD ωReg → u = ωReg := by
    intro u hu he
    rw [blochD_eq_volChart hu, blochD_ω] at he
    have hmax : IsMaxOn volChart angleSimplex (anglePair u) := by
      intro q hq; show volChart q ≤ volChart (anglePair u)
      rw [he]; exact volChart_isMaxOn_regular hq
    exact eq_ω_of_anglePair hu
      (strictConcaveOn_volChart.eq_of_isMaxOn hmax volChart_isMaxOn_regular
        (anglePair_mem hu) regular_mem)
  constructor
  · intro he
    rcases lt_trichotomy z.im 0 with h | h | h
    · have hc : 0 < ((starRingEnd ℂ) z).im := by simpa using h
      have hneg : blochD z < 0 := blochD_neg_of_im_neg h
      rw [abs_of_neg hneg, ← blochD_conj] at he
      right; rw [← up hc he]; simp
    · have hz : z = (z.re : ℂ) := Complex.ext (by simp) (by simp [h])
      rw [hz, blochD_ofReal, abs_zero] at he; linarith [blochD_ω_pos]
    · rw [abs_of_pos (blochD_pos' h)] at he; exact Or.inl (up h he)
  · rintro (rfl | rfl)
    · exact abs_of_pos blochD_ω_pos
    · rw [blochD_conj, abs_neg]; exact abs_of_pos blochD_ω_pos

/-! ### Every ideal tetrahedron, degenerate ones included -/

/-- A repeated vertex can be moved anywhere: the cone only grows. -/
theorem idealTet_subset_update (v : Fin 4 → Option ℂ) {i j : Fin 4} (hij : i ≠ j)
    (h : v i = v j) (x : Option ℂ) : idealTet v ⊆ idealTet (Function.update v j x) := by
  rintro p ⟨μ, hμ, hp⟩
  refine ⟨fun k => if k = j then 0 else if k = i then μ i + μ j else μ k, ?_, ?_⟩
  · intro k; dsimp only; split_ifs
    · exact le_refl _
    · exact add_nonneg (hμ i) (hμ j)
    · exact hμ k
  · have hterm : ∀ k, (if k = j then 0 else if k = i then μ i + μ j else μ k) •
          liftB (Function.update v j x k)
        = μ k • liftB (v k) + ((if k = i then μ j • liftB (v j) else 0)
            - (if k = j then μ j • liftB (v j) else 0)) := by
      intro k
      by_cases hkj : k = j
      · subst hkj; simp [hij.symm]
      · by_cases hki : k = i
        · subst hki; simp [hkj, add_smul, h]
        · simp [hkj, hki]
    rw [hp, Finset.sum_congr rfl (fun k _ => hterm k), Finset.sum_add_distrib,
      Finset.sum_sub_distrib, Finset.sum_ite_eq', Finset.sum_ite_eq']
    simp

theorem exists_injective_superset_aux (n : ℕ) : ∀ v : Fin 4 → Option ℂ,
    4 - (Finset.univ.image v).card ≤ n →
      ∃ w : Fin 4 → Option ℂ, Function.Injective w ∧ idealTet v ⊆ idealTet w := by
  induction n with
  | zero =>
    intro v hv
    refine ⟨v, ?_, subset_rfl⟩
    have hc : (Finset.univ.image v).card = (Finset.univ : Finset (Fin 4)).card := by
      have := Finset.card_image_le (s := Finset.univ) (f := v)
      simp only [Finset.card_univ, Fintype.card_fin] at this ⊢; omega
    have := Finset.card_image_iff.1 hc
    intro a b hab; exact this (Finset.mem_coe.2 (Finset.mem_univ a))
      (Finset.mem_coe.2 (Finset.mem_univ b)) hab
  | succ n ih =>
    intro v hv
    by_cases hinj : Function.Injective v
    · exact ⟨v, hinj, subset_rfl⟩
    obtain ⟨i, j, hvij, hij⟩ : ∃ i j, v i = v j ∧ i ≠ j := by
      simp only [Function.Injective, not_forall] at hinj
      obtain ⟨i, j, h, hne⟩ := hinj; exact ⟨i, j, h, hne⟩
    obtain ⟨x, hx⟩ := Infinite.exists_notMem_finset (Finset.univ.image v)
    set v' := Function.update v j x
    have hsub : insert x (Finset.univ.image v) ⊆ Finset.univ.image v' := by
      intro y hy
      rcases Finset.mem_insert.1 hy with rfl | hy
      · exact Finset.mem_image.2 ⟨j, Finset.mem_univ _, by simp [v']⟩
      · obtain ⟨k, -, rfl⟩ := Finset.mem_image.1 hy
        by_cases hkj : k = j
        · subst hkj
          exact Finset.mem_image.2 ⟨i, Finset.mem_univ _, by simp [v', hij, hvij]⟩
        · exact Finset.mem_image.2 ⟨k, Finset.mem_univ _, by simp [v', hkj]⟩
    have hcard := Finset.card_le_card hsub
    rw [Finset.card_insert_of_notMem hx] at hcard
    obtain ⟨w, hw, hsw⟩ := ih v' (by omega)
    exact ⟨w, hw, (idealTet_subset_update v hij hvij x).trans hsw⟩

/-- Every ideal tetrahedron, degenerate or not, lies in one with four distinct vertices. -/
theorem exists_injective_superset (v : Fin 4 → Option ℂ) :
    ∃ w : Fin 4 → Option ℂ, Function.Injective w ∧ idealTet v ⊆ idealTet w :=
  exists_injective_superset_aux 4 v (by omega)

theorem vol_idealTet_le_of_injective {w : Fin 4 → Option ℂ} (hw : Function.Injective w) :
    H3.vol (idealTet w) ≤ ENNReal.ofReal (blochD ωReg) := by
  by_cases hn : ∃ i, w i = none
  · obtain ⟨i, hi⟩ := hn
    rw [← idealTet_perm w (Equiv.swap 0 i)]
    set u := w ∘ Equiv.swap 0 i
    have hu : Function.Injective u := hw.comp (Equiv.injective _)
    have h0 : u 0 = none := by simp [u, hi]
    have hs : ∀ k : Fin 4, k ≠ 0 → ∃ a, u k = some a := fun k hk =>
      Option.ne_none_iff_exists'.1 (fun h => hk (hu (h.trans h0.symm)))
    obtain ⟨a, ha⟩ := hs 1 (by decide)
    obtain ⟨b, hb⟩ := hs 2 (by decide)
    obtain ⟨c, hc⟩ := hs 3 (by decide)
    have hab : a ≠ b := fun h => absurd (hu (ha.trans (h ▸ hb.symm))) (by decide)
    have heq : u = ![none, some a, some b, some c] := by
      funext k; fin_cases k <;> simp [h0, ha, hb, hc]
    rw [heq, vol_idealTet_infty hab]
    exact ENNReal.ofReal_le_ofReal (abs_blochD_le _)
  · push_neg at hn
    have hs : ∀ k, ∃ a, w k = some a := fun k => Option.ne_none_iff_exists'.1 (hn k)
    obtain ⟨a, ha⟩ := hs 0
    obtain ⟨b, hb⟩ := hs 1
    obtain ⟨c, hc⟩ := hs 2
    obtain ⟨d, hd⟩ := hs 3
    have hne : ∀ {k l : Fin 4} {p q : ℂ}, k ≠ l → w k = some p → w l = some q → p ≠ q :=
      fun hkl hp hq hpq => hkl (hw (hp.trans (hpq ▸ hq.symm)))
    have heq : w = ![some a, some b, some c, some d] := by
      funext k; fin_cases k <;> simp [ha, hb, hc, hd]
    rw [heq, vol_idealTet (hne (by decide) ha hb) (hne (by decide) ha hd)
      (hne (by decide) hb hd) (hne (by decide) hc hd)]
    exact ENNReal.ofReal_le_ofReal (abs_blochD_le _)

/-- **Every ideal tetrahedron in `H³` has volume at most `v₃ = D(e^{iπ/3}) = Cl₂(π/3)`**, for
any four vertices in `ℂ ∪ {∞}`, coincident ones included. -/
theorem vol_idealTet_le (v : Fin 4 → Option ℂ) :
    H3.vol (idealTet v) ≤ ENNReal.ofReal (blochD ωReg) := by
  obtain ⟨w, hw, hsub⟩ := exists_injective_superset v
  exact (measure_mono hsub).trans (vol_idealTet_le_of_injective hw)

theorem blochD_ω_eq_Cl_2 : blochD ωReg = Cl_2 (π / 3) :=
  QOU.Archimedean.Cl2PentagonFromBlochWigner.blochD_exp _

/-- **Uniqueness** (four finite vertices): the volume is `v₃` exactly when the cross-ratio is
`e^{±iπ/3}`, that is, when the tetrahedron is regular. -/
theorem vol_idealTet_eq_iff {a b c d : ℂ} (hab : a ≠ b) (had : a ≠ d) (hbd : b ≠ d)
    (hcd : c ≠ d) :
    H3.vol (idealTet ![some a, some b, some c, some d]) = ENNReal.ofReal (blochD ωReg) ↔
      ((a - c) * (b - d) / ((a - b) * (c - d)) = ωReg ∨
        (a - c) * (b - d) / ((a - b) * (c - d)) = (starRingEnd ℂ) ωReg) := by
  rw [vol_idealTet hab had hbd hcd,
    ENNReal.ofReal_eq_ofReal_iff (abs_nonneg _) blochD_ω_pos.le, abs_blochD_eq_iff]

/-- **Uniqueness** with one vertex at `∞`: the volume is `v₃` exactly when the triangle
`u₁ u₂ u₃` is equilateral. -/
theorem vol_idealTet_infty_eq_iff {u1 u2 u3 : ℂ} (h12 : u1 ≠ u2) :
    H3.vol (idealTet ![none, some u1, some u2, some u3]) = ENNReal.ofReal (blochD ωReg) ↔
      ((u3 - u1) / (u2 - u1) = ωReg ∨ (u3 - u1) / (u2 - u1) = (starRingEnd ℂ) ωReg) := by
  rw [vol_idealTet_infty h12,
    ENNReal.ofReal_eq_ofReal_iff (abs_nonneg _) blochD_ω_pos.le, abs_blochD_eq_iff]

end QOU.HyperbolicVolume
