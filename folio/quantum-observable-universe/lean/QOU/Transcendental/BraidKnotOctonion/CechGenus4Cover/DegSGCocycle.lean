import QOU.Transcendental.BraidKnotOctonion.CechGenus4Cover.DegSRel
import QOU.Transcendental.BraidKnotOctonion.CechGenus4Cover.DegH2Injective
import QOU.Transcendental.BraidKnotOctonion.CechGenus4Space
import QOU.Core.Cech.Genus4DegreeLinear

/-!
# `CechGenus4Cover`, step 7 of 9: `degS_gCocycle`

Split from `QOU.Transcendental.BraidKnotOctonion.CechGenus4Cover` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 degS_gCocycle
-/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech.TriSurface
open CechGerbe
open NerveNormalize (IsCocycle V2 V1 w1 w2)
local notation "NC" => NerveNormalize.cob
variable {nV nE nF : ℕ} (S : TriSurface nV nE nF)
/-! ### The degree of a cochain on the star cover -/

variable {G : Type} [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G]
  [DiscreteTopology G] [NeZero nF] [S.Valid]

/-- The cocycle realising degree `g`. -/
noncomputable def gCocycle (g : G) : TwoCocycle S.openStar (contPresheaf S.Surf G) :=
  ofNval (fun i j k => Additive.toMul (S.Vg (Additive.ofMul g) i j k)) fun i j k l hne => by
    have e := Vg_cocycle (Additive.ofMul g) i j k l ((S.star4_nonempty_iff i j k l).mp hne)
    apply Additive.ofMul.injective
    simpa only [ofMul_mul, ofMul_toMul] using e



omit [DiscreteTopology G] in
theorem degS_gCocycle (g : G) : S.degS (S.gCocycle g).toTwoCochain = g := by
  unfold degS
  rw [deg_congr (V' := S.Vg (Additive.ofMul g)) fun a b c hq => by
    simp only [vals, gCocycle]
    rw [nval_ofNval _ _ a b c ((S.star3_nonempty_iff a b c).mpr hq), ofMul_toMul]]
  rw [deg_Vg, toMul_ofMul]

end CentralExtension.Cech.TriSurface
