/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.LocalCocycleTransport

set_option autoImplicit false

/-!
# The covering space of a cocycle on an open cover

Let `X` be a space with an open cover `U i` and let `t i j : U i ∩ U j → G` be locally constant functions to a
group with `t i j * t j k = t i k`.  The products `U i × G`, glued by right multiplication with the functions
`t i j`, form a bundle with a discrete fibre, that is a covering space of `X`.  This file constructs it
(`CoverCocycle.core`), gives its points in the charts (`CoverCocycle.pt`) and its left multiplication by
`G` (`CoverCocycle.mulLeft`).  Nothing is assumed about `X`.
-/

namespace MathlibExt

open Topology Set unitInterval Bundle

/-- A locally constant cocycle on an open cover. -/
structure CoverCocycle (ι X G : Type*) [TopologicalSpace X] [Group G] where
  U : ι → Set X
  isOpen_U : ∀ i, IsOpen (U i)
  idx : X → ι
  mem_idx : ∀ x, x ∈ U (idx x)
  t : ι → ι → X → G
  t_self : ∀ i, ∀ x ∈ U i, t i i x = 1
  t_mul : ∀ i j k, ∀ x ∈ U i, x ∈ U j → x ∈ U k → t i j x * t j k x = t i k x
  t_const : ∀ i j, ∀ x ∈ U i, x ∈ U j → ∀ᶠ y in 𝓝 x, t i j y = t i j x

namespace CoverCocycle

variable {ι X G : Type*} [TopologicalSpace X] [Group G] (C : CoverCocycle ι X G)

/-- The bundle with discrete fibre of a cocycle. -/
noncomputable def core : FiberBundleCore ι X (Disc G) where
  baseSet := C.U
  isOpen_baseSet := C.isOpen_U
  indexAt := C.idx
  mem_baseSet_at := C.mem_idx
  coordChange i j y g := Disc.of (g.val * C.t i j y)
  coordChange_self i y hy g := by simp [C.t_self i y hy]
  continuousOn_coordChange i j := by
    rintro ⟨x, g⟩ ⟨hx, -⟩
    have h : (fun p : X × Disc G => Disc.of (p.2.val * C.t i j p.1)) =ᶠ[𝓝 (x, g)]
        fun _ => Disc.of (g.val * C.t i j x) := by
      have h1 := (C.t_const i j x hx.1 hx.2).prod_inl_nhds g
      have h2 : ∀ᶠ p : X × Disc G in 𝓝 (x, g), p.2 ∈ ({g} : Set (Disc G)) :=
        ((isOpen_discrete _).preimage continuous_snd).mem_nhds rfl
      filter_upwards [h1, h2] with p e1 e2
      rw [e1, show p.2 = g from e2]
    exact (continuousAt_const.congr h.symm).continuousWithinAt
  coordChange_comp i j k y hy g := by
    simp only [Disc.val_of, mul_assoc, C.t_mul i j k y hy.1.1 hy.1.2 hy.2]

/-- The point over `y` with coordinate `g` in the chart `i`. -/
def pt (i : ι) (y : X) (g : G) : C.core.TotalSpace := ⟨y, (Disc.of (g * C.t i (C.idx y) y) : Disc G)⟩

/-- The coordinate in the chart `i`. -/
def fib (i : ι) (p : C.core.TotalSpace) : G := Disc.val (G := G) p.2 * C.t (C.idx p.1) i p.1

/-- The bundle of a cocycle is a covering space, because its fibre is discrete. -/
theorem isCoveringMap : IsCoveringMap (TotalSpace.proj : C.core.TotalSpace → X) :=
  FiberBundle.isCoveringMap

/-- The point with the coordinate `g` in the chart `i` has the coordinate `g`. -/
theorem fib_pt {i : ι} {y : X} (hy : y ∈ C.U i) (g : G) : C.fib i (C.pt i y g) = g := by
  show g * C.t i (C.idx y) y * C.t (C.idx y) i y = g
  rw [mul_assoc, C.t_mul _ _ _ _ hy (C.mem_idx y) hy, C.t_self _ _ hy, mul_one]

/-- Change of chart: the coordinate is multiplied on the right by the transition function. -/
theorem pt_eq {i j : ι} {y : X} (hi : y ∈ C.U i) (hj : y ∈ C.U j) (g : G) :
    C.pt i y g = C.pt j y (g * C.t i j y) := by
  unfold pt; rw [mul_assoc, C.t_mul _ _ _ _ hi hj (C.mem_idx y)]

/-- Left multiplication on the fibres. -/
def mulLeft (a : G) (p : C.core.TotalSpace) : C.core.TotalSpace :=
  ⟨p.1, (Disc.of (a * Disc.val (G := G) p.2) : Disc G)⟩

/-- Left multiplication in a chart. -/
theorem mulLeft_pt (a : G) (i : ι) (y : X) (g : G) : C.mulLeft a (C.pt i y g) = C.pt i y (a * g) := by
  unfold mulLeft pt; simp only [Disc.val_of, mul_assoc]

end CoverCocycle
end MathlibExt
