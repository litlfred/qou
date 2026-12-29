/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import ElectricalNetworks.IharaBass.KernelNewton
import ElectricalNetworks.IharaBass.WalkCount

/-!
# Newton's identities for the Ihara determinant

Write `det(1 − uB) = Σ_m c_m u^m` (the reciprocal Ihara zeta function) and let `N_k` be the number
of closed non-backtracking walks of length `k` (`trace_hashimoto_pow`). Then for every `m ≥ 1`

`m · c_m + Σ_{k=1}^{m} c_{m−k} · N_k = 0`

over any commutative ring (`ihara_newton`). The coefficients of `det(1 − uB)` are therefore
determined recursively by the walk counts, with no logarithm and no division.

## Proof

The Hashimoto operator is `kerEnd b`, where `b e f` is 1 if `f` may follow `e`, and 0 otherwise. So this is `kernel_newton`, together with
`tr(B^k) = N_k`.
-/

namespace IharaBass

open Polynomial

variable {R : Type*} [CommRing R] {V E : Type*} [Fintype V] [DecidableEq V] [Fintype E]
  [DecidableEq E]

namespace Graph

variable (G : Graph V E)

omit [Fintype V] in
theorem hashimoto_eq_kerEnd {S : Type*} [CommRing S] :
    G.hashimoto (Polynomial S) = kerEnd fun e f => C (if G.Follows e f then (1 : S) else 0) := by
  refine LinearMap.ext fun x => funext fun e => ?_
  rw [hashimoto_apply_ite, kerEnd_apply]
  exact Finset.sum_congr rfl fun f _ => by split_ifs <;> simp

omit [Fintype V] in
theorem hashimoto_eq_kerEnd' : G.hashimoto R = kerEnd fun e f => if G.Follows e f then (1 : R) else 0 := by
  refine LinearMap.ext fun x => funext fun e => ?_
  rw [hashimoto_apply_ite, kerEnd_apply]
  exact Finset.sum_congr rfl fun f _ => by split_ifs <;> simp

/-- The number of closed non-backtracking walks of length `k`. -/
def walkCount (k : ℕ) : ℕ :=
  (Finset.univ.filter fun w : Fin (k + 1) → E => w 0 = w (Fin.last k) ∧ G.IsNBWalk w).card

omit [Fintype V] in
/-- **Newton's identities, as a congruence.** With `P = det(1 − uB)` in `R[u]`,
`P′ + P · Σ_{k ≤ m} N_{k+1} u^k ≡ 0 (mod u^{m+1})`. -/
theorem ihara_newton_dvd (m : ℕ) :
    (X : R[X]) ^ (m + 1) ∣
      derivative (LinearMap.det (1 - (X : R[X]) • G.hashimoto R[X])) +
        LinearMap.det (1 - (X : R[X]) • G.hashimoto R[X]) *
          ∑ k ∈ Finset.range (m + 1), (X : R[X]) ^ k * (G.walkCount (k + 1) : R[X]) := by
  have h := kernel_newton_dvd (fun e f => if G.Follows e f then (1 : R) else 0) m
  rw [← G.hashimoto_eq_kerEnd, ← G.hashimoto_eq_kerEnd'] at h
  simp only [trace_hashimoto_pow, map_natCast] at h
  exact h

omit [Fintype V] in
/-- **Newton's identities for the Ihara determinant.** With `c_j` the coefficients of
`det(1 − uB)` and `N_k` the number of closed non-backtracking walks of length `k`,
`m c_m + Σ_{k < m} c_{m−(k+1)} N_{k+1} = 0`. -/
theorem ihara_newton (m : ℕ) :
    (m : R) * (LinearMap.det
        (1 - (Polynomial.X : Polynomial R) • G.hashimoto (Polynomial R))).coeff m +
      ∑ k ∈ Finset.range m,
        (LinearMap.det (1 - (Polynomial.X : Polynomial R) • G.hashimoto (Polynomial R))).coeff
            (m - (k + 1)) *
          ((Finset.univ.filter fun w : Fin (k + 1 + 1) → E =>
            w 0 = w (Fin.last (k + 1)) ∧ G.IsNBWalk w).card : R) = 0 := by
  have h := kernel_newton (fun e f => if G.Follows e f then (1 : R) else 0) m
  rw [← G.hashimoto_eq_kerEnd, ← G.hashimoto_eq_kerEnd'] at h
  simpa only [trace_hashimoto_pow] using h

end Graph

end IharaBass
