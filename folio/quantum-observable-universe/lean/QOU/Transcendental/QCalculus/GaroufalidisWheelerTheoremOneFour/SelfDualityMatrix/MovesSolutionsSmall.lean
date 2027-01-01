/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SelfDualityMatrix.NodeSolRel

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Proposition 3.1: `movesSolutions_small`

A step of the proof of equation (119), the self-duality of the solution matrices.

Archimedean step: T3 `movesSolutions_small`

-- Ref: [garoufalidis-wheeler-modular] §3.2, Proposition 3.1.
-/

open Finset

open Polynomial (aeval aeval_eq_sum_range')

open MathlibExt.QPochhammerTheta

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

open MathlibExt.QDifference

variable {R K : Type} [CommRing R] [CommRing K] [Algebra R K] {n : ℕ}

section Small

variable (σ : K ≃ₐ[R] K) (ρ : R →+* ℂ) (ψ : K →+* ℂ) (hψ : ∀ r, ψ (algebraMap R K r) = ρ r)

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false in
include hψ in
/-- The matrix `Q` at a point near `t = 0`. -/
theorem movesSolutions_small {q : Rˣ} {t : K} (hσ : σ t = q • t) {a : Fin (n + 1) → R}
    {b : Fin n → R} {Q : Fin (n + 1) → Fin (n + 1) → K} (hQ : MovesSolutions σ q t a b Q)
    (h : Separated (fun i => ρ (a i)) (Fin.cons (ρ q) fun i => ρ (b i)) (ρ q))
    (ha : ∀ i, ρ (a i) ≠ 0) (h0 : ψ t ≠ 0) (ht : ‖ψ t‖ < 1) (i j : Fin (n + 1)) :
    ((∏ m, (1 - ρ (b m))) * ∏ m, (1 - ρ q * ρ (b m))) * ∑ l : Fin (n + 1), ψ (Q i l) *
        nodeSol (fun i => ρ (a i)) (Fin.cons (ρ q) fun i => ρ (b i)) (ρ q) j (ρ q ^ (l : ℕ) * ψ t)
      = (∏ m, (1 - ρ (a m))) * ∑ l : Fin (n + 1),
        ψ (pairing q⁻¹ t (numPoly a).coeff (denPoly q⁻¹ b).coeff i l) *
        nodeSol (fun i => ρ q * ρ (a i)) (Fin.cons (ρ q) fun i => ρ q * (ρ q * ρ (b i))) (ρ q) j
          (ρ q ^ (l : ℕ) * ψ t) := by
  letI : Module K (Orbit ℂ) := Module.compHom (ℕ → ℂ) (orbitHom σ ψ)
  letI : Module R (Orbit ℂ) := Module.compHom (ℕ → ℂ) ((orbitHom σ ψ).comp (algebraMap R K))
  haveI : IsScalarTower R K (Orbit ℂ) := ⟨fun r k (f : ℕ → ℂ) => by
    change orbitHom σ ψ (r • k) * f = orbitHom σ ψ (algebraMap R K r) * (orbitHom σ ψ k * f)
    rw [Algebra.smul_def, map_mul, mul_assoc]⟩
  have hK : ∀ (k : K) (f : Orbit ℂ) m, (k • f) m = orbitHom σ ψ k m * f m := fun _ _ _ => rfl
  have hρ : ∀ (r : R) (f : Orbit ℂ) m, (r • f) m = ρ r * f m := fun r f m => by
    change orbitHom σ ψ (algebraMap R K r) m * f m = _
    rw [orbitHom_algebraMap σ ρ ψ hψ]
  let φ : (Orbit ℂ) →ₗ[R] (Orbit ℂ) :=
    { toFun := fun f m => f (m + 1)
      map_add' := fun f g => rfl
      map_smul' := fun r f => by
        funext m
        let g : (Orbit ℂ) := fun m => f (m + 1)
        change (r • f) (m + 1) = (r • g) m
        rw [hρ, hρ] }
  have hφ : ∀ (f : Orbit ℂ) k, φ f k = f (k + 1) := fun _ _ => rfl
  have hφK : ∀ (k : K) (x : Orbit ℂ), φ (k • x) = σ k • φ x := fun k x => by
    funext m; rw [hφ, hK, hK, hφ, orbitHom_succ]
  have hpow : ∀ (l : ℕ) (f : Orbit ℂ) m, (φ ^ l) f m = f (m + l) := by
    intro l
    induction l with
    | zero => intro f m; rfl
    | succ l ih => intro f m; rw [pow_succ', Module.End.mul_apply, hφ, ih]; congr 1; omega
  have hsum : ∀ {ι : Type} (s : Finset ι) (f : ι → Orbit ℂ) m,
      (∑ i ∈ s, f i) m = ∑ i ∈ s, f i m :=
    fun s f m => Finset.sum_apply m s f
  have hae : ∀ (g : Polynomial R) (N : ℕ) (_ : g.natDegree < N) (f : Orbit ℂ) m,
      aeval φ g f m = ∑ s ∈ range N, ρ (g.coeff s) * f (m + s) := by
    intro g N hN f m
    rw [aeval_eq_sum_range' hN, LinearMap.sum_apply, hsum]
    exact sum_congr rfl fun s _ => by rw [LinearMap.smul_apply, hρ, hpow]
  have hconst : ∀ (g : Polynomial R) (c : ℂ) (f : Orbit ℂ) m,
      aeval φ g (fun m => c * f m : Orbit ℂ) m = c * aeval φ g f m := by
    intro g c f m
    rw [hae g _ (Nat.lt_succ_self _), hae g _ (Nat.lt_succ_self _), mul_sum]
    exact sum_congr rfl fun s _ => by ring
  have hq := h.q0
  have sB1 : Separated (fun i => ρ (a i)) (Fin.cons (ρ q) fun i => ρ q * ρ (b i)) (ρ q) :=
    h.scale (fun _ => 0) (Fin.cons 0 fun _ => 1) rfl (fun i => by simp) (fun i => by
      refine Fin.cases ?_ (fun i => ?_) i <;> simp [mul_comm])
  have sB2 : Separated (fun i => ρ (a i)) (Fin.cons (ρ q) fun i => ρ q * (ρ q * ρ (b i))) (ρ q) :=
    sB1.scale (fun _ => 0) (Fin.cons 0 fun _ => 1) rfl (fun i => by simp) (fun i => by
      refine Fin.cases ?_ (fun i => ?_) i <;> simp [mul_comm])
  set y : (Orbit ℂ) := solOrbit (fun i => ρ (a i)) (Fin.cons (ρ q) fun i => ρ q * (ρ q * ρ (b i)))
    (ρ q) (ψ t) j with hy
  have hyeq : aeval φ (denPoly q⁻¹ b) y = t • aeval φ (numPoly a) y := by
    funext m
    rw [hK, hae _ _ (natDegree_den q⁻¹ b), hae _ _ (natDegree_num a), orbitHom_t σ ρ ψ hψ hσ,
      ← sub_eq_zero, mul_sum, ← sum_sub_distrib]
    have h1 := nodeSol_rel (t := ρ q ^ m * ψ t) sB2 ha (mul_ne_zero (pow_ne_zero _ hq) h0)
      (fun k h2 => by
        have h3 := norm_orbit h.q1 ht (m + k)
        rw [show ρ q ^ (m + k) * ψ t = ρ q ^ m * ψ t * ρ q ^ k by ring, h2, norm_one] at h3
        exact lt_irrefl _ h3) j
    refine Eq.trans (sum_congr rfl fun s _ => ?_) h1
    rw [coeff_numPoly_map, coeff_denPoly_map, diffCoef, hy, solOrbit,
      show ρ q ^ s * (ρ q ^ m * ψ t) = ρ q ^ (m + s) * ψ t by ring]
    ring
  have h1 := congrFun (hQ (Orbit ℂ) φ hφK y hyeq i) 0
  have e1 : aeval φ (∏ i, (1 - Polynomial.C (q * b i) * Polynomial.X)) y
      = fun m => (∏ m, (1 - ρ q * ρ (b m))) * solOrbit (fun i => ρ (a i))
        (Fin.cons (ρ q) fun i => ρ q * ρ (b i)) (ρ q) (ψ t) j m := by
    funext m
    rw [hy, solOrbit_denom hφ hρ (β := fun i => ρ q * ρ (b i)) sB1 ht h0 (fun i => q * b i)
      (fun i => map_mul _ _ _) j univ m]
    simp
  have e2 : ∀ m, aeval φ (∏ i, (1 - Polynomial.C (b i) * Polynomial.X))
      (aeval φ (∏ i, (1 - Polynomial.C (q * b i) * Polynomial.X)) y) m
        = (∏ m, (1 - ρ q * ρ (b m))) * ((∏ m, (1 - ρ (b m))) * solOrbit (fun i => ρ (a i))
          (Fin.cons (ρ q) fun i => ρ (b i)) (ρ q) (ψ t) j m) := by
    intro m
    rw [e1, hconst, solOrbit_denom hφ hρ (β := fun i => ρ (b i)) h ht h0 b (fun i => rfl) j univ m]
    simp
  have e3 : ∀ m, aeval φ (numPoly a) y m = (∏ m, (1 - ρ (a m))) *
      solOrbit (fun i => ρ q * ρ (a i)) (Fin.cons (ρ q) fun i => ρ q * (ρ q * ρ (b i))) (ρ q)
        (ψ t) j m := by
    intro m
    rw [hy, numPoly, solOrbit_numer hφ hρ sB2 ht h0 a (fun i => rfl) j univ m]
    simp
  rw [hsum, hsum] at h1
  simp only [hK, hpow, zero_add, e2, e3, solOrbit] at h1
  have e0 : ∀ k : K, orbitHom σ ψ k 0 = ψ k := fun _ => rfl
  simp only [e0] at h1
  rw [mul_sum, mul_sum]
  refine (sum_congr rfl fun l _ => ?_).trans (h1.trans (sum_congr rfl fun l _ => ?_)) <;> ring

end Small

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
