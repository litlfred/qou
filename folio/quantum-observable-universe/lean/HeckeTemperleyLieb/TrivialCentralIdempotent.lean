import HeckeTemperleyLieb.HeckeMurphy
import HeckeTemperleyLieb.HeckeSpanning
import HeckeTemperleyLieb.PermLength

/-!
# The trivial-block central idempotent of `H_{n+1}(q)`, over a commutative ring (bean `qou-7028`)

Bean `qou-7028` asks for the idempotency `e² = e` of the central idempotent of `H_4(q)`, proved
sorry-free. This file proves it for **every** rank, over a commutative ring, for the
trivial-block idempotent

```
e = P(q)⁻¹ · x,      x = Σ_{w ∈ S_{n+1}} T_w,      P(q) = Σ_{w ∈ S_{n+1}} q^{ℓ(w)},
```

in `QOU.Hecke.IwahoriHecke K q n = H_{n+1}(q)` (Iwahori normalisation `(σ_i − q)(σ_i + 1) = 0`).
The inverse of the Poincaré polynomial is a named hypothesis `P(q) · pinv = 1` (§7c ring-first:
the division is the only non-ring step, and it is carried as data, not as a field instance).

## Proof

1. `σ_i · x = q · x = x · σ_i` for every generator — `HeckeMurphy.σ_mul_murphySum` and
   `murphySum_mul_σ` with `S = S_{n+1}`, which is closed under both multiplications by `s_i`.
2. Hence `T_w · x = q^{ℓ(w)} · x`, by induction along the reduced word defining `T_w`
   (`TwOf_mul_x`), and `x · x = Σ_w T_w · x = P(q) · x` (`x_mul_x`).
3. `x` commutes with every generator, and the generators generate (`HeckeSpanning.adjoin_range_σ`),
   so `x` is central (`x_mem_center`).
4. `e := pinv · x`: `e² = pinv² P x = pinv x = e` (`e_mul_e`), central (`e_mem_center`),
   `σ_i e = q e` (`σ_mul_e`), and `e ≠ 0` over a nontrivial ring (`e_ne_zero`, from the
   linear independence of the `T_w`: the coefficient of `T_1` in `e` is `pinv ≠ 0`).

At rank four (`n = 3`, `H_4(q)`), `P(q) = (1 + q)(1 + q + q²)(1 + q + q² + q³)` (`poincare_three`,
from the `S_4` length distribution `1, 3, 5, 6, 5, 3, 1`), so `H4_e_mul_e` states the bean's
target with exactly that hypothesis.

## Scope

This is the idempotent of the trivial block `λ = (n+1)`. The other central idempotents of
`H_4(q)` are not constructed here; the `(3,1)` and `(2,1,1)` block idempotents and their
idempotency are proved in the `H₄` normal-form model (`QOU.MTower.H4Blocks.E31_idem`,
`E211_idem`, `CommRing`, the denominators `D_λ` units). The sign-block twin is the image of this
one under `σ_i ↦ q − 1 − σ_i` and is not stated here.

Base ring (§7c): `[CommRing K]`, `q : K` arbitrary, `pinv` a named inverse of `P(q)`.
Nothing archimedean, no measured values.

-- Ref: [geckpfeiffer2000] https://doi.org/10.1093/oso/9780198502500.001.0001 (§8.1: the index
--   representation and the trivial idempotent `Σ T_w / P_W(q)`)
-- Ref: [mathas1999] Iwahori–Hecke algebras and Schur algebras of the symmetric group, AMS ULS 15,
--   Lemma 3.2 (`T_w x_λ = q^{ℓ(w)} x_λ` for `w ∈ S_λ`)
-/

set_option autoImplicit false

namespace QOU.BraidKnot.TrivialCentralIdempotent

open QOU.Hecke.TwBasis QOU.BraidKnot.HeckeMurphy
open QOU.Hecke.SymmetricCoxeter (permCoxeterSystem)
open QOU.Hecke.IwahoriHecke (σ)

variable (K : Type*) [CommRing K] (q : K) (n : ℕ)

/-- The full symmetriser `x = Σ_{w ∈ S_{n+1}} T_w`. -/
noncomputable def x : QOU.Hecke.IwahoriHecke K q n := murphySum K q n Finset.univ

/-- The Poincaré polynomial of `S_{n+1}` evaluated at `q`: `P(q) = Σ_w q^{ℓ(w)}`. -/
noncomputable def poincare : K :=
  ∑ w : Equiv.Perm (Fin (n + 1)), q ^ (permCoxeterSystem n).length w

theorem σ_mul_x (i : Fin n) : σ K q n i * x K q n = q • x K q n :=
  σ_mul_murphySum K q n i _ (fun _ _ => Finset.mem_univ _)

theorem x_mul_σ (i : Fin n) : x K q n * σ K q n i = q • x K q n :=
  murphySum_mul_σ K q n i _ (fun _ _ => Finset.mem_univ _)

/-- Along any word, the product of the generators acts on `x` by `q^{length}`. -/
theorem foldl_mul_x (ω : List (Fin n)) (h : QOU.Hecke.IwahoriHecke K q n) (c : K)
    (hh : h * x K q n = c • x K q n) :
    ω.foldl (fun a i => σ K q n i * a) h * x K q n = (q ^ ω.length * c) • x K q n := by
  induction ω generalizing h c with
  | nil => simpa using hh
  | cons i ω ih =>
      rw [List.foldl_cons]
      have hstep : σ K q n i * h * x K q n = (q * c) • x K q n := by
        rw [mul_assoc, hh, mul_smul_comm, σ_mul_x, smul_smul, mul_comm c q]
      rw [ih _ _ hstep, List.length_cons, pow_succ, mul_assoc]

/-- **`T_w · x = q^{ℓ(w)} · x`.** -/
theorem Tw_mul_x (w : Equiv.Perm (Fin (n + 1))) :
    Tw K q n w * x K q n = q ^ (permCoxeterSystem n).length w • x K q n := by
  have hlen : (reducedWord n w).length = (permCoxeterSystem n).length w := by
    have hred := reducedWord_isReduced n w
    rw [CoxeterSystem.IsReduced, wordProd_reducedWord] at hred
    exact hred.symm
  rw [Tw, TwOf, foldl_mul_x K q n _ 1 1 (by simp), mul_one, hlen]

/-- **`x² = P(q) · x`** — the symmetriser is a quasi-idempotent with scalar the Poincaré
polynomial. -/
theorem x_mul_x : x K q n * x K q n = poincare K q n • x K q n := by
  have hx : x K q n = ∑ w : Equiv.Perm (Fin (n + 1)), Tw K q n w := rfl
  nth_rewrite 1 [hx]
  rw [Finset.sum_mul]
  rw [Finset.sum_congr rfl fun w _ => Tw_mul_x K q n w, poincare, Finset.sum_smul]

/-- **`x` is central.** It commutes with every generator, and the generators generate. -/
theorem x_mem_center (a : QOU.Hecke.IwahoriHecke K q n) : a * x K q n = x K q n * a := by
  have hle : Algebra.adjoin K (Set.range (σ K q n))
      ≤ Subalgebra.centralizer K {x K q n} := by
    rw [Algebra.adjoin_le_iff]
    rintro _ ⟨i, rfl⟩
    show σ K q n i ∈ Subalgebra.centralizer K {x K q n}
    rw [Subalgebra.mem_centralizer_iff]
    intro y hy
    rw [Set.mem_singleton_iff] at hy
    subst hy
    rw [σ_mul_x, x_mul_σ]
  rw [QOU.Hecke.IwahoriHecke.adjoin_range_σ] at hle
  have ha : a ∈ Subalgebra.centralizer K {x K q n} := hle Algebra.mem_top
  rw [Subalgebra.mem_centralizer_iff] at ha
  exact (ha _ rfl).symm

variable {K q n}

/-- The trivial-block central idempotent `e = pinv · x`, `pinv` a named inverse of `P(q)`. -/
noncomputable def e (pinv : K) : QOU.Hecke.IwahoriHecke K q n := pinv • x K q n

/-- **`e² = e`**, over any commutative ring in which the Poincaré polynomial is invertible. -/
theorem e_mul_e {pinv : K} (hP : poincare K q n * pinv = 1) :
    e (q := q) (n := n) pinv * e pinv = e pinv := by
  rw [e, smul_mul_smul_comm, x_mul_x, smul_smul, mul_assoc, mul_comm pinv (poincare K q n), hP,
    mul_one]

/-- **`e` is central.** -/
theorem e_mem_center (pinv : K) (a : QOU.Hecke.IwahoriHecke K q n) :
    a * e pinv = e pinv * a := by
  rw [e, mul_smul_comm, smul_mul_assoc, x_mem_center]

/-- `e` spans the trivial block: `σ_i · e = q · e`. -/
theorem σ_mul_e (pinv : K) (i : Fin n) : σ K q n i * e pinv = q • e (q := q) (n := n) pinv := by
  rw [e, mul_smul_comm, σ_mul_x, smul_comm]

/-- The coefficient of `T_1` in `x` is `1`, so `x ≠ 0` over a nontrivial ring. -/
theorem orbitMap_x_one : orbitMap K q n (x K q n) 1 = 1 := by
  have hx : x K q n = ∑ w : Equiv.Perm (Fin (n + 1)), Tw K q n w := rfl
  rw [hx, map_sum, Finset.sum_apply']
  simp only [orbitMap_Tw, Finsupp.single_apply]
  rw [Finset.sum_ite_eq' Finset.univ (1 : Equiv.Perm (Fin (n + 1))) (fun _ => (1 : K))]
  simp

/-- **`e ≠ 0`** when the ring is nontrivial: the idempotent is not the trivial one. -/
theorem e_ne_zero [Nontrivial K] {pinv : K} (hP : poincare K q n * pinv = 1) :
    e (q := q) (n := n) pinv ≠ 0 := by
  intro h0
  have hc : orbitMap K q n (e (q := q) (n := n) pinv) 1 = pinv := by
    rw [e, map_smul, Finsupp.smul_apply, orbitMap_x_one, smul_eq_mul, mul_one]
  rw [h0, map_zero, Finsupp.zero_apply] at hc
  rw [← hc, mul_zero] at hP
  exact zero_ne_one hP

/-! ## Rank four: `H_4(q)` -/

open QOU.Hecke.Inversions in
/-- The `S_4` length distribution `1, 3, 5, 6, 5, 3, 1`, by inversion count. -/
theorem s4_invCount_card :
    ((Finset.univ.filter fun w : Equiv.Perm (Fin 4) => invCount w = 0).card = 1) ∧
    ((Finset.univ.filter fun w : Equiv.Perm (Fin 4) => invCount w = 1).card = 3) ∧
    ((Finset.univ.filter fun w : Equiv.Perm (Fin 4) => invCount w = 2).card = 5) ∧
    ((Finset.univ.filter fun w : Equiv.Perm (Fin 4) => invCount w = 3).card = 6) ∧
    ((Finset.univ.filter fun w : Equiv.Perm (Fin 4) => invCount w = 4).card = 5) ∧
    ((Finset.univ.filter fun w : Equiv.Perm (Fin 4) => invCount w = 5).card = 3) ∧
    ((Finset.univ.filter fun w : Equiv.Perm (Fin 4) => invCount w = 6).card = 1) := by
  decide

open QOU.Hecke.Inversions in
/-- **`P_{S_4}(q) = (1 + q)(1 + q + q²)(1 + q + q² + q³)`.** -/
theorem poincare_three :
    poincare K q 3 = (1 + q) * (1 + q + q ^ 2) * (1 + q + q ^ 2 + q ^ 3) := by
  have h1 : poincare K q 3 = ∑ w : Equiv.Perm (Fin 4), q ^ invCount w := by
    rw [poincare]
    exact Finset.sum_congr rfl fun w _ => by rw [length_eq_invCount]
  rw [h1]
  have hmaps : ∀ w ∈ (Finset.univ : Finset (Equiv.Perm (Fin 4))),
      invCount w ∈ Finset.range 7 := by decide
  rw [← Finset.sum_fiberwise_of_maps_to hmaps (fun w => q ^ invCount w)]
  have hfib : ∀ k ∈ Finset.range 7,
      (∑ w ∈ (Finset.univ : Finset (Equiv.Perm (Fin 4))).filter (fun w => invCount w = k),
          q ^ invCount w)
        = ((Finset.univ : Finset (Equiv.Perm (Fin 4))).filter
            (fun w => invCount w = k)).card • q ^ k := by
    intro k _
    rw [Finset.sum_congr rfl (fun w hw => by rw [(Finset.mem_filter.mp hw).2]),
      Finset.sum_const]
  rw [Finset.sum_congr rfl hfib]
  obtain ⟨c0, c1, c2, c3, c4, c5, c6⟩ := s4_invCount_card
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, c0, c1, c2, c3, c4, c5, c6]
  simp only [nsmul_eq_mul]
  push_cast
  ring

/-- **Bean `qou-7028`: the central idempotent of `H_4(q)` is idempotent.** Over any commutative
ring in which `(1 + q)(1 + q + q²)(1 + q + q² + q³)` has an inverse `pinv`, the trivial-block
central idempotent `e = pinv · Σ_{w ∈ S_4} T_w` satisfies `e² = e`, is central, and is nonzero
when `K` is nontrivial. -/
theorem H4_e_mul_e {pinv : K}
    (hP : (1 + q) * (1 + q + q ^ 2) * (1 + q + q ^ 2 + q ^ 3) * pinv = 1) :
    e (q := q) (n := 3) pinv * e pinv = e pinv ∧
      (∀ a : QOU.Hecke.IwahoriHecke K q 3, a * e pinv = e pinv * a) := by
  rw [← poincare_three] at hP
  exact ⟨e_mul_e hP, e_mem_center pinv⟩

end QOU.BraidKnot.TrivialCentralIdempotent
