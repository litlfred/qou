import QOU.Transcendental.HyperbolicVolume.Approximation

set_option autoImplicit false

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped ComplexConjugate

namespace QOU.HyperbolicVolume

/-! ### `SL₂(ℂ)` acting on Hermitian matrices, `X ↦ g X g*`

`(a, w, c)` is `[[a, w], [w̄, c]]`; the entries of `g X g*` are written out. -/

section Herm

variable (g : Matrix (Fin 2) (Fin 2) ℂ) (X : ℝ × ℂ × ℝ)

/-- Entry `(0,0)` of `g X g*`. -/
noncomputable def A00 : ℂ :=
  X.1 * (g 0 0 * conj (g 0 0)) + g 0 1 * conj (g 0 0) * conj X.2.1 +
    g 0 0 * conj (g 0 1) * X.2.1 + X.2.2 * (g 0 1 * conj (g 0 1))

/-- Entry `(0,1)` of `g X g*`. -/
noncomputable def A01 : ℂ :=
  X.1 * (g 0 0 * conj (g 1 0)) + g 0 1 * conj (g 1 0) * conj X.2.1 +
    g 0 0 * conj (g 1 1) * X.2.1 + X.2.2 * (g 0 1 * conj (g 1 1))

/-- Entry `(1,1)` of `g X g*`. -/
noncomputable def A11 : ℂ :=
  X.1 * (g 1 0 * conj (g 1 0)) + g 1 1 * conj (g 1 0) * conj X.2.1 +
    g 1 0 * conj (g 1 1) * X.2.1 + X.2.2 * (g 1 1 * conj (g 1 1))

theorem conj_A00 : conj (A00 g X) = A00 g X := by
  simp only [A00, map_add, map_mul, conj_conj, conj_ofReal]; ring

theorem conj_A11 : conj (A11 g X) = A11 g X := by
  simp only [A11, map_add, map_mul, conj_conj, conj_ofReal]; ring

theorem re_A00 : ((A00 g X).re : ℂ) = A00 g X := Complex.conj_eq_iff_re.1 (conj_A00 g X)

theorem re_A11 : ((A11 g X).re : ℂ) = A11 g X := Complex.conj_eq_iff_re.1 (conj_A11 g X)

/-- `X ↦ g X g*`. -/
noncomputable def hermAct : ℝ × ℂ × ℝ := ((A00 g X).re, A01 g X, (A11 g X).re)

end Herm

theorem Q_ofReal (X : ℝ × ℂ × ℝ) : (Q X : ℂ) = X.1 * X.2.2 - X.2.1 * conj X.2.1 := by
  rw [Q, Complex.mul_conj, Complex.normSq_eq_norm_sq]; push_cast; ring

/-- **`det (g X g*) = |det g|² det X`.** -/
theorem Q_hermAct (g : Matrix (Fin 2) (Fin 2) ℂ) (X : ℝ × ℂ × ℝ) :
    (Q (hermAct g X) : ℂ) = (g.det * conj g.det) * Q X := by
  rw [Q_ofReal, Q_ofReal, Matrix.det_fin_two]
  simp only [hermAct, re_A00, re_A11]
  simp only [A00, A01, A11, map_add, map_mul, map_sub, conj_conj, conj_ofReal]
  ring

theorem Q_hermAct_SL (g : Matrix.SpecialLinearGroup (Fin 2) ℂ) (X : ℝ × ℂ × ℝ) :
    Q (hermAct g X) = Q X := by
  have h := Q_hermAct (g : Matrix (Fin 2) (Fin 2) ℂ) X
  rw [Matrix.SpecialLinearGroup.det_coe, map_one, mul_one, one_mul] at h
  exact_mod_cast h

theorem hermAct_add (g : Matrix (Fin 2) (Fin 2) ℂ) (X Y : ℝ × ℂ × ℝ) :
    hermAct g (X + Y) = hermAct g X + hermAct g Y := by
  simp only [hermAct, A00, A01, A11, Prod.fst_add, Prod.snd_add, Prod.mk_add_mk, ofReal_add,
    map_add]
  refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp only <;>
    first | (rw [← Complex.add_re]; congr 1; ring) | ring

theorem hermAct_smul (g : Matrix (Fin 2) (Fin 2) ℂ) (s : ℝ) (X : ℝ × ℂ × ℝ) :
    hermAct g (s • X) = s • hermAct g X := by
  simp only [hermAct, A00, A01, A11, Prod.smul_fst, Prod.smul_snd, Prod.smul_mk, smul_eq_mul,
    ofReal_mul, Complex.real_smul, map_mul, conj_ofReal]
  refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp only
  · rw [← Complex.re_ofReal_mul]; congr 1; ring
  · ring
  · rw [← Complex.re_ofReal_mul]; congr 1; ring

theorem hermAct_sum (g : Matrix (Fin 2) (Fin 2) ℂ) (μ : Fin 4 → ℝ) (Y : Fin 4 → ℝ × ℂ × ℝ) :
    hermAct g (∑ i, μ i • Y i) = ∑ i, μ i • hermAct g (Y i) := by
  simp only [Fin.sum_univ_four, hermAct_add, hermAct_smul]

/-- **`(g h) X (g h)* = g (h X h*) g*`.** -/
theorem hermAct_mul (g h : Matrix (Fin 2) (Fin 2) ℂ) (X : ℝ × ℂ × ℝ) :
    hermAct (g * h) X = hermAct g (hermAct h X) := by
  have hfst : ((hermAct h X).1 : ℂ) = A00 h X := re_A00 h X
  have hsnd : (hermAct h X).2.1 = A01 h X := rfl
  have hthd : ((hermAct h X).2.2 : ℂ) = A11 h X := re_A11 h X
  have e00 : A00 (g * h) X = A00 g (hermAct h X) := by
    rw [A00.eq_1 g (hermAct h X), hfst, hsnd, hthd]
    simp only [A00, A01, A11, Matrix.mul_apply, Fin.sum_univ_two, map_add, map_mul, conj_conj,
      conj_ofReal]
    ring
  have e01 : A01 (g * h) X = A01 g (hermAct h X) := by
    rw [A01.eq_1 g (hermAct h X), hfst, hsnd, hthd]
    simp only [A00, A01, A11, Matrix.mul_apply, Fin.sum_univ_two, map_add, map_mul, conj_conj,
      conj_ofReal]
    ring
  have e11 : A11 (g * h) X = A11 g (hermAct h X) := by
    rw [A11.eq_1 g (hermAct h X), hfst, hsnd, hthd]
    simp only [A00, A01, A11, Matrix.mul_apply, Fin.sum_univ_two, map_add, map_mul, conj_conj,
      conj_ofReal]
    ring
  simp only [hermAct] at e00 e01 e11 ⊢
  rw [e00, e01, e11]

theorem hermAct_one (X : ℝ × ℂ × ℝ) : hermAct 1 X = X := by
  obtain ⟨a, w, c⟩ := X
  simp [hermAct, A00, A01, A11]

/-- The `(1,1)` entry after the action: `a · c' = |aγ + δ w̄|² + |δ|² (a c − |w|²)`. -/
theorem A11_identity (g : Matrix (Fin 2) (Fin 2) ℂ) (X : ℝ × ℂ × ℝ) :
    X.1 * (hermAct g X).2.2
      = Complex.normSq (X.1 * g 1 0 + g 1 1 * conj X.2.1) + Complex.normSq (g 1 1) * Q X := by
  apply Complex.ofReal_injective
  have h := Q_ofReal X
  simp only [hermAct, ofReal_mul, re_A11, ofReal_add, Complex.normSq_eq_conj_mul_self, h]
  simp only [A11, map_add, map_mul, conj_conj, conj_ofReal]
  ring

/-- The same for the `(0,0)` entry. -/
theorem A00_identity (g : Matrix (Fin 2) (Fin 2) ℂ) (X : ℝ × ℂ × ℝ) :
    X.1 * (hermAct g X).1
      = Complex.normSq (X.1 * g 0 0 + g 0 1 * conj X.2.1) + Complex.normSq (g 0 1) * Q X := by
  apply Complex.ofReal_injective
  have h := Q_ofReal X
  simp only [hermAct, ofReal_mul, re_A00, ofReal_add, Complex.normSq_eq_conj_mul_self, h]
  simp only [A00, map_add, map_mul, conj_conj, conj_ofReal]
  ring

/-! ### The action on `H³` and on the sphere at infinity -/

local notation "SL2" => Matrix.SpecialLinearGroup (Fin 2) ℂ

theorem hermAct_inv_mul (g : SL2) (X : ℝ × ℂ × ℝ) :
    hermAct ((g⁻¹ : SL2) : Matrix (Fin 2) (Fin 2) ℂ) (hermAct g X) = X := by
  rw [← hermAct_mul, ← Matrix.SpecialLinearGroup.coe_mul, inv_mul_cancel,
    Matrix.SpecialLinearGroup.coe_one, hermAct_one]

theorem hermAct_ne_zero (g : SL2) {X : ℝ × ℂ × ℝ} (hX : X ≠ 0) :
    hermAct g X ≠ 0 := by
  intro h; apply hX
  have := hermAct_inv_mul g X
  rw [h, show (0 : ℝ × ℂ × ℝ) = (0 : ℝ) • (0 : ℝ × ℂ × ℝ) by simp, hermAct_smul, zero_smul]
    at this
  exact this.symm

theorem det_SL (g : SL2) : g 0 0 * g 1 1 - g 0 1 * g 1 0 = 1 := by
  have := g.2; rwa [Matrix.det_fin_two] at this

/-- The action keeps the future cone: timelike stays timelike with `c > 0`. -/
theorem hermAct_c_pos (g : SL2) {X : ℝ × ℂ × ℝ} (hQ : 0 < Q X) (ha : 0 < X.1) :
    0 < (hermAct g X).2.2 := by
  have hid := A11_identity g X
  by_cases h11 : (g : Matrix (Fin 2) (Fin 2) ℂ) 1 1 = 0
  · have h10 : (g : Matrix (Fin 2) (Fin 2) ℂ) 1 0 ≠ 0 := by
      intro h; have := det_SL g; rw [h11, h] at this; simp at this
    rw [h11, zero_mul, add_zero, Complex.normSq_zero, zero_mul, add_zero] at hid
    have : 0 < Complex.normSq ((X.1 : ℂ) * (g : Matrix (Fin 2) (Fin 2) ℂ) 1 0) :=
      Complex.normSq_pos.2 (mul_ne_zero (by exact_mod_cast ha.ne') h10)
    nlinarith
  · have : 0 < Complex.normSq ((g : Matrix (Fin 2) (Fin 2) ℂ) 1 1) := Complex.normSq_pos.2 h11
    nlinarith [Complex.normSq_nonneg ((X.1 : ℂ) * (g : Matrix (Fin 2) (Fin 2) ℂ) 1 0 +
      (g : Matrix (Fin 2) (Fin 2) ℂ) 1 1 * conj X.2.1)]

theorem causal_hermAct (g : SL2) {X : ℝ × ℂ × ℝ} (hX : Causal X) : Causal (hermAct g X) := by
  refine ⟨by rw [Q_hermAct_SL]; exact hX.1, ?_, ?_⟩
  all_goals
    rcases hX.2.1.lt_or_eq with ha | ha
    · first
        | (have hid := A00_identity g X
           nlinarith [Complex.normSq_nonneg ((X.1 : ℂ) * (g : Matrix (Fin 2) (Fin 2) ℂ) 0 0 +
              (g : Matrix (Fin 2) (Fin 2) ℂ) 0 1 * conj X.2.1),
             Complex.normSq_nonneg ((g : Matrix (Fin 2) (Fin 2) ℂ) 0 1), hX.1])
        | (have hid := A11_identity g X
           nlinarith [Complex.normSq_nonneg ((X.1 : ℂ) * (g : Matrix (Fin 2) (Fin 2) ℂ) 1 0 +
              (g : Matrix (Fin 2) (Fin 2) ℂ) 1 1 * conj X.2.1),
             Complex.normSq_nonneg ((g : Matrix (Fin 2) (Fin 2) ℂ) 1 1), hX.1])
    · have hw : X.2.1 = 0 := by
        have hq := hX.1
        rw [Q, ← ha, zero_mul, zero_sub, neg_nonneg] at hq
        exact norm_eq_zero.1 (pow_eq_zero_iff (n := 2) (by norm_num) |>.1
          (le_antisymm hq (sq_nonneg _)))
      obtain ⟨a, w, c⟩ := X
      simp only at ha hw
      subst ha hw
      simp only [hermAct, A00, A11, ofReal_zero, zero_mul, zero_add, map_zero, mul_zero,
        add_zero]
      rw [Complex.re_ofReal_mul, Complex.mul_conj, Complex.ofReal_re]
      exact mul_nonneg hX.2.2 (Complex.normSq_nonneg _)

/-- **`g · p`**, the point whose lift is on the ray of `g (lift p) g*`. -/
noncomputable def smulH (g : SL2) (p : H3) : H3 :=
  ptOf (hermAct g (liftH p)) (by rw [Q_hermAct_SL, Q_liftH]; have := p.pos; positivity)
    (hermAct_c_pos g (by rw [Q_liftH]; have := p.pos; positivity)
      (by simp only [liftH]; have := p.pos; positivity))

theorem liftH_smulH (g : SL2) (p : H3) :
    ∃ r : ℝ, 0 < r ∧ liftH (smulH g p) = r • hermAct g (liftH p) :=
  ⟨_, inv_pos.2 (hermAct_c_pos g (by rw [Q_liftH]; have := p.pos; positivity)
      (by simp only [liftH]; have := p.pos; positivity)), liftH_ptOf _ _ _⟩

/-- Two points whose lifts are on one ray are equal. -/
theorem eq_of_liftH_ray {p q : H3} {Y : ℝ × ℂ × ℝ} {r r' : ℝ}
    (hp : liftH p = r • Y) (hq : liftH q = r' • Y) : p = q := by
  have h3 : r * Y.2.2 = r' * Y.2.2 := by
    have a := congrArg (fun Z : ℝ × ℂ × ℝ => Z.2.2) hp
    have b := congrArg (fun Z : ℝ × ℂ × ℝ => Z.2.2) hq
    simp only [liftH, Prod.smul_snd, smul_eq_mul] at a b; linarith
  have hY : Y.2.2 ≠ 0 := by
    intro h; have a := congrArg (fun Z : ℝ × ℂ × ℝ => Z.2.2) hp
    simp only [liftH, Prod.smul_snd, smul_eq_mul, h, mul_zero] at a; exact one_ne_zero a
  have hr : r = r' := mul_right_cancel₀ hY h3
  rw [hr, ← hq] at hp
  have hz := congrArg (fun Z : ℝ × ℂ × ℝ => Z.2.1) hp
  have ht := congrArg (fun Z : ℝ × ℂ × ℝ => Z.1) hp
  simp only [liftH] at hz ht
  rw [hz] at ht
  have : p.t ^ 2 = q.t ^ 2 := by linarith
  have hpt := p.pos; have hqt := q.pos
  exact H3.ext hz (by nlinarith [sq_nonneg (p.t - q.t), sq_nonneg (p.t + q.t)])

theorem smulH_mul (g h : SL2) (p : H3) : smulH (g * h) p = smulH g (smulH h p) := by
  obtain ⟨r1, -, h1⟩ := liftH_smulH (g * h) p
  obtain ⟨r2, -, h2⟩ := liftH_smulH g (smulH h p)
  obtain ⟨r3, -, h3⟩ := liftH_smulH h p
  rw [Matrix.SpecialLinearGroup.coe_mul, hermAct_mul] at h1
  rw [h3, hermAct_smul, smul_smul] at h2
  exact eq_of_liftH_ray h1 h2

theorem smulH_one (p : H3) : smulH 1 p = p := by
  obtain ⟨r, -, h⟩ := liftH_smulH 1 p
  rw [Matrix.SpecialLinearGroup.coe_one, hermAct_one] at h
  exact eq_of_liftH_ray h (one_smul ℝ (liftH p)).symm

/-- **`g · b`** on the sphere at infinity. -/
noncomputable def smulB (g : SL2) (b : Option ℂ) : Option ℂ :=
  if (hermAct g (liftB b)).2.2 = 0 then none
  else some ((hermAct g (liftB b)).2.1 / (hermAct g (liftB b)).2.2)

theorem liftB_ne_zero (b : Option ℂ) : liftB b ≠ 0 := by
  cases b with
  | none => intro h; have := congrArg Prod.fst h; simp [liftB] at this
  | some z => intro h; have := congrArg (fun Z : ℝ × ℂ × ℝ => Z.2.2) h; simp [liftB] at this

theorem liftB_smulB (g : SL2) (b : Option ℂ) :
    ∃ r : ℝ, 0 < r ∧ liftB (smulB g b) = r • hermAct g (liftB b) := by
  set N := hermAct g (liftB b) with hN
  have hc : Causal N := causal_hermAct g (causal_liftB b)
  have hq : Q N = 0 := by rw [hN, Q_hermAct_SL, Q_liftB]
  have hne : N ≠ 0 := hermAct_ne_zero g (liftB_ne_zero b)
  by_cases h0 : N.2.2 = 0
  · have hw : N.2.1 = 0 := by
      rw [Q, h0, mul_zero, zero_sub, neg_eq_zero] at hq
      exact norm_eq_zero.1 (pow_eq_zero_iff (n := 2) (by norm_num) |>.1 hq)
    have ha : 0 < N.1 := by
      rcases hc.2.1.lt_or_eq with h | h
      · exact h
      · exact absurd (Prod.ext h.symm (Prod.ext hw h0)) hne
    refine ⟨N.1⁻¹, inv_pos.2 ha, ?_⟩
    rw [smulB, ← hN, if_pos h0]
    obtain ⟨a, w, c⟩ := N
    simp only at h0 hw ha ⊢
    simp [liftB, h0, hw, ha.ne']
  · have hcp : 0 < N.2.2 := lt_of_le_of_ne hc.2.2 (Ne.symm h0)
    refine ⟨N.2.2⁻¹, inv_pos.2 hcp, ?_⟩
    rw [smulB, ← hN, if_neg h0]
    obtain ⟨a, w, c⟩ := N
    simp only at h0 hcp hq ⊢
    simp only [liftB, Prod.smul_mk, smul_eq_mul, Prod.mk.injEq]
    refine ⟨?_, ?_, ?_⟩
    · rw [Q] at hq; simp only at hq
      rw [norm_div, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hcp]
      field_simp; linarith
    · rw [Complex.real_smul, div_eq_inv_mul]; push_cast; ring
    · field_simp

theorem eq_of_liftB_ray {b b' : Option ℂ} {Y : ℝ × ℂ × ℝ} {r r' : ℝ} (hr : 0 < r) (hr' : 0 < r')
    (hb : liftB b = r • Y) (hb' : liftB b' = r' • Y) : b = b' := by
  cases b with
  | none =>
    cases b' with
    | none => rfl
    | some z =>
      have a := congrArg (fun Z : ℝ × ℂ × ℝ => Z.2.2) hb
      have b := congrArg (fun Z : ℝ × ℂ × ℝ => Z.2.2) hb'
      simp only [liftB, Prod.smul_snd, smul_eq_mul] at a b
      have : Y.2.2 = 0 := by
        rcases mul_eq_zero.1 a.symm with h | h
        · exact absurd h hr.ne'
        · exact h
      rw [this, mul_zero] at b; exact absurd b one_ne_zero
  | some z =>
    cases b' with
    | none =>
      have a := congrArg (fun Z : ℝ × ℂ × ℝ => Z.2.2) hb
      have b := congrArg (fun Z : ℝ × ℂ × ℝ => Z.2.2) hb'
      simp only [liftB, Prod.smul_snd, smul_eq_mul] at a b
      have : Y.2.2 = 0 := by
        rcases mul_eq_zero.1 b.symm with h | h
        · exact absurd h hr'.ne'
        · exact h
      rw [this, mul_zero] at a; exact absurd a one_ne_zero
    | some z' =>
      have a := congrArg (fun Z : ℝ × ℂ × ℝ => Z.2.2) hb
      have b := congrArg (fun Z : ℝ × ℂ × ℝ => Z.2.2) hb'
      have c := congrArg (fun Z : ℝ × ℂ × ℝ => Z.2.1) hb
      have d := congrArg (fun Z : ℝ × ℂ × ℝ => Z.2.1) hb'
      simp only [liftB, Prod.smul_snd, smul_eq_mul] at a b c d
      have hrr : r = r' := by
        have hY : Y.2.2 ≠ 0 := fun h => by rw [h, mul_zero] at a; exact one_ne_zero a
        exact mul_right_cancel₀ hY (a.symm.trans b)
      rw [c, d, hrr]

theorem smulB_mul (g h : SL2) (b : Option ℂ) : smulB (g * h) b = smulB g (smulB h b) := by
  obtain ⟨r1, hr1, h1⟩ := liftB_smulB (g * h) b
  obtain ⟨r2, hr2, h2⟩ := liftB_smulB g (smulB h b)
  obtain ⟨r3, hr3, h3⟩ := liftB_smulB h b
  rw [Matrix.SpecialLinearGroup.coe_mul, hermAct_mul] at h1
  have h3' : hermAct h (liftB b) = r3⁻¹ • liftB (smulB h b) := by
    rw [h3, smul_smul, inv_mul_cancel₀ hr3.ne', one_smul]
  rw [h3', hermAct_smul, smul_smul] at h1
  have h2' : hermAct g (liftB (smulB h b)) = r2⁻¹ • liftB (smulB g (smulB h b)) := by
    rw [h2, smul_smul, inv_mul_cancel₀ hr2.ne', one_smul]
  rw [h2', smul_smul] at h1
  exact eq_of_liftB_ray (mul_pos (mul_pos hr1 (inv_pos.2 hr3)) (inv_pos.2 hr2)) one_pos h1
    (one_smul ℝ _).symm

theorem smulB_one (b : Option ℂ) : smulB 1 b = b := by
  obtain ⟨r, hr, h⟩ := liftB_smulB 1 b
  rw [Matrix.SpecialLinearGroup.coe_one, hermAct_one] at h
  exact eq_of_liftB_ray hr one_pos h (one_smul ℝ _).symm

/-- The action on vertices in `H³ ∪ ∂H³`. -/
noncomputable def smulV (g : SL2) : H3 ⊕ Option ℂ → H3 ⊕ Option ℂ := Sum.map (smulH g) (smulB g)

theorem lift_smulV (g : SL2) (x : H3 ⊕ Option ℂ) :
    ∃ r : ℝ, 0 < r ∧ lift (smulV g x) = r • hermAct g (lift x) := by
  cases x with
  | inl p => exact liftH_smulH g p
  | inr b => exact liftB_smulB g b

theorem smulV_mul (g h : SL2) (x : H3 ⊕ Option ℂ) : smulV (g * h) x = smulV g (smulV h x) := by
  cases x <;> simp [smulV, smulH_mul, smulB_mul]

theorem smulV_one (x : H3 ⊕ Option ℂ) : smulV 1 x = x := by
  cases x <;> simp [smulV, smulH_one, smulB_one]

theorem smulH_mapsTo (g : SL2) (P : Fin 4 → H3 ⊕ Option ℂ) {q : H3} (hq : q ∈ geodSimplex P) :
    smulH g q ∈ geodSimplex (smulV g ∘ P) := by
  obtain ⟨μ, hμ, h⟩ := hq
  obtain ⟨r, hr, hq⟩ := liftH_smulH g q
  choose ρ hρ hP using fun i => lift_smulV g (P i)
  refine ⟨fun i => r * μ i * (ρ i)⁻¹, fun i => mul_nonneg (mul_nonneg hr.le (hμ i))
    (inv_pos.2 (hρ i)).le, ?_⟩
  rw [hq, h, hermAct_sum, Finset.smul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  simp only [Function.comp, hP i, smul_smul]
  congr 1
  field_simp [(hρ i).ne']

/-- **`SL₂(ℂ)` carries geodesic simplices to geodesic simplices**:
`g · geodSimplex P = geodSimplex (g · P)`. -/
theorem image_smulH_geodSimplex (g : SL2) (P : Fin 4 → H3 ⊕ Option ℂ) :
    smulH g '' geodSimplex P = geodSimplex (smulV g ∘ P) := by
  apply Set.Subset.antisymm
  · rintro _ ⟨q, hq, rfl⟩; exact smulH_mapsTo g P hq
  · intro q hq
    refine ⟨smulH g⁻¹ q, ?_, ?_⟩
    · have := smulH_mapsTo g⁻¹ _ hq
      have hP : smulV g⁻¹ ∘ (smulV g ∘ P) = P := by
        funext i; simp only [Function.comp, ← smulV_mul, inv_mul_cancel, smulV_one]
      exact (congrArg geodSimplex hP) ▸ this
    · rw [← smulH_mul, mul_inv_cancel, smulH_one]

/-! ### `SL₂(ℂ)` acts by isometries -/

theorem Bf_polar (X Y : ℝ × ℂ × ℝ) : Bf X Y = (Q (X + Y) - Q X - Q Y) / 2 := by
  rw [Q_add]; ring

theorem Bf_hermAct (g : SL2) (X Y : ℝ × ℂ × ℝ) :
    Bf (hermAct g X) (hermAct g Y) = Bf X Y := by
  rw [Bf_polar, Bf_polar, ← hermAct_add, Q_hermAct_SL, Q_hermAct_SL, Q_hermAct_SL]

theorem Bf_smul (r r' : ℝ) (X Y : ℝ × ℂ × ℝ) : Bf (r • X) (r' • Y) = r * r' * Bf X Y := by
  simp only [Bf, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, Complex.smul_re, Complex.smul_im]
  ring

theorem Q_smul (r : ℝ) (X : ℝ × ℂ × ℝ) : Q (r • X) = r ^ 2 * Q X := by
  simp only [Q_eq, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, Complex.smul_re, Complex.smul_im]
  ring

/-- `cosh d(p, q) = ⟨p, q⟩ / (t_p t_q)`, the Lorentz pairing of the lifts. -/
theorem cosh_dist_eq_Bf (p q : H3) :
    Real.cosh (dist p q) = Bf (liftH p) (liftH q) / (p.t * q.t) := by
  rw [H3.cosh_dist]
  have hp := p.pos; have hq := q.pos
  simp only [Bf, liftH, mul_one, sq_norm_eq, sub_re, sub_im]
  field_simp; ring

theorem t_smulH (g : SL2) (p : H3) {r : ℝ} (hr : 0 < r)
    (h : liftH (smulH g p) = r • hermAct g (liftH p)) : (smulH g p).t = r * p.t := by
  have := congrArg Q h
  rw [Q_liftH, Q_smul, Q_hermAct_SL, Q_liftH, ← mul_pow] at this
  have h1 := (smulH g p).pos; have h2 := p.pos
  exact (sq_eq_sq₀ h1.le (by positivity)).1 this

/-- **`SL₂(ℂ)` acts on `H³` by isometries.** -/
theorem dist_smulH (g : SL2) (p q : H3) : dist (smulH g p) (smulH g q) = dist p q := by
  obtain ⟨r, hr, hp⟩ := liftH_smulH g p
  obtain ⟨r', hr', hq⟩ := liftH_smulH g q
  have hc : Real.cosh (dist (smulH g p) (smulH g q)) = Real.cosh (dist p q) := by
    rw [cosh_dist_eq_Bf, cosh_dist_eq_Bf, hp, hq, Bf_smul, Bf_hermAct, t_smulH g p hr hp,
      t_smulH g q hr' hq]
    have := p.pos; have := q.pos
    field_simp
  exact le_antisymm (H3.le_of_cosh_le (H3.dist_nonneg' _ _) (H3.dist_nonneg' _ _) hc.le)
    (H3.le_of_cosh_le (H3.dist_nonneg' _ _) (H3.dist_nonneg' _ _) hc.ge)

/-! ### On the sphere at infinity the action is the Möbius map -/

theorem ofReal_norm_sq (z : ℂ) : ((‖z‖ ^ 2 : ℝ) : ℂ) = z * conj z := by
  rw [Complex.mul_conj, Complex.normSq_eq_norm_sq]

/-- **`g · z = (αz + β)/(γz + δ)`**, and `g · z = ∞` when `γz + δ = 0`. -/
theorem smulB_some (g : SL2) (z : ℂ) :
    smulB g (some z) = if (g : Matrix (Fin 2) (Fin 2) ℂ) 1 0 * z + g 1 1 = 0 then none
      else some ((g 0 0 * z + g 0 1) / (g 1 0 * z + g 1 1)) := by
  set M := (g : Matrix (Fin 2) (Fin 2) ℂ)
  have hc : (((hermAct M (liftB (some z))).2.2 : ℝ) : ℂ) = (M 1 0 * z + M 1 1) * conj (M 1 0 * z + M 1 1) := by
    simp only [hermAct, re_A11]
    simp only [A11, liftB, ofReal_norm_sq, ofReal_one, map_add, map_mul]
    ring
  have hw : (hermAct M (liftB (some z))).2.1 = (M 0 0 * z + M 0 1) * conj (M 1 0 * z + M 1 1) := by
    simp only [hermAct, A01, liftB, ofReal_norm_sq, ofReal_one, map_add, map_mul]
    ring
  have hcr : (hermAct M (liftB (some z))).2.2 = Complex.normSq (M 1 0 * z + M 1 1) := by
    apply Complex.ofReal_injective; rw [hc, Complex.mul_conj]
  unfold smulB
  rw [hcr]
  by_cases h : M 1 0 * z + M 1 1 = 0
  · rw [if_pos (by rw [h, Complex.normSq_zero]), if_pos h]
  · rw [if_neg (by rwa [Complex.normSq_eq_zero]), if_neg h, hw]
    congr 1
    rw [div_eq_div_iff (by exact_mod_cast (Complex.normSq_pos.2 h).ne') h, mul_assoc,
      mul_comm (conj _), Complex.mul_conj]

/-- `g · ∞ = α/γ`, or `∞` when `γ = 0`. -/
theorem smulB_none (g : SL2) :
    smulB g none = if (g : Matrix (Fin 2) (Fin 2) ℂ) 1 0 = 0 then none
      else some (g 0 0 / g 1 0) := by
  set M := (g : Matrix (Fin 2) (Fin 2) ℂ)
  have hcr : (hermAct M (liftB none)).2.2 = Complex.normSq (M 1 0) := by
    apply Complex.ofReal_injective
    simp only [hermAct, re_A11]
    simp only [A11, liftB, ofReal_one, ofReal_zero, map_zero, mul_zero, zero_mul, add_zero,
      one_mul, Complex.mul_conj]
  have hw : (hermAct M (liftB none)).2.1 = M 0 0 * conj (M 1 0) := by
    simp only [hermAct, A01, liftB, ofReal_one, ofReal_zero, map_zero, mul_zero, zero_mul,
      add_zero, one_mul]
  unfold smulB
  rw [hcr]
  by_cases h : M 1 0 = 0
  · rw [if_pos (by rw [h, Complex.normSq_zero]), if_pos h]
  · rw [if_neg (by rwa [Complex.normSq_eq_zero]), if_neg h, hw]
    congr 1
    rw [div_eq_div_iff (by exact_mod_cast (Complex.normSq_pos.2 h).ne') h, mul_assoc,
      mul_comm (conj _), Complex.mul_conj]

end QOU.HyperbolicVolume
