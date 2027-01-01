/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.LabelledSubdivision
import MathlibExt.MayerVietorisChains
import MathlibExt.SingularNaturality
import MathlibExt.SubdivisionDetection

/-!
# Chains of simplices with missing points

Let `M` be a space. A *punctured simplex* is a map `Δⁿ → Option M`; the points with value `none` are missing, for instance
the ideal vertices. `drop` keeps the simplices that are defined everywhere and continuous, and drops the others. It does not
commute with the boundary, but if all simplices are `near A`, that is, defined and continuous or with all values in `A`, the
difference is a chain on `A` (`sbd_drop_sub_mem`).

Let `z` be a chain of punctured simplices whose faces cancel up to signed permutations of the vertices (`perms`). If the
subdivisions of `z` and `T z` are near `A` from some step on, then the chains `drop (Sʳ z)` are cycles relative to `A`, and
their class does not depend on `r` (`sbd_drop_mem`, `drop_succ`). So an ideal triangulation of a noncompact space has a
class relative to the complement of each compact set. The coefficients are in any commutative ring.

**Why.** The subdivision of a simplex with permuted vertices is the subdivision of the simplex times the sign, so one
subdivision makes the faces cancel exactly.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.PuncturedChains

open Finsupp Equiv Set MathlibExt.ConeSubdivisionChains MathlibExt.LinearSimplices MathlibExt.SingularSubdivision
  MathlibExt.PermSubdivision MathlibExt.LabelledSubdivision MathlibExt.SingularAffine MathlibExt.SmallSingularChains
  MathlibExt.MayerVietorisChains MathlibExt.SingularNaturality

section perms

variable {R : Type} [CommRing R] {X : Type}

variable (R X) in
/-- The differences of a simplex with permuted vertices and its multiple by the sign. -/
def perms (n : ℕ) : Submodule R (SC (lab X) R n) := Submodule.span R
  {c | ∃ (σ : (lab X).S n) (π : Perm (Fin (n + 1))), c = single ((lab X).act (vert n ∘ π) σ) 1 - sg R π • single σ 1}

/-- One subdivision makes them zero. -/
theorem sS_perms {n : ℕ} {c : SC (lab X) R n} (hc : c ∈ perms R X n) : sS n c = 0 := by
  refine LinearMap.mem_ker.1 ((Submodule.span_le (p := LinearMap.ker (sS (A := lab X) (k := R) n))).2 ?_ hc)
  rintro _ ⟨σ, π, rfl⟩
  rw [SetLike.mem_coe, LinearMap.mem_ker, map_sub, map_smul, sS_perm, sub_self]

theorem sS_sT_perms {n : ℕ} {c : SC (lab X) R n} (hc : c ∈ perms R X n) : sS (n + 1) (sT n c) = 0 := by
  refine LinearMap.mem_ker.1 ((Submodule.span_le
    (p := LinearMap.ker (sS (A := lab X) (k := R) (n + 1) ∘ₗ sT n))).2 ?_ hc)
  rintro _ ⟨σ, π, rfl⟩
  rw [SetLike.mem_coe, LinearMap.mem_ker, LinearMap.comp_apply, map_sub, map_smul, ← ev_single, sT_ev, sT_single,
    ← map_smul, ← map_sub]
  have h : T (k := R) (bΔ n) n (single (vert n ∘ π) 1) - sg R π • T (bΔ n) n (single (vert n) 1) ∈ pm R (Δ n) (n + 1) :=
    T_perm _ (fun m w π => baryΔ_perm m w π) n (vert n) π
  refine LinearMap.mem_ker.1 ((Submodule.span_le
    (p := LinearMap.ker (sS (A := lab X) (k := R) (n + 1) ∘ₗ ev σ (n + 1)))).2 ?_ h)
  rintro _ ⟨w, ρ, rfl⟩
  have e : ev (k := R) σ (n + 1) (single (w ∘ ρ) 1) = single ((lab X).act (vert (n + 1) ∘ ρ) ((lab X).act w σ)) 1 := by
    rw [ev_single, (lab X).act_act]
    congr 2
    exact funext fun j => (lin_vert_apply w (ρ j)).symm
  rw [SetLike.mem_coe, LinearMap.mem_ker, LinearMap.comp_apply, map_sub, map_smul, e, ev_single, map_sub, map_smul, sS_perm,
    sub_self]

end perms

variable {R : Type} [CommRing R] {M : Type} [TopologicalSpace M]

/-- A singular simplex as a punctured simplex. -/
def inc (n : ℕ) (f : (singular M).S n) : (lab (Option M)).S n := fun t => some ((show C(Δ n, M) from f) t)

theorem inc_injective (n : ℕ) : Function.Injective (inc (M := M) n) := fun _ _ h =>
  ContinuousMap.ext fun t => Option.some_injective _ (congrFun h t)

/-- The simplices that are defined everywhere and continuous. -/
def drop (n : ℕ) : SC (lab (Option M)) R n →ₗ[R] SC (singular M) R n := lcomapDomain (inc n) (inc_injective n)

theorem drop_inc {n : ℕ} (f : (singular M).S n) : drop n (single (inc n f) (1 : R)) = single f 1 := by
  refine Finsupp.ext fun g => ?_
  rw [drop, lcomapDomain_apply, comapDomain_apply]
  by_cases h : f = g
  · subst h; rw [single_eq_same, single_eq_same]
  · rw [single_eq_of_ne' h, single_eq_of_ne' fun e => h (inc_injective n e)]

theorem drop_of_notMem {n : ℕ} {σ : (lab (Option M)).S n} (h : σ ∉ range (inc (M := M) n)) :
    drop n (single σ (1 : R)) = 0 := by
  refine Finsupp.ext fun g => ?_
  rw [drop, lcomapDomain_apply, comapDomain_apply, single_eq_of_ne' fun e => h ⟨g, e.symm⟩]
  rfl

/-- The punctured simplices that are defined and continuous, or have all values in `A`. -/
def near (A : Set M) : Sieve (lab (Option M)) where
  P {n} σ := σ ∈ range (inc (M := M) n) ∨ ∀ (t : Δ n) (m : M), (show Δ n → Option M from σ) t = some m → m ∈ A
  act_mem w σ := by
    rintro (⟨f, rfl⟩ | h)
    · exact .inl ⟨(singular M).act w f, rfl⟩
    · exact .inr fun t m hm => h _ m hm

/-- If all values of a punctured simplex are in `A`, so are those of `drop`. -/
theorem drop_mem_of_values {A : Set M} {n : ℕ} {σ : (lab (Option M)).S n}
    (h : ∀ (t : Δ n) (m : M), (show Δ n → Option M from σ) t = some m → m ∈ A) :
    drop n (single σ (1 : R)) ∈ (onSetCpx R (inS A)).N n := by
  by_cases hσ : σ ∈ range (inc (M := M) n)
  · obtain ⟨f, rfl⟩ := hσ
    rw [drop_inc]
    exact single_mem_Csm ⟨(), by rintro _ ⟨t, rfl⟩; exact h t _ rfl⟩
  · rw [drop_of_notMem hσ]; exact Submodule.zero_mem _

/-- **Near `A`, dropping commutes with the boundary up to chains on `A`.** -/
theorem sbd_drop_sub_mem {A : Set M} {n : ℕ} {c : SC (lab (Option M)) R (n + 1)} (hc : c ∈ Csm (near A) R (n + 1)) :
    sbd n (drop (n + 1) c) - drop n (sbd n c) ∈ (onSetCpx R (inS A)).N n := by
  rw [Csm, supported_eq_span_single] at hc
  refine (Submodule.span_le (p := ((onSetCpx R (inS A)).N n).comap
    (sbd n ∘ₗ drop (R := R) (M := M) (n + 1) - drop (R := R) (M := M) n ∘ₗ sbd n))).2 ?_ hc
  rintro _ ⟨σ, hσ, rfl⟩
  rw [SetLike.mem_coe, Submodule.mem_comap, LinearMap.sub_apply, LinearMap.comp_apply, LinearMap.comp_apply]
  by_cases h : σ ∈ range (inc (M := M) (n + 1))
  · obtain ⟨f, rfl⟩ := h
    rw [drop_inc, sbd_single, sbd_single, map_sum, ← Finset.sum_sub_distrib]
    refine Submodule.sum_mem _ fun i _ => ?_
    rw [map_smul, show (lab (Option M)).act (fv n i) (inc (n + 1) f) = inc n ((singular M).act (fv n i) f) from rfl,
      drop_inc, sub_self]
    exact Submodule.zero_mem _
  · have h2 := Or.resolve_left hσ h
    rw [drop_of_notMem h, map_zero, zero_sub, sbd_single, map_sum]
    refine Submodule.neg_mem _ (Submodule.sum_mem _ fun i _ => ?_)
    rw [map_smul]
    exact Submodule.smul_mem _ _ (drop_mem_of_values fun t m hm => h2 _ m hm)

/-- **The dropped subdivisions are relative cycles.** -/
theorem sbd_drop_mem {A : Set M} {n : ℕ} {z : SC (lab (Option M)) R (n + 1)} (hz : sbd n z ∈ perms R (Option M) n) {r : ℕ}
    (hr : 1 ≤ r) (h : (sS (n + 1) ^ r) z ∈ Csm (near A) R (n + 1)) :
    sbd n (drop (n + 1) ((sS (n + 1) ^ r) z)) ∈ (onSetCpx R (inS A)).N n := by
  have h1 := sbd_drop_sub_mem h
  have h2 : ∀ (r : ℕ) (z : SC (lab (Option M)) R (n + 1)), sbd n ((sS (n + 1) ^ r) z) = (sS n ^ r) (sbd n z) := fun r => by
    induction r with
    | zero => intro z; rfl
    | succ r ih => intro z; rw [pow_succ, pow_succ, Module.End.mul_apply, Module.End.mul_apply, ih, sbd_sS]
  obtain ⟨r, rfl⟩ := Nat.exists_eq_add_of_le' hr
  rwa [h2, pow_succ (sS n), Module.End.mul_apply (sS n ^ r), sS_perms hz, map_zero, map_zero, sub_zero] at h1

/-- **The class does not depend on the number of subdivisions.** -/
theorem drop_succ {A : Set M} {n : ℕ} {z : SC (lab (Option M)) R (n + 1)} (hz : sbd n z ∈ perms R (Option M) n) {r : ℕ}
    (hr : 1 ≤ r) (h : (sS (n + 2) ^ r) (sT (n + 1) z) ∈ Csm (near A) R (n + 2)) :
    ∃ b, drop (n + 1) ((sS (n + 1) ^ r) z) - drop (n + 1) ((sS (n + 1) ^ (r + 1)) z) - sbd (n + 1) b ∈
      (onSetCpx R (inS A)).N (n + 1) := by
  refine ⟨drop (n + 2) ((sS (n + 2) ^ r) (sT (n + 1) z)), ?_⟩
  have h1 := sbd_drop_sub_mem h
  have h2 : ∀ (r : ℕ) (z : SC (lab (Option M)) R (n + 2)), sbd (n + 1) ((sS (n + 2) ^ r) z) = (sS (n + 1) ^ r) (sbd (n + 1) z) :=
    fun r => by
      induction r with
      | zero => intro z; rfl
      | succ r ih => intro z; rw [pow_succ, pow_succ, Module.End.mul_apply, Module.End.mul_apply, ih, sbd_sS]
  have h3 : (sS (n + 1) ^ r) (sT n (sbd n z)) = 0 := by
    obtain ⟨r, rfl⟩ := Nat.exists_eq_add_of_le' hr
    rw [pow_succ, Module.End.mul_apply, sS_sT_perms hz, map_zero]
  have h4 : sbd (n + 1) (sT (n + 1) z) = z - sS (n + 1) z - sT n (sbd n z) := eq_sub_of_add_eq (sbd_sT_add_sT_sbd n z)
  rw [h2, h4, map_sub, h3, sub_zero, map_sub, map_sub, ← Module.End.mul_apply, ← pow_succ] at h1
  rw [← neg_sub]
  exact Submodule.neg_mem _ h1

end MathlibExt.PuncturedChains

end
