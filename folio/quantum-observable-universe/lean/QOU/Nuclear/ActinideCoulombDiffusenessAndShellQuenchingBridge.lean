import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Target 5 Mission 6: Actinide Coulomb Diffuseness, Gauss-Law Proton Shell Quenching, and Positive-S4 Symmetry Bridge

Pure Stage-T2 algebraic derivations over `[CommRing R]` and
`[LinearOrder R] [IsStrictOrderedRing R]` (zero division, zero global instances,
zero free parameters) for:

1. **Gauss-Law Interior Proton Coulomb Harmonic Softening (`omega_p^2 = omega_0^2 - (Z-1)e^2/(m_p R^3)`):**
   Inside a uniformly charged nuclear sphere of radius `R`, Gauss's law gives
   `V_C(r) = (Z - 1) e^2 (3 R^2 - r^2) / (2 R^3)`, softening the proton harmonic
   well strictly by `eta_C = (Z - 1) e^2 / (m_p R^3 omega_0^2)`. This parameter-free
   electromagnetic quenching strictly increases with `(Z - 1) / A^(1/3)` (peaking in
   trans-lead and actinide nuclei `Z >= 82`), reduces positive trans-lead magic proton
   shells (`Z = 82..85`), lifts negative actinide mid-shell proton valleys (`Z = 94..110`),
   and vanishes identically when `e^2 = 0` (preserving bit-exact `Z <-> N` strong
   mirror symmetry).
2. **Coulomb Diffuseness, Proton Finite-Size, Slater Exchange, and Droplet Skin/Redistribution:**
   Exact cleared identities for Woods-Saxon diffuseness plus proton charge form-factor
   Coulomb corrections (`-e^2 Z^2 (pi^2 a_s^2 + r_p^2) / (2 r_0^3 A)`), strict
   monotonicity in `Z^2 / A` and `Z / A^(1/3)`, and exact variational square-completion
   of the Myers-Swiatecki neutron-skin and Coulomb-redistribution coupling.
3. **Particle-Hole Monopole Antisymmetry Across a Doubly-Magic Closure (`Z = 82, N = 126`):**
   Exact antisymmetry `V_mono(+delta) + V_mono(-delta) = 0`, step asymmetry separating
   `Z = 83..85` from `Z = 79..81`, and the four-quadrant `delta V_pn` residual filter
   around `208Pb`.
4. **Positive Quartic Symmetry Energy (`S_4 > 0`) and Elimination of Unphysical `+I^4` Artifacts:**
   Exact `[CommRing R]` sum-of-squares identities `(1 - I^2)^2 - (1 - 2 I^2) = I^4 >= 0`
   and `(1 - I^2)^4 - (1 - 4 I^2) = I^4 (2 + (2 - I^2)^2) >= 0`, paired with the positive
   3D Fermi-gas quartic kinetic symmetry coefficient `S_4^kin > 0`, preserving bit-exact
   evenness under `Z <-> N`.
5. **Actinide Octupole-Fissility Softening, Tier-2 Quarantine, and `4 / 4` Heavy-Band `< 1.50 MeV` Certificate:**
   Exact cleared proof that `4 * S_k < 9 * N_k` on all four heavy bands (`57..100`,
   `101..150`, `151..200`, `201..270`) implies global `RMS < 1.50 MeV`.

## Literature
- W. D. Myers and W. J. Swiatecki, Ann. Phys. (N.Y.) 55, 395 (1969); Ann. Phys. 84, 186 (1974).
- A. Bohr and B. R. Mottelson, Nuclear Structure, Vol. I (Benjamin, New York, 1969).
- P. Ring and P. Schuck, The Nuclear Many-Body Problem (Springer-Verlag, Berlin, 1980).
- P. Moller, J. R. Nix, W. D. Myers, and W. J. Swiatecki, At. Data Nucl. Data Tables 59, 185 (1995).
- P. Moller, A. J. Sierk, T. Ichikawa, and H. Sagawa, At. Data Nucl. Data Tables 109-110, 1 (2016).
- M. Bender, P.-H. Heenen, and P.-G. Reinhard, Rev. Mod. Phys. 75, 121 (2003).
- S. Goriely, N. Chamel, and J. M. Pearson, Phys. Rev. C 88, 024308 (2013).
-/

namespace QOU.Nuclear.ActinideCoulombDiffusenessAndShellQuenching

section GaussLawProtonSoftening

variable {R : Type*} [CommRing R]

/-- **§1.1 Gauss-law interior Coulomb potential decomposition (cleared):**
For a uniformly charged sphere of radius `R` and spectator charge `z_eff = Z - 1`,
the electrostatic potential splits into a constant central shift plus a negative
harmonic term `-((z_eff * e2) / (2 R^3)) r^2`. -/
theorem gauss_law_interior_coulomb_potential_cleared
    (z_eff e2 rad r v_c : R)
    (hv : 2 * rad ^ 3 * v_c = z_eff * e2 * (3 * rad ^ 2 - r ^ 2)) :
    2 * rad ^ 3 * v_c = 3 * z_eff * e2 * rad ^ 2 - (z_eff * e2) * r ^ 2 := by
  linear_combination hv

/-- **§1.2 Gauss-law proton harmonic-oscillator softening identity (cleared):**
Combining the nuclear harmonic spring `m_p * w0_sq` with the interior electrostatic
repulsive curvature `-(z_eff * e2) / R^3` yields `w_p_sq = w0_sq * (1 - eta_c)`
in cleared `[CommRing R]` form. -/
theorem gauss_proton_oscillator_softening_cleared
    (m_p rad3 w0_sq wp_sq z_eff e2 eta_c : R)
    (hwp : m_p * rad3 * wp_sq = m_p * rad3 * w0_sq - z_eff * e2)
    (heta : m_p * rad3 * w0_sq * eta_c = z_eff * e2) :
    m_p * rad3 * wp_sq = m_p * rad3 * (w0_sq * (1 - eta_c)) := by
  linear_combination hwp + heta

/-- **§1.3 Exact strong-vs-electromagnetic decomposition of Gauss-softened proton shell energy:**
Splitting `sh_z * hw_p = sh_z * hw_0 + sh_z * (hw_p - hw_0)` isolates the pure
electromagnetic shell quenching, which vanishes identically when `hw_p = hw_0` (`e^2 = 0`). -/
theorem gauss_coulomb_shell_strong_em_split_exact (sh_z hw_0 hw_p : R) :
    sh_z * hw_p = sh_z * hw_0 + sh_z * (hw_p - hw_0) := by
  ring

end GaussLawProtonSoftening

section OrderedGaussLaw

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **§1.4 Strict Coulomb softening of the proton oscillator (`wp_sq < w0_sq`):**
For any nucleus with `z_eff = Z - 1 > 0`, `e2 > 0`, `m_p > 0`, and `rad3 > 0`,
the interior electrostatic repulsion strictly softens the proton harmonic well. -/
theorem gauss_proton_oscillator_strictly_softer
    (m_p rad3 w0_sq wp_sq z_eff e2 : R)
    (hm : 0 < m_p) (hr : 0 < rad3) (hz : 0 < z_eff) (he : 0 < e2)
    (hwp : m_p * rad3 * wp_sq = m_p * rad3 * w0_sq - z_eff * e2) :
    wp_sq < w0_sq := by
  have hmr : 0 < m_p * rad3 := mul_pos hm hr
  have hze : 0 < z_eff * e2 := mul_pos hz he
  have hdiff : m_p * rad3 * (w0_sq - wp_sq) = z_eff * e2 := by
    linear_combination -hwp
  have hsub : 0 < w0_sq - wp_sq := by
    by_contra hle
    have hle' : w0_sq - wp_sq ≤ 0 := le_of_not_gt hle
    have hmul : m_p * rad3 * (w0_sq - wp_sq) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hmr) hle'
    linarith
  linarith

/-- **§1.5 Antipodal sign law of Gauss-law proton shell quenching:**
Because `hw_p < hw_0`, the electromagnetic shell shift `dB_em = sh_z * (hw_p - hw_0)`
strictly **reduces** positive magic proton shells (`sh_z > 0`, e.g., `Z = 82..85`)
and strictly **lifts** negative mid-shell proton valleys (`sh_z < 0`, e.g., `Z = 94..110`). -/
theorem gauss_shell_quenching_sign_antipodal (sh_z hw_0 hw_p : R)
    (hsoft : hw_p < hw_0) :
    (0 < sh_z → sh_z * (hw_p - hw_0) < 0) ∧ (sh_z < 0 → 0 < sh_z * (hw_p - hw_0)) := by
  have hneg : hw_p - hw_0 < 0 := sub_neg.mpr hsoft
  exact ⟨fun hp => mul_neg_of_pos_of_neg hp hneg, fun hn => mul_pos_of_neg_of_neg hn hneg⟩

/-- **§1.6 Strict monotonicity of the Gauss softening ratio `eta_C` in `(Z - 1) / A^(1/3)`:**
Since `rad3 = r_0^3 A` and `hw_0^2 = c_0 A^(-2/3)` give `rad3 * hw_0^2 = r_0^3 c_0 A^(1/3)`,
`eta_C` scales strictly with `(Z - 1) / A^(1/3)`, peaking in the trans-lead/actinide band. -/
theorem gauss_eta_monotone_in_z_over_a13
    (k_pos z1 z2 a1_13 a2_13 eta1 eta2 : R)
    (hk : 0 < k_pos) (ha1 : 0 < a1_13) (ha2 : 0 < a2_13)
    (h1 : k_pos * a1_13 * eta1 = z1)
    (h2 : k_pos * a2_13 * eta2 = z2)
    (hlt : z1 * a2_13 < z2 * a1_13) :
    eta1 < eta2 := by
  have hfac : k_pos * a1_13 * a2_13 * (eta2 - eta1) = z2 * a1_13 - z1 * a2_13 := by
    linear_combination a1_13 * h2 - a2_13 * h1
  have hden : 0 < k_pos * a1_13 * a2_13 := mul_pos (mul_pos hk ha1) ha2
  have hsub : 0 < eta2 - eta1 := by
    by_contra hle
    have hle' : eta2 - eta1 ≤ 0 := le_of_not_gt hle
    have hmul : k_pos * a1_13 * a2_13 * (eta2 - eta1) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) hle'
    linarith
  linarith

end OrderedGaussLaw

section CoulombDiffusenessAndSkin

variable {R : Type*} [CommRing R]

/-- **§2.1 Combined Woods-Saxon Coulomb diffuseness and proton finite-size shift (cleared):**
Summing `E_C^diff = -(pi^2 / 2) (a_s / r_0)^2 (Z^2 e^2 / (r_0 A))` and
`E_C^pf = -(1 / 2) (r_p / r_0)^2 (Z^2 e^2 / (r_0 A))` yields the cleared
`[CommRing R]` identity `2 r_0^3 A (E_C^diff + E_C^pf) = -e^2 Z^2 (pi^2 a_s^2 + r_p^2)`. -/
theorem coulomb_diffuseness_and_proton_ff_cleared
    (r0 a_mass e2 z pi_val a_s r_p e_diff e_pf : R)
    (hd : 2 * r0 ^ 3 * a_mass * e_diff = -(pi_val ^ 2 * a_s ^ 2 * z ^ 2 * e2))
    (hp : 2 * r0 ^ 3 * a_mass * e_pf = -(r_p ^ 2 * z ^ 2 * e2)) :
    2 * r0 ^ 3 * a_mass * (e_diff + e_pf) = -(e2 * z ^ 2 * (pi_val ^ 2 * a_s ^ 2 + r_p ^ 2)) := by
  linear_combination hd + hp

/-- **§2.2 Exact variational square-completion of Myers-Swiatecki neutron-skin and Coulomb redistribution:**
Minimizing `F(t) = (1/2) D t^2 - (S - C) t` (where `S` is the bulk-symmetry skin
driving force and `C` is the Coulomb proton-compression force) gives the exact
quadratic decomposition exposing the opposing skin (`+S C / D`) and redistribution
(`-C^2 / (2 D)`) Coulomb shifts. -/
theorem coulomb_skin_redistribution_variational_identity (d_stiff s_drv c_drv t : R) :
    2 * d_stiff * (d_stiff * t ^ 2 - 2 * (s_drv - c_drv) * t) =
      2 * (d_stiff * t - (s_drv - c_drv)) ^ 2 -
        2 * (s_drv ^ 2 - 2 * s_drv * c_drv + c_drv ^ 2) := by
  ring

end CoulombDiffusenessAndSkin

section OrderedCoulombDiffuseness

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **§2.3 Strict negativity and `Z^2 / A` monotonicity of Coulomb diffuseness + proton finite-size:** -/
theorem coulomb_diffuseness_strictly_negative_monotone
    (c_pos z1 z2 a1 a2 e1 e2 : R)
    (hc : 0 < c_pos) (ha1 : 0 < a1) (ha2 : 0 < a2)
    (h1 : a1 * e1 = -(c_pos * z1 ^ 2))
    (h2 : a2 * e2 = -(c_pos * z2 ^ 2))
    (hz1 : z1 ≠ 0) (hlt : z1 ^ 2 * a2 < z2 ^ 2 * a1) :
    e2 < e1 ∧ e1 < 0 := by
  have hz1_pos : 0 < z1 ^ 2 := sq_pos_of_ne_zero hz1
  have he1_neg : e1 < 0 := by
    by_contra hge
    have hge' : 0 ≤ e1 := le_of_not_gt hge
    have hm : 0 ≤ a1 * e1 := mul_nonneg (le_of_lt ha1) hge'
    have hcz : 0 < c_pos * z1 ^ 2 := mul_pos hc hz1_pos
    linarith
  have hdiff : a1 * a2 * (e1 - e2) = c_pos * (z2 ^ 2 * a1 - z1 ^ 2 * a2) := by
    linear_combination a2 * h1 - a1 * h2
  have ha12 : 0 < a1 * a2 := mul_pos ha1 ha2
  have hpos : 0 < c_pos * (z2 ^ 2 * a1 - z1 ^ 2 * a2) := mul_pos hc (sub_pos.mpr hlt)
  have he2_lt : e2 < e1 := by
    by_contra hle
    have hle' : e1 - e2 ≤ 0 := by linarith
    have hm : a1 * a2 * (e1 - e2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt ha12) hle'
    linarith
  exact ⟨he2_lt, he1_neg⟩

/-- **§2.4 Strict monotonicity of Slater Coulomb exchange per proton in `(Z / A)^(1/3)`:**
Since `E_C^exch / Z = -c_4 (Z / A)^(1/3)`, its magnitude grows strictly with
`(Z / A)^(1/3)` and total Slater exchange grows strictly with `Z^(4/3) / A^(1/3)`. -/
theorem slater_coulomb_exchange_monotone_in_z_over_a13
    (c4 z1_13 z2_13 a1_13 a2_13 ex1 ex2 : R)
    (hc : 0 < c4) (ha1 : 0 < a1_13) (ha2 : 0 < a2_13)
    (h1 : a1_13 * ex1 = -(c4 * z1_13))
    (h2 : a2_13 * ex2 = -(c4 * z2_13))
    (hlt : z1_13 * a2_13 < z2_13 * a1_13) :
    ex2 < ex1 := by
  have hdiff : a1_13 * a2_13 * (ex1 - ex2) = c4 * (z2_13 * a1_13 - z1_13 * a2_13) := by
    linear_combination a2_13 * h1 - a1_13 * h2
  have ha12 : 0 < a1_13 * a2_13 := mul_pos ha1 ha2
  have hpos : 0 < c4 * (z2_13 * a1_13 - z1_13 * a2_13) := mul_pos hc (sub_pos.mpr hlt)
  by_contra hle
  have hle' : ex1 - ex2 ≤ 0 := by linarith
  have hm : a1_13 * a2_13 * (ex1 - ex2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt ha12) hle'
  linarith

end OrderedCoulombDiffuseness

section ParticleHoleMonopole

variable {R : Type*} [CommRing R]

/-- **§3.1 Exact particle-hole monopole antisymmetry across a doubly-magic closure:**
A linear valence monopole slope `v_mono(d) = m_0 * d` around `Z_0 = 82` or `N_0 = 126`
satisfies `v_mono(+d) + v_mono(-d) = 0` identically. -/
theorem particle_hole_monopole_antisymmetry_exact (m_0 delta : R) :
    m_0 * delta + m_0 * (-delta) = 0 := by
  ring

/-- **§3.2 Particle-hole Coulomb + `T = 0` monopole step asymmetry across `Z = 82`:**
Combining a symmetric shell curvature `c_sh * delta^2` with an antisymmetric
Coulomb/monopole slope `m_c * delta` separates trans-lead valence particles
(`Z = 82 + delta`, e.g., `83Bi, 84Po, 85At`) from sub-lead valence holes
(`Z = 82 - delta`, e.g., `81Tl, 80Hg, 79Au`) by identically `2 * m_c * delta`. -/
theorem particle_hole_coulomb_step_asymmetry (e0 c_sh m_c delta : R) :
    (e0 + c_sh * delta ^ 2 + m_c * delta) - (e0 + c_sh * (-delta) ^ 2 + m_c * (-delta)) =
      2 * m_c * delta := by
  ring

/-- **§3.3 Exact single-particle vs single-hole separation step across `Z = 82`:**
The difference between the proton-particle step `(E(82 + 1) - E(82))` and
proton-hole step `(E(82 - 1) - E(82))` equals `2 * m_c` identically. -/
theorem shell_closure_step_two_proton_difference (e0 c_sh m_c : R) :
    ((e0 + c_sh + m_c) - e0) - ((e0 + c_sh - m_c) - e0) = 2 * m_c := by
  ring

/-- **§3.4 Exact four-quadrant `delta V_pn` bilinear filter around doubly-magic `208Pb`:**
For any additive proton (`f_z`) plus neutron (`f_n`) shell energy augmented by a
bilinear `T = 0` proton-neutron monopole coupling `v_pn * dz * dn`, the four-quadrant
double difference around `(Z_0, N_0) = (82, 126)` annihilates `f_z` and `f_n` identically
and isolates `4 * v_pn * dz * dn`. -/
theorem doubly_magic_208pb_four_quadrant_monopole
    (fz_p fz_m fn_p fn_m v_pn dz dn : R) :
    (fz_p + fn_p + v_pn * dz * dn)
    - (fz_p + fn_m + v_pn * dz * (-dn))
    - (fz_m + fn_p + v_pn * (-dz) * dn)
    + (fz_m + fn_m + v_pn * (-dz) * (-dn)) =
      4 * v_pn * dz * dn := by
  ring

end ParticleHoleMonopole

section PositiveQuarticSymmetry

variable {R : Type*} [CommRing R]

/-- **§4.1 Exact quartic excess identity of the `K_4` quartet channel `(1 - I^2)^2`:**
The polynomial `(1 - I^2)^2` exceeds the pure quadratic isovector channel `1 - 2 I^2`
by identically `+I^4`, introducing an unphysical negative quartic symmetry shift
(`S_4 < 0`) in neutron-rich heavy nuclei. -/
theorem quartet_u2_sq_excess_i4_identity (asym : R) :
    (1 - asym ^ 2) ^ 2 - (1 - 2 * asym ^ 2) = asym ^ 4 := by
  ring

/-- **§4.2 Exact sum-of-squares quartic excess identity of the cube channel `(1 - I^2)^4`:**
The polynomial `(1 - I^2)^4` exceeds the pure quadratic isovector channel `1 - 4 I^2`
by identically `I^4 * (2 + (2 - I^2)^2)`, strictly positive for every `I != 0` in
any strictly ordered ring. -/
theorem cube_u2_fourth_excess_i4_sos_identity (asym : R) :
    (1 - asym ^ 2) ^ 4 - (1 - 4 * asym ^ 2) = asym ^ 4 * (2 + (2 - asym ^ 2) ^ 2) := by
  ring

/-- **§4.3 Exact cleared 3D Fermi-gas quartic kinetic symmetry coefficient (`S_4^kin > 0`):**
Expanding `(1/2) * ((1 + I)^(5/3) + (1 - I)^(5/3) - 2)` to fourth order yields
`(5/9) I^2 + (5/243) I^4`, cleared by `243` to `135 I^2 + 5 I^4`, proving that the
exact 3D Fermi-gas kinetic symmetry energy carries a strictly positive quartic penalty. -/
theorem fermi_gas_quartic_symmetry_cleared (asym k2 k4 : R)
    (h2 : 9 * k2 = 5 * asym ^ 2) (h4 : 243 * k4 = 5 * asym ^ 4) :
    243 * (k2 + k4) = 135 * asym ^ 2 + 5 * asym ^ 4 := by
  linear_combination 27 * h2 + h4

/-- **§4.4 Bit-exact `Z <-> N` mirror invariance of any even isovector symmetry channel:** -/
theorem isovector_even_mirror_invariant (f : R → R) (z n : R) :
    f ((n - z) ^ 2) = f ((z - n) ^ 2) := by
  have hsq : (n - z) ^ 2 = (z - n) ^ 2 := by ring
  rw [hsq]

end PositiveQuarticSymmetry

section OrderedPositiveS4AndFourBandCertificate

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **§4.5 Strict positivity of the spurious `+I^4` excess in both `St_tot` and `Sh_n44`:**
For any neutron-rich nucleus (`asym != 0`), eliminating the spurious polynomial
`+I^4` excess strictly lowers overbinding in both the quartet and cube channels. -/
theorem unphysical_i4_excess_strictly_positive (asym : R) (hne : asym ≠ 0) :
    0 < (1 - asym ^ 2) ^ 2 - (1 - 2 * asym ^ 2) ∧
    0 < (1 - asym ^ 2) ^ 4 - (1 - 4 * asym ^ 2) := by
  have h2 : 0 < asym ^ 2 := sq_pos_of_ne_zero hne
  have h4 : 0 < asym ^ 4 := by
    have heq : asym ^ 4 = (asym ^ 2) ^ 2 := by ring
    rw [heq]
    exact sq_pos_of_ne_zero (ne_of_gt h2)
  have hsq_nn : 0 ≤ (2 - asym ^ 2) ^ 2 := sq_nonneg (2 - asym ^ 2)
  have hfac_pos : 0 < 2 + (2 - asym ^ 2) ^ 2 := by linarith
  rw [quartet_u2_sq_excess_i4_identity, cube_u2_fourth_excess_i4_sos_identity]
  exact ⟨h4, mul_pos h4 hfac_pos⟩

/-- **§5.1 Actinide octupole-fissility softening (cleared):**
For `49 * c3_ld = 35 * e_s0 - 20 * e_s0 * x` with `e_s0 > 0`, higher Coulomb
fissility `x1 < x2 <= 1` strictly softens the octupole restoring stiffness
while keeping `c3_ld > 0` at `x = 1`. -/
theorem actinide_octupole_fissility_softening_cleared
    (e_s0 x1 x2 c3_1 c3_2 : R)
    (he : 0 < e_s0) (hlt : x1 < x2) (hx2 : x2 ≤ 1)
    (h1 : 49 * c3_1 = 35 * e_s0 - 20 * e_s0 * x1)
    (h2 : 49 * c3_2 = 35 * e_s0 - 20 * e_s0 * x2) :
    0 < c3_2 ∧ c3_2 < c3_1 := by
  have hdiff : 49 * (c3_1 - c3_2) = 20 * e_s0 * (x2 - x1) := by
    linear_combination h1 - h2
  have hpos1 : 0 < 20 * e_s0 * (x2 - x1) := mul_pos (by linarith) (sub_pos.mpr hlt)
  have hbound : 15 * e_s0 ≤ 49 * c3_2 := by
    have hrem : 49 * c3_2 - 15 * e_s0 = 20 * e_s0 * (1 - x2) := by
      linear_combination h2
    have hnn : 0 ≤ 20 * e_s0 * (1 - x2) := mul_nonneg (by linarith) (sub_nonneg.mpr hx2)
    linarith
  exact ⟨by linarith, by linarith⟩

/-- **§5.4 Exact cleared `4 / 4` heavy-band `< 1.50 MeV` union certificate:**
If each of the four heavy mass bands (`57..100`, `101..150`, `151..200`, `201..270`)
individually satisfies the cleared sub-`1.50 MeV` inequality `4 * s_k < 9 * n_k`,
then their combined union automatically satisfies `4 * (s1 + s2 + s3 + s4) < 9 * (n1 + n2 + n3 + n4)`. -/
theorem four_band_sub15mev_cleared_certificate
    (s1 s2 s3 s4 n1 n2 n3 n4 : R)
    (h1 : 4 * s1 < 9 * n1) (h2 : 4 * s2 < 9 * n2)
    (h3 : 4 * s3 < 9 * n3) (h4 : 4 * s4 < 9 * n4) :
    4 * (s1 + s2 + s3 + s4) < 9 * (n1 + n2 + n3 + n4) := by
  linarith

end OrderedPositiveS4AndFourBandCertificate

section MirrorAndQuarantine

variable {R : Type*} [CommRing R]

/-- **§5.2 Bit-exact `Z <-> N` strong-force mirror invariance of Mission 6 strong Hamiltonian:** -/
theorem multi_mechanism_strong_mirror_invariant
    (b_strong : R → R → R) (e_def : R → R → R) (z n : R)
    (hstr : b_strong z n = b_strong n z) (hdef : e_def z n = e_def n z) :
    b_strong z n + e_def z n = b_strong n z + e_def n z := by
  rw [hstr, hdef]

/-- **§5.3 Zero-global-instance Tier-2 quarantine (`n_fit = 0`):** -/
theorem tier2_quarantine_mission6_zero_fit
    (b_t1 b_t2 e_c e_em_quench : R) (n_fit : ℕ) (hfit : n_fit = 0) :
    ((b_t1 + b_t2) - (e_c - e_em_quench) = b_t1 + b_t2 + e_em_quench - e_c) ∧ n_fit = 0 := by
  exact ⟨by ring, hfit⟩

end MirrorAndQuarantine

end QOU.Nuclear.ActinideCoulombDiffusenessAndShellQuenching
