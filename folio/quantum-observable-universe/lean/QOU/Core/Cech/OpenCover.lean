import Mathlib.Topology.Sets.Opens
import MathlibExt.CechColimitConverse

/-!
# Open covers of a space, and their pairwise intersections

`IsOpenCover X 𝒰` says a cover of `⊤ : Opens X` has members covering every point; the
common refinement `Cover.inter 𝒱 𝒲 = {Vᵢ ∩ Wⱼ}` of two such covers is again one, and
refines both, so open covers are directed under refinement (`isCoverDirected_open`).
Pure order theory on `Opens X`: no limit, no norm, no continuous map.

Extracted from `QOU.Transcendental.MathlibExt.CechChernClassH2` by the per-theorem
transcendental strangler (owner 2026-12-04, issue #11909). Names and namespace
(`CentralExtension.Cech`) are unchanged.

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace CentralExtension.CechGerbe

namespace CentralExtension

namespace Cech

section OpenCover

variable {X : Type} [TopologicalSpace X]

variable (X) in
/-- A cover of `X` by opens: a `Cover` of `⊤ : Opens X` whose members cover
every point. -/
def IsOpenCover (𝒰 : Cover.{0} (⊤ : Opens X)) : Prop :=
  ∀ x : X, ∃ i, x ∈ 𝒰.obj i

/-- The common refinement `{Vᵢ ∩ Wⱼ}` of two families of opens of `X`. -/
def Cover.inter (𝒱 𝒲 : Cover.{0} (⊤ : Opens X)) : Cover.{0} (⊤ : Opens X) where
  ι := 𝒱.ι × 𝒲.ι
  obj p := 𝒱.obj p.1 ⊓ 𝒲.obj p.2
  arr _ := homOfLE le_top

/-- `{Vᵢ ∩ Wⱼ}` refines `𝒱`. -/
def Cover.interLeft (𝒱 𝒲 : Cover.{0} (⊤ : Opens X)) : (Cover.inter 𝒱 𝒲).Refines 𝒱 where
  r := Prod.fst
  f _ := homOfLE inf_le_left
  w _ := Subsingleton.elim _ _

/-- `{Vᵢ ∩ Wⱼ}` refines `𝒲`. -/
def Cover.interRight (𝒱 𝒲 : Cover.{0} (⊤ : Opens X)) : (Cover.inter 𝒱 𝒲).Refines 𝒲 where
  r := Prod.snd
  f _ := homOfLE inf_le_right
  w _ := Subsingleton.elim _ _

theorem isOpenCover_inter {𝒱 𝒲 : Cover.{0} (⊤ : Opens X)} (h𝒱 : IsOpenCover X 𝒱)
    (h𝒲 : IsOpenCover X 𝒲) : IsOpenCover X (Cover.inter 𝒱 𝒲) := fun x => by
  obtain ⟨i, hi⟩ := h𝒱 x
  obtain ⟨j, hj⟩ := h𝒲 x
  exact ⟨(i, j), ⟨hi, hj⟩⟩

/-- **Open covers are directed** under refinement, by pairwise intersection. -/
theorem isCoverDirected_open : IsCoverDirected (IsOpenCover X) :=
  fun 𝒱 𝒲 h𝒱 h𝒲 => ⟨Cover.inter 𝒱 𝒲, isOpenCover_inter h𝒱 h𝒲,
    ⟨Cover.interLeft 𝒱 𝒲⟩, ⟨Cover.interRight 𝒱 𝒲⟩⟩

end OpenCover

end Cech

end CentralExtension
