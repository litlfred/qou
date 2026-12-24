import QOU.Transcendental.HyperbolicVolume.Cusped.Levels
import QOU.Transcendental.MathlibExt.CuspSmearing.ThickCocompact
import QOU.Transcendental.HyperbolicVolume.Smearing.ProperSpace

/-!
# The compact cores of a hyperbolic 3-manifold with cusps

The sets `cuspCore r`, the complements in `M` of the horoballs shrunk by `r`, are compact, increase with `r` and
cover `M`. The horoballs shrunk by `r + 1` stay away from `cuspCore r`: a ball of radius `1/2` around a point of
`cuspCore r` does not meet them.

Archimedean step: T3 CuspSystem.cuspCore_props
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Set QOU.FluidDynamics MathlibExt.CuspChains

/-- **The compact cores.** -/
theorem CuspSystem.cuspCore_props {Γ S M : Type} [Group Γ] [MulAction Γ S] [MulAction Γ H3]
    [TopologicalSpace M] {φ : Γ → SL2} {pt : S → Option ℂ} {κ : S → ℝ} (h : CuspSystem φ pt κ)
    {p : C(H3, M)} (hc : IsCoveringMap p) (hs : Function.Surjective p)
    (hp : ∀ y y', p y = p y' ↔ ∃ γ : Γ, γ • y = y') :
    (∀ r, IsCompact (cuspCore p pt κ r)) ∧ Monotone (cuspCore p pt κ) ∧
      (⋃ r : ℕ, cuspCore p pt κ r = univ) ∧
      ∀ (r : ℕ) c, ∀ y ∈ cuspCore p pt κ r,
        y ∉ closure (p '' {y | horo (cuspVec pt κ c) y < -((r + 1 : ℕ) : ℝ)}) := by
  haveI : IsIsometricSMul Γ H3 := ⟨fun γ => Isometry.of_dist_eq fun y y' => by
    rw [← h.act, ← h.act, dist_smulH]⟩
  have hinv : ∀ (γ : Γ) y, p (γ • y) = p y := fun γ y => ((hp y _).2 ⟨γ, rfl⟩).symm
  have hH := h.toHoro.1
  have hcont : ∀ c, Continuous (horo (cuspVec pt κ c)) := fun c =>
    (LipschitzWith.of_le_add fun y y' => hH.lip c y y').continuous
  have hcl : ∀ r : ℝ, IsClosed {y | ∀ c, -r ≤ horo (cuspVec pt κ c) y} := fun r => by
    rw [setOf_forall]
    exact isClosed_iInter fun c => isClosed_le continuous_const (hcont c)
  refine ⟨fun r => ?_, fun r r' hr => ?_, ?_, fun r c y hy hy' => ?_⟩
  · obtain ⟨A, hA, hAc⟩ := hH.exists_isCompact r
    have : cuspCore p pt κ r = p '' (A ∩ {y | ∀ c, -r ≤ horo (cuspVec pt κ c) y}) := by
      refine Subset.antisymm ?_ (image_mono inter_subset_right)
      rintro _ ⟨y, hy, rfl⟩
      obtain ⟨γ, hγ⟩ := hAc y hy
      refine ⟨γ • y, ⟨hγ, fun c => ?_⟩, hinv γ y⟩
      have := hH.inv γ (γ⁻¹ • c) y
      rw [smul_inv_smul] at this
      rw [this]; exact hy _
    rw [this]
    exact (hA.inter_right (hcl r)).image p.continuous
  · exact image_mono fun y hy c => (neg_le_neg hr).trans (hy c)
  · refine eq_univ_of_forall fun x => ?_
    obtain ⟨y, rfl⟩ := hs x
    by_cases hy : ∃ c, horo (cuspVec pt κ c) y < 0
    · obtain ⟨c, hy⟩ := hy
      obtain ⟨r, hr⟩ := exists_nat_ge (-horo (cuspVec pt κ c) y)
      refine mem_iUnion.2 ⟨r, y, fun c' => ?_, rfl⟩
      by_cases h' : horo (cuspVec pt κ c') y < 0
      · rw [← h.disj c c' y hy h']; linarith
      · exact (neg_nonpos.2 (Nat.cast_nonneg r)).trans (not_lt.1 h')
    · push_neg at hy
      exact mem_iUnion.2 ⟨0, y, fun c => by simpa using hy c, rfl⟩
  · obtain ⟨x, hx, rfl⟩ := hy
    have hU : p '' Metric.ball x (1 / 2) ∈ nhds (p x) :=
      (hc.isLocalHomeomorph.isOpenMap _ Metric.isOpen_ball).mem_nhds
        (mem_image_of_mem p (Metric.mem_ball_self (by norm_num)))
    obtain ⟨_, ⟨z, hz, rfl⟩, w, hw, e⟩ := mem_closure_iff_nhds.1 hy' _ hU
    obtain ⟨γ, rfl⟩ := (hp w z).1 e
    have h1 := hH.inv γ c w
    have h2 := hx (γ • c)
    have h3 := hH.lip (γ • c) x (γ • w)
    have h4 : dist x (γ • w) < 1 / 2 := by rw [dist_comm]; exact hz
    have h5 : horo (cuspVec pt κ c) w < -((r + 1 : ℕ) : ℝ) := hw
    push_cast at h5
    simp only at h1 h3
    linarith

end QOU.HyperbolicVolume
