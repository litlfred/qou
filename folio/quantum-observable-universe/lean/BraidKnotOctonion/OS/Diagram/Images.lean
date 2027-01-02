/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.OS.Diagram.Presentation
import BraidKnotOctonion.OS.Ribbon

/-!
# The elementary diagrams in terms of `S`, `T`, `C`, `D`

`img z t g` writes each crossing, cup and cap through the four generators, in the strings of
`OS.Syntax`; `toFour` carries strings to the presentation `Four`. When `z = q - q⁻¹` a relation of
`OSCat q q⁻¹ t δ` is a consequence of the relations (1)–(5).

-- Ref: [brundan2017] Brundan, Representations of the oriented skein category, Theorem 1.1
-/

set_option autoImplicit false

namespace QOU.OrientedSkein.Diagram

open MathlibExt.PresentedMonoidal QOU.OrientedSkein

noncomputable section

variable {R : Type*} [CommRing R]

/-- A layer of `OS.Syntax` as a layer of the presentation. -/
def stepMap (s : OS.Step) : Step bsig := ⟨s.l, s.g, s.r⟩

variable (R) in
/-- Strings of `OS.Syntax` as strings of the presentation. -/
def toFour : OS.PA R →ₐ[R] PA R bsig := MonoidAlgebra.mapDomainAlgHom R R (FreeMonoid.map stepMap)

theorem toFour_single (m : FreeMonoid OS.Step) (r : R) :
    toFour R (MonoidAlgebra.single m r : OS.PA R) =
      MonoidAlgebra.single (FreeMonoid.ofList (m.toList.map stepMap)) r := MonoidAlgebra.mapDomain_single

theorem toFour_pth (π : List OS.Step) : toFour R (OS.pth π) = bp (π.map stepMap) :=
  toFour_single _ 1

theorem toFour_whiskA (a b : List Bool) (f : OS.PA R) :
    toFour R (OS.whiskA a b f) = whiskA a b (toFour R f) := by
  induction f using MonoidAlgebra.induction_linear with
  | zero => simp
  | add f g hf hg => rw [map_add, map_add, map_add, map_add, hf, hg]
  | single m r =>
    rw [OS.whiskA_single, toFour_single, toFour_single, whiskA_single]
    congr 1
    change FreeMonoid.ofList ((m.toList.map _).map _) = FreeMonoid.ofList ((m.toList.map _).map _)
    rw [List.map_map, List.map_map]; rfl

theorem valid_map {x y : List Bool} : ∀ {π : List OS.Step}, OS.Valid x π y →
    Valid x (π.map stepMap) y
  | [], h => h
  | _ :: _, h => ⟨h.1, valid_map h.2⟩

theorem toFour_mem {x y : List Bool} {f : OS.PA R} (hf : f ∈ OS.supp R x y) :
    toFour R f ∈ supp R bsig x y := by
  refine OS.supp_induction (P := fun f => toFour R f ∈ supp R bsig x y) (by simp)
    (fun f g hf hg => ?_) (fun c f hf => ?_) (fun π hπ => ?_) hf
  · beta_reduce at *; rw [map_add]; exact add_mem hf hg
  · beta_reduce at *; rw [map_smul]; exact Submodule.smul_mem _ c hf
  · beta_reduce; rw [toFour_pth]; exact pth_mem_supp (valid_map hπ)

/-- Relations of `OSCat q q⁻¹ t δ` are consequences of (1)–(5) for `z = q - q⁻¹`. -/
theorem toFour_rels {q qi t δ : R} (hq : q * qi = 1) {x y : List Bool} {f : OS.PA R}
    (hf : f ∈ OS.rels q qi t δ x y) : toFour R f ∈ rels (brels (q - qi) t δ) x y := by
  have key : ∀ ρ : OS.Rel, ∃ ρ' : Relator (brels (q - qi) t δ), ρ.src = ρ'.src ∧ ρ.tgt = ρ'.tgt ∧
      toFour R (ρ.rel q qi t δ) = ρ'.rel := by
    intro ρ
    cases ρ with
    | ichg g g' m =>
      refine ⟨.ichg (σ := bsig) g g' m, rfl, rfl, ?_⟩
      rw [OS.Rel.rel, map_sub]
      exact congrArg₂ _ (toFour_pth _) (toFour_pth _)
    | quad =>
      refine ⟨.given BRel.quad, rfl, rfl, ?_⟩
      rw [OS.Rel.rel, map_sub]
      refine congrArg₂ _ (toFour_pth _) ?_
      rw [OS.Rel.rhs, map_add, map_smul, map_smul, toFour_pth, toFour_pth, hq, one_smul]; rfl
    | dim =>
      refine ⟨.given BRel.dim, rfl, rfl, ?_⟩
      rw [OS.Rel.rel, map_sub, OS.Rel.lhs, OS.Rel.rhs, map_smul, map_smul, toFour_pth, toFour_pth]
      rfl
    | braid => exact ⟨.given BRel.braid, rfl, rfl, by
        rw [OS.Rel.rel, map_sub]; exact congrArg₂ _ (toFour_pth _) (toFour_pth _)⟩
    | zigE => exact ⟨.given BRel.zigE, rfl, rfl, by
        rw [OS.Rel.rel, map_sub]; exact congrArg₂ _ (toFour_pth _) (toFour_pth _)⟩
    | zigF => exact ⟨.given BRel.zigF, rfl, rfl, by
        rw [OS.Rel.rel, map_sub]; exact congrArg₂ _ (toFour_pth _) (toFour_pth _)⟩
    | TS => exact ⟨.given BRel.TS, rfl, rfl, by
        rw [OS.Rel.rel, map_sub]; exact congrArg₂ _ (toFour_pth _) (toFour_pth _)⟩
    | ST => exact ⟨.given BRel.ST, rfl, rfl, by
        rw [OS.Rel.rel, map_sub]; exact congrArg₂ _ (toFour_pth _) (toFour_pth _)⟩
  induction hf using Submodule.span_induction with
  | mem f hf =>
    obtain ⟨ρ, a, b, π, π', h1, h2, rfl⟩ := hf
    obtain ⟨ρ', e1, e2, e3⟩ := key ρ
    rw [map_mul, map_mul, toFour_whiskA, e3, toFour_pth, toFour_pth]
    exact Submodule.subset_span ⟨ρ', a, b, _, _, e1 ▸ valid_map h1, e2 ▸ valid_map h2, rfl⟩
  | zero => rw [map_zero]; exact zero_mem _
  | add f g _ _ hf hg => rw [map_add]; exact add_mem hf hg
  | smul c f _ hf => rw [map_smul]; exact Submodule.smul_mem _ c hf

/-- The sideways crossing, rotated once more. -/
def side2 : List OS.Step :=
  [⟨[], .C, [false, false]⟩, ⟨[false], .C, [true, false, false]⟩,
    ⟨[false, false], .S, [false, false]⟩,
    ⟨[false, false, true], .D, [false]⟩, ⟨[false, false], .D, []⟩]

variable (z t : R)

/-- The elementary diagrams through `S`, `T`, `C`, `D`. -/
def img : DGen → OS.PA R
  | .X true true true => OS.pth [⟨[], .S, []⟩]
  | .X false true true => OS.pth [⟨[], .S, []⟩] - z • OS.pth []
  | .X true false true => OS.pth [⟨[], .T, []⟩]
  | .X false false true => OS.pth [⟨[], .T, []⟩] +
      (z * t ^ 2) • OS.pth [⟨[], .T, []⟩, ⟨[], .D, []⟩, ⟨[], .C, []⟩, ⟨[], .T, []⟩]
  | .X false true false => OS.pth OS.sidewaysPath
  | .X true true false => OS.pth OS.sidewaysPath - z • OS.pth [⟨[], .D, []⟩, ⟨[], .C, []⟩]
  | .X true false false => OS.pth side2
  | .X false false false => OS.pth side2 - z • OS.pth []
  | .cup true => t • OS.pth [⟨[], .C, []⟩, ⟨[], .T, []⟩]
  | .cup false => OS.pth [⟨[], .C, []⟩]
  | .cap true => OS.pth [⟨[], .D, []⟩]
  | .cap false => t • OS.pth [⟨[], .T, []⟩, ⟨[], .D, []⟩]

/-- A string with checked boundaries. -/
macro "str_mem" : tactic =>
  `(tactic| exact OS.pth_mem_supp (by
      simp [side2, OS.sidewaysPath, OS.Step.src, OS.Step.tgt, dsig, OS.Gen.src, OS.Gen.tgt]))

theorem img_mem (g : DGen) : img z t g ∈ OS.supp R (dsig.src g) (dsig.tgt g) := by
  match g with
  | .X true true true | .X true false true | .X false true false | .X true false false
  | .cup false | .cap true => str_mem
  | .cup true | .cap false => exact Submodule.smul_mem _ _ (by str_mem)
  | .X false true true | .X true true false | .X false false false =>
    exact Submodule.sub_mem _ (by str_mem) (Submodule.smul_mem _ _ (by str_mem))
  | .X false false true =>
    exact Submodule.add_mem _ (by str_mem) (Submodule.smul_mem _ _ (by str_mem))

/-- The assignment from diagrams to the presentation. -/
def fromDgm : Assignment R dsig bsig where
  im g := toFour R (img z t g)
  mem g := toFour_mem (img_mem z t g)

end

end QOU.OrientedSkein.Diagram
