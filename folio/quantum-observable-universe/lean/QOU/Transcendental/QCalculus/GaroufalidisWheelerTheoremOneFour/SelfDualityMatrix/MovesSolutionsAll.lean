/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SelfDualityMatrix.NodeSolStep

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Proposition 3.1: `movesSolutions_all`

A step of the proof of equation (119), the self-duality of the solution matrices.

Archimedean step: T3 `movesSolutions_all`

-- Ref: [garoufalidis-wheeler-modular] §3.2, Proposition 3.1.
-/

open Finset

open Polynomial (aeval aeval_eq_sum_range')

open MathlibExt.QPochhammerTheta

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

open MathlibExt.QDifference

variable {R K : Type} [CommRing R] [CommRing K] [Algebra R K] {n : ℕ}

section General

variable (σ : K ≃ₐ[R] K) (ρ : R →+* ℂ)

/-- The matrix `Q` at every point. -/
theorem movesSolutions_all {q : Rˣ} {t : K} (hσ : σ t = q • t) {a : Fin (n + 1) → R}
    {b : Fin n → R} {Q : Fin (n + 1) → Fin (n + 1) → K} (hQ : MovesSolutions σ q t a b Q)
    (hQ2 : ∀ i j, ∑ k, companionRow (hypCoeff (q • t) a b q⁻¹) k i * Q k j
      = ∑ k, σ (Q i k) * companionRow (hypCoeff t a b q) k j)
    (h : Separated (fun i => ρ (a i)) (Fin.cons (ρ q) fun i => ρ (b i)) (ρ q))
    (ha : ∀ i, ρ (a i) ≠ 0) (ht : IsUnit t)
    (h1 : ∀ k : ℤ, IsUnit (1 - algebraMap R K ↑(q ^ k) * t))
    (hl : ∀ k : ℤ, IsUnit (algebraMap R K (∏ j, b j)
      - t * algebraMap R K (↑(q ^ k) * ∏ i, a i))) (j : Fin (n + 1)) (N : ℕ) :
    ∀ (ψ : K →+* ℂ) (_ : ∀ r, ψ (algebraMap R K r) = ρ r) (_ : ‖ρ q ^ N * ψ t‖ < 1)
      (i : Fin (n + 1)),
    ((∏ m, (1 - ρ (b m))) * ∏ m, (1 - ρ q * ρ (b m))) * ∑ l : Fin (n + 1), ψ (Q i l) *
        nodeSol (fun i => ρ (a i)) (Fin.cons (ρ q) fun i => ρ (b i)) (ρ q) j (ρ q ^ (l : ℕ) * ψ t)
      = (∏ m, (1 - ρ (a m))) * ∑ l : Fin (n + 1),
        ψ (pairing q⁻¹ t (numPoly a).coeff (denPoly q⁻¹ b).coeff i l) *
        nodeSol (fun i => ρ q * ρ (a i)) (Fin.cons (ρ q) fun i => ρ q * (ρ q * ρ (b i))) (ρ q) j
          (ρ q ^ (l : ℕ) * ψ t) := by
  have hq := h.q0
  have hqq : algebraMap R K q * algebraMap R K ↑q⁻¹ = 1 := by
    rw [← map_mul, Units.mul_inv, map_one]
  induction N with
  | zero =>
    intro ψ hψ hN i
    exact movesSolutions_small σ ρ ψ hψ hσ hQ h ha (ht.map ψ).ne_zero (by simpa using hN) i j
  | succ N ih =>
    intro ψ hψ hN
    have hσt : ψ (σ t) = ρ q * ψ t := by
      rw [hσ, Units.smul_def, Algebra.smul_def, map_mul, hψ]
    have hI := ih (ψ.comp (σ : K →+* K)) (fun r => by
      change ψ (σ (algebraMap R K r)) = _; rw [σ.commutes, hψ]) (by
      change ‖ρ q ^ N * ψ (σ t)‖ < 1
      rwa [hσt, ← mul_assoc, ← pow_succ])
    have hψ0 : ψ t ≠ 0 := (ht.map ψ).ne_zero
    have hψ1 : ∀ k : ℕ, ψ t * ρ q ^ k ≠ 1 := fun k h2 => by
      have h3 := ((h1 k).map ψ).ne_zero
      rw [map_sub, map_one, map_mul, hψ, zpow_natCast, Units.val_pow_eq_pow_val, map_pow] at h3
      exact h3 (by rw [mul_comm, h2, sub_self])
    -- the two equations and the transposed one
    have u1 : IsUnit (hypCoeff t a b q (n + 1)) := by
      have := isUnit_lead (n := n) hl (-n) 0
      rw [hypCoeff, eqCoeff, coeff_num, coeff_den]; simpa using this
    have u3 : IsUnit (hypCoeff (q • t) a b q⁻¹ (n + 1)) := by
      have := isUnit_lead (n := n) hl n 1
      rw [hypCoeff, eqCoeff, coeff_num, coeff_den,
        show (q • t : K) = algebraMap R K q * t from Algebra.smul_def _ _]
      convert this using 2
      simp only [map_mul, zpow_one]; ring
    have u2 : IsUnit (algebraMap R K ((denPoly q⁻¹ b).coeff (n + 1)) - t * algebraMap R K
        (↑(q⁻¹⁻¹ ^ (n + 1)) * (numPoly a).coeff (n + 1))) := by
      have := isUnit_lead (n := n) hl n (n + 1)
      rw [coeff_num, coeff_den]
      have e : (q⁻¹⁻¹ ^ (n + 1) : Rˣ) = q ^ ((n : ℤ) + 1) := by
        rw [inv_inv]; exact_mod_cast (zpow_natCast q (n + 1)).symm
      rw [e]; simpa using this
    have hqt : (q⁻¹ : Rˣ) • (q • t) = t := by rw [smul_smul, inv_mul_cancel, one_smul]
    have hA0 : (numPoly a).coeff 0 = 1 := prod_coeff_zero _ _
    have hB0 : (denPoly q⁻¹ b).coeff 0 = 1 := by rw [denPoly_eq]; exact prod_coeff_zero _ _
    have hP2 := companion_pairing (n := n) q⁻¹ (q • t) (numPoly a).coeff (denPoly q⁻¹ b).coeff
      hA0 hB0
      (fun k hk => Polynomial.coeff_eq_zero_of_natDegree_lt ((natDegree_num a).trans_le hk))
      (fun k hk => Polynomial.coeff_eq_zero_of_natDegree_lt ((natDegree_den q⁻¹ b).trans_le hk))
      u3 (by rw [hqt]; exact u2)
    rw [hqt] at hP2
    have hσP : ∀ i l : ℕ, σ (pairing q⁻¹ t (numPoly a).coeff (denPoly q⁻¹ b).coeff i l)
        = pairing q⁻¹ (q • t) (numPoly a).coeff (denPoly q⁻¹ b).coeff i l := fun i l => by
      unfold pairing
      split_ifs <;> simp only [map_sub, map_mul, map_neg, map_one, map_zero, σ.commutes, hσ]
    have hψc := fun {c : ℕ → K} (hc : IsUnit (c (n + 1))) i j => map_companionRow (n := n) ψ hc i j
    have c1 : ∀ s, ψ (hypCoeff t a b q s) = diffCoef (fun i => ρ (a i))
        (Fin.cons (ρ q) fun i => ρ (b i)) (ρ q) s (ψ t) := fun s => by
      have := coeff_denPoly_map ρ q (fun i => ↑q⁻¹ * (↑q⁻¹ * b i)) s
      rw [hypCoeff, eqCoeff, map_sub, map_mul, hψ, hψ, coeff_numPoly_map, diffCoef]
      congr 1
      convert this using 3
      · simp only [denPoly, inv_inv, Units.mul_inv_cancel_left]
      · refine congrArg (fun f : Fin n → ℂ => (prodPoly (Fin.cons (ρ q) f)).coeff) (funext fun i => ?_)
        have hq2 : ρ q * ρ ↑q⁻¹ = 1 := by rw [← map_mul, Units.mul_inv, map_one]
        rw [map_mul, map_mul]
        linear_combination (-ρ (b i) - ρ q * ρ ↑q⁻¹ * ρ (b i)) * hq2
    have c2 : ∀ s, ψ (algebraMap R K ((denPoly q⁻¹ b).coeff s) - t * algebraMap R K
        (↑(q⁻¹⁻¹ ^ s) * (numPoly a).coeff s)) = diffCoef (fun i => ρ q * ρ (a i))
        (Fin.cons (ρ q) fun i => ρ q * (ρ q * ρ (b i))) (ρ q) s (ψ t) := fun s => by
      rw [map_sub, map_mul, hψ, hψ, coeff_denPoly_map, diffCoef, map_mul, coeff_numPoly_map,
        prodPoly_smul, inv_inv, Units.val_pow_eq_pow_val, map_pow]
    have sS : Separated (fun i => ρ q * ρ (a i))
        (Fin.cons (ρ q) fun i => ρ q * (ρ q * ρ (b i))) (ρ q) :=
      h.scale (fun _ => 1) (Fin.cons 0 fun _ => 2) rfl (fun i => by simp [mul_comm]) (fun i => by
        refine Fin.cases ?_ (fun i => ?_) i
        · simp
        · simp only [Fin.cons_succ]
          rw [show (2 : ℤ) = ((2 : ℕ) : ℤ) from rfl, zpow_natCast]; ring)
    have k1 := fun i => intertwine_step
      (fun i k => ψ (companionRow (hypCoeff (q • t) a b q⁻¹) i k))
      (companionRow fun s => ψ (hypCoeff t a b q s)) (fun i k => ψ (Q i k))
      (fun i k => ψ (σ (Q i k)))
      (fun k => nodeSol (fun i => ρ (a i)) (Fin.cons (ρ q) fun i => ρ (b i)) (ρ q) j
        (ρ q ^ (k : ℕ) * ψ t)) _
      (fun i j => by
        have := congrArg ψ (hQ2 i j)
        simp only [map_sum, map_mul, hψc u1] at this
        exact this)
      (fun l => nodeSol_step h ha hψ0 hψ1 c1 (u1.map ψ).ne_zero j l) i
    have k2 := fun i => intertwine_step
      (fun i k => ψ (companionRow (hypCoeff (q • t) a b q⁻¹) i k))
      (companionRow fun s => ψ (algebraMap R K ((denPoly q⁻¹ b).coeff s) - t * algebraMap R K
        (↑(q⁻¹⁻¹ ^ s) * (numPoly a).coeff s)))
      (fun i k => ψ (pairing q⁻¹ t (numPoly a).coeff (denPoly q⁻¹ b).coeff i k))
      (fun i k => ψ (σ (pairing q⁻¹ t (numPoly a).coeff (denPoly q⁻¹ b).coeff i k)))
      (fun k => nodeSol (fun i => ρ q * ρ (a i))
        (Fin.cons (ρ q) fun i => ρ q * (ρ q * ρ (b i))) (ρ q) j (ρ q ^ (k : ℕ) * ψ t)) _
      (fun i j => by
        have := congrArg ψ (hP2 i j)
        simp only [map_sum ψ, map_mul ψ] at this
        simp only [hσP, ← hψc (c := fun s => algebraMap R K ((denPoly q⁻¹ b).coeff s) - t *
          algebraMap R K (↑(q⁻¹⁻¹ ^ s) * (numPoly a).coeff s)) u2]
        exact this)
      (fun l => nodeSol_step sS (fun i => mul_ne_zero hq (ha i)) hψ0 hψ1 c2 (u2.map ψ).ne_zero j l)
      i
    have u3' : IsUnit (ψ (hypCoeff (q • t) a b q⁻¹ (n + 1))) := u3.map ψ
    have u0 : IsUnit (ψ (hypCoeff (q • t) a b q⁻¹ 0)) := by
      have := (h1 1).map ψ
      rw [hypCoeff, eqCoeff, hA0, hB0, map_one, mul_one, Units.smul_def, Algebra.smul_def]
      simpa using this
    intro i
    refine companionRow_injective' (c := fun s => ψ (hypCoeff (q • t) a b q⁻¹ s))
      (x := fun i => ((∏ m, (1 - ρ (b m))) * ∏ m, (1 - ρ q * ρ (b m))) *
        if hi : i < n + 1 then ∑ l : Fin (n + 1), ψ (Q ⟨i, hi⟩ l) * nodeSol (fun i => ρ (a i))
          (Fin.cons (ρ q) fun i => ρ (b i)) (ρ q) j (ρ q ^ (l : ℕ) * ψ t) else 0)
      (y := fun i => (∏ m, (1 - ρ (a m))) * ∑ l : Fin (n + 1),
        ψ (pairing q⁻¹ t (numPoly a).coeff (denPoly q⁻¹ b).coeff i l) *
        nodeSol (fun i => ρ q * ρ (a i)) (Fin.cons (ρ q) fun i => ρ q * (ρ q * ρ (b i))) (ρ q) j
          (ρ q ^ (l : ℕ) * ψ t)) u3' u0 (fun i => ?_) i |> fun h => by simpa [Nat.le_of_lt_succ i.2] using h
    have hIi := hI i
    simp only [RingHom.comp_apply, RingHom.coe_coe, hσt] at hIi
    simp only [Fin.is_lt, dif_pos, Fin.eta]
    simp only [← hψc u3, mul_left_comm _ (_ * _ : ℂ), mul_left_comm _ (∏ m, (1 - ρ (a m))),
      ← mul_sum]
    rw [k1, k2]
    exact hIi

end General

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
