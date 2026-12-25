/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import HeckeTemperleyLieb.JucysMurphy

/-!
# The inclusion `S_q ⊂ S_{q+1}` and the last Jucys–Murphy element

Over any commutative ring: the inclusion of group algebras fixes the Jucys–Murphy elements, and the
powers of the last Jucys–Murphy element of `S_{q+1}` are invariant under conjugation by `S_q`.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.GelfandZetlinTrace

open Equiv Finset MonoidAlgebra
open QOU.BraidKnot.JucysMurphy (jucysMurphy)

/-- `S_q` as the stabiliser of the last point in `S_{q+1}`. -/
noncomputable def incl (q : ℕ) : Perm (Fin q) →* Perm (Fin (q + 1)) :=
  Perm.viaEmbeddingHom (Fin.castSuccEmb : Fin q ↪ Fin (q + 1))

theorem incl_castSucc {q : ℕ} (σ : Perm (Fin q)) (i : Fin q) :
    incl q σ i.castSucc = (σ i).castSucc :=
  Perm.viaEmbedding_apply σ (Fin.castSuccEmb : Fin q ↪ Fin (q + 1)) i

theorem incl_last {q : ℕ} (σ : Perm (Fin q)) : incl q σ (Fin.last q) = Fin.last q := by
  refine Perm.viaEmbedding_apply_of_notMem σ (Fin.castSuccEmb : Fin q ↪ Fin (q + 1)) _ ?_
  rintro ⟨i, hi⟩
  exact (Fin.castSucc_lt_last i).ne hi

theorem incl_injective (q : ℕ) : Function.Injective (incl q) :=
  Perm.viaEmbeddingHom_injective _

theorem incl_swap {q : ℕ} (i j : Fin q) : incl q (swap i j) = swap i.castSucc j.castSucc := by
  refine Equiv.ext fun x => ?_
  refine Fin.lastCases ?_ (fun x => ?_) x
  · rw [incl_last, swap_apply_of_ne_of_ne (Fin.castSucc_lt_last i).ne' (Fin.castSucc_lt_last j).ne']
  · rw [incl_castSucc]
    simp only [swap_apply_def, Fin.castSucc_inj]
    split_ifs <;> rfl

variable {k : Type} [CommRing k]

/-- The embedding of group algebras. -/
noncomputable def inclAlg (q : ℕ) : MonoidAlgebra k (Perm (Fin q)) →ₐ[k] MonoidAlgebra k (Perm (Fin (q + 1))) :=
  mapDomainAlgHom k k (incl q)

theorem inclAlg_single {q : ℕ} (g : Perm (Fin q)) (r : k) :
    inclAlg q (single g r) = single (incl q g) r :=
  MonoidAlgebra.mapDomain_single

theorem inclAlg_jucysMurphy {q : ℕ} (i : Fin q) :
    inclAlg (k := k) q (jucysMurphy q i) = jucysMurphy (q + 1) i.castSucc := by
  rw [jucysMurphy, jucysMurphy, map_sum]
  have h1 : ∀ j : Fin q, inclAlg (k := k) q (single (swap j i) 1) =
      single (swap j.castSucc i.castSucc) 1 := fun j => by
    rw [inclAlg_single, incl_swap]
  simp only [h1]
  refine sum_nbij Fin.castSucc ?_ (Fin.castSucc_injective q).injOn ?_ fun _ _ => rfl
  · intro j hj
    simpa using hj
  · intro j hj
    have hj' : j.val < i.val := by simpa using hj
    exact ⟨⟨j.val, by omega⟩, Finset.mem_coe.2 (Finset.mem_filter.2 ⟨Finset.mem_univ _, hj'⟩), rfl⟩

/-! ### Restriction to `S_q` -/

/-- Restriction of functions from `S_{q+1}` to `S_q`. -/
noncomputable def restr (q : ℕ) (z : MonoidAlgebra k (Perm (Fin (q + 1)))) :
    MonoidAlgebra k (Perm (Fin q)) :=
  ∑ σ : Perm (Fin q), single σ (z.coeff (incl q σ))

theorem restr_apply {q : ℕ} (z : MonoidAlgebra k (Perm (Fin (q + 1)))) (σ : Perm (Fin q)) :
    (restr q z).coeff σ = z.coeff (incl q σ) := by
  rw [restr, MonoidAlgebra.coeff_sum, Finsupp.finset_sum_apply, sum_eq_single σ]
  · simp [MonoidAlgebra.coeff_single]
  · exact fun τ _ h => by simp [MonoidAlgebra.coeff_single, Finsupp.single_eq_of_ne h.symm]
  · exact fun h => absurd (mem_univ _) h

theorem coeff_one_inclAlg_mul {q : ℕ} (y : MonoidAlgebra k (Perm (Fin q)))
    (z : MonoidAlgebra k (Perm (Fin (q + 1)))) : (inclAlg q y * z).coeff 1 = (y * restr q z).coeff 1 := by
  induction y using MonoidAlgebra.induction_linear with
  | zero => rw [map_zero, zero_mul, zero_mul]; rfl
  | add a b ha hb =>
    rw [map_add, add_mul, add_mul]
    exact congrArg₂ (· + ·) ha hb
  | single g r =>
    rw [inclAlg_single, MonoidAlgebra.coeff_single_mul_apply, MonoidAlgebra.coeff_single_mul_apply,
      restr_apply, map_mul (incl q), map_inv (incl q), map_one (incl q)]

theorem conj_jucysMurphy_last {q : ℕ} (τ : Perm (Fin q)) :
    single (incl q τ) (1 : k) * jucysMurphy (q + 1) (Fin.last q) =
      jucysMurphy (q + 1) (Fin.last q) * single (incl q τ) 1 := by
  rw [jucysMurphy, mul_sum, sum_mul]
  have hu : (univ.filter fun j : Fin (q + 1) => j.val < (Fin.last q).val) =
      univ.map (Fin.castSuccEmb : Fin q ↪ Fin (q + 1)) := by
    ext j
    simp only [mem_filter, mem_univ, true_and, mem_map]
    refine ⟨fun h => ⟨⟨j.val, h⟩, rfl⟩, ?_⟩
    rintro ⟨i, rfl⟩
    exact i.2
  rw [hu, sum_map, sum_map]
  refine Fintype.sum_equiv τ _ _ fun j => ?_
  rw [single_mul_single, single_mul_single]
  congr 1
  change incl q τ * swap j.castSucc (Fin.last q) = swap (τ j).castSucc (Fin.last q) * incl q τ
  have h := Equiv.swap_apply_apply (incl q τ) j.castSucc (Fin.last q)
  rw [incl_castSucc, incl_last] at h
  rw [h, inv_mul_cancel_right]

/-- Powers of the last Jucys–Murphy element are invariant under conjugation by `S_q`. -/
theorem pow_jucysMurphy_last_conj {q : ℕ} (l : ℕ) (τ σ : Perm (Fin q)) :
    (jucysMurphy (k := k) (q + 1) (Fin.last q) ^ l).coeff (incl q (τ * σ * τ⁻¹)) =
      (jucysMurphy (k := k) (q + 1) (Fin.last q) ^ l).coeff (incl q σ) := by
  have h : Commute (single (incl q τ) (1 : k)) (jucysMurphy (q + 1) (Fin.last q) ^ l) :=
    Commute.pow_right (conj_jucysMurphy_last τ) l
  have h1 := congrArg (fun f : MonoidAlgebra k _ => f.coeff (incl q τ * incl q σ)) h.eq
  simp only [MonoidAlgebra.coeff_single_mul_apply, MonoidAlgebra.coeff_mul_single_apply, one_mul,
    mul_one, inv_mul_cancel_left] at h1
  rw [map_mul (incl q), map_mul (incl q), map_inv, h1]

end QOU.BraidKnot.GelfandZetlinTrace
