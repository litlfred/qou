/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import BraidKnotOctonion.QuantumGLActionEnd

/-!
# `raiseE` and `lowerE` are Jantzen-coproduct images, on operators

The operator form of Jantzen's coproduct on `V^{⊗n}` (formerly the coordinate file
`QuantumGLJantzen`, now in the Recycle Bin), over a commutative ring with `q · qi = 1`, with no
coordinate matrices. Jantzen's coproduct (Lectures on Quantum Groups, §3.1) is
`Δ(E) = E ⊗ 1 + K ⊗ E`, `Δ(F) = F ⊗ K⁻¹ + 1 ⊗ F`, `Δ(K) = K ⊗ K`; its iteration on a letter
move `X : e_u ↦ e_v` is `jDeltaE u v B K = Σ_s K^{⊗s} ⊗ X ⊗ B^{⊗(n−s−1)}`.

* `raiseE_eq_jDeltaE`: `raiseE i = Δ⁽ⁿ⁾(F_i)`, exactly.
* `lowerE_eq_smul_cartanE_mul_jDeltaE`: `lowerE i = q · Δ⁽ⁿ⁾(K_i)⁻¹ · Δ⁽ⁿ⁾(E_i)`.
* `jDeltaE_E_eq`: `Δ⁽ⁿ⁾(E_i) = qi · Δ⁽ⁿ⁾(K_i) · lowerE i`.
* `cartanE_kK_mul_cartanE_kap`: `Δ⁽ⁿ⁾(K_i)` and `Δ⁽ⁿ⁾(K_i)⁻¹` are inverse Cartan operators.

Reference: J. C. Jantzen, Lectures on Quantum Groups, AMS GSM 6 (1996), §3.1.
-/

namespace QOU.SchurWeyl.QuantumGLEnd

open QOU.IwahoriHecke.TensorEmbedGLEnd

variable {R : Type*} [CommRing R] {d n : ℕ}

/-- The Cartan weight of `K_i = q^{ε_i − ε_{i+1}}`: `q` on `e_i`, `qi` on `e_j`, `1` elsewhere.
Its pointwise inverse is the tail weight `kap q qi i j`. -/
def kK (q qi : R) (i j : Fin d) (x : Fin d) : R := if x = i then q else if x = j then qi else 1

theorem kK_mul_kap {q qi : R} (hqi : q * qi = 1) {i j : Fin d} (hij : i ≠ j) (x : Fin d) :
    kK q qi i j x * kap q qi i j x = 1 := by
  unfold kK kap
  by_cases hi : x = i
  · subst hi; simp [hij, hqi]
  · by_cases hj : x = j
    · subst hj; simp [hi, mul_comm, hqi]
    · simp [hi, hj]

theorem prod_Iio_eq (s : Fin n) (f : Fin n → R) :
    ∏ k ∈ Finset.Iio s, f k = ∏ k, if k < s then f k else 1 := by
  rw [← Finset.prod_filter]
  congr 1
  ext k
  simp

theorem prod_Ioi_eq (s : Fin n) (f : Fin n → R) :
    ∏ k ∈ Finset.Ioi s, f k = ∏ k, if s < k then f k else 1 := by
  rw [← Finset.prod_filter]
  congr 1
  ext k
  simp

/-- `K` on every site before `s`, the move `e_u ↦ e_v` at `s`, `B` on every later site. -/
noncomputable def jTermE (u v : Fin d) (B K : Fin d → R) (s : Fin n) :
    Module.End R ((Fin n → Fin d) → R) :=
  (Pi.basisFun R _).constr R fun b =>
    if b s = u then
      ((∏ k ∈ Finset.Iio s, K (b k)) * ∏ k ∈ Finset.Ioi s, B (b k)) • δ (Function.update b s v)
    else 0

theorem jTermE_δ (u v : Fin d) (B K : Fin d → R) (s : Fin n) (b : Fin n → Fin d) :
    jTermE u v B K s (δ b) =
      if b s = u then
        ((∏ k ∈ Finset.Iio s, K (b k)) * ∏ k ∈ Finset.Ioi s, B (b k)) • δ (Function.update b s v)
      else 0 := by
  rw [jTermE, show (δ b : _ → R) = Pi.basisFun R _ b from (Pi.basisFun_apply R _ b).symm,
    Module.Basis.constr_basis]

/-- **The iterated coproduct** `Δ⁽ⁿ⁾(X) = Σ_s K^{⊗s} ⊗ X ⊗ B^{⊗(n−s−1)}` of the letter move
`X : e_u ↦ e_v`, for `Δ(X) = X ⊗ B + K ⊗ X`. -/
noncomputable def jDeltaE (u v : Fin d) (B K : Fin d → R) : Module.End R ((Fin n → Fin d) → R) :=
  ∑ s, jTermE u v B K s

theorem cartanE_mul_cartanE (c c' : Fin d → R) :
    (cartanE c : Module.End R ((Fin n → Fin d) → R)) * cartanE c' = cartanE fun x => c x * c' x := by
  apply ext_δ
  intro a
  rw [Module.End.mul_apply, cartanE_δ, map_smul, cartanE_δ, cartanE_δ, smul_smul,
    ← Finset.prod_mul_distrib]
  congr 1
  exact Finset.prod_congr rfl fun _ _ => mul_comm _ _

/-- `Δ⁽ⁿ⁾(K_i) · Δ⁽ⁿ⁾(K_i)⁻¹ = 1`. -/
theorem cartanE_kK_mul_cartanE_kap {q qi : R} (hqi : q * qi = 1) {i j : Fin d} (hij : i ≠ j) :
    (cartanE (kK q qi i j) : Module.End R ((Fin n → Fin d) → R))
      * cartanE (kap q qi i j) = 1 := by
  rw [cartanE_mul_cartanE]
  apply ext_δ
  intro a
  have h : ∀ x, kK q qi i j x * kap q qi i j x = 1 := kK_mul_kap hqi hij
  simp only [cartanE_δ, h, Finset.prod_const_one, one_smul, Module.End.one_apply]

/-- **`E_i`-raising as Jantzen's `Δ⁽ⁿ⁾(F_i)`**, `Δ(F) = F ⊗ K⁻¹ + 1 ⊗ F`. -/
theorem raiseE_eq_jDeltaE (q qi : R) (i j : Fin d) :
    (raiseE q qi i j : Module.End R ((Fin n → Fin d) → R))
      = jDeltaE i j (kap q qi i j) (fun _ => 1) := by
  unfold raiseE siteOpE jDeltaE
  refine Finset.sum_congr rfl fun s _ => ext_δ fun b => ?_
  rw [siteTermE_δ, jTermE_δ, Finset.prod_const_one, one_mul]

/-- **`lowerE i = q · Δ⁽ⁿ⁾(K_i)⁻¹ · Δ⁽ⁿ⁾(E_i)`** for Jantzen's `Δ(E) = E ⊗ 1 + K ⊗ E`. -/
theorem lowerE_eq_smul_cartanE_mul_jDeltaE {q qi : R} (hqi : q * qi = 1) {i j : Fin d}
    (hij : i ≠ j) :
    (lowerE q qi i j : Module.End R ((Fin n → Fin d) → R))
      = q • (cartanE (kap q qi i j) * jDeltaE j i (fun _ => 1) (kK q qi i j)) := by
  unfold lowerE siteOpE jDeltaE
  rw [Finset.mul_sum, Finset.smul_sum]
  refine Finset.sum_congr rfl fun s _ => ext_δ fun b => ?_
  rw [siteTermE_δ, LinearMap.smul_apply, Module.End.mul_apply, jTermE_δ]
  by_cases hb : b s = j
  · rw [if_pos hb, if_pos hb, map_smul, cartanE_δ, smul_smul, smul_smul, Finset.prod_const_one,
      mul_one]
    congr 1
    rw [prod_Iio_eq, prod_Ioi_eq]
    have key : ∀ k, kap q qi i j (Function.update b s i k) *
        (if k < s then kK q qi i j (b k) else 1)
        = (if k = s then qi else 1) * (if s < k then kap q qi i j (b k) else 1) := by
      intro k
      rcases lt_trichotomy k s with h | rfl | h
      · rw [Function.update_of_ne h.ne, if_pos h, if_neg h.ne, if_neg (not_lt.mpr h.le), mul_comm]
        have := kK_mul_kap hqi hij (b k)
        simp only [kap] at this ⊢
        rw [this, one_mul]
      · rw [Function.update_self, if_neg (lt_irrefl _), if_pos rfl, if_neg (lt_irrefl _)]
        unfold kap; simp [hij]
      · rw [Function.update_of_ne h.ne', if_neg (not_lt.mpr h.le), if_neg h.ne', if_pos h,
          mul_one, one_mul]
    symm
    rw [mul_assoc, mul_comm (∏ k, if k < s then _ else _), ← Finset.prod_mul_distrib,
      Finset.prod_congr rfl (fun k _ => key k), Finset.prod_mul_distrib,
      Finset.prod_ite_eq' Finset.univ s (fun _ => qi), if_pos (Finset.mem_univ s), ← mul_assoc,
      hqi, one_mul]
  · rw [if_neg hb, if_neg hb, map_zero, smul_zero]

/-- **`Δ⁽ⁿ⁾(E_i) = qi · Δ⁽ⁿ⁾(K_i) · lowerE i`.** -/
theorem jDeltaE_E_eq {q qi : R} (hqi : q * qi = 1) {i j : Fin d} (hij : i ≠ j) :
    (jDeltaE j i (fun _ => 1) (kK q qi i j) : Module.End R ((Fin n → Fin d) → R))
      = qi • (cartanE (kK q qi i j) * lowerE q qi i j) := by
  rw [lowerE_eq_smul_cartanE_mul_jDeltaE hqi hij, mul_smul_comm, ← mul_assoc,
    cartanE_kK_mul_cartanE_kap hqi hij, one_mul, smul_smul, mul_comm qi q, hqi, one_smul]

end QOU.SchurWeyl.QuantumGLEnd
