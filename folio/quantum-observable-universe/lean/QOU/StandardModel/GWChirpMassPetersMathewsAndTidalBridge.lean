import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-!
# Wave-20: Gravitational-Wave Chirp Mass, Peters–Mathews Quadrupole Decay, and GW170817 5PN Tidal Dephasing

Pure Stage-T2 `[CommRing R]` / `[IsStrictOrderedRing K]` algebraic certification of:
1. Symmetric mass ratio ceiling `4 η ≤ 1` (equality iff `m₁ = m₂`) and chirp-mass bound
   `64 M_c⁵ ≤ M⁵` (`M_c ≤ 2^{-6/5} M`, strictly implying `32 M_c⁵ < M⁵`),
2. Peters–Mathews (1963) eccentricity enhancement positivity (`96 + 292 e² + 37 e⁴ > 96` for `e ≠ 0`),
   monotonicity, and exact quadrupole chirp invariants `8 ḟ τ_c = 3 f₀` and `5 N_cyc = 8 f₀ τ_c`,
3. Flanagan–Hinderer (2008) / Favata (2014) combined binary tidal deformability `Λ̃`:
   exact equal-mass identity (`m₁ = m₂ ∧ Λ₁ = Λ₂ = Λ ⟹ Λ̃ = Λ`), component exchange symmetry,
   black-hole Love-number vanishing (`Λ₁ = Λ₂ = 0 ⟹ Λ̃ = 0`), strict positivity, and monotonicity,
4. Exact 5PN tidal phasing bridge reconciling frequency-domain SPA (`ΔΨ_SPA = -(117/(256 η)) Λ̃ x^{5/2}`)
   and time-domain GW dephasing (`Δφ_GW = -(39/(32 η)) Λ̃ x^{5/2}`, equal-mass `-(39/8) Λ̃ x^{5/2}`)
   via `8 ΔΨ_SPA = 3 Δφ_GW`, negative sign (merger acceleration), and BBH vanishing.

All 18 theorems are proved over arbitrary commutative or strictly ordered rings
(zero `sorry`, zero custom axioms, zero floating-point approximations).
-/

namespace QOU.StandardModel.GWChirpMassPetersMathewsAndTidalBridge

/-! ## Section 1: Symmetric Mass Ratio & Chirp-Mass Ceilings -/

/-- Theorem 1: Exact symmetric mass-ratio deficit identity `(m₁ + m₂)² (1 - 4 η) = (m₁ - m₂)²`. -/
theorem symmetric_mass_ratio_deficit_identity {R : Type*} [CommRing R]
    (m1 m2 eta : R) (heta : (m1 + m2) ^ 2 * eta = m1 * m2) :
    (m1 + m2) ^ 2 * (1 - 4 * eta) = (m1 - m2) ^ 2 := by
  linear_combination -4 * heta

/-- Theorem 2: For positive component masses, `4 η ≤ 1`, with equality iff `m₁ = m₂`. -/
theorem symmetric_mass_ratio_le_quarter_iff_equal {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (m1 m2 eta : K) (hm1 : 0 < m1) (hm2 : 0 < m2)
    (heta : (m1 + m2) ^ 2 * eta = m1 * m2) :
    4 * eta ≤ 1 ∧ (4 * eta = 1 ↔ m1 = m2) := by
  have hsum2 : 0 < (m1 + m2) ^ 2 := by positivity
  have hdef := symmetric_mass_ratio_deficit_identity m1 m2 eta heta
  have hle : 4 * eta ≤ 1 := by
    have hnn : 0 ≤ (m1 - m2) ^ 2 := sq_nonneg (m1 - m2)
    have hprod : 0 ≤ (m1 + m2) ^ 2 * (1 - 4 * eta) := by linarith
    by_contra hgt
    push_neg at hgt
    have : (m1 + m2) ^ 2 * (1 - 4 * eta) < 0 := mul_neg_of_pos_of_neg hsum2 (by linarith)
    linarith
  refine ⟨hle, ?_⟩
  constructor
  · intro heq
    have hsq : (m1 - m2) ^ 2 = 0 := by
      have : 1 - 4 * eta = 0 := by linarith
      rw [this, mul_zero] at hdef
      exact hdef.symm
    have hdiff : m1 - m2 = 0 := sq_eq_zero_iff.mp hsq
    linarith
  · intro heq
    rw [heq] at hdef hsum2
    rw [sub_self, zero_pow (by norm_num)] at hdef
    have h0 := (mul_eq_zero.mp hdef).resolve_left (ne_of_gt hsum2)
    linarith

/-- Theorem 3: Exact chirp-mass ceiling `64 M_c⁵ ≤ M⁵` (and strictly `32 M_c⁵ < M⁵`) for all `0 < η ≤ 1/4`. -/
theorem chirp_mass_ceiling_exact_64 {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (M Mc eta : K) (hM : 0 < M) (heta_pos : 0 < eta) (heta_le : 4 * eta ≤ 1)
    (hMc : Mc ^ 5 = eta ^ 3 * M ^ 5) :
    64 * Mc ^ 5 ≤ M ^ 5 ∧ 32 * Mc ^ 5 < M ^ 5 := by
  have hM5 : 0 < M ^ 5 := by positivity
  have h64eta : 64 * eta ^ 3 ≤ 1 := by
    have h1 : 0 ≤ 4 * eta := by linarith
    have h2 : (4 * eta) ^ 2 ≤ 1 := by nlinarith
    have h3 : (4 * eta) ^ 3 ≤ 1 := by nlinarith
    linarith
  have hle : 64 * Mc ^ 5 ≤ M ^ 5 := by
    rw [hMc]
    have : (1 - 64 * eta ^ 3) * M ^ 5 ≥ 0 := mul_nonneg (by linarith) (le_of_lt hM5)
    linarith
  have hlt32 : 32 * Mc ^ 5 < M ^ 5 := by
    have hMc5_pos : 0 < Mc ^ 5 := by rw [hMc]; positivity
    linarith
  exact ⟨hle, hlt32⟩

/-- Theorem 4: Equal-mass saturation of the chirp-mass ceiling (`4 η = 1 ⟹ 64 M_c⁵ = M⁵`). -/
theorem chirp_mass_equal_mass_saturation {R : Type*} [CommRing R]
    (M Mc eta : R) (heta : 4 * eta = 1) (hMc : Mc ^ 5 = eta ^ 3 * M ^ 5) :
    64 * Mc ^ 5 = M ^ 5 := by
  have h64 : 64 * eta ^ 3 = 1 := by
    have : (4 * eta) ^ 3 = 1 ^ 3 := by rw [heta]
    linear_combination this
  rw [hMc]
  linear_combination M ^ 5 * h64

/-- Theorem 5: Component exchange symmetry of the chirp-mass polynomial `(m₁ m₂)³ (m₁ + m₂)`. -/
theorem chirp_mass_exchange_symmetry {R : Type*} [CommRing R] (m1 m2 : R) :
    (m1 * m2) ^ 3 * (m2 + m1) = (m2 * m1) ^ 3 * (m1 + m2) := by
  ring

/-! ## Section 2: Peters–Mathews Quadrupole Decay & Inspiral Invariants -/

/-- Theorem 6: Peters–Mathews eccentricity numerator strictly exceeds its circular value `96` for all `e ≠ 0`. -/
theorem peters_mathews_numerator_strictly_above_circular {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (e : K) (he : e ≠ 0) :
    96 < 96 + 292 * e ^ 2 + 37 * e ^ 4 := by
  have he2 : 0 < e ^ 2 := sq_pos_of_ne_zero he
  have he4 : 0 ≤ e ^ 4 := by positivity
  linarith

/-- Theorem 7: Eccentric binaries strictly out-radiate circular binaries (`f(e) > 1` for all `0 < e < 1`,
where `96 d · f(e) = 96 + 292 e² + 37 e⁴` and `0 < d < 1` stands for `(1 - e²)^{7/2}`). -/
theorem peters_mathews_eccentric_exceeds_circular {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (e d fe : K) (he : e ≠ 0) (hd_pos : 0 < d) (hd_lt : d < 1)
    (hfe : 96 * d * fe = 96 + 292 * e ^ 2 + 37 * e ^ 4) :
    1 < fe := by
  have hnum : 96 < 96 + 292 * e ^ 2 + 37 * e ^ 4 :=
    peters_mathews_numerator_strictly_above_circular e he
  have hden : 0 < 96 * d := by linarith
  have hdiff : 96 * d * (fe - 1) = (96 + 292 * e ^ 2 + 37 * e ^ 4 - 96) + 96 * (1 - d) := by
    linear_combination hfe
  have hpos : 0 < 96 * d * (fe - 1) := by linarith
  by_contra hle
  push_neg at hle
  have : 96 * d * (fe - 1) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) (by linarith)
  linarith

/-- Theorem 8: Peters–Mathews numerator is strictly monotone increasing in eccentricity (`0 < e₁ < e₂`). -/
theorem peters_mathews_numerator_strictly_monotone {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (e1 e2 : K) (he1 : 0 < e1) (hlt : e1 < e2) :
    96 + 292 * e1 ^ 2 + 37 * e1 ^ 4 < 96 + 292 * e2 ^ 2 + 37 * e2 ^ 4 := by
  have hdiff_sq : 0 < e2 ^ 2 - e1 ^ 2 := by
    have : e2 ^ 2 - e1 ^ 2 = (e2 - e1) * (e2 + e1) := by ring
    rw [this]
    exact mul_pos (by linarith) (by linarith)
  have hdiff_4 : 0 < e2 ^ 4 - e1 ^ 4 := by
    have : e2 ^ 4 - e1 ^ 4 = (e2 ^ 2 - e1 ^ 2) * (e2 ^ 2 + e1 ^ 2) := by ring
    rw [this]
    exact mul_pos hdiff_sq (by positivity)
  linarith

/-- Theorem 9: Universal quadrupole chirp-coalescence invariant `8 ḟ τ_c = 3 f₀`. -/
theorem chirp_coalescence_invariant_product {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (X f0 fdot tauc : K) (hX : 0 < X)
    (hfdot : 5 * fdot = 96 * X * f0)
    (htauc : 256 * X * tauc = 5) :
    8 * fdot * tauc = 3 * f0 := by
  have hmul : (5 * X) * (8 * fdot * tauc - 3 * f0) = 0 := by
    linear_combination (8 * X * tauc) * hfdot + (3 * f0 * X) * htauc
  have hfac : 0 < 5 * X := by linarith
  have h0 := (mul_eq_zero.mp hmul).resolve_left (ne_of_gt hfac)
  linarith

/-- Theorem 10: Universal inspiral cycle-count identity `5 N_cyc = 8 f₀ τ_c`. -/
theorem inspiral_cycle_count_coalescence_identity {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (X f0 Ncyc tauc : K) (hX : 0 < X)
    (hN : 32 * X * Ncyc = f0)
    (htauc : 256 * X * tauc = 5) :
    5 * Ncyc = 8 * f0 * tauc := by
  have hmul : X * (5 * Ncyc - 8 * f0 * tauc) = 0 := by
    linear_combination (8 * X * tauc) * hN - (X * Ncyc) * htauc
  have h0 := (mul_eq_zero.mp hmul).resolve_left (ne_of_gt hX)
  linarith

/-! ## Section 3: Flanagan–Hinderer Combined Tidal Deformability `Λ̃` -/

/-- Theorem 11: Exact equal-mass tidal identity: `m₁ = m₂ > 0` and `Λ₁ = Λ₂ = Λ` force `Λ̃ = Λ` identically. -/
theorem tidal_deformability_equal_mass_identity {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (m L Ltilde : K) (hm : 0 < m)
    (hLt : 13 * (m + m) ^ 5 * Ltilde =
      16 * ((m + 12 * m) * m ^ 4 * L + (m + 12 * m) * m ^ 4 * L)) :
    Ltilde = L := by
  have hden : 0 < 416 * m ^ 5 := by positivity
  have hmul : (416 * m ^ 5) * (Ltilde - L) = 0 := by
    linear_combination hLt
  have h0 := (mul_eq_zero.mp hmul).resolve_left (ne_of_gt hden)
  linarith

/-- Theorem 12: Exact component exchange symmetry `(m₁, Λ₁) ↔ (m₂, Λ₂)` of the Flanagan–Hinderer numerator. -/
theorem tidal_deformability_exchange_symmetry {R : Type*} [CommRing R]
    (m1 m2 L1 L2 : R) :
    (m1 + 12 * m2) * m1 ^ 4 * L1 + (m2 + 12 * m1) * m2 ^ 4 * L2 =
    (m2 + 12 * m1) * m2 ^ 4 * L2 + (m1 + 12 * m2) * m1 ^ 4 * L1 := by
  ring

/-- Theorem 13: Exact black-hole tidal Love-number vanishing (`Λ₁ = Λ₂ = 0 ⟹ Λ̃ = 0`). -/
theorem tidal_deformability_bh_love_vanishing {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (m1 m2 L1 L2 Ltilde : K) (hsum : 0 < m1 + m2)
    (hL1 : L1 = 0) (hL2 : L2 = 0)
    (hLt : 13 * (m1 + m2) ^ 5 * Ltilde =
      16 * ((m1 + 12 * m2) * m1 ^ 4 * L1 + (m2 + 12 * m1) * m2 ^ 4 * L2)) :
    Ltilde = 0 := by
  rw [hL1, hL2] at hLt
  have hzero : 13 * (m1 + m2) ^ 5 * Ltilde = 0 := by linear_combination hLt
  have hden : 0 < 13 * (m1 + m2) ^ 5 := by positivity
  exact (mul_eq_zero.mp hzero).resolve_left (ne_of_gt hden)

/-- Theorem 14: Strict positivity `0 < Λ̃` for any neutron-star binary with positive Love numbers. -/
theorem tidal_deformability_strict_positivity {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (m1 m2 L1 L2 Ltilde : K)
    (hm1 : 0 < m1) (hm2 : 0 < m2) (hL1 : 0 < L1) (hL2 : 0 < L2)
    (hLt : 13 * (m1 + m2) ^ 5 * Ltilde =
      16 * ((m1 + 12 * m2) * m1 ^ 4 * L1 + (m2 + 12 * m1) * m2 ^ 4 * L2)) :
    0 < Ltilde := by
  have hden : 0 < 13 * (m1 + m2) ^ 5 := by positivity
  have hnum : 0 < 16 * ((m1 + 12 * m2) * m1 ^ 4 * L1 + (m2 + 12 * m1) * m2 ^ 4 * L2) := by positivity
  by_contra hle
  push_neg at hle
  have : 13 * (m1 + m2) ^ 5 * Ltilde ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) hle
  linarith

/-- Theorem 15: Monotonicity of `Λ̃` in component Love numbers (`Λ₁ < Λ₁' ∧ Λ₂ ≤ Λ₂' ⟹ Λ̃ < Λ̃'`). -/
theorem tidal_deformability_monotone_in_love_numbers {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (m1 m2 L1 L2 L1' L2' Lt Lt' : K)
    (hm1 : 0 < m1) (hm2 : 0 < m2) (h1 : L1 < L1') (h2 : L2 ≤ L2')
    (hLt : 13 * (m1 + m2) ^ 5 * Lt =
      16 * ((m1 + 12 * m2) * m1 ^ 4 * L1 + (m2 + 12 * m1) * m2 ^ 4 * L2))
    (hLt' : 13 * (m1 + m2) ^ 5 * Lt' =
      16 * ((m1 + 12 * m2) * m1 ^ 4 * L1' + (m2 + 12 * m1) * m2 ^ 4 * L2')) :
    Lt < Lt' := by
  have hden : 0 < 13 * (m1 + m2) ^ 5 := by positivity
  have hdiff : 13 * (m1 + m2) ^ 5 * (Lt' - Lt) =
      16 * ((m1 + 12 * m2) * m1 ^ 4 * (L1' - L1) + (m2 + 12 * m1) * m2 ^ 4 * (L2' - L2)) := by
    linear_combination hLt' - hLt
  have ht1 : 0 < (m1 + 12 * m2) * m1 ^ 4 * (L1' - L1) :=
    mul_pos (by positivity) (by linarith)
  have ht2 : 0 ≤ (m2 + 12 * m1) * m2 ^ 4 * (L2' - L2) :=
    mul_nonneg (by positivity) (by linarith)
  have hpos : 0 < 13 * (m1 + m2) ^ 5 * (Lt' - Lt) := by linarith
  by_contra hle
  push_neg at hle
  have : 13 * (m1 + m2) ^ 5 * (Lt' - Lt) ≤ 0 :=
    mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) (by linarith)
  linarith

/-! ## Section 4: 5PN Tidal Phase Shift (SPA vs Time-Domain Reconciliation) -/

/-- Theorem 16: Exact stationary-phase bridge `8 ΔΨ_SPA = 3 Δφ_GW` between Favata SPA and time-domain GW 5PN tidal dephasing. -/
theorem tidal_5pn_phase_spa_vs_timedomain_exact_ratio {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (eta Ltilde x52 dPsiSPA dPhiGW : K) (heta : 0 < eta)
    (hSPA : 256 * eta * dPsiSPA = -117 * Ltilde * x52)
    (hTD : 32 * eta * dPhiGW = -39 * Ltilde * x52) :
    8 * dPsiSPA = 3 * dPhiGW := by
  have hden : 0 < 32 * eta := by linarith
  have hmul : (32 * eta) * (8 * dPsiSPA - 3 * dPhiGW) = 0 := by
    linear_combination hSPA - 3 * hTD
  have h0 := (mul_eq_zero.mp hmul).resolve_left (ne_of_gt hden)
  linarith

/-- Theorem 17: Equal-mass 5PN tidal dephasing coefficients (`8 Δφ_GW = -39 Λ̃ x^{5/2}`, `64 ΔΨ_SPA = -117 Λ̃ x^{5/2}`)
and strict negative sign (tidal attraction accelerates inspiral). -/
theorem tidal_5pn_phase_equal_mass_negative {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (eta Ltilde x52 dPsiSPA dPhiGW : K)
    (heta : 4 * eta = 1) (hL : 0 < Ltilde) (hx : 0 < x52)
    (hSPA : 256 * eta * dPsiSPA = -117 * Ltilde * x52)
    (hTD : 32 * eta * dPhiGW = -39 * Ltilde * x52) :
    8 * dPhiGW = -39 * Ltilde * x52 ∧
    64 * dPsiSPA = -117 * Ltilde * x52 ∧
    dPhiGW < 0 ∧ dPsiSPA < 0 := by
  have h1 : 8 * dPhiGW = -39 * Ltilde * x52 := by
    linear_combination hTD - (8 * dPhiGW) * heta
  have h2 : 64 * dPsiSPA = -117 * Ltilde * x52 := by
    linear_combination hSPA - (64 * dPsiSPA) * heta
  have hprod : 0 < Ltilde * x52 := mul_pos hL hx
  exact ⟨h1, h2, by linarith, by linarith⟩

/-- Theorem 18: Binary black-hole tidal phase vanishing (`Λ̃ = 0 ⟹ Δφ_GW = 0 ∧ ΔΨ_SPA = 0`). -/
theorem tidal_5pn_phase_bbh_vanishing {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (eta Ltilde x52 dPsiSPA dPhiGW : K) (heta : 0 < eta) (hL : Ltilde = 0)
    (hSPA : 256 * eta * dPsiSPA = -117 * Ltilde * x52)
    (hTD : 32 * eta * dPhiGW = -39 * Ltilde * x52) :
    dPhiGW = 0 ∧ dPsiSPA = 0 := by
  rw [hL] at hSPA hTD
  have h1 : (32 * eta) * dPhiGW = 0 := by linear_combination hTD
  have h2 : (256 * eta) * dPsiSPA = 0 := by linear_combination hSPA
  have hd1 : 0 < 32 * eta := by linarith
  have hd2 : 0 < 256 * eta := by linarith
  exact ⟨(mul_eq_zero.mp h1).resolve_left (ne_of_gt hd1),
         (mul_eq_zero.mp h2).resolve_left (ne_of_gt hd2)⟩

end QOU.StandardModel.GWChirpMassPetersMathewsAndTidalBridge
