/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.SingularSubdivision
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Data.Fintype.Perm

/-!
# Subdivision and permutations of the vertices

If the vertices of a simplex are permuted by `π`, its barycentric subdivision is multiplied by the sign of `π`: this is an
equality of chains (`sS_perm`), not only a homology, because the barycentre does not see the order of the vertices. The
simplex itself with permuted vertices is not a multiple of the first simplex.

The coefficients are in any commutative ring.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.PermSubdivision

open Finsupp Equiv MathlibExt.ConeSubdivisionChains MathlibExt.LinearSimplices MathlibExt.SingularSubdivision

/-- **The face opposite a vertex, after a permutation.** The face `i` of a permuted simplex is a permutation of the face
`π i`, and the signs of the two permutations differ by the signs of the faces. -/
theorem exists_face_perm {n : ℕ} (π : Perm (Fin (n + 1))) (i : Fin (n + 1)) :
    ∃ ρ : Perm (Fin n), (∀ j, π (i.succAbove j) = (π i).succAbove (ρ j)) ∧
      (-1 : ℤˣ) ^ (i : ℕ) * Perm.sign ρ = (-1) ^ (π i : ℕ) * Perm.sign π := by
  let τ : Perm (Fin (n + 1)) := (π i).cycleRange * π * i.cycleRange.symm
  have h0 : τ 0 = 0 := by simp [τ, Perm.mul_apply]
  obtain ⟨ρ, hρ⟩ : ∃ ρ : Perm (Fin n), Perm.decomposeFin.symm (0, ρ) = τ := by
    refine ⟨(Perm.decomposeFin τ).2, ?_⟩
    have h1 := Perm.decomposeFin_symm_apply_zero (Perm.decomposeFin τ).1 (Perm.decomposeFin τ).2
    rw [Prod.mk.eta, Equiv.symm_apply_apply, h0] at h1
    rw [h1, Prod.mk.eta, Equiv.symm_apply_apply]
  refine ⟨ρ, fun j => ?_, ?_⟩
  · have h1 : τ j.succ = (ρ j).succ := by rw [← hρ, Perm.decomposeFin_symm_apply_succ]; simp
    have h2 : (π i).cycleRange (π (i.succAbove j)) = (ρ j).succ := by
      rw [← h1]; simp [τ, Perm.mul_apply, Fin.cycleRange_symm_succ]
    rw [← Fin.cycleRange_symm_succ (π i), ← h2, Equiv.symm_apply_apply]
  · have h1 : Perm.sign ρ = Perm.sign τ := by rw [← hρ, Perm.decomposeFin.symm_sign]; simp
    have h2 : ((-1 : ℤˣ) ^ (i : ℕ)) * (-1) ^ (i : ℕ) = 1 := by rw [← mul_pow]; simp
    rw [h1]
    simp only [τ, Perm.sign_mul, Perm.sign_symm, Fin.sign_cycleRange]
    rw [mul_comm, mul_assoc, h2, mul_one]

variable {k : Type*} [CommRing k]

variable (k) in
/-- The sign of a permutation in `k`. -/
abbrev sg {n : ℕ} (π : Perm (Fin n)) : k := ((Perm.sign π : ℤ) : k)

theorem sg_face {n : ℕ} {π : Perm (Fin (n + 1))} {i : Fin (n + 1)} {ρ : Perm (Fin n)}
    (h : (-1 : ℤˣ) ^ (i : ℕ) * Perm.sign ρ = (-1) ^ (π i : ℕ) * Perm.sign π) :
    (-1 : k) ^ (i : ℕ) * sg k ρ = (-1) ^ (π i : ℕ) * sg k π := by
  have := congrArg (fun u : ℤˣ => ((u : ℤ) : k)) h
  simpa using this

theorem S_perm {P : Type*} (b : ∀ m : ℕ, (Fin (m + 1) → P) → P) (hb : ∀ m w (π : Perm (Fin (m + 1))), b m (w ∘ π) = b m w) :
    ∀ (m : ℕ) (w : Fin (m + 1) → P) (π : Perm (Fin (m + 1))),
      S (k := k) b m (single (w ∘ π) 1) = sg k π • S b m (single w 1)
  | 0, w, π => by
    have : π = 1 := Equiv.ext fun j => by fin_cases j; exact Subsingleton.elim (α := Fin 1) _ _
    subst this
    simp [sg]
  | m + 1, w, π => by
    have e : ∀ v : Fin (m + 2) → P, S (k := k) b (m + 1) (single v 1) =
        cone (b (m + 1) v) m (S b m (bd m (single v 1))) := fun v => by simp [S]
    rw [e, e, hb, ← map_smul]
    congr 1
    rw [bd_single, bd_single, map_sum, map_sum, Finset.smul_sum]
    refine Eq.trans ?_ (Equiv.sum_comp π _)
    refine Finset.sum_congr rfl fun i _ => ?_
    obtain ⟨ρ, h1, h2⟩ := exists_face_perm π i
    have h3 : (w ∘ π) ∘ i.succAbove = (w ∘ (π i).succAbove) ∘ ρ := funext fun j => congrArg w (h1 j)
    rw [map_smul, map_smul, h3, S_perm b hb m _ ρ, smul_smul, smul_smul, sg_face h2, mul_comm]

theorem baryΔ_perm {p : ℕ} (m : ℕ) (w : Fin (m + 1) → Δ p) (π : Perm (Fin (m + 1))) : bΔ p m (w ∘ π) = bΔ p m w := by
  refine emb_injective p ?_
  rw [emb_baryΔ, emb_baryΔ]
  exact congrArg _ (Equiv.sum_comp π fun i => emb (w i))

variable {A : AffineSimplicial}

/-- **The subdivision of a simplex with permuted vertices** is the subdivision of the simplex times the sign of the permutation. -/
theorem sS_perm {n : ℕ} (σ : A.S n) (π : Perm (Fin (n + 1))) :
    sS (k := k) n (single (A.act (vert n ∘ π) σ) 1) = sg k π • sS n (single σ 1) := by
  rw [← ev_single, sS_ev, S_perm _ (fun m w π => baryΔ_perm m w π), map_smul, sS_single]

end MathlibExt.PermSubdivision
