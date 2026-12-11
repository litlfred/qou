import Mathlib.LinearAlgebra.ExteriorPower.Basic

/-!
# QOU.StandardModel.GaugeHeckeHookExteriorBurau — hooks are exterior powers of Burau

Context for `conj:gauge-hecke-realization` at `n ≥ 5`. The exact probe
`computations/probes/hecke_faithfulness_bigelow/` (preregistered) found that Bigelow's
Burau-kernel braids `β₅ ∈ B₅` and `β₆ ∈ B₆` act trivially on **every hook** module
`S^{(n-k,1^k)}` of the Hecke algebra `H_n(q)` and non-trivially on every non-hook module.

The structural reason is the classical identification of the hook module with the `k`-th
exterior power of the reduced Burau module. That identification needs Specht modules of
`H_n(q)`, which Mathlib does not have, so it is recorded here as a content-bearing
**conjecture class with no instance** (`HookIsExteriorBurau`), stated for an arbitrary group
`G` (intended: the braid group `B_n`), an arbitrary commutative base ring `R` and an abstract
family of modules `hook k` with actions `ρ k`.

What is **proved** here, conditionally on that class, is the consequence the probe exhibits:
every element of the Burau kernel acts trivially on every hook
(`hook_trivial_of_burau_trivial`). No measured value enters; nothing is claimed about `q`.
-/

namespace QOU.StandardModel.GaugeHeckeHook

variable {G R V : Type*} [Group G] [CommRing R] [AddCommGroup V] [Module R V]
variable {hook : ℕ → Type*} [∀ k, AddCommGroup (hook k)] [∀ k, Module R (hook k)]

/-- **Conjecture class (primary, no instance).** For each `k` the `k`-th hook module, with
its action `ρ k`, is isomorphic as a `G`-module to the `k`-th exterior power of the Burau
module `(V, burau)`: there is a linear equivalence `e : hook k ≃ ⋀^k V` intertwining
`ρ k g` with `⋀^k (burau g)` for every `g`. -/
class HookIsExteriorBurau (burau : G →* Module.End R V) (ρ : ∀ k, G →* Module.End R (hook k)) :
    Prop where
  intertwines : ∀ k : ℕ, ∃ e : hook k ≃ₗ[R] ⋀[R]^k V,
    ∀ g : G, e.toLinearMap ∘ₗ ρ k g = exteriorPower.map k (burau g) ∘ₗ e.toLinearMap

/-- **Conditional theorem.** If the hooks are the exterior powers of Burau, then every
element of the Burau kernel acts as the identity on every hook. -/
theorem hook_trivial_of_burau_trivial (burau : G →* Module.End R V)
    (ρ : ∀ k, G →* Module.End R (hook k)) [h : HookIsExteriorBurau burau ρ]
    {g : G} (hg : burau g = 1) (k : ℕ) : ρ k g = 1 := by
  obtain ⟨e, he⟩ := h.intertwines k
  have h1 : e.toLinearMap ∘ₗ ρ k g = e.toLinearMap := by
    rw [he g, hg, Module.End.one_eq_id, exteriorPower.map_id, LinearMap.id_comp]
  ext x
  have h2 := congrArg (fun f => e.symm (f x)) h1
  simpa using h2

end QOU.StandardModel.GaugeHeckeHook
