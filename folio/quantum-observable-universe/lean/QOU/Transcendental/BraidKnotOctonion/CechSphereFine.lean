import QOU.Transcendental.BraidKnotOctonion.CechSphereFine.CoversCore
import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes
import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes.HemiCoreBijective

/-!
# Fine box covers of `S²` reached from the hemispheres by splits

Steps P3c–P3d of the C2 comparison (route R3, surface case).

A **box family** lists, for each index, a box `a < u₀ < b`, `c < u₁ < d` inside a
core box of some hemisphere. A family is **reached** if pulling `H²` back from
the hemisphere cover to it is a bijection. The core boxes are reached
(`hemi_core_bijective`). Cutting one box at the middle of a side, with the two
halves overlapping in the middle half, is a split in the sense of
`split_pull_bijective`, so it keeps the family reached and covering. Halving
every box repeatedly gives, for each `η > 0`, a reached covering box family
whose boxes have both sides at most `η`.

## Results, all sorry-free

* `H2.pull_pull'`: pulling twice is pulling along the composite.
* `BoxData`, `BoxData.fam`, `Reach`, `Covers`.
* `reach_split`: a split keeps a family reached.
* `BoxData.split0`, `BoxData.split1`: halving one box in `u₀` or `u₁`.
* `exists_fine`: reached covering box families with all sides `≤ η`.

## What this does NOT do

It does not bound the diameter of a small box or apply the Lebesgue number
lemma; that is step P4 in `CechSphereGood`, which gives the instance
`HemiComputesCech`.

-- Ref: [manuscript] lifting-and-descent, route R3, surface step C2

This file is split into a chain under `CechSphereFine/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; the steps after it import it, so import the chain end for the whole file.
Names and namespaces are unchanged.

-/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech
open CechGerbe

section PullPull
variable {X : Type} [TopologicalSpace X] {G : Type} [TopologicalSpace G] [Group G]
  [IsTopologicalGroup G]

theorem H2.pull_pull' {ι κ μ : Type} {U : ι → Opens X} {V : κ → Opens X} {W : μ → Opens X}
    (r : κ → ι) (f : ∀ j, V j ⟶ U (r j)) (r' : μ → κ) (f' : ∀ m, W m ⟶ V (r' m))
    (z : H2 U (contPresheaf X G)) :
    H2.pull r' f' (H2.pull r f z) = H2.pull (r ∘ r') (fun m => f' m ≫ f (r' m)) z := by
  induction z using Quot.ind with
  | mk c => rfl
end PullPull
end CentralExtension.Cech
