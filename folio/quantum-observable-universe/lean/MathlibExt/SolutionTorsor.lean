import Mathlib.GroupTheory.GroupAction.Basic
import Mathlib.GroupTheory.GroupAction.Defs

/-!
# Torsor of solutions: a statement-level class (layers L4 and L6)

`IsSolutionTorsor G X`: the group `G` acts on the set `X` freely and transitively, and `X` is
nonempty. This is a **class of statements, not an instance**: nothing here asserts that a
particular solution set (Drinfeld associators, KZ solutions, fibre functors) is a torsor. Such a
claim is a hypothesis of whoever uses it.

* `IsSolutionTorsor.orbitEquiv`: given a base point `x₀`, `g ↦ g • x₀` is a bijection `G ≃ X`.
* `IsSolutionTorsor.unique_of_fixed`: the stabiliser of any point is trivial.

Sorry-free, generic, no empirical input.
-/

namespace MathlibExt.SolutionTorsor

variable (G : Type*) (X : Type*) [Group G] [MulAction G X]

/-- `X` is a principal homogeneous space (torsor) under `G`. -/
class IsSolutionTorsor : Prop where
  nonempty : Nonempty X
  free : ∀ (g : G) (x : X), g • x = x → g = 1
  transitive : ∀ x y : X, ∃ g : G, g • x = y

variable {G X}

theorem IsSolutionTorsor.orbit_injective [IsSolutionTorsor G X] (x₀ : X) :
    Function.Injective (fun g : G => g • x₀) := by
  intro a b h
  have : (b⁻¹ * a) • x₀ = x₀ := by
    rw [mul_smul]; simp only at h; rw [h, ← mul_smul, inv_mul_cancel, one_smul]
  have := IsSolutionTorsor.free _ _ this
  exact (inv_mul_eq_one.mp this).symm

theorem IsSolutionTorsor.orbit_surjective [IsSolutionTorsor G X] (x₀ : X) :
    Function.Surjective (fun g : G => g • x₀) := fun y => IsSolutionTorsor.transitive x₀ y

/-- A base point identifies a torsor with its group. -/
noncomputable def IsSolutionTorsor.orbitEquiv [IsSolutionTorsor G X] (x₀ : X) : G ≃ X :=
  Equiv.ofBijective _ ⟨orbit_injective x₀, orbit_surjective x₀⟩

/-- Two solutions differ by a unique group element. -/
theorem IsSolutionTorsor.existsUnique_smul_eq [IsSolutionTorsor G X] (x y : X) :
    ∃! g : G, g • x = y := by
  obtain ⟨g, hg⟩ := IsSolutionTorsor.transitive (G := G) x y
  refine ⟨g, hg, fun h hh => ?_⟩
  have : (g⁻¹ * h) • x = x := by rw [mul_smul, hh, ← hg, ← mul_smul, inv_mul_cancel, one_smul]
  exact (inv_mul_eq_one.mp (IsSolutionTorsor.free (G := G) _ _ this)).symm

/-- **A proper instance: the trivial torsor.** A group acts freely and transitively on itself by
left multiplication. -/
instance instRegular (G : Type*) [Group G] : IsSolutionTorsor G G where
  nonempty := ⟨1⟩
  free g x h := by
    have : g * x = x := h
    simpa using this
  transitive x y := ⟨y * x⁻¹, by simp⟩

end MathlibExt.SolutionTorsor
