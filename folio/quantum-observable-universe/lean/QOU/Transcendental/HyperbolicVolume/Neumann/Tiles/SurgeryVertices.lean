import QOU.Transcendental.HyperbolicVolume.Neumann.Tiles.ExistsVertexSystem
import QOU.Transcendental.HyperbolicVolume.Neumann.Tiles.VertexCross
import QOU.Core.IdealGluingCyclesMap

/-!
# The developed vertices of a surgery

Archimedean step: T3 Surgery.exists_vertexSystem
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex MeasureTheory Set QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.GluingFlags QOU.Core.VectorAction Equiv
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.Archimedean.ThurstonVolumeAdditivity QOU.Archimedean.IdealPoincare
open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo _root_.BlochWignerLobachevsky

attribute [local instance] mobiusAction

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {ι : Type*} {B : Cusps h ι}

/-- The tiling of a surgery gives developed vertices, edges and faces. -/
theorem Surgery.exists_vertexSystem (M : Surgery B) {ψ : M.Γ →* SL2} (hψ : ∀ γ, toSL2C (ψ γ) = γ) :
    ∃ (V J : Type) (_ : MulAction M.Γ V) (_ : Finite J) (pt : V → Option ℂ) (Y : VertexSystem h M.Γ V J) (z : J → ℂ), Function.Injective pt ∧
      (∀ (g : M.Γ) c, pt (g • c) = smulB (ψ g) (pt c)) ∧ (∀ j, pt (Y.b j) = some (z j)) ∧ (∀ i a, pt (Y.v i a) = idealOf (vertex M.tiling i a)) ∧
      ∀ j, ∃ δ : M.Γ, δ ≠ 1 ∧ ∃ c : ℂ, act (δ : SL2C) ![z j, 1] = c • ![z j, 1] := by
  haveI := M.countable
  have hz := M.mem.1
  have hfree : ∀ γ : M.Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1 := fun γ p hp e => Subtype.ext (M.free γ γ.2 p hp e)
  have hx := fun i => vertex_cross hz i (M.tiling.place i) (M.tiling.base i)
  have hp : ∀ i k, ∃ δ : M.Γ, ∃ e : Fin 4 → ℂ, ∀ a, a ≠ k →
      act (δ : SL2C) (vertex M.tiling i a) = e a • vertex M.tiling (G.partner i k).1 (G.perm i k a) := fun i k => by
    obtain ⟨δ, hδ, hc⟩ := M.pair i k
    have : ∀ a, ∃ c : ℂ, a ≠ k → act (δ : SL2C) (vertex M.tiling i a) = c • vertex M.tiling (G.partner i k).1 (G.perm i k a) := fun a => by
      by_cases ha : a = k
      · exact ⟨0, fun h1 => absurd ha h1⟩
      · obtain ⟨c, hc⟩ := hc a ha
        exact ⟨c, fun _ => funext hc⟩
    choose e he using this
    exact ⟨⟨δ, hδ⟩, e, he⟩
  choose γ e hγ using hp
  obtain ⟨V, J, i1, i2, pt, Y, z, h1, h2, h3, -, h5, h6⟩ := QOU.HyperbolicVolume.Neumann.exists_vertexSystem h M.tiling.isFundamentalDomain hfree hψ
    (U := vertex M.tiling) (fun i a b hab => (hx i).1 a b hab) hγ (Z := fun x => exp (logParam M.tiling.shape x)) (fun x => by
      show 0 < (exp (logParam M.tiling.shape x)).im
      rw [exp_logParam hz]
      obtain ⟨i, c⟩ := x
      have t := tet_im_pos _ (hz i)
      have e3 : (M.tiling.shape i - 1) / M.tiling.shape i = 1 - 1 / M.tiling.shape i := by
        rw [sub_div, div_self fun h0 => (hz i).ne' (by rw [h0]; rfl)]
      fin_cases c
      · exact hz i
      · exact t.1
      · show 0 < ((M.tiling.shape i - 1) / M.tiling.shape i).im
        rw [e3]; exact t.2) (fun i => (hx i).2) fun φ hφ => by
      have e1 : (fun x => Real.log ‖exp (logParam M.tiling.shape x)‖) = fun x => reAddGroupHom (logParam M.tiling.shape x) := by
        funext x
        rw [norm_exp, Real.log_exp]; rfl
      rw [e1, edgeSum, QOU.Core.IdealGluingCycles.cycleSum_map]
      show (edgeSum G (logParam M.tiling.shape) φ).re = 0
      rw [M.mem.2 φ hφ]
      simp
  exact ⟨V, J, i1, i2, pt, Y, z, h1, h2, h3, h5, h6⟩

end QOU.HyperbolicVolume.Neumann
