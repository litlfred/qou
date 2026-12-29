import QOU.Transcendental.MathlibExt.QAlien.ExistsJoint.WDeg

/-!
# The summation depends meromorphically on the direction

Archimedean step: T1 exists_joint_summation
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Filter Topology Slopes

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [FiniteDimensional ℂ E]

namespace QModule

variable (A : QModule)

/-- Near each direction `c₀ ≠ 0` there is a family `1 + Y(c, z) / p(c)` of solutions of the
rescaled gauge equation, with `Y` and `p` holomorphic. The denominator `p` vanishes only at
resonant directions. -/
theorem exists_joint_summation {q : ℂ} (hq : 1 < ‖q‖) {Θ : ℂ → ℂ}
    (hΘ : DifferentiableOn ℂ Θ {0}ᶜ) {c₀ : ℂ} (hc₀ : c₀ ≠ 0) :
    ∃ D, IsOpen D ∧ c₀ ∈ D ∧ (0 : ℂ) ∉ D ∧ ∃ (p : ℂ → ℂ) (Y : ℂ → ℂ → A.E →L[ℂ] A.E),
      DifferentiableOn ℂ p D ∧ Joint D Y ∧ (∀ c z, Up A.σ A.σ 1 (Y c z)) ∧
      (∀ c ∈ D, ∀ z : ℂ, z ≠ 0 →
        Y c (q * z) * A.gr c = A.gr c * Y c z + A.W Θ c z * (p c • 1 + Y c z)) ∧
      (∀ c ∈ D, p c = 0 → ¬ NonResonant q c A A) ∧ ∀ᶠ c in 𝓝[≠] c₀, p c ≠ 0 := by
  have hq0 : q ≠ 0 := norm_pos_iff.1 (one_pos.trans hq)
  let σ := A.σ
  let G' : A.E →L[ℂ] A.E := (A.G⁻¹ : (A.E →L[ℂ] A.E)ˣ)
  have hGG : A.G.1 * G' = 1 := A.G.mul_inv
  have hGG' : G' * A.G.1 = 1 := A.G.inv_mul
  have hG' : ∀ μ x, σ.P μ (G' x) = G' (σ.P μ x) := fun μ x => by
    have h1 : ∀ y, A.G.1 (G' y) = y := DFunLike.congr_fun hGG
    have h2 : ∀ y, G' (A.G.1 y) = y := DFunLike.congr_fun hGG'
    rw [← h2 (σ.P μ (G' x)), ← A.G_comm, h1]
  have hWup : ∀ c z, Up σ σ 1 (A.W Θ c z) := fun c z =>
    (Up.dg _).comp ((A.U_up z).low _) |>.mono (by norm_num)
  have hwj : ∀ {D : Set ℂ}, (0 : ℂ) ∉ D → Joint D fun c _ => σ.w c := fun h0 =>
    Joint.w σ (Joint.ofLeft differentiableOn_id) fun c hc _ _ h => h0 (h ▸ hc)
  have hWj : ∀ {D : Set ℂ}, (0 : ℂ) ∉ D → Joint D (A.W Θ) := fun h0 => A.W_joint hΘ h0
  -- solve the equation up to a defect which lowers the slope by more than `k`
  have key : ∀ k : ℕ, ∃ D, IsOpen D ∧ c₀ ∈ D ∧ (0 : ℂ) ∉ D ∧
      ∃ (p : ℂ → ℂ) (Y : ℂ → ℂ → A.E →L[ℂ] A.E),
        DifferentiableOn ℂ p D ∧ Joint D Y ∧ (∀ c z, Up σ σ 1 (Y c z)) ∧
        (∀ c ∈ D, ∀ z : ℂ, z ≠ 0 → Up σ σ (k + 1)
          (Y c (q * z) * A.gr c - A.gr c * Y c z - A.W Θ c z * (p c • 1 + Y c z))) ∧
        (∀ c ∈ D, p c = 0 → ¬ NonResonant q c A A) ∧ ∀ᶠ c in 𝓝[≠] c₀, p c ≠ 0 := by
    intro k
    induction k with
    | zero =>
      refine ⟨{0}ᶜ, isOpen_compl_singleton, hc₀, fun h => h rfl, fun _ => 1, fun _ _ => 0,
        differentiableOn_const _, Joint.ofLeft (differentiableOn_const _), fun _ _ => Up.zero _,
        fun c _ z _ => ?_, fun _ _ h => (one_ne_zero h).elim, .of_forall fun _ => one_ne_zero⟩
      simp only [zero_mul, mul_zero, sub_zero, zero_sub, add_zero, one_smul, mul_one,
        Nat.cast_zero, zero_add]
      exact (hWup c z).neg
    | succ k ih =>
      obtain ⟨D, hDo, hcD, h0, p, Y, hp, hY, hY1, hYe, hpr, hpe⟩ := ih
      let δ : ℤ := k + 1
      have hδ : 0 < δ := by positivity
      let M : (degSub σ δ →L[ℂ] degSub σ δ)ˣ :=
        ⟨conjDeg σ δ A.G G' A.G_comm hG', conjDeg σ δ G' A.G hG' A.G_comm,
          ContinuousLinearMap.ext fun X => Subtype.ext (by
            change A.G.1 * (G' * X.1 * A.G.1) * G' = X.1
            rw [mul_assoc, mul_assoc, mul_assoc, hGG, mul_one, ← mul_assoc, hGG, one_mul]),
          ContinuousLinearMap.ext fun X => Subtype.ext (by
            change G' * (A.G.1 * X.1 * G') * A.G.1 = X.1
            rw [mul_assoc, mul_assoc, mul_assoc, hGG', mul_one, ← mul_assoc, hGG', one_mul])⟩
      let B : ℂ → ℂ → A.E →L[ℂ] A.E := fun c z =>
        Y c (q * z) * A.gr c - A.gr c * Y c z - A.W Θ c z * (p c • 1 + Y c z)
      let V : ℂ → ℂ → degSub σ δ := fun c z => -degL σ δ (σ.w c⁻¹ * B c z * G')
      have hYq : Joint D fun c z => Y c (q * z) :=
        ⟨hY.cont.comp (f := fun p : ℂ × ℂ => (p.1, q * p.2)) (by fun_prop)
            fun p hp => ⟨hp.1, mul_ne_zero hq0 hp.2⟩,
          fun z hz => hY.left _ (mul_ne_zero hq0 hz),
          fun c hc => (hY.right c hc).comp (by fun_prop) fun z hz => mul_ne_zero hq0 hz⟩
      have hL : Joint D fun c _ => A.gr c :=
        (hwj h0).comp (Joint.ofLeft (differentiableOn_const _))
      have hneg : ∀ {f : ℂ → ℂ → A.E →L[ℂ] A.E}, Joint D f → Joint D fun c z => -f c z :=
        fun h => h.clm (-ContinuousLinearMap.id ℂ _)
      have hB : Joint D B := by
        have h1 := ((hYq.comp hL).add (hneg (hL.comp hY))).add (hneg ((hWj h0).comp
          ((Joint.ofLeft (hp.smul_const (1 : A.E →L[ℂ] A.E))).add hY)))
        exact h1.congr fun c _ z _ => by
          simp only [B, sub_eq_add_neg]; rfl
      have hV : Joint D V := by
        have h1 : Joint D fun c _ => σ.w c⁻¹ := Joint.w σ (Joint.ofLeft
          (differentiableOn_id.inv fun c hc h => h0 (h ▸ hc))) fun c hc _ _ h =>
            h0 (inv_eq_zero.1 h ▸ hc)
        let L : (A.E →L[ℂ] A.E) →L[ℂ] degSub σ δ := -degL σ δ
        exact Joint.clm (F := degSub σ δ) L
          ((h1.comp hB).comp (Joint.ofLeft (differentiableOn_const G')))
      obtain ⟨D', hD', hDo', hcD', h0', p₁, Z, hp₁, hZ, hZe, hpr₁, hpe₁⟩ :=
        exists_joint_solution hq M hδ.ne' hc₀ hDo hcD hV
      have hZup : ∀ c z, Up σ σ δ (Z c z).1 := fun c z => by
        rw [← show deg σ σ δ (Z c z).1 = (Z c z).1 from (Z c z).2]; exact Up.deg _ _
      refine ⟨D', hDo', hcD', h0', fun c => p₁ c * p c, fun c z => p₁ c • Y c z + (Z c z).1,
        hp₁.mul (hp.mono hD'), ((Joint.ofLeft hp₁).smul (hY.mono hD')).add
          (hZ.clm (degSub σ δ).subtypeL), fun c z => ((hY1 c z).smul _).add
          ((hZup c z).mono (by linarith)), fun c hc z hz => ?_, fun c hc h => ?_, ?_⟩
      · have hc0 : c ≠ 0 := fun h => h0' (h ▸ hc)
        have e1 : (Z c (q * z)).1 * A.gr c - A.gr c * (Z c z).1 = -(p₁ c • deg σ σ δ (B c z)) := by
          have h1 := congrArg Subtype.val (hZe c hc z hz)
          have h2 : c ^ δ • (Z c (q * z)).1 - A.G.1 * (Z c z).1 * G' =
              p₁ c • -deg σ σ δ (σ.w c⁻¹ * B c z * G') := h1
          have h3 : deg σ σ δ (σ.w c⁻¹ * B c z * G') = σ.w c⁻¹ * deg σ σ δ (B c z) * G' := by
            refine ext_blk σ σ fun μ ν x => ?_
            rw [blk_deg]
            simp only [ContinuousLinearMap.mul_apply, P_dg, ← hG', blk_deg]
            split_ifs <;> simp
          rw [h3] at h2
          exact step_equation (σ.dg_mul_dg (zpow_mul_inv_zpow hc0)) hGG' h2
            (w_deg σ (Z c (q * z)).2 hc0)
        have e2 : (p₁ c • Y c (q * z) + (Z c (q * z)).1) * A.gr c -
            A.gr c * (p₁ c • Y c z + (Z c z).1) -
              A.W Θ c z * ((p₁ c * p c) • 1 + (p₁ c • Y c z + (Z c z).1)) =
            p₁ c • (B c z - deg σ σ δ (B c z)) - A.W Θ c z * (Z c z).1 := defect_step e1
        rw [e2, Nat.cast_succ]
        refine ((hYe c (hD' hc) z hz).sub_deg.smul _).sub ?_
        exact ((hWup c z).comp (hZup c z)).mono (by simp only [δ]; linarith)
      · rcases mul_eq_zero.1 h with h | h
        · obtain ⟨n, X, hX, hMX⟩ := hpr₁ c hc h
          have hc0 : c ≠ 0 := fun h => h0' (h ▸ hc)
          have h1 : A.G.1 * X.1 = (c ^ δ * q ^ n) • (X.1 * A.G.1) := by
            have h2 : A.G.1 * X.1 * G' = (c ^ δ * q ^ n) • X.1 := congrArg Subtype.val hMX
            rw [← smul_mul_assoc, ← h2, mul_assoc _ G', hGG', mul_one]
          obtain ⟨μ, ν, x, hx⟩ : ∃ μ ν x, σ.P μ (X.1 (σ.P ν x)) ≠ 0 := by
            by_contra hcon
            push_neg at hcon
            exact hX (Subtype.ext (ext_blk σ σ fun μ ν x => (hcon μ ν x).trans (by simp)))
          have hν : ν = μ + δ := by
            by_contra hne
            rw [← show deg σ σ δ X.1 = X.1 from X.2, blk_deg, if_neg hne] at hx
            exact hx rfl
          obtain ⟨l, l', hl, hl', he⟩ := exists_weights σ σ A.G_comm A.G_comm
            (mul_ne_zero (zpow_ne_zero δ hc0) (zpow_ne_zero n hq0))
            (fun x => DFunLike.congr_fun h1 x) hx
          refine fun hnr => hnr μ ν l l' (by linarith) hl hl' n ?_
          rw [he, hν, zpow_add₀ hc0]; ring
        · exact hpr c (hD' hc) h
      · exact (hpe₁.and hpe).mono fun c h => mul_ne_zero h.1 h.2
  obtain ⟨K, hK⟩ := exists_height σ σ
  obtain ⟨D, h1, h2, h3, p, Y, h4, h5, h6, h7, h8, h9⟩ := key K
  refine ⟨D, h1, h2, h3, p, Y, h4, h5, h6, fun c hc z hz => ?_, h8, h9⟩
  have h := hK _ ((h7 c hc z hz).mono (by linarith))
  rw [sub_sub, sub_eq_zero] at h
  exact h

end QModule

end MathlibExt.QAlien
