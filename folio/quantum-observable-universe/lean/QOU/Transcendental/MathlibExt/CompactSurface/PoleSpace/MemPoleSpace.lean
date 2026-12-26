import QOU.Transcendental.MathlibExt.CompactSurface.PoleSpace.ValConst

/-!
# Functions with a bounded pole at one point: `mem_poleSpace`

One step towards `exists_clear`; see `PoleSpace.lean`.

Archimedean step: T3 mem_poleSpace
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology RiemannRoch Polynomial
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

/-- Functions whose only pole is at `P`, of order at most `m`. -/
def poleSpace (P : X) (m : ℕ) : Submodule ℂ (Mero X) where
  carrier := {F | (∀ x, x ≠ P → Near (ord x) 0 F) ∧ Near (ord P) (-(m : ℤ)) F}
  zero_mem' := ⟨fun _ _ => .inl rfl, .inl rfl⟩
  add_mem' := fun h h' => ⟨fun x hx => Near.add (val x) (h.1 x hx) (h'.1 x hx),
    Near.add (val P) h.2 h'.2⟩
  smul_mem' := fun c F h => by
    rw [Algebra.smul_def]
    exact ⟨fun x hx => Near.mul_left (val x) (Near.const (val x) (val_const x) c) (h.1 x hx),
      Near.mul_left (val P) (Near.const (val P) (val_const P) c) h.2⟩

theorem mem_poleSpace {P : X} {m : ℕ} {F : Mero X} :
    F ∈ poleSpace P m ↔ (∀ x, x ≠ P → Near (ord x) 0 F) ∧ Near (ord P) (-(m : ℤ)) F := Iff.rfl

end CompactSurface
