import QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap.CoordAlgebra
import QOU.Transcendental.BraidKnotOctonion.ButruilleS3S3Algebra.Lines
import QOU.Transcendental.BraidKnotOctonion.ButruilleS3S3Algebra.Smooth

/-!
# The Lie algebra of `SU(2) × SU(2)` acts on `S³ × S³`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleS3S3Algebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.exists_model_algebra`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped Manifold ContDiff Topology
open MathlibExt.InvariantFrames

/-- **The Lie algebra of `SU(2) × SU(2)` maps to the infinitesimal automorphisms of each nearly
Kähler structure invariant under the left multiplications**, and its projection to the tangent space
is a bijection. -/
theorem exists_model_algebra {S : NKStructure charted.Space}
    (hS : ∀ g : SS, IsNKMap S S fun x : charted.Space => g • x) {Γ' : E6 → E6 →L[ℝ] E6 →L[ℝ] E6}
    (G' : Geometry (chartAt E6 charted.base).target (metricAt S charted.base)
      (endoAt S charted.base) Γ') :
    ∃ j' : lieSS →ₗ[ℝ] E6 × (E6 →L[ℝ] E6), IsAlgebraMap S charted.base Γ' j' ∧
      (Function.Injective fun a => (j' a).1) ∧ Function.Surjective fun a => (j' a).1 := by
  obtain ⟨sF, sL⟩ := contDiffAt_coord
  have w : ∃ j' : lieSS →ₗ[ℝ] E6 × (E6 →L[ℝ] E6), IsAlgebraMap S charted.base Γ' j' ∧
      (∀ a : lieSS, blocks (j' a).1 = (((a : EndQQ).1 (1, 0)).2, ((a : EndQQ).2 (1, 0)).2)) ∧
      ∀ a : lieSS, j' a = 0 → (((a : EndQQ).1 (1, 0)).2, ((a : EndQQ).2 (1, 0)).2) = 0 ∧
        ∀ w : V3 × V3, (((a : EndQQ).1 (0, w.1)).2 - ((a : EndQQ).1 (1, 0)).1 • w.1,
          ((a : EndQQ).2 (0, w.2)).2 - ((a : EndQQ).2 (1, 0)).1 • w.2) = 0 := by
    refine charted.exists_coord_algebra hS G' (𝔸 := EndQQ) lieSS rep2 ?_ (K := V3 × V3) blocks
      (F := mvPt) (L := mvDiff) ?_ ?_ ?_ ?_ ?_ ?_ ?_
    · exact fun a ha => exists_exp ha
    · exact sF.1
    · exact fun w => (sL w).1
    · exact sF.2
    · exact fun w => (sL w).2
    · exact eventually_coord
    · exact fun a => (line_coord a).1
    · exact fun a => (line_coord a).2
  obtain ⟨j', h1, h2, -⟩ := w
  have val (v : V3 × V3) (h : lmulCC v ∈ lieSS) : blocks (j' ⟨lmulCC v, h⟩).1 = v := by
    have k1 : ((lmulCC v).1 (1, 0)).2 = v.1 := congrArg Prod.snd (lmul_apply_one (0, v.1))
    have k2 : ((lmulCC v).2 (1, 0)).2 = v.2 := congrArg Prod.snd (lmul_apply_one (0, v.2))
    rw [h2, k1, k2]
  refine ⟨j', h1, ?_, fun u => ⟨⟨lmulCC (blocks u), ⟨_, rfl⟩⟩, blocks.injective (val _ _)⟩⟩
  rintro ⟨_, v, rfl⟩ ⟨_, w, rfl⟩ h
  have h3 : v = w := by
    rw [← val v ⟨v, rfl⟩, ← val w ⟨w, rfl⟩]
    exact congrArg blocks h
  subst h3
  rfl

end QOU.Eightfold.ButruilleNK.SU2
