import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.Module.Submodule.Ker
import Mathlib.LinearAlgebra.BilinearMap
import Mathlib.LinearAlgebra.BilinearForm.Properties
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module

-- Mathlib 2026: the commutator Lie structure on an associative ring is no longer global.
attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Nearly Kähler structures of 3-symmetric spaces

Let `G/H` be a reductive homogeneous space for which `H` is fixed by an automorphism of `G` of
order `3`. Its invariant tensors are tensors on a complement `𝔪` of the Lie algebra of `H`. This
file has the algebra of these tensors, over a commutative ring `R`.

* `Torsion s b`: `s` is the automorphism on `𝔪`, with `s² + s + 1 = 0`, and `b X Y = [X, Y]_𝔪` is
  alternating and `s`-equivariant.
* `twice s = 2s + 1`. Its square is `-3`, so over the real numbers it is `√3 J` for the canonical
  almost complex structure `J`.
* `IsLeviCivita g b Λ`: `Λ` is the invariant connection without torsion that preserves `g`. In the
  notation of Nomizu, `Λ X Y` is the value of `∇_X Y` at the base point.
* `Torsion.anticomm`: `Λ X` anticommutes with `J`. This is the quasi-Kähler condition.
* `Torsion.nearlyKahler_iff`: `(∇_X J) X = 0` for all `X` exactly when `g` is naturally reductive.
  This is the algebra of Proposition 1.10 of Butruille.
* For a Lie algebra `L` with an automorphism `σ` with `σ³ = 1`, and `3` invertible in `R`:
  `𝔪 = ker (σ² + σ + 1)` is a complement of the fixed subalgebra (`isCompl`), it has a `Torsion`
  (`torsion_bracket`), and every invariant form on `L` is naturally reductive on `𝔪`
  (`isNaturallyReductive_restrict`).
* Two sources of such automorphisms: conjugation by a unit whose cube is central
  (`nearlyKahler_conj`), and the cyclic shift of `𝔤 × 𝔤 × 𝔤` (`ledgerObata`).

The manifold `G/H` and its metric do not occur here.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, Definitions 1.4, 1.5 and 1.9,
  Proposition 1.10. [arxiv-math-0612655v1]
* A. Gray, *Riemannian manifolds with geodesic symmetries of order 3*, J. Differential Geom. 7
  (1972).
-/

namespace MathlibExt.ThreeSymmetric

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-! ## The tensors on the complement -/

/-- The data of a 3-symmetric space on the complement `𝔪`: the automorphism `s`, for which `1` is
not an eigenvalue, and the component `b` of the bracket in `𝔪`. -/
structure Torsion (s : M →ₗ[R] M) (b : M →ₗ[R] M →ₗ[R] M) : Prop where
  cube : ∀ X, s (s X) + s X + X = 0
  self : ∀ X, b X X = 0
  equivariant : ∀ X Y, b (s X) (s Y) = s (b X Y)

/-- `2s + 1`, which is `√3 J` over the real numbers. -/
def twice (s : M →ₗ[R] M) : M →ₗ[R] M := (2 : R) • s + LinearMap.id

theorem twice_apply (s : M →ₗ[R] M) (X : M) : twice s X = (2 : R) • s X + X := rfl

/-- `Λ` is the invariant connection without torsion that preserves `g`. -/
structure IsLeviCivita (g : LinearMap.BilinForm R M) (b Λ : M →ₗ[R] M →ₗ[R] M) : Prop where
  torsionFree : ∀ X Y, Λ X Y - Λ Y X = b X Y
  metric : ∀ X Y Z, g (Λ X Y) Z + g Y (Λ X Z) = 0

/-- `g` is naturally reductive (Butruille, Definition 1.9). -/
def IsNaturallyReductive (g : LinearMap.BilinForm R M) (b : M →ₗ[R] M →ₗ[R] M) : Prop :=
  ∀ X Y Z, g (b X Y) Z = -g (b X Z) Y

/-- The derivative of `twice s` along the connection `Λ`: `(∇_X (2s + 1)) Y`. -/
def nabla (Λ : M →ₗ[R] M →ₗ[R] M) (s : M →ₗ[R] M) (X Y : M) : M :=
  Λ X (twice s Y) - twice s (Λ X Y)

namespace IsLeviCivita

variable {g : LinearMap.BilinForm R M} {b Λ : M →ₗ[R] M →ₗ[R] M}

/-- Koszul's formula: `2 g(∇_X Y, Z) = g([X, Y], Z) + g([Z, X], Y) + g([Z, Y], X)`. -/
theorem koszul (h : IsLeviCivita g b Λ) (hg : ∀ u v, g u v = g v u) (X Y Z : M) :
    2 * g (Λ X Y) Z = g (b X Y) Z + g (b Z X) Y + g (b Z Y) X := by
  have e := hg
  rw [← h.torsionFree X Y, ← h.torsionFree Z X, ← h.torsionFree Z Y]
  simp only [map_sub, LinearMap.sub_apply]
  linear_combination h.metric X Y Z + h.metric Y X Z - h.metric Z X Y - e Y (Λ X Z)
    - e X (Λ Y Z) + e X (Λ Z Y)

/-- There is at most one such connection. -/
theorem unique {Λ' : M →ₗ[R] M →ₗ[R] M} (h : IsLeviCivita g b Λ) (h' : IsLeviCivita g b Λ')
    (hg : ∀ u v, g u v = g v u) (hn : ∀ v, (∀ w, g v w = 0) → v = 0)
    (h2 : ∀ v : M, (2 : R) • v = 0 → v = 0) : Λ = Λ' := by
  refine LinearMap.ext₂ fun X Y => sub_eq_zero.mp (h2 _ (hn _ fun Z => ?_))
  rw [map_smul, map_sub, LinearMap.smul_apply, LinearMap.sub_apply, smul_eq_mul]
  linear_combination h.koszul hg X Y Z - h'.koszul hg X Y Z

end IsLeviCivita

/-- For a naturally reductive metric the connection is half the bracket. -/
theorem isLeviCivita_half [Invertible (2 : R)] {g : LinearMap.BilinForm R M}
    {b : M →ₗ[R] M →ₗ[R] M} (hg : ∀ u v, g u v = g v u) (hb : ∀ X, b X X = 0)
    (h : IsNaturallyReductive g b) : IsLeviCivita g b (⅟(2 : R) • b) where
  torsionFree X Y := by
    have hs : b Y X = -b X Y := by
      have := hb (X + Y)
      simp only [map_add, LinearMap.add_apply, hb, zero_add, add_zero] at this
      exact eq_neg_of_add_eq_zero_left this
    rw [LinearMap.smul_apply, LinearMap.smul_apply, LinearMap.smul_apply, LinearMap.smul_apply, hs,
      smul_neg, sub_neg_eq_add, ← add_smul, invOf_two_add_invOf_two, one_smul]
  metric X Y Z := by
    have e : g Y (b X Z) = g (b X Z) Y := hg _ _
    simp only [LinearMap.smul_apply, map_smul, smul_eq_mul]
    linear_combination ⅟(2 : R) * h X Y Z + ⅟(2 : R) * e

namespace Torsion

variable {s : M →ₗ[R] M} {b Λ : M →ₗ[R] M →ₗ[R] M} {g : LinearMap.BilinForm R M}

theorem swap (h : Torsion s b) (X Y : M) : b Y X = -b X Y := by
  have := h.self (X + Y)
  simp only [map_add, LinearMap.add_apply, h.self, zero_add, add_zero] at this
  exact eq_neg_of_add_eq_zero_left this

theorem sq (h : Torsion s b) (X : M) : s (s X) = -s X - X := by
  rw [eq_sub_iff_add_eq, eq_neg_iff_add_eq_zero, ← h.cube X]; abel

/-- `(2s + 1)² = -3`. -/
theorem twice_twice (h : Torsion s b) (X : M) : twice s (twice s X) = -((3 : R) • X) := by
  simp only [twice_apply, map_add, map_smul, h.sq]; module

/-- `[X, sX]_𝔪` is fixed by `s`, so it is killed by `3`. -/
theorem three_smul (h : Torsion s b) (X : M) : (3 : R) • b X (s X) = 0 := by
  have h1 : s (b X (s X)) = b X (s X) := by
    rw [← h.equivariant, h.sq, map_sub, map_neg, h.self, neg_zero, zero_sub, h.swap, neg_neg]
  have h2 := h.cube (b X (s X))
  rw [h1, h1] at h2
  rw [← h2]; module

/-- `b (X, sY) = b (sX, Y)`, when `3` can be cancelled in `𝔪`. -/
theorem shift (h : Torsion s b) (h3 : ∀ v : M, (3 : R) • v = 0 → v = 0) (X Y : M) :
    b X (s Y) = b (s X) Y := by
  have h0 := fun X => h3 _ (h.three_smul X)
  have h1 := h0 (X + Y)
  simp only [map_add, LinearMap.add_apply, h0, zero_add, add_zero] at h1
  rw [h.swap Y (s X), eq_neg_iff_add_eq_zero, add_comm, ← h1]

theorem twice_left (h : Torsion s b) (h3 : ∀ v : M, (3 : R) • v = 0 → v = 0) (X Y : M) :
    b (twice s X) Y = -twice s (b X Y) := by
  have h1 : s (b X Y) = -b (s X) Y - b X Y := by
    rw [← h.equivariant, ← h.shift h3, h.sq, map_sub, map_neg, h.shift h3]
  simp only [twice_apply, map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, h1]
  module

theorem twice_right (h : Torsion s b) (h3 : ∀ v : M, (3 : R) • v = 0 → v = 0) (X Y : M) :
    b X (twice s Y) = -twice s (b X Y) := by
  rw [h.swap (twice s Y), h.twice_left h3, h.swap X Y, map_neg, neg_neg]

/-- `2s + 1` is skew for a form that `s` preserves. -/
theorem twice_skew (h : Torsion s b) (hs : ∀ X Y, g (s X) (s Y) = g X Y) (X Y : M) :
    g (twice s X) Y = -g X (twice s Y) := by
  have h1 : g (s X) Y = -g X Y - g X (s Y) := by
    rw [← hs (s X) Y, h.sq]
    simp only [map_sub, map_neg, LinearMap.sub_apply, LinearMap.neg_apply, hs]
  simp only [twice_apply, map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, h1,
    smul_eq_mul]
  ring

end Torsion

/-! ## The nearly Kähler condition -/

/-- A Riemannian 3-symmetric space, on the complement `𝔪`: the form `g` is symmetric, preserved by
`s` and non-degenerate, and `2` and `3` can be cancelled in the base ring. -/
structure IsMetric (s : M →ₗ[R] M) (g : LinearMap.BilinForm R M) : Prop where
  symm : ∀ X Y, g X Y = g Y X
  invariant : ∀ X Y, g (s X) (s Y) = g X Y
  nondegenerate : ∀ X, (∀ Y, g X Y = 0) → X = 0

namespace Torsion

variable {s : M →ₗ[R] M} {b Λ : M →ₗ[R] M →ₗ[R] M} {g : LinearMap.BilinForm R M}

theorem _root_.MathlibExt.ThreeSymmetric.IsMetric.cancel (hg : IsMetric s g) {c : R}
    (hc : ∀ r : R, c * r = 0 → r = 0) (v : M) (hv : c • v = 0) : v = 0 :=
  hg.nondegenerate v fun w => hc _ (by
    rw [← smul_eq_mul, ← LinearMap.smul_apply, ← map_smul, hv, map_zero, LinearMap.zero_apply])

theorem twice_injective (h : Torsion s b) (h3 : ∀ v : M, (3 : R) • v = 0 → v = 0) {X : M}
    (hX : twice s X = 0) : X = 0 :=
  h3 X (by rw [← neg_eq_zero, ← h.twice_twice, hX, map_zero])

variable (h2 : ∀ r : R, 2 * r = 0 → r = 0) (h3 : ∀ r : R, 3 * r = 0 → r = 0)
include h2 h3

/-- **The quasi-Kähler condition.** On a Riemannian 3-symmetric space every `∇_X` anticommutes, at
the base point, with the canonical almost complex structure. -/
theorem anticomm (h : Torsion s b) (hg : IsMetric s g) (hΛ : IsLeviCivita g b Λ) (X Y : M) :
    Λ X (twice s Y) = -twice s (Λ X Y) := by
  have h3' := hg.cancel h3
  refine eq_neg_of_add_eq_zero_left (hg.nondegenerate _ fun Z => h2 _ ?_)
  have k1 := hΛ.koszul hg.symm X (twice s Y) Z
  have k2 := hΛ.koszul hg.symm X Y (twice s Z)
  rw [h.twice_right h3', h.twice_right h3'] at k1
  rw [h.twice_left h3', h.twice_left h3'] at k2
  have e1 := h.twice_skew hg.invariant (b X Y) Z
  have e2 := h.twice_skew hg.invariant (b Z X) Y
  have e3 := h.twice_skew hg.invariant (Λ X Y) Z
  simp only [map_neg, LinearMap.neg_apply] at k1 k2
  rw [map_add, LinearMap.add_apply]
  linear_combination k1 - k2 - e1 + e2 + 2 * e3

/-- `(∇_X (2s + 1)) Y = -2 (2s + 1) ∇_X Y`. -/
theorem nabla_eq (h : Torsion s b) (hg : IsMetric s g) (hΛ : IsLeviCivita g b Λ) (X Y : M) :
    nabla Λ s X Y = -((2 : R) • twice s (Λ X Y)) := by
  rw [nabla, h.anticomm h2 h3 hg hΛ]; module

/-- `(∇_X J) X = 0` exactly when the orbits `exp(tX)` are geodesics. -/
theorem nabla_self_iff (h : Torsion s b) (hg : IsMetric s g) (hΛ : IsLeviCivita g b Λ) (X : M) :
    nabla Λ s X X = 0 ↔ Λ X X = 0 := by
  rw [h.nabla_eq h2 h3 hg hΛ, neg_eq_zero]
  exact ⟨fun e => h.twice_injective (hg.cancel h3) (hg.cancel h2 _ e),
    fun e => by rw [e, map_zero, smul_zero]⟩

/-- **Butruille, Proposition 1.10, on the level of Lie algebras.** A Riemannian 3-symmetric space
with its canonical almost complex structure is nearly Kähler, that is `(∇_X J) X = 0` for all `X`,
exactly when it is naturally reductive. The base ring is any commutative ring in which `2` and `3`
can be cancelled, and `2s + 1` stands for `√3 J`.
Ref: [arxiv-math-0612655v1] Proposition 1.10. -/
theorem nearlyKahler_iff (h : Torsion s b) (hg : IsMetric s g) (hΛ : IsLeviCivita g b Λ) :
    (∀ X, nabla Λ s X X = 0) ↔ IsNaturallyReductive g b := by
  simp only [h.nabla_self_iff h2 h3 hg hΛ]
  constructor
  · intro h0
    have h1 : ∀ X Z, g (b Z X) X = 0 := fun X Z => h2 _ (by
      have := hΛ.koszul hg.symm X X Z
      rw [h0, h.self, map_zero, LinearMap.zero_apply] at this
      linear_combination -this)
    intro X Y Z
    have h4 := h1 (Y + Z) X
    simp only [map_add, LinearMap.add_apply, h1, zero_add, add_zero] at h4
    linear_combination h4
  · refine fun hr X => hg.nondegenerate _ fun Z => h2 _ ?_
    rw [hΛ.koszul hg.symm, h.self, map_zero, LinearMap.zero_apply]
    linear_combination hr Z X X

/-- For a naturally reductive metric, `(∇_X (2s + 1)) Y = -(2s + 1) [X, Y]_𝔪`. -/
theorem nabla_of_isNaturallyReductive (h : Torsion s b) (hg : IsMetric s g)
    (hΛ : IsLeviCivita g b Λ) (hr : IsNaturallyReductive g b) (X Y : M) :
    nabla Λ s X Y = -twice s (b X Y) := by
  have h1 : (2 : R) • Λ X Y = b X Y := by
    refine sub_eq_zero.mp (hg.nondegenerate _ fun Z => ?_)
    rw [map_sub, map_smul, LinearMap.sub_apply, LinearMap.smul_apply, smul_eq_mul]
    linear_combination hΛ.koszul hg.symm X Y Z + hr Z X Y
  rw [h.nabla_eq h2 h3 hg hΛ, ← map_smul, h1]

/-- The structure is strict, that is not Kähler, exactly when `[𝔪, 𝔪]` is not in the fixed
subalgebra. -/
theorem strict_iff (h : Torsion s b) (hg : IsMetric s g) (hΛ : IsLeviCivita g b Λ)
    (hr : IsNaturallyReductive g b) :
    (∃ X Y, nabla Λ s X Y ≠ 0) ↔ ∃ X Y, b X Y ≠ 0 := by
  simp only [h.nabla_of_isNaturallyReductive h2 h3 hg hΛ hr, ne_eq, neg_eq_zero]
  exact exists₂_congr fun X Y => not_congr
    ⟨h.twice_injective (hg.cancel h3), fun e => by rw [e, map_zero]⟩

end Torsion

/-! ## Lie algebras with an automorphism of order 3 -/

section LieAlgebra

variable {L : Type*} [LieRing L] [LieAlgebra R L]

/-- The subalgebra of the elements that `σ` fixes. -/
def fixed (σ : L →ₗ⁅R⁆ L) : LieSubalgebra R L where
  carrier := {x | σ x = x}
  add_mem' ha hb := by simp only [Set.mem_setOf_eq] at *; rw [map_add, ha, hb]
  zero_mem' := map_zero σ
  smul_mem' c x hx := by simp only [Set.mem_setOf_eq] at *; rw [map_smul, hx]
  lie_mem' ha hb := by
    simp only [Set.mem_setOf_eq] at *
    rw [LieHom.map_lie]; exact congrArg₂ _ ha hb

/-- The complement `𝔪`: the kernel of `σ² + σ + 1`. -/
def compl (σ : L →ₗ⁅R⁆ L) : Submodule R L :=
  LinearMap.ker ((σ : L →ₗ[R] L) ∘ₗ (σ : L →ₗ[R] L) + (σ : L →ₗ[R] L) + LinearMap.id)

variable {σ : L →ₗ⁅R⁆ L}

theorem mem_fixed {x : L} : x ∈ fixed σ ↔ σ x = x := Iff.rfl

theorem mem_compl {x : L} : x ∈ compl σ ↔ σ (σ x) + σ x + x = 0 := Iff.rfl

/-- `𝔪` is stable under the fixed subalgebra. -/
theorem lie_mem_compl {x y : L} (hx : x ∈ fixed σ) (hy : y ∈ compl σ) : ⁅x, y⁆ ∈ compl σ := by
  rw [mem_fixed] at hx
  rw [mem_compl] at *
  rw [LieHom.map_lie, LieHom.map_lie, hx, hx, ← lie_add, ← lie_add, hy, lie_zero]

/-- The automorphism on `𝔪`. -/
def shiftCompl (hσ : ∀ x, σ (σ (σ x)) = x) : compl σ →ₗ[R] compl σ :=
  (σ : L →ₗ[R] L).restrict fun x hx => by
    rw [mem_compl] at *
    change σ (σ (σ x)) + σ (σ x) + σ x = 0
    rw [hσ, ← hx]; abel

theorem coe_shiftCompl (hσ : ∀ x, σ (σ (σ x)) = x) (x : compl σ) :
    (shiftCompl hσ x : L) = σ x := rfl

variable [Invertible (3 : R)]

/-- The projection to `𝔪` along the fixed subalgebra. -/
def proj (hσ : ∀ x, σ (σ (σ x)) = x) : L →ₗ[R] compl σ :=
  LinearMap.codRestrict (compl σ)
    (LinearMap.id - ⅟(3 : R) • ((σ : L →ₗ[R] L) ∘ₗ (σ : L →ₗ[R] L) + (σ : L →ₗ[R] L)
      + LinearMap.id)) fun x => by
    rw [mem_compl]
    change σ (σ (x - ⅟(3 : R) • (σ (σ x) + σ x + x))) + σ (x - ⅟(3 : R) • (σ (σ x) + σ x + x))
      + (x - ⅟(3 : R) • (σ (σ x) + σ x + x)) = 0
    simp only [map_sub, map_smul, map_add, hσ]
    have h : (⅟(3 : R) * 3) • (σ (σ x) + σ x + x) = σ (σ x) + σ x + x := by
      rw [invOf_mul_self, one_smul]
    rw [mul_smul] at h
    rw [← sub_eq_zero.mpr h.symm]; module

theorem coe_proj (hσ : ∀ x, σ (σ (σ x)) = x) (x : L) :
    (proj hσ x : L) = x - ⅟(3 : R) • (σ (σ x) + σ x + x) := rfl

theorem sub_proj_mem (hσ : ∀ x, σ (σ (σ x)) = x) (x : L) : x - proj hσ x ∈ fixed σ := by
  rw [mem_fixed, coe_proj, sub_sub_cancel]
  (try simp only [map_smul, map_add, hσ])
  congr 1; abel

theorem proj_shift (hσ : ∀ x, σ (σ (σ x)) = x) (x : L) :
    proj hσ (σ x) = shiftCompl hσ (proj hσ x) := Subtype.ext (by
  rw [coe_shiftCompl, coe_proj, coe_proj]
  simp only [map_sub, map_smul, map_add])

/-- `L` is the direct sum of the fixed subalgebra and `𝔪`. -/
theorem isCompl (hσ : ∀ x, σ (σ (σ x)) = x) : IsCompl (fixed σ).toSubmodule (compl σ) := by
  refine IsCompl.of_eq (eq_bot_iff.mpr ?_) (eq_top_iff.mpr fun x _ => ?_)
  · rintro x ⟨h1, h2⟩
    have h1' : σ x = x := h1
    have h2' := mem_compl.mp h2
    rw [h1', h1'] at h2'
    have : (3 : R) • x = 0 := by rw [← h2']; module
    rw [Submodule.mem_bot, ← one_smul R x, ← invOf_mul_self (3 : R), mul_smul, this, smul_zero]
  · exact Submodule.mem_sup.mpr ⟨_, sub_proj_mem hσ x, _, (proj hσ x).2, sub_add_cancel _ _⟩

/-- The component of the bracket in `𝔪`. -/
def bracket (hσ : ∀ x, σ (σ (σ x)) = x) : compl σ →ₗ[R] compl σ →ₗ[R] compl σ :=
  LinearMap.mk₂ R (fun X Y => proj hσ ⁅(X : L), (Y : L)⁆)
    (fun X X' Y => by simp only [Submodule.coe_add, add_lie, map_add])
    (fun c X Y => by simp only [Submodule.coe_smul, smul_lie, map_smul])
    (fun X Y Y' => by simp only [Submodule.coe_add, lie_add, map_add])
    fun c X Y => by simp only [Submodule.coe_smul, lie_smul, map_smul]

theorem bracket_apply (hσ : ∀ x, σ (σ (σ x)) = x) (X Y : compl σ) :
    bracket hσ X Y = proj hσ ⁅(X : L), (Y : L)⁆ := rfl

/-- A Lie algebra with an automorphism of order `3` gives the tensors of a 3-symmetric space. -/
theorem torsion_bracket (hσ : ∀ x, σ (σ (σ x)) = x) :
    Torsion (shiftCompl hσ) (bracket hσ) where
  cube X := Subtype.ext (mem_compl.mp X.2)
  self X := by rw [bracket_apply, lie_self, map_zero]
  equivariant X Y := by
    rw [bracket_apply, bracket_apply, coe_shiftCompl, coe_shiftCompl, ← LieHom.map_lie, proj_shift]

variable {B : LinearMap.BilinForm R L}

/-- The fixed subalgebra is orthogonal to `𝔪` for every form that `σ` preserves. -/
theorem form_fixed_compl (hB : ∀ x y, B (σ x) (σ y) = B x y) {x y : L} (hx : x ∈ fixed σ)
    (hy : y ∈ compl σ) : B x y = 0 := by
  rw [mem_fixed] at hx
  have h1 : B x (σ y) = B x y := by conv_lhs => rw [← hx, hB]
  have h2 : B x (σ (σ y)) = B x y := by conv_lhs => rw [← hx, hB, h1]
  have h3 := congrArg (B x) (mem_compl.mp hy)
  rw [map_add, map_add, h1, h2, map_zero] at h3
  rw [← one_mul (B x y), ← invOf_mul_self (3 : R), mul_assoc,
    show (3 : R) * B x y = 0 by rw [← h3]; ring, mul_zero]

theorem form_proj (hσ : ∀ x, σ (σ (σ x)) = x) (hB : ∀ x y, B (σ x) (σ y) = B x y) (x : L)
    {y : L} (hy : y ∈ compl σ) : B (proj hσ x) y = B x y := by
  have := form_fixed_compl hB (sub_proj_mem hσ x) hy
  rw [map_sub, LinearMap.sub_apply, sub_eq_zero] at this
  exact this.symm

/-- **An invariant form on the Lie algebra is naturally reductive on `𝔪`** (the remark after
Butruille, Proposition 1.10). -/
theorem isNaturallyReductive_restrict (hσ : ∀ x, σ (σ (σ x)) = x)
    (hB : ∀ x y, B (σ x) (σ y) = B x y) (hsymm : ∀ x y, B x y = B y x)
    (hinv : ∀ x y z : L, B ⁅x, y⁆ z = -B y ⁅x, z⁆) :
    IsNaturallyReductive (B.restrict (compl σ)) (bracket hσ) := fun X Y Z => by
  change B (proj hσ ⁅(X : L), (Y : L)⁆) Z = -B (proj hσ ⁅(X : L), (Z : L)⁆) Y
  rw [form_proj hσ hB _ Z.2, form_proj hσ hB _ Y.2, hinv, hsymm]

/-- An invariant non-degenerate form on `L` is a metric on `𝔪`. -/
theorem isMetric_restrict (hσ : ∀ x, σ (σ (σ x)) = x) (hB : ∀ x y, B (σ x) (σ y) = B x y)
    (hsymm : ∀ x y, B x y = B y x) (hn : ∀ x, (∀ y, B x y = 0) → x = 0) :
    IsMetric (shiftCompl hσ) (B.restrict (compl σ)) where
  symm X Y := hsymm X Y
  invariant X Y := hB X Y
  nondegenerate X hX := Subtype.ext (hn X fun y => by
    have h1 := form_fixed_compl hB (sub_proj_mem hσ y) X.2
    rw [hsymm, map_sub, sub_eq_zero] at h1
    exact h1.trans (hX (proj hσ y)))

/-- **The nearly Kähler structure of a Lie algebra with an automorphism of order 3** and an
invariant non-degenerate symmetric form: `∇_X Y = ½ [X, Y]_𝔪` is the connection without torsion that
preserves the form, and `(∇_X J) X = 0`. -/
theorem nearlyKahler_of_invariantForm [Invertible (2 : R)] (hσ : ∀ x, σ (σ (σ x)) = x)
    (hB : ∀ x y, B (σ x) (σ y) = B x y) (hsymm : ∀ x y, B x y = B y x)
    (hinv : ∀ x y z : L, B ⁅x, y⁆ z = -B y ⁅x, z⁆) (hn : ∀ x, (∀ y, B x y = 0) → x = 0) :
    IsLeviCivita (B.restrict (compl σ)) (bracket hσ) (⅟(2 : R) • bracket hσ) ∧
      ∀ X, nabla (⅟(2 : R) • bracket hσ) (shiftCompl hσ) X X = 0 := by
  have hc : ∀ c : R, IsUnit c → ∀ r, c * r = 0 → r = 0 := fun c hc r => hc.mul_right_eq_zero.mp
  have hg := isMetric_restrict hσ hB hsymm hn
  have hr := isNaturallyReductive_restrict hσ hB hsymm hinv
  have hT := torsion_bracket hσ
  have hΛ := isLeviCivita_half hg.symm hT.self hr
  exact ⟨hΛ, (hT.nearlyKahler_iff (hc 2 (isUnit_of_invertible _)) (hc 3 (isUnit_of_invertible _))
    hg hΛ).mpr hr⟩

end LieAlgebra

/-! ## Inner automorphisms -/

section Inner

variable (R) {A : Type*} [Ring A] [Algebra R A]

/-- Conjugation by a unit, as an automorphism of the commutator Lie algebra. -/
def conj (u : Aˣ) : A →ₗ⁅R⁆ A where
  toFun x := u * x * ↑u⁻¹
  map_add' x y := by rw [mul_add, add_mul]
  map_smul' c x := by rw [mul_smul_comm, smul_mul_assoc, RingHom.id_apply]
  map_lie' {x y} := by
    have h : ∀ a b : A, (u : A) * a * ↑u⁻¹ * (u * b * ↑u⁻¹) = u * (a * b) * ↑u⁻¹ := fun a b => by
      simp only [mul_assoc, Units.inv_mul_cancel_left]
    simp only [Ring.lie_def, h, mul_sub, sub_mul]

theorem conj_apply (u : Aˣ) (x : A) : conj R u x = u * x * ↑u⁻¹ := rfl

theorem conj_cube {u : Aˣ} (hu : ∀ x : A, ↑(u ^ 3) * x = x * ↑(u ^ 3)) (x : A) :
    conj R u (conj R u (conj R u x)) = x := by
  have h : conj R u (conj R u (conj R u x)) = ↑(u ^ 3) * x * ↑(u ^ 3)⁻¹ := by
    simp only [conj_apply, pow_succ, pow_zero, one_mul, mul_inv_rev, Units.val_mul, mul_assoc]
  rw [h, hu, Units.mul_inv_cancel_right]

/-- The fixed subalgebra of conjugation by `u` is the commutant of `u`. -/
theorem mem_fixed_conj {u : Aˣ} {x : A} : x ∈ fixed (conj R u) ↔ ↑u * x = x * ↑u := by
  rw [mem_fixed, conj_apply, Units.mul_inv_eq_iff_eq_mul]

variable {R} [Invertible (2 : R)] [Invertible (3 : R)]

/-- **Inner 3-symmetric spaces.** Let `u` be a unit of an algebra `A` with `u³` central, and `τ` a
trace on `A` for which `τ (x y)` is non-degenerate. The complement of the commutant of `u` has a
nearly Kähler structure. For `u = diag(1, ω, ω²)` in the `3 × 3` matrices the commutant is the
diagonal: this is the complexified Lie algebra of the flag manifold (Butruille, §3). -/
theorem nearlyKahler_conj {u : Aˣ} (hu : ∀ x : A, ↑(u ^ 3) * x = x * ↑(u ^ 3)) (τ : A →ₗ[R] R)
    (hτ : ∀ x y, τ (x * y) = τ (y * x)) (hn : ∀ x, (∀ y, τ (x * y) = 0) → x = 0) :
    IsLeviCivita (LinearMap.BilinForm.restrict ((LinearMap.mul R A).compr₂ τ) (compl (conj R u)))
        (bracket (conj_cube R hu)) (⅟(2 : R) • bracket (conj_cube R hu)) ∧
      ∀ X, nabla (⅟(2 : R) • bracket (conj_cube R hu)) (shiftCompl (conj_cube R hu)) X X = 0 := by
  refine nearlyKahler_of_invariantForm (conj_cube R hu) (fun x y => ?_) hτ (fun x y z => ?_) hn
  · change τ (u * x * ↑u⁻¹ * (u * y * ↑u⁻¹)) = τ (x * y)
    rw [hτ]
    simp only [mul_assoc, Units.inv_mul_cancel_left]
    rw [hτ]
    simp only [mul_assoc, Units.inv_mul, mul_one]
    rw [hτ]
  · change τ (⁅x, y⁆ * z) = -τ (y * ⁅x, z⁆)
    simp only [Ring.lie_def, sub_mul, mul_sub, map_sub, mul_assoc]
    rw [hτ x (y * z), mul_assoc]; ring

end Inner

/-! ## The construction of Ledger and Obata -/

section LedgerObata

/-- The Lie algebra `𝔤 × 𝔤 × 𝔤`. -/
def Triple (𝔤 : Type*) : Type _ := Fin 3 → 𝔤

namespace Triple

variable {𝔤 : Type*} [LieRing 𝔤] [LieAlgebra R 𝔤]

instance : AddCommGroup (Triple 𝔤) := inferInstanceAs (AddCommGroup (Fin 3 → 𝔤))

instance : Module R (Triple 𝔤) := inferInstanceAs (Module R (Fin 3 → 𝔤))

instance : LieRing (Triple 𝔤) where
  bracket f h i := ⁅f i, h i⁆
  add_lie _ _ _ := funext fun _ => add_lie _ _ _
  lie_add _ _ _ := funext fun _ => lie_add _ _ _
  lie_self _ := funext fun _ => lie_self _
  leibniz_lie _ _ _ := funext fun _ => leibniz_lie _ _ _

instance : LieAlgebra R (Triple 𝔤) where
  lie_smul _ _ _ := funext fun _ => lie_smul _ _ _

theorem lie_apply (f h : Triple 𝔤) (i : Fin 3) : ⁅f, h⁆ i = ⁅f i, h i⁆ := rfl

theorem add_apply (f h : Triple 𝔤) (i : Fin 3) : (f + h) i = f i + h i := rfl

theorem sub_apply (f h : Triple 𝔤) (i : Fin 3) : (f - h) i = f i - h i := rfl

theorem smul_apply (c : R) (f : Triple 𝔤) (i : Fin 3) : (c • f) i = c • f i := rfl

end Triple

variable (R) (𝔤 : Type*) [LieRing 𝔤] [LieAlgebra R 𝔤]

/-- The cyclic shift of `𝔤 × 𝔤 × 𝔤`. The fixed subalgebra is the diagonal. -/
def cyclic : Triple 𝔤 →ₗ⁅R⁆ Triple 𝔤 where
  toFun f i := f (i + 1)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  map_lie' := rfl

variable {𝔤}

theorem cyclic_cube (f : Triple 𝔤) : cyclic R 𝔤 (cyclic R 𝔤 (cyclic R 𝔤 f)) = f :=
  funext fun i => by fin_cases i <;> rfl

theorem mem_compl_cyclic {f : Triple 𝔤} : f ∈ compl (cyclic R 𝔤) ↔ f 0 + f 1 + f 2 = 0 := by
  have h : ∀ i, (cyclic R 𝔤 (cyclic R 𝔤 f) + cyclic R 𝔤 f + f) i = f 0 + f 1 + f 2 := fun i => by
    fin_cases i
    · change f 2 + f 1 + f 0 = _; abel
    · change f 0 + f 2 + f 1 = _; abel
    · change f 1 + f 0 + f 2 = _; abel
  rw [mem_compl]
  exact ⟨fun e => (h 0).symm.trans (congrFun e 0), fun e => funext fun i => (h i).trans e⟩

theorem mem_fixed_cyclic {f : Triple 𝔤} : f ∈ fixed (cyclic R 𝔤) ↔ ∀ i, f i = f 0 := by
  rw [mem_fixed]
  constructor
  · intro h
    have h0 : f 1 = f 0 := congrFun h 0
    have h1 : f 2 = f 1 := congrFun h 1
    intro i; fin_cases i
    exacts [rfl, h0, h1.trans h0]
  · intro h; funext i; exact (h (i + 1)).trans (h i).symm

variable {R}

/-- The sum of three copies of a form on `𝔤`. -/
def sumForm (q : LinearMap.BilinForm R 𝔤) : LinearMap.BilinForm R (Triple 𝔤) :=
  ∑ i, q.compl₁₂ (LinearMap.proj (φ := fun _ : Fin 3 => 𝔤) i)
    (LinearMap.proj (φ := fun _ : Fin 3 => 𝔤) i)

theorem sumForm_apply (q : LinearMap.BilinForm R 𝔤) (f h : Triple 𝔤) :
    sumForm q f h = q (f 0) (h 0) + q (f 1) (h 1) + q (f 2) (h 2) := by
  rw [sumForm, Fin.sum_univ_three]; rfl

variable [Invertible (2 : R)] [Invertible (3 : R)]

/-- **Ledger and Obata.** For a Lie algebra `𝔤` with an invariant non-degenerate symmetric form, the
complement of the diagonal in `𝔤 × 𝔤 × 𝔤` has a nearly Kähler structure. For `𝔤 = su(2)` this is the
structure of `S³ × S³` (Butruille, §2). -/
theorem ledgerObata {q : LinearMap.BilinForm R 𝔤} (hsymm : ∀ x y, q x y = q y x)
    (hinv : ∀ x y z : 𝔤, q ⁅x, y⁆ z = -q y ⁅x, z⁆) (hn : ∀ x, (∀ y, q x y = 0) → x = 0) :
    IsLeviCivita ((sumForm q).restrict (compl (cyclic R 𝔤))) (bracket (cyclic_cube R))
        (⅟(2 : R) • bracket (cyclic_cube R)) ∧
      ∀ X, nabla (⅟(2 : R) • bracket (cyclic_cube (𝔤 := 𝔤) R))
        (shiftCompl (cyclic_cube (𝔤 := 𝔤) R)) X X = 0 := by
  refine nearlyKahler_of_invariantForm (cyclic_cube R) (fun f h => ?_)
    (fun f h => ?_) (fun f h k => ?_) fun f hf => ?_
  · rw [sumForm_apply, sumForm_apply]
    change q (f 1) (h 1) + q (f 2) (h 2) + q (f 0) (h 0) = _
    ring
  · simp only [sumForm_apply, hsymm (h _)]
  · simp only [sumForm_apply, Triple.lie_apply, hinv]; ring
  · funext i
    refine hn _ fun y => ?_
    have := hf (Pi.single (M := fun _ : Fin 3 => 𝔤) i y)
    rw [sumForm_apply] at this
    fin_cases i <;> simpa using this

omit [Invertible (2 : R)] in
/-- The structure of Ledger and Obata is strict exactly when `𝔤` is not abelian. -/
theorem ledgerObata_strict_iff :
    (∃ X Y, bracket (cyclic_cube (𝔤 := 𝔤) R) X Y ≠ 0) ↔ ∃ x y : 𝔤, ⁅x, y⁆ ≠ 0 := by
  constructor
  · rintro ⟨X, Y, h⟩
    by_contra! h0
    refine h ?_
    rw [bracket_apply, show ⁅(X : Triple 𝔤), (Y : Triple 𝔤)⁆ = 0 from funext fun i => h0 _ _,
      map_zero]
  · rintro ⟨x, y, h⟩
    have hX : (![x, -x, 0] : Fin 3 → 𝔤) ∈ compl (cyclic R 𝔤) := (mem_compl_cyclic R).mpr (by simp)
    have hY : (![y, 0, -y] : Fin 3 → 𝔤) ∈ compl (cyclic R 𝔤) := (mem_compl_cyclic R).mpr (by simp)
    refine ⟨⟨_, hX⟩, ⟨_, hY⟩, fun h0 => h ?_⟩
    have h1 : ⁅-x, (0 : 𝔤)⁆ - ⅟(3 : R) • (⁅x, y⁆ + ⁅(0 : 𝔤), -y⁆ + ⁅-x, (0 : 𝔤)⁆) = 0 :=
      congrFun (congrArg Subtype.val h0) 1
    have h2 : ⅟(3 : R) • ⁅x, y⁆ = 0 := by simpa using h1
    rw [← one_smul R ⁅x, y⁆, ← mul_invOf_self (3 : R), mul_smul, h2, smul_zero]

end LedgerObata

end MathlibExt.ThreeSymmetric
