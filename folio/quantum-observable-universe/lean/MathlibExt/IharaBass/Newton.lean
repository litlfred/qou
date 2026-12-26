/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.IharaBass.WalkCount
import Mathlib.Algebra.Polynomial.Taylor

/-!
# Newton's identities for the Ihara determinant

Write `det(1 − uB) = Σ_m c_m u^m` (the reciprocal Ihara zeta function) and let `N_k` be the number
of closed non-backtracking walks of length `k` (`trace_hashimoto_pow`). Then for every `m ≥ 1`

`m · c_m + Σ_{k=1}^{m} c_{m−k} · N_k = 0`

over any commutative ring (`ihara_newton`). The coefficients of `det(1 − uB)` are therefore
determined recursively by the walk counts, with no logarithm and no division.

## Proof, in `Module.End` form

Let `P(u) = det(1 − uB)`. Taylor's formula gives `P(u + Y) = P(u) + Y P′(u) + O(Y²)`, and
`1 − (u + Y)B = (1 − uB) − Y B`. Modulo `u^{m+1}` the operator `1 − uB` has the explicit inverse
`U = Σ_{k ≤ m} (uB)^k`, so `((1 − uB) − Y B) U = 1 − Y BU` and `det U · P = 1` there. The coefficient
of `Y` in `det(1 − Y BU)` is `−tr(BU) = −Σ_{k ≤ m} u^k tr(B^{k+1})`. Comparing coefficients of `Y`
gives `P′ ≡ −P · Σ_{k ≤ m} N_{k+1} u^k (mod u^{m+1})`, which is the identity.

The only coordinate facts used are that the determinant commutes with a change of ring
(`det_intertwines`) and that the coefficient of `Y` in `det(1 + Y g)` is `tr g`, both in the bridge.
-/

namespace IharaBass

open Polynomial

variable {ι : Type*}

section Intertwines

variable {S S' : Type*} [CommRing S] [CommRing S'] {φ : S →+* S'}

theorem intertwines_one : Intertwines (ι := ι) φ 1 1 := fun _ => rfl

theorem Intertwines.add {f g : Module.End S (ι → S)} {f' g' : Module.End S' (ι → S')}
    (hf : Intertwines φ f f') (hg : Intertwines φ g g') : Intertwines φ (f + g) (f' + g') := by
  intro x; funext i; simp [hf x, hg x]

theorem Intertwines.neg {f : Module.End S (ι → S)} {f' : Module.End S' (ι → S')}
    (hf : Intertwines φ f f') : Intertwines φ (-f) (-f') := by
  intro x; funext i; simp [hf x]

theorem Intertwines.sub {f g : Module.End S (ι → S)} {f' g' : Module.End S' (ι → S')}
    (hf : Intertwines φ f f') (hg : Intertwines φ g g') : Intertwines φ (f - g) (f' - g') := by
  simpa [sub_eq_add_neg] using hf.add hg.neg

theorem Intertwines.mul {f g : Module.End S (ι → S)} {f' g' : Module.End S' (ι → S')}
    (hf : Intertwines φ f f') (hg : Intertwines φ g g') : Intertwines φ (f * g) (f' * g') := by
  intro x; simp only [Module.End.mul_apply, hg x, hf (g x)]

theorem Intertwines.smul {f : Module.End S (ι → S)} {f' : Module.End S' (ι → S')}
    (hf : Intertwines φ f f') (c : S) : Intertwines φ (c • f) (φ c • f') := by
  intro x; funext i; simp [hf x]

theorem Intertwines.pow {f : Module.End S (ι → S)} {f' : Module.End S' (ι → S')}
    (hf : Intertwines φ f f') (n : ℕ) : Intertwines φ (f ^ n) (f' ^ n) := by
  induction n with
  | zero => exact intertwines_one
  | succ n ih => rw [pow_succ, pow_succ]; exact ih.mul hf

theorem Intertwines.sum {κ : Type*} (s : Finset κ) {f : κ → Module.End S (ι → S)}
    {f' : κ → Module.End S' (ι → S')} (hf : ∀ k, Intertwines φ (f k) (f' k)) :
    Intertwines φ (∑ k ∈ s, f k) (∑ k ∈ s, f' k) := by
  intro x; funext i
  simp only [Function.comp_apply, LinearMap.coeFn_sum, Finset.sum_apply, map_sum]
  exact Finset.sum_congr rfl fun k _ => congrFun (hf k x) i

theorem smul_pow_end {M : Type*} [AddCommGroup M] [Module S M] (c : S) (f : Module.End S M)
    (k : ℕ) : (c • f) ^ k = c ^ k • f ^ k := by
  induction k with
  | zero => simp
  | succ k ih => rw [pow_succ, ih, pow_succ, pow_succ, smul_mul_smul_comm]

end Intertwines

variable {R : Type*} [CommRing R] {V E : Type*} [Fintype V] [DecidableEq V] [Fintype E]
  [DecidableEq E]

namespace Graph

variable (G : Graph V E)

omit [Fintype V] in
theorem intertwines_hashimoto {S S' : Type*} [CommRing S] [CommRing S'] (φ : S →+* S') :
    Intertwines φ (G.hashimoto S) (G.hashimoto S') := by
  intro x; funext e
  simp only [Function.comp_apply, hashimoto_apply_ite, map_sum]
  refine Finset.sum_congr rfl fun f _ => ?_
  split_ifs <;> simp

/-- The number of closed non-backtracking walks of length `k`. -/
def walkCount (k : ℕ) : ℕ :=
  (Finset.univ.filter fun w : Fin (k + 1) → E => w 0 = w (Fin.last k) ∧ G.IsNBWalk w).card

omit [Fintype V] in
set_option maxHeartbeats 1000000 in
/-- **Newton's identities, as a congruence.** With `P = det(1 − uB)` in `R[u]`,
`P′ + P · Σ_{k ≤ m} N_{k+1} u^k ≡ 0 (mod u^{m+1})`. -/
theorem ihara_newton_dvd (m : ℕ) :
    (X : R[X]) ^ (m + 1) ∣
      derivative (LinearMap.det (1 - (X : R[X]) • G.hashimoto R[X])) +
        LinearMap.det (1 - (X : R[X]) • G.hashimoto R[X]) *
          ∑ k ∈ Finset.range (m + 1), (X : R[X]) ^ k * (G.walkCount (k + 1) : R[X]) := by
  set T1 := G.hashimoto R[X] with hT1
  set P := LinearMap.det (1 - (X : R[X]) • T1) with hP
  set Sw := ∑ k ∈ Finset.range (m + 1), (X : R[X]) ^ k * (G.walkCount (k + 1) : R[X]) with hSw
  -- the truncation ring
  set I : Ideal R[X] := Ideal.span {(X : R[X]) ^ (m + 1)} with hI
  set π : R[X] →+* R[X] ⧸ I := Ideal.Quotient.mk I with hπ
  have hπX : π X ^ (m + 1) = 0 := by
    rw [← map_pow, hπ, Ideal.Quotient.eq_zero_iff_mem]; exact Ideal.subset_span rfl
  -- Taylor shift `u ↦ u + Y`, in `R[u][Y]`
  set φ1 : R[X] →+* R[X][X] := (compRingHom (X + C X)).comp (mapRingHom C) with hφ1
  have hφ1X : φ1 X = (X : R[X][X]) + C (X : R[X]) := by simp [hφ1]
  set T2 := G.hashimoto R[X][X] with hT2
  have h1 : LinearMap.det (1 - ((X : R[X][X]) + C (X : R[X])) • T2) = φ1 P := by
    have := (intertwines_one (ι := E)).sub ((G.intertwines_hashimoto φ1).smul (X : R[X]))
    rw [hφ1X] at this
    exact det_intertwines this
  have hcoeff1 : (φ1 P).coeff 1 = derivative P := by
    simp only [hφ1, RingHom.comp_apply, coe_mapRingHom, coe_compRingHom_apply]
    rw [← taylor_apply, taylor_coeff_one, derivative_map, eval_map, eval₂_C_X]
  -- the truncated inverse of `1 − uB`
  set a : Module.End R[X][X] (E → R[X][X]) := C (X : R[X]) • T2 with ha
  set U2 := ∑ k ∈ Finset.range (m + 1), a ^ k with hU2
  have h2 : (1 - ((X : R[X][X]) + C (X : R[X])) • T2) * U2 = 1 - a ^ (m + 1) - (X : R[X][X]) • (T2 * U2) := by
    have e : (1 : Module.End R[X][X] (E → R[X][X])) - ((X : R[X][X]) + C (X : R[X])) • T2 = (1 - a) - (X : R[X][X]) • T2 := by
      rw [ha, add_smul]; abel
    have hg : (1 - a) * U2 = 1 - a ^ (m + 1) := mul_neg_geom_sum a (m + 1)
    rw [e, show (1 - a - (X : R[X][X]) • T2) * U2 = (1 - a) * U2 - (X : R[X][X]) • (T2 * U2) from
      LinearMap.ext fun _ => rfl, hg]
  set U1 := ∑ k ∈ Finset.range (m + 1), ((X : R[X]) • T1) ^ k with hU1
  have hU : Intertwines (C : R[X] →+* R[X][X]) U1 U2 :=
    Intertwines.sum _ fun k => ((G.intertwines_hashimoto C).smul (X : R[X])).pow k
  set d := LinearMap.det U1 with hd
  have hdU : LinearMap.det U2 = C d := det_intertwines hU
  -- reduce modulo `u^{m+1}`
  set PI : R[X][X] →+* (R[X] ⧸ I)[X] := mapRingHom π with hPI
  have hPIC : PI (C X) = C (π X) := by simp [hPI]
  have hPIX : PI X = X := by simp [hPI]
  set T3 := G.hashimoto (R[X] ⧸ I)[X] with hT3
  set a3 : Module.End (R[X] ⧸ I)[X] (E → (R[X] ⧸ I)[X]) := C (π X) • T3 with ha3
  set U3 := ∑ k ∈ Finset.range (m + 1), a3 ^ k with hU3
  have hia : Intertwines PI a a3 := by
    have := (G.intertwines_hashimoto PI).smul (C (X : R[X])); rwa [hPIC] at this
  have hU23 : Intertwines PI U2 U3 := Intertwines.sum _ fun k => hia.pow k
  have h3 : Intertwines PI (1 - a ^ (m + 1) - (X : R[X][X]) • (T2 * U2))
      (1 - a3 ^ (m + 1) - PI X • (T3 * U3)) :=
    (intertwines_one.sub (hia.pow (m + 1))).sub (((G.intertwines_hashimoto PI).mul hU23).smul X)
  have ha3z : a3 ^ (m + 1) = 0 := by
    rw [ha3, smul_pow_end, ← map_pow, hπX, map_zero]; simp
  -- the constant operator over `R[u]/(u^{m+1})`
  set Tq := G.hashimoto (R[X] ⧸ I) with hTq
  set Uq := ∑ k ∈ Finset.range (m + 1), (π X • Tq) ^ k with hUq
  have hUq3 : Intertwines (C : R[X] ⧸ I →+* (R[X] ⧸ I)[X]) Uq U3 :=
    Intertwines.sum _ fun k => ((G.intertwines_hashimoto C).smul (π X)).pow k
  have hg : Intertwines (C : R[X] ⧸ I →+* (R[X] ⧸ I)[X]) (-(Tq * Uq)) (-(T3 * U3)) :=
    ((G.intertwines_hashimoto C).mul hUq3).neg
  have hcoef := coeff_det_one_add_X_smul_one_of_intertwines hg
  have htr : LinearMap.trace (R[X] ⧸ I) (E → R[X] ⧸ I) (-(Tq * Uq)) = π (-Sw) := by
    rw [hUq, hSw, Finset.mul_sum, map_neg, map_sum, map_neg, map_sum]
    congr 1
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [smul_pow_end, mul_smul_comm, map_smul, ← pow_succ', hTq, trace_hashimoto_pow, smul_eq_mul,
      map_mul, map_pow, map_natCast]
    rfl
  have key : PI (φ1 P * C d) =
      LinearMap.det (1 + (X : (R[X] ⧸ I)[X]) • -(T3 * U3)) := by
    rw [← h1, ← hdU, ← map_mul, h2, ← det_intertwines h3, ha3z, hPIX, smul_neg, sub_zero,
      sub_eq_add_neg]
  have hA : π (derivative P * d) = π (-Sw) := by
    have := congrArg (fun p => p.coeff 1) key
    simp only [hPI, coe_mapRingHom, coeff_map, coeff_mul_C, hcoeff1] at this
    rw [this, hcoef, htr]
  have hPd : π (P * d) = 1 := by
    have e : (1 - (X : R[X]) • T1) * U1 = 1 - ((X : R[X]) • T1) ^ (m + 1) :=
      mul_neg_geom_sum ((X : R[X]) • T1) (m + 1)
    have hi : Intertwines π (1 - ((X : R[X]) • T1) ^ (m + 1)) (1 - (π X • Tq) ^ (m + 1)) :=
      intertwines_one.sub (((G.intertwines_hashimoto π).smul X).pow _)
    have hz : (π X • Tq) ^ (m + 1) = 0 := by
      rw [smul_pow_end, hπX]
      refine LinearMap.ext fun y => funext fun i => ?_
      show (0 : R[X] ⧸ I) * _ = 0
      exact zero_mul _
    have h := det_intertwines hi
    rw [hz, sub_zero, map_one] at h
    rw [hP, hd, ← map_mul, e, ← h]
  have hfin : π (derivative P + P * Sw) = 0 := by
    have e1 : π (derivative P) = π (derivative P * d) * π P := by
      rw [← map_mul, mul_assoc, mul_comm d, map_mul (π) (derivative P), hPd, mul_one]
    rw [map_add, map_mul, e1, hA, map_neg]
    ring
  rw [← Ideal.mem_span_singleton, ← Ideal.Quotient.eq_zero_iff_mem]
  exact hfin

omit [Fintype V] in
/-- **Newton's identities for the Ihara determinant.** With `c_j` the coefficients of
`det(1 − uB)` and `N_k` the number of closed non-backtracking walks of length `k`,
`m c_m + Σ_{k < m} c_{m−(k+1)} N_{k+1} = 0` for every `m ≥ 1`. -/
theorem ihara_newton (m : ℕ) (hm : 1 ≤ m) :
    (m : R) * (LinearMap.det
        (1 - (Polynomial.X : Polynomial R) • G.hashimoto (Polynomial R))).coeff m +
      ∑ k ∈ Finset.range m,
        (LinearMap.det (1 - (Polynomial.X : Polynomial R) • G.hashimoto (Polynomial R))).coeff
            (m - (k + 1)) *
          ((Finset.univ.filter fun w : Fin (k + 1 + 1) → E =>
            w 0 = w (Fin.last (k + 1)) ∧ G.IsNBWalk w).card : R) = 0 := by
  obtain ⟨n, rfl⟩ : ∃ n, m = n + 1 := ⟨m - 1, by omega⟩
  obtain ⟨Q, hQ⟩ := G.ihara_newton_dvd (R := R) n
  have h := congrArg (fun p => p.coeff n) hQ
  simp only [coeff_X_pow_mul', if_false, show ¬ (n + 1 ≤ n) by omega] at h
  rw [coeff_add, coeff_derivative, Finset.mul_sum, finset_sum_coeff] at h
  rw [← h, Nat.cast_add, Nat.cast_one, mul_comm]
  congr 1
  refine Finset.sum_congr rfl fun k hk => ?_
  have hk' : k ≤ n := Nat.lt_succ_iff.mp (Finset.mem_range.mp hk)
  rw [← mul_assoc, ← map_natCast (C : R →+* R[X]), coeff_mul_C, coeff_mul_X_pow', if_pos hk',
    show n + 1 - (k + 1) = n - k by omega]
  rfl

end Graph

end IharaBass
