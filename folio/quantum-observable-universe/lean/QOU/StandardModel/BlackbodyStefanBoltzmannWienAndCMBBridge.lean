import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# Blackbody Radiation, Stefan–Boltzmann, Wien Displacement, and CMB Thermodynamics Bridge

Pure Stage-T2 `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` algebraic bridge
for Wave-25 zero-fit blackbody thermodynamics, Stefan–Boltzmann and radiation constants,
ultraviolet dominance of Rayleigh–Jeans over Planck, frequency-vs-wavelength Wien
displacement peak ordering, universal `4/3` entropy-per-photon thermodynamics,
cosmological `43/22` entropy coupling (`#19004`), and comoving redshift invariance.

All physical equations are stated in cleared polynomial form over an arbitrary
strictly ordered commutative ring `R`, with zero `sorry`, zero custom axioms,
zero `Field`, zero `Matrix`, zero `Classical`, and zero `deriv`.
-/

namespace QOU.StandardModel.BlackbodyStefanBoltzmannWienAndCMBBridge

section RadiationThermodynamics

/-- **Stefan–Boltzmann and Blackbody Radiation Thermodynamics.**

From the cleared Stefan–Boltzmann constant `60 ħ³ c² σ_SB = π² k_B⁴`, the radiation
energy constant `15 ħ³ c³ a_rad = π² k_B⁴`, the Bose–Einstein integral `I_3 = 6 ζ(4)`
with `90 ζ(4) = π⁴`, energy density `u = a_rad T⁴`, radiation pressure `3 P = u`,
and entropy density `3 T s = 4 u`, proves:
1. `c * a_rad = 4 * σ_SB` (`60 = 4 × 15`),
2. `c * u_rad = 4 * σ_SB * T⁴` and `3 * c * P_rad = 4 * σ_SB * T⁴`,
3. Exact Euler thermodynamic identity `u_rad + P_rad = T * s_γ`,
4. Exact Planck integral closure `15 * I3 = pi⁴`,
5. Strict positivity `0 < σ_SB`, `0 < a_rad`, `0 < u_rad`, `0 < P_rad`, `0 < s_γ`. -/
theorem stefan_boltzmann_radiation_thermodynamics
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (ħ c pi kB T σ_SB a_rad u_rad P_rad s_γ I3 ζ4 : R)
    (hħ : 0 < ħ) (hc : 0 < c) (hpi : 0 < pi) (hkB : 0 < kB) (hT : 0 < T)
    (hσ : 60 * ħ ^ 3 * c ^ 2 * σ_SB = pi ^ 2 * kB ^ 4)
    (ha : 15 * ħ ^ 3 * c ^ 3 * a_rad = pi ^ 2 * kB ^ 4)
    (hu : u_rad = a_rad * T ^ 4)
    (hP : 3 * P_rad = u_rad)
    (hs : 3 * T * s_γ = 4 * u_rad)
    (hI3 : I3 = 6 * ζ4)
    (hζ4 : 90 * ζ4 = pi ^ 4) :
    c * a_rad = 4 * σ_SB ∧
    c * u_rad = 4 * σ_SB * T ^ 4 ∧
    3 * c * P_rad = 4 * σ_SB * T ^ 4 ∧
    u_rad + P_rad = T * s_γ ∧
    15 * I3 = pi ^ 4 ∧
    0 < σ_SB ∧ 0 < a_rad ∧ 0 < u_rad ∧ 0 < P_rad ∧ 0 < s_γ := by
  have hħ3 : 0 < ħ ^ 3 := pow_pos hħ 3
  have hc2 : 0 < c ^ 2 := pow_pos hc 2
  have hc3 : 0 < c ^ 3 := pow_pos hc 3
  have hpi2 : 0 < pi ^ 2 := pow_pos hpi 2
  have hkB4 : 0 < kB ^ 4 := pow_pos hkB 4
  have hT4 : 0 < T ^ 4 := pow_pos hT 4
  have hnum : 0 < pi ^ 2 * kB ^ 4 := mul_pos hpi2 hkB4
  have hfac15 : 0 < 15 * ħ ^ 3 * c ^ 2 :=
    mul_pos (mul_pos (by norm_num) hħ3) hc2
  have hca : c * a_rad = 4 * σ_SB := by
    have hmul : 15 * ħ ^ 3 * c ^ 2 * (c * a_rad) = 15 * ħ ^ 3 * c ^ 2 * (4 * σ_SB) := by
      calc 15 * ħ ^ 3 * c ^ 2 * (c * a_rad)
          = 15 * ħ ^ 3 * c ^ 3 * a_rad := by ring
        _ = pi ^ 2 * kB ^ 4 := ha
        _ = 60 * ħ ^ 3 * c ^ 2 * σ_SB := hσ.symm
        _ = 15 * ħ ^ 3 * c ^ 2 * (4 * σ_SB) := by ring
    exact mul_left_cancel₀ (ne_of_gt hfac15) hmul
  have hcu : c * u_rad = 4 * σ_SB * T ^ 4 := by
    calc c * u_rad = (c * a_rad) * T ^ 4 := by rw [hu]; ring
      _ = 4 * σ_SB * T ^ 4 := by rw [hca]
  have hcP : 3 * c * P_rad = 4 * σ_SB * T ^ 4 := by
    calc 3 * c * P_rad = c * (3 * P_rad) := by ring
      _ = c * u_rad := by rw [hP]
      _ = 4 * σ_SB * T ^ 4 := hcu
  have heuler : u_rad + P_rad = T * s_γ := by
    have h3 : 3 * (u_rad + P_rad) = 3 * (T * s_γ) := by
      linear_combination hP - hs
    linarith
  have h15I : 15 * I3 = pi ^ 4 := by
    linear_combination 15 * hI3 + hζ4
  have hσ_pos : 0 < σ_SB := by
    by_contra hle
    push_neg at hle
    have h60 : 0 < 60 * ħ ^ 3 * c ^ 2 := mul_pos (mul_pos (by norm_num) hħ3) hc2
    have hprod : 60 * ħ ^ 3 * c ^ 2 * σ_SB ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h60) hle
    linarith
  have ha_pos : 0 < a_rad := by
    by_contra hle
    push_neg at hle
    have h15c : 0 < 15 * ħ ^ 3 * c ^ 3 := mul_pos (mul_pos (by norm_num) hħ3) hc3
    have hprod : 15 * ħ ^ 3 * c ^ 3 * a_rad ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h15c) hle
    linarith
  have hu_pos : 0 < u_rad := by rw [hu]; exact mul_pos ha_pos hT4
  have hP_pos : 0 < P_rad := by linarith
  have hs_pos : 0 < s_γ := by
    by_contra hle
    push_neg at hle
    have h3T : 0 < 3 * T := mul_pos (by norm_num) hT
    have hprod : 3 * T * s_γ ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h3T) hle
    linarith
  exact ⟨hca, hcu, hcP, heuler, h15I, hσ_pos, ha_pos, hu_pos, hP_pos, hs_pos⟩

end RadiationThermodynamics

section UltravioletCatastrophe

/-- **Rayleigh–Jeans vs Planck Ultraviolet-Catastrophe Dominance Theorem.**

For any dimensionless frequency `x = h ν / (k_B T) > 0` and Boltzmann factor `ex`
satisfying the elementary quadratic lower bound `2 * ex ≥ 2 + 2 * x + x²`, the
Planck spectral radiance `(ex - 1) * B_Planck = pref` lies strictly below the
classical Rayleigh–Jeans radiance `x * B_RJ = pref` for every `ν > 0`, with
quantitative relative gap `2 * (B_RJ - B_Planck) * (ex - 1) ≥ x * pref`. -/
theorem rayleigh_jeans_dominates_planck_ultraviolet_catastrophe
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (x ex pref B_Planck B_RJ : R)
    (hx : 0 < x) (hpref : 0 < pref)
    (hex : 2 + 2 * x + x ^ 2 ≤ 2 * ex)
    (hPl : (ex - 1) * B_Planck = pref)
    (hRJ : x * B_RJ = pref) :
    x < ex - 1 ∧
    0 < B_Planck ∧
    B_Planck < B_RJ ∧
    x * pref ≤ 2 * (B_RJ - B_Planck) * (ex - 1) := by
  have hx2 : 0 < x ^ 2 := pow_pos hx 2
  have hden_lt : x < ex - 1 := by linarith
  have hden_pos : 0 < ex - 1 := lt_trans hx hden_lt
  have hPl_pos : 0 < B_Planck := by
    by_contra hle
    push_neg at hle
    have hprod : (ex - 1) * B_Planck ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden_pos) hle
    linarith
  have hPl_lt_RJ : B_Planck < B_RJ := by
    have hmul : x * B_Planck < x * B_RJ := by
      calc x * B_Planck < (ex - 1) * B_Planck := mul_lt_mul_of_pos_right hden_lt hPl_pos
        _ = pref := hPl
        _ = x * B_RJ := hRJ.symm
    by_contra hge
    push_neg at hge
    have hcontra : x * B_RJ ≤ x * B_Planck := mul_le_mul_of_nonneg_left hge (le_of_lt hx)
    linarith
  have hgap : x * pref ≤ 2 * (B_RJ - B_Planck) * (ex - 1) := by
    have hdiff_id : x * (2 * (B_RJ - B_Planck) * (ex - 1)) =
        pref * (2 * (ex - 1) - 2 * x) := by
      calc x * (2 * (B_RJ - B_Planck) * (ex - 1))
          = 2 * (x * B_RJ) * (ex - 1) - 2 * x * ((ex - 1) * B_Planck) := by ring
        _ = 2 * pref * (ex - 1) - 2 * x * pref := by rw [hRJ, hPl]
        _ = pref * (2 * (ex - 1) - 2 * x) := by ring
    have hxe : x ^ 2 ≤ 2 * (ex - 1) - 2 * x := by linarith
    have hmul_le : x * (x * pref) ≤ x * (2 * (B_RJ - B_Planck) * (ex - 1)) := by
      rw [hdiff_id]
      calc x * (x * pref) = pref * x ^ 2 := by ring
        _ ≤ pref * (2 * (ex - 1) - 2 * x) := mul_le_mul_of_nonneg_left hxe (le_of_lt hpref)
    by_contra hlt
    push_neg at hlt
    have hstrict : x * (2 * (B_RJ - B_Planck) * (ex - 1)) < x * (x * pref) :=
      mul_lt_mul_of_pos_left hlt hx
    linarith
  exact ⟨hden_lt, hPl_pos, hPl_lt_RJ, hgap⟩

end UltravioletCatastrophe

section WienDisplacement

/-- **Wien Frequency-Peak vs Wavelength-Peak Ordering and Jacobian Non-Identity.**

From the exact Wien fixed-point equations `(x_ν - 3) * e_ν + 3 = 0` (frequency peak,
`e_ν > 1`) and `(x_λ - 5) * e_λ + 5 = 0` (wavelength peak, `2 * e_λ > 5`), proves:
1. Strict bracket ordering `0 < x_ν < 3 < x_λ < 5` (hence `x_ν < x_λ`),
2. Exact Jacobian conversion identity `x_ν * lam_ν = x_λ * lam_max`,
3. Strict wavelength non-identity `0 < lam_max < lam_ν` (why the CMB wavelength peak
   `λ_max ≈ 1.063 mm` is strictly shorter than `c / ν_max ≈ 1.871 mm`). -/
theorem wien_displacement_frequency_vs_wavelength_ordering
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (x_ν e_ν x_lam e_lam h c kB T lam_ν lam_max : R)
    (heν : 1 < e_ν) (he_lam : 5 < 2 * e_lam)
    (hfix_ν : (x_ν - 3) * e_ν + 3 = 0)
    (hfix_lam : (x_lam - 5) * e_lam + 5 = 0)
    (hh : 0 < h) (hc : 0 < c) (hkB : 0 < kB) (hT : 0 < T)
    (hlam_ν : x_ν * kB * T * lam_ν = h * c)
    (hlam_max : x_lam * kB * T * lam_max = h * c) :
    0 < x_ν ∧ x_ν < 3 ∧ 3 < x_lam ∧ x_lam < 5 ∧
    x_ν * lam_ν = x_lam * lam_max ∧
    0 < lam_max ∧ lam_max < lam_ν := by
  have heν_pos : 0 < e_ν := by linarith
  have he_lam_pos : 0 < e_lam := by linarith
  have hxν_pos : 0 < x_ν := by
    have hxe : x_ν * e_ν = 3 * (e_ν - 1) := by linear_combination hfix_ν
    have hrhs : 0 < 3 * (e_ν - 1) := by linarith
    by_contra hle
    push_neg at hle
    have hprod : x_ν * e_ν ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt heν_pos)
    linarith
  have hxν_lt3 : x_ν < 3 := by
    have h3x : (3 - x_ν) * e_ν = 3 := by linear_combination -hfix_ν
    by_contra hge
    push_neg at hge
    have hprod : (3 - x_ν) * e_ν ≤ 0 := mul_nonpos_of_nonpos_of_nonneg (by linarith) (le_of_lt heν_pos)
    linarith
  have hx_lam_gt3 : 3 < x_lam := by
    have hx3 : (x_lam - 3) * e_lam = 2 * e_lam - 5 := by linear_combination hfix_lam
    by_contra hle
    push_neg at hle
    have hprod : (x_lam - 3) * e_lam ≤ 0 := mul_nonpos_of_nonpos_of_nonneg (by linarith) (le_of_lt he_lam_pos)
    linarith
  have hx_lam_lt5 : x_lam < 5 := by
    have h5x : (5 - x_lam) * e_lam = 5 := by linear_combination -hfix_lam
    by_contra hge
    push_neg at hge
    have hprod : (5 - x_lam) * e_lam ≤ 0 := mul_nonpos_of_nonpos_of_nonneg (by linarith) (le_of_lt he_lam_pos)
    linarith
  have hx_lam_pos : 0 < x_lam := by linarith
  have hkBT_pos : 0 < kB * T := mul_pos hkB hT
  have hhc_pos : 0 < h * c := mul_pos hh hc
  have hconv : x_ν * lam_ν = x_lam * lam_max := by
    have hmul : (kB * T) * (x_ν * lam_ν) = (kB * T) * (x_lam * lam_max) := by
      calc (kB * T) * (x_ν * lam_ν) = x_ν * kB * T * lam_ν := by ring
        _ = h * c := hlam_ν
        _ = x_lam * kB * T * lam_max := hlam_max.symm
        _ = (kB * T) * (x_lam * lam_max) := by ring
    exact mul_left_cancel₀ (ne_of_gt hkBT_pos) hmul
  have hlam_max_pos : 0 < lam_max := by
    by_contra hle
    push_neg at hle
    have hxkT : 0 < x_lam * kB * T := mul_pos (mul_pos hx_lam_pos hkB) hT
    have hprod : x_lam * kB * T * lam_max ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hxkT) hle
    linarith
  have hlam_lt : lam_max < lam_ν := by
    have hxlt : x_ν < x_lam := lt_trans hxν_lt3 hx_lam_gt3
    have hmul : x_ν * lam_max < x_ν * lam_ν := by
      calc x_ν * lam_max < x_lam * lam_max := mul_lt_mul_of_pos_right hxlt hlam_max_pos
        _ = x_ν * lam_ν := hconv.symm
    by_contra hge
    push_neg at hge
    have hcontra : x_ν * lam_ν ≤ x_ν * lam_max := mul_le_mul_of_nonneg_left hge (le_of_lt hxν_pos)
    linarith
  exact ⟨hxν_pos, hxν_lt3, hx_lam_gt3, hx_lam_lt5, hconv, hlam_max_pos, hlam_lt⟩

end WienDisplacement

section EntropyPerPhotonAndCMB

/-- **Universal Entropy-Per-Photon `4/3` Thermodynamic Identity.**

From the exact blackbody photon density `π² (ħ c)³ n_γ = 2 ζ(3) (k_B T)³`, energy density
`15 (ħ c)³ u_γ = π² (k_B T)⁴`, mean energy `n_γ E_mean = u_γ`, entropy density
`3 T s_γ = 4 u_γ`, and dimensionless ratios `ε_γ = E_mean / (k_B T)` and
`σ_γ = s_γ / (k_B n_γ)`, proves:
1. `30 * ζ3 * ε_γ = pi⁴` (`⟨E_γ⟩ / (k_B T) = π⁴ / (30 ζ(3)) ≈ 2.70118`),
2. `45 * ζ3 * σ_γ = 2 * pi⁴` (`s_γ / (k_B n_γ) = 2 π⁴ / (45 ζ(3)) ≈ 3.60157`),
3. Universal `π`-free and `ζ(3)`-free identity `3 * σ_γ = 4 * ε_γ`,
4. Strict positivity and ordering `0 < ε_γ < σ_γ`. -/
theorem entropy_per_photon_universal_four_thirds_identity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (ħ c pi kB T ζ3 n_γ u_γ s_γ E_mean ε_γ σ_γ : R)
    (hħ : 0 < ħ) (hc : 0 < c) (hpi : 0 < pi) (hkB : 0 < kB) (hT : 0 < T) (hζ3 : 0 < ζ3)
    (hng : pi ^ 2 * (ħ * c) ^ 3 * n_γ = 2 * ζ3 * (kB * T) ^ 3)
    (hug : 15 * (ħ * c) ^ 3 * u_γ = pi ^ 2 * (kB * T) ^ 4)
    (hE : n_γ * E_mean = u_γ)
    (hs : 3 * T * s_γ = 4 * u_γ)
    (hEk : kB * T * ε_γ = E_mean)
    (hsn : n_γ * kB * σ_γ = s_γ) :
    30 * ζ3 * ε_γ = pi ^ 4 ∧
    45 * ζ3 * σ_γ = 2 * pi ^ 4 ∧
    3 * σ_γ = 4 * ε_γ ∧
    0 < ε_γ ∧ ε_γ < σ_γ := by
  have hħc3 : 0 < (ħ * c) ^ 3 := pow_pos (mul_pos hħ hc) 3
  have hkBT : 0 < kB * T := mul_pos hkB hT
  have hkBT4 : 0 < (kB * T) ^ 4 := pow_pos hkBT 4
  have hpi2 : 0 < pi ^ 2 := pow_pos hpi 2
  have hpi4 : 0 < pi ^ 4 := pow_pos hpi 4
  have hε : 30 * ζ3 * ε_γ = pi ^ 4 := by
    have hfac : 0 < (kB * T) ^ 4 * (ħ * c) ^ 3 := mul_pos hkBT4 hħc3
    have hmul : ((kB * T) ^ 4 * (ħ * c) ^ 3) * (30 * ζ3 * ε_γ) =
        ((kB * T) ^ 4 * (ħ * c) ^ 3) * pi ^ 4 := by
      calc ((kB * T) ^ 4 * (ħ * c) ^ 3) * (30 * ζ3 * ε_γ)
          = 15 * (ħ * c) ^ 3 * (2 * ζ3 * (kB * T) ^ 3) * (kB * T * ε_γ) := by ring
        _ = 15 * (ħ * c) ^ 3 * (pi ^ 2 * (ħ * c) ^ 3 * n_γ) * E_mean := by rw [← hng, hEk]
        _ = pi ^ 2 * (ħ * c) ^ 3 * (15 * (ħ * c) ^ 3 * (n_γ * E_mean)) := by ring
        _ = pi ^ 2 * (ħ * c) ^ 3 * (15 * (ħ * c) ^ 3 * u_γ) := by rw [hE]
        _ = pi ^ 2 * (ħ * c) ^ 3 * (pi ^ 2 * (kB * T) ^ 4) := by rw [hug]
        _ = ((kB * T) ^ 4 * (ħ * c) ^ 3) * pi ^ 4 := by ring
    exact mul_left_cancel₀ (ne_of_gt hfac) hmul
  have hn_pos : 0 < n_γ := by
    by_contra hle
    push_neg at hle
    have hden : 0 < pi ^ 2 * (ħ * c) ^ 3 := mul_pos hpi2 hħc3
    have hrhs : 0 < 2 * ζ3 * (kB * T) ^ 3 := mul_pos (mul_pos (by norm_num) hζ3) (pow_pos hkBT 3)
    have hprod : pi ^ 2 * (ħ * c) ^ 3 * n_γ ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) hle
    linarith
  have h34 : 3 * σ_γ = 4 * ε_γ := by
    have hfac : 0 < n_γ * kB * T := mul_pos (mul_pos hn_pos hkB) hT
    have hmul : (n_γ * kB * T) * (3 * σ_γ) = (n_γ * kB * T) * (4 * ε_γ) := by
      calc (n_γ * kB * T) * (3 * σ_γ)
          = 3 * T * (n_γ * kB * σ_γ) := by ring
        _ = 3 * T * s_γ := by rw [hsn]
        _ = 4 * u_γ := hs
        _ = 4 * (n_γ * E_mean) := by rw [← hE]
        _ = 4 * (n_γ * (kB * T * ε_γ)) := by rw [← hEk]
        _ = (n_γ * kB * T) * (4 * ε_γ) := by ring
    exact mul_left_cancel₀ (ne_of_gt hfac) hmul
  have hσ : 45 * ζ3 * σ_γ = 2 * pi ^ 4 := by
    calc 45 * ζ3 * σ_γ = 15 * ζ3 * (3 * σ_γ) := by ring
      _ = 15 * ζ3 * (4 * ε_γ) := by rw [h34]
      _ = 2 * (30 * ζ3 * ε_γ) := by ring
      _ = 2 * pi ^ 4 := by rw [hε]
  have hε_pos : 0 < ε_γ := by
    by_contra hle
    push_neg at hle
    have h30 : 0 < 30 * ζ3 := mul_pos (by norm_num) hζ3
    have hprod : 30 * ζ3 * ε_γ ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h30) hle
    linarith
  have hε_lt_σ : ε_γ < σ_γ := by linarith
  exact ⟨hε, hσ, h34, hε_pos, hε_lt_σ⟩

/-- **Cosmological CMB + Relic Neutrino Coupling (`#19004`) and `43/22` Total Entropy Law.**

Coupling the photon bath with 3 flavors of relic neutrinos (`11 * n_ν_flav = 3 * n_γ`,
`n_ν_tot = 3 * n_ν_flav`, `4 * T_γ³ = 11 * T_ν³`) and total cosmological entropy
`22 * s_tot = 43 * s_γ` (`g_{*S,0} = 43/11` vs `g_{S,γ} = 2`) proves:
1. `11 * n_ν_tot = 9 * n_γ` and strict ordering `0 < n_ν_flav < n_ν_tot < n_γ`,
2. Exact cosmological entropy-per-photon factor `495 * ζ3 * σ_tot = 43 * pi⁴` (`≈ 7.03943`,
   the exact textbook `7.04` conversion linking baryon-to-photon `η_B` and `n_B / s_0`),
3. Strict neutrino entropy excess `σ_γ < σ_tot`. -/
theorem cmb_relic_neutrino_and_entropy_coupling_bridge
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (pi ζ3 n_γ n_ν_flav n_ν_tot σ_γ σ_tot : R)
    (hpi : 0 < pi) (hζ3 : 0 < ζ3) (hnγ : 0 < n_γ)
    (h11 : 11 * n_ν_flav = 3 * n_γ)
    (h3 : n_ν_tot = 3 * n_ν_flav)
    (hσγ : 45 * ζ3 * σ_γ = 2 * pi ^ 4)
    (h22 : 22 * σ_tot = 43 * σ_γ) :
    11 * n_ν_tot = 9 * n_γ ∧
    0 < n_ν_flav ∧ n_ν_flav < n_ν_tot ∧ n_ν_tot < n_γ ∧
    495 * ζ3 * σ_tot = 43 * pi ^ 4 ∧
    0 < σ_γ ∧ σ_γ < σ_tot := by
  have hpi4 : 0 < pi ^ 4 := pow_pos hpi 4
  have h9 : 11 * n_ν_tot = 9 * n_γ := by
    linear_combination 11 * h3 + 3 * h11
  have hnf_pos : 0 < n_ν_flav := by linarith
  have hnf_lt : n_ν_flav < n_ν_tot := by linarith
  have hnt_lt : n_ν_tot < n_γ := by linarith
  have h495 : 495 * ζ3 * σ_tot = 43 * pi ^ 4 := by
    have h2 : 2 * (495 * ζ3 * σ_tot) = 2 * (43 * pi ^ 4) := by
      calc 2 * (495 * ζ3 * σ_tot)
          = 45 * ζ3 * (22 * σ_tot) := by ring
        _ = 45 * ζ3 * (43 * σ_γ) := by rw [h22]
        _ = 43 * (45 * ζ3 * σ_γ) := by ring
        _ = 43 * (2 * pi ^ 4) := by rw [hσγ]
        _ = 2 * (43 * pi ^ 4) := by ring
    linarith
  have hσγ_pos : 0 < σ_γ := by
    by_contra hle
    push_neg at hle
    have h45 : 0 < 45 * ζ3 := mul_pos (by norm_num) hζ3
    have hprod : 45 * ζ3 * σ_γ ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h45) hle
    linarith
  have hσ_lt : σ_γ < σ_tot := by linarith
  exact ⟨h9, hnf_pos, hnf_lt, hnt_lt, h495, hσγ_pos, hσ_lt⟩

/-- **Adiabatic Redshift Scaling and Comoving Invariance of Entropy-Per-Photon.**

Under adiabatic cosmic redshift `T' = (1 + z) * T` (`z > 0`), blackbody energy density
scales as `(1 + z)⁴`, photon and entropy densities scale as `(1 + z)³`, Wien peak frequency
scales linearly while peak wavelength contracts by `(1 + z)`, and the dimensionless
entropy-per-photon ratio is strictly invariant: `s' * n = s * n'`. -/
theorem blackbody_adiabatic_redshift_comoving_invariance
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (z T T' a_rad u u' n n' s s' ν_max ν'_max lam_max lam'_max : R)
    (hz : 0 < z) (hT : 0 < T) (hν : 0 < ν_max) (hlam : 0 < lam_max)
    (hT' : T' = (1 + z) * T)
    (hu : u = a_rad * T ^ 4) (hu' : u' = a_rad * T' ^ 4)
    (hn' : n' = (1 + z) ^ 3 * n)
    (hs : 3 * T * s = 4 * u) (hs' : 3 * T' * s' = 4 * u')
    (hν' : ν'_max = (1 + z) * ν_max)
    (hlam' : (1 + z) * lam'_max = lam_max) :
    u' = (1 + z) ^ 4 * u ∧
    s' = (1 + z) ^ 3 * s ∧
    s' * n = s * n' ∧
    ν_max < ν'_max ∧
    lam'_max < lam_max := by
  have h1z : 0 < 1 + z := by linarith
  have hu_sc : u' = (1 + z) ^ 4 * u := by
    rw [hu', hT', hu]; ring
  have hs_sc : s' = (1 + z) ^ 3 * s := by
    have hfac : 0 < 3 * (1 + z) * T := mul_pos (mul_pos (by norm_num) h1z) hT
    have hmul : (3 * (1 + z) * T) * s' = (3 * (1 + z) * T) * ((1 + z) ^ 3 * s) := by
      calc (3 * (1 + z) * T) * s'
          = 3 * T' * s' := by rw [hT']; ring
        _ = 4 * u' := hs'
        _ = (1 + z) ^ 4 * (4 * u) := by rw [hu_sc]; ring
        _ = (1 + z) ^ 4 * (3 * T * s) := by rw [← hs]
        _ = (3 * (1 + z) * T) * ((1 + z) ^ 3 * s) := by ring
    exact mul_left_cancel₀ (ne_of_gt hfac) hmul
  have hcomov : s' * n = s * n' := by
    rw [hs_sc, hn']; ring
  have hν_gt : ν_max < ν'_max := by
    have hprod : 0 < z * ν_max := mul_pos hz hν
    linarith
  have hlam'_pos : 0 < lam'_max := by
    by_contra hle
    push_neg at hle
    have hprod : (1 + z) * lam'_max ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h1z) hle
    linarith
  have hlam_lt : lam'_max < lam_max := by
    have hprod : 0 < z * lam'_max := mul_pos hz hlam'_pos
    linarith
  exact ⟨hu_sc, hs_sc, hcomov, hν_gt, hlam_lt⟩

end EntropyPerPhotonAndCMB

end QOU.StandardModel.BlackbodyStefanBoltzmannWienAndCMBBridge
