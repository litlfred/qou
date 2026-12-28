import QOU.Transcendental.HyperbolicVolume.Angled.LatticeBasis
import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.CuspLevel

/-!
# The signs of the lifts of the translations of a cusp

The elements of `Γ` that fix the cusp `g ∞` are `± g T_σ g⁻¹`, for the elements `σ` of a lattice. The sign is a character of the lattice. If it
is not trivial, the coordinates can be chosen such that `1` is a primitive element with sign `+`, and the sign of `σ` is `(-1)ⁿ`, where
`Im σ = n Y`.

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Existence`.

Archimedean step: T3 exists_cusp_normal
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Metric
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume QOU.Core.SlTwoEntries QOU.Core.QuaternionPoincare

attribute [local instance] mobiusAction

/-- **The normal form of a cusp.** -/
theorem exists_cusp_normal {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) (g : SL2C) (hspan : ∀ a₁ a₂ : ℝ,
      (∀ σ : ℂ, (∃ γ ∈ Γ, SameFrame (γ * g) (g * transl σ)) → a₁ * σ.re + a₂ * σ.im = 0) → a₁ = 0 ∧ a₂ = 0) :
    (∀ γ ∈ Γ, ∀ σ : ℂ, SameFrame (γ * g) (g * transl σ) → γ * g = g * transl σ) ∨
      ∃ (e : SL2C) (Y : ℝ), e 1 0 = 0 ∧ 0 < Y ∧ g * e * transl 1 * (g * e)⁻¹ ∈ Γ ∧
        (∃ γ ∈ Γ, ∃ σ : ℂ, σ.im = Y ∧ SameFrame (γ * (g * e)) (g * e * transl σ)) ∧ ∀ γ ∈ Γ, ∀ σ : ℂ, SameFrame (γ * (g * e)) (g * e * transl σ) →
        ∃ m n : ℤ, σ.im = n * Y ∧ (σ.im = 0 → σ = m) ∧
          ((Even n ∧ γ * (g * e) = g * e * transl σ) ∨ (Odd n ∧ γ * (g * e) = -(g * e * transl σ))) := by
  obtain ⟨φ, hφ, hF, hact, hactΓ⟩ := exists_kleinian h hfree
  have hneg : (-1 : SL2C) ∉ Γ := fun h1 => by
    have h2 := hfree ⟨-1, h1⟩ (coordPt basePt) (coordPt_mem _) (by show (-1 : SL2C) • coordPt basePt = coordPt basePt; rw [neg_smul_eq, one_smul])
    have h3 : (-1 : SL2C) 0 0 = (1 : SL2C) 0 0 := by rw [show (-1 : SL2C) = 1 from congrArg Subtype.val h2]
    have h4 : (-1 : ℂ) = 1 := h3
    norm_num at h4
  let P : AddSubgroup ℂ :=
    { carrier := {σ | g * transl σ * g⁻¹ ∈ Γ}
      zero_mem' := by show g * transl 0 * g⁻¹ ∈ Γ; rw [transl_zero, mul_one, mul_inv_cancel]; exact one_mem _
      add_mem' := fun {a b} ha hb => by
        show g * transl (a + b) * g⁻¹ ∈ Γ
        rw [transl_add, show g * (transl a * transl b) * g⁻¹ = g * transl a * g⁻¹ * (g * transl b * g⁻¹) by group]
        exact mul_mem ha hb
      neg_mem' := fun {a} ha => by
        show g * transl (-a) * g⁻¹ ∈ Γ
        rw [transl_neg, show g * (transl a)⁻¹ * g⁻¹ = (g * transl a * g⁻¹)⁻¹ by group]
        exact inv_mem ha }
  let M : Set ℂ := {σ | -(g * transl σ * g⁻¹) ∈ Γ}
  have hMM : ∀ {a b}, a ∈ M → b ∈ M → a + b ∈ P := fun {a b} ha hb => by
    show g * transl (a + b) * g⁻¹ ∈ Γ
    rw [transl_add, show g * (transl a * transl b) * g⁻¹ = -(g * transl a * g⁻¹) * -(g * transl b * g⁻¹) by rw [neg_mul_neg]; group]
    exact mul_mem ha hb
  have hPM : ∀ {a b}, a ∈ P → b ∈ M → a + b ∈ M := fun {a b} ha hb => by
    show -(g * transl (a + b) * g⁻¹) ∈ Γ
    rw [transl_add, show -(g * (transl a * transl b) * g⁻¹) = g * transl a * g⁻¹ * -(g * transl b * g⁻¹) by rw [mul_neg]; congr 1; group]
    exact mul_mem ha hb
  have hMn : ∀ {a}, a ∈ M → -a ∈ M := fun {a} ha => by
    show -(g * transl (-a) * g⁻¹) ∈ Γ
    rw [transl_neg, show -(g * (transl a)⁻¹ * g⁻¹) = (-(g * transl a * g⁻¹))⁻¹ by rw [inv_neg]; congr 1; group]
    exact inv_mem ha
  have hno : ∀ {a}, a ∈ P → a ∉ M := fun {a} ha hb => hneg <| by
    have := mul_mem (inv_mem (show g * transl a * g⁻¹ ∈ Γ from ha)) (show -(g * transl a * g⁻¹) ∈ Γ from hb)
    rwa [mul_neg, inv_mul_cancel] at this
  have hiff : ∀ {γ σ}, γ ∈ Γ → SameFrame (γ * g) (g * transl σ) → (γ * g = g * transl σ ∧ σ ∈ P) ∨ (γ * g = -(g * transl σ) ∧ σ ∈ M) :=
    fun {γ σ} hγ e => e.imp (fun e => ⟨e, by show g * transl σ * g⁻¹ ∈ Γ; rwa [← e, mul_inv_cancel_right]⟩)
      fun e => ⟨e, by show -(g * transl σ * g⁻¹) ∈ Γ; rwa [← neg_mul, ← e, mul_inv_cancel_right]⟩
  have hPs : ∀ {σ}, σ ∈ P → ∃ γ ∈ Γ, SameFrame (γ * g) (g * transl σ) := fun {σ} hσ => ⟨_, hσ, Or.inl (inv_mul_cancel_right _ _)⟩
  have hMs : ∀ {σ}, σ ∈ M → ∃ γ ∈ Γ, SameFrame (γ * g) (g * transl σ) := fun {σ} hσ => ⟨_, hσ, Or.inr (by rw [neg_mul, inv_mul_cancel_right])⟩
  let Λ : AddSubgroup ℂ :=
    { carrier := {σ | σ ∈ P ∨ σ ∈ M}
      zero_mem' := Or.inl P.zero_mem
      add_mem' := fun {a b} ha hb => by
        rcases ha with ha | ha <;> rcases hb with hb | hb
        · exact Or.inl (P.add_mem ha hb)
        · exact Or.inr (hPM ha hb)
        · exact Or.inr (by rw [add_comm]; exact hPM hb ha)
        · exact Or.inl (hMM ha hb)
      neg_mem' := fun {a} ha => ha.imp P.neg_mem hMn }
  by_cases hall : ∀ σ, σ ∉ M
  · exact Or.inl fun γ hγ σ e => (hiff hγ e).elim (fun e => e.1) fun e => (hall σ e.2).elim
  right
  push_neg at hall
  obtain ⟨μ, hμ⟩ := hall
  -- the lattice is discrete
  obtain ⟨k, hk⟩ := exists_toSL2C g
  obtain ⟨m, hm, hm'⟩ := hF.exists_le_dev (smulH k basePt)
  have hP0 : ∀ σ ∈ P, σ ≠ 0 → m ≤ ‖σ‖ ^ 2 := fun σ hσ h0 => by
    have h1 : φ ⟨_, hσ⟩ = k * Tm σ * k⁻¹ := toSL2C_injective (by rw [hφ, toSL2C_mul, toSL2C_mul, toSL2C_inv, hk]; rfl)
    have h2 := hm' ⟨_, hσ⟩ fun h1 => h0 <| by
      have h3 : g * transl σ * g⁻¹ = 1 := congrArg Subtype.val h1
      have h4 : transl σ = 1 := by
        have := congrArg (fun x => g⁻¹ * x * g) h3
        simpa [mul_assoc] using this
      have h5 := (transl_entries σ).2.1
      rw [h4] at h5
      exact h5.symm
    rw [h1, dev_transl] at h2
    simpa [basePt] using h2
  have hdisc : ∀ σ, σ ∈ Λ → (σ ∈ {σ : ℂ | 4 * ‖σ‖ ^ 2 < m} ↔ σ = 0) := fun σ hσ => by
    refine ⟨fun hlt => ?_, fun h0 => by rw [h0]; simpa using hm⟩
    by_contra h0
    have hlt' : 4 * ‖σ‖ ^ 2 < m := hlt
    rcases hσ with hσ | hσ
    · have := hP0 σ hσ h0
      nlinarith [sq_nonneg ‖σ‖]
    · have h1 := hP0 _ (hMM hσ hσ) (by rw [← two_mul]; exact mul_ne_zero two_ne_zero h0)
      rw [← two_mul, norm_mul, mul_pow, Complex.norm_ofNat] at h1
      linarith
  obtain ⟨τ, hτ, -, -, hτs⟩ := QOU.HyperbolicVolume.Angled.exists_lattice_basis Λ
    (U := {σ : ℂ | 4 * ‖σ‖ ^ 2 < m}) (isOpen_lt (by fun_prop) continuous_const) hdisc
    fun a b hab => hspan a b fun σ ⟨γ, hγ, e⟩ => hab σ ((hiff hγ e).imp (fun e => e.2) fun e => e.2)
  -- a basis adapted to the signs
  obtain ⟨β₀, β₁, hβ₀, hβ₁, hβ⟩ : ∃ β₀ β₁, β₀ ∈ P ∧ β₁ ∈ M ∧ ∀ σ ∈ Λ, ∃ m n : ℤ, σ = m * β₀ + n * β₁ := by
    rcases hτ 0 with h0 | h0 <;> rcases hτ 1 with h1 | h1
    · obtain ⟨m, e⟩ := hτs μ (Or.inr hμ)
      refine (hno ?_ hμ).elim
      rw [e, ← zsmul_eq_mul, ← zsmul_eq_mul]
      exact P.add_mem (P.zsmul_mem h0 _) (P.zsmul_mem h1 _)
    · exact ⟨_, _, h0, h1, fun σ hσ => (hτs σ hσ).elim fun m e => ⟨m 0, m 1, e⟩⟩
    · exact ⟨_, _, h1, h0, fun σ hσ => (hτs σ hσ).elim fun m e => ⟨m 1, m 0, e.trans (add_comm _ _)⟩⟩
    · exact ⟨_, _, hMM h0 h1, h1, fun σ hσ => (hτs σ hσ).elim fun m e => ⟨m 0, m 1 - m 0, by rw [e]; push_cast; ring⟩⟩
  have hvan : ∀ a₁ a₂ : ℝ, a₁ * β₀.re + a₂ * β₀.im = 0 → a₁ * β₁.re + a₂ * β₁.im = 0 → a₁ = 0 ∧ a₂ = 0 := fun a₁ a₂ e0 e1 =>
    hspan a₁ a₂ fun σ ⟨γ, hγ, e⟩ => by
      obtain ⟨m, n, rfl⟩ := hβ σ ((hiff hγ e).imp (fun e => e.2) fun e => e.2)
      have e2 : ((m : ℂ) * β₀ + n * β₁).re = m * β₀.re + n * β₁.re := by simp
      have e3 : ((m : ℂ) * β₀ + n * β₁).im = m * β₀.im + n * β₁.im := by simp
      rw [e2, e3]; linear_combination (m : ℝ) * e0 + n * e1
  have hβ1 : β₁ ≠ 0 := fun e => hno P.zero_mem (by rw [← e]; exact hβ₁)
  have hβ0 : β₀ ≠ 0 := fun e => by
    obtain ⟨h1, h2⟩ := hvan (-β₁.im) β₁.re (by rw [e]; simp) (by ring)
    exact hβ1 (Complex.ext h2 (neg_eq_zero.1 h1))
  have him : (β₁ / β₀).im ≠ 0 := fun e => by
    have e1 : β₁ = ((β₁ / β₀).re : ℂ) * β₀ := by
      rw [show ((β₁ / β₀).re : ℂ) = β₁ / β₀ from Complex.ext rfl (by rw [e, Complex.ofReal_im]), div_mul_cancel₀ _ hβ0]
    obtain ⟨h1, h2⟩ := hvan (-β₀.im) β₀.re (by ring) (by
      rw [e1, Complex.re_ofReal_mul, Complex.im_ofReal_mul]; ring)
    exact hβ0 (Complex.ext h2 (neg_eq_zero.1 h1))
  obtain ⟨β₂, hβ₂, hβ', hY⟩ : ∃ β₂ ∈ M, (∀ σ ∈ Λ, ∃ m n : ℤ, σ = m * β₀ + n * β₂) ∧ 0 < (β₂ / β₀).im := by
    rcases lt_or_gt_of_ne him with h1 | h1
    · refine ⟨-β₁, hMn hβ₁, fun σ hσ => (hβ σ hσ).elim fun m ⟨n, e⟩ => ⟨m, -n, by rw [e]; push_cast; ring⟩, ?_⟩
      rw [neg_div, Complex.neg_im]; exact neg_pos.2 h1
    · exact ⟨β₁, hβ₁, hβ, h1⟩
  have hsign : ∀ m n : ℤ, (Even n → (m * β₀ + n * β₂ : ℂ) ∈ P) ∧ (Odd n → (m * β₀ + n * β₂ : ℂ) ∈ M) := fun m n => by
    have h2 := hMM hβ₂ hβ₂
    refine ⟨?_, ?_⟩
    · rintro ⟨j, rfl⟩
      rw [show ((m : ℂ) * β₀ + ((j + j : ℤ) : ℂ) * β₂) = m • β₀ + j • (β₂ + β₂) by rw [zsmul_eq_mul, zsmul_eq_mul]; push_cast; ring]
      exact P.add_mem (P.zsmul_mem hβ₀ _) (P.zsmul_mem h2 _)
    · rintro ⟨j, rfl⟩
      rw [show ((m : ℂ) * β₀ + ((2 * j + 1 : ℤ) : ℂ) * β₂) = (m • β₀ + j • (β₂ + β₂)) + β₂ by rw [zsmul_eq_mul, zsmul_eq_mul]; push_cast; ring]
      exact hPM (P.add_mem (P.zsmul_mem hβ₀ _) (P.zsmul_mem h2 _)) hβ₂
  obtain ⟨a, ha⟩ := IsAlgClosed.exists_pow_nat_eq β₀ two_pos
  have ha0 : a ≠ 0 := fun e => hβ0 (by rw [← ha, e]; ring)
  let e : SL2C := slMk a 0 0 a⁻¹ (by rw [mul_inv_cancel₀ ha0]; ring)
  obtain ⟨e0, e1, e2, e3⟩ := slMk_entries a 0 0 a⁻¹ (by rw [mul_inv_cancel₀ ha0]; ring)
  have he : ∀ σ, e * transl σ = transl (β₀ * σ) * e := fun σ => sl_ext fun i j => by
    obtain ⟨t0, t1, t2, t3⟩ := transl_entries σ
    obtain ⟨s0, s1, s2, s3⟩ := transl_entries (β₀ * σ)
    rw [mul_entry, mul_entry]
    fin_cases i <;> fin_cases j <;> simp only [Fin.mk_one, Fin.zero_eta, e, e0, e1, e2, e3, t0, t1, t2, t3, s0, s1, s2, s3]
    · ring
    · rw [← ha]; field_simp; ring
    · ring
    · ring
  have he' : ∀ σ, g * e * transl σ = g * transl (β₀ * σ) * e := fun σ => by rw [mul_assoc, he, ← mul_assoc]
  refine ⟨e, (β₂ / β₀).im, e2, hY, ?_, ⟨_, hβ₂, β₂ / β₀, rfl, Or.inr ?_⟩, fun γ hγ σ hσ => ?_⟩
  · rw [he', mul_one, show g * transl β₀ * e * (g * e)⁻¹ = g * transl β₀ * g⁻¹ by group]
    exact hβ₀
  · rw [he', mul_div_cancel₀ _ hβ0, neg_mul]; congr 1; group
  · have h1 : SameFrame (γ * g) (g * transl (β₀ * σ)) := by
      have := hσ.mul_right e⁻¹
      rwa [he', mul_inv_cancel_right, ← mul_assoc, mul_inv_cancel_right] at this
    have h2 := hiff hγ h1
    obtain ⟨m, n, h3⟩ := hβ' (β₀ * σ) (h2.imp (fun e => e.2) fun e => e.2)
    have h4 : σ = m + n * (β₂ / β₀) := by
      rw [← mul_div_cancel_left₀ σ hβ0, h3]; field_simp
    have h5 : σ.im = n * (β₂ / β₀).im := by
      have := congrArg Complex.im h4
      rwa [Complex.add_im, Complex.intCast_im, zero_add, ← Complex.ofReal_intCast, Complex.im_ofReal_mul] at this
    refine ⟨m, n, h5, fun h6 => ?_, ?_⟩
    · rw [h5] at h6
      have : n = 0 := by exact_mod_cast (mul_eq_zero.1 h6).resolve_right hY.ne'
      rw [h4, this, Int.cast_zero, zero_mul, add_zero]
    · rw [he', ← mul_assoc]
      rcases Int.even_or_odd n with hn | hn
      · refine Or.inl ⟨hn, ?_⟩
        rcases h2 with h2 | h2
        · rw [h2.1]
        · exact (hno (by rw [h3]; exact (hsign m n).1 hn) h2.2).elim
      · refine Or.inr ⟨hn, ?_⟩
        rcases h2 with h2 | h2
        · exact (hno h2.2 (by rw [h3]; exact (hsign m n).2 hn)).elim
        · rw [h2.1, neg_mul]

end QOU.HyperbolicVolume.Neumann
