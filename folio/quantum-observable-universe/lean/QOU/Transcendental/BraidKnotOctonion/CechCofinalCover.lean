import QOU.Transcendental.BraidKnotOctonion.CechDominantCover
import Mathlib.Topology.AlexandrovDiscrete
import QOU.Core.Cech.CofinalCover

/-!
# A cofinal cover computes the colimit `Ȟ²`

Surface case of route R3 (C-5a), step S1. `KummerSurfaceData` asks for degree
maps on the colimit `Ȟ²` over **all** admissible covers. This file reduces that
colimit to the `H²` of a single cover when one admissible cover refines every
other, and shows that such a cover exists on every finite space: the cover by
minimal open neighbourhoods.

## Results, all sorry-free

* `CechGerbe.toCofinal`: for an admissible cover `𝒰₀` refining every admissible
  cover, the map `Ȟ² → H²(𝒰₀)` pulling a cocycle back to `𝒰₀`. It is well defined
  because two refinements give cohomologous pullbacks (G1b).
* `CechGerbe.cechH2EquivCofinal`: that map is a bijection `Ȟ² ≃ H²(𝒰₀)`, inverse to
  `H2.toCech`.
* `Cech.minimalCover`, `Cech.minimalCover_refines`: on an Alexandrov-discrete
  space (for example any finite space), the cover by the minimal open
  neighbourhoods `nhdsKer {x}` is an open cover refining every open cover.
* `Cech.cechH2EquivMinimal`: hence `Ȟ²(X, 𝒜) ≃ H²(minimal cover, 𝒜)` for every
  commutative presheaf `𝒜`, over the full open-cover colimit.

## Moved to Core

`toCofinal` and `cechH2EquivCofinal` hold for any category and now live in
`QOU.Core.Cech.CofinalCover` (same names; strangler bean `qou-tnz4`).

## What this does NOT do

It does not compute `H²` of any particular space. For a finite model of the
2-sphere, step S2 still has to show that `H²` of the minimal cover is `ℤ` (resp.
`ℤ/n`) and to build the degree maps. Comparing a finite model with the real
sphere (McCord) is not attempted. Bean `qou-skn4`.

-- Ref: [manuscript] lifting-and-descent, route R3, surface step S1
-/

universe w' w v u

namespace QOU.CentralExtension.Cech

open CategoryTheory TopologicalSpace CechGerbe

variable {X : Type} [TopologicalSpace X] [AlexandrovDiscrete X]

/-- The cover of `⊤ : Opens X` by minimal open neighbourhoods `nhdsKer {x}`. -/
def minimalCover (X : Type) [TopologicalSpace X] [AlexandrovDiscrete X] :
    Cover.{0} (⊤ : Opens X) where
  ι := X
  obj x := ⟨nhdsKer {x}, isOpen_nhdsKer⟩
  arr _ := homOfLE le_top

theorem minimalCover_isOpenCover : IsOpenCover (minimalCover X) := by
  intro y _
  exact Opens.mem_iSup.2 ⟨y, subset_nhdsKer (Set.mem_singleton y)⟩

/-- The minimal cover refines every open cover. -/
theorem minimalCover_refines (𝒱 : Cover.{0} (⊤ : Opens X)) (h𝒱 : IsOpenCover 𝒱) :
    Nonempty ((minimalCover X).Refines 𝒱) := by
  have hx : ∀ x : X, ∃ i, x ∈ 𝒱.obj i := fun x => Opens.mem_iSup.1 (h𝒱 (Set.mem_univ x))
  choose r hr using hx
  exact ⟨{ r := r
           f := fun x => homOfLE (nhdsKer_minimal (Set.singleton_subset_iff.2 (hr x))
             (𝒱.obj (r x)).isOpen)
           w := fun _ => Subsingleton.elim _ _ }⟩

/-- **`Ȟ²` of an Alexandrov-discrete space (e.g. a finite space) over all open
covers is `H²` of its minimal cover.** -/
noncomputable def cechH2EquivMinimal {𝒜 : (Opens X)ᵒᵖ ⥤ GrpCat.{w}}
    (hcomm : ∀ (T : (Opens X)ᵒᵖ) (x y : 𝒜.obj T), x * y = y * x) :
    CechH2 𝒜 (IsOpenCover (X := X)) ≃ H2 (minimalCover X).obj 𝒜 :=
  cechH2EquivCofinal hcomm (minimalCover X) minimalCover_isOpenCover minimalCover_refines

end QOU.CentralExtension.Cech
