import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.Algebra.Ring.Pi

/-!
# Conformal invariance at the jet horizon: the module-theoretic statement

Sibling of `prop:horizon-conformal-invariance`.  With the sections of each
`A_k` an `𝒪(U)`-module and `A_0` an `𝒪(U)`-submodule (the hypothesis of the
statement), rescaling `A_0` by a unit `λ` of `𝒪(U)` does not change the
submodule, hence not the quotients `A_k / A_0`; and a section times a unit
vanishes at a point exactly when the section does, so the horizon ideal and
its zero locus are unchanged.

Ref: [penrose2010]
-/

namespace QOU

/-- Rescaling a submodule by a unit leaves it unchanged. -/
theorem submodule_map_unit_smul_eq {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
    (N : Submodule R M) (u : Rˣ) : N.map ((u : R) • LinearMap.id) = N := by
  ext x
  simp only [Submodule.mem_map, LinearMap.smul_apply, LinearMap.id_apply]
  constructor
  · rintro ⟨y, hy, rfl⟩
    exact N.smul_mem _ hy
  · intro hx
    refine ⟨((u⁻¹ : Rˣ) : R) • x, N.smul_mem _ hx, ?_⟩
    rw [smul_smul, Units.mul_inv, one_smul]

/-- **Conformal invariance at the jet horizon.**  `R` plays `𝒪(U)`, `M` the
    sections of `A_k`, `N` the submodule of sections of `A_0`, `u` the unit
    `λ`.  (1) `λ N = N`; (2) hence `M ⧸ λ N` and `M ⧸ N` are the same
    quotient; (3) membership in `N` is unchanged by `λ`; (4) for functions on a
    set `X` with values in `R`, a unit multiple of `s` vanishes at `x` iff `s`
    does. -/
theorem horizon_conformal_invariance_statement {R M : Type*} [CommRing R]
    [AddCommGroup M] [Module R M] (N : Submodule R M) (u : Rˣ) :
    N.map ((u : R) • LinearMap.id) = N ∧
      (M ⧸ N.map ((u : R) • LinearMap.id)) = (M ⧸ N) ∧
      (∀ x : M, (u : R) • x ∈ N ↔ x ∈ N) ∧
      (∀ (X : Type*) (lam s : X → R), IsUnit lam → ∀ x : X,
        (lam * s) x = 0 ↔ s x = 0) := by
  have hmem : ∀ x : M, (u : R) • x ∈ N ↔ x ∈ N := fun x => by
    constructor
    · intro h
      have := N.smul_mem ((u⁻¹ : Rˣ) : R) h
      rwa [smul_smul, Units.inv_mul, one_smul] at this
    · intro h; exact N.smul_mem _ h
  have hmap : N.map ((u : R) • LinearMap.id) = N := submodule_map_unit_smul_eq N u
  refine ⟨hmap, by rw [hmap], hmem, ?_⟩
  intro X lam s hlam x
  have hx : IsUnit (lam x) := hlam.map (Pi.evalRingHom (fun _ : X => R) x)
  simp only [Pi.mul_apply]
  exact hx.mul_right_eq_zero

/-- **Horizon-local CCC conditions** (`prop:qou-is-ccc`, CCC-1 and CCC-3), in the
    module form of `horizon_conformal_invariance_statement`.  CCC-1: rescaling the
    degree-0 submodule `N` by a unit leaves it, and so the boundary quotient `M ⧸ N`,
    unchanged.  CCC-3: in the boundary quotient every degree-0 section is zero, and
    two sections have the same boundary datum exactly when they differ by a degree-0
    section, so no degree-0 difference crosses the boundary. -/
theorem qou_is_ccc_statement {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
    (N : Submodule R M) (u : Rˣ) :
    N.map ((u : R) • LinearMap.id) = N ∧
      (∀ x ∈ N, (Submodule.Quotient.mk x : M ⧸ N) = 0) ∧
      (∀ x y : M, (Submodule.Quotient.mk x : M ⧸ N) = Submodule.Quotient.mk y ↔ x - y ∈ N) :=
  ⟨submodule_map_unit_smul_eq N u,
   fun _ hx => (Submodule.Quotient.mk_eq_zero N).2 hx,
   fun _ _ => Submodule.Quotient.eq N⟩

end QOU
