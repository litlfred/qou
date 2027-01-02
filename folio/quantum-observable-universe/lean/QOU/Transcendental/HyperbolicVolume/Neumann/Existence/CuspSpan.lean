import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.CuspLevel
import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.CuspStabilizer
import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.HeightLe
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.DeepHoroball

/-!
# The translations of a cusp span the plane

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Existence`.

Archimedean step: T3 cusp_span
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Metric
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume QOU.Core.SlTwoEntries QOU.Core.QuaternionPoincare

attribute [local instance] mobiusAction

/-- **The translations of a cusp span the plane.** If a horosphere at the cusp `g ∞` lies in the translates of a compact set, then no nonzero
linear function on `ℂ` vanishes on the translations of the cusp. -/
theorem cusp_span {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) {g : SL2C} {b : ℂ} (hb : b ≠ 0) (hg : g * transl b * g⁻¹ ∈ Γ) {T : ℝ}
    (hT : 0 < T) (hbT : ‖b‖ ≤ T) {K : Set (Fin 3 → ℝ)} (hK : IsCompact K) (hKU : K ⊆ upperHalfSpace)
    (hcov : ∀ z : ℂ, ∃ γ ∈ Γ, γ • g • ![z.re, z.im, 3 / 2 * T] ∈ K) (a₁ a₂ : ℝ)
    (ha : ∀ σ : ℂ, (∃ γ ∈ Γ, SameFrame (γ * g) (g * transl σ)) → a₁ * σ.re + a₂ * σ.im = 0) : a₁ = 0 ∧ a₂ = 0 := by
  by_contra hne
  have hN : 0 < a₁ ^ 2 + a₂ ^ 2 := by
    rcases not_and_or.1 hne with h1 | h1 <;> positivity
  obtain ⟨φ, hφ, hF, hact, hactΓ⟩ := exists_kleinian h hfree
  obtain ⟨k, rfl⟩ := exists_toSL2C g
  set s : ℝ := 3 / 2 * T with hs
  have hs0 : 0 < s := by positivity
  let N := a₁ ^ 2 + a₂ ^ 2
  let c : ℝ := s ^ 2 / N + 1
  have hc : s ^ 2 < c ^ 2 * N := by
    have h1 : c * N = s ^ 2 + N := by simp only [c]; rw [add_mul, div_mul_cancel₀ _ hN.ne', one_mul]
    have h2 : 1 ≤ c := le_add_of_nonneg_left (by positivity)
    have h3 : c ^ 2 * N = c * (s ^ 2 + N) := by rw [← h1]; ring
    rw [h3]
    have : 0 < s ^ 2 + N := by positivity
    nlinarith
  let P : ℕ → H3 := fun n => ⟨((n * c : ℝ) : ℂ) * ⟨a₁, a₂⟩, s, hs0⟩
  have hP : ∀ n, ∃ γ : Γ, γ • coordPt (smulH k (P n)) ∈ K := fun n => by
    obtain ⟨γ, hγ, h1⟩ := hcov (P n).z
    exact ⟨⟨γ, hγ⟩, by rw [← hact]; exact h1⟩
  choose γ hγ using hP
  have hA : IsCompact (coordPt ⁻¹' K) := by
    have : Topology.IsInducing coordPt := Topology.IsInducing.subtypeVal.comp vecHomeo.isInducing
    exact (this.isCompact_preimage_iff fun p hp => (exists_coordPt (hKU hp)).imp fun _ => id).2 hK
  have hε : 0 < Real.log (5 / 4) / 2 := half_pos (Real.log_pos (by norm_num))
  obtain ⟨t, -, ht, htc⟩ := hA.finite_cover_balls hε
  have hx : ∀ n, ∃ x ∈ t, smulH (φ (γ n)) (smulH k (P n)) ∈ ball x (Real.log (5 / 4) / 2) := fun n => by
    have h1 : smulH (φ (γ n)) (smulH k (P n)) ∈ coordPt ⁻¹' K := by
      show coordPt _ ∈ K
      rw [← hactΓ]; exact hγ n
    obtain ⟨x, hx, hx'⟩ := mem_iUnion₂.1 (htc h1)
    exact ⟨x, hx, hx'⟩
  choose x hxt hx using hx
  obtain ⟨n, -, m, -, hnm, exy⟩ := infinite_univ.exists_ne_map_eq_of_mapsTo (fun n _ => hxt n) ht
  let δ : Γ := (γ m)⁻¹ * γ n
  let y : H3 := smulH (k⁻¹ * φ δ * k) (P n)
  have hy : smulH (φ δ) (smulH k (P n)) = smulH k y := by
    simp only [y]; rw [← smulH_mul, ← smulH_mul]; congr 1; group
  have hd : dist (P m) y < Real.log (5 / 4) := by
    have h1 : dist (P m) y = dist (smulH (φ (γ m)) (smulH k (P m))) (smulH (φ (γ n)) (smulH k (P n))) := by
      rw [← dist_smulH k, ← dist_smulH (φ (γ m)), ← hy, ← smulH_mul (φ (γ m)) (φ δ), ← map_mul, mul_inv_cancel_left]
    have h2 := mem_ball.1 (hx n)
    have h3 := mem_ball.1 (hx m)
    rw [show x m = x n from exy.symm] at h3
    rw [h1]
    have := dist_triangle_right (smulH (φ (γ m)) (smulH k (P m))) (smulH (φ (γ n)) (smulH k (P n))) (x n)
    linarith
  obtain ⟨-, l2⟩ := height_le_exp_dist (P m) y
  obtain ⟨l1, -⟩ := height_le_exp_dist (P m) y
  have he : Real.exp (dist (P m) y) < 5 / 4 := by
    have := Real.exp_lt_exp.2 hd
    rwa [Real.exp_log (by norm_num)] at this
  have hyt : T < y.t := by
    have h1 : s ≤ 5 / 4 * y.t := l1.trans (mul_le_mul_of_nonneg_right he.le y.pos.le)
    rw [hs] at h1; linarith
  have hup := upper_of_level h hfree hb hb hg hg δ.2 (coordPt_mem (P n)) (coordPt_mem y) (by show ‖b‖ < s; rw [hs]; linarith) (hbT.trans_lt hyt)
    (by rw [hact, hact, ← hy, ← hactΓ]; rfl)
  obtain ⟨σ, hσ⟩ := exists_transl_of_upper h hfree hb hg δ.2 hup
  have hy2 : coordPt y = transl σ • coordPt (P n) := by
    have h1 : toSL2C k • coordPt y = toSL2C k • transl σ • coordPt (P n) := by
      have h2 : toSL2C k • coordPt y = ((δ : SL2C) * toSL2C k) • coordPt (P n) := by rw [mul_smul, hact, ← hy, ← hactΓ, ← hact k (P n)]; rfl
      rw [h2]
      rcases hσ with e | e
      · rw [e, mul_smul]
      · rw [e, neg_smul_eq, mul_smul]
    exact smul_left_cancel _ h1
  obtain ⟨t0, t1, t2, -⟩ := transl_entries σ
  obtain ⟨u1, u2⟩ := smul_of_upper t2 (coordPt_mem (P n))
  rw [← hy2, t0, t1, one_mul, one_mul] at u1
  rw [← hy2, t0, map_one, one_mul] at u2
  have v1 : y.z = (P n).z + σ := u1
  have v2 : y.t = s := u2
  have h0 := ha σ ⟨δ, δ.2, hσ⟩
  have hch : Real.cosh (dist (P m) y) - 1 ≤ 1 / 2 := by
    rw [Real.cosh_eq]
    have h1 : Real.exp (-dist (P m) y) ≤ 1 := Real.exp_le_one_iff.2 (neg_nonpos.2 dist_nonneg)
    linarith
  have l3 : ‖(P m).z - y.z‖ ^ 2 ≤ s ^ 2 := by
    refine l2.trans ?_
    rw [v2]
    show 2 * s * s * _ ≤ _
    nlinarith [mul_le_mul_of_nonneg_left hch (show 0 ≤ 2 * s * s by positivity)]
  rw [v1, ← Complex.normSq_eq_norm_sq, Complex.normSq_apply] at l3
  have w1 : ((P m).z - ((P n).z + σ)).re = ((m : ℝ) - n) * c * a₁ - σ.re := by
    simp only [P, Complex.sub_re, Complex.add_re, Complex.re_ofReal_mul]; ring
  have w2 : ((P m).z - ((P n).z + σ)).im = ((m : ℝ) - n) * c * a₂ - σ.im := by
    simp only [P, Complex.sub_im, Complex.add_im, Complex.im_ofReal_mul]; ring
  rw [w1, w2] at l3
  have w3 : (1 : ℝ) ≤ ((m : ℝ) - n) ^ 2 := by
    have h1 : (m : ℤ) - n ≠ 0 := sub_ne_zero.2 (by exact_mod_cast hnm.symm)
    have h2 : (1 : ℤ) ≤ ((m : ℤ) - n) ^ 2 := by have := pow_pos (abs_pos.2 h1) 2; rw [sq_abs] at this; omega
    exact_mod_cast h2
  have w4 : c ^ 2 * N ≤ ((m : ℝ) - n) ^ 2 * (c ^ 2 * N) := le_mul_of_one_le_left (by positivity) w3
  have w5 : ((m : ℝ) - n) ^ 2 * (c ^ 2 * N) ≤ s ^ 2 := by
    refine le_trans ?_ l3
    simp only [N]
    nlinarith [sq_nonneg σ.re, sq_nonneg σ.im, congrArg (fun r => ((m : ℝ) - n) * c * r) h0]
  linarith

end QOU.HyperbolicVolume.Neumann
