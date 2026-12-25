import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# F24 Strangler Bridge: Internal QOU RMF + Wigner–Seitz Crust EOS,
# Relativistic Cowling / Detweiler–Lindblom `f`-Mode Pulsations & Hartle–Thorne Quadrupole

Pure Stage-T2 (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
division-free, constructive ordered-ring, complete proofs using only prebuilt Mathlib
ring/order tactics) algebraic and order formalization backing the F24 external-formula
drain (`#19120`):

1. **Internal QOU Wigner–Seitz Lattice Crust Factor & Negative Lattice Pressure:**
   Exact polynomial factorization `2 - 3 x + x^3 = (1 - x)^2 (2 + x)` for the Wigner–Seitz
   electrostatic factor `f_WS(u) = 1 - (3/2) u^(1/3) + (1/2) u` (`x = u^(1/3) ∈ (0, 1)`),
   proving positivity, strict antitonicity in filling fraction, and strict negativity of the
   Wigner–Seitz lattice pressure derivative `u f'_WS(u) = -(1/2) x (1 - x^2) < 0`.
2. **Surface–Coulomb Virial Equilibrium & Optimal Cluster Mass:**
   Exact virial total energy `E_fin = 3 E_c = (3/2) E_s`, cleared cube law
   `8 E_fin^3 = 54 a_s^2 c_0`, and strict antitonicity of optimal cluster size `A` in `f_WS`.
3. **Relativistic Cowling Surface Boundary Condition (`ΔP(R) = 0`) & Kelvin Benchmark:**
   From the cleared surface boundary condition `ω^2 R^2 e_Λ V + Φ' e_{2Φ} W = 0`, proves
   strictly opposite surface signs (`W > 0 → V < 0`), exact cleared compactness scaling
   `(M ω)^2 = ℓ C^3`, and strict Cowling excess over full-GR potential-perturbed Kelvin
   oscillations (`ω_C^2 > 2 ω_GR^2` for `ℓ = 2`).
4. **Full-GR Detweiler–Lindblom Quasinormal Mode `Q_f` & Einstein Quadrupole Damping:**
   From `2 Q_f ω_i = ω_r` and `τ_f ω_i = 1`, proves `2 Q_f = ω_r τ_f`, strict monotonicity
   of `Q_f` in `τ_f`, positivity of the Einstein quadrupole radiation damping time `τ_f`,
   and the exact rational uniform-sphere benchmark `625 R^4 = 32 M^3 τ_geom`.
5. **Hartle–Thorne 2nd-Order Rotational Quadrupole Kerr Ceiling & Roche Keplerian Spin:**
   From `5 J^2 (Q_bar - 1) = 8 K M^4`, proves `1 < Q_bar` (strictly exceeding the Kerr
   black-hole limit `Q_bar_Kerr = 1` whenever `K > 0`), and from the Roche mass-shedding
   geometry `2 R_eq = 3 R`, proves `27 Ω_K^2 R^3 = 8 M`, strict sub-Newtonian breakup
   `Ω_K < Ω_Newt`, and strict radius antitonicity of the Keplerian spin ceiling.
-/

namespace QOU.Nuclear.CowlingFModeHartleThorneAndRMFCrustBridge

/-! ## §1. Wigner–Seitz Electrostatic Crust Factor & Lattice Pressure -/

section WignerSeitzCrustAlgebra

variable {R : Type*} [CommRing R]

/-- **Exact Wigner–Seitz Electrostatic Factorization:**
Setting `x = u^(1/3)`, twice the exact Gauss-law Wigner–Seitz factor
`f_WS(u) = 1 - (3/2) x + (1/2) x^3` factors identically as `(1 - x)^2 (2 + x)`. -/
theorem wigner_seitz_exact_factorization (x : R) :
    2 - 3 * x + x ^ 3 = (1 - x) ^ 2 * (2 + x) := by
  ring

/-- **Exact Wigner–Seitz Difference Identity:**
For any `x₁, x₂`, the difference of scaled Wigner–Seitz factors satisfies
`(2 - 3 x₁ + x₁^3) - (2 - 3 x₂ + x₂^3) = (x₂ - x₁) (3 - x₁^2 - x₁ x₂ - x₂^2)`. -/
theorem wigner_seitz_difference_identity (x1 x2 : R) :
    (2 - 3 * x1 + x1 ^ 3) - (2 - 3 * x2 + x2 ^ 3) =
      (x2 - x1) * (3 - (x1 ^ 2 + x1 * x2 + x2 ^ 2)) := by
  ring

/-- **Exact Wigner–Seitz Lattice Pressure Derivative Factorization:**
Twice the logarithmic filling-fraction derivative `u f'_WS(u) = -(1/2) x + (1/2) x^3`
factors identically as `-x (1 - x) (1 + x)`. -/
theorem wigner_seitz_lattice_pressure_factorization (x : R) :
    -x + x ^ 3 = -x * (1 - x) * (1 + x) := by
  ring

end WignerSeitzCrustAlgebra

section WignerSeitzCrustOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict Positivity of the Wigner–Seitz Electrostatic Factor:**
For every interior filling fraction `0 < x < 1` (`u = x^3 ∈ (0, 1)`),
`0 < 2 - 3 x + x^3`. -/
theorem wigner_seitz_factor_pos (x : R) (hx0 : 0 < x) (hx1 : x < 1) :
    0 < 2 - 3 * x + x ^ 3 := by
  rw [wigner_seitz_exact_factorization]
  have h1 : 0 < 1 - x := by linarith
  have h2 : 0 < 2 + x := by linarith
  have hsq : 0 < (1 - x) ^ 2 := pow_pos h1 2
  exact mul_pos hsq h2

/-- **Strict Antitonicity of `f_WS` in Filling Fraction:**
As baryon density increases (`0 < x₁ < x₂ < 1`), the Wigner–Seitz electrostatic
reduction factor strictly decreases (`2 - 3 x₂ + x₂^3 < 2 - 3 x₁ + x₁^3`). -/
theorem wigner_seitz_factor_strict_antitone (x1 x2 : R)
    (hx1_pos : 0 < x1) (hLt : x1 < x2) (hx2_lt1 : x2 < 1) :
    2 - 3 * x2 + x2 ^ 3 < 2 - 3 * x1 + x1 ^ 3 := by
  have hx1_lt1 : x1 < 1 := lt_trans hLt hx2_lt1
  have hx2_pos : 0 < x2 := lt_trans hx1_pos hLt
  have h1 : x1 ^ 2 < 1 := by nlinarith
  have h2 : x1 * x2 < 1 := by nlinarith
  have h3 : x2 ^ 2 < 1 := by nlinarith
  have hfac : 0 < 3 - (x1 ^ 2 + x1 * x2 + x2 ^ 2) := by linarith
  have hdx : 0 < x2 - x1 := by linarith
  have hdiff : 0 < (x2 - x1) * (3 - (x1 ^ 2 + x1 * x2 + x2 ^ 2)) := mul_pos hdx hfac
  have hid := wigner_seitz_difference_identity x1 x2
  linarith

/-- **Strict Negativity of the Wigner–Seitz Lattice Pressure Correction:**
For every `0 < x < 1`, `-x + x^3 < 0`, certifying that the Coulomb lattice strictly
reduces the total crust pressure below the ideal relativistic electron pressure `P_e`. -/
theorem wigner_seitz_lattice_pressure_neg (x : R) (hx0 : 0 < x) (hx1 : x < 1) :
    -x + x ^ 3 < 0 := by
  have h1 : 0 < 1 - x := by linarith
  have h2 : 0 < 1 + x := by linarith
  have hprod : 0 < x * (1 - x) * (1 + x) := mul_pos (mul_pos hx0 h1) h2
  have hid := wigner_seitz_lattice_pressure_factorization x
  linarith

end WignerSeitzCrustOrder

/-! ## §2. Surface–Coulomb Virial Equilibrium & Optimal Cluster Size -/

section VirialClusterAlgebra

variable {R : Type*} [CommRing R]

/-- **Surface–Coulomb Virial Energy Partition:**
At the nuclear cluster virial optimum `E_s = 2 E_c`, total finite-size energy
`E_fin = E_s + E_c` satisfies `E_fin = 3 E_c` and `2 E_fin = 3 E_s`. -/
theorem surface_coulomb_virial_partition (es ec efin : R)
    (hVir : es = 2 * ec) (hTot : efin = es + ec) :
    efin = 3 * ec ∧ 2 * efin = 3 * es := by
  constructor <;> rw [hTot, hVir] <;> ring

/-- **Cleared Virial Cube Law for Finite-Size Cluster Energy:**
Writing `a = A^(1/3)`, `c₀ = a_C Y_e² f_WS`, with `E_s * a = a_s`, `E_c = c₀ * a^2`,
`E_s = 2 E_c`, and `E_fin = E_s + E_c`, eliminating `a` yields the exact polynomial law
`8 E_fin^3 = 54 a_s^2 c₀` (`= 27 · (2 a_s^2 c₀)`). -/
theorem surface_coulomb_virial_cube_law (a_s c0 a es ec efin : R)
    (hEs : es * a = a_s)
    (hEc : ec = c0 * a ^ 2)
    (hVir : es = 2 * ec)
    (hTot : efin = es + ec) :
    8 * efin ^ 3 = 54 * a_s ^ 2 * c0 := by
  have h1 : efin = 3 * ec := by rw [hTot, hVir]; ring
  have h2 : a_s = 2 * c0 * a ^ 3 := by
    calc a_s = es * a := hEs.symm
      _ = (2 * ec) * a := by rw [hVir]
      _ = (2 * (c0 * a ^ 2)) * a := by rw [hEc]
      _ = 2 * c0 * a ^ 3 := by ring
  calc 8 * efin ^ 3 = 8 * (3 * ec) ^ 3 := by rw [h1]
    _ = 216 * (c0 * a ^ 2) ^ 3 := by rw [hEc]; ring
    _ = 54 * (2 * c0 * a ^ 3) ^ 2 * c0 := by ring
    _ = 54 * a_s ^ 2 * c0 := by rw [h2]

end VirialClusterAlgebra

section VirialClusterOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Optimal Cluster Mass Growth Toward Crust–Core Transition:**
From `a_s = 2 a_C Y_e^2 A f_WS`, a strictly smaller Wigner–Seitz factor `0 < f₂ < f₁`
(higher filling fraction `u`) forces a strictly larger optimal cluster mass `A₁ < A₂`. -/
theorem cluster_mass_strict_antitone_in_fws (a_s c_y f1 f2 a1 a2 : R)
    (hcy : 0 < c_y) (hf2 : 0 < f2) (hfLt : f2 < f1)
    (ha1 : 0 < a1)
    (h1 : 2 * c_y * f1 * a1 = a_s)
    (h2 : 2 * c_y * f2 * a2 = a_s) :
    a1 < a2 := by
  have heq : 2 * c_y * f1 * a1 = 2 * c_y * f2 * a2 := by rw [h1, h2]
  have hpos : 0 < 2 * c_y := by linarith
  have hlt1 : 2 * c_y * f2 * a1 < 2 * c_y * f1 * a1 := by
    have hmul : f2 * a1 < f1 * a1 := mul_lt_mul_of_pos_right hfLt ha1
    have hmul2 := mul_lt_mul_of_pos_left hmul hpos
    linarith
  have hlt2 : 2 * c_y * f2 * a1 < 2 * c_y * f2 * a2 := by linarith
  have hcoef : 0 < 2 * c_y * f2 := mul_pos hpos hf2
  exact lt_of_mul_lt_mul_left hlt2 (le_of_lt hcoef)

end VirialClusterOrder

/-! ## §3. Relativistic Cowling Surface Boundary Condition & Kelvin Benchmark -/

section CowlingPulsation

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Relativistic Cowling Surface Boundary Condition (`ΔP(R) = 0`) Opposite-Sign Law:**
From the cleared surface equation `ω^2 R^2 e_Λ V + Φ' e_{2Φ} W = 0` with strictly
positive metric factors and frequency, a positive radial displacement `W > 0` forces a
strictly negative tangential displacement potential `V < 0`. -/
theorem cowling_surface_bc_opposite_sign (w2 r2 eLam dPhi e2Phi w v : R)
    (hw2 : 0 < w2) (hr2 : 0 < r2) (heL : 0 < eLam)
    (hdP : 0 < dPhi) (he2P : 0 < e2Phi) (hW : 0 < w)
    (hBC : w2 * r2 * eLam * v + dPhi * e2Phi * w = 0) :
    v < 0 := by
  have hcoef : 0 < w2 * r2 * eLam := mul_pos (mul_pos hw2 hr2) heL
  have hterm : 0 < dPhi * e2Phi * w := mul_pos (mul_pos hdP he2P) hW
  have hprod : w2 * r2 * eLam * v < 0 := by linarith
  nlinarith

/-- **Cleared Relativistic Cowling Incompressible Kelvin Mode Scaling:**
From `C R = M` and `ω^2 R^3 = ℓ M`, eliminating `M` yields `(M ω)^2 = ℓ C^3`. -/
theorem cowling_kelvin_compactness_law (m r c w2 ell : R)
    (hr : 0 < r) (hC : c * r = m) (hOsc : w2 * r ^ 3 = ell * m) :
    m ^ 2 * w2 = ell * c ^ 3 := by
  have hr3 : (0 : R) < r ^ 3 := pow_pos hr 3
  have hcr3 : c ^ 3 * r ^ 3 = m ^ 3 := by
    calc c ^ 3 * r ^ 3 = (c * r) ^ 3 := by ring
      _ = m ^ 3 := by rw [hC]
  have hcl : r ^ 3 * (m ^ 2 * w2) = r ^ 3 * (ell * c ^ 3) := by
    calc r ^ 3 * (m ^ 2 * w2) = m ^ 2 * (w2 * r ^ 3) := by ring
      _ = m ^ 2 * (ell * m) := by rw [hOsc]
      _ = ell * m ^ 3 := by ring
      _ = ell * (c ^ 3 * r ^ 3) := by rw [hcr3]
      _ = r ^ 3 * (ell * c ^ 3) := by ring
  exact mul_left_cancel₀ (ne_of_gt hr3) hcl

/-- **Exact Cowling Overestimate on the Quadrupole (`ℓ = 2`) Incompressible Benchmark:**
Comparing Cowling `ω_C^2 R^3 = 2 M` against full potential-perturbed Kelvin
`5 ω_GR^2 R^3 = 4 M` proves `2 ω_C^2 = 5 ω_GR^2` and hence `2 ω_GR^2 < ω_C^2` (strict
Cowling frequency shift from neglecting metric perturbations `δg_{μν}`). -/
theorem cowling_exceeds_metric_perturbed_kelvin (m r wC2 wGR2 : R)
    (hm : 0 < m) (hr : 0 < r)
    (hC : wC2 * r ^ 3 = 2 * m)
    (hGR : 5 * wGR2 * r ^ 3 = 4 * m) :
    2 * wC2 = 5 * wGR2 ∧ 2 * wGR2 < wC2 := by
  have hr3 : (0 : R) < r ^ 3 := pow_pos hr 3
  have hcl : r ^ 3 * (2 * wC2) = r ^ 3 * (5 * wGR2) := by
    calc r ^ 3 * (2 * wC2) = 2 * (wC2 * r ^ 3) := by ring
      _ = 2 * (2 * m) := by rw [hC]
      _ = 4 * m := by ring
      _ = 5 * wGR2 * r ^ 3 := hGR.symm
      _ = r ^ 3 * (5 * wGR2) := by ring
  have heq : 2 * wC2 = 5 * wGR2 := mul_left_cancel₀ (ne_of_gt hr3) hcl
  have hwGR_pos : 0 < wGR2 := by nlinarith
  exact ⟨heq, by linarith⟩

end CowlingPulsation

/-! ## §4. Full-GR Quasinormal Mode Quality Factor & Einstein Quadrupole Damping -/

section QuasinormalModeAndQuadrupoleDamping

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Exact Quasinormal Mode Quality Factor Identity:**
From `2 Q_f ω_i = ω_r` and `τ_f ω_i = 1` with `ω_i > 0`, cancelling `ω_i` yields
`2 Q_f = ω_r τ_f` (equivalently `Q_f = π f_f τ_f` when `ω_r = 2 π f_f`). -/
theorem qnm_quality_factor_cleared (qf wr wi tau : R)
    (hwi : 0 < wi)
    (hQ : 2 * qf * wi = wr)
    (hTau : tau * wi = 1) :
    2 * qf = wr * tau := by
  have hcl : (2 * qf) * wi = (wr * tau) * wi := by
    calc (2 * qf) * wi = wr := hQ
      _ = wr * 1 := by ring
      _ = wr * (tau * wi) := by rw [hTau]
      _ = (wr * tau) * wi := by ring
  exact mul_right_cancel₀ (ne_of_gt hwi) hcl

/-- **Strict Monotonicity of Quality Factor `Q_f` in Damping Time `τ_f`:**
At fixed oscillation frequency `ω_r > 0`, a longer radiation damping time `τ₁ < τ₂`
strictly increases the quality factor `Q₁ < Q₂`. -/
theorem qnm_quality_factor_mono_in_tau (wr tau1 tau2 q1 q2 : R)
    (hwr : 0 < wr) (hLt : tau1 < tau2)
    (h1 : 2 * q1 = wr * tau1) (h2 : 2 * q2 = wr * tau2) :
    q1 < q2 := by
  have hmul : wr * tau1 < wr * tau2 := mul_lt_mul_of_pos_left hLt hwr
  linarith

/-- **Positivity of Einstein Quadrupole Radiation Damping Time:**
From `75 K_mode = 4 π ω^4 D_2^2 τ_geom` with positive mode kinetic energy `K_mode > 0`,
`π > 0`, `ω > 0`, and non-zero quadrupole integral `D_2 ≠ 0`, the damping time is
strictly positive (`0 < τ_geom`). -/
theorem einstein_quadrupole_damping_time_pos (kmode pi_c w d2 tau_g : R)
    (hk : 0 < kmode) (hpi : 0 < pi_c) (hw : 0 < w) (hd2 : d2 ≠ 0)
    (hQuad : 75 * kmode = 4 * pi_c * w ^ 4 * d2 ^ 2 * tau_g) :
    0 < tau_g := by
  have hw4 : (0 : R) < w ^ 4 := pow_pos hw 4
  have hd2_sq : (0 : R) < d2 ^ 2 := by
    rcases lt_or_gt_of_ne hd2 with hlt | hgt
    · nlinarith
    · exact pow_pos hgt 2
  have hpref : 0 < 4 * pi_c * w ^ 4 * d2 ^ 2 := by
    have h1 : 0 < 4 * pi_c := by linarith
    exact mul_pos (mul_pos h1 hw4) hd2_sq
  nlinarith

/-- **Exact Detweiler (1975) / Balbinski–Schutz (1982) Uniform-Sphere Analytical Benchmark:**
On a uniform incompressible Newtonian sphere (`5 ω^2 R^3 = 4 M`, `2 π D_2 = 3 M R^2 B`,
`2 π K_mode = 3 M R^2 B^2`), Einstein's quadrupole eigenfunction formula
`75 K_mode = 4 π ω^4 D_2^2 τ_geom` reduces identically to `625 R^4 = 32 M^3 τ_geom`
(`1 / τ_geom = (32/625) M^3 / R^4`). -/
theorem einstein_quadrupole_uniform_sphere_exact_32_over_625
    (m r w2 pi_c b d2 kmode tau_g : R)
    (hm : 0 < m) (hr : 0 < r) (hpi : 0 < pi_c) (hb : 0 < b)
    (hOsc : 5 * w2 * r ^ 3 = 4 * m)
    (hD2 : 2 * pi_c * d2 = 3 * m * r ^ 2 * b)
    (hK : 2 * pi_c * kmode = 3 * m * r ^ 2 * b ^ 2)
    (hQuad : 75 * kmode = 4 * pi_c * w2 ^ 2 * d2 ^ 2 * tau_g) :
    625 * r ^ 4 = 32 * m ^ 3 * tau_g := by
  have hscale : (0 : R) < 25 * pi_c * m * r ^ 6 * b ^ 2 := by
    have hr6 : (0 : R) < r ^ 6 := pow_pos hr 6
    have hb2 : (0 : R) < b ^ 2 := pow_pos hb 2
    have h1 : (0 : R) < 25 * pi_c := by linarith
    exact mul_pos (mul_pos (mul_pos h1 hm) hr6) hb2
  have hcl : (25 * pi_c * m * r ^ 6 * b ^ 2) * (625 * r ^ 4) =
      (25 * pi_c * m * r ^ 6 * b ^ 2) * (32 * m ^ 3 * tau_g) := by
    have hstep1 : 2 * pi_c * (75 * kmode) = 2 * pi_c * (4 * pi_c * w2 ^ 2 * d2 ^ 2 * tau_g) :=
      congrArg (fun t => 2 * pi_c * t) hQuad
    have hlhs : 2 * pi_c * (75 * kmode) = 225 * m * r ^ 2 * b ^ 2 := by
      calc 2 * pi_c * (75 * kmode) = 75 * (2 * pi_c * kmode) := by ring
        _ = 75 * (3 * m * r ^ 2 * b ^ 2) := by rw [hK]
        _ = 225 * m * r ^ 2 * b ^ 2 := by ring
    have hrhs : 25 * r ^ 6 * (2 * pi_c * (4 * pi_c * w2 ^ 2 * d2 ^ 2 * tau_g)) =
        288 * m ^ 4 * r ^ 4 * b ^ 2 * tau_g := by
      calc 25 * r ^ 6 * (2 * pi_c * (4 * pi_c * w2 ^ 2 * d2 ^ 2 * tau_g))
          = 2 * (5 * w2 * r ^ 3) ^ 2 * (2 * pi_c * d2) ^ 2 * tau_g := by ring
        _ = 2 * (4 * m) ^ 2 * (3 * m * r ^ 2 * b) ^ 2 * tau_g := by rw [hOsc, hD2]
        _ = 288 * m ^ 4 * r ^ 4 * b ^ 2 * tau_g := by ring
    have hcomb : 25 * r ^ 6 * (225 * m * r ^ 2 * b ^ 2) = 288 * m ^ 4 * r ^ 4 * b ^ 2 * tau_g := by
      rw [← hlhs, hstep1, hrhs]
    have hcomb2 : 9 * (625 * m * r ^ 8 * b ^ 2) = 9 * (32 * m ^ 4 * r ^ 4 * b ^ 2 * tau_g) := by
      linarith
    have hcomb3 : 625 * m * r ^ 8 * b ^ 2 = 32 * m ^ 4 * r ^ 4 * b ^ 2 * tau_g := by
      linarith
    calc (25 * pi_c * m * r ^ 6 * b ^ 2) * (625 * r ^ 4)
        = 25 * pi_c * r ^ 2 * (625 * m * r ^ 8 * b ^ 2) := by ring
      _ = 25 * pi_c * r ^ 2 * (32 * m ^ 4 * r ^ 4 * b ^ 2 * tau_g) := by rw [hcomb3]
      _ = (25 * pi_c * m * r ^ 6 * b ^ 2) * (32 * m ^ 3 * tau_g) := by ring
  exact mul_left_cancel₀ (ne_of_gt hscale) hcl

end QuasinormalModeAndQuadrupoleDamping

/-! ## §5. Hartle–Thorne 2nd-Order Rotational Quadrupole & Roche Keplerian Spin -/

section HartleThorneQuadrupoleAndRoche

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Hartle–Thorne 2nd-Order Rotational Quadrupole Kerr-Limit Ceiling (`Q_bar > 1`):**
From the exact exterior matching identity `5 J^2 (Q_bar - 1) = 8 K M^4` with non-zero
angular momentum `J ≠ 0`, `M > 0`, and positive exterior quadrupole constant `K > 0`,
every rotating neutron star strictly exceeds the Kerr black-hole limit `Q_bar_Kerr = 1`. -/
theorem hartle_thorne_quadrupole_exceeds_kerr_limit (qbar j k_ext m : R)
    (hj : j ≠ 0) (hk : 0 < k_ext) (hm : 0 < m)
    (hMatch : 5 * j ^ 2 * (qbar - 1) = 8 * k_ext * m ^ 4) :
    1 < qbar := by
  have hj2 : (0 : R) < j ^ 2 := by
    rcases lt_or_gt_of_ne hj with hlt | hgt
    · nlinarith
    · exact pow_pos hgt 2
  have hm4 : (0 : R) < m ^ 4 := pow_pos hm 4
  have hrhs : 0 < 8 * k_ext * m ^ 4 := by
    have h1 : 0 < 8 * k_ext := by linarith
    exact mul_pos h1 hm4
  have h5j2 : 0 < 5 * j ^ 2 := by linarith
  nlinarith

/-- **Strict Monotonicity of `Q_bar_HT` in Exterior Matching Constant `K`:**
At fixed `M > 0` and `J ≠ 0`, `K₁ < K₂` implies `Q_bar₁ < Q_bar₂`. -/
theorem hartle_thorne_quadrupole_mono_in_K (q1 q2 j k1 k2 m : R)
    (hj : j ≠ 0) (hm : 0 < m) (hLt : k1 < k2)
    (h1 : 5 * j ^ 2 * (q1 - 1) = 8 * k1 * m ^ 4)
    (h2 : 5 * j ^ 2 * (q2 - 1) = 8 * k2 * m ^ 4) :
    q1 < q2 := by
  have hj2 : (0 : R) < j ^ 2 := by
    rcases lt_or_gt_of_ne hj with hlt | hgt
    · nlinarith
    · exact pow_pos hgt 2
  have hm4 : (0 : R) < m ^ 4 := pow_pos hm 4
  have h5j2 : 0 < 5 * j ^ 2 := by linarith
  have hrhs : 8 * k1 * m ^ 4 < 8 * k2 * m ^ 4 := by
    have hk : 8 * k1 < 8 * k2 := by linarith
    exact mul_lt_mul_of_pos_right hk hm4
  nlinarith

/-- **Exact Roche Mass-Shedding Keplerian Spin Law & Sub-Newtonian Bound:**
From the exact Roche equatorial bulge `2 R_eq = 3 R` and equatorial breakup balance
`Ω_K^2 R_eq^3 = M`, eliminating `R_eq` yields `27 Ω_K^2 R^3 = 8 M`, proving that the
Roche Keplerian spin limit is strictly below the spherical Newtonian breakup rate
`Ω_Newt^2 R^3 = M` (`Ω_K < Ω_Newt`). -/
theorem roche_keplerian_cleared_and_sub_newtonian (m r req ok on_s : R)
    (hr : 0 < r) (hok : 0 < ok) (hon : 0 < on_s)
    (hRoche : 2 * req = 3 * r)
    (hKep : ok ^ 2 * req ^ 3 = m)
    (hNewt : on_s ^ 2 * r ^ 3 = m) :
    27 * ok ^ 2 * r ^ 3 = 8 * m ∧ ok < on_s := by
  have hcl : 27 * ok ^ 2 * r ^ 3 = 8 * m := by
    calc 27 * ok ^ 2 * r ^ 3 = ok ^ 2 * (3 * r) ^ 3 := by ring
      _ = ok ^ 2 * (2 * req) ^ 3 := by rw [← hRoche]
      _ = 8 * (ok ^ 2 * req ^ 3) := by ring
      _ = 8 * m := by rw [hKep]
  have hr3 : (0 : R) < r ^ 3 := pow_pos hr 3
  have hsq_eq : 27 * ok ^ 2 = 8 * on_s ^ 2 := by
    have hmul : r ^ 3 * (27 * ok ^ 2) = r ^ 3 * (8 * on_s ^ 2) := by
      calc r ^ 3 * (27 * ok ^ 2) = 27 * ok ^ 2 * r ^ 3 := by ring
        _ = 8 * m := hcl
        _ = 8 * (on_s ^ 2 * r ^ 3) := by rw [hNewt]
        _ = r ^ 3 * (8 * on_s ^ 2) := by ring
    exact mul_left_cancel₀ (ne_of_gt hr3) hmul
  have hon2 : 0 < on_s ^ 2 := pow_pos hon 2
  have hsq_lt : ok ^ 2 < on_s ^ 2 := by linarith
  exact ⟨hcl, by nlinarith⟩

/-- **Strict Radius Antitonicity of the Roche Keplerian Spin Ceiling:**
At fixed mass `M > 0`, a more compact star (`0 < R₁ < R₂`) supports a strictly higher
Keplerian mass-shedding frequency (`Ω_{K,2} < Ω_{K,1}`). -/
theorem roche_keplerian_strict_antitone_in_radius (m r1 r2 ok1 ok2 : R)
    (hr1 : 0 < r1) (hLt : r1 < r2) (hok1 : 0 < ok1) (hok2 : 0 < ok2)
    (h1 : 27 * ok1 ^ 2 * r1 ^ 3 = 8 * m)
    (h2 : 27 * ok2 ^ 2 * r2 ^ 3 = 8 * m) :
    ok2 < ok1 := by
  have hr2 : 0 < r2 := lt_trans hr1 hLt
  have hr3_lt : r1 ^ 3 < r2 ^ 3 := by
    have hsq : r1 ^ 2 < r2 ^ 2 := by nlinarith
    nlinarith
  have hr1_3 : (0 : R) < r1 ^ 3 := pow_pos hr1 3
  have hok2_sq : 0 < 27 * ok2 ^ 2 := by
    have hs : 0 < ok2 ^ 2 := pow_pos hok2 2
    linarith
  have hmul : 27 * ok2 ^ 2 * r1 ^ 3 < 27 * ok2 ^ 2 * r2 ^ 3 :=
    mul_lt_mul_of_pos_left hr3_lt hok2_sq
  have heq : 27 * ok1 ^ 2 * r1 ^ 3 = 27 * ok2 ^ 2 * r2 ^ 3 := by rw [h1, h2]
  have hmul2 : 27 * ok2 ^ 2 * r1 ^ 3 < 27 * ok1 ^ 2 * r1 ^ 3 := by linarith
  have h27 : 27 * ok2 ^ 2 < 27 * ok1 ^ 2 := lt_of_mul_lt_mul_right hmul2 (le_of_lt hr1_3)
  have hsq_lt : ok2 ^ 2 < ok1 ^ 2 := by linarith
  nlinarith

end HartleThorneQuadrupoleAndRoche

end QOU.Nuclear.CowlingFModeHartleThorneAndRMFCrustBridge
