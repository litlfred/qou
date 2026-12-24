import QOU.Transcendental.HyperbolicVolume.Cusped.CuspSystem
import QOU.Transcendental.HyperbolicVolume.Cusped.DistOfHull
import QOU.Transcendental.HyperbolicVolume.Cusped.DistSegment
import QOU.Transcendental.HyperbolicVolume.Cusped.Covolume
import MathlibExt.OrbitCrossing

/-!
# Few translates of an ideal simplex meet a segment

Let `Γ` be a discrete group of isometries of `H³` with a system of cusps. For a tuple `t` of cusps and two points `y`,
`y'` of `H³`, only finitely many translates of the ideal simplex on `t` meet the segment from `y` to `y'`.

**Why.** At most one horoball contains the base point, so a point `p` of the segment is not deep in any horoball. If
`p` is in the simplex on `γ t`, then its distance to the image under `γ` of the base point is bounded by a number that
depends on `t` only (`cosh_dist_le_of_mem_cone`). So `γ` moves the base point by a bounded distance.

Archimedean step: T3 CuspSystem.finite_meets
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Set QOU.FluidDynamics MathlibExt.OrderedConeCocycle MathlibExt.OrbitChains

/-- **Only finitely many translates of an ideal simplex meet a segment.** -/
theorem CuspSystem.finite_meets {Γ S : Type} [Group Γ] [MulAction Γ S] [MulAction Γ H3] {φ : Γ → SL2}
    {pt : S → Option ℂ} {κ : S → ℝ} (h : CuspSystem φ pt κ)
    (hd : ∀ r : ℝ, {γ : Γ | dist basePt (γ • basePt) ≤ r}.Finite) (y y' : H3) {m : ℕ} (t : Fin m → S) :
    (meets ℝ Γ (fun c => liftB (pt c)) t (liftH y) (liftH y')).Finite := by
  have hcau : ∀ c, Causal (cuspVec pt κ c) := fun c => (causal_liftB _).smul (h.pos c).le
  have hne : ∀ c, cuspVec pt κ c ≠ 0 := fun c => smul_ne_zero (h.pos c).ne' (liftB_ne_zero _)
  have hp : ∀ c (y : H3), 0 < Bf (cuspVec pt κ c) (hypVec y) := fun c y =>
    Bf_pos (hcau c) (hne c) (causal_hyp y) (by rw [Q_hyp]; exact one_pos)
  -- the base point is not deep in any horoball
  obtain ⟨R, hR⟩ : ∃ R : ℝ, ∀ c, -R ≤ horo (cuspVec pt κ c) basePt := by
    by_cases hc : ∃ c, horo (cuspVec pt κ c) basePt < 0
    · obtain ⟨c, hc⟩ := hc
      refine ⟨-horo (cuspVec pt κ c) basePt, fun c' => ?_⟩
      rw [neg_neg]
      by_cases hc' : horo (cuspVec pt κ c') basePt < 0
      · rw [h.disj c c' _ hc hc']
      · linarith
    · push_neg at hc
      exact ⟨0, fun c => by rw [neg_zero]; exact hc c⟩
  set D := max (dist y basePt) (dist y' basePt)
  set e := Real.exp (-R - D) / 2 with he
  have he0 : 0 < e := by positivity
  refine (hd (D + 2 * ((∑ i, Bf (cuspVec pt κ (t i)) (hypVec basePt)) / e))).subset ?_
  rintro γ ⟨r, c, hr, hc, hrc, s, hs, a, ha, hsum⟩
  obtain ⟨p, k, hk, hpk, hpD⟩ := exists_dist_le_of_segment (x := basePt) (le_max_left _ _ : _ ≤ D)
    (le_max_right _ _) hr hc hrc
  have hcone : liftH p ∈ cone (K := ℝ) fun i => cuspVec pt κ (γ • t i) := by
    refine ⟨s, hs, fun i => k * a i * (κ (γ • t i))⁻¹, fun i =>
      mul_nonneg (mul_nonneg hk.le (ha i)) (inv_nonneg.2 (h.pos _).le), ?_⟩
    rw [hpk, smul_comm, hsum, Finset.smul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    show _ = (k * a i * (κ (γ • t i))⁻¹) • κ (γ • t i) • liftB (pt (γ • t i))
    rw [smul_smul, smul_smul, mul_assoc _ _ (κ _), inv_mul_cancel₀ (h.pos _).ne', mul_one]
    rfl
  have hdeep : ∀ c, e ≤ Bf (cuspVec pt κ c) (hypVec p) := fun c => by
    have h1 := horo_le (hcau c) (hne c) basePt p
    have h2 := hR c
    rw [dist_comm] at h1
    have h3 : -R - D ≤ horo (cuspVec pt κ c) p := by linarith
    have h4 := (Real.le_log_iff_exp_le (by have := hp c p; positivity)).1 h3
    rw [he]; linarith
  have h5 := cosh_dist_le_of_mem_cone (x := γ • basePt) he0 (fun i => hdeep (γ • t i)) (fun i => (hp _ _).le) hcone
  have h6 : ∀ i, Bf (cuspVec pt κ (γ • t i)) (hypVec (γ • basePt)) = Bf (cuspVec pt κ (t i)) (hypVec basePt) :=
    fun i => by rw [h.equi, ← h.act, hyp_smulH, Bf_hermAct]
  simp only [h6] at h5
  have h7 : dist p (γ • basePt) ≤ 2 * Real.cosh (dist p (γ • basePt)) := by
    have := Real.add_one_le_exp (dist p (γ • basePt))
    have := Real.exp_pos (-dist p (γ • basePt))
    rw [Real.cosh_eq]; linarith
  have h8 := dist_triangle basePt p (γ • basePt)
  rw [dist_comm basePt p] at h8
  show dist basePt (γ • basePt) ≤ _
  linarith

end QOU.HyperbolicVolume
