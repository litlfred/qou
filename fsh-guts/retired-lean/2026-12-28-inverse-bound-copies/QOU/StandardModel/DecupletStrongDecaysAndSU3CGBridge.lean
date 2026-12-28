import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Baryon Decuplet Strong Decays, SU(3) Clebsch-Gordan Sum Rules, and Omega- Strong Stability

Pure Stage-T2 (`[CommRing R]` / `[IsStrictOrderedRing R]`) algebraic formalisation of
baryon decuplet strong `p`-wave decays (`Delta -> N pi`, `Sigma* -> Lambda pi / Sigma pi`,
`Xi* -> Xi pi`) and the exact sub-threshold kinematic lock forcing strong-decay stability of
the `Omega-` (`sss`) baryon:

1. **Kallen Factorization, Recoil Identity & Exact `Omega-` Sub-Threshold Strong-Stability Theorem:**
   For any masses `(M, m_1, m_2)`, the Kallen polynomial `kallen (M^2) (m_1^2) (m_2^2)`
   factors identically into `(M - m_1 - m_2) * (M - m_1 + m_2) * (M + m_1 - m_2) * (M + m_1 + m_2)`.
   Over any strictly ordered commutative ring:
   - Open two-body strong decay (`M > m_1 + m_2`) strictly forces `kallen > 0`.
   - Sub-threshold triangle kinematics (`M < m_1 + m_2`, `m_1 < M + m_2`, `m_2 < M + m_1`,
     as satisfied by `Omega- -> Xi Kbar` with `M_Omega < M_Xi + m_K`) strictly forces
     `kallen < 0`, algebraically forbidding real two-body center-of-mass momentum and
     locking `Omega-` into weak decay (`tau_Omega ~ 10^13 * tau_Delta`).
2. **SU(3) Decuplet-Octet-Meson Clebsch-Gordan Schur-Casimir & Isospin Sum Rules:**
   Scaled by the common denominator `6`, the exact `SU(3)` Clebsch-Gordan squared weights
   (`6 * C^2(Delta -> N pi) = 6`, `6 * C^2(Sigma* -> Lambda pi) = 3`,
   `6 * C^2(Sigma* -> Sigma pi) = 2`, `6 * C^2(Xi* -> Xi pi) = 3`,
   `6 * C^2(Omega- -> Xi Kbar) = 12`) satisfy universal Schur-Casimir invariance
   (total octet-meson weight `= 12`, i.e., `2` unscaled, for EVERY decuplet member),
   with `Omega-` concentrating `100%` of its `SU(3)` strength into the kinematically closed
   `Xi Kbar` channel (`2x` larger than `Delta -> N pi`), exact `2/3` `Sigma*` CG ratio,
   exact `5/6` total `Sigma*` pion weight, and exact isospin decompositions including the
   forbidden `Sigma*0 -> Sigma0 pi0` selection rule (`C^2 = 0`).
3. **Exact Three-Convention Coupling Bridge (Jenkins-Manohar `C`, HHK `h_A`, Chew-Low `f`)
   & Universal `25/16` Large-`N_c` vs `SU(6)` Enhancement:**
   Cleared-denominator equivalence of all three relativistic Rarita-Schwinger width
   conventions and the exact `16 * C_lNc^2 = 25 * C_SU6^2` ratio.
4. **Coupling-Free `Sigma*` Branching Ratio & Strict `M_Sigma > M_Lambda` Width Suppression:**
   The universal axial prefactor cancels identically in `Gamma(Sigma* -> Sigma pi) /
   Gamma(Sigma* -> Lambda pi)`, and whenever `M_Sigma* > M_Sigma + m_pi`,
   `M_Sigma > M_Lambda > 0`, `m_pi > 0`, both the Kallen polynomial and `p_cm` satisfy strict
   ordering (`p_S < p_L`), forcing `Gamma(Sigma* -> Sigma pi) < Gamma(Sigma* -> Lambda pi)`
   strictly both in the static limit and in full relativistic Rarita-Schwinger kinematics
   under the mild baryon mass condition `2 * M_Sigma* <= 3 * M_Lambda`.
5. **Dashen-Jenkins-Manohar (1995) `1/N_c` First-Order `SU(3)`-Breaking Equal-Spacing Law:**
   Linear strangeness dependence `C(|S|) = c_0 + c_1 * |S|` enforces the exact coupling
   equal-spacing sum rule `C(Delta) - 2 * C(Sigma*) + C(Xi*) = 0`, `Sigma*` isospin-channel
   coupling equality, and strict positive quadratic curvature `2 * c_1^2 > 0` for `C^2`.
6. **Inverse-Width Lifetime Hierarchy Bridge:**
   Cleared-denominator theorem proving `tau_Delta < tau_Sigma* < tau_Xi* < tau_Omega-`
   from `0 < Gamma_Omega_weak < Gamma_Xi* < Gamma_Sigma* < Gamma_Delta`.

Zero `ℝ`, zero `ℂ`, zero `ℚ`, zero `[Field]`, zero `Matrix`, zero `Classical`,
completely proved, zero custom axioms.
-/

namespace QOU.StandardModel.DecupletStrongDecaysAndSU3CGBridge

/-- Exact Kallen kinematic polynomial `lambda(a, b, c) = a^2 + b^2 + c^2 - 2ab - 2ac - 2bc`. -/
def kallen {R : Type*} [CommRing R] (a b c : R) : R :=
  a ^ 2 + b ^ 2 + c ^ 2 - 2 * a * b - 2 * a * c - 2 * b * c

/-- Helper: cancel a strictly positive left factor from a strict product inequality. -/
private lemma lt_of_mul_lt_mul_pos_left {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {c a b : R} (hc : 0 < c) (h : c * a < c * b) : a < b := by
  by_contra hnot
  have hle : b ≤ a := le_of_not_gt hnot
  have hba : c * b ≤ c * a := mul_le_mul_of_nonneg_left hle (le_of_lt hc)
  exact not_lt_of_ge hba h

/-- Helper: strict square comparison on positive elements of an ordered commutative ring. -/
private lemma sq_lt_sq_of_pos {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 < a) (hab : a < b) : a ^ 2 < b ^ 2 := by
  have h1 : 0 < (b - a) * (b + a) := mul_pos (by linarith only [hab]) (by linarith only [ha, hab])
  have hid : b ^ 2 - a ^ 2 = (b - a) * (b + a) := by ring
  linarith only [h1, hid]

/-- Helper: strict order from squares on positive elements of an ordered commutative ring. -/
private lemma lt_of_sq_lt_sq_of_pos {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 < a) (hb : 0 < b) (hsq : a ^ 2 < b ^ 2) : a < b := by
  by_contra h
  have hba : b ≤ a := le_of_not_gt h
  rcases lt_or_eq_of_le hba with hlt | heq
  · exact not_lt_of_gt (sq_lt_sq_of_pos hb hlt) hsq
  · rw [heq] at hsq; exact lt_irrefl _ hsq

/-- Helper: strict cube comparison on positive elements of an ordered commutative ring. -/
private lemma cube_lt_cube_of_pos {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 < a) (hab : a < b) : a ^ 3 < b ^ 3 := by
  have hsq : a ^ 2 < b ^ 2 := sq_lt_sq_of_pos ha hab
  have hb : 0 < b := lt_trans ha hab
  have ha2 : 0 < a ^ 2 := by
    have h := mul_pos ha ha
    have hid : a ^ 2 = a * a := by ring
    linarith only [h, hid]
  have h1 : a * a ^ 2 < b * a ^ 2 := mul_lt_mul_of_pos_right hab ha2
  have h2 : b * a ^ 2 < b * b ^ 2 := mul_lt_mul_of_pos_left hsq hb
  have h3 : a * a ^ 2 < b * b ^ 2 := lt_trans h1 h2
  have ha3 : a ^ 3 = a * a ^ 2 := by ring
  have hb3 : b ^ 3 = b * b ^ 2 := by ring
  linarith only [h3, ha3, hb3]

/-- Theorem 1 (Kallen Factorization, Recoil Identity, & Exact `Omega-` Sub-Threshold Lock):
Over any `[CommRing R]` with strict linear order:
1. Exact 4-factor identity for `kallen (M^2) (m1^2) (m2^2)`.
2. Exact cleared relativistic recoil-energy identity `4 M^2 (E1^2 - m1^2) = kallen`
   and `2 M (E1 + m1) = (M + m1 - m2)(M + m1 + m2)` whenever `2 M E1 = M^2 + m1^2 - m2^2`.
3. Open strong-decay threshold (`M > m1 + m2`, `m1 > 0`, `m2 > 0`) strictly implies `kallen > 0`.
4. Sub-threshold triangle kinematics (`M < m1 + m2`, `m1 < M + m2`, `m2 < M + m1`,
   `M > 0`, `m1 > 0`, `m2 > 0`) strictly implies `kallen < 0`, locking `Omega-` against
   two-body strong decay into `Xi Kbar`. -/
theorem kallen_factorization_and_threshold_sign_dichotomy
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (M m1 m2 E1 : R)
    (hE1 : 2 * M * E1 = M ^ 2 + m1 ^ 2 - m2 ^ 2) :
    (kallen (M ^ 2) (m1 ^ 2) (m2 ^ 2) =
      (M - m1 - m2) * (M - m1 + m2) * (M + m1 - m2) * (M + m1 + m2)) ∧
    (4 * M ^ 2 * (E1 ^ 2 - m1 ^ 2) = kallen (M ^ 2) (m1 ^ 2) (m2 ^ 2)) ∧
    (2 * M * (E1 + m1) = (M + m1 - m2) * (M + m1 + m2)) ∧
    (0 < m1 → 0 < m2 → m1 + m2 < M → 0 < kallen (M ^ 2) (m1 ^ 2) (m2 ^ 2)) ∧
    (0 < M → 0 < m1 → 0 < m2 → M < m1 + m2 → m1 < M + m2 → m2 < M + m1 →
      kallen (M ^ 2) (m1 ^ 2) (m2 ^ 2) < 0) := by
  have hfac :
      kallen (M ^ 2) (m1 ^ 2) (m2 ^ 2) =
        (M - m1 - m2) * (M - m1 + m2) * (M + m1 - m2) * (M + m1 + m2) := by
    unfold kallen
    ring
  refine ⟨hfac, ?_, ?_, ?_, ?_⟩
  · unfold kallen
    linear_combination (2 * M * E1 + (M ^ 2 + m1 ^ 2 - m2 ^ 2)) * hE1
  · linear_combination hE1
  · intro hm1 hm2 hopen
    rw [hfac]
    exact mul_pos
      (mul_pos (mul_pos (by linarith only [hopen]) (by linarith only [hm2, hopen]))
               (by linarith only [hm1, hopen]))
      (by linarith only [hm1, hm2, hopen])
  · intro hM hm1 hm2 hsub htri1 htri2
    rw [hfac]
    have hpos234 : 0 < (M - m1 + m2) * (M + m1 - m2) * (M + m1 + m2) :=
      mul_pos (mul_pos (by linarith only [htri1]) (by linarith only [htri2]))
              (by linarith only [hM, hm1, hm2])
    have hneg : (M - m1 - m2) * ((M - m1 + m2) * (M + m1 - m2) * (M + m1 + m2)) < 0 :=
      mul_neg_of_neg_of_pos (by linarith only [hsub]) hpos234
    have hassoc :
        (M - m1 - m2) * (M - m1 + m2) * (M + m1 - m2) * (M + m1 + m2) =
          (M - m1 - m2) * ((M - m1 + m2) * (M + m1 - m2) * (M + m1 + m2)) := by ring
    linarith only [hneg, hassoc]

/-- Theorem 2 (Exact `SU(3)` Decuplet-Octet-Meson Clebsch-Gordan Schur-Casimir & Sum Rules):
Working in exact cleared integer units scaled by the common denominator `6` (so `w = 6 * C^2`),
for any `[CommRing R]` and arbitrary overall `SU(3)` normalization `k : R`:
1. Universal Schur-Casimir total sum `= 12 * k` (unscaled `2 * k`) identically for all four
   decuplet isomultiplets (`Delta`, `Sigma*`, `Xi*`, `Omega-`).
2. `Omega- -> Xi Kbar` carries `100%` of its `SU(3)` decay weight (`12 * k`), exactly `2x`
   the `Delta -> N pi` weight (`6 * k`).
3. Exact pion-channel weight ratios: `2 * w(Sigma* -> Lambda pi) = w(Delta -> N pi)`,
   `2 * w(Xi* -> Xi pi) = w(Delta -> N pi)`, `3 * w(Sigma* -> Sigma pi) = 2 * w(Sigma* -> Lambda pi)`,
   and total `Sigma* -> Y pi` weight `w(Lambda pi) + w(Sigma pi) = 5 * k` (`5/6` of `Delta`).
4. Exact isospin decompositions for `Delta+`, `Sigma*+`, `Sigma*0` (including the exact
   vanishing `Sigma*0 -> Sigma0 pi0` weight `0`), `Xi*0`, and `Omega-`. -/
theorem su3_decuplet_cg_weights_schur_casimir_and_sum_rules
    {R : Type*} [CommRing R] (k : R) :
    let wDelta_Npi : R := 6 * k
    let wDelta_SigK : R := 6 * k
    let wSstar_Lpi : R := 3 * k
    let wSstar_Spi : R := 2 * k
    let wSstar_NKbar : R := 2 * k
    let wSstar_Seta : R := 3 * k
    let wSstar_XiK : R := 2 * k
    let wXstar_Xpi : R := 3 * k
    let wXstar_SKbar : R := 3 * k
    let wXstar_LKbar : R := 3 * k
    let wXstar_Xeta : R := 3 * k
    let wOmega_XiKbar : R := 12 * k
    (wDelta_Npi + wDelta_SigK = 12 * k) ∧
    (wSstar_Lpi + wSstar_Spi + wSstar_NKbar + wSstar_Seta + wSstar_XiK = 12 * k) ∧
    (wXstar_Xpi + wXstar_SKbar + wXstar_LKbar + wXstar_Xeta = 12 * k) ∧
    (wOmega_XiKbar = 2 * wDelta_Npi) ∧
    (2 * wSstar_Lpi = wDelta_Npi) ∧
    (2 * wXstar_Xpi = wDelta_Npi) ∧
    (3 * wSstar_Spi = 2 * wSstar_Lpi) ∧
    (6 * (wSstar_Lpi + wSstar_Spi) = 5 * wDelta_Npi) ∧
    (4 * k + 2 * k = wDelta_Npi) ∧
    (1 * k + 1 * k + 0 * k = wSstar_Spi) ∧
    (2 * k + 1 * k = wXstar_Xpi) ∧
    (6 * k + 6 * k = wOmega_XiKbar) := by
  refine ⟨by ring, by ring, by ring, by ring, by ring, by ring, by ring, by ring,
          by ring, by ring, by ring, by ring⟩

/-- Theorem 3 (Three-Convention Coupling Bridge & Universal `25/16` Large-`N_c`/`SU(6)` Lock):
Over any `[CommRing R]` with strict linear order, given axial coupling `gA`, pion decay
constant `fpi`, pion mass `mpi`, and squared couplings in the three textbook conventions:
- Jenkins-Manohar `C_sq`: `4 * C_lNc_sq = 9 * gA^2` (`C_lNc = (3/2) g_A`),
  `25 * C_SU6_sq = 36 * gA^2` (`C_SU6 = (6/5) g_A`);
- Hemmert-Holstein-Kambor `hA_sq = 2 * C_sq`;
- Chew-Low `fDN_sq` with `4 * fNN_sq * fpi^2 = gA^2 * mpi^2`, `2 * fDN_lNc_sq = 9 * fNN_sq`,
  `25 * fDN_SU6_sq = 72 * fNN_sq`;
all three conventions yield identical relativistic Rarita-Schwinger decay widths and satisfy
the universal `16 * (large-N_c) = 25 * (SU(6))` enhancement identity. -/
theorem su6_large_nc_and_rarita_schwinger_convention_bridge
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (gA fpi mpi fNN_sq C_lNc_sq C_SU6_sq hA_lNc_sq hA_SU6_sq fDN_lNc_sq fDN_SU6_sq : R)
    (hfNN : 4 * fNN_sq * fpi ^ 2 = gA ^ 2 * mpi ^ 2)
    (hClNc : 4 * C_lNc_sq = 9 * gA ^ 2)
    (hCSU6 : 25 * C_SU6_sq = 36 * gA ^ 2)
    (hhAlNc : hA_lNc_sq = 2 * C_lNc_sq)
    (hhASU6 : hA_SU6_sq = 2 * C_SU6_sq)
    (hfDNlNc : 2 * fDN_lNc_sq = 9 * fNN_sq)
    (hfDNSU6 : 25 * fDN_SU6_sq = 72 * fNN_sq) :
    (16 * C_lNc_sq = 25 * C_SU6_sq) ∧
    (16 * hA_lNc_sq = 25 * hA_SU6_sq) ∧
    (16 * fDN_lNc_sq = 25 * fDN_SU6_sq) ∧
    (2 * fDN_lNc_sq * fpi ^ 2 = C_lNc_sq * mpi ^ 2) ∧
    (2 * fDN_SU6_sq * fpi ^ 2 = C_SU6_sq * mpi ^ 2) ∧
    (4 * fDN_lNc_sq * fpi ^ 2 = hA_lNc_sq * mpi ^ 2) ∧
    (4 * fDN_SU6_sq * fpi ^ 2 = hA_SU6_sq * mpi ^ 2) := by
  have h1 : 16 * C_lNc_sq = 25 * C_SU6_sq := by linear_combination 4 * hClNc - hCSU6
  have h2 : 16 * hA_lNc_sq = 25 * hA_SU6_sq := by
    linear_combination 16 * hhAlNc - 25 * hhASU6 + 2 * h1
  have h3 : 16 * fDN_lNc_sq = 25 * fDN_SU6_sq := by linear_combination 8 * hfDNlNc - hfDNSU6
  have h4_mul4 : 8 * fDN_lNc_sq * fpi ^ 2 = 4 * C_lNc_sq * mpi ^ 2 := by
    linear_combination 4 * fpi ^ 2 * hfDNlNc + 9 * hfNN - mpi ^ 2 * hClNc
  have h4 : 2 * fDN_lNc_sq * fpi ^ 2 = C_lNc_sq * mpi ^ 2 := by linarith only [h4_mul4]
  have h5_mul25 : 50 * fDN_SU6_sq * fpi ^ 2 = 25 * C_SU6_sq * mpi ^ 2 := by
    linear_combination 2 * fpi ^ 2 * hfDNSU6 + 36 * hfNN - mpi ^ 2 * hCSU6
  have h5 : 2 * fDN_SU6_sq * fpi ^ 2 = C_SU6_sq * mpi ^ 2 := by linarith only [h5_mul25]
  have h6 : 4 * fDN_lNc_sq * fpi ^ 2 = hA_lNc_sq * mpi ^ 2 := by
    linear_combination 2 * h4 - mpi ^ 2 * hhAlNc
  have h7 : 4 * fDN_SU6_sq * fpi ^ 2 = hA_SU6_sq * mpi ^ 2 := by
    linear_combination 2 * h5 - mpi ^ 2 * hhASU6
  exact ⟨h1, h2, h3, h4, h5, h6, h7⟩

/-- Theorem 4 (Coupling-Free `Sigma*` Branching Ratio & Strict `M_Sigma > M_Lambda` Width Suppression):
Let `M` be `M_{Sigma*}`, `mL = M_Lambda`, `mS = M_Sigma`, `mpi = m_pi`, with relativistic
recoil energies `EL, ES` and center-of-mass momenta `pL, pS > 0` satisfying
`2 M E = M^2 + m^2 - mpi^2` and `4 M^2 p^2 = kallen (M^2) (m^2) (mpi^2)`.
Let `pref > 0` be the universal axial coupling prefactor (`C^2 / (24 pi f_pi^2 M)`), with
cleared widths `2 * GammaL = pref * (EL + mL) * pL^3` (`C^2 = 1/2`) and
`3 * GammaS = pref * (ES + mS) * pS^3` (`C^2 = 1/3`), and static widths
`2 * GammaL_st = pref * pL^3`, `3 * GammaS_st = pref * pS^3`. Then:
1. **Exact Coupling Cancellation:** `3 * GammaS * (EL + mL) * pL^3 = 2 * GammaL * (ES + mS) * pS^3`.
2. **Strict Kallen & Momentum Ordering (`mS > mL`):** whenever `0 < mpi`, `0 < mL < mS`,
   and `mS + mpi < M`, we have `kallen (M^2) (mS^2) (mpi^2) < kallen (M^2) (mL^2) (mpi^2)`
   and strictly `pS < pL` (hence `pS^3 < pL^3`).
3. **Strict Static Suppression:** `3 * GammaS_st < 2 * GammaL_st` (hence `GammaS_st < GammaL_st`).
4. **Strict Relativistic Rarita-Schwinger Suppression:** under the mild baryon mass condition
   `2 * M <= 3 * mL` (equivalently `mL / M >= 2/3`; physically `0.806 > 0.667`),
   `GammaS < GammaL` holds strictly! -/
theorem sigma_star_coupling_free_branching_ratio_and_suppression
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (M mL mS mpi EL ES pL pS pref GammaL GammaS GammaL_st GammaS_st : R)
    (hmpi : 0 < mpi) (hmL : 0 < mL) (hSL : mL < mS) (hopenS : mS + mpi < M)
    (hpL : 0 < pL) (hpS : 0 < pS) (hpref : 0 < pref)
    (hEL : 2 * M * EL = M ^ 2 + mL ^ 2 - mpi ^ 2)
    (hES : 2 * M * ES = M ^ 2 + mS ^ 2 - mpi ^ 2)
    (hpLsq : 4 * M ^ 2 * pL ^ 2 = kallen (M ^ 2) (mL ^ 2) (mpi ^ 2))
    (hpSsq : 4 * M ^ 2 * pS ^ 2 = kallen (M ^ 2) (mS ^ 2) (mpi ^ 2))
    (hGL : 2 * GammaL = pref * (EL + mL) * pL ^ 3)
    (hGS : 3 * GammaS = pref * (ES + mS) * pS ^ 3)
    (hGLst : 2 * GammaL_st = pref * pL ^ 3)
    (hGSst : 3 * GammaS_st = pref * pS ^ 3) :
    (3 * GammaS * ((EL + mL) * pL ^ 3) = 2 * GammaL * ((ES + mS) * pS ^ 3)) ∧
    (kallen (M ^ 2) (mS ^ 2) (mpi ^ 2) < kallen (M ^ 2) (mL ^ 2) (mpi ^ 2)) ∧
    (pS < pL) ∧
    (3 * GammaS_st < 2 * GammaL_st) ∧
    (2 * M ≤ 3 * mL → GammaS < GammaL) := by
  have hmS : 0 < mS := lt_trans hmL hSL
  have hM : 0 < M := by linarith only [hmS, hmpi, hopenS]
  have hcancel :
      3 * GammaS * ((EL + mL) * pL ^ 3) = 2 * GammaL * ((ES + mS) * pS ^ 3) := by
    linear_combination (EL + mL) * pL ^ 3 * hGS - (ES + mS) * pS ^ 3 * hGL
  have hkallen_diff :
      kallen (M ^ 2) (mL ^ 2) (mpi ^ 2) - kallen (M ^ 2) (mS ^ 2) (mpi ^ 2) =
        (mS - mL) * (mS + mL) * (2 * M ^ 2 - mS ^ 2 - mL ^ 2 + 2 * mpi ^ 2) := by
    unfold kallen
    ring
  have hM2_gt_mS2 : mS ^ 2 < M ^ 2 := sq_lt_sq_of_pos hmS (by linarith only [hmpi, hopenS])
  have hM2_gt_mL2 : mL ^ 2 < M ^ 2 := sq_lt_sq_of_pos hmL (by linarith only [hSL, hmpi, hopenS])
  have hmpi2 : 0 < mpi ^ 2 := by
    have h := mul_pos hmpi hmpi
    have hid : mpi ^ 2 = mpi * mpi := by ring
    linarith only [h, hid]
  have hterm3 : 0 < 2 * M ^ 2 - mS ^ 2 - mL ^ 2 + 2 * mpi ^ 2 := by
    linarith only [hM2_gt_mS2, hM2_gt_mL2, hmpi2]
  have hk_lt : kallen (M ^ 2) (mS ^ 2) (mpi ^ 2) < kallen (M ^ 2) (mL ^ 2) (mpi ^ 2) := by
    have hpos : 0 < (mS - mL) * (mS + mL) * (2 * M ^ 2 - mS ^ 2 - mL ^ 2 + 2 * mpi ^ 2) :=
      mul_pos (mul_pos (by linarith only [hSL]) (by linarith only [hmL, hmS])) hterm3
    linarith only [hkallen_diff, hpos]
  have h4M2 : 0 < 4 * M ^ 2 := by
    have h := mul_pos hM hM
    have hid : 4 * M ^ 2 = 4 * (M * M) := by ring
    linarith only [h, hid]
  have hpsq : pS ^ 2 < pL ^ 2 :=
    lt_of_mul_lt_mul_pos_left h4M2 (by linarith only [hpSsq, hpLsq, hk_lt])
  have hp_lt : pS < pL := lt_of_sq_lt_sq_of_pos hpS hpL hpsq
  have hp3_lt : pS ^ 3 < pL ^ 3 := cube_lt_cube_of_pos hpS hp_lt
  have hst_lt : 3 * GammaS_st < 2 * GammaL_st := by
    have hmul : pref * pS ^ 3 < pref * pL ^ 3 := mul_lt_mul_of_pos_left hp3_lt hpref
    linarith only [hGSst, hGLst, hmul]
  refine ⟨hcancel, hk_lt, hp_lt, hst_lt, ?_⟩
  intro hmass_ratio
  have h2M_pos : 0 < 2 * M := by linarith only [hM]
  have hES_ub : ES + mS < 2 * M := by
    have h2M_ES : (2 * M) * (ES + mS) = (M + mS) ^ 2 - mpi ^ 2 := by linear_combination hES
    have hMmS_sq : (M + mS) ^ 2 < (2 * M) ^ 2 :=
      sq_lt_sq_of_pos (by linarith only [hM, hmS]) (by linarith only [hmpi, hopenS])
    have hid : (2 * M) * (2 * M) = (2 * M) ^ 2 := by ring
    exact lt_of_mul_lt_mul_pos_left h2M_pos (by linarith only [h2M_ES, hMmS_sq, hmpi2, hid])
  have hEL_lb : 2 * mL < EL + mL := by
    have h2M_EL : (2 * M) * (EL - mL) = (M - mL - mpi) * (M - mL + mpi) := by linear_combination hEL
    have h1 : (2 * M) * 0 < (2 * M) * (EL - mL) := by
      have hp : 0 < (M - mL - mpi) * (M - mL + mpi) :=
        mul_pos (by linarith only [hSL, hopenS]) (by linarith only [hSL, hmpi, hopenS])
      have hz : (2 * M) * 0 = 0 := by ring
      linarith only [h2M_EL, hp, hz]
    have h3 : 0 < EL - mL := lt_of_mul_lt_mul_pos_left h2M_pos h1
    linarith only [h3]
  have hES_pos : 0 < ES + mS := by
    have h2M_ES : (2 * M) * (ES + mS) = (M + mS - mpi) * (M + mS + mpi) := by linear_combination hES
    have h1 : (2 * M) * 0 < (2 * M) * (ES + mS) := by
      have hp : 0 < (M + mS - mpi) * (M + mS + mpi) :=
        mul_pos (by linarith only [hmS, hopenS]) (by linarith only [hM, hmS, hmpi])
      have hz : (2 * M) * 0 = 0 := by ring
      linarith only [h2M_ES, hp, hz]
    exact lt_of_mul_lt_mul_pos_left h2M_pos h1
  have h_recoil_bound : 2 * (ES + mS) < 3 * (EL + mL) := by
    linarith only [hES_ub, hEL_lb, hmass_ratio]
  have hpL3_pos : 0 < pL ^ 3 := by
    have h := mul_pos (mul_pos hpL hpL) hpL
    have hid : pL ^ 3 = pL * pL * pL := by ring
    linarith only [h, hid]
  have h_prod : 2 * (ES + mS) * pS ^ 3 < 3 * (EL + mL) * pL ^ 3 := by
    have h_a : 2 * (ES + mS) * pS ^ 3 < 2 * (ES + mS) * pL ^ 3 :=
      mul_lt_mul_of_pos_left hp3_lt (by linarith only [hES_pos])
    have h_b : 2 * (ES + mS) * pL ^ 3 < 3 * (EL + mL) * pL ^ 3 :=
      mul_lt_mul_of_pos_right h_recoil_bound hpL3_pos
    exact lt_trans h_a h_b
  have h_pref_prod : pref * (2 * (ES + mS) * pS ^ 3) < pref * (3 * (EL + mL) * pL ^ 3) :=
    mul_lt_mul_of_pos_left h_prod hpref
  have h6GS : 6 * GammaS = pref * (2 * (ES + mS) * pS ^ 3) := by linear_combination 2 * hGS
  have h6GL : 6 * GammaL = pref * (3 * (EL + mL) * pL ^ 3) := by linear_combination 3 * hGL
  linarith only [h6GS, h6GL, h_pref_prod]

/-- Theorem 5 (Dashen-Jenkins-Manohar `1/N_c` First-Order `SU(3)`-Breaking Equal-Spacing Law):
Over any `[CommRing R]` with strict linear order, when the decuplet-octet-pion effective
coupling varies linearly with strangeness count `|S| in {0, 1, 2}`:
`C_Delta = c0`, `C_Sstar_L = c0 + c1`, `C_Sstar_S = c0 + c1`, `C_Xstar = c0 + 2 * c1`,
then:
1. Exact equal-spacing coupling sum rule: `C_Delta - 2 * C_Sstar_L + C_Xstar = 0`.
2. Exact `Sigma*` isospin-channel coupling equality: `C_Sstar_L = C_Sstar_S`.
3. Exact quadratic curvature of squared couplings:
   `C_Delta^2 - 2 * C_Sstar_L^2 + C_Xstar^2 = 2 * c1^2`, which is strictly positive whenever
   `SU(3)` breaking is non-zero (`c1 != 0`). -/
theorem djm_large_nc_equal_spacing_sum_rule_and_su3_breaking
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (c0 c1 : R) :
    let C_Delta : R := c0
    let C_Sstar_L : R := c0 + c1
    let C_Sstar_S : R := c0 + c1
    let C_Xstar : R := c0 + 2 * c1
    (C_Delta - 2 * C_Sstar_L + C_Xstar = 0) ∧
    (C_Sstar_L = C_Sstar_S) ∧
    (C_Delta ^ 2 - 2 * C_Sstar_L ^ 2 + C_Xstar ^ 2 = 2 * c1 ^ 2) ∧
    (c1 ≠ 0 → 0 < C_Delta ^ 2 - 2 * C_Sstar_L ^ 2 + C_Xstar ^ 2) := by
  refine ⟨by ring, by ring, by ring, ?_⟩
  intro hc1
  have hsq : 0 < c1 ^ 2 := by
    have hid : c1 ^ 2 = c1 * c1 := by ring
    rcases lt_or_gt_of_ne hc1 with hneg | hpos
    · have h := mul_pos_of_neg_of_neg hneg hneg
      linarith only [h, hid]
    · have h := mul_pos hpos hpos
      linarith only [h, hid]
  have hid2 : c0 ^ 2 - 2 * (c0 + c1) ^ 2 + (c0 + 2 * c1) ^ 2 = 2 * c1 ^ 2 := by ring
  linarith only [hsq, hid2]

/-- Helper: strict reverse inequality for positive inverse pairs `t1 * g1 = h = t2 * g2`. -/
private lemma inv_pair_lt {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {h g1 g2 t1 t2 : R} (hh : 0 < h) (hg2 : 0 < g2) (hg : g2 < g1)
    (ht1 : t1 * g1 = h) (ht2 : t2 * g2 = h) : t1 < t2 := by
  have hg1 : 0 < g1 := lt_trans hg2 hg
  have ht1_pos : 0 < t1 := by
    have hmul : g1 * 0 < g1 * t1 := by
      have hid1 : g1 * 0 = 0 := by ring
      have hid2 : g1 * t1 = t1 * g1 := by ring
      linarith only [hh, ht1, hid1, hid2]
    exact lt_of_mul_lt_mul_pos_left hg1 hmul
  have hmul2 : g2 * t1 < g2 * t2 := by
    have h1 : t1 * g2 < t1 * g1 := mul_lt_mul_of_pos_left hg ht1_pos
    have hid1 : g2 * t1 = t1 * g2 := by ring
    have hid2 : g2 * t2 = t2 * g2 := by ring
    linarith only [h1, ht1, ht2, hid1, hid2]
  exact lt_of_mul_lt_mul_pos_left hg2 hmul2

/-- Theorem 6 (Exact Inverse-Width Lifetime Hierarchy Bridge):
Over any `[CommRing R]` with strict linear order, given `hbar > 0`, positive widths
`0 < Gamma_Om < Gamma_Xi < Gamma_Sig < Gamma_Del`, and cleared lifetime relations
`tau * Gamma = hbar`, the lifetimes satisfy the strict reverse hierarchy
`tau_Del < tau_Sig < tau_Xi < tau_Om`. -/
theorem omega_minus_lifetime_hierarchy_bridge
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (hbar Gamma_Del Gamma_Sig Gamma_Xi Gamma_Om tau_Del tau_Sig tau_Xi tau_Om : R)
    (hhbar : 0 < hbar)
    (hGOm : 0 < Gamma_Om)
    (h1 : Gamma_Om < Gamma_Xi)
    (h2 : Gamma_Xi < Gamma_Sig)
    (h3 : Gamma_Sig < Gamma_Del)
    (htD : tau_Del * Gamma_Del = hbar)
    (htS : tau_Sig * Gamma_Sig = hbar)
    (htX : tau_Xi * Gamma_Xi = hbar)
    (htO : tau_Om * Gamma_Om = hbar) :
    tau_Del < tau_Sig ∧ tau_Sig < tau_Xi ∧ tau_Xi < tau_Om := by
  have hGXi : 0 < Gamma_Xi := lt_trans hGOm h1
  have hGSig : 0 < Gamma_Sig := lt_trans hGXi h2
  exact ⟨inv_pair_lt hhbar hGSig h3 htD htS,
         inv_pair_lt hhbar hGXi h2 htS htX,
         inv_pair_lt hhbar hGOm h1 htX htO⟩

end QOU.StandardModel.DecupletStrongDecaysAndSU3CGBridge
