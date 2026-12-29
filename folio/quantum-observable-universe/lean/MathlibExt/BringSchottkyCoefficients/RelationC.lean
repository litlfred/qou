import MathlibExt.BringSchottkyCoefficients.Identities

/-!
# The factorization of the Schottky relation: coefficients, version C

The first 145 coefficients of `E(τ) F` and `-512 u⁷ v² (v² + 250 u v + 3125 u²) (v + 10 u)` agree.
-/

set_option autoImplicit false
open PowerSeries BringSchottkyRelation MathlibExt.BringSchottkyPolynomial

namespace MathlibExt.BringSchottkyCoefficients

theorem dvd_rel_c : X ^ 145 ∣ oct3 (theta1 0 0 1) (theta1 0 1 1) (theta1 1 0 1) *
    rel (-1) (-1)
      (theta1 1 0 5) (theta1 0 1 5) (theta1 0 0 5)
      (theta1 1 0 1) (theta1 0 1 1) (theta1 0 0 1) - fac sU sV := by
  have t := fun ε δ => repN_theta1 (n := 145) (by norm_num) ε δ (m := 1) (by norm_num)
  have T := fun ε δ => repN_theta1 (n := 145) (by norm_num) ε δ (m := 5) (by norm_num)
  have hW := rep_fac (rep_sU (n := 145) (by norm_num)) (rep_sV (n := 145) (by norm_num))
  have h := ((rep_oct3 (t 0 0) (t 0 1) (t 1 0)).mul
    (rep_rel (-1) (-1) (T 1 0) (T 0 1) (T 0 0) (t 1 0) (t 0 1) (t 0 0))).sub hW
  rw [map_neg, map_one] at h
  exact dvd_of_rep h (by decide +kernel)

end MathlibExt.BringSchottkyCoefficients
