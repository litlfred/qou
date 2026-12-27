import Mathlib.Algebra.Group.Action.Basic
import Mathlib.Data.Set.Operations
import Mathlib.Logic.Equiv.Basic
import Mathlib.Tactic.Choose

/-!
# A free action whose orbits are fibres: the coordinate of a section

A group `G` acts freely on `P`, and `π : P → M` is constant on orbits.

* `smul_cancel`: `a • p = b • p` gives `a = b`;
* `coord_smul`: if `κ p` carries `σ (π p)` to `p`, then `κ (g • p) = g κ p`;
* `exists_equiv`: if the orbits are the fibres, a section `s` gives the bijection
  `(x, g) ↦ g • s x` from `M × G` to `P`, over `M`.

These are the parts of the theory of principal bundles that need no topology.
-/

set_option autoImplicit false

namespace FreeActionSection

variable {G P M : Type*} [Group G] [MulAction G P]

theorem smul_cancel (free : ∀ (g : G) (p : P), g • p = p → g = 1) {a b : G} {p : P}
    (h : a • p = b • p) : a = b := by
  have h1 := free (b⁻¹ * a) p (by rw [mul_smul, h, inv_smul_smul])
  exact (inv_mul_eq_one.1 h1).symm

variable {π : P → M}

theorem coord_smul (free : ∀ (g : G) (p : P), g • p = p → g = 1)
    (proj_smul : ∀ (g : G) (p : P), π (g • p) = π p) {U : Set M} {σ : M → P} {κ : P → G}
    (hκ : ∀ p ∈ π ⁻¹' U, κ p • σ (π p) = p) {p : P} (hp : π p ∈ U) (g : G) :
    κ (g • p) = g * κ p := by
  refine smul_cancel free (p := σ (π p)) ?_
  have h := hκ (g • p) (by simpa [proj_smul] using hp)
  rw [proj_smul] at h
  rw [h, mul_smul, hκ p hp]

/-- **A section trivialises a free action whose orbits are the fibres of `π`.** -/
theorem exists_equiv (free : ∀ (g : G) (p : P), g • p = p → g = 1)
    (proj_smul : ∀ (g : G) (p : P), π (g • p) = π p)
    (trans : ∀ p q : P, π p = π q → ∃ g : G, g • p = q) {s : M → P} (hs : ∀ x, π (s x) = x) :
    ∃ e : M × G ≃ P, (∀ x g, e (x, g) = g • s x) ∧ ∀ p, (e.symm p).1 = π p := by
  choose t ht using fun p : P => trans (s (π p)) p (hs _)
  refine ⟨⟨fun z => z.2 • s z.1, fun p => (π p, t p), fun z => ?_, ht⟩, fun _ _ => rfl,
    fun _ => rfl⟩
  have h := ht (z.2 • s z.1)
  rw [proj_smul, hs] at h
  exact Prod.ext (by simp [proj_smul, hs]) (smul_cancel free h)

end FreeActionSection
