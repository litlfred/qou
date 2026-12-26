import QOU.Transcendental.HyperbolicVolume.ThickThin.ParScale
import QOU.Transcendental.HyperbolicVolume.ThickThin.DevLower
import QOU.Transcendental.HyperbolicVolume.ThickThin.DevMul
import QOU.Transcendental.HyperbolicVolume.Cusped.CuspSystem
import QOU.Transcendental.HyperbolicVolume.Moebius.SmulBNone
import QOU.Core.HyperbolicVolume.SL2Conjugacy

/-!
# The cusps of a discrete group

Let `Γ` be discrete and act freely on `H³`. The cusps are the ideal points fixed by a parabolic element of `Γ`. At a
cusp we take the horoball of the points that some parabolic element fixing the cusp moves by a deviation less than
`1`. By the lemma of Shimizu, these horoballs are disjoint.

Archimedean step: T3 Kleinian.exists_cusps
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics

/-- **Disjoint horoballs at the cusps.** Outside all of them, every parabolic element has deviation at least `1`. -/
theorem Kleinian.exists_cusps {Γ : Type} [Group Γ] {φ : Γ →* SL2} (h : Kleinian φ) :
    ∃ (S : Type) (_ : MulAction Γ S) (pt : S → Option ℂ) (κ : S → ℝ), (∀ c, 0 < κ c) ∧
      (∀ γ c, cuspVec pt κ (γ • c) = hermAct (ent (φ γ)) (cuspVec pt κ c)) ∧
      (∀ c c' y, horo (cuspVec pt κ c) y < 0 → horo (cuspVec pt κ c') y < 0 → c = c') ∧
      ∀ y, (∀ c, 0 ≤ horo (cuspVec pt κ c) y) → ∀ γ, trE (ent (φ γ)) = 2 → γ ≠ 1 → 1 ≤ dev (φ γ) y := by
  let K : Option ℂ → Set ℝ := fun b => {k | ∃ γ g β, ParScale φ b γ g β k}
  -- the scales are permuted
  have hK : ∀ (γ : Γ) (b b' : Option ℂ) (r k : ℝ), 0 < r → liftB b' = r • hermAct (ent (φ γ)) (liftB b) →
      k ∈ K b → r⁻¹ * k ∈ K b' := by
    rintro γ b b' r k hr e ⟨γ₀, g, β, hk, hβ, e1, e2⟩
    refine ⟨γ * γ₀ * γ⁻¹, φ γ * g, β, mul_pos (inv_pos.2 hr) hk, hβ, ?_, ?_⟩
    · rw [← e1, map_mul, map_mul, map_inv]; group
    · rw [e, smul_smul, mul_right_comm, inv_mul_cancel₀ hr.ne', one_mul, ← hermAct_smul, e2, hermAct_smul,
        ent_mul, hermAct_mul]
  have hinv : ∀ (γ : Γ) (b b' : Option ℂ) (r : ℝ), 0 < r → liftB b' = r • hermAct (ent (φ γ)) (liftB b) →
      liftB b = r⁻¹ • hermAct (ent (φ γ⁻¹)) (liftB b') := fun γ b b' r hr e => by
    rw [e, hermAct_smul, smul_smul, inv_mul_cancel₀ hr.ne', one_smul, ← hermAct_mul, ← ent_mul, ← map_mul,
      inv_mul_cancel, map_one, ent_one, hermAct_one]
  let S : Type := {b : Option ℂ // (K b).Nonempty}
  let act : MulAction Γ S :=
    { smul := fun γ c => ⟨smulB (φ γ) c.1, by
        obtain ⟨r, hr, e⟩ := liftB_smulB (φ γ) c.1
        obtain ⟨k, hk⟩ := c.2
        exact ⟨_, hK γ _ _ r k hr e hk⟩⟩
      one_smul := fun c => Subtype.ext (by
        show smulB (φ 1) c.1 = c.1
        rw [map_one, smulB_one])
      mul_smul := fun γ γ' c => Subtype.ext (by
        show smulB (φ (γ * γ')) c.1 = smulB (φ γ) (smulB (φ γ') c.1)
        rw [map_mul, smulB_mul]) }
  have hs : ∀ b y, 0 < 2 * Bf (liftB b) (hypVec y) := fun b y => by
    have := y.pos
    rw [two_mul_Bf_liftB]
    cases b <;> positivity
  have hbdd : ∀ b, BddBelow (K b) := fun b => ⟨0, by rintro k ⟨_, _, _, hk⟩; exact hk.1.le⟩
  have hpos : ∀ c : S, 0 < sInf (K c.1) := fun c => by
    obtain ⟨m, hm, hle⟩ := h.exists_le_dev basePt
    have h0 := hs c.1 basePt
    refine lt_of_lt_of_le (div_pos (Real.sqrt_pos.2 hm) h0) (le_csInf c.2 ?_)
    rintro k ⟨γ, g, β, H⟩
    have h1 : γ ≠ 1 := by
      rintro rfl
      have := H.2.2.1
      rw [map_one, mul_one, inv_mul_cancel] at this
      have := congrArg (fun x => e01 (ent x)) this
      exact H.2.1 this.symm
    rw [div_le_iff₀ h0]
    have := hle γ h1
    rw [dev_of_parScale H] at this
    exact Real.sqrt_le_iff.2 ⟨by have := H.1; positivity, this⟩
  have horo_eq : ∀ (c : S) y, horo (cuspVec (fun c : S => c.1) (fun c => sInf (K c.1)) c) y =
      Real.log (sInf (K c.1) * (2 * Bf (liftB c.1) (hypVec y))) := fun c y => by
    rw [horo, cuspVec]; congr 1
    simp only [Bf, Prod.smul_fst, Prod.smul_snd, Complex.smul_re, Complex.smul_im, smul_eq_mul]; ring
  have hsmall : ∀ (c : S) y, horo (cuspVec (fun c : S => c.1) (fun c => sInf (K c.1)) c) y < 0 →
      ∃ γ g β k, ParScale φ c.1 γ g β k ∧ dev (φ γ) y < 1 := fun c y hy => by
    have h0 := hs c.1 y
    rw [horo_eq, Real.log_neg_iff (mul_pos (hpos c) h0), ← lt_div_iff₀ h0] at hy
    obtain ⟨k, ⟨γ, g, β, H⟩, hk⟩ := exists_lt_of_csInf_lt c.2 hy
    refine ⟨γ, g, β, k, H, ?_⟩
    rw [dev_of_parScale H]
    exact pow_lt_one₀ (mul_pos H.1 h0).le ((lt_div_iff₀ h0).1 hk) two_ne_zero
  have hpt : ∀ {b γ g β k}, ParScale φ b γ g β k → b = smulB g none := fun {b γ g β k} H => by
    obtain ⟨r, hr, e⟩ := liftB_smulB g none
    refine eq_of_liftB_ray (r := k⁻¹ * ‖β‖) (mul_pos (inv_pos.2 H.1) (norm_pos_iff.2 H.2.1)) hr ?_ e
    rw [mul_smul, ← H.2.2.2, smul_smul, inv_mul_cancel₀ H.1.ne', one_smul]
  refine ⟨S, act, fun c => c.1, fun c => sInf (K c.1), hpos, fun γ c => ?_, fun c c' y hy hy' => ?_,
    fun y hy γ htr h1 => ?_⟩
  · obtain ⟨r, hr, e⟩ := liftB_smulB (φ γ) c.1
    show sInf (K (smulB (φ γ) c.1)) • liftB (smulB (φ γ) c.1) = hermAct _ (sInf (K c.1) • liftB c.1)
    have hne : (K (smulB (φ γ) c.1)).Nonempty := (γ • c).2
    have e1 : sInf (K (smulB (φ γ) c.1)) * r = sInf (K c.1) := by
      refine le_antisymm (le_csInf c.2 fun k hk => ?_) ?_
      · rw [← le_div_iff₀ hr, div_eq_inv_mul]
        exact csInf_le (hbdd _) (hK γ _ _ r k hr e hk)
      · rw [← div_le_iff₀ hr]
        refine le_csInf hne fun k hk => ?_
        rw [div_le_iff₀ hr]
        have := csInf_le (hbdd _) (hK γ⁻¹ _ _ r⁻¹ k (inv_pos.2 hr) (hinv γ _ _ r hr e) hk)
        rwa [inv_inv, mul_comm] at this
    rw [hermAct_smul, ← e1, mul_smul, ← e]
  · obtain ⟨γ, g, β, k, H, hd⟩ := hsmall c y hy
    obtain ⟨γ', g', β', k', H', hd'⟩ := hsmall c' y hy'
    have h0 : e10 (ent (g⁻¹ * φ γ' * g)) = 0 := by
      by_contra hc
      have h1 := h.one_le_dev_mul H.2.1 H.2.2.1 hc y
      have h2 : 0 ≤ dev (φ γ) y := by rw [dev_of_parScale H]; positivity
      have h3 : 0 ≤ dev (φ γ') y := by rw [dev_of_parScale H']; positivity
      nlinarith
    have h1 : g⁻¹ * φ γ' * g = (g⁻¹ * g') * Tm β' * (g⁻¹ * g')⁻¹ := by rw [← H'.2.2.1]; group
    rw [h1, ent_conj_Tm] at h0
    have h2 : e10 (ent (g⁻¹ * g')) = 0 := by
      have h0 : -(e10 (ent (g⁻¹ * g')) ^ 2 * β') = 0 := h0
      exact (pow_eq_zero_iff two_ne_zero).1 ((mul_eq_zero.1 (neg_eq_zero.1 h0)).resolve_right H'.2.1)
    have h3 : smulB (g⁻¹ * g') none = none := by rw [smulB_none, if_pos h2]
    refine Subtype.ext ?_
    rw [hpt H, hpt H', show g' = g * (g⁻¹ * g') by group, smulB_mul, h3]
  · obtain ⟨g, β, hβ, e⟩ := exists_conj_Tm htr (fun e => h1 (h.free γ basePt (by rw [e, smulH_one])))
    obtain ⟨r, hr, e1⟩ := liftB_smulB g none
    have H : ParScale φ (smulB g none) γ g β (r⁻¹ * ‖β‖) :=
      ⟨mul_pos (inv_pos.2 hr) (norm_pos_iff.2 hβ), hβ, e, by
        rw [e1, smul_smul, mul_right_comm, inv_mul_cancel₀ hr.ne', one_mul]⟩
    let c : S := ⟨smulB g none, _, γ, g, β, H⟩
    have h0 := hs c.1 y
    have h2 := hy c
    rw [horo_eq, Real.log_nonneg_iff (mul_pos (hpos c) h0)] at h2
    rw [dev_of_parScale H]
    refine one_le_pow₀ (h2.trans (mul_le_mul_of_nonneg_right ?_ h0.le))
    exact csInf_le (hbdd _) ⟨γ, g, β, H⟩

end QOU.HyperbolicVolume
