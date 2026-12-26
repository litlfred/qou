import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PathAlong
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleFieldSwap
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.RegularAvoid

/-!
# The part of the manifold where the difference of two sections is close to a regular value

Archimedean step: T2 TurnSection.exists_cap
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set MeasureTheory
open QOU.Core.SlTwoEntries QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}

/-- The first coordinate of a unitary element is less than `1`, except for `±1`. -/
theorem IsUnitary.abs_quat_lt {g : SL2C} (h : IsUnitary g) (h1 : ¬ SameFrame g 1) : |quat g 0| < 1 := by
  have h2 := h.dot_quat
  simp only [dot] at h2
  by_contra hc
  have h3 : 1 ≤ quat g 0 ^ 2 := by rw [← sq_abs]; exact one_le_pow₀ (not_lt.1 hc)
  have h4 : quat g 1 = 0 ∧ quat g 2 = 0 ∧ quat g 3 = 0 := by
    refine ⟨?_, ?_, ?_⟩ <;> refine pow_eq_zero_iff (two_ne_zero) |>.1 ?_ <;>
      nlinarith [sq_nonneg (quat g 1), sq_nonneg (quat g 2), sq_nonneg (quat g 3)]
  have h5 : quat g 0 ^ 2 = 1 := by rw [h4.1, h4.2.1, h4.2.2] at h2; linear_combination h2
  have h6 : ∀ {g : SL2C}, IsUnitary g → quat g 0 = 1 → quat g 1 = 0 → quat g 2 = 0 → quat g 3 = 0 → g = 1 := fun {g} hg a b c d =>
    hg.ext_quat IsUnitary.one (by rw [quat_one]; funext i; fin_cases i <;> [exact a; exact b; exact c; exact d])
  rcases sq_eq_sq_iff_eq_or_eq_neg.1 (h5.trans (one_pow 2).symm) with h7 | h7
  · exact h1 (Or.inl (h6 h h7 h4.1 h4.2.1 h4.2.2))
  · refine h1 (Or.inr ?_)
    rw [← neg_neg g]
    exact congrArg _ (h6 h.neg (by simp [quat_neg, h7]) (by simp [quat_neg, h4.1]) (by simp [quat_neg, h4.2.1]) (by simp [quat_neg, h4.2.2]))

theorem IsUnitary.norm_sq {g : SL2C} (h : IsUnitary g) : ‖g 0 0‖ ^ 2 + ‖g 0 1‖ ^ 2 = 1 := by
  have h2 := h.dot_quat
  have e : dot (quat g) (quat g) = (g 0 0).re * (g 0 0).re + (g 0 0).im * (g 0 0).im + (g 0 1).re * (g 0 1).re + (g 0 1).im * (g 0 1).im := rfl
  rw [e] at h2
  rw [← Complex.normSq_eq_norm_sq, ← Complex.normSq_eq_norm_sq, Complex.normSq_apply, Complex.normSq_apply]
  linear_combination h2

theorem quat_inv_mul {k w : SL2C} (hk : IsUnitary k) (hw : IsUnitary w) : quat (k⁻¹ * w⁻¹) 0 = quat (k * w) 0 := by
  have h1 := (quat_conj hk (hk.mul hw).inv).1
  have h2 := hk.dot_quat
  simp only [dot] at h2
  rw [show k⁻¹ * ((k * w)⁻¹ * k) = k⁻¹ * w⁻¹ by group] at h1
  rw [h1]
  have h3 : quat (k * w)⁻¹ 0 = quat (k * w) 0 := by
    show ((k * w)⁻¹ 0 0).re = _
    rw [(inv_entries (k * w)).1, (hk.mul hw).2]; simp [quat]
  rw [h3]; linear_combination quat (k * w) 0 * h2

/-- A periodic path in the rotation group that avoids the torus of rotations stays away from it. -/
theorem eventually_norm_lt {G : ℝ → SL2C} (hG : ∀ a b, ContDiff ℝ 2 fun x => G x a b) (hu : ∀ x, IsUnitary (G x))
    (hp : ∀ x, SameFrame (G (x + 1)) (G x)) {k : SL2C} (hk : IsUnitary k) (h0 : ∀ x, (k * G x) 0 1 ≠ 0) :
    ∀ᶠ t in 𝓝[<] (1 : ℝ), ∀ x, ‖(k * G x) 0 0‖ < t := by
  have hc : Continuous fun x => ‖(k * G x) 0 0‖ := (contDiff_mul_left k hG 0 0).continuous.norm
  obtain ⟨y, -, hy⟩ := isCompact_Icc.exists_isMaxOn (nonempty_Icc.2 (zero_le_one (α := ℝ))) hc.continuousOn
  have h1 : ‖(k * G y) 0 0‖ < 1 := by
    have h2 := (hk.mul (hu y)).norm_sq
    have h3 : 0 < ‖(k * G y) 0 1‖ := norm_pos_iff.2 (h0 y)
    nlinarith [norm_nonneg ((k * G y) 0 0)]
  have hper : Function.Periodic (fun x => ‖(k * G x) 0 0‖) 1 := fun x => by
    rcases (hp x).mul_left k with e | e
    · simp only [e]
    · simp only [e]; rw [show (-(k * G x)) 0 0 = -((k * G x) 0 0) by simp, norm_neg]
  filter_upwards [Ioo_mem_nhdsLT h1] with t ht x
  obtain ⟨z, hz, e⟩ := hper.exists_mem_Ico₀ one_pos x
  exact (e.trans_le (hy ⟨hz.1, hz.2.le⟩)).trans_lt ht.1

variable (S S' : TurnSection Γ)

/-- The path of the curve `j` that compares it with the other section. -/
structure TurnSection.IsPath (j : Fin S.r) (G : ℝ → SL2C) : Prop where
  smooth : ∀ a b, ContDiff ℝ 2 fun x => G x a b
  same : ∀ x, SameFrame (G x) ((S'.s (S.E j x • origin))⁻¹ * S.E j x)
  unitary : ∀ x, IsUnitary (G x)
  periodic : ∀ x, SameFrame (G (x + 1)) (G x)

variable {S S'}

theorem TurnSection.unitary_diff {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) : IsUnitary ((S'.s p)⁻¹ * S.s p) :=
  isUnitary_inv_mul (S'.base p hp) (S.base p hp)

theorem TurnSection.diff_smul (γ : Γ) {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) (h : p ∉ S.link) (h' : p ∉ S'.link) :
    SameFrame ((S'.s (γ • p))⁻¹ * S.s (γ • p)) ((S'.s p)⁻¹ * S.s p) := by
  have h3 := (S'.equivariant γ γ.2 p ⟨hp, h'⟩).inv_mul (S.equivariant γ γ.2 p ⟨hp, h⟩)
  rwa [mul_inv_rev, mul_assoc, inv_mul_cancel_left] at h3

/-- Near a point of a curve of `S` the difference is not close to `±k⁻¹`. -/
theorem TurnSection.eventually_near_link [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    (hd : Disjoint S.link S'.link) (k : SL2C) {t : ℝ} {G : Fin S.r → ℝ → SL2C} (hG : ∀ j, S.IsPath S' j (G j))
    (ht : ∀ j x, ‖(k * G j x) 0 0‖ < t) {p : Fin 3 → ℝ} (hp : p ∈ S.link) :
    ∀ᶠ q in 𝓝 p, q ∉ S.link → |quat (k * ((S'.s q)⁻¹ * S.s q)) 0| < t := by
  obtain ⟨j, x, γ, hγ, rfl⟩ := (S.mem_link p).1 hp
  let c := S.E j x • origin
  have hc : c ∈ upperHalfSpace := TurnSection.point_mem _
  have hpU : γ • c ∈ upperHalfSpace := (mobiusSMul_mem_iff γ _).2 hc
  have h1 := S.eventually_quat_lt S' hd k j x (t := t) (by
    have h2 := ht j x
    rcases ((hG j).same x).mul_left k with e | e
    · rwa [e] at h2
    · rwa [e, show (-(k * ((S'.s (S.E j x • origin))⁻¹ * S.E j x))) 0 0 = -((k * ((S'.s (S.E j x • origin))⁻¹ * S.E j x)) 0 0) by simp,
        norm_neg] at h2)
  let γ' : Γ := (⟨γ, hγ⟩ : Γ)⁻¹
  have h2 : Tendsto (fun q => γ' • q) (𝓝 (γ • c)) (𝓝 c) := by
    have h3 := (contDiffAt_smul γ' hpU).continuousAt.tendsto
    have h4 : γ' • (γ • c) = c := inv_smul_smul γ c
    rwa [h4] at h3
  have hpL' : γ • c ∉ S'.link := fun h => Set.disjoint_left.1 hd hp h
  filter_upwards [h2.eventually h1, (S'.isOpen_compl_link h).mem_nhds ⟨hpU, hpL'⟩] with q h3 h4 h5
  have h6 := h3 fun h => h5 ((S.smul_mem_link γ' q).1 h)
  rwa [abs_quat_eq ((TurnSection.diff_smul (S := S) (S' := S') γ' h4.1 h5 h4.2).mul_left k)] at h6

/-- **The cap.** -/
theorem TurnSection.exists_cap [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume) (hd : Disjoint S.link S'.link)
    {K : Set (Fin 3 → ℝ)} (hK : IsCompact K) (hKU : K ⊆ upperHalfSpace) {E : Set SL2C} (hE : E.Finite)
    (hout : ∀ p ∈ upperHalfSpace \ (S.link ∪ S'.link), (∀ γ : Γ, γ • p ∉ K) → ∃ e ∈ E, ∀ᶠ q in 𝓝 p, SameFrame ((S'.s q)⁻¹ * S.s q) e)
    {G : Fin S.r → ℝ → SL2C} (hG : ∀ j, S.IsPath S' j (G j)) {G' : Fin S'.r → ℝ → SL2C} (hG' : ∀ j, S'.IsPath S j (G' j)) :
    ∃ (k : SL2C) (t₀ : ℝ) (K' : Set (Fin 3 → ℝ)), IsUnitary k ∧ 0 < t₀ ∧ t₀ < 1 ∧ IsCompact K' ∧ K' ⊆ upperHalfSpace \ (S.link ∪ S'.link) ∧
      (∀ p ∈ upperHalfSpace \ (S.link ∪ S'.link), SameFrame (k * ((S'.s p)⁻¹ * S.s p)) 1 →
        ∀ β, IsLift (fun q => k * ((S'.s q)⁻¹ * S.s q)) p β → density β p ≠ 0) ∧
      (∀ p ∈ upperHalfSpace \ (S.link ∪ S'.link), t₀ < |quat (k * ((S'.s p)⁻¹ * S.s p)) 0| → ∃ γ : Γ, γ • p ∈ K') ∧
      (∀ j x, (k * G j x) 0 1 ≠ 0 ∧ ‖(k * G j x) 0 0‖ ≤ t₀) ∧ ∀ j x, (k⁻¹ * G' j x) 0 1 ≠ 0 ∧ ‖(k⁻¹ * G' j x) 0 0‖ ≤ t₀ := by
  let Ω := upperHalfSpace \ (S.link ∪ S'.link)
  have hΩe : Ω = (upperHalfSpace \ S.link) ∩ (upperHalfSpace \ S'.link) := by
    ext p; simp only [Ω, mem_diff, mem_union, mem_inter_iff]; tauto
  have hΩ : IsOpen Ω := by rw [hΩe]; exact (S.isOpen_compl_link h).inter (S'.isOpen_compl_link h)
  let u : (Fin 3 → ℝ) → SL2C := fun q => (S'.s q)⁻¹ * S.s q
  have hΩ1 : ∀ p ∈ Ω, p ∉ S.link ∧ p ∉ S'.link := fun p hp => ⟨fun h => hp.2 (Or.inl h), fun h => hp.2 (Or.inr h)⟩
  have hu : ∀ p ∈ Ω, IsUnitary (u p) := fun p hp => TurnSection.unitary_diff hp.1
  obtain ⟨e₀, he, h1, h2, h3, h4⟩ := exists_regular_avoid hΩ (u := u) (fun p hp => by
    obtain ⟨β, hβ⟩ := S.lift p ⟨hp.1, (hΩ1 p hp).1⟩
    obtain ⟨β', hβ'⟩ := S'.lift p ⟨hp.1, (hΩ1 p hp).2⟩
    exact ⟨_, hβ.inv_mul hβ'⟩) hu (fun j => (hG j).smooth) (fun j => (hG j).unitary) (fun j => (hG' j).smooth) (fun j => (hG' j).unitary) hE.countable
  let k := e₀⁻¹
  have hk : IsUnitary k := he.inv
  have hkk : k⁻¹ = e₀ := inv_inv _
  -- the bound
  have b1 : ∀ᶠ t in 𝓝[<] (1 : ℝ), ∀ j x, ‖(k * G j x) 0 0‖ < t := eventually_all.2 fun j =>
    eventually_norm_lt (hG j).smooth (hG j).unitary (hG j).periodic hk (h2 j)
  have b2 : ∀ᶠ t in 𝓝[<] (1 : ℝ), ∀ j x, ‖(k⁻¹ * G' j x) 0 0‖ < t := eventually_all.2 fun j =>
    eventually_norm_lt (hG' j).smooth (hG' j).unitary (hG' j).periodic hk.inv (by rw [hkk]; exact h3 j)
  have b3 : ∀ᶠ t in 𝓝[<] (1 : ℝ), ∀ e ∈ E, IsUnitary e → |quat (k * e) 0| < t := (eventually_all_finite hE).2 fun e he' => by
    by_cases hue : IsUnitary e
    · have h5 : |quat (k * e) 0| < 1 := (hk.mul hue).abs_quat_lt fun h6 => h4 e he' (by
        have := h6.mul_left e₀
        rwa [mul_one, mul_inv_cancel_left] at this)
      filter_upwards [Ioo_mem_nhdsLT h5] with t ht _ using ht.1
    · exact Eventually.of_forall fun t h6 => (hue h6).elim
  obtain ⟨t, ⟨⟨c1, c2⟩, c3⟩, c4⟩ := (((b1.and b2).and b3).and (Ioo_mem_nhdsLT (one_pos (α := ℝ)) : ∀ᶠ t in 𝓝[<] (1 : ℝ), t ∈ Ioo (0 : ℝ) 1)).exists
  -- the compact part
  let N : Set (Fin 3 → ℝ) := {q | q ∈ Ω → |quat (k * u q) 0| < t}
  have hN : ∀ p, p ∈ S.link ∪ S'.link → p ∈ interior N := by
    rintro p (hp | hp)
    · refine mem_interior_iff_mem_nhds.2 ?_
      filter_upwards [TurnSection.eventually_near_link h hd k hG c1 hp] with q hq hqΩ using hq (hΩ1 q hqΩ).1
    · refine mem_interior_iff_mem_nhds.2 ?_
      filter_upwards [TurnSection.eventually_near_link h hd.symm k⁻¹ hG' c2 hp] with q hq hqΩ
      have h5 := hq (hΩ1 q hqΩ).2
      rwa [show (S.s q)⁻¹ * S'.s q = (u q)⁻¹ by simp only [u]; group, quat_inv_mul hk (hu q hqΩ)] at h5
  have hΩΓ : ∀ γ : Γ, ∀ p ∈ Ω, γ • p ∈ Ω := fun γ p hp => ⟨(smul_mem_upperHalfSpace γ).2 hp.1, fun h5 => hp.2
    (h5.imp (S.smul_mem_link γ p).1 (S'.smul_mem_link γ p).1)⟩
  refine ⟨k, t, K \ interior N, hk, c4.1, c4.2, hK.diff isOpen_interior, fun p hp => ⟨hKU hp.1, fun h5 => hp.2 (hN p h5)⟩, fun p hp h5 β hβ => ?_,
    fun p hp h5 => ?_, fun j x => ⟨h2 j x, (c1 j x).le⟩, fun j x => ⟨by rw [hkk]; exact h3 j x, (c2 j x).le⟩⟩
  · have h6 : IsLift u p fun q => e₀ * β q := by
      have := hβ.mul_left e₀
      simpa only [k, mul_inv_cancel_left] using this
    have h7 : SameFrame (u p) e₀ := by
      have := h5.mul_left e₀
      rwa [mul_one, mul_inv_cancel_left] at this
    rw [← density_mul_left e₀ hβ]
    exact h1 p hp h7 _ h6
  · by_cases h6 : ∀ γ : Γ, γ • p ∉ K
    · obtain ⟨e, he', h7⟩ := hout p hp h6
      have h8 := h7.self_of_nhds
      have h9 := c3 e he' ((hu p hp).of_sameFrame h8.symm)
      rw [← abs_quat_eq (h8.mul_left k)] at h9
      exact absurd h9 (not_lt.2 h5.le)
    · push_neg at h6
      obtain ⟨γ, hγ⟩ := h6
      refine ⟨γ, hγ, fun h7 => ?_⟩
      have h8 := interior_subset h7 (hΩΓ γ p hp)
      rw [abs_quat_eq ((TurnSection.diff_smul γ hp.1 (hΩ1 p hp).1 (hΩ1 p hp).2).mul_left k)] at h8
      exact absurd h8 (not_lt.2 h5.le)

end QOU.HyperbolicVolume.Neumann
