import Mathlib.Geometry.Manifold.Complex
import Mathlib.RingTheory.Ideal.Quotient.Basic
import QOU.MathlibExt.FunctionFieldGenus.Valuations
import QOU.MathlibExt.BringGenus.WeierstrassPoints
import QOU.Transcendental.MathlibExt.CompactSurface.Orders

/-!
# The field of meromorphic functions on a Riemann surface: `mem_nullIdeal`

One step towards `regular_spec`; see `MeromorphicField.lean`.

Archimedean step: T3 mem_nullIdeal
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology
open scoped Manifold ContDiff

namespace CompactSurface

variable (X : Type u) [TopologicalSpace X] [ChartedSpace ℂ X]

/-- The meromorphic functions on `X`. A function has arbitrary values at its poles. -/
def merFun : Subalgebra ℂ (X → ℂ) where
  carrier := {f | ∀ x, MerAt (chartAt ℂ x) f x}
  mul_mem' := fun hf hg x => (hf x).mul (hg x)
  add_mem' := fun hf hg x => (hf x).add (hg x)
  algebraMap_mem' := fun c _ => MeromorphicAt.const c _

/-- The functions that vanish outside a discrete set. -/
def nullIdeal : Ideal (merFun X) where
  carrier := {f | ∀ x, ∀ᶠ y in 𝓝[≠] x, (f : X → ℂ) y = 0}
  zero_mem' := fun _ => Eventually.of_forall fun _ => rfl
  add_mem' := fun {f g} hf hg x => by
    filter_upwards [hf x, hg x] with y h1 h2
    change (f : X → ℂ) y + (g : X → ℂ) y = 0
    rw [h1, h2, add_zero]
  smul_mem' := fun c f hf x => by
    filter_upwards [hf x] with y h1
    change (c : X → ℂ) y * (f : X → ℂ) y = 0
    rw [h1, mul_zero]

variable {X}

/-- A meromorphic function that vanishes near one point vanishes. -/
theorem mem_nullIdeal [T1Space X] [PreconnectedSpace X] {f : merFun X} {x₀ : X}
    (h : ∀ᶠ y in 𝓝[≠] x₀, (f : X → ℂ) y = 0) : f ∈ nullIdeal X := by
  set S : Set X := {x | ∀ᶠ y in 𝓝[≠] x, (f : X → ℂ) y = 0} with hS
  have spread : ∀ {x : X} {p : X → Prop}, (∀ᶠ y in 𝓝[≠] x, p y) →
      ∀ᶠ y in 𝓝 x, y ≠ x → ∀ᶠ z in 𝓝[≠] y, p z := fun {x p} hp => by
    have h1 := eventually_nhdsWithin_iff.1 (eventually_eventually_nhdsWithin.2 hp)
    filter_upwards [h1] with y hy hne
    have h2 := hy hne
    have h3 : ({x}ᶜ : Set X) ∈ 𝓝 y := isOpen_compl_singleton.mem_nhds hne
    rw [nhdsWithin_eq_nhds.2 h3] at h2
    exact h2.filter_mono nhdsWithin_le_nhds
  have hopen : IsOpen S := isOpen_iff_mem_nhds.2 fun x hx => by
    filter_upwards [spread hx] with y hy
    rcases eq_or_ne y x with rfl | hne
    · exact hx
    · exact hy hne
  have hclosed : IsClosed S := ⟨isOpen_iff_mem_nhds.2 fun x hx => by
    have h1 : ∀ᶠ y in 𝓝[≠] x, (f : X → ℂ) y ≠ 0 := by
      refine (eventually_coordinate (mem_chart_source ℂ x)).1 ?_
      refine (f.2 x).eventually_eq_zero_or_eventually_ne_zero.resolve_left fun h => hx ?_
      exact (eventually_coordinate (mem_chart_source ℂ x)).1 h
    filter_upwards [spread h1] with y hy
    rcases eq_or_ne y x with rfl | hne
    · exact hx
    · intro hyS
      haveI := neBot_punctured y
      obtain ⟨z, h2, h3⟩ := ((hy hne).and hyS).exists
      exact h2 h3⟩
  have : S = univ := IsClopen.eq_univ ⟨hclosed, hopen⟩ ⟨x₀, h⟩
  exact fun x => show x ∈ S by rw [this]; exact mem_univ x

end CompactSurface
