import QOU.Transcendental.HyperbolicVolume.Neumann.Cycle.DevelopedGluing
import QOU.Transcendental.HyperbolicVolume.Neumann.Statement
import QOU.Transcendental.HyperbolicVolume.Neumann.Tiles.VertexCross
import QOU.Transcendental.HyperbolicVolume.Neumann.Tiles.VertexCross.ExpLogParam
import QOU.Transcendental.HyperbolicVolume.Neumann.Tiles.VertexStabilizer

/-!
# The tetrahedra of a surgery are glued ideal simplices

Archimedean step: T3 Surgery.exists_developed
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.GluingFlags QOU.Core.VectorAction Equiv
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume _root_.BlochWignerLobachevsky

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {ι : Type*} {B : Cusps h ι}

/-- **The tetrahedra of a surgery are ideal simplices that are glued by elements of its group**, with the shape parameters of the tiling. -/
theorem Surgery.exists_developed (M : Surgery B) :
    ∃ T : DevelopedGluing G M.Γ, T.U = vertex M.tiling ∧ T.shape = M.tiling.shape := by
  have hz := M.mem.1
  have hx := fun i => vertex_cross hz i (M.tiling.place i) (M.tiling.base i)
  have hne : ∀ i a b, a ≠ b → br (vertex M.tiling i a) (vertex M.tiling i b) ≠ 0 := fun i a b hab => (hx i).1 a b hab
  have hp : ∀ i k, ∃ δ : M.Γ, ∀ a, a ≠ k → ∃ c : ℂ, act (δ : SL2C) (vertex M.tiling i a) = c • vertex M.tiling (G.partner i k).1 (G.perm i k a) :=
    fun i k => by
      obtain ⟨δ, hδ, hc⟩ := M.pair i k
      exact ⟨⟨δ, hδ⟩, fun a ha => (hc a ha).imp fun c hc => funext hc⟩
  choose γ hγ using hp
  choose e he using fun i k => fun a : {a // a ≠ k} => hγ i k a a.2
  have hs : (fun i => crossRatio (vertex M.tiling i)) = M.tiling.shape := funext fun i => by
    have h1 := (hx i).2 1 (map_one _)
    have h2 : exp (logParam M.tiling.shape (i, 0)) = M.tiling.shape i := exp_logParam hz (i, 0)
    exact (div_eq_iff (mul_ne_zero (hne i 1 2 (by decide)) (hne i 0 3 (by decide)))).2 (h1.symm.trans (congrArg (· * _) h2))
  refine ⟨{
    U := vertex M.tiling
    ne := hne
    γ := γ
    cross := hγ
    edge := fun φ hφ => ?_
    stab := fun i a => ?_ }, rfl, hs⟩
  · rw [hs, M.mem.2 φ hφ, ← mul_assoc, exp_two_pi_mul_I]
  · refine exists_vertex_stabilizer h hne (γ := γ) (e := fun i k a => if ha : a ≠ k then e i k ⟨a, ha⟩ else 0)
      (fun i k a ha => by simp only [dif_pos ha]; exact he i k ⟨a, ha⟩) (fun i σ hσ => ⟨_, ?_, (hx i).2 σ hσ⟩) i a
    show 0 < (exp (logParam M.tiling.shape (edgeKey (edgeFlag (i, σ))))).im
    rw [exp_logParam hz]
    have t := tet_im_pos _ (hz i)
    have e3 : (M.tiling.shape i - 1) / M.tiling.shape i = 1 - 1 / M.tiling.shape i := by
      rw [sub_div, div_self fun h0 => (hz i).ne' (by rw [h0]; rfl)]
    show 0 < (shapes M.tiling.shape (i, edgeLabel (σ 2) (σ 3))).im
    generalize edgeLabel (σ 2) (σ 3) = c
    fin_cases c
    · exact hz i
    · exact t.1
    · show 0 < ((M.tiling.shape i - 1) / M.tiling.shape i).im
      rw [e3]; exact t.2

end QOU.HyperbolicVolume.Neumann
