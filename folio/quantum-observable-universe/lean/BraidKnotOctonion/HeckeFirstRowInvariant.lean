import BraidKnotOctonion.MurphyFirstRowIdeal
import HeckeTemperleyLieb.PermLength

/-!
# Left `S₄`-invariant elements supported on `S₄` are multiples of `x₄`

Issue #13014, step 4 (2b). Let `S₄ ≤ S_{m+4}` be the Young subgroup of `(4, 1^m)`: the
permutations fixing every label `≥ 4`. Over any commutative ring with `Q` invertible:

> If `T_i · z = Q · z` for `i = 0, 1, 2`, and `z` is a combination of the `T_u` with `u ∈ S₄`,
> then `z = c · x₄`, where `c` is the coefficient of `T_1` in `z`
> (`eq_smul_xFirst_of_eigen`).

## Proof

Write `f(u)` for the coefficient of `T_u` (the orbit map). Right multiplication by `s_i` on the
regular representation gives the pointwise formula (`Rs_apply`)

    (T_i · z)(u) = Q · f(u s_i)                 if u(i) < u(i+1),
                   f(u s_i) + (Q − 1) · f(u)     otherwise.

So `T_i z = Q z` forces `f(u s_i) = f(u)` for every `u`, after cancelling the unit `Q`
(`orbit_mul_sw_of_eigen`). A permutation `u ≠ 1` in `S₄` has a descent `u(i+1) < u(i)` at some
`i < 3` (`exists_descent`), and `u s_i` is shorter and still in `S₄`; induction on the length
gives `f(u) = f(1)` on `S₄`.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.HeckeFirstRowInvariant

open Equiv
open QOU.Hecke.TwBasis QOU.Hecke.SymmetricCoxeter
open QOU.Hecke.IwahoriHecke (σ)
open QOU.BraidKnot.HeckeMurphy (sw mul_sw_castSucc mul_sw_succ mul_sw_sw)
open QOU.BraidKnot.CompositionYoung
open QOU.BraidKnot.CompositionMurphy (xComp)
open QOU.BraidKnot.MurphyFirstRowIdeal

/-! ### 1. The regular representation, pointwise -/

section Pointwise

variable {n : ℕ} {K : Type*} [CommRing K] (q : K)

theorem castSucc_ne_succ (i : Fin n) : (i.castSucc : Fin (n + 1)) ≠ i.succ := by
  simp [Fin.ext_iff]

/-- **Right multiplication by `T_{s_i}`, coefficient by coefficient.** -/
theorem Rs_apply (i : Fin n) (f : Perm (Fin (n + 1)) →₀ K) (u : Perm (Fin (n + 1))) :
    Rs (permCoxeterSystem n) q i f u =
      if u i.castSucc < u i.succ then q * f (u * sw i)
      else f (u * sw i) + (q - 1) * f u := by
  induction f using Finsupp.induction_linear with
  | zero => simp
  | add f g hf hg =>
      rw [map_add, Finsupp.add_apply, hf, hg]
      split_ifs <;> simp only [Finsupp.add_apply] <;> ring
  | single v a =>
      have hs : Finsupp.single v a = a • Finsupp.single v (1 : K) := by simp
      have hne := castSucc_ne_succ i
      rw [hs, map_smul, Rs_single_perm]
      simp only [Finsupp.smul_apply, smul_eq_mul, Finsupp.single_apply]
      by_cases hvu : u = v
      · subst hvu
        have h1 : u * sw i ≠ u := QOU.BraidKnot.HeckeMurphy.mul_sw_ne u i
        by_cases hasc : u i.castSucc < u i.succ
        · simp [hasc, h1, hne]
        · simp [hasc, h1, hne, Finsupp.add_apply, Finsupp.single_apply]
          ring
      · by_cases hvs : v = u * sw i
        · subst hvs
          have hsw : u * sw i * sw i = u := mul_sw_sw u i
          have hc : (u * sw i) i.castSucc = u i.succ := mul_sw_castSucc u i
          have hs' : (u * sw i) i.succ = u i.castSucc := mul_sw_succ u i
          have hneu : u i.castSucc ≠ u i.succ := fun h => hne (u.injective h)
          by_cases hasc : u i.castSucc < u i.succ
          · have hnasc : ¬ (u * sw i) i.castSucc < (u * sw i) i.succ := by
              rw [hc, hs']; exact not_lt.2 hasc.le
            have hnot : ¬ u i.succ < u i.castSucc := not_lt.2 hasc.le
            have hvu' : u * sw i ≠ u := fun h => hvu h.symm
            simp [hasc, hnasc, hsw, hvu, hvu', hnot, hne, Finsupp.add_apply,
              Finsupp.single_apply]
            ring
          · have hasc' : (u * sw i) i.castSucc < (u * sw i) i.succ := by
              rw [hc, hs']; exact lt_of_le_of_ne (not_lt.1 hasc) (Ne.symm hneu)
            have hlt : u i.succ < u i.castSucc := by rw [← hc, ← hs']; exact hasc'
            have hvu' : u * sw i ≠ u := fun h => hvu h.symm
            simp [hasc, hasc', hsw, hvu, hvu', hlt, hne, Finsupp.single_apply]
        · have h2 : v * sw i ≠ u := fun h => hvs (by rw [← h, mul_sw_sw])
          have hvu' : v ≠ u := fun h => hvu h.symm
          by_cases hv : v i.castSucc < v i.succ
          · simp [hv, h2, hvu', hvs, Ne.symm hvs]
          · simp [hv, h2, hvu', hvs, Ne.symm hvs, Finsupp.add_apply, Finsupp.smul_apply,
              Finsupp.single_apply]

variable [Invertible q]

/-- **A `Q`-eigenvector of `T_i` has coefficients invariant under `u ↦ u s_i`.** -/
theorem orbit_mul_sw_of_eigen (i : Fin n) (z : QOU.Hecke.IwahoriHecke K q n)
    (hz : σ K q n i * z = q • z) (u : Perm (Fin (n + 1))) :
    orbitMap K q n z (u * sw i) = orbitMap K q n z u := by
  have key : ∀ v : Perm (Fin (n + 1)), v i.castSucc < v i.succ →
      orbitMap K q n z (v * sw i) = orbitMap K q n z v := by
    intro v hv
    have h := congrArg (fun g => g v) (congrArg (orbitMap K q n) hz)
    simp only [orbitMap_mul, toEnd_σ, map_smul, Finsupp.smul_apply, smul_eq_mul] at h
    rw [Rs_apply, if_pos hv] at h
    have := congrArg (fun x => ⅟q * x) h
    simpa only [← mul_assoc, invOf_mul_self, one_mul] using this
  by_cases hu : u i.castSucc < u i.succ
  · exact key u hu
  · have hne : u i.castSucc ≠ u i.succ := fun h => castSucc_ne_succ i (u.injective h)
    have hasc : (u * sw i) i.castSucc < (u * sw i) i.succ := by
      rw [mul_sw_castSucc, mul_sw_succ]; exact lt_of_le_of_ne (not_lt.1 hu) (Ne.symm hne)
    have := key (u * sw i) hasc
    rw [mul_sw_sw] at this
    exact this.symm

end Pointwise

/-! ### 2. The first-row Young subgroup -/

section Young

variable {m : ℕ}

/-- A label of `(4, 1^m)` at or beyond `4` sits in a block of its own. -/
theorem index_ne_zero_of_four_le (l : Fin (m + 3 + 1)) (hl : 4 ≤ (l : ℕ)) :
    ((cFirst m).index l : ℕ) ≠ 0 := by
  intro h0
  have := (cFirst m).lt_sizeUpTo_index_succ l
  rw [Fin.val_succ, h0, zero_add, sizeUpTo_one _ (cFirst_length_pos m),
    cFirst_blocksFun_zero] at this
  omega

/-- **`S₄` fixes every label `≥ 4`.** -/
theorem apply_eq_of_mem (u : Perm (Fin (m + 3 + 1))) (hu : u ∈ youngOfComp (cFirst m))
    (l : Fin (m + 3 + 1)) (hl : 4 ≤ (l : ℕ)) : u l = l := by
  rw [mem_youngOfComp] at hu
  have h := hu l
  have hpos : 0 < ((cFirst m).index l : ℕ) := Nat.pos_of_ne_zero (index_ne_zero_of_four_le l hl)
  have hsym : u.symm l = l :=
    eq_of_index_eq_of_blocksFun_one _ (h.trans rfl)
      (by rw [h]; exact cFirst_blocksFun_of_pos m _ hpos)
  calc u l = u (u.symm l) := by rw [hsym]
    _ = l := u.apply_symm_apply l

/-- `S₄` maps the first four labels among themselves. -/
theorem apply_lt_four (u : Perm (Fin (m + 3 + 1))) (hu : u ∈ youngOfComp (cFirst m))
    (k : Fin (m + 3 + 1)) (hk : (k : ℕ) < 4) : (u k : ℕ) < 4 := by
  by_contra h
  have hfix := apply_eq_of_mem u hu (u k) (by omega)
  have := u.injective hfix
  rw [this] at h
  omega

/-- **A nontrivial element of `S₄` has a descent at one of the first three places.** -/
theorem exists_descent (u : Perm (Fin (m + 3 + 1))) (hu : u ∈ youngOfComp (cFirst m))
    (h1 : u ≠ 1) :
    ∃ i : Fin (m + 3), (i : ℕ) < 3 ∧ u i.succ < u i.castSucc := by
  by_contra hno
  push_neg at hno
  have a0 : (u ⟨0, by omega⟩ : ℕ) ≤ u ⟨1, by omega⟩ := hno ⟨0, by omega⟩ (by simp)
  have a1 : (u ⟨1, by omega⟩ : ℕ) ≤ u ⟨2, by omega⟩ := hno ⟨1, by omega⟩ (by simp)
  have a2 : (u ⟨2, by omega⟩ : ℕ) ≤ u ⟨3, by omega⟩ := hno ⟨2, by omega⟩ (by simp)
  have hne : ∀ a b : Fin (m + 3 + 1), a ≠ b → (u a : ℕ) ≠ u b := fun a b hab h =>
    hab (u.injective (Fin.ext h))
  have n01 := hne ⟨0, by omega⟩ ⟨1, by omega⟩ (by simp [Fin.ext_iff])
  have n12 := hne ⟨1, by omega⟩ ⟨2, by omega⟩ (by simp [Fin.ext_iff])
  have n23 := hne ⟨2, by omega⟩ ⟨3, by omega⟩ (by simp [Fin.ext_iff])
  have b3 := apply_lt_four u hu ⟨3, by omega⟩ (by simp)
  apply h1
  refine Equiv.ext fun l => ?_
  simp only [Equiv.Perm.coe_one, id_eq]
  by_cases hl : (l : ℕ) < 4
  · apply Fin.ext
    have e0 : (u ⟨0, by omega⟩ : ℕ) = 0 := by omega
    have e1 : (u ⟨1, by omega⟩ : ℕ) = 1 := by omega
    have e2 : (u ⟨2, by omega⟩ : ℕ) = 2 := by omega
    have e3 : (u ⟨3, by omega⟩ : ℕ) = 3 := by omega
    obtain ⟨l, hl'⟩ := l
    simp only at hl ⊢
    interval_cases l
    · exact e0
    · exact e1
    · exact e2
    · exact e3
  · exact apply_eq_of_mem u hu l (by omega)

end Young

/-! ### 3. Constancy on `S₄` -/

section Constancy

variable {m : ℕ} {K : Type*} [CommRing K] (q : K) [Invertible q]

/-- **A left `S₄`-invariant element has the same coefficient at every `u ∈ S₄`.** -/
theorem orbit_eq_one_of_eigen (z : QOU.Hecke.IwahoriHecke K q (m + 3))
    (hz : ∀ i : Fin (m + 3), (i : ℕ) < 3 → σ K q (m + 3) i * z = q • z)
    (u : Perm (Fin (m + 3 + 1))) (hu : u ∈ youngOfComp (cFirst m)) :
    orbitMap K q (m + 3) z u = orbitMap K q (m + 3) z 1 := by
  induction hlen : (permCoxeterSystem (m + 3)).length u using Nat.strong_induction_on
    generalizing u with
  | _ k ih =>
  by_cases h1 : u = 1
  · rw [h1]
  · obtain ⟨i, hi, hdesc⟩ := exists_descent u hu h1
    have hsw : u * sw i ∈ youngOfComp (cFirst m) :=
      mul_mem hu (QOU.BraidKnot.CompositionMurphy.mem_youngOfComp_sw.2 (by
        -- `i` and `i + 1` both lie in the first block
        have hpos := cFirst_length_pos m
        have e1 := index_eq_zero_of_lt (cFirst m) hpos i.castSucc
          (by rw [cFirst_blocksFun_zero]; simp; omega)
        have e2 := index_eq_zero_of_lt (cFirst m) hpos i.succ
          (by rw [cFirst_blocksFun_zero]; simp; omega)
        exact Fin.ext (e1.trans e2.symm)))
    have hlt : (permCoxeterSystem (m + 3)).length (u * sw i) < k := by
      have hup : (permCoxeterSystem (m + 3)).length (u * sw i * Equiv.swap i.castSucc i.succ)
          = (permCoxeterSystem (m + 3)).length (u * sw i) + 1 :=
        (QOU.Hecke.Inversions.length_mul_swap_eq_succ_iff (u * sw i) i).2 (by
          rw [mul_sw_castSucc, mul_sw_succ]; exact hdesc)
      have : u * sw i * Equiv.swap i.castSucc i.succ = u := mul_sw_sw u i
      rw [this] at hup
      omega
    rw [← orbit_mul_sw_of_eigen q i z (hz i hi) u]
    exact ih _ hlt (u * sw i) hsw rfl

/-- **`z = c · x₄`** for a left `S₄`-invariant `z` supported on `S₄`, with `c` its coefficient
at the identity. -/
theorem eq_smul_xFirst_of_eigen (z : QOU.Hecke.IwahoriHecke K q (m + 3))
    (hz : ∀ i : Fin (m + 3), (i : ℕ) < 3 → σ K q (m + 3) i * z = q • z)
    (hsupp : ∀ u, u ∉ youngOfComp (cFirst m) → orbitMap K q (m + 3) z u = 0) :
    z = orbitMap K q (m + 3) z 1 • xComp K q (cFirst m) := by
  refine orbitMap_injective K q (m + 3) (Finsupp.ext fun u => ?_)
  rw [map_smul, Finsupp.smul_apply, xComp, QOU.BraidKnot.HeckeMurphy.murphySum, map_sum]
  simp only [orbitMap_Tw, Finsupp.finset_sum_apply, Finsupp.single_apply, smul_eq_mul]
  rw [Finset.sum_ite_eq']
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  by_cases hu : u ∈ youngOfComp (cFirst m)
  · rw [if_pos hu, mul_one, orbit_eq_one_of_eigen q z hz u hu]
  · rw [if_neg hu, mul_zero, hsupp u hu]

end Constancy

end QOU.BraidKnot.HeckeFirstRowInvariant
