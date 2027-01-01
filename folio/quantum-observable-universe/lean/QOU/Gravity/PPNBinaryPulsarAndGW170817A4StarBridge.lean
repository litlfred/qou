import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Post-Newtonian Precision Gravity, Binary-Pulsar Quadrupole Decay, and `GW170817` `A₄*` Lattice Dispersion Bridge (Stage `T2`)

Pure Stage-`T2` algebraic formalization (over `[CommRing R]` and
`[LinearOrder R] [IsStrictOrderedRing R]`, field-free, proof-complete,
zero global instances) of the three classic relativistic-gravity precision pillars
and their exact connection to the isotropic 4D `A₄*` Voronoi aether lattice:

1. **PPN Precision Gravity Linearization & GR Uniqueness:**
   - Light deflection / `Cassini` Shapiro delay factor `2 * kappa_shap = 1 + gamma`,
   - Mercury perihelion advance factor `3 * kappa_peri = 2 + 2 * gamma - beta`,
   - Lunar Laser Ranging Nordtvedt strong-equivalence parameter `eta_N = 4 * beta - gamma - 3`,
   - Exact `beta`-free consistency triangle `12 * (kappa_peri - 1) + eta_N = 7 * (gamma - 1) = 14 * (kappa_shap - 1)`,
   - Exact `gamma`-free `beta`-inversion `2 * eta_N + 3 * (kappa_peri - 1) = 7 * (beta - 1)`,
   - Exact GR uniqueness: `(kappa_peri = 1 ∧ eta_N = 0) ↔ (gamma = 1 ∧ beta = 1)`.
2. **Binary-Pulsar Peters–Mathews Quadrupole Decay (`PSR B1913+16`, `PSR J0737-3039A/B`):**
   - Exact cleared eccentricity polynomial `petersMathewsNum e = 96 + 292 * e ^ 2 + 37 * e ^ 4`,
   - Exact difference factorization and strict monotonicity on `e ≥ 0`,
   - Strict eccentricity enhancement `1 < f_e` for all `0 < e < 1` (`96 * f_e * s ^ 7 = petersMathewsNum e`, `s ^ 2 = 1 - e ^ 2`),
   - Exact symmetric mass-ratio ceiling `4 * nu ≤ 1` and cleared quadrupole orbital-decay monotonicity.
3. **4D `A₄*` Lattice Fourth-Order Dispersion & `GW170817` Propagation Bounds:**
   - Exact `3 S₁ + S₂` Voronoi shell moment lock (`C₂ = 12`, `C₄ = 6`, `12 * C₂ * alpha_lat = C₄ ⇒ 24 * alpha_lat = 1`),
   - Cleared `O(k⁴)` group-velocity relation `(1 - alpha_lat * x) * v_g ^ 2 = c ^ 2 * (1 - 2 * alpha_lat * x) ^ 2`
     from `omega ^ 2 = c ^ 2 * k ^ 2 * (1 - alpha_lat * x)` and `omega * v_g = c ^ 2 * k * (1 - 2 * alpha_lat * x)`,
   - Exact subluminality defect `(1 - alpha_lat * x) * (c ^ 2 - v_g ^ 2) = c ^ 2 * alpha_lat * x * (3 - 4 * alpha_lat * x)`
     and exact `A₄*` cleared specialization `6 * (24 - x) * (c ^ 2 - v_g ^ 2) = c ^ 2 * x * (18 - x)`
     (yielding leading `(c - v_g) / c ≈ (1 / 16) * (a * k) ^ 2`),
   - Massive-graviton dispersion `omega ^ 2 = c ^ 2 * k ^ 2 + omega_g ^ 2` cleared subluminality
     `omega ^ 2 * (c ^ 2 - v_g ^ 2) = c ^ 2 * omega_g ^ 2 > 0`.
4. **Bundled Bridge Structure & Non-Vacuous `ℤ` Model:**
   - Explicit `PPNBinaryPulsarGW170817Bridge` structure (no global instances) and concrete `ℤ` realization.

Note on Reeb clock / continuum bridge: this module certifies only the exact Stage-`T2`
cleared polynomial identities and order inequalities; empirical parameter values
(MESSENGER, Cassini, LLR, Weisberg–Huang 2016, Kramer et al. 2021, LVK `GW170817`)
live strictly in the companion 115/85-dps dual-engine witness.
-/

namespace QOU.Gravity.PPNBinaryPulsarAndGW170817A4StarBridge

/-! ### Section 1: Post-Newtonian (`PPN`) Precision Gravity Linearization Identities -/

/-- Cleared Shapiro / light-deflection residual `2 (κ_Shap - 1) = γ - 1`. -/
theorem ppn_shapiro_residual {R : Type*} [CommRing R]
    {kappa_shap gamma : R}
    (h_shap : (2 : R) * kappa_shap = 1 + gamma) :
    (2 : R) * (kappa_shap - 1) = gamma - 1 := by
  linear_combination h_shap

/-- Cleared perihelion-advance residual `3 (κ_peri - 1) = 2 (γ - 1) - (β - 1)`. -/
theorem ppn_perihelion_residual {R : Type*} [CommRing R]
    {kappa_peri gamma beta : R}
    (h_peri : (3 : R) * kappa_peri = 2 + 2 * gamma - beta) :
    (3 : R) * (kappa_peri - 1) = 2 * (gamma - 1) - (beta - 1) := by
  linear_combination h_peri

/-- Cleared Nordtvedt strong-equivalence residual `η_N = 4 (β - 1) - (γ - 1)`. -/
theorem ppn_nordtvedt_residual {R : Type*} [CommRing R]
    {eta_N gamma beta : R}
    (h_nord : eta_N = 4 * beta - gamma - 3) :
    eta_N = 4 * (beta - 1) - (gamma - 1) := by
  linear_combination h_nord

/-- Exact `β`-free consistency triangle linking perihelion advance, LLR Nordtvedt
    parameter, and PPN `γ`: `12 (κ_peri - 1) + η_N = 7 (γ - 1)`. -/
theorem ppn_beta_free_consistency_triangle {R : Type*} [CommRing R]
    {kappa_peri eta_N gamma beta : R}
    (h_peri : (3 : R) * kappa_peri = 2 + 2 * gamma - beta)
    (h_nord : eta_N = 4 * beta - gamma - 3) :
    (12 : R) * (kappa_peri - 1) + eta_N = 7 * (gamma - 1) := by
  linear_combination 4 * h_peri + h_nord

/-- Exact observable-only triangle linking Mercury perihelion, LLR Nordtvedt,
    and `Cassini` Shapiro delay: `12 (κ_peri - 1) + η_N = 14 (κ_Shap - 1)`. -/
theorem ppn_observable_triangle {R : Type*} [CommRing R]
    {kappa_shap kappa_peri eta_N gamma beta : R}
    (h_shap : (2 : R) * kappa_shap = 1 + gamma)
    (h_peri : (3 : R) * kappa_peri = 2 + 2 * gamma - beta)
    (h_nord : eta_N = 4 * beta - gamma - 3) :
    (12 : R) * (kappa_peri - 1) + eta_N = 14 * (kappa_shap - 1) := by
  linear_combination 4 * h_peri + h_nord - 7 * h_shap

/-- Exact `γ`-free inversion for PPN `β - 1` from perihelion advance and LLR Nordtvedt:
    `2 η_N + 3 (κ_peri - 1) = 7 (β - 1)`. -/
theorem ppn_gamma_free_beta_inversion {R : Type*} [CommRing R]
    {kappa_peri eta_N gamma beta : R}
    (h_peri : (3 : R) * kappa_peri = 2 + 2 * gamma - beta)
    (h_nord : eta_N = 4 * beta - gamma - 3) :
    (2 : R) * eta_N + 3 * (kappa_peri - 1) = 7 * (beta - 1) := by
  linear_combination h_peri + 2 * h_nord

/-- Direct `β - 1` inversion from `Cassini` Shapiro (`κ_Shap`) and Mercury perihelion (`κ_peri`):
    `β - 1 = 4 (κ_Shap - 1) - 3 (κ_peri - 1)`. -/
theorem ppn_shapiro_perihelion_beta_inversion {R : Type*} [CommRing R]
    {kappa_shap kappa_peri gamma beta : R}
    (h_shap : (2 : R) * kappa_shap = 1 + gamma)
    (h_peri : (3 : R) * kappa_peri = 2 + 2 * gamma - beta) :
    beta - 1 = 4 * (kappa_shap - 1) - 3 * (kappa_peri - 1) := by
  linear_combination h_peri - 2 * h_shap

/-- At Einstein–Hilbert General Relativity (`γ = 1`, `β = 1`), all three PPN
    observable factors lock to their exact GR values. -/
theorem ppn_gr_values {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {kappa_shap kappa_peri eta_N gamma beta : R}
    (h_shap : (2 : R) * kappa_shap = 1 + gamma)
    (h_peri : (3 : R) * kappa_peri = 2 + 2 * gamma - beta)
    (h_nord : eta_N = 4 * beta - gamma - 3)
    (hg : gamma = 1) (hb : beta = 1) :
    kappa_shap = 1 ∧ kappa_peri = 1 ∧ eta_N = 0 := by
  subst hg
  subst hb
  refine ⟨?_, ?_, ?_⟩
  · linarith
  · linarith
  · linarith

/-- Exact GR uniqueness equivalence: vanishing Nordtvedt violation (`η_N = 0`) together
    with GR perihelion advance (`κ_peri = 1`) is equivalent to `γ = 1 ∧ β = 1`. -/
theorem ppn_gr_uniqueness_iff {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {kappa_peri eta_N gamma beta : R}
    (h_peri : (3 : R) * kappa_peri = 2 + 2 * gamma - beta)
    (h_nord : eta_N = 4 * beta - gamma - 3) :
    (kappa_peri = 1 ∧ eta_N = 0) ↔ (gamma = 1 ∧ beta = 1) := by
  constructor
  · rintro ⟨hp, hn⟩
    have htri := ppn_beta_free_consistency_triangle h_peri h_nord
    have hbinv := ppn_gamma_free_beta_inversion h_peri h_nord
    rw [hp, hn] at htri hbinv
    constructor <;> linarith
  · rintro ⟨hg, hb⟩
    rw [hg, hb] at h_peri h_nord
    constructor <;> linarith

/-- Cleared Mercury perihelion advance identity: at GR (`κ_peri = 1`), the PPN
    perihelion advance `c² a (1 - e²) Δφ = 6 π G M κ_peri` reduces identically
    to Einstein's `6 π G M`. -/
theorem ppn_perihelion_advance_at_gr {R : Type*} [CommRing R]
    {c a e dphi pi_val GM kappa_peri : R}
    (h_adv : c ^ 2 * a * (1 - e ^ 2) * dphi = 6 * pi_val * GM * kappa_peri)
    (hk : kappa_peri = 1) :
    c ^ 2 * a * (1 - e ^ 2) * dphi = 6 * pi_val * GM := by
  rw [hk] at h_adv
  linear_combination h_adv

/-! ### Section 2: Binary-Pulsar Peters–Mathews Quadrupole Decay (`PSR B1913+16`, `PSR J0737-3039A/B`) -/

/-- Exact cleared Peters–Mathews eccentricity numerator `96 + 292 e² + 37 e⁴`,
    corresponding to `96 * (1 + (73/24) e² + (37/96) e⁴)`. -/
def petersMathewsNum {R : Type*} [CommRing R] (e : R) : R :=
  96 + 292 * e ^ 2 + 37 * e ^ 4

/-- At zero eccentricity (`e = 0`), the cleared Peters–Mathews numerator equals `96` (`f(0) = 1`). -/
theorem petersMathewsNum_zero {R : Type*} [CommRing R] :
    petersMathewsNum (0 : R) = 96 := by
  simp [petersMathewsNum]

/-- Exact algebraic difference factorization of the Peters–Mathews numerator. -/
theorem petersMathewsNum_diff_factor {R : Type*} [CommRing R] (e1 e2 : R) :
    petersMathewsNum e2 - petersMathewsNum e1 =
      (e2 - e1) * (e2 + e1) * (292 + 37 * (e2 ^ 2 + e1 ^ 2)) := by
  unfold petersMathewsNum
  ring

/-- Strict monotonicity of the cleared Peters–Mathews numerator for `0 ≤ e1 < e2`. -/
theorem petersMathewsNum_strict_mono {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {e1 e2 : R} (he1 : 0 ≤ e1) (hlt : e1 < e2) :
    petersMathewsNum e1 < petersMathewsNum e2 := by
  have hdiff : petersMathewsNum e2 - petersMathewsNum e1 =
      (e2 - e1) * (e2 + e1) * (292 + 37 * (e2 ^ 2 + e1 ^ 2)) :=
    petersMathewsNum_diff_factor e1 e2
  have h1 : (0 : R) < e2 - e1 := by linarith
  have h2 : (0 : R) < e2 + e1 := by linarith
  have h3 : (0 : R) < 292 + 37 * (e2 ^ 2 + e1 ^ 2) := by
    have hsq1 : (0 : R) ≤ e1 ^ 2 := sq_nonneg e1
    have hsq2 : (0 : R) ≤ e2 ^ 2 := sq_nonneg e2
    linarith
  have hpos : (0 : R) < (e2 - e1) * (e2 + e1) * (292 + 37 * (e2 ^ 2 + e1 ^ 2)) :=
    mul_pos (mul_pos h1 h2) h3
  linarith

/-- Strict Peters–Mathews eccentricity enhancement `1 < f_e`: for any elliptic binary
    orbit with `0 < e`, `0 < s`, `s² = 1 - e²`, the full enhancement factor
    `f_e = (1 + (73/24) e² + (37/96) e⁴) / (1 - e²)^(7/2)` strictly exceeds `1`. -/
theorem petersMathews_enhancement_gt_one {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {e s f_e : R}
    (he : 0 < e) (hs : 0 < s)
    (hs2 : s ^ 2 = 1 - e ^ 2)
    (hf : (96 : R) * f_e * s ^ 7 = petersMathewsNum e) :
    (1 : R) < f_e := by
  have he2_pos : (0 : R) < e ^ 2 := sq_pos_of_pos he
  have hs2_lt_one : s ^ 2 < 1 := by linarith
  have hs_lt_one : s < 1 := by
    by_contra h
    push Not at h
    have hsq : (1 : R) ≤ s ^ 2 := by nlinarith
    linarith
  have hs7_pos : (0 : R) < s ^ 7 := pow_pos hs 7
  have hs7_lt_one : s ^ 7 < 1 := by
    have h2 : s ^ 2 < 1 := hs2_lt_one
    have h3 : s ^ 3 < 1 := by nlinarith
    have h4 : s ^ 4 < 1 := by nlinarith
    have h5 : s ^ 5 < 1 := by nlinarith
    have h6 : s ^ 6 < 1 := by nlinarith
    nlinarith
  have hnum_gt : (96 : R) < petersMathewsNum e := by
    unfold petersMathewsNum
    have he4 : (0 : R) ≤ e ^ 4 := by
      have : e ^ 4 = (e ^ 2) ^ 2 := by ring
      rw [this]
      exact sq_nonneg (e ^ 2)
    linarith
  have h_prod_gt : (96 : R) * s ^ 7 < (96 : R) * f_e * s ^ 7 := by linarith
  have h_factor : (0 : R) < (96 : R) * (f_e - 1) * s ^ 7 := by linarith
  by_contra hle
  push Not at hle
  have h_nonpos : (96 : R) * (f_e - 1) * s ^ 7 ≤ 0 := by
    have h96 : (0 : R) ≤ (96 : R) * s ^ 7 := by linarith
    have hsub : f_e - 1 ≤ 0 := by linarith
    have hmul : (f_e - 1) * ((96 : R) * s ^ 7) ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg hsub h96
    linarith
  linarith

/-- Exact cleared symmetric mass-ratio identity `(m₁ + m₂)² (1 - 4 ν) = (m₁ - m₂)²`,
    establishing the universal equal-mass quadrupole ceiling `4 ν ≤ 1`. -/
theorem binary_symmetric_mass_ratio_ceiling {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {m1 m2 nu : R}
    (hm : 0 < m1 + m2)
    (hnu : (m1 + m2) ^ 2 * nu = m1 * m2) :
    (4 : R) * nu ≤ 1 := by
  have hid : (m1 + m2) ^ 2 * (1 - 4 * nu) = (m1 - m2) ^ 2 := by
    linear_combination -4 * hnu
  have hsq_nonneg : (0 : R) ≤ (m1 - m2) ^ 2 := sq_nonneg (m1 - m2)
  have hpos : (0 : R) < (m1 + m2) ^ 2 := sq_pos_of_pos hm
  by_contra hgt
  push Not at hgt
  have hneg : (m1 + m2) ^ 2 * (1 - 4 * nu) < 0 :=
    mul_neg_of_pos_of_neg hpos (by linarith)
  linarith

/-- Monotonicity of Peters–Mathews orbital decay `(-Ṗ_b)` with respect to
    eccentricity enhancement `f_e` at fixed binary mass and orbital velocity. -/
theorem petersMathews_decay_mono_in_enhancement {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {c pi_val nu v_orb f1 f2 neg_Pdot1 neg_Pdot2 : R}
    (hc : 0 < c) (hpi : 0 < pi_val) (hnu : 0 < nu) (hv : 0 < v_orb)
    (h1 : (5 : R) * c ^ 5 * neg_Pdot1 = 192 * pi_val * nu * v_orb ^ 5 * f1)
    (h2 : (5 : R) * c ^ 5 * neg_Pdot2 = 192 * pi_val * nu * v_orb ^ 5 * f2)
    (hf : f1 < f2) :
    neg_Pdot1 < neg_Pdot2 := by
  have hc5 : (0 : R) < 5 * c ^ 5 := mul_pos (by norm_num) (pow_pos hc 5)
  have hv5 : (0 : R) < v_orb ^ 5 := pow_pos hv 5
  have hcoeff : (0 : R) < 192 * pi_val * nu * v_orb ^ 5 :=
    mul_pos (mul_pos (mul_pos (by norm_num) hpi) hnu) hv5
  have hdiff : (5 : R) * c ^ 5 * (neg_Pdot2 - neg_Pdot1) =
      192 * pi_val * nu * v_orb ^ 5 * (f2 - f1) := by
    linear_combination h2 - h1
  have hrhs : (0 : R) < 192 * pi_val * nu * v_orb ^ 5 * (f2 - f1) :=
    mul_pos hcoeff (by linarith)
  by_contra hle
  push Not at hle
  have hlhs : (5 : R) * c ^ 5 * (neg_Pdot2 - neg_Pdot1) ≤ 0 :=
    mul_nonpos_of_nonneg_of_nonpos (le_of_lt hc5) (by linarith)
  linarith

/-! ### Section 3: Exact 4D `A₄*` Lattice `O(k⁴)` Dispersion & `GW170817` Propagation Bounds -/

/-- Exact `3 S₁ + S₂` 4D `A₄*` Voronoi shell dispersion coefficient lock:
    from isotropic moments `C₂ = 12` and `C₄ = 6` (`12 * C₂ * α_lat = C₄`),
    we obtain `24 * α_lat = 1` (`α_lat = 1 / 24`). -/
theorem a4star_alpha_lat_cleared {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {alpha_lat : R}
    (h_mom : (12 : R) * 12 * alpha_lat = 6) :
    (24 : R) * alpha_lat = 1 := by
  linarith

/-- Exact cleared group-velocity relation from the `O(k⁴)` lattice dispersion
    `ω² = c² k² (1 - α_lat x)` and its `k`-derivative `ω v_g = c² k (1 - 2 α_lat x)`:
    `k² * ((1 - α_lat x) v_g² - c² (1 - 2 α_lat x)²) = 0`. -/
theorem a4star_dispersion_group_velocity_cleared {R : Type*} [CommRing R]
    {omega v_g c k alpha_lat x : R}
    (h_disp : omega ^ 2 = c ^ 2 * k ^ 2 * (1 - alpha_lat * x))
    (h_vg : omega * v_g = c ^ 2 * k * (1 - 2 * alpha_lat * x)) :
    c ^ 2 * k ^ 2 * ((1 - alpha_lat * x) * v_g ^ 2 - c ^ 2 * (1 - 2 * alpha_lat * x) ^ 2) = 0 := by
  have hsq : (omega * v_g) ^ 2 = (c ^ 2 * k * (1 - 2 * alpha_lat * x)) ^ 2 :=
    congrArg (· ^ 2) h_vg
  have hsq' : omega ^ 2 * v_g ^ 2 = c ^ 4 * k ^ 2 * (1 - 2 * alpha_lat * x) ^ 2 := by
    linear_combination hsq
  rw [h_disp] at hsq'
  linear_combination hsq'

/-- Pure `[CommRing R]` subluminality defect identity for the `O(k⁴)` isotropic lattice
    dispersion: `(1 - α_lat x) (c² - v_g²) = c² α_lat x (3 - 4 α_lat x)`. -/
theorem a4star_subluminal_defect_identity {R : Type*} [CommRing R]
    {v_g c alpha_lat x : R}
    (h_vg2 : (1 - alpha_lat * x) * v_g ^ 2 = c ^ 2 * (1 - 2 * alpha_lat * x) ^ 2) :
    (1 - alpha_lat * x) * (c ^ 2 - v_g ^ 2) = c ^ 2 * (alpha_lat * x) * (3 - 4 * (alpha_lat * x)) := by
  linear_combination -h_vg2

/-- Exact `A₄*` specialization (`24 α_lat = 1`):
    `6 (24 - x) (c² - v_g²) = c² x (18 - x)`,
    whose `x → 0` limit is `(c² - v_g²)/c² ≈ (18/144) x = (1/8) x`, i.e., `(c - v_g)/c ≈ (1/16) (a k)²`. -/
theorem a4star_exact_24_defect_identity {R : Type*} [CommRing R]
    {v_g c alpha_lat x : R}
    (h_a4 : (24 : R) * alpha_lat = 1)
    (h_vg2 : (1 - alpha_lat * x) * v_g ^ 2 = c ^ 2 * (1 - 2 * alpha_lat * x) ^ 2) :
    (6 : R) * (24 - x) * (c ^ 2 - v_g ^ 2) = c ^ 2 * x * (18 - x) := by
  have hdef := a4star_subluminal_defect_identity h_vg2
  linear_combination 144 * hdef +
    (6 * x * (c ^ 2 - v_g ^ 2) + 18 * c ^ 2 * x - c ^ 2 * x ^ 2 * (24 * alpha_lat + 1)) * h_a4

/-- Strict subluminality (`v_g < c`) of gravitational waves on the isotropic 4D `A₄*`
    lattice throughout the physical Brillouin-interior regime `0 < α_lat x < 3/4`. -/
theorem a4star_strict_subluminality {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {v_g c alpha_lat x : R}
    (hc : 0 < c) (hvg_nn : 0 ≤ v_g)
    (hax_pos : 0 < alpha_lat * x)
    (hax_lt : 4 * (alpha_lat * x) < 3)
    (h_vg2 : (1 - alpha_lat * x) * v_g ^ 2 = c ^ 2 * (1 - 2 * alpha_lat * x) ^ 2) :
    v_g < c := by
  have hdef := a4star_subluminal_defect_identity h_vg2
  have h1m : (0 : R) < 1 - alpha_lat * x := by linarith
  have h3m : (0 : R) < 3 - 4 * (alpha_lat * x) := by linarith
  have hc2 : (0 : R) < c ^ 2 := sq_pos_of_pos hc
  have hrhs : (0 : R) < c ^ 2 * (alpha_lat * x) * (3 - 4 * (alpha_lat * x)) :=
    mul_pos (mul_pos hc2 hax_pos) h3m
  have h_c2_gt : v_g ^ 2 < c ^ 2 := by
    by_contra hle
    push Not at hle
    have hlhs : (1 - alpha_lat * x) * (c ^ 2 - v_g ^ 2) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt h1m) (by linarith)
    linarith
  by_contra hge
  push Not at hge
  have hsq : c ^ 2 ≤ v_g ^ 2 := by nlinarith
  linarith

/-- Massive-graviton dispersion (`ω² = c² k² + ω_g²`, `ω v_g = c² k`) cleared
    subluminality identity `ω² (c² - v_g²) = c² ω_g²`. -/
theorem massive_graviton_subluminal_identity {R : Type*} [CommRing R]
    {omega v_g c k omega_g : R}
    (h_disp : omega ^ 2 = c ^ 2 * k ^ 2 + omega_g ^ 2)
    (h_vg : omega * v_g = c ^ 2 * k) :
    omega ^ 2 * (c ^ 2 - v_g ^ 2) = c ^ 2 * omega_g ^ 2 := by
  have hsq : (omega * v_g) ^ 2 = (c ^ 2 * k) ^ 2 := congrArg (· ^ 2) h_vg
  linear_combination c ^ 2 * h_disp - hsq

/-- Strict subluminality (`v_g < c`) for any positive graviton mass `ω_g > 0`. -/
theorem massive_graviton_strict_subluminality {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {omega v_g c k omega_g : R}
    (hc : 0 < c) (hvg_nn : 0 ≤ v_g) (homega : 0 < omega) (hmg : 0 < omega_g)
    (h_disp : omega ^ 2 = c ^ 2 * k ^ 2 + omega_g ^ 2)
    (h_vg : omega * v_g = c ^ 2 * k) :
    v_g < c := by
  have hid := massive_graviton_subluminal_identity h_disp h_vg
  have hrhs : (0 : R) < c ^ 2 * omega_g ^ 2 := mul_pos (sq_pos_of_pos hc) (sq_pos_of_pos hmg)
  have hw2 : (0 : R) < omega ^ 2 := sq_pos_of_pos homega
  have h_c2_gt : v_g ^ 2 < c ^ 2 := by
    by_contra hle
    push Not at hle
    have hlhs : omega ^ 2 * (c ^ 2 - v_g ^ 2) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hw2) (by linarith)
    linarith
  by_contra hge
  push Not at hge
  have hsq : c ^ 2 ≤ v_g ^ 2 := by nlinarith
  linarith

/-! ### Section 4: Bundled Stage-`T2` Bridge Structure & Non-Vacuous `ℤ` Model -/

/-- Bundled Stage-`T2` algebraic bridge uniting PPN precision observables,
    Peters–Mathews binary-pulsar eccentricity enhancement, and 4D `A₄*`
    lattice fourth-order dispersion (zero global instances). -/
structure PPNBinaryPulsarGW170817Bridge (R : Type*) [CommRing R] where
  gamma : R
  beta : R
  kappa_shap : R
  kappa_peri : R
  eta_N : R
  h_shap : (2 : R) * kappa_shap = 1 + gamma
  h_peri : (3 : R) * kappa_peri = 2 + 2 * gamma - beta
  h_nord : eta_N = 4 * beta - gamma - 3
  e_orb : R
  alpha_lat : R
  x_lat : R
  c_light : R
  v_g : R
  h_vg2 : (1 - alpha_lat * x_lat) * v_g ^ 2 = c_light ^ 2 * (1 - 2 * alpha_lat * x_lat) ^ 2

/-- Derived bundled consequence: every `PPNBinaryPulsarGW170817Bridge` simultaneously
    satisfies the observable PPN triangle and the `O(k⁴)` subluminal defect identity. -/
theorem PPNBinaryPulsarGW170817Bridge.triangle_and_defect
    {R : Type*} [CommRing R] (B : PPNBinaryPulsarGW170817Bridge R) :
    (12 : R) * (B.kappa_peri - 1) + B.eta_N = 14 * (B.kappa_shap - 1) ∧
    (1 - B.alpha_lat * B.x_lat) * (B.c_light ^ 2 - B.v_g ^ 2) =
      B.c_light ^ 2 * (B.alpha_lat * B.x_lat) * (3 - 4 * (B.alpha_lat * B.x_lat)) :=
  ⟨ppn_observable_triangle B.h_shap B.h_peri B.h_nord,
   a4star_subluminal_defect_identity B.h_vg2⟩

/-- Concrete non-vacuous `ℤ` model realizing `PPNBinaryPulsarGW170817Bridge ℤ`
    at Einstein–Hilbert GR (`γ = β = 1`) and the continuum limit (`x_lat = 0`, `v_g = c`). -/
def ppnPulsarGW170817_int_model : PPNBinaryPulsarGW170817Bridge ℤ where
  gamma := 1
  beta := 1
  kappa_shap := 1
  kappa_peri := 1
  eta_N := 0
  h_shap := by norm_num
  h_peri := by norm_num
  h_nord := by norm_num
  e_orb := 0
  alpha_lat := 1
  x_lat := 0
  c_light := 1
  v_g := 1
  h_vg2 := by norm_num

end QOU.Gravity.PPNBinaryPulsarAndGW170817A4StarBridge
