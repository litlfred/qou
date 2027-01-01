/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.BraidKnotOctonion.CechSimplicialComparison.ReachSelfGtri
import QOU.Transcendental.BraidKnotOctonion.CechSubdivMesh.DistLtOfMemFam
import QOU.Transcendental.BraidKnotOctonion.CechSphereComparison
import QOU.Transcendental.BraidKnotOctonion.CechSphereComparison.SphereEquivMap
import Mathlib.GroupTheory.QuotientGroup.Basic
import QOU.Core.Cech.SimplicialCohomology

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Čech–Simplicial $\check{H}^2 \cong H^2_{\mathrm{simp}}$ Comparison on Linear Triangulations

Generalizes `TriSurface.toCech_bijective` (`BraidKnotOctonion.CechGenus4Good`) from the 19-vertex
genus-4 triangulation to **any** nonempty linearly triangulated space `S₀ : PL.GTri Ω`
(`Ω : Set (Fin m → ℝ)`) and any discrete commutative topological group `G` (`0 sorry`, `0` custom
axioms, `0` transcendental-boundary tokens):

1. **Automatic mesh bound & compactness (`gtriBound`, `gtri_bounded`):**
   - Every `S₀ : PL.GTri Ω` has `CompactSpace Ω` (via `S₀.T.H : PSpace S₀.T.F ≃ₜ Ω`) and an
     explicit finite edge-squared-length bound `gtriBound S₀` with `S₀.Bounded (gtriBound S₀)`.
2. **Star-cover colimit comparison (`toCech_bijective_gtri`):**
   - Longest-edge bisection (`PL.GTri.exists_fine`) + Lebesgue number lemma prove
     `hasGoodRefinement_gtri` for every open cover of `Ω`, whence
     `H2 S₀.T.fam (contPresheaf Ω G) → CechH2 (contPresheaf Ω G) (SupForm.IsOpenCover (X := Ω))` is
     bijective (`toCech_bijective_gtri`).
3. **Simplicial cochain complex & `cechH2EquivSimplicialH2`:**
   - Defines `IsSimplex F`, `Simp1 F`, `Simp2 F`, `Simp3 F`, differentials `simpD1` and `simpD2`
     with `simpD2_comp_simpD1 : (simpD2 F G).comp (simpD1 F G) = 1`, cocycles `SimplicialZ2 F G`,
     coboundaries `SimplicialB2 F G`, and quotient group `SimplicialH2 F G`.
   - Proves `starH2EquivSimplicialH2 : H2 T.fam (contPresheaf X G) ≃ SimplicialH2 T.F G` for any
     `T : PL.Tri X` (since nonempty star intersections match `IsSimplex T.F` and star overlaps are
     preconnected via `T.connFamily_fam`).
   - Composes both halves to obtain
     `cechH2EquivSimplicialH2 : CechH2 (contPresheaf Ω G) (SupForm.IsOpenCover (X := Ω)) ≃ SimplicialH2 S₀.T.F G`,
     together with trivial-class detection `cechH2EquivSimplicialH2_eq_one_iff` and coefficient
     naturality `cechH2EquivSimplicialH2_map`.

The combinatorial §1 (`IsSimplex`, `simpD1`, `simpD2`, `SimplicialZ2`, `SimplicialB2`,
`SimplicialH2`, `SimplicialH2.map`) is finite group theory and now lives in
`QOU.Core.Cech.SimplicialCohomology` (same names; strangler bean `qou-tnz4`).

of a linear triangulation, through the Lebesgue-number refinement).

-- Ref: [yekutieli2010] A. Yekutieli, Central Extensions of Gerbes, Adv. Math. 225 (2010), arXiv:0801.0083.
-- Ref: [leitner2026] lifting-and-descent, route R3, surface step S3 (bean qou-bvxd)

This file is split into a chain under `CechSimplicialComparison/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; the steps after it import it, so import the chain end for the whole file.
Names and namespaces are unchanged.

-/

set_option autoImplicit false
open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech
open CechGerbe

section TriComparison

variable {X : Type} [TopologicalSpace X] (T : PL.Tri X)
variable {G : Type} [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G] [DiscreteTopology G]

/-- Three open stars of `T` meet iff the three vertices form a 2-simplex of `T.F`. -/
theorem tri_star3_nonempty_iff (i j k : T.V) :
    ((T.fam i ⊓ T.fam j ⊓ T.fam k : Opens X) : Set X).Nonempty ↔ IsSimplex T.F {i, j, k} := by
  have heq : (T.fam i ⊓ T.fam j ⊓ T.fam k : Opens X) =
      PL.tr T.H (PL.star T.F i ⊓ PL.star T.F j ⊓ PL.star T.F k) := rfl
  rw [heq, PL.tr_nonempty, PL.star_inter3]
  exact PL.inter_nonempty_iff T.F (by simp)

/-- Four open stars of `T` meet iff the four vertices form a 3-simplex of `T.F`. -/
theorem tri_star4_nonempty_iff (i j k l : T.V) :
    ((T.fam i ⊓ T.fam j ⊓ T.fam k ⊓ T.fam l : Opens X) : Set X).Nonempty ↔
      IsSimplex T.F {i, j, k, l} := by
  have heq : (T.fam i ⊓ T.fam j ⊓ T.fam k ⊓ T.fam l : Opens X) =
      PL.tr T.H (PL.star T.F i ⊓ PL.star T.F j ⊓ PL.star T.F k ⊓ PL.star T.F l) := rfl
  rw [heq, PL.tr_nonempty, PL.star_inter4]
  exact PL.inter_nonempty_iff T.F (by simp)
end TriComparison
section GTriComparison
variable {m : ℕ} {Ω : Set (Fin m → ℝ)} (S₀ : PL.GTri Ω)

theorem gtri_bounded : S₀.Bounded (gtriBound S₀) := by
  intro f _ x _ y _
  exact Finset.single_le_sum (f := fun uv : S₀.T.V × S₀.T.V => PL.e2 (S₀.P uv.1 - S₀.P uv.2))
    (fun uv _ => PL.e2_nonneg _) (Finset.mem_univ (x, y))
end GTriComparison
end CentralExtension.Cech
