/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.SharedClusterOctupoleAlphaAndSpinProjectedBeta

set_option autoImplicit false

/-!
# Folio Block Lean Witness — `thm:shared-cluster-octupole-alpha-and-spin-projected-beta`

Re-exports the bundled Stage-`T2` `[CommRing R]` / `[IsStrictOrderedRing R]` theorem statement for
[`thm:shared-cluster-octupole-alpha-and-spin-projected-beta`](shared-cluster-octupole-alpha-and-spin-projected-beta.md)
from [`QOU.Nuclear.SharedClusterOctupoleAlphaAndSpinProjectedBeta`](../../quantum-observable-universe/lean/QOU/Nuclear/SharedClusterOctupoleAlphaAndSpinProjectedBeta.lean)
with zero matrix imports, zero field classes, zero division, zero classical tactics, and zero transcendental imports.

-- Ref: [leitner2026] thm:shared-cluster-octupole-alpha-and-spin-projected-beta — content block
-/

namespace QOU.Nuclear.SharedClusterOctupoleAlphaAndSpinProjectedBetaBlock

open QOU.Nuclear.SharedClusterOctupoleAlphaAndSpinProjectedBeta

/-- Bundled Stage-`T2` witness for `thm:shared-cluster-octupole-alpha-and-spin-projected-beta`. -/
theorem thm_shared_cluster_octupole_alpha_and_spin_projected_beta
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (a_vol : R) (B_res : ℕ → ℕ → ℕ → R)
    (Z N : ℕ) (hZ : 2 ≤ Z) (hN : 2 ≤ N)
    (A_r Z_r N_r : R) (hNZ : N_r ≠ Z_r)
    (C_L β_eq : R) (hC : 0 < C_L) (hβ : β_eq ≠ 0)
    (E_gs ΔE_3 V_oct : R)
    (h_eq : E_gs * (E_gs - ΔE_3) = V_oct ^ 2) (h_gap : 0 < ΔE_3) (h_branch : 2 * E_gs ≤ ΔE_3)
    (l_orb twoOm_p twoOm_n : R)
    (den_σ num_σ Δ_LN V_GM : R)
    (h_num_pos : 0 < num_σ) (h_att : num_σ < den_σ) (h_vgm : 0 < V_GM) :
    ((a_vol * ((Z + N : ℕ) : R) + B_res (Z + N) Z N) -
        (a_vol * (((Z - 2) + (N - 2) : ℕ) : R) + B_res ((Z - 2) + (N - 2)) (Z - 2) (N - 2)) =
      4 * a_vol + (B_res (Z + N) Z N - B_res ((Z - 2) + (N - 2)) (Z - 2) (N - 2))) ∧
    (((N_r - 2) - (Z_r - 2) = N_r - Z_r) ∧
      (Z_r * (Z_r - 1) - (Z_r - 2) * (Z_r - 3) = 4 * Z_r - 6) ∧
      (0 < A_r * ((N_r - Z_r) ^ 2) - (A_r - 4) * ((N_r - Z_r) ^ 2))) ∧
    (deltaBDefCleared2 (C_L * β_eq) C_L β_eq = C_L * (β_eq ^ 2) ∧
      0 < deltaBDefCleared2 (C_L * β_eq) C_L β_eq) ∧
    (E_gs ≤ 0 ∧ (E_gs = 0 ↔ V_oct = 0) ∧ (V_oct ≠ 0 → E_gs < 0)) ∧
    (legendreP4Cleared8 (1 : R) (1 : R) = 8 ∧
      legendreP4AntiderivCleared40 (1 : R) - legendreP4AntiderivCleared40 (-1 : R) = 0) ∧
    (((2 * l_orb + 1) * ((2 * l_orb + 1) * (2 * l_orb + 3) + 3 - 4 * l_orb * (l_orb + 1)) =
        2 * ((2 * l_orb + 1) * (2 * l_orb + 3))) ∧
      ((2 * l_orb + 1) * ((2 * l_orb - 1) * (2 * l_orb + 1) + 3 - 4 * l_orb * (l_orb + 1)) =
        -(2 * ((2 * l_orb - 1) * (2 * l_orb + 1)))) ∧
      ((pairFourSpinProjected den_σ den_σ Δ_LN V_GM false false -
          pairFourSpinProjected den_σ den_σ Δ_LN V_GM true true) -
        (pairFourSpinProjected den_σ num_σ Δ_LN V_GM false false -
          pairFourSpinProjected den_σ num_σ Δ_LN V_GM true true) =
        (den_σ - num_σ) * V_GM) ∧
      0 < 2 * (den_σ - num_σ) * V_GM) :=
  shared_cluster_octupole_alpha_and_spin_projected_beta_package
    a_vol B_res Z N hZ hN A_r Z_r N_r hNZ C_L β_eq hC hβ
    E_gs ΔE_3 V_oct h_eq h_gap h_branch l_orb twoOm_p twoOm_n
    den_σ num_σ Δ_LN V_GM h_num_pos h_att h_vgm

end QOU.Nuclear.SharedClusterOctupoleAlphaAndSpinProjectedBetaBlock
