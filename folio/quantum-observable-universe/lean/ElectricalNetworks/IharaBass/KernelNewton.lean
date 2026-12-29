/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import ElectricalNetworks.IharaBass.SylvesterBridge
import Mathlib.Algebra.Polynomial.Taylor

/-!
# Newton's identities for `det(1 − uK)`, over a commutative ring

Let `b : ι → ι → R` be weights on a finite set, with values in a commutative ring, and let `K = kerEnd b` be the operator
`(K x) i = Σ_j b i j · x j`. Every endomorphism of `ι → R` has this form. Write `P(u) = det(1 − uK)`. Then

`P′ + P · Σ_{k ≤ m} tr(K^{k+1}) u^k ≡ 0 (mod u^{m+1})`   (`kernel_newton_dvd`),

that is `m · c_m + Σ_{k=1}^{m} c_{m−k} · tr(K^k) = 0` for the coefficients `c_m` of `P` (`kernel_newton`). No logarithm and no division
occur.

## Proof

Taylor's formula gives `P(u + Y) = P(u) + Y P′(u) + O(Y²)`, and `1 − (u + Y)K = (1 − uK) − Y K`. Modulo `u^{m+1}` the operator `1 − uK` has
the inverse `U = Σ_{k ≤ m} (uK)^k`, so `((1 − uK) − Y K) U = 1 − Y KU` and `det U · P = 1` there. The coefficient of `Y` in
`det(1 − Y KU)` is `−tr(KU) = −Σ_{k ≤ m} u^k tr(K^{k+1})`. Compare the coefficients of `Y`.

The only facts on coordinates are that the determinant and the trace commute with a change of ring (`det_intertwines`,
`trace_intertwines`) and that the coefficient of `Y` in `det(1 + Y g)` is `tr g`.

-- Ref: [bass1992] H. Bass, The Ihara–Selberg zeta function of a tree lattice, Internat. J. Math. 3 (1992) 717–797.
-/

set_option autoImplicit false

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
  simp only [Function.comp_apply, LinearMap.sum_apply, Finset.sum_apply, map_sum]
  exact Finset.sum_congr rfl fun k _ => congrFun (hf k x) i

theorem smul_pow_end {M : Type*} [AddCommGroup M] [Module S M] (c : S) (f : Module.End S M)
    (k : ℕ) : (c • f) ^ k = c ^ k • f ^ k := by
  induction k with
  | zero => simp
  | succ k ih => rw [pow_succ, ih, pow_succ, pow_succ, smul_mul_smul_comm]

end Intertwines

variable {R : Type*} [CommRing R] [Fintype ι]

/-- The operator with the kernel `b`: `(K x) i = Σ_j b i j · x j`. -/
def kerEnd (b : ι → ι → R) : Module.End R (ι → R) where
  toFun x i := ∑ j, b i j * x j
  map_add' x y := by funext i; simp [mul_add, Finset.sum_add_distrib]
  map_smul' r x := by funext i; simp [Finset.mul_sum, mul_left_comm]

theorem kerEnd_apply (b : ι → ι → R) (x : ι → R) (i : ι) : kerEnd b x i = ∑ j, b i j * x j := rfl

theorem intertwines_kerEnd {S S' : Type*} [CommRing S] [CommRing S'] {φ : S →+* S'} {b : ι → ι → S} {b' : ι → ι → S'}
    (h : ∀ i j, φ (b i j) = b' i j) : Intertwines φ (kerEnd b) (kerEnd b') := by
  intro x; funext i
  simp only [Function.comp_apply, kerEnd_apply, map_sum, map_mul, h]

variable [DecidableEq ι]

/-- The trace commutes with a change of ring. -/
theorem trace_intertwines {S S' : Type*} [CommRing S] [CommRing S'] {φ : S →+* S'} {f : Module.End S (ι → S)}
    {f' : Module.End S' (ι → S')} (h : Intertwines φ f f') :
    LinearMap.trace S' (ι → S') f' = φ (LinearMap.trace S (ι → S) f) := by
  rw [trace_eq_sum_diag, trace_eq_sum_diag, map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  have hs : (Pi.single i 1 : ι → S') = φ ∘ Pi.single i 1 := by
    funext j
    rcases eq_or_ne j i with rfl | hj
    · simp
    · simp [hj]
  rw [hs, h]; rfl

set_option maxHeartbeats 1000000 in
/-- **Newton's identities in a ring in which `u^{m+1} = 0`.** With `P = det(1 − uK)` in `R[u]`,
`P′ + P · Σ_{k ≤ m} tr(K^{k+1}) u^k` goes to zero under `π : R[u] → B` if `π u ^ (m + 1) = 0`. -/
theorem map_kernel_newton_eq_zero (b : ι → ι → R) (m : ℕ) {B : Type*} [CommRing B] (π : R[X] →+* B)
    (hπX : π X ^ (m + 1) = 0) :
    π (derivative (LinearMap.det (1 - (X : R[X]) • kerEnd fun i j => C (b i j))) +
        LinearMap.det (1 - (X : R[X]) • kerEnd fun i j => C (b i j)) *
          ∑ k ∈ Finset.range (m + 1), (X : R[X]) ^ k * C (LinearMap.trace R (ι → R) (kerEnd b ^ (k + 1)))) = 0 := by
  set T1 := kerEnd (fun i j => C (b i j)) with hT1
  set P := LinearMap.det (1 - (X : R[X]) • T1) with hP
  set Sw := ∑ k ∈ Finset.range (m + 1), (X : R[X]) ^ k * C (LinearMap.trace R (ι → R) (kerEnd b ^ (k + 1))) with hSw
  -- Taylor shift `u ↦ u + Y`, in `R[u][Y]`
  set φ1 : R[X] →+* R[X][X] := (compRingHom (X + C X)).comp (mapRingHom C) with hφ1
  have hφ1X : φ1 X = (X : R[X][X]) + C (X : R[X]) := by simp [hφ1]
  set T2 := kerEnd (fun i j => C (C (b i j))) with hT2
  have i12 : Intertwines φ1 T1 T2 := intertwines_kerEnd fun i j => by simp [hφ1]
  have i12' : Intertwines (C : R[X] →+* R[X][X]) T1 T2 := intertwines_kerEnd fun i j => rfl
  have h1 : LinearMap.det (1 - ((X : R[X][X]) + C (X : R[X])) • T2) = φ1 P := by
    have := (intertwines_one (ι := ι)).sub (i12.smul (X : R[X]))
    rw [hφ1X] at this
    exact det_intertwines this
  have hcoeff1 : (φ1 P).coeff 1 = derivative P := by
    simp only [hφ1, RingHom.comp_apply, coe_mapRingHom, coe_compRingHom_apply]
    rw [← taylor_apply, taylor_coeff_one, derivative_map, eval_map, eval₂_C_X]
  -- the truncated inverse of `1 − uB`
  set a : Module.End R[X][X] (ι → R[X][X]) := C (X : R[X]) • T2 with ha
  set U2 := ∑ k ∈ Finset.range (m + 1), a ^ k with hU2
  have h2 : (1 - ((X : R[X][X]) + C (X : R[X])) • T2) * U2 = 1 - a ^ (m + 1) - (X : R[X][X]) • (T2 * U2) := by
    have e : (1 : Module.End R[X][X] (ι → R[X][X])) - ((X : R[X][X]) + C (X : R[X])) • T2 = (1 - a) - (X : R[X][X]) • T2 := by
      rw [ha, add_smul]; abel
    have hg : (1 - a) * U2 = 1 - a ^ (m + 1) := mul_neg_geom_sum a (m + 1)
    rw [e, show (1 - a - (X : R[X][X]) • T2) * U2 = (1 - a) * U2 - (X : R[X][X]) • (T2 * U2) from
      LinearMap.ext fun _ => rfl, hg]
  set U1 := ∑ k ∈ Finset.range (m + 1), ((X : R[X]) • T1) ^ k with hU1
  have hU : Intertwines (C : R[X] →+* R[X][X]) U1 U2 :=
    Intertwines.sum _ fun k => (i12'.smul (X : R[X])).pow k
  set d := LinearMap.det U1 with hd
  have hdU : LinearMap.det U2 = C d := det_intertwines hU
  -- reduce modulo `u^{m+1}`
  set PI : R[X][X] →+* B[X] := mapRingHom π with hPI
  have hPIC : PI (C X) = C (π X) := by simp [hPI]
  have hPIX : PI X = X := by simp [hPI]
  set T3 := kerEnd (fun i j => C (π (C (b i j)))) with hT3
  have i23 : Intertwines PI T2 T3 := intertwines_kerEnd fun i j => by simp [hPI]
  set a3 : Module.End B[X] (ι → B[X]) := C (π X) • T3 with ha3
  set U3 := ∑ k ∈ Finset.range (m + 1), a3 ^ k with hU3
  have hia : Intertwines PI a a3 := by
    have := i23.smul (C (X : R[X])); rwa [hPIC] at this
  have hU23 : Intertwines PI U2 U3 := Intertwines.sum _ fun k => hia.pow k
  have h3 : Intertwines PI (1 - a ^ (m + 1) - (X : R[X][X]) • (T2 * U2))
      (1 - a3 ^ (m + 1) - PI X • (T3 * U3)) :=
    (intertwines_one.sub (hia.pow (m + 1))).sub ((i23.mul hU23).smul X)
  have ha3z : a3 ^ (m + 1) = 0 := by
    rw [ha3, smul_pow_end, ← map_pow, hπX, map_zero]; simp
  -- the constant operator over `R[u]/(u^{m+1})`
  set Tq := kerEnd (fun i j => π (C (b i j))) with hTq
  have iq3 : Intertwines (C : B →+* B[X]) Tq T3 := intertwines_kerEnd fun i j => rfl
  have i1q : Intertwines π T1 Tq := intertwines_kerEnd fun i j => rfl
  have ibq : Intertwines (π.comp C) (kerEnd b) Tq := intertwines_kerEnd fun i j => rfl
  set Uq := ∑ k ∈ Finset.range (m + 1), (π X • Tq) ^ k with hUq
  have hUq3 : Intertwines (C : B →+* B[X]) Uq U3 :=
    Intertwines.sum _ fun k => (iq3.smul (π X)).pow k
  have hg : Intertwines (C : B →+* B[X]) (-(Tq * Uq)) (-(T3 * U3)) :=
    (iq3.mul hUq3).neg
  have hcoef := coeff_det_one_add_X_smul_one_of_intertwines hg
  have htr : LinearMap.trace (B) (ι → B) (-(Tq * Uq)) = π (-Sw) := by
    rw [hUq, hSw, Finset.mul_sum, map_neg, map_sum, map_neg, map_sum]
    congr 1
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [smul_pow_end, mul_smul_comm, map_smul, ← pow_succ', trace_intertwines (ibq.pow (k + 1)), smul_eq_mul,
      map_mul π, map_pow π]
    rfl
  have key : PI (φ1 P * C d) =
      LinearMap.det (1 + (X : B[X]) • -(T3 * U3)) := by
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
      intertwines_one.sub ((i1q.smul X).pow _)
    have hz : (π X • Tq) ^ (m + 1) = 0 := by
      rw [smul_pow_end, hπX]
      refine LinearMap.ext fun y => funext fun i => ?_
      show (0 : B) * _ = 0
      exact zero_mul _
    have h := det_intertwines hi
    rw [hz, sub_zero, map_one] at h
    rw [hP, hd, ← map_mul, e, ← h]
  have e1 : π (derivative P) = π (derivative P * d) * π P := by
    rw [← map_mul, mul_assoc, mul_comm d, map_mul (π) (derivative P), hPd, mul_one]
  rw [map_add, map_mul, e1, hA, map_neg]
  ring

/-- **Newton's identities, as a congruence.** With `P = det(1 − uK)` in `R[u]`,
`P′ + P · Σ_{k ≤ m} tr(K^{k+1}) u^k ≡ 0 (mod u^{m+1})`. -/
theorem kernel_newton_dvd (b : ι → ι → R) (m : ℕ) :
    (X : R[X]) ^ (m + 1) ∣
      derivative (LinearMap.det (1 - (X : R[X]) • kerEnd fun i j => C (b i j))) +
        LinearMap.det (1 - (X : R[X]) • kerEnd fun i j => C (b i j)) *
          ∑ k ∈ Finset.range (m + 1), (X : R[X]) ^ k * C (LinearMap.trace R (ι → R) (kerEnd b ^ (k + 1))) := by
  rw [← Ideal.mem_span_singleton, ← Ideal.Quotient.eq_zero_iff_mem]
  refine map_kernel_newton_eq_zero b m (Ideal.Quotient.mk _) ?_
  rw [← map_pow, Ideal.Quotient.eq_zero_iff_mem]; exact Ideal.subset_span rfl

/-- **Newton's identities for `det(1 − uK)`**: `m c_m + Σ_{k < m} c_{m−(k+1)} tr(K^{k+1}) = 0`. -/
theorem kernel_newton (b : ι → ι → R) (m : ℕ) :
    (m : R) * (LinearMap.det (1 - (X : R[X]) • kerEnd fun i j => C (b i j))).coeff m +
      ∑ k ∈ Finset.range m, (LinearMap.det (1 - (X : R[X]) • kerEnd fun i j => C (b i j))).coeff (m - (k + 1)) *
        LinearMap.trace R (ι → R) (kerEnd b ^ (k + 1)) = 0 := by
  rcases m with _ | n
  · simp
  obtain ⟨Q, hQ⟩ := kernel_newton_dvd b n
  have h := congrArg (fun p => p.coeff n) hQ
  simp only [coeff_X_pow_mul', if_false, show ¬ (n + 1 ≤ n) by omega] at h
  rw [coeff_add, coeff_derivative, Finset.mul_sum, finset_sum_coeff] at h
  rw [← h, Nat.cast_add, Nat.cast_one, mul_comm]
  congr 1
  refine Finset.sum_congr rfl fun k hk => ?_
  have hk' : k ≤ n := Nat.lt_succ_iff.mp (Finset.mem_range.mp hk)
  rw [← mul_assoc, coeff_mul_C, coeff_mul_X_pow', if_pos hk', show n + 1 - (k + 1) = n - k by omega]

end IharaBass
