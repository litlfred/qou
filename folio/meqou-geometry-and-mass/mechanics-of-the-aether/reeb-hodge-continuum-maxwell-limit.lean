/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.Electrical.CartanMaxwellContinuumLimit

/-!
# Content-Block Formalisation: `thm:reeb-hodge-continuum-maxwell-limit`

Packages the discrete exterior calculus (DEC) Maxwell laws on finite cell complexes and the
Reeb-metric uniaxial Hodge-star `O(a²)` continuum scaling theorem from
`MathlibExt.Electrical.CartanMaxwellContinuumLimit` over arbitrary commutative rings and fields.
-/

set_option autoImplicit false

namespace QOU.QuantumNetworks

open MathlibExt.Electrical

/-- **Discrete exterior Maxwell laws and the `O(a²)` Reeb-Hodge continuum scaling limit
(`thm:reeb-hodge-continuum-maxwell-limit`).** -/
theorem reeb_hodge_continuum_maxwell_limit :
    (∀ {V E F C R : Type*} [Fintype V] [Fintype E] [Fintype F] [Fintype C] [CommRing R]
       (X : DiscreteCellComplex V E F C R) (φ χ χ_dot : V → R) (A A_dot : E → R),
      let B := X.d1.mulVec A
      let E_field := -X.d0.mulVec φ - A_dot
      let B_dot := X.d1.mulVec A_dot
      (X.d2.mulVec B = 0 ∧ X.d1.mulVec E_field + B_dot = 0) ∧
        (X.d1.mulVec (A + X.d0.mulVec χ) = B ∧
          -X.d0.mulVec (φ - χ_dot) - (A_dot + X.d0.mulVec χ_dot) = E_field)) ∧
    (∀ {V E F C R : Type*} [Fintype V] [Fintype E] [Fintype F] [Fintype C] [CommRing R]
       (X : DiscreteCellComplex V E F C R)
       (star1 : Matrix E E R) (star2 : Matrix F F R),
      star2.transpose = star2 →
      ∀ (E_field E_dot J : E → R) (B B_dot : F → R),
        X.d1.mulVec E_field + B_dot = 0 →
        X.d1.transpose.mulVec (star2.mulVec B) - star1.mulVec E_dot = J →
        X.d0.transpose.mulVec (star1.mulVec E_dot) + X.d0.transpose.mulVec J = 0 ∧
          (∀ H : F → R, dotProduct E_field (X.d1.transpose.mulVec H) -
            dotProduct (X.d1.mulVec E_field) H = 0) ∧
          dotProduct E_field (star1.mulVec E_dot) + dotProduct B (star2.mulVec B_dot) =
            -dotProduct E_field J) ∧
    (∀ {R : Type*} [CommRing R] (c0 c1 c2 c3 c4 x a : R),
      poly4 c0 c1 c2 c3 c4 (x + a) - 2 * poly4 c0 c1 c2 c3 c4 x +
          poly4 c0 c1 c2 c3 c4 (x - a) =
        a ^ 2 * poly4SecondDeriv c2 c3 c4 x + 2 * c4 * a ^ 4) ∧
    (∀ {K : Type*} [Field K] {ε0 μ0 γ a q : Kˣ},
      (μ0 : K) * (ε0 : K) = (γ : K) ^ 2 / (a : K) ^ 2 →
      ∀ (cx cy cz : Fin 5 → K) (x y z : K),
        reebStar1Parallel (ε0 : K) a q = (q : K) * ε0 * a ∧
        reebStar1Transverse (ε0 : K) a q = (q : K)⁻¹ * ε0 * a ∧
        reebStar1Parallel (ε0 : K) a q / reebStar1Transverse (ε0 : K) a q = (q : K) ^ 2 ∧
        reebStar1Parallel (ε0 : K) a 1 / reebStar1Transverse (ε0 : K) a 1 = 1 ∧
        reebStar2Parallel μ0 a q / reebStar1Transverse (ε0 : K) a q =
          ((a : K) / γ) ^ 2 / (a : K) ^ 2 ∧
        reebStar2Transverse μ0 a q / reebStar1Transverse (ε0 : K) a q =
          (q : K) ^ 2 * ((a : K) / γ) ^ 2 / (a : K) ^ 2 ∧
        reebDiscreteLap3D a (q : K) cx cy cz x y z - reebContinuumLap3D (q : K) cx cy cz x y z =
          2 * (cx 4 + cy 4 + (q : K) ^ 2 * cz 4) * (a : K) ^ 2) := by
  refine ⟨?_, ?_, second_diff_eq_a_sq_second_deriv_add_O_a4, ?_⟩
  · intro V E F C R _ _ _ _ _ X φ χ χ_dot A A_dot
    exact ⟨X.discrete_gauss_magnetic_and_faraday φ A A_dot,
           X.discrete_gauge_invariance φ χ χ_dot A A_dot⟩
  · intro V E F C R _ _ _ _ _ X star1 star2 hstar2 E_field E_dot J B B_dot hFar hAmp
    exact ⟨X.discrete_ampere_implies_charge_continuity star1 star2 E_dot B J hAmp,
           fun H => X.discrete_ibp_curl E_field H,
           X.discrete_poynting_energy_balance star1 star2 hstar2 E_field E_dot J B B_dot hFar hAmp⟩
  · intro K _ ε0 μ0 γ a q hGyr cx cy cz x y z
    have hG : (μ0 : K) * (ε0 : K) = (γ : K) ^ 2 * (((a ^ 2)⁻¹ : Kˣ) : K) := by
      rw [hGyr, div_eq_mul_inv, Units.val_inv_eq_inv_val, Units.val_pow_eq_pow_val]
    obtain ⟨h1, h2, h3, h4, h5, h6, h7⟩ :=
      reeb_hodge_anisotropy_and_continuum_wave_error ε0 μ0 γ a q hG cx cy cz x y z
    have ne : ∀ r : Kˣ, reebStar1Transverse (ε0 : K) a r ≠ 0 := fun r => by
      simp [reebStar1Transverse]
    have hγ : (γ : K) ≠ 0 := γ.ne_zero
    have ha : (a : K) ≠ 0 := a.ne_zero
    have e : ((a : K) / γ) ^ 2 / (a : K) ^ 2 = ((γ : K) ^ 2)⁻¹ := by
      rw [div_pow, div_div, mul_comm, ← div_div, div_self (pow_ne_zero 2 ha), one_div]
    refine ⟨h1, by rw [h2, Units.val_inv_eq_inv_val], by rw [h3, mul_div_cancel_right₀ _ (ne q)],
      by rw [h4, div_self (ne 1)], ?_, ?_, h7⟩
    · rw [e, div_eq_iff (ne q), ← h5, inv_mul_cancel_left₀ (pow_ne_zero 2 hγ)]
    · rw [mul_div_assoc, e, div_eq_iff (ne q), mul_comm ((q : K) ^ 2), mul_assoc, ← h6,
        inv_mul_cancel_left₀ (pow_ne_zero 2 hγ)]

end QOU.QuantumNetworks
