import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# Wave-39: CMB Spectral Distortions & Thermal Sunyaev-Zel'dovich (tSZ) Bridge

Pure Stage-T2 (`[CommRing R]`, `[LinearOrder R]`, `[IsStrictOrderedRing R]`)
formalization of the exact algebraic laws governing thermal/kinetic
Sunyaev-Zel'dovich cluster distortions and Kompaneets CMB spectral distortions:

1. **Universal tSZ Spectral Shape & Null Bracket (`7/2 < x_0 < 4`):**
   From `(E - 1) * g = x * (E + 1) - 4 * (E - 1)` with `E = e^x > 1`:
   - `g > 0` for all `x ≥ 4` (high-frequency increment),
   - `g < 0` for all `0 < x ≤ 7/2` given `6*E ≥ 6 + 6*x + 3*x^2 + x^3`
     (exact polynomial certificate `8*(12 + 6*x + x^2 - x^3) = 19 + (7 - 2*x)*(11 + 10*x + 4*x^2) > 0`),
   - `-2 < g` (strictly above the Rayleigh-Jeans `-2` asymptote),
   - exact null equation `g = 0 ↔ x * (E + 1) = 4 * (E - 1)`.
2. **Kompaneets `Δu / u = 4 y` Energy-Injection Lock & Photon-Number Conservation.**
3. **Bose-Einstein `μ`-Distortion Positivity (`2*π^6 > 810*ζ(3)^2`) & Equal-Energy `y`-vs-`μ` Ratio.**
4. **Exact Redshift-Invariance of the tSZ Frequency `x(z) = x(0)` & Surface Brightness.**
5. **Optical-Depth-Free `kSZ / tSZ` Ratio & Exact `217.5 GHz` Null Isolation.**
6. **Isothermal Compton-`y` Positivity & Strict Rayleigh-Jeans Decrement Monotonicity.**

Zero `[Field]`, zero `Matrix`, zero `Classical`, zero `ℝ/ℂ/ℚ`, zero `deriv`,
zero `s^2 = q`, zero `nlinarith`, zero `sorry`, zero custom axioms.
-/

namespace QOU.StandardModel.SunyaevZeldovichAndCMBDistortionsBridge

/-- **Theorem 1 (Universal tSZ Spectral Shape, Sign Flip & `7/2 < x_0 < 4` Null Bracket).**
Let `g(x) = x*(E+1)/(E-1) - 4` in cleared ring form `(E - 1) * g = x * (E + 1) - 4 * (E - 1)`
with `E = exp(x) > 1` and `x > 0`. Then:
1. High-frequency increment: `4 ≤ x → 0 < g`.
2. Low-frequency decrement: `2 * x ≤ 7 → 6 + 6*x + 3*x^2 + x^3 ≤ 6 * E → g < 0`,
   trapping the universal tSZ null `x_0 ≈ 3.830016` strictly inside `(7/2, 4)`.
3. Strict Rayleigh-Jeans floor: `(2 - x) * E < 2 + x → -2 < g`.
4. Exact null characterization: `g = 0 ↔ x * (E + 1) = 4 * (E - 1)`. -/
theorem tsz_spectral_function_null_bracket_and_sign_flip_theorem
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (x E g : R)
    (hx : 0 < x)
    (hE : 1 < E)
    (hg : (E - 1) * g = x * (E + 1) - 4 * (E - 1)) :
    (4 ≤ x → 0 < g) ∧
    (2 * x ≤ 7 → 6 + 6 * x + 3 * x ^ 2 + x ^ 3 ≤ 6 * E → g < 0) ∧
    ((2 - x) * E < 2 + x → -2 < g) ∧
    (g = 0 ↔ x * (E + 1) = 4 * (E - 1)) := by
  have hEm1 : 0 < E - 1 := sub_pos.mpr hE
  have hEpos : 0 < E := by linarith
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro hx4
    have hnum_pos : 0 < x * (E + 1) - 4 * (E - 1) := by
      have h1 : 0 ≤ (x - 4) * E := mul_nonneg (sub_nonneg.mpr hx4) (le_of_lt hEpos)
      have h2 : x * (E + 1) - 4 * (E - 1) = (x - 4) * E + (x + 4) := by ring
      linarith
    have hprod : 0 < (E - 1) * g := by linarith
    by_contra hnot
    push_neg at hnot
    have hle : (E - 1) * g ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hEm1) hnot
    linarith
  · intro hx7 hTaylor
    have h4mx : 0 < 4 - x := by linarith
    have h7m2x : 0 ≤ 7 - 2 * x := by linarith
    have hq_pos : 0 < 11 + 10 * x + 4 * x ^ 2 := by
      have hx2 : 0 < x ^ 2 := by rw [sq]; exact mul_pos hx hx
      linarith
    have hprod_q : 0 ≤ (7 - 2 * x) * (11 + 10 * x + 4 * x ^ 2) :=
      mul_nonneg h7m2x (le_of_lt hq_pos)
    have hpoly_pos : 0 < 12 + 6 * x + x ^ 2 - x ^ 3 := by
      have h8 : 8 * (12 + 6 * x + x ^ 2 - x ^ 3) =
          19 + (7 - 2 * x) * (11 + 10 * x + 4 * x ^ 2) := by ring
      linarith
    have hgap_pos : 0 < x * (12 + 6 * x + x ^ 2 - x ^ 3) := mul_pos hx hpoly_pos
    have h6mul : (4 - x) * (6 + 6 * x + 3 * x ^ 2 + x ^ 3) ≤ (4 - x) * (6 * E) :=
      mul_le_mul_of_nonneg_left hTaylor (le_of_lt h4mx)
    have hid : 6 * (x * (E + 1) - 4 * (E - 1)) =
        6 * (4 + x) - (4 - x) * (6 * E) := by ring
    have hid2 : (4 - x) * (6 + 6 * x + 3 * x ^ 2 + x ^ 3) - 6 * (4 + x) =
        x * (12 + 6 * x + x ^ 2 - x ^ 3) := by ring
    have hnum_neg : x * (E + 1) - 4 * (E - 1) < 0 := by linarith
    have hprod_neg : (E - 1) * g < 0 := by linarith
    by_contra hnot
    push_neg at hnot
    have hge : 0 ≤ (E - 1) * g := mul_nonneg (le_of_lt hEm1) hnot
    linarith
  · intro hRJ
    have hid : (E - 1) * (g + 2) = (2 + x) - (2 - x) * E := by
      linear_combination hg
    have hprod_pos : 0 < (E - 1) * (g + 2) := by linarith
    by_contra hnot
    push_neg at hnot
    have hgp2 : g + 2 ≤ 0 := by linarith
    have hle : (E - 1) * (g + 2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hEm1) hgp2
    linarith
  · constructor
    · intro hg0
      rw [hg0, mul_zero] at hg
      linarith
    · intro heq
      have hprod0 : (E - 1) * g = 0 := by linarith
      rcases mul_eq_zero.mp hprod0 with h0 | h0
      · linarith
      · exact h0

/-- **Theorem 2 (Kompaneets `Δu / u = 4 y` Energy-Injection Lock & Photon Conservation).**
Under non-relativistic Comptonization with Compton parameter `y > 0`, photon number is
strictly conserved (`Δn = 0`) while radiation energy density increases by `Δu = 4 * y * u_0`.
Consequently both total energy density and mean energy per photon strictly increase. -/
theorem kompaneets_energy_injection_4y_and_photon_conservation_theorem
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (u_0 y Delta_u n_0 Delta_n : R)
    (hu0 : 0 < u_0)
    (hy : 0 < y)
    (hn0 : 0 < n_0)
    (hDu : Delta_u = 4 * y * u_0)
    (hDn : Delta_n = 0) :
    0 < Delta_u ∧
    u_0 < u_0 + Delta_u ∧
    n_0 + Delta_n = n_0 ∧
    (n_0 + Delta_n) * u_0 < n_0 * (u_0 + Delta_u) := by
  have h4y : 0 < 4 * y := by linarith
  have hDu_pos : 0 < Delta_u := by
    rw [hDu]
    exact mul_pos h4y hu0
  have hnDu : 0 < n_0 * Delta_u := mul_pos hn0 hDu_pos
  refine ⟨hDu_pos, ?_, ?_, ?_⟩
  · linarith
  · rw [hDn, add_zero]
  · rw [hDn, add_zero]
    have hid : n_0 * (u_0 + Delta_u) - n_0 * u_0 = n_0 * Delta_u := by ring
    linarith

/-- **Theorem 3 (Bose-Einstein `μ`-Distortion Positivity & Equal-Energy `y`-vs-`μ` Ratio).**
Number-conserving energy release at `5×10^4 ≲ z ≲ 2×10^6` produces a Bose-Einstein chemical
potential `μ = c_μ * (Δu / u)` with exact cleared coefficient
`c_μ * (2 * pi^6 - 810 * z3^2) = 9 * pi^4 * z3`.
For `3 < pi` and `0 < z3 < 5/4` (satisfied by `ζ(3) ≈ 1.202057`), proves:
1. Strict denominator positivity `0 < 2 * pi^6 - 810 * z3^2` (`11664 > 10125`),
2. Strict positivity `0 < c_μ`,
3. Strict chemical-potential positivity `0 < Δu_rel → 0 < μ`,
4. Exact equal-energy `y`-vs-`μ` lock: if `4 * c_μ * y = μ` (i.e. `4*y = Δu/u = μ/c_μ`),
   then `μ * (2 * pi^6 - 810 * z3^2) = 36 * pi^4 * z3 * y`. -/
theorem mu_distortion_energy_conversion_positivity_and_bracket_theorem
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (pi z3 c_mu Delta_u_rel mu y : R)
    (hpi3 : 3 < pi)
    (hz3_pos : 0 < z3)
    (hz3_lt : 4 * z3 < 5)
    (hcmu : c_mu * (2 * pi ^ 6 - 810 * z3 ^ 2) = 9 * pi ^ 4 * z3)
    (hmu : mu = c_mu * Delta_u_rel) :
    0 < 2 * pi ^ 6 - 810 * z3 ^ 2 ∧
    0 < c_mu ∧
    (0 < Delta_u_rel → 0 < mu) ∧
    (4 * c_mu * y = mu → mu * (2 * pi ^ 6 - 810 * z3 ^ 2) = 36 * pi ^ 4 * z3 * y) := by
  have hpi_pos : 0 < pi := by linarith
  have hpi2 : 9 < pi ^ 2 := by
    have h1 : (pi - 3) * (pi + 3) > 0 := mul_pos (by linarith) (by linarith)
    have hid : pi ^ 2 - 9 = (pi - 3) * (pi + 3) := by ring
    linarith
  have hpi4 : 81 < pi ^ 4 := by
    have h1 : (pi ^ 2 - 9) * (pi ^ 2 + 9) > 0 := mul_pos (by linarith) (by linarith)
    have hid : pi ^ 4 - 81 = (pi ^ 2 - 9) * (pi ^ 2 + 9) := by ring
    linarith
  have hpi6 : 729 < pi ^ 6 := by
    have h1 : 9 * 81 < pi ^ 2 * pi ^ 4 :=
      mul_lt_mul'' hpi2 hpi4 (by linarith) (by linarith)
    have hid : pi ^ 2 * pi ^ 4 = pi ^ 6 := by ring
    linarith
  have hz3_sq : 16 * z3 ^ 2 < 25 := by
    have h1 : (5 - 4 * z3) * (5 + 4 * z3) > 0 := mul_pos (by linarith) (by linarith)
    have hid : 25 - 16 * z3 ^ 2 = (5 - 4 * z3) * (5 + 4 * z3) := by ring
    linarith
  have hdenom : 0 < 2 * pi ^ 6 - 810 * z3 ^ 2 := by
    have h16 : 16 * (2 * pi ^ 6 - 810 * z3 ^ 2) =
        32 * pi ^ 6 - 810 * (16 * z3 ^ 2) := by ring
    linarith
  have hnum : 0 < 9 * pi ^ 4 * z3 := by
    have h9pi4 : 0 < 9 * pi ^ 4 := by linarith
    exact mul_pos h9pi4 hz3_pos
  have hcmu_pos : 0 < c_mu := by
    by_contra hnot
    push_neg at hnot
    have hle : c_mu * (2 * pi ^ 6 - 810 * z3 ^ 2) ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg hnot (le_of_lt hdenom)
    linarith
  refine ⟨hdenom, hcmu_pos, ?_, ?_⟩
  · intro hDu
    rw [hmu]
    exact mul_pos hcmu_pos hDu
  · intro heq
    linear_combination -heq * (2 * pi ^ 6 - 810 * z3 ^ 2) + 4 * y * hcmu

/-- **Theorem 4 (Exact Redshift-Invariance of tSZ Frequency & Surface Brightness).**
Both the emitted frequency `ν_em = ν_obs * (1 + z)` and CMB temperature `T(z) = T_0 * (1 + z)`
scale identically with `(1 + z) > 0`, cancelling identically in `x(z) = x(0)`. Likewise, the
`(1 + z)^3` blackbody intensity normalization cancels the `(1 + z)^(-3)` cosmological
surface-brightness dimming, proving `ΔI_obs` is 100% redshift-independent. -/
theorem tsz_redshift_invariance_cancellation_theorem
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (h nu_obs k_B T_0 one_plus_z x_0 x_z I_0 I_em I_obs S : R)
    (hkB : 0 < k_B)
    (hT0 : 0 < T_0)
    (hz : 0 < one_plus_z)
    (hx0 : k_B * T_0 * x_0 = h * nu_obs)
    (hxz : k_B * (T_0 * one_plus_z) * x_z = h * (nu_obs * one_plus_z))
    (hIem : I_em = I_0 * one_plus_z ^ 3 * S)
    (hIobs : I_obs * one_plus_z ^ 3 = I_em) :
    x_z = x_0 ∧ I_obs = I_0 * S := by
  have hkT : 0 < k_B * T_0 := mul_pos hkB hT0
  have hkTz : 0 < k_B * T_0 * one_plus_z := mul_pos hkT hz
  have hz3 : 0 < one_plus_z ^ 3 := by
    have h1 : 0 < one_plus_z * one_plus_z * one_plus_z := mul_pos (mul_pos hz hz) hz
    have h2 : one_plus_z ^ 3 = one_plus_z * one_plus_z * one_plus_z := by ring
    linarith
  constructor
  · have hdiff : (k_B * T_0 * one_plus_z) * (x_z - x_0) = 0 := by
      linear_combination hxz - one_plus_z * hx0
    rcases mul_eq_zero.mp hdiff with h0 | h0
    · linarith
    · linarith
  · have hdiff : (I_obs - I_0 * S) * one_plus_z ^ 3 = 0 := by
      linear_combination hIobs + hIem
    rcases mul_eq_zero.mp hdiff with h0 | h0
    · linarith
    · linarith

/-- **Theorem 5 (Optical-Depth-Free `kSZ / tSZ` Ratio & Exact `217.5 GHz` Null Isolation).**
For an isothermal cluster of optical depth `τ_e`, electron temperature `T_e`, and line-of-sight
peculiar velocity `v_pec`, both `τ_e` and `T_0` cancel identically in the cross-relation
`m_e * c * v_pec * ΔT_tSZ + k_B * T_e * g * ΔT_kSZ = 0`.
At the universal tSZ null `g = 0` (`ν_0 ≈ 217.5 GHz`), `ΔT_tSZ = 0` identically while
`ΔT_kSZ ≠ 0` whenever `v_pec, τ_e, T_0 ≠ 0`, isolating peculiar velocities cleanly. -/
theorem ksz_over_tsz_optical_depth_cancellation_and_null_isolation_theorem
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (T_0 tau_e v_pec c k_B T_e m_e g dT_tSZ dT_kSZ : R)
    (hc : 0 < c)
    (hme : 0 < m_e)
    (htSZ : dT_tSZ * (m_e * c ^ 2) = k_B * T_e * tau_e * g * T_0)
    (hkSZ : dT_kSZ * c = -(v_pec * tau_e * T_0)) :
    m_e * c * v_pec * dT_tSZ + k_B * T_e * g * dT_kSZ = 0 ∧
    (g = 0 → dT_tSZ = 0) ∧
    (v_pec ≠ 0 → tau_e ≠ 0 → T_0 ≠ 0 → dT_kSZ ≠ 0) := by
  have hc2 : 0 < c ^ 2 := by rw [sq]; exact mul_pos hc hc
  have hmc2 : 0 < m_e * c ^ 2 := mul_pos hme hc2
  refine ⟨?_, ?_, ?_⟩
  · have hmul : (m_e * c * v_pec * dT_tSZ + k_B * T_e * g * dT_kSZ) * c = 0 := by
      linear_combination v_pec * htSZ + k_B * T_e * g * hkSZ
    rcases mul_eq_zero.mp hmul with h0 | h0
    · exact h0
    · linarith
  · intro hg0
    rw [hg0] at htSZ
    have h0 : dT_tSZ * (m_e * c ^ 2) = 0 := by
      linear_combination htSZ
    rcases mul_eq_zero.mp h0 with hd | hd
    · exact hd
    · linarith
  · intro hv htau hT0 hd0
    rw [hd0, zero_mul] at hkSZ
    have hprod : v_pec * tau_e * T_0 = 0 := by linarith
    rcases mul_eq_zero.mp hprod with hvt | hT
    · rcases mul_eq_zero.mp hvt with hv0 | ht0
      · exact hv hv0
      · exact htau ht0
    · exact hT0 hT

/-- **Theorem 6 (Isothermal Compton-`y` Positivity & Strict Rayleigh-Jeans Decrement Monotonicity).**
For `y = (k_B T_e / (m_e c^2)) * τ_e` and Rayleigh-Jeans decrement `ΔT_RJ = -2 * y * T_0`,
proves `y > 0`, `ΔT_RJ < 0`, and strict monotonicity with cluster electron temperature
`T_e1 < T_e2 → y_1 < y_2 ∧ ΔT_RJ2 < ΔT_RJ1`. -/
theorem compton_y_isothermal_scaling_and_rj_decrement_theorem
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (k_B T_e1 T_e2 m_e c tau_e y_1 y_2 T_0 dT_RJ1 dT_RJ2 : R)
    (hkB : 0 < k_B)
    (hTe1 : 0 < T_e1)
    (hTe12 : T_e1 < T_e2)
    (hme : 0 < m_e)
    (hc : 0 < c)
    (htau : 0 < tau_e)
    (hT0 : 0 < T_0)
    (hy1 : y_1 * (m_e * c ^ 2) = k_B * T_e1 * tau_e)
    (hy2 : y_2 * (m_e * c ^ 2) = k_B * T_e2 * tau_e)
    (hd1 : dT_RJ1 = -(2 * y_1 * T_0))
    (hd2 : dT_RJ2 = -(2 * y_2 * T_0)) :
    0 < y_1 ∧
    dT_RJ1 < 0 ∧
    y_1 < y_2 ∧
    dT_RJ2 < dT_RJ1 := by
  have hc2 : 0 < c ^ 2 := by rw [sq]; exact mul_pos hc hc
  have hmc2 : 0 < m_e * c ^ 2 := mul_pos hme hc2
  have hktau : 0 < k_B * tau_e := mul_pos hkB htau
  have hy1_pos : 0 < y_1 := by
    have hrhs : 0 < k_B * T_e1 * tau_e := mul_pos (mul_pos hkB hTe1) htau
    by_contra hnot
    push_neg at hnot
    have hle : y_1 * (m_e * c ^ 2) ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hnot (le_of_lt hmc2)
    linarith
  have hy12 : y_1 < y_2 := by
    have hdiff : (y_2 - y_1) * (m_e * c ^ 2) = k_B * tau_e * (T_e2 - T_e1) := by
      linear_combination hy2 - hy1
    have hrhs : 0 < k_B * tau_e * (T_e2 - T_e1) := mul_pos hktau (sub_pos.mpr hTe12)
    by_contra hnot
    push_neg at hnot
    have hle : (y_2 - y_1) * (m_e * c ^ 2) ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr hnot) (le_of_lt hmc2)
    linarith
  have hd1_neg : dT_RJ1 < 0 := by
    have h2yT : 0 < 2 * y_1 * T_0 := mul_pos (by linarith) hT0
    linarith
  have hd21 : dT_RJ2 < dT_RJ1 := by
    have h2dyT : 0 < 2 * (y_2 - y_1) * T_0 := mul_pos (by linarith) hT0
    have hid : dT_RJ1 - dT_RJ2 = 2 * (y_2 - y_1) * T_0 := by
      linear_combination hd1 - hd2
    linarith
  exact ⟨hy1_pos, hd1_neg, hy12, hd21⟩

end QOU.StandardModel.SunyaevZeldovichAndCMBDistortionsBridge
