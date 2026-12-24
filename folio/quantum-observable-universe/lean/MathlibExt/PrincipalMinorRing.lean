/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.DetOneAddMinors

/-!
# Fredholm minors over a commutative ring

The limit-free part of the Fredholm determinant, over an arbitrary commutative ring `R`, so in
particular over the vacuum ring `k = End(𝟙)` and its quadratic extension `k′ = k[x]/(x² − δx + 1)`.

For a module `M` with a basis `b : Basis ι R M` (any index type, possibly infinite) and an
endomorphism `T`:

* `principalMinor b T S` is the determinant of the entries `b.repr (T (b j)) i`, `i, j ∈ S`, for a
  finite set `S` of basis indices;
* `compression b T F` is the endomorphism of `F → R` with those entries, `i, j ∈ F`;
* `sum_powerset_principalMinor_eq_det`: the finite section `∑_{S ⊆ F} principalMinor b T S` is
  `det (1 + compression b T F)`;
* `sum_principalMinor_eq_det`: for a finite basis, `∑_S principalMinor b T S = det (1 + T)`;
* `sum_principalMinor_add_add_comp`: for a finite basis, the minor sums are multiplicative,
  `Σ(A + B + A B) = Σ(A) · Σ(B)`;
* `principalMinor_zero`: the minors of `0` are `1` on `∅` and `0` elsewhere.

No division, no order, no limit: these hold over every commutative ring. Only the passage to an
infinite basis (`∑' S`) needs a norm, and that part stays in
`QOU/Transcendental/MathlibExt/HilbertSchmidt/`.

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

open Finset

namespace Module.Basis

variable {R M ι : Type*} [CommRing R] [AddCommGroup M] [Module R M] [DecidableEq ι]

/-- The principal minor of `T` on a finite set `S` of basis indices. -/
noncomputable def principalMinor (b : Basis ι R M) (T : M →ₗ[R] M) (S : Finset ι) : R :=
  (Pi.basisFun R S).det fun j : S => fun i : S => b.repr (T (b j)) i

/-- The compression of `T` to the finite set `F` of basis indices. -/
noncomputable def compression (b : Basis ι R M) (T : M →ₗ[R] M) (F : Finset ι) :
    (F → R) →ₗ[R] (F → R) :=
  (Pi.basisFun R F).constr R fun j : F => fun i : F => b.repr (T (b j)) i

theorem sum_powerset_principalMinor_eq_det (b : Basis ι R M) (T : M →ₗ[R] M) (F : Finset ι) :
    ∑ S ∈ F.powerset, principalMinor b T S = LinearMap.det (1 + compression b T F) := by
  set e := Pi.basisFun R F
  have hr : ∀ (j i : F), e.repr (compression b T F (e j)) i = b.repr (T (b j)) i :=
    fun j i => by
      show e.repr ((e.constr R _) (e j)) i = _
      rw [Module.Basis.constr_basis]
      simp [e]
  rw [det_one_add_eq_sum_minor e]
  simp only [hr]
  symm
  refine Finset.sum_bij' (fun S' _ => S'.map (Function.Embedding.subtype _))
    (fun S _ => S.subtype (· ∈ F)) (fun S' _ => ?_) (fun S hS => Finset.mem_univ _)
    (fun S' _ => ?_) (fun S hS => ?_) (fun S' _ => ?_)
  · exact Finset.mem_powerset.mpr fun x hx => by
      obtain ⟨y, _, rfl⟩ := Finset.mem_map.mp hx; exact y.2
  · ext x; simp
  · ext x
    simp only [Finset.mem_map, Finset.mem_subtype, Function.Embedding.coe_subtype]
    constructor
    · rintro ⟨y, hy, rfl⟩; exact hy
    · intro hx; exact ⟨⟨x, Finset.mem_powerset.mp hS hx⟩, hx, rfl⟩
  · set S := S'.map (Function.Embedding.subtype (· ∈ F))
    have hmem : ∀ x : S', (x.1 : ι) ∈ S := fun x => Finset.mem_map_of_mem _ x.2
    let σ : S' ≃ S := Equiv.ofBijective (fun x => ⟨x.1, hmem x⟩) ⟨fun x y h => by
      apply Subtype.ext; apply Subtype.ext; simpa using congrArg Subtype.val h, fun y => by
      obtain ⟨z, hz, hzy⟩ := Finset.mem_map.mp y.2
      exact ⟨⟨z, hz⟩, Subtype.ext (by simpa using hzy)⟩⟩
    have hσ : ∀ y : S, ((σ.symm y : S') : ι) = y := fun y => by
      exact congrArg Subtype.val (σ.apply_symm_apply y)
    unfold principalMinor
    rw [← pi_basisFun_det_relabel σ]
    congr 1
    funext j' i'
    rw [hσ, hσ]

theorem sum_principalMinor_eq_det [Fintype ι] (b : Basis ι R M) (T : M →ₗ[R] M) :
    ∑ S : Finset ι, principalMinor b T S = LinearMap.det (1 + T) :=
  (det_one_add_eq_sum_minor b T).symm

theorem sum_principalMinor_add_add_comp [Fintype ι] (b : Basis ι R M) (A B : M →ₗ[R] M) :
    ∑ S : Finset ι, principalMinor b (A + B + A ∘ₗ B) S =
      (∑ S : Finset ι, principalMinor b A S) * ∑ S : Finset ι, principalMinor b B S := by
  rw [sum_principalMinor_eq_det, sum_principalMinor_eq_det, sum_principalMinor_eq_det,
    ← LinearMap.det_comp]
  congr 1
  ext x
  simp [add_assoc, add_left_comm]

theorem principalMinor_zero (b : Basis ι R M) (S : Finset ι) :
    principalMinor b 0 S = if S = ∅ then 1 else 0 := by
  unfold principalMinor
  simp only [LinearMap.zero_apply, map_zero, Finsupp.coe_zero, Pi.zero_apply]
  split_ifs with h
  · subst h
    have he : (fun (_ : (∅ : Finset ι)) (_ : (∅ : Finset ι)) => (0 : R)) =
        ⇑(Pi.basisFun R (∅ : Finset ι)) := Subsingleton.elim _ _
    rw [he, Basis.det_self]
  · obtain ⟨x, hx⟩ := Finset.nonempty_iff_ne_empty.mpr h
    exact AlternatingMap.map_coord_zero _ (⟨x, hx⟩ : S) rfl
