/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.CuspChains.Prism
import MathlibExt.PuncturedChains

/-!
# Shrinking a punctured simplex

A punctured simplex `σ : Δⁿ → Option M` may be undefined at its vertices. If `w` maps `Δⁿ` linearly into its interior,
then `σ ∘ w` is defined everywhere. This file has the chain homotopies that compare the two.

* `single_act_sub_mem`: `σ ∘ w - σ` is a boundary plus simplices near the faces, by the prism of `w`.
* `sub_sS_pow_mem`: a chain and its subdivision differ by a boundary, relative to a sieve that contains its boundary.
* `drop_sS_pow_inc`: for a simplex that is defined everywhere, `drop` commutes with subdivision.

The coefficients are in any commutative ring.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.PuncturedChains

open Finsupp Set MathlibExt.LinearSimplices MathlibExt.SingularSubdivision MathlibExt.LabelledSubdivision
  MathlibExt.SingularAffine MathlibExt.SmallSingularChains MathlibExt.MayerVietorisChains MathlibExt.SingularNaturality

variable {R : Type} [CommRing R]

section general

variable {A : AffineSimplicial.{0}} (V : Sieve A)

theorem bd_eq_d {P : Type} (m : ℕ) (y : ConeSubdivisionChains.Ch R P (m + 1)) :
    ConeSubdivisionChains.bd m y = OrbitChains.d R P (m + 1) y := rfl

/-- **Shrinking a simplex.** Let `w` map `Δⁿ⁺¹` linearly to itself, and let each face have a set `B k` that `w` maps to
itself, such that the linear simplices with vertices in `B k` lie in `V`. Then `σ ∘ w - σ` is a boundary up to `V`. -/
theorem single_act_sub_mem {n : ℕ} (σ : A.S (n + 1)) (w : Fin (n + 2) → Δ (n + 1)) (B : Fin (n + 2) → Set (Δ (n + 1)))
    (h1 : ∀ k j, vert (n + 1) (k.succAbove j) ∈ B k) (h2 : ∀ k, ∀ x ∈ B k, lin w x ∈ B k)
    (h3 : ∀ (k) (v : Fin (n + 2) → Δ (n + 1)), (∀ i, v i ∈ B k) → V.P (A.act v σ)) :
    ∃ P, single (A.act w σ) (1 : R) - single σ 1 - sbd (n + 1) (ev σ (n + 2) P) ∈ Csm V R (n + 1) := by
  refine ⟨CuspChains.prism R (lin w) (n + 2) (single (vert (n + 1)) 1), ?_⟩
  have h := CuspChains.d_prism (R := R) (lin w) (single (vert (n + 1)) 1)
  have e1 : OrbitChains.push R (lin w) (n + 2) (single (vert (n + 1)) 1) = single w (1 : R) := by
    rw [OrbitChains.push_single]
    exact congrArg (single · 1) (funext fun i => lin_vert_apply w i)
  rw [e1] at h
  have e2 : ∀ v : Fin (n + 2) → Δ (n + 1), ev σ (n + 1) (single v (1 : R)) = single (A.act v σ) 1 := fun v => ev_single σ v
  have e3 : single (A.act w σ) (1 : R) - single σ 1 = ev σ (n + 1) (single w 1 - single (vert (n + 1)) 1) := by
    rw [map_sub, e2, e2, A.act_vert]
  rw [e3, ← h, ← ev_bd, bd_eq_d]
  erw [map_add, add_sub_cancel_left]
  rw [OrbitChains.d_single, OrbitChains.dS, map_sum, map_sum]
  refine Submodule.sum_mem _ fun k _ => ?_
  rw [map_smul, map_smul]
  refine Submodule.smul_mem _ _ ?_
  have h4 : CuspChains.prism R (lin w) (n + 1) (single (vert (n + 1) ∘ k.succAbove) 1) ∈
      CuspChains.onSet R (B k) (n + 2) :=
    CuspChains.prism_mem_on _ (h2 k) (single_mem_supported R _ (h1 k))
  rw [CuspChains.onSet, supported_eq_span_single] at h4
  refine (Submodule.span_le (p := (Csm V R (n + 1)).comap (ev σ (n + 1)))).2 ?_ h4
  rintro _ ⟨v, hv, rfl⟩
  rw [SetLike.mem_coe, Submodule.mem_comap]
  erw [e2]
  exact single_mem_Csm (h3 k v hv)

variable {V}

/-- **A chain and its subdivisions differ by a boundary**, relative to a sieve that contains its boundary. -/
theorem sub_sS_pow_mem {n : ℕ} {c : SC A R (n + 1)} (hc : sbd n c ∈ Csm V R n) (r : ℕ) :
    ∃ b, c - (sS (n + 1) ^ r) c - sbd (n + 1) b ∈ Csm V R (n + 1) := by
  induction r with
  | zero => exact ⟨0, by simp⟩
  | succ r ih =>
    obtain ⟨b, hb⟩ := ih
    have h1 : sbd n ((sS (n + 1) ^ r) c) ∈ Csm V R n := by
      clear hb b
      induction r with
      | zero => exact hc
      | succ r ih => rw [pow_succ', Module.End.mul_apply, sbd_sS]; exact sS_mem_Csm ih
    refine ⟨b + sT (n + 1) ((sS (n + 1) ^ r) c), ?_⟩
    have h2 := sbd_sT_add_sT_sbd n ((sS (n + 1) ^ r) c)
    have h3 := Submodule.add_mem _ hb (sT_mem_Csm h1)
    rw [map_add, pow_succ', Module.End.mul_apply]
    convert h3 using 1
    rw [eq_sub_of_add_eq' h2]
    abel

end general

variable {M : Type} [TopologicalSpace M]

/-- The punctured simplices with all values in `A`. -/
def valuesIn (A : Set M) : Sieve (lab (Option M)) where
  P {n} σ := ∀ (t : Δ n) (m : M), (show Δ n → Option M from σ) t = some m → m ∈ A
  act_mem _ _ h _ m hm := h _ m hm

theorem drop_mem {A : Set M} {n : ℕ} {c : SC (lab (Option M)) R n} (hc : c ∈ Csm (valuesIn A) R n) :
    drop n c ∈ (onSetCpx R (inS A)).N n := by
  rw [Csm, supported_eq_span_single] at hc
  refine (Submodule.span_le (p := ((onSetCpx R (inS A)).N n).comap (drop n))).2 ?_ hc
  rintro _ ⟨σ, hσ, rfl⟩
  exact drop_mem_of_values hσ

/-- For a simplex that is defined everywhere, `drop` commutes with subdivision. -/
theorem drop_sS_pow_inc {n : ℕ} (f : (singular M).S n) (r : ℕ) :
    drop n ((sS n ^ r) (single (inc n f) (1 : R))) = (sS n ^ r) (single f 1) := by
  have h : ∀ y : ConeSubdivisionChains.Ch R (Δ n) n, drop n (ev (A := lab (Option M)) (inc n f) n y) = ev f n y := fun y => by
    induction y using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => simp only [map_add, hx, hy]
    | single w a =>
      rw [← smul_single_one, map_smul, map_smul, map_smul, ev_single, ev_single]
      exact congrArg _ (drop_inc ((singular M).act w f))
  rw [sS_pow_single, sS_pow_single, h]

end MathlibExt.PuncturedChains

end
