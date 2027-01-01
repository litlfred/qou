/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.OS.Syntax
import MathlibExt.PresentedMonoidal.BaseChange
import MathlibExt.PresentedMonoidal.Functor

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Oriented ribbon diagrams modulo the moves of Figure 1, and the four generators

* `Dgm z t δ`: strings of cups, caps and crossings for all orientations (diagrams in general
  position), modulo the interchange law (planar isotopy through heights) and the relations (R0),
  (FRI), (RII), (RIII), (S), (T), (D) of Brundan's Figure 1. This is `OS(z, t)`.
* `Four z t δ`: the presentation of Theorem 1.1 with the generators `S`, `T`, `C`, `D` and the
  relations (1)–(5).

In both, `δ` stands for `(t - t⁻¹) / z`. Layers are listed from bottom to top.

-- Ref: [brundan2017] Brundan, Representations of the oriented skein category, Figure 1, Theorem 1.1
-/

set_option autoImplicit false

namespace QOU.OrientedSkein.Diagram

open MathlibExt.PresentedMonoidal QOU.OrientedSkein

noncomputable section

/-- The elementary diagrams, with `true` for `↑` and `false` for `↓`. -/
inductive DGen
  /-- The crossing `a b ⟶ b a`; the strand from the lower left to the upper right is on top when
  `o = true`. -/
  | X (o a b : Bool)
  /-- The cup `𝟙 ⟶ a a*`. -/
  | cup (a : Bool)
  /-- The cap `a a* ⟶ 𝟙`. -/
  | cap (a : Bool)

/-- The elementary diagrams with their boundaries. -/
def dsig : Signature Bool where
  Gen := DGen
  src
    | .X _ a b => [a, b]
    | .cup _ => []
    | .cap a => [a, !a]
  tgt
    | .X _ a b => [b, a]
    | .cup a => [a, !a]
    | .cap _ => []

/-- The generators `S`, `T`, `C`, `D` with their boundaries. -/
def bsig : Signature Bool where
  Gen := OS.Gen
  src := OS.Gen.src
  tgt := OS.Gen.tgt

variable {R : Type*} [CommRing R]

/-- A string of elementary diagrams. -/
abbrev dp (π : List (Step dsig)) : PA R dsig := pth π

/-- A string of the generators `S`, `T`, `C`, `D`. -/
abbrev bp (π : List (Step bsig)) : PA R bsig := pth π

/-- The relations of Figure 1. -/
inductive DRel
  /-- (R0), a zigzag to the right. -/
  | zig (a : Bool)
  /-- (R0), a zigzag to the left. -/
  | zig' (a : Bool)
  /-- (R0), a strand slides across a cap, for all orientations. -/
  | slide (o a c : Bool)
  /-- (RII), two upward strands. -/
  | r2 (o : Bool)
  /-- (RII), a downward and an upward strand. -/
  | r2F
  /-- (RII), an upward and a downward strand. -/
  | r2E
  /-- (RIII). -/
  | r3
  /-- (FRI). -/
  | fr1
  /-- (S), the Conway skein relation. -/
  | skein
  /-- (T), the twist relation. -/
  | twist
  /-- (D), the dimension relation. -/
  | dim

namespace DRel

/-- The lower boundary. -/
def src : DRel → List Bool
  | zig a => [a]
  | zig' a => [a]
  | slide _ a c => [a, c, !a]
  | r2 _ => [true, true]
  | r2F => [false, true]
  | r2E => [true, false]
  | r3 => [true, true, true]
  | fr1 => [true]
  | skein => [true, true]
  | twist => [true]
  | dim => []

/-- The upper boundary. -/
def tgt : DRel → List Bool
  | slide _ _ c => [c]
  | ρ => ρ.src

/-- The curl to the right. -/
def curl : List (Step dsig) :=
  [⟨[true], .cup true, []⟩, ⟨[], .X true true true, [false]⟩, ⟨[true], .cap true, []⟩]

/-- The left-hand side. -/
def lhs : DRel → PA R dsig
  | zig a => dp [⟨[a], .cup (!a), []⟩, ⟨[], .cap a, [a]⟩]
  | zig' a => dp [⟨[], .cup a, [a]⟩, ⟨[a], .cap (!a), []⟩]
  | slide o a c => dp [⟨[], .X o a c, [!a]⟩, ⟨[c], .cap a, []⟩]
  | r2 o => dp [⟨[], .X o true true, []⟩, ⟨[], .X (!o) true true, []⟩]
  | r2F => dp [⟨[], .X true false true, []⟩, ⟨[], .X false true false, []⟩]
  | r2E => dp [⟨[], .X false true false, []⟩, ⟨[], .X true false true, []⟩]
  | r3 => dp [⟨[], .X true true true, [true]⟩, ⟨[true], .X true true true, []⟩,
      ⟨[], .X true true true, [true]⟩]
  | fr1 => dp [⟨[], .cup false, [true]⟩, ⟨[false], .X true true true, []⟩, ⟨[], .cap false, [true]⟩]
  | skein => dp [⟨[], .X true true true, []⟩] - dp [⟨[], .X false true true, []⟩]
  | twist => dp curl
  | dim => dp [⟨[], .cup true, []⟩, ⟨[], .cap true, []⟩]

variable (z t δ : R)

/-- The right-hand side. -/
def rhs : DRel → PA R dsig
  | slide o a c => dp [⟨[a], .X (!o) c (!a), []⟩, ⟨[], .cap a, [c]⟩]
  | r3 => dp [⟨[true], .X true true true, []⟩, ⟨[], .X true true true, [true]⟩,
      ⟨[true], .X true true true, []⟩]
  | fr1 => dp curl
  | skein => z • dp []
  | twist => t • dp []
  | dim => δ • dp []
  | _ => dp []

theorem lhs_mem (ρ : DRel) : (ρ.lhs : PA R dsig) ∈ supp R dsig ρ.src ρ.tgt := by
  cases ρ with
  | skein =>
    exact Submodule.sub_mem _ (pth_mem_supp (by simp [Step.src, Step.tgt, src, tgt, dsig]))
      (pth_mem_supp (by simp [Step.src, Step.tgt, src, tgt, dsig]))
  | _ => exact pth_mem_supp (by simp [curl, Step.src, Step.tgt, src, tgt, dsig])

theorem rhs_mem (ρ : DRel) : ρ.rhs z t δ ∈ supp R dsig ρ.src ρ.tgt := by
  cases ρ with
  | skein | twist | dim =>
    exact Submodule.smul_mem _ _ (pth_mem_supp (by simp [src, tgt]))
  | _ => exact pth_mem_supp (by simp [curl, Step.src, Step.tgt, src, tgt, dsig])

end DRel

/-- The relations of Figure 1 with the parameters `z`, `t` and `δ = (t - t⁻¹) / z`. -/
def drels (z t δ : R) : Relations R dsig where
  Rel := DRel
  src := DRel.src
  tgt := DRel.tgt
  lhs := DRel.lhs
  rhs := DRel.rhs z t δ
  lhs_mem := DRel.lhs_mem
  rhs_mem := DRel.rhs_mem z t δ

/-- **The oriented skein category** `OS(z, t)`: diagrams modulo the moves of Figure 1. -/
abbrev Dgm (z t δ : R) := PCat (drels z t δ)

/-- The relations of Theorem 1.1. -/
inductive BRel
  /-- (1) -/
  | quad
  /-- (2) -/
  | braid
  /-- (3), first zigzag. -/
  | zigE
  /-- (3), second zigzag. -/
  | zigF
  /-- (4), one side of the inverse. -/
  | TS
  /-- (4), the other side of the inverse. -/
  | ST
  /-- (5) -/
  | dim

namespace BRel

/-- The source. -/
def src : BRel → List Bool
  | quad => [true, true]
  | braid => [true, true, true]
  | zigE => [true]
  | zigF => [false]
  | TS => [false, true]
  | ST => [true, false]
  | dim => []

/-- `(1_F ⊗ 1_E ⊗ D) ∘ (1_F ⊗ S ⊗ 1_F) ∘ (C ⊗ 1_E ⊗ 1_F)` -/
def side : List (Step bsig) :=
  [⟨[], .C, [true, false]⟩, ⟨[false], .S, [false]⟩, ⟨[false, true], .D, []⟩]

variable (z t δ : R)

/-- The left-hand side. -/
def lhs : BRel → PA R bsig
  | quad => bp [⟨[], .S, []⟩, ⟨[], .S, []⟩]
  | braid => bp [⟨[], .S, [true]⟩, ⟨[true], .S, []⟩, ⟨[], .S, [true]⟩]
  | zigE => bp [⟨[true], .C, []⟩, ⟨[], .D, [true]⟩]
  | zigF => bp [⟨[], .C, [false]⟩, ⟨[false], .D, []⟩]
  | TS => bp (⟨[], .T, []⟩ :: side)
  | ST => bp (side ++ [⟨[], .T, []⟩])
  | dim => t • bp [⟨[], .C, []⟩, ⟨[], .T, []⟩, ⟨[], .D, []⟩]

/-- The right-hand side. -/
def rhs : BRel → PA R bsig
  | quad => z • bp [⟨[], .S, []⟩] + bp []
  | braid => bp [⟨[true], .S, []⟩, ⟨[], .S, [true]⟩, ⟨[true], .S, []⟩]
  | dim => δ • bp []
  | _ => bp []

theorem lhs_mem (ρ : BRel) : ρ.lhs t ∈ supp R bsig ρ.src ρ.src := by
  cases ρ with
  | dim => exact Submodule.smul_mem _ _ (pth_mem_supp
      (by simp [Step.src, Step.tgt, src, bsig, OS.Gen.src, OS.Gen.tgt]))
  | _ => exact pth_mem_supp (by simp [side, Step.src, Step.tgt, src, bsig, OS.Gen.src, OS.Gen.tgt])

theorem rhs_mem (ρ : BRel) : ρ.rhs z δ ∈ supp R bsig ρ.src ρ.src := by
  cases ρ with
  | dim => exact Submodule.smul_mem _ _ (pth_mem_supp rfl)
  | quad => exact Submodule.add_mem _ (Submodule.smul_mem _ _ (pth_mem_supp
      (by simp [Step.src, Step.tgt, src, bsig, OS.Gen.src, OS.Gen.tgt]))) (pth_mem_supp rfl)
  | _ => exact pth_mem_supp (by simp [Step.src, Step.tgt, src, bsig, OS.Gen.src, OS.Gen.tgt])

end BRel

/-- The relations (1)–(5) with the parameters `z`, `t` and `δ = (t - t⁻¹) / z`. -/
def brels (z t δ : R) : Relations R bsig where
  Rel := BRel
  src := BRel.src
  tgt := BRel.src
  lhs := BRel.lhs t
  rhs := BRel.rhs z δ
  lhs_mem := BRel.lhs_mem t
  rhs_mem := BRel.rhs_mem z δ

/-- **The presented category** of Theorem 1.1. -/
abbrev Four (z t δ : R) := PCat (brels z t δ)

end

end QOU.OrientedSkein.Diagram
