import Mathlib.Topology.FiberBundle.Basic
import Mathlib.Topology.Covering
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Tactic.Group
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup

/-!
# Transport of a local cocycle along continuous paths

Let `X` be a topological space and `G` a group.  A **local cocycle** assigns to every point `x`
an open neighbourhood `U x` and to every pair of points an element `P x y : G`, such that
`P x y * P y z = P x z` whenever `y, z ∈ U x`.  (This is what the parallel transport of a flat
connection gives on small convex balls; see `KZHolonomy.flat_transport_eq`.)

We extend `P` to **every continuous path** and prove that the result depends only on the
homotopy class rel endpoints and is multiplicative under concatenation.

## Method

The cocycle is turned into a fibre bundle with discrete fibre `G` (a `FiberBundleCore` whose
transition maps are `g ↦ g · P i y · (P j y)⁻¹`; these are constant on each overlap, which is
the only use of the cocycle identity).  A bundle with discrete fibre is a covering map
(`FiberBundle.isCoveringMap`), so Mathlib's path lifting and its monodromy theorem
(`IsCoveringMap.liftPath_apply_one_eq_of_homotopicRel`) do the topology.  The transport of a
path is the fibre coordinate of the endpoint of its lift starting at `1`.

## Results

* `LocalCocycle.transport_of_subset`: a path inside `U x` from `x` to `y` has transport `P x y`.
* `LocalCocycle.transport_trans`: `transport (γ.trans δ) = transport γ * transport δ`.
* `LocalCocycle.transport_eq_of_homotopic`: homotopic paths have equal transport.

Everything here is general topology; nothing about `ℂ`, connections or braids is used.

Archimedean step: T3 `val_of`. The remaining 22 statement(s) of this file are one per module in the `LocalCocycleTransport/` chain; import `QOU.Transcendental.MathlibExt.LocalCocycleTransport.GaugeLocal` for all of them.

-/

namespace MathlibExt

open Topology Set unitInterval Bundle


/-- A group, carrying the discrete topology. -/
def Disc (G : Type*) : Type _ := G

namespace Disc

variable {G : Type*}

instance : TopologicalSpace (Disc G) := ⊥

instance : DiscreteTopology (Disc G) := ⟨rfl⟩

/-- Into the discrete copy. -/
def of (g : G) : Disc G := g

/-- Out of the discrete copy. -/
def val (g : Disc G) : G := g

@[simp] theorem val_of (g : G) : val (of g) = g := rfl

@[simp] theorem of_val (g : Disc G) : of (val g) = g := rfl

end Disc


/-- A local cocycle on `X` with values in `G`. -/
structure LocalCocycle (X : Type*) [TopologicalSpace X] (G : Type*)
    [Group G] where
  /-- The local transport. -/
  P : X → X → G
  /-- The neighbourhood on which the cocycle identity holds, centred at `x`. -/
  U : X → Set X
  isOpen_U : ∀ x, IsOpen (U x)
  mem_U : ∀ x, x ∈ U x
  cocycle : ∀ x, ∀ y ∈ U x, ∀ z ∈ U x, P x y * P y z = P x z

namespace LocalCocycle


variable {X : Type*} [TopologicalSpace X] {G : Type*} [Group G] (C : LocalCocycle X G)


theorem P_self (x : X) : C.P x x = 1 :=
  mul_eq_left.mp (C.cocycle x x (C.mem_U x) x (C.mem_U x))


/-- The transition element `P i y · (P j y)⁻¹` is constant on `U i ∩ U j`. -/
theorem transition_eq (i j : X) {y y' : X} (hy : y ∈ C.U i ∩ C.U j) (hy' : y' ∈ C.U i ∩ C.U j) :
    C.P i y' * (C.P j y')⁻¹ = C.P i y * (C.P j y)⁻¹ := by
  rw [← C.cocycle i y hy.1 y' hy'.1, ← C.cocycle j y hy.2 y' hy'.2]
  group


/-- The fibre bundle with discrete fibre `G` attached to the cocycle. -/
noncomputable def core : FiberBundleCore X X (Disc G) where
  baseSet := C.U
  isOpen_baseSet := C.isOpen_U
  indexAt := id
  mem_baseSet_at := C.mem_U
  coordChange i j y g := Disc.of (g.val * (C.P i y * (C.P j y)⁻¹))
  coordChange_self i y _ g := by simp
  continuousOn_coordChange i j := by
    rcases (C.U i ∩ C.U j).eq_empty_or_nonempty with h | ⟨y₀, hy₀⟩
    · simp [h]
    · have hc : Continuous fun p : X × Disc G => Disc.of (p.2.val * (C.P i y₀ * (C.P j y₀)⁻¹)) :=
        (continuous_of_discreteTopology (f := fun g : Disc G =>
          Disc.of (g.val * (C.P i y₀ * (C.P j y₀)⁻¹)))).comp continuous_snd
      refine hc.continuousOn.congr fun p hp => ?_
      show Disc.of _ = Disc.of _
      rw [C.transition_eq i j hp.1 hy₀]
  coordChange_comp i j k y _ g := by
    simp only [Disc.val_of]
    congr 1
    group


/-- The fibre coordinate of a point of the total space, as an element of `G`. -/
def fib (p : C.core.TotalSpace) : G := Disc.val (G := G) p.2




/-- The point of the total space over `y` with fibre coordinate `g`. -/
def pt (y : X) (g : G) : C.core.TotalSpace := ⟨y, (Disc.of g : Disc G)⟩




@[simp] theorem pt_proj (y : X) (g : G) : (C.pt y g).proj = y := rfl



@[simp] theorem fib_pt (y : X) (g : G) : C.fib (C.pt y g) = g := rfl




/-- Left multiplication on the fibres: an automorphism of the bundle over `X`. -/
def mulLeft (a : G) (p : C.core.TotalSpace) : C.core.TotalSpace := C.pt p.proj (a * C.fib p)



end LocalCocycle

end MathlibExt
