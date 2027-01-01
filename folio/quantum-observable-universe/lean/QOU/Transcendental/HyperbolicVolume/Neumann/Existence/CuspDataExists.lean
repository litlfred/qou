import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.CuspData
import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.CuspNormal
import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.CuspReps
import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.CuspSpan

/-!
# The cusps of a manifold of finite volume

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Existence`.

Archimedean step: T3 exists_cuspData
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume
open QOU.Core.SlTwoEntries QOU.HyperbolicVolume QOU.Core.QuaternionPoincare

attribute [local instance] mobiusAction

/-- **The cusps of a manifold of finite volume.** -/
theorem exists_cuspData {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    (hvol : hypVolume D ≠ ⊤) (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) : Nonempty (CuspData Γ) := by
  obtain ⟨K, C, T, hK, hKU, hT, hpar, hdis, hcov⟩ := exists_cusp_reps h hvol hfree
  have hup : ∀ g ∈ C, ∀ γ ∈ Γ, ∀ p ∈ upperHalfSpace, ∀ q ∈ upperHalfSpace, T g < p 2 → T g < q 2 → γ • g • p = g • q →
      ∃ σ, SameFrame (γ * g) (g * transl σ) := fun g hg γ hγ p hp q hq h1 h2 e => by
    obtain ⟨b, hb, hbT, hbΓ⟩ := hpar g hg
    exact exists_transl_of_upper h hfree hb hbΓ hγ (upper_of_level h hfree hb hb hbΓ hbΓ hγ hp hq (hbT.trans_lt h1) (hbT.trans_lt h2) e)
  have hheight : ∀ {g γ σ : _} {p q : Fin 3 → ℝ}, SameFrame (γ * g) (g * transl σ) → p ∈ upperHalfSpace → γ • g • p = g • q → q 2 = p 2 :=
    fun {g γ σ p q} e hp e' => by
      have h1 : q = transl σ • p := smul_left_cancel g (by
        rw [← e', ← mul_smul, ← mul_smul]
        rcases e with e | e
        · rw [e]
        · rw [e, neg_smul_eq])
      obtain ⟨t0, t1, t2, -⟩ := transl_entries σ
      rw [h1, (smul_of_upper t2 hp).2, t0, map_one, one_mul]
  have hnorm : ∀ g : SL2C, ∃ (e : SL2C) (Y : ℝ), g ∈ C → e 1 0 = 0 ∧ (0 < Y → g * e * transl 1 * (g * e)⁻¹ ∈ Γ) ∧
      (0 < Y → ∃ γ ∈ Γ, ∃ σ : ℂ, σ.im = Y ∧ SameFrame (γ * (g * e)) (g * e * transl σ)) ∧
      ∀ γ ∈ Γ, ∀ σ, SameFrame (γ * (g * e)) (g * e * transl σ) → (Y = 0 ∧ γ * (g * e) = g * e * transl σ) ∨
        (0 < Y ∧ ∃ m n : ℤ, σ.im = n * Y ∧ (σ.im = 0 → σ = m) ∧
          ((Even n ∧ γ * (g * e) = g * e * transl σ) ∨ (Odd n ∧ γ * (g * e) = -(g * e * transl σ)))) := fun g => by
    by_cases hg : g ∈ C
    swap
    · exact ⟨1, 0, fun h => (hg h).elim⟩
    obtain ⟨b, hb, hbT, hbΓ⟩ := hpar g hg
    have hTg := hT g hg
    have hspan := cusp_span h hfree hb hbΓ hTg hbT hK hKU fun z => by
      have hz : (![z.re, z.im, 3 / 2 * T g] : Fin 3 → ℝ) ∈ upperHalfSpace := by show 0 < 3 / 2 * T g; positivity
      rcases hcov _ (smul_mem_upper.2 hz) with ⟨γ, hγ⟩ | ⟨g', hg', γ, hγ, q, hq, hqT, e⟩
      · exact ⟨γ, γ.2, hγ⟩
      · exfalso
        have h1 : T g < 3 / 2 * T g := by linarith
        have h2 : T g' < q 2 := by linarith [hT g' hg']
        obtain rfl := hdis g hg g' hg' γ hγ _ hz q hq h1 h2 e
        obtain ⟨σ, hσ⟩ := hup g hg γ hγ _ hz q hq h1 h2 e
        have h3 : q 2 = 3 / 2 * T g := hheight hσ hz e
        linarith
    rcases exists_cusp_normal h hfree g hspan with h1 | ⟨e, Y, h1, h2, h3, h3', h4⟩
    · refine ⟨1, 0, fun _ => ⟨rfl, fun h => (lt_irrefl _ h).elim, fun h => (lt_irrefl _ h).elim, fun γ hγ σ hσ => Or.inl ⟨rfl, ?_⟩⟩⟩
      rw [mul_one] at hσ ⊢
      exact h1 γ hγ σ hσ
    · exact ⟨e, Y, fun _ => ⟨h1, fun _ => h3, fun _ => h3', fun γ hγ σ hσ => Or.inr ⟨h2, h4 γ hγ σ hσ⟩⟩⟩
  choose e Y heY using hnorm
  have hn : ∀ g ∈ C, 0 < Complex.normSq (e g 0 0) := fun g hg => Complex.normSq_pos.2 fun h0 => by
    have := sl_det (e g)
    rw [h0, (heY g hg).1, zero_mul, mul_zero, sub_zero] at this
    exact zero_ne_one this
  let c : Fin C.card → SL2C := fun i => (C.equivFin.symm i).1
  have hc : ∀ i, c i ∈ C := fun i => (C.equivFin.symm i).2
  have hs : ∀ i (p : Fin 3 → ℝ), (c i * e (c i)) • p = c i • e (c i) • p := fun i p => mul_smul _ _ _
  have hl : ∀ i {p : Fin 3 → ℝ}, p ∈ upperHalfSpace → T (c i) / Complex.normSq (e (c i) 0 0) < p 2 → T (c i) < (e (c i) • p) 2 := fun i p hp hlt => by
    rw [(smul_of_upper (heY _ (hc i)).1 hp).2, mul_comm]
    exact (div_lt_iff₀ (hn _ (hc i))).1 hlt
  have hmeet : ∀ i j, ∀ γ ∈ Γ, ∀ p ∈ upperHalfSpace, ∀ q ∈ upperHalfSpace, T (c i) / Complex.normSq (e (c i) 0 0) < p 2 →
      T (c j) / Complex.normSq (e (c j) 0 0) < q 2 → γ • (c i * e (c i)) • p = (c j * e (c j)) • q →
      i = j ∧ ∃ σ, SameFrame (γ * (c i * e (c i))) (c i * e (c i) * transl σ) := fun i j γ hγ p hp q hq h1 h2 he => by
    rw [hs, hs] at he
    have h3 := hdis _ (hc i) _ (hc j) γ hγ _ (smul_mem_upper.2 hp) _ (smul_mem_upper.2 hq) (hl i hp h1) (hl j hq h2) he
    have h4 : i = j := C.equivFin.symm.injective (Subtype.ext h3)
    subst h4
    obtain ⟨σ, hσ⟩ := hup _ (hc i) γ hγ _ (smul_mem_upper.2 hp) _ (smul_mem_upper.2 hq) (hl i hp h1) (hl i hq h2) he
    refine ⟨rfl, e (c i) 1 1 ^ 2 * σ, ?_⟩
    have h5 : transl σ * e (c i) = e (c i) * transl (e (c i) 1 1 ^ 2 * σ) := sl_ext fun a b => by
      obtain ⟨t0, t1, t2, t3⟩ := transl_entries σ
      obtain ⟨s0, s1, s2, s3⟩ := transl_entries (e (c i) 1 1 ^ 2 * σ)
      have hd := sl_det (e (c i))
      have h10 := (heY _ (hc i)).1
      rw [h10, mul_zero, sub_zero] at hd
      rw [mul_entry, mul_entry]
      fin_cases a <;> fin_cases b <;> simp only [Fin.mk_one, Fin.zero_eta, t0, t1, t2, t3, s0, s1, s2, s3, h10]
      · ring
      · linear_combination (-(σ * e (c i) 1 1)) * hd
      · ring
      · ring
    have h6 := hσ.mul_right (e (c i))
    rwa [mul_assoc (c i), h5, ← mul_assoc, mul_assoc γ] at h6
  have hcover : ∀ p ∈ upperHalfSpace, (∃ γ : Γ, γ • p ∈ K) ∨ ∃ i, ∃ γ ∈ Γ, ∃ q ∈ upperHalfSpace,
      2 * (T (c i) / Complex.normSq (e (c i) 0 0)) < q 2 ∧ γ • p = (c i * e (c i)) • q := fun p hp => by
    rcases hcov p hp with h1 | ⟨g, hg, γ, hγ, q, hq, hqT, he⟩
    · exact Or.inl h1
    right
    have hi : c (C.equivFin ⟨g, hg⟩) = g := by simp [c]
    refine ⟨C.equivFin ⟨g, hg⟩, γ, hγ, (e g)⁻¹ • q, smul_mem_upper.2 hq, ?_, ?_⟩
    · rw [hi]
      have h1 : q 2 = Complex.normSq (e g 0 0) * ((e g)⁻¹ • q) 2 := by
        rw [← (smul_of_upper (heY g hg).1 (smul_mem_upper.2 hq)).2, smul_inv_smul]
      rw [← mul_div_assoc, div_lt_iff₀ (hn g hg), mul_comm (((e g)⁻¹ • q) 2), ← h1]
      exact hqT
    · rw [he, hi, mul_smul, smul_inv_smul]
  have hpara : ∀ (k : SL2C) (b : ℂ), b ≠ 0 → (∃ γ ∈ Γ, SameFrame γ (k * transl b * k⁻¹)) →
      ∃ i, ∃ γ ∈ Γ, ((c i * e (c i))⁻¹ * γ * k) 1 0 = 0 := fun k b hb hk => by
    -- every parabolic element fixes one of the cusps
    obtain ⟨H, hH⟩ := exists_toSL2C k⁻¹
    obtain ⟨T₀, -, hT₀⟩ := exists_deep_horoball h hK hKU (H := H) (by
      obtain ⟨γ, hγ, h1⟩ := hk
      exact ⟨b, hb, γ, hγ, by rw [hH, inv_inv]; exact h1⟩)
    have h2b : k * transl (2 * b) * k⁻¹ ∈ Γ := by
      obtain ⟨γ, hγ, h1⟩ := hk
      have h2 : γ * γ = k * transl (2 * b) * k⁻¹ := by
        have h3 : k * transl b * k⁻¹ * (k * transl b * k⁻¹) = k * transl (2 * b) * k⁻¹ := by
          rw [two_mul, transl_add]; group
        rcases h1 with h1 | h1
        · rw [h1, h3]
        · rw [h1, neg_mul_neg, h3]
      rw [← h2]; exact mul_mem hγ hγ
    let t : ℝ := max (max T₀ ‖2 * b‖) 0 + 1
    have ht1 : T₀ < t := by have := (le_max_left _ _).trans (le_max_left (max T₀ ‖2 * b‖) 0); simp only [t]; linarith
    have ht2 : ‖2 * b‖ < t := by have := (le_max_right _ _).trans (le_max_left (max T₀ ‖2 * b‖) 0); simp only [t]; linarith
    have hpU : (![0, 0, t] : Fin 3 → ℝ) ∈ upperHalfSpace := by have := le_max_right (max T₀ ‖2 * b‖) 0; show 0 < t; simp only [t]; linarith
    rcases hcov _ (smul_mem_upper (g := k).2 hpU) with ⟨γ, hγ⟩ | ⟨g, hg, γ, hγ, q, hq, hqT, he⟩
    · exact (hT₀ _ (smul_mem_upper (g := k).2 hpU) (by rw [hH, inv_smul_smul]; exact ht1) γ hγ).elim
    · obtain ⟨b', hb', hbT, hbΓ⟩ := hpar g hg
      have h1 := upper_of_level h hfree (mul_ne_zero two_ne_zero hb) hb' h2b hbΓ hγ hpU hq ht2 (by linarith [hT g hg]) he
      refine ⟨C.equivFin ⟨g, hg⟩, γ, hγ, ?_⟩
      have hi : c (C.equivFin ⟨g, hg⟩) = g := by simp [c]
      rw [hi, show (g * e g)⁻¹ * γ * k = (e g)⁻¹ * (g⁻¹ * γ * k) by group, mul_entry, h1, (inv_entries (e g)).2.2.1, (heY g hg).1]
      ring
  exact ⟨{
    n := C.card, g := fun i => c i * e (c i), T := fun i => T (c i) / Complex.normSq (e (c i) 0 0),
    T_pos := fun i => div_pos (hT _ (hc i)) (hn _ (hc i)), Y := fun i => Y (c i), K := K, compact := hK, K_sub := hKU,
    eq_of_meet := hmeet, sign := fun i => (heY _ (hc i)).2.2.2, unit := fun i => (heY _ (hc i)).2.1,
    step := fun i => (heY _ (hc i)).2.2.1, cover := hcover, parabolic := hpara }⟩

end QOU.HyperbolicVolume.Neumann
