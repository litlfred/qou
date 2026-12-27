import QOU.Transcendental.HyperbolicVolume.Cusped.CuspCore

/-!
# The compact cores exhaust the manifold

Let `M = Γ\H³` be a hyperbolic 3-manifold with cusps. Every compact subset of `M` lies in a compact core `cuspCore r`,
because the image of a ball of radius `1` around a point of `cuspCore r` is open and lies in `cuspCore (r + 1)`.

Archimedean step: T3 CuspSystem.exists_subset_cuspCore
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Set QOU.FluidDynamics MathlibExt.CuspChains

/-- **Every compact set lies in a compact core.** -/
theorem CuspSystem.exists_subset_cuspCore {Γ S M : Type} [Group Γ] [MulAction Γ S] [MulAction Γ H3]
    [TopologicalSpace M] {φ : Γ → SL2} {pt : S → Option ℂ} {κ : S → ℝ} (h : CuspSystem φ pt κ)
    {p : C(H3, M)} (hc : IsCoveringMap p) (hs : Function.Surjective p)
    (hp : ∀ y y', p y = p y' ↔ ∃ γ : Γ, γ • y = y') {K : Set M} (hK : IsCompact K) :
    ∃ r : ℕ, K ⊆ cuspCore p pt κ r := by
  haveI : IsIsometricSMul Γ H3 := ⟨fun γ => Isometry.of_dist_eq fun y y' => by
    rw [← h.act, ← h.act, dist_smulH]⟩
  obtain ⟨-, hm, hU, -⟩ := h.cuspCore_props hc hs hp
  have hm' : Monotone fun r : ℕ => interior (cuspCore p pt κ r) := fun r r' hr => interior_mono (hm (Nat.cast_le.2 hr))
  obtain ⟨r, hr⟩ := hK.elim_directed_cover (fun r : ℕ => interior (cuspCore p pt κ r)) (fun _ => isOpen_interior)
    (fun x _ => by
      obtain ⟨r, y, hy, rfl⟩ := mem_iUnion.1 (hU ▸ mem_univ x)
      refine mem_iUnion.2 ⟨r + 1, mem_interior.2 ⟨p '' Metric.ball y 1, image_mono fun z hz c => ?_,
        hc.isLocalHomeomorph.isOpenMap _ Metric.isOpen_ball, mem_image_of_mem p (Metric.mem_ball_self one_pos)⟩⟩
      have h1 := h.toHoro.1.lip c y z
      have h2 := hy c
      have h3 : dist y z < 1 := by rw [dist_comm]; exact hz
      push_cast
      simp only at h1
      linarith) hm'.directed_le
  exact ⟨r, hr.trans interior_subset⟩

end QOU.HyperbolicVolume
