/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Dimension-5 Weinberg-Operator 1-Loop RG Running, Weinberg–Dashen–Kaplan–Manohar Chiral Quark-Mass Ellipse, and Skew-Cayley CKM Unitarity-Triangle `α` (`qou-w7a3`)

Self-contained Stage-`T2` (`[CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]`,
`0` `sorry`, `0` custom axioms, `0` `[Field]` binders, `0` `field_simp`, `0` `ℝ`/`ℂ` imports,
`0` `Matrix`/`ModuleCat` imports, `0` `classical`) formalization of the three coupled algebraic
pillars closing Wave-7 Accuracy & Derivation-Gap Task `qou-w7a3`:

1. **§1. Dimension-5 Weinberg-Operator 1-Loop Anomalous Dimension, Strict Positivity, `SU(2)_L`
   Elimination, and Two-Way Seesaw Higgs-Leg Cancellation:**
   - Formalizes the 1-loop anomalous dimension of the dimension-5 Majorana neutrino operator
     `κ (L H)(L H)` in the Standard Model below `M_R` following Babu–Leung–Pantaleone (1993) and
     the corrected quartic normalization of Antusch–Drees–Kersten–Lindner–Ratz (2001): in QOU's
     Higgs potential convention `ℒ ⊃ +μ_H² (H† H) - λ_H (H† H)²` (`m_H² = 2 λ_H v²`, so
     `λ_AKLR = 4 λ_H`),
     `α_κ = -3 g₂² + 4 λ_H + 6 y_t² + 6 y_b² + 2 y_τ²` and
     `γ_{κ,3} = α_κ - 3 y_τ² = -3 g₂² + 4 λ_H + 6 y_t² + 6 y_b² - y_τ²`.
   - Proves strict ordered-ring positivity `0 < α_κ` (when `3 g₂² < 4 λ_H + 6 y_t²`, `0 ≤ y_b²`,
     `0 ≤ y_τ²`) and `0 < γ_{κ,3}` (when `3 g₂² + y_τ² < 4 λ_H + 6 y_t²`, `0 ≤ y_b²`), certifying
     `d ln κ / d ln μ > 0` (`κ(M_Z) < κ(M_R)` under downward running `M_R → M_Z`).
   - Proves exact `SU(2)_L` (`-3 g₂²`) cancellation against the cleared-20 top-Yukawa anomalous
     dimension `20 γ_t = 90 y_t² - 160 g₃² - 45 g₂² - 17 g₁²`:
     `15 α_κ = 20 γ_t + 160 g₃² + 0 · g₂² + 17 g₁² + 60 λ_H + 90 y_b² + 30 y_τ²`, eliminating
     `∫ 6 y_t² d ln μ` analytically without numerical quadrature.
   - Proves exact Higgs-wavefunction (`6 y_t² + 6 y_b²`) cancellation in two-way seesaw transport
     for both Left–Right lepton Yukawa running (`2(4 γ_{y_τ}) - 4 γ_{κ,3} = 24 y_τ² - 16 λ_H - 6 g₂² - 18 g₁²`)
     and Pati–Salam `SU(4)_c` charm-quark running
     (`2(20 γ_{y_c}) - 20 γ_{κ,3} = 180 y_c² + 60 y_τ² - 320 g₃² - 80 λ_H - 30 g₂² - 34 g₁²`).

2. **§2. Weinberg–Gasser–Leutwyler–Dashen Chiral Quark-Mass Identities and Kaplan–Manohar Ellipse
   Excluding `m_u = 0`:**
   - Under Gell-Mann–Oakes–Renner pseudoscalar mass-squared relations with generalized Dashen
     electromagnetic dressing `ε_EM ∈ R` (`M_{π⁰}² = B(m_u + m_d)`, `M_{π⁺}² = B(m_u + m_d) + Δ_EM`,
     `M_{K⁺}² = B(m_u + m_s) + ε_EM Δ_EM`, `M_{K⁰}² = B(m_d + m_s)`), proves exact `Δ_EM`-free
     extraction of `2 B m_u`, `2 B m_d`, and `2 B m_s`, recovering Weinberg's (1977) leading-order
     Dashen (`ε_EM = 1`) identities as an immediate corollary.
   - Proves the cleared quadratic and linearized (`2 m_s = S(m_u + m_d)`) factorizations of the
     Kaplan–Manohar (1986) / Gasser–Leutwyler (1982) chiral ellipse
     `4 Q_KM² (m_d² - m_u²) = 4 m_s² - (m_u + m_d)²`, and proves over
     `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` that `4 m_s² < (4 Q_KM² + 1) m_d²`
     and `m_u + m_d < 2 m_s` force `m_u ≠ 0` and the strict chiral mass chain `0 < m_u < m_d < m_s`,
     refuting the `m_u = 0` solution independently of Strong-CP.

3. **§3. `(R × R)` Complex Nearest-Neighbor Skew-Cayley `U_u† U_d ∈ SU(3)`, Exact `θ̄_tree = 0`,
   and Polynomial `V_{ub}` / Bring `ℤ₅` Pentagon Holonomy Interference:**
   - Using dedicated coordinate-free complex-pair (`Cpx R`) and `3 × 3` complex-triple (`Mat3C R`)
     structures (`0` `Matrix`, `0` `ℂ`), proves cleared nearest-neighbor skew-Cayley unitarity
     `V_c† V_c = (D_u² D_d²) I₃`, `V_c V_c† = (D_u² D_d²) I₃` and exact real positive cubic
     determinant `(det V_c).re = D_u³ D_d³`, `(det V_c).im = 0` (`θ̄_tree = 0` identically for all
     chiral steps and all phases `(φ₁, φ₂)`).
   - Proves the exact real and imaginary `[CommRing R]` polynomials of cleared `V_{ub} = (V_c)_{0,2}`
     under `(w₁₂, w₂₃, z₁₂, z₂₃) = (i a_u, c_u(c_φ - i s_φ), a_d, c_d)`, exhibiting both the
     orthogonal `(φ₁, φ₂) = (+π/2, -π/2)` (`(c_φ, s_φ) = (0, 1)`) specialization and the Bring
     `ℤ₅` pentagon holonomy `(φ₁, φ₂) = (+π/2, -2π/5)` cyclotomic reduction (`4 c₅² + 2 c₅ - 1 = 0`).

-- Ref: [babu-leung-pantaleone1993] K. S. Babu, C. N. Leung, and J. Pantaleone, Phys. Lett. B 319 (1993) 191
-- Ref: [antusch-drees-kersten-lindner-ratz2001] S. Antusch, M. Drees, J. Kersten, M. Lindner, and M. Ratz, Phys. Lett. B 519 (2001) 238
-- Ref: [dashen1969] R. Dashen, Phys. Rev. 183 (1969) 1245
-- Ref: [weinberg1977-quark-masses] S. Weinberg, Trans. New York Acad. Sci. 38 (1977) 185
-- Ref: [gasser-leutwyler1982] J. Gasser and H. Leutwyler, Phys. Rept. 87 (1982) 77
-- Ref: [kaplan-manohar1986] D. B. Kaplan and A. V. Manohar, Phys. Rev. Lett. 56 (1986) 2004
-/

universe u

namespace QOU.StandardModel.WeinbergOperatorRgAndChiralQuarkRatio

/-! ## §1. Dimension-5 Weinberg-Operator 1-Loop RG & Two-Way Seesaw Cancellation -/

section WeinbergDim5AnomalousDimension

/-- Flavor-universal 1-loop anomalous-dimension coefficient
`α_κ = -3 g₂² + 4 λ_H + 6 y_t² + 6 y_b² + 2 y_τ²` of the dimension-5 Majorana neutrino operator
`κ (L H)(L H)` in QOU's SM Higgs convention `ℒ ⊃ +μ_H² (H† H) - λ_H (H† H)²`
(`m_H² = 2 λ_H v²`, `λ_AKLR = 4 λ_H`; Antusch–Drees–Kersten–Lindner–Ratz 2001, Eq. (11)). -/
def weinbergDim5Alpha {R : Type*} [CommRing R]
    (g2_sq lam_H yt_sq yb_sq ytau_sq : R) : R :=
  -3 * g2_sq + 4 * lam_H + 6 * yt_sq + 6 * yb_sq + 2 * ytau_sq

/-- Third-generation `(3, 3)` Majorana Weinberg-operator 1-loop anomalous dimension
`γ_{κ,3} = α_κ - 3 y_τ²` (`-3/2 y_τ²` per lepton doublet leg in the single-Higgs SM EFT). -/
def weinbergDim5Gamma3 {R : Type*} [CommRing R]
    (g2_sq lam_H yt_sq yb_sq ytau_sq : R) : R :=
  weinbergDim5Alpha g2_sq lam_H yt_sq yb_sq ytau_sq - 3 * ytau_sq

/-- Cleared-`20` 1-loop SM top-Yukawa anomalous dimension
`20 γ_t = 90 y_t² - 160 g₃² - 45 g₂² - 17 g₁²` (GUT-normalized `g₁² = (5/3) g_Y²`, neglecting
subleading `y_b², y_τ²` or absorbing them explicitly when needed). -/
def cleared20TopGamma {R : Type*} [CommRing R]
    (g1_sq g2_sq g3_sq yt_sq : R) : R :=
  90 * yt_sq - 160 * g3_sq - 45 * g2_sq - 17 * g1_sq

/-- Cleared-`4` 1-loop SM tau-Yukawa anomalous dimension
`4 γ_{y_τ} = 12 y_t² + 12 y_b² + 10 y_τ² - 9 g₂² - 9 g₁²`. -/
def cleared4TauGamma {R : Type*} [CommRing R]
    (g1_sq g2_sq yt_sq yb_sq ytau_sq : R) : R :=
  12 * yt_sq + 12 * yb_sq + 10 * ytau_sq - 9 * g2_sq - 9 * g1_sq

/-- Cleared-`20` 1-loop SM charm-Yukawa anomalous dimension (retaining `90 y_c²` exactly)
`20 γ_{y_c} = 60 y_t² + 60 y_b² + 90 y_c² + 20 y_τ² - 160 g₃² - 45 g₂² - 17 g₁²`. -/
def cleared20CharmGamma {R : Type*} [CommRing R]
    (g1_sq g2_sq g3_sq yt_sq yb_sq yc_sq ytau_sq : R) : R :=
  60 * yt_sq + 60 * yb_sq + 90 * yc_sq + 20 * ytau_sq - 160 * g3_sq - 45 * g2_sq - 17 * g1_sq

/-- Exact quartic normalization bridge (`λ_AKLR = 4 λ_H`, recording the factor-of-2 correction
of Antusch et al. 2001 `+4 λ_H` relative to Babu–Leung–Pantaleone 1993 `+2 λ_H`) and expanded
`(3, 3)` coefficient `γ_{κ,3} = -3 g₂² + 4 λ_H + 6 y_t² + 6 y_b² - y_τ²`. -/
theorem weinberg_dim5_quartic_convention_and_gamma3 {R : Type*} [CommRing R]
    (g2_sq lam_H lam_AKLR yt_sq yb_sq ytau_sq : R) :
    (lam_AKLR = 4 * lam_H →
      -3 * g2_sq + lam_AKLR + 6 * yt_sq + 6 * yb_sq + 2 * ytau_sq =
        weinbergDim5Alpha g2_sq lam_H yt_sq yb_sq ytau_sq) ∧
    (weinbergDim5Gamma3 g2_sq lam_H yt_sq yb_sq ytau_sq =
      -3 * g2_sq + 4 * lam_H + 6 * yt_sq + 6 * yb_sq - ytau_sq) := by
  refine ⟨?_, ?_⟩
  · intro h_lam
    unfold weinbergDim5Alpha
    rw [h_lam]
  · unfold weinbergDim5Gamma3 weinbergDim5Alpha
    ring

/-- Strict positivity of `α_κ` and `γ_{κ,3}` over any strict ordered commutative ring whenever
top-Yukawa + Higgs-quartic loops dominate `3 g₂²`, certifying `d ln κ / d ln μ > 0` (so downward
RG transport `M_R → M_Z` strictly suppresses `κ(M_Z) < κ(M_R)`). -/
theorem weinberg_dim5_alpha_and_gamma3_pos {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (g2_sq lam_H yt_sq yb_sq ytau_sq : R) :
    (3 * g2_sq < 4 * lam_H + 6 * yt_sq → 0 ≤ yb_sq → 0 ≤ ytau_sq →
      0 < weinbergDim5Alpha g2_sq lam_H yt_sq yb_sq ytau_sq) ∧
    (3 * g2_sq + ytau_sq < 4 * lam_H + 6 * yt_sq → 0 ≤ yb_sq →
      0 < weinbergDim5Gamma3 g2_sq lam_H yt_sq yb_sq ytau_sq) := by
  refine ⟨?_, ?_⟩
  · intro h_dom h_yb h_ytau
    unfold weinbergDim5Alpha
    linarith
  · intro h_dom3 h_yb
    unfold weinbergDim5Gamma3 weinbergDim5Alpha
    linarith

/-- **Exact `SU(2)_L` Gauge Cancellation & Top-Yukawa Integral Elimination:**
Multiplying `α_κ` and `γ_{κ,3}` by `15` and substituting `20 γ_t` eliminates **both** `y_t²`
and the `SU(2)_L` gauge term `-3 g₂²` identically (`15 · (-3) - (-45) = 0`), yielding a
quadrature-free analytical 1-loop RG integral over `[CommRing R]`. -/
theorem weinberg_dim5_top_yukawa_su2_cancellation {R : Type*} [CommRing R]
    (g1_sq g2_sq g3_sq lam_H yt_sq yb_sq ytau_sq : R) :
    15 * weinbergDim5Alpha g2_sq lam_H yt_sq yb_sq ytau_sq =
      cleared20TopGamma g1_sq g2_sq g3_sq yt_sq
        + 160 * g3_sq + 17 * g1_sq + 60 * lam_H + 90 * yb_sq + 30 * ytau_sq ∧
    15 * weinbergDim5Gamma3 g2_sq lam_H yt_sq yb_sq ytau_sq =
      cleared20TopGamma g1_sq g2_sq g3_sq yt_sq
        + 160 * g3_sq + 17 * g1_sq + 60 * lam_H + 90 * yb_sq - 15 * ytau_sq := by
  unfold weinbergDim5Gamma3 weinbergDim5Alpha cleared20TopGamma
  constructor <;> ring

/-- **Exact Higgs-Leg (`6 y_t² + 6 y_b²`) Cancellation in Two-Way Seesaw Transport:**
When Dirac Yukawa couplings `y_τ` (Left–Right arm) or `y_c` (Pati–Salam `SU(4)_c` arm) are run
upward `M_Z → M_R` while `κ_3` is run downward `M_R → M_Z`, the heavy-quark Higgs wave-function
terms `y_t²` and `y_b²` cancel identically in `2 γ_{y_D} - γ_{κ,3}`. -/
theorem weinberg_dim5_two_way_higgs_leg_cancellation {R : Type*} [CommRing R]
    (g1_sq g2_sq g3_sq lam_H yt_sq yb_sq yc_sq ytau_sq : R) :
    2 * cleared4TauGamma g1_sq g2_sq yt_sq yb_sq ytau_sq
      - 4 * weinbergDim5Gamma3 g2_sq lam_H yt_sq yb_sq ytau_sq =
      24 * ytau_sq - 16 * lam_H - 6 * g2_sq - 18 * g1_sq ∧
    2 * cleared20CharmGamma g1_sq g2_sq g3_sq yt_sq yb_sq yc_sq ytau_sq
      - 20 * weinbergDim5Gamma3 g2_sq lam_H yt_sq yb_sq ytau_sq =
      180 * yc_sq + 60 * ytau_sq - 320 * g3_sq - 80 * lam_H - 30 * g2_sq - 34 * g1_sq := by
  unfold cleared4TauGamma cleared20CharmGamma weinbergDim5Gamma3 weinbergDim5Alpha
  constructor <;> ring

end WeinbergDim5AnomalousDimension

/-! ## §2. Weinberg–Gasser–Leutwyler–Dashen Chiral Quark-Mass Identities & Kaplan–Manohar Ellipse -/

section ChiralQuarkMassEllipse

/-- **Generalized & Leading-Order Weinberg (1977) / Dashen (1969) Chiral Quark-Mass Extraction:**
Under GMOR pseudoscalar mass-squared relations with electromagnetic dressing parameter `ε_EM ∈ R`
(`ε_EM = 1` at Dashen leading order), linear combinations of `(M_{π⁰}², M_{π⁺}², M_{K⁺}², M_{K⁰}²)`
extract `2 B m_u`, `2 B m_d`, and `2 B m_s` with `Δ_EM` cancelled identically over `[CommRing R]`. -/
theorem weinberg_dashen_chiral_quark_extraction {R : Type*} [CommRing R]
    (B m_u m_d m_s d_em eps_em mpi0_sq mpip_sq mkp_sq mk0_sq : R)
    (h_pi0 : mpi0_sq = B * (m_u + m_d))
    (h_pip : mpip_sq = B * (m_u + m_d) + d_em)
    (h_kp : mkp_sq = B * (m_u + m_s) + eps_em * d_em)
    (h_k0 : mk0_sq = B * (m_d + m_s)) :
    mpip_sq - mpi0_sq = d_em ∧
    mkp_sq - mk0_sq + (1 + eps_em) * mpi0_sq - eps_em * mpip_sq = 2 * B * m_u ∧
    mk0_sq - mkp_sq + (1 - eps_em) * mpi0_sq + eps_em * mpip_sq = 2 * B * m_d ∧
    mk0_sq + mkp_sq + (eps_em - 1) * mpi0_sq - eps_em * mpip_sq = 2 * B * m_s ∧
    (eps_em = 1 →
      mkp_sq - mk0_sq + 2 * mpi0_sq - mpip_sq = 2 * B * m_u ∧
      mk0_sq - mkp_sq + mpip_sq = 2 * B * m_d ∧
      mk0_sq + mkp_sq - mpip_sq = 2 * B * m_s ∧
      mkp_sq - mpip_sq = B * (m_s - m_d)) := by
  subst h_pi0 h_pip h_kp h_k0
  refine ⟨by ring, by ring, by ring, by ring, ?_⟩
  intro h_lo
  subst h_lo
  refine ⟨by ring, by ring, by ring, by ring⟩

/-- **Cleared Quadratic and Linearized Kaplan–Manohar (1986) Chiral Ellipse Identities:**
1. Clearing fractions of `4` in `Q_KM² (m_d² - m_u²) = m_s² - m̂²` (`m̂ = (m_u + m_d)/2`) yields
   the exact quadratic `(4 Q_KM² - 1) m_u² - 2 m_u m_d + (4 m_s² - (4 Q_KM² + 1) m_d²) = 0`.
2. When `2 m_s = S (m_u + m_d)` (`S = m_s / m̂`), `(m_u + m_d)` factors out identically over
   `[CommRing R]`, reducing the ellipse to the linear law
   `(4 Q_KM² + S² - 1) m_u = (4 Q_KM² - S² + 1) m_d`. -/
theorem kaplan_manohar_ellipse_quadratic_and_linear_factorizations {R : Type*} [CommRing R]
    (Q_sq S m_u m_d m_s : R) :
    (4 * Q_sq * (m_d ^ 2 - m_u ^ 2) - (4 * m_s ^ 2 - (m_u + m_d) ^ 2) =
      -((4 * Q_sq - 1) * m_u ^ 2 - 2 * m_u * m_d
        + (4 * m_s ^ 2 - (4 * Q_sq + 1) * m_d ^ 2))) ∧
    (2 * m_s = S * (m_u + m_d) →
      4 * Q_sq * (m_d ^ 2 - m_u ^ 2) - (4 * m_s ^ 2 - (m_u + m_d) ^ 2) =
        (m_u + m_d) * ((4 * Q_sq - S ^ 2 + 1) * m_d - (4 * Q_sq + S ^ 2 - 1) * m_u)) := by
  refine ⟨by ring, ?_⟩
  intro h_s
  have h_ms2 : 4 * m_s ^ 2 = (2 * m_s) ^ 2 := by ring
  rw [h_ms2, h_s]
  ring

/-- **Strict Ordered-Ring Exclusion of `m_u = 0` and Chiral Mass Hierarchy `0 < m_u < m_d < m_s`:**
Over any strict ordered commutative ring:
1. Any solution of the cleared Kaplan–Manohar ellipse `4 Q_KM² (m_d² - m_u²) = 4 m_s² - (m_u + m_d)²`
   with `0 ≤ m_u`, `0 < m_d`, `0 < Q_KM²`, `m_u + m_d < 2 m_s`, and `4 m_s² < (4 Q_KM² + 1) m_d²`
   satisfies `m_u ≠ 0` and `0 < m_u < m_d` (refuting `m_u = 0` independently of Strong-CP).
2. Under the linearized strange-ratio law `(4 Q_KM² + S² - 1) m_u = (4 Q_KM² - S² + 1) m_d` with
   `2 m_s = S (m_u + m_d)`, `0 < m_d`, `1 < S²`, `S² < 4 Q_KM² + 1`, and `2 ≤ S`, the complete
   strict hierarchy `0 < m_u < m_d < m_s` holds. -/
theorem kaplan_manohar_ellipse_excludes_mu_zero_and_forces_strict_chain
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (Q_sq S m_u m_d m_s : R) :
    ((4 * Q_sq * (m_d ^ 2 - m_u ^ 2) = 4 * m_s ^ 2 - (m_u + m_d) ^ 2 →
      0 ≤ m_u → 0 < m_d → 0 < Q_sq → m_u + m_d < 2 * m_s →
      4 * m_s ^ 2 < (4 * Q_sq + 1) * m_d ^ 2 →
      m_u ≠ 0 ∧ 0 < m_u ∧ m_u < m_d)) ∧
    (((4 * Q_sq + S ^ 2 - 1) * m_u = (4 * Q_sq - S ^ 2 + 1) * m_d →
      2 * m_s = S * (m_u + m_d) →
      0 < m_d → 1 < S ^ 2 → S ^ 2 < 4 * Q_sq + 1 → 2 ≤ S →
      0 < m_u ∧ m_u < m_d ∧ m_d < m_s ∧ m_u ≠ 0)) := by
  refine ⟨?_, ?_⟩
  · intro h_ell h_mu_nn h_md_pos h_q_pos h_sum_lt h_ms_lt
    have h_ne : m_u ≠ 0 := by
      intro h0
      rw [h0] at h_ell
      have h_eq : 4 * m_s ^ 2 = (4 * Q_sq + 1) * m_d ^ 2 := by
        linear_combination -h_ell
      linarith
    have h_mu_pos : 0 < m_u := lt_of_le_of_ne h_mu_nn (Ne.symm h_ne)
    have h_rhs_pos : 0 < 4 * m_s ^ 2 - (m_u + m_d) ^ 2 := by
      have h_fac : 4 * m_s ^ 2 - (m_u + m_d) ^ 2 =
          (2 * m_s - (m_u + m_d)) * (2 * m_s + (m_u + m_d)) := by ring
      rw [h_fac]
      exact mul_pos (by linarith) (by linarith)
    have h_lhs_pos : 0 < 4 * Q_sq * (m_d ^ 2 - m_u ^ 2) := by
      rw [h_ell]
      exact h_rhs_pos
    have h_mu_lt_md : m_u < m_d := by
      apply lt_of_not_ge
      intro h_ge
      have h_diff_np : m_d ^ 2 - m_u ^ 2 ≤ 0 := by
        have h_fac2 : m_d ^ 2 - m_u ^ 2 = (m_d - m_u) * (m_d + m_u) := by ring
        rw [h_fac2]
        exact mul_nonpos_of_nonpos_of_nonneg (by linarith) (by linarith)
      have h_4q_nn : (0 : R) ≤ 4 * Q_sq := by linarith
      have h_lhs_np : 4 * Q_sq * (m_d ^ 2 - m_u ^ 2) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos h_4q_nn h_diff_np
      linarith
    exact ⟨h_ne, h_mu_pos, h_mu_lt_md⟩
  · intro h_lin h_2ms h_md_pos h_s2_gt h_s2_lt h_s_ge2
    have h_c_lhs_pos : 0 < 4 * Q_sq + S ^ 2 - 1 := by linarith
    have h_c_rhs_pos : 0 < 4 * Q_sq - S ^ 2 + 1 := by linarith
    have h_rhs_pos : 0 < (4 * Q_sq - S ^ 2 + 1) * m_d := mul_pos h_c_rhs_pos h_md_pos
    have h_mu_pos : 0 < m_u := by
      apply lt_of_not_ge
      intro h_np
      have h_lhs_np : (4 * Q_sq + S ^ 2 - 1) * m_u ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos (le_of_lt h_c_lhs_pos) h_np
      linarith
    have h_diff_eq : (4 * Q_sq + S ^ 2 - 1) * (m_d - m_u) = 2 * (S ^ 2 - 1) * m_d := by
      linear_combination -h_lin
    have h_diff_rhs_pos : 0 < 2 * (S ^ 2 - 1) * m_d :=
      mul_pos (by linarith) h_md_pos
    have h_mu_lt_md : m_u < m_d := by
      apply lt_of_not_ge
      intro h_ge
      have h_np : (4 * Q_sq + S ^ 2 - 1) * (m_d - m_u) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos (le_of_lt h_c_lhs_pos) (by linarith)
      linarith
    have h_md_lt_ms : m_d < m_s := by
      have h_sum_pos : 0 ≤ m_u + m_d := by linarith
      have h_ge_2sum : 2 * (m_u + m_d) ≤ S * (m_u + m_d) := by
        have h_sub_nn : 0 ≤ (S - 2) * (m_u + m_d) :=
          mul_nonneg (by linarith) h_sum_pos
        linarith
      linarith
    exact ⟨h_mu_pos, h_mu_lt_md, h_md_lt_ms, ne_of_gt h_mu_pos⟩

end ChiralQuarkMassEllipse

/-! ## §3. `(R × R)` Complex Nearest-Neighbor Skew-Cayley `SU(3)` Unitarity, `θ̄_tree = 0`, and `V_{ub}` -/

section ComplexSkewCayleyCkm

/-- Dedicated `(R × R)` complex pair over `[CommRing R]` (`0` `ℂ` imports, Stage `T2`). -/
@[ext]
structure Cpx (R : Type*) where
  re : R
  im : R
  deriving DecidableEq

namespace Cpx

def zero {R : Type*} [CommRing R] : Cpx R := ⟨0, 0⟩
def one {R : Type*} [CommRing R] : Cpx R := ⟨1, 0⟩
def ofReal {R : Type*} [CommRing R] (x : R) : Cpx R := ⟨x, 0⟩
def conj {R : Type*} [CommRing R] (z : Cpx R) : Cpx R := ⟨z.re, -z.im⟩
def normSq {R : Type*} [CommRing R] (z : Cpx R) : R := z.re ^ 2 + z.im ^ 2
def add {R : Type*} [CommRing R] (z w : Cpx R) : Cpx R := ⟨z.re + w.re, z.im + w.im⟩
def sub {R : Type*} [CommRing R] (z w : Cpx R) : Cpx R := ⟨z.re - w.re, z.im - w.im⟩
def neg {R : Type*} [CommRing R] (z : Cpx R) : Cpx R := ⟨-z.re, -z.im⟩
def mul {R : Type*} [CommRing R] (z w : Cpx R) : Cpx R :=
  ⟨z.re * w.re - z.im * w.im, z.re * w.im + z.im * w.re⟩
def scaleR {R : Type*} [CommRing R] (c : R) (z : Cpx R) : Cpx R := ⟨c * z.re, c * z.im⟩

@[simp] lemma re_zero {R : Type*} [CommRing R] : (zero : Cpx R).re = 0 := rfl
@[simp] lemma im_zero {R : Type*} [CommRing R] : (zero : Cpx R).im = 0 := rfl
@[simp] lemma re_one {R : Type*} [CommRing R] : (one : Cpx R).re = 1 := rfl
@[simp] lemma im_one {R : Type*} [CommRing R] : (one : Cpx R).im = 0 := rfl
@[simp] lemma re_ofReal {R : Type*} [CommRing R] (x : R) : (ofReal x).re = x := rfl
@[simp] lemma im_ofReal {R : Type*} [CommRing R] (x : R) : (ofReal x).im = 0 := rfl
@[simp] lemma re_conj {R : Type*} [CommRing R] (z : Cpx R) : (conj z).re = z.re := rfl
@[simp] lemma im_conj {R : Type*} [CommRing R] (z : Cpx R) : (conj z).im = -z.im := rfl
@[simp] lemma re_add {R : Type*} [CommRing R] (z w : Cpx R) : (add z w).re = z.re + w.re := rfl
@[simp] lemma im_add {R : Type*} [CommRing R] (z w : Cpx R) : (add z w).im = z.im + w.im := rfl
@[simp] lemma re_sub {R : Type*} [CommRing R] (z w : Cpx R) : (sub z w).re = z.re - w.re := rfl
@[simp] lemma im_sub {R : Type*} [CommRing R] (z w : Cpx R) : (sub z w).im = z.im - w.im := rfl
@[simp] lemma re_neg {R : Type*} [CommRing R] (z : Cpx R) : (neg z).re = -z.re := rfl
@[simp] lemma im_neg {R : Type*} [CommRing R] (z : Cpx R) : (neg z).im = -z.im := rfl
@[simp] lemma re_mul {R : Type*} [CommRing R] (z w : Cpx R) :
    (mul z w).re = z.re * w.re - z.im * w.im := rfl
@[simp] lemma im_mul {R : Type*} [CommRing R] (z w : Cpx R) :
    (mul z w).im = z.re * w.im + z.im * w.re := rfl
@[simp] lemma re_scaleR {R : Type*} [CommRing R] (c : R) (z : Cpx R) :
    (scaleR c z).re = c * z.re := rfl
@[simp] lemma im_scaleR {R : Type*} [CommRing R] (c : R) (z : Cpx R) :
    (scaleR c z).im = c * z.im := rfl

end Cpx

/-- Dedicated `3 × 3` complex-triple operator over `Cpx R` (`0` `Matrix`, Stage `T2`). -/
@[ext]
structure Mat3C (R : Type*) where
  a00 : Cpx R
  a01 : Cpx R
  a02 : Cpx R
  a10 : Cpx R
  a11 : Cpx R
  a12 : Cpx R
  a20 : Cpx R
  a21 : Cpx R
  a22 : Cpx R
  deriving DecidableEq

namespace Mat3C

def id3 {R : Type*} [CommRing R] : Mat3C R :=
  ⟨Cpx.one, Cpx.zero, Cpx.zero,
   Cpx.zero, Cpx.one, Cpx.zero,
   Cpx.zero, Cpx.zero, Cpx.one⟩

def scaleR {R : Type*} [CommRing R] (c : R) (M : Mat3C R) : Mat3C R :=
  ⟨Cpx.scaleR c M.a00, Cpx.scaleR c M.a01, Cpx.scaleR c M.a02,
   Cpx.scaleR c M.a10, Cpx.scaleR c M.a11, Cpx.scaleR c M.a12,
   Cpx.scaleR c M.a20, Cpx.scaleR c M.a21, Cpx.scaleR c M.a22⟩

def dagger {R : Type*} [CommRing R] (M : Mat3C R) : Mat3C R :=
  ⟨Cpx.conj M.a00, Cpx.conj M.a10, Cpx.conj M.a20,
   Cpx.conj M.a01, Cpx.conj M.a11, Cpx.conj M.a21,
   Cpx.conj M.a02, Cpx.conj M.a12, Cpx.conj M.a22⟩

def mul {R : Type*} [CommRing R] (M N : Mat3C R) : Mat3C R :=
  ⟨Cpx.add (Cpx.add (Cpx.mul M.a00 N.a00) (Cpx.mul M.a01 N.a10)) (Cpx.mul M.a02 N.a20),
   Cpx.add (Cpx.add (Cpx.mul M.a00 N.a01) (Cpx.mul M.a01 N.a11)) (Cpx.mul M.a02 N.a21),
   Cpx.add (Cpx.add (Cpx.mul M.a00 N.a02) (Cpx.mul M.a01 N.a12)) (Cpx.mul M.a02 N.a22),
   Cpx.add (Cpx.add (Cpx.mul M.a10 N.a00) (Cpx.mul M.a11 N.a10)) (Cpx.mul M.a12 N.a20),
   Cpx.add (Cpx.add (Cpx.mul M.a10 N.a01) (Cpx.mul M.a11 N.a11)) (Cpx.mul M.a12 N.a21),
   Cpx.add (Cpx.add (Cpx.mul M.a10 N.a02) (Cpx.mul M.a11 N.a12)) (Cpx.mul M.a12 N.a22),
   Cpx.add (Cpx.add (Cpx.mul M.a20 N.a00) (Cpx.mul M.a21 N.a10)) (Cpx.mul M.a22 N.a20),
   Cpx.add (Cpx.add (Cpx.mul M.a20 N.a01) (Cpx.mul M.a21 N.a11)) (Cpx.mul M.a22 N.a21),
   Cpx.add (Cpx.add (Cpx.mul M.a20 N.a02) (Cpx.mul M.a21 N.a12)) (Cpx.mul M.a22 N.a22)⟩

def det {R : Type*} [CommRing R] (M : Mat3C R) : Cpx R :=
  Cpx.add
    (Cpx.sub
      (Cpx.mul M.a00 (Cpx.sub (Cpx.mul M.a11 M.a22) (Cpx.mul M.a12 M.a21)))
      (Cpx.mul M.a01 (Cpx.sub (Cpx.mul M.a10 M.a22) (Cpx.mul M.a12 M.a20))))
    (Cpx.mul M.a02 (Cpx.sub (Cpx.mul M.a10 M.a21) (Cpx.mul M.a11 M.a20)))

lemma mul_assoc {R : Type*} [CommRing R] (A B C : Mat3C R) :
    mul (mul A B) C = mul A (mul B C) := by
  ext <;> simp [mul] <;> ring

lemma dagger_mul {R : Type*} [CommRing R] (A B : Mat3C R) :
    dagger (mul A B) = mul (dagger B) (dagger A) := by
  ext <;> simp [dagger, mul] <;> ring

lemma dagger_dagger {R : Type*} [CommRing R] (A : Mat3C R) :
    dagger (dagger A) = A := by
  ext <;> simp [dagger]

lemma scaleR_mul_left {R : Type*} [CommRing R] (c : R) (A B : Mat3C R) :
    mul (scaleR c A) B = scaleR c (mul A B) := by
  ext <;> simp [scaleR, mul] <;> ring

lemma scaleR_mul_right {R : Type*} [CommRing R] (c : R) (A B : Mat3C R) :
    mul A (scaleR c B) = scaleR c (mul A B) := by
  ext <;> simp [scaleR, mul] <;> ring

lemma scaleR_scaleR {R : Type*} [CommRing R] (c d : R) (A : Mat3C R) :
    scaleR c (scaleR d A) = scaleR (c * d) A := by
  ext <;> simp [scaleR] <;> ring

lemma id3_mul {R : Type*} [CommRing R] (A : Mat3C R) :
    mul id3 A = A := by
  ext <;> simp [id3, mul]

lemma det_dagger {R : Type*} [CommRing R] (A : Mat3C R) :
    det (dagger A) = Cpx.conj (det A) := by
  ext <;> simp [det, dagger] <;> ring

lemma det_mul {R : Type*} [CommRing R] (A B : Mat3C R) :
    det (mul A B) = Cpx.mul (det A) (det B) := by
  ext <;> simp [det, mul] <;> ring

end Mat3C

/-- Real positive skew-Cayley denominator `D(z₁₂, z₂₃) = 1 + |z₁₂|² + |z₂₃|²`. -/
def skewCayleyDenom {R : Type*} [CommRing R] (z12 z23 : Cpx R) : R :=
  1 + Cpx.normSq z12 + Cpx.normSq z23

/-- Cleared nearest-neighbor (`z₁₃ = 0`) skew-Cayley numerator
`N(z₁₂, z₂₃) = D I₃ + 2 A + 2 A²` satisfying `(I₃ - A) N = D(I₃ + A)`. -/
def skewCayleyNumer {R : Type*} [CommRing R] (z12 z23 : Cpx R) : Mat3C R :=
  let n12 := Cpx.normSq z12
  let n23 := Cpx.normSq z23
  ⟨Cpx.ofReal (1 - n12 + n23),
   Cpx.scaleR 2 z12,
   Cpx.scaleR 2 (Cpx.mul z12 z23),
   Cpx.scaleR (-2) (Cpx.conj z12),
   Cpx.ofReal (1 - n12 - n23),
   Cpx.scaleR 2 z23,
   Cpx.scaleR 2 (Cpx.mul (Cpx.conj z12) (Cpx.conj z23)),
   Cpx.scaleR (-2) (Cpx.conj z23),
   Cpx.ofReal (1 + n12 - n23)⟩

/-- Single-sector cleared skew-Cayley `SU(3)` unitarity `N† N = D² I₃`, `N N† = D² I₃`
and exact cubic real determinant `det N = D³`. -/
theorem skewCayley_cleared_unitarity_and_cubic_det {R : Type*} [CommRing R]
    (z12 z23 : Cpx R) :
    Mat3C.mul (Mat3C.dagger (skewCayleyNumer z12 z23)) (skewCayleyNumer z12 z23) =
      Mat3C.scaleR (skewCayleyDenom z12 z23 ^ 2) Mat3C.id3 ∧
    Mat3C.mul (skewCayleyNumer z12 z23) (Mat3C.dagger (skewCayleyNumer z12 z23)) =
      Mat3C.scaleR (skewCayleyDenom z12 z23 ^ 2) Mat3C.id3 ∧
    Mat3C.det (skewCayleyNumer z12 z23) = Cpx.ofReal (skewCayleyDenom z12 z23 ^ 3) := by
  refine ⟨?_, ?_, ?_⟩
  · ext <;> simp [skewCayleyNumer, skewCayleyDenom, Cpx.normSq, Mat3C.mul, Mat3C.dagger,
      Mat3C.scaleR, Mat3C.id3] <;> ring
  · ext <;> simp [skewCayleyNumer, skewCayleyDenom, Cpx.normSq, Mat3C.mul, Mat3C.dagger,
      Mat3C.scaleR, Mat3C.id3] <;> ring
  · ext <;> simp [skewCayleyNumer, skewCayleyDenom, Cpx.normSq, Mat3C.det] <;> ring

/-- **Two-Sector Cleared CKM `SU(3)` Unitarity and Exact Strong-CP `θ̄_tree = 0` Identity:**
For arbitrary complex nearest-neighbor up- and down-sector steps `(w₁₂, w₂₃)` and `(z₁₂, z₂₃)`,
the cleared CKM operator `V_c = N_u† N_d` satisfies `V_c† V_c = (D_u² D_d²) I₃`,
`V_c V_c† = (D_u² D_d²) I₃`, `(det V_c).re = D_u³ D_d³`, and `(det V_c).im = 0`
(`det(U_u† U_d) = 1`, so `θ̄_tree = arg det(U_u† U_d) = 0` identically across all chiral ratios
`m_u / m_d` and all phases `(φ₁, φ₂)`). -/
theorem skewCayley_ckm_unitarity_and_unit_det {R : Type*} [CommRing R]
    (w12 w23 z12 z23 : Cpx R) :
    let Nu := skewCayleyNumer w12 w23
    let Nd := skewCayleyNumer z12 z23
    let Du := skewCayleyDenom w12 w23
    let Dd := skewCayleyDenom z12 z23
    let Vc := Mat3C.mul (Mat3C.dagger Nu) Nd
    Mat3C.mul (Mat3C.dagger Vc) Vc = Mat3C.scaleR (Du ^ 2 * Dd ^ 2) Mat3C.id3 ∧
    Mat3C.mul Vc (Mat3C.dagger Vc) = Mat3C.scaleR (Du ^ 2 * Dd ^ 2) Mat3C.id3 ∧
    (Mat3C.det Vc).re = Du ^ 3 * Dd ^ 3 ∧
    (Mat3C.det Vc).im = 0 := by
  intro Nu Nd Du Dd Vc
  obtain ⟨hNu_l, hNu_r, hNu_det⟩ := skewCayley_cleared_unitarity_and_cubic_det w12 w23
  obtain ⟨hNd_l, hNd_r, hNd_det⟩ := skewCayley_cleared_unitarity_and_cubic_det z12 z23
  have h1 : Mat3C.mul (Mat3C.dagger Vc) Vc = Mat3C.scaleR (Du ^ 2 * Dd ^ 2) Mat3C.id3 := by
    dsimp [Vc]
    rw [Mat3C.dagger_mul, Mat3C.dagger_dagger, Mat3C.mul_assoc, ← Mat3C.mul_assoc Nu,
      hNu_r, Mat3C.scaleR_mul_left, Mat3C.id3_mul, Mat3C.scaleR_mul_right, hNd_l,
      Mat3C.scaleR_scaleR]
  have h2 : Mat3C.mul Vc (Mat3C.dagger Vc) = Mat3C.scaleR (Du ^ 2 * Dd ^ 2) Mat3C.id3 := by
    dsimp [Vc]
    rw [Mat3C.dagger_mul, Mat3C.dagger_dagger, Mat3C.mul_assoc, ← Mat3C.mul_assoc Nd,
      hNd_r, Mat3C.scaleR_mul_left, Mat3C.id3_mul, Mat3C.scaleR_mul_right, hNu_l,
      Mat3C.scaleR_scaleR, mul_comm (Dd ^ 2) (Du ^ 2)]
  have hdet : Mat3C.det Vc = Cpx.ofReal (Du ^ 3 * Dd ^ 3) := by
    dsimp [Vc]
    rw [Mat3C.det_mul, Mat3C.det_dagger, hNu_det, hNd_det]
    ext <;> simp <;> ring
  refine ⟨h1, h2, ?_, ?_⟩
  · rw [hdet]; rfl
  · rw [hdet]; rfl

/-- **Exact Polynomial `V_{ub}` Phase Interference and Bring `ℤ₅` Pentagon Cyclotomic Reduction:**
Under `(w₁₂, w₂₃, z₁₂, z₂₃) = (i a_u, c_u(c_φ - i s_φ), a_d, c_d)`:
1. The cleared `(0, 2)` CKM entry `V_{ub,c} = (N_u† N_d)_{0,2}` has exact real and imaginary parts
   `Re V_{ub,c} = 2 a_d c_d (1 - a_u² + c_u²(c_φ² + s_φ²)) + 2 a_u c_u s_φ (1 + a_d² - c_d²)`,
   `Im V_{ub,c} = -4 a_u c_d + 2 a_u c_u c_φ (1 + a_d² - c_d²)`.
2. At orthogonal `2–3` holonomy `(c_φ, s_φ) = (0, 1)` (`φ₂ = -π/2`), `Im V_{ub,c} = -4 a_u c_d`.
3. At Bring `ℤ₅` pentagon holonomy `φ₂ = -2π/5` (`4 c₅² + 2 c₅ - 1 = 0`, `c₅² + s₅² = 1`),
   `4 s₅² = 3 + 2 c₅`, shifting `Im V_{ub,c}` by `+2 a_u c_u c₅ (1 + a_d² - c_d²)` while keeping
   `c₅² + s₅² = 1` invariant. -/
theorem skewCayley_vub_cleared_interference_and_bring_z5 {R : Type*} [CommRing R]
    (a_u c_u a_d c_d c_phi s_phi : R) :
    let w12 : Cpx R := ⟨0, a_u⟩
    let w23 : Cpx R := ⟨c_u * c_phi, -(c_u * s_phi)⟩
    let z12 : Cpx R := ⟨a_d, 0⟩
    let z23 : Cpx R := ⟨c_d, 0⟩
    let vub_c := (Mat3C.mul (Mat3C.dagger (skewCayleyNumer w12 w23))
      (skewCayleyNumer z12 z23)).a02
    vub_c.re = 2 * a_d * c_d * (1 - a_u ^ 2 + c_u ^ 2 * (c_phi ^ 2 + s_phi ^ 2))
      + 2 * a_u * c_u * s_phi * (1 + a_d ^ 2 - c_d ^ 2) ∧
    vub_c.im = -4 * a_u * c_d + 2 * a_u * c_u * c_phi * (1 + a_d ^ 2 - c_d ^ 2) ∧
    (c_phi = 0 ∧ s_phi = 1 →
      vub_c.re = 2 * a_d * c_d * (1 - a_u ^ 2 + c_u ^ 2)
        + 2 * a_u * c_u * (1 + a_d ^ 2 - c_d ^ 2) ∧
      vub_c.im = -4 * a_u * c_d) ∧
    (4 * c_phi ^ 2 + 2 * c_phi - 1 = 0 ∧ c_phi ^ 2 + s_phi ^ 2 = 1 →
      4 * s_phi ^ 2 = 3 + 2 * c_phi ∧
      vub_c.re = 2 * a_d * c_d * (1 - a_u ^ 2 + c_u ^ 2)
        + 2 * a_u * c_u * s_phi * (1 + a_d ^ 2 - c_d ^ 2)) := by
  intro w12 w23 z12 z23 vub_c
  have h_re :
      vub_c.re = 2 * a_d * c_d * (1 - a_u ^ 2 + c_u ^ 2 * (c_phi ^ 2 + s_phi ^ 2))
        + 2 * a_u * c_u * s_phi * (1 + a_d ^ 2 - c_d ^ 2) := by
    simp [vub_c, w12, w23, z12, z23, skewCayleyNumer, Cpx.normSq, Mat3C.mul, Mat3C.dagger]
    ring
  have h_im :
      vub_c.im = -4 * a_u * c_d + 2 * a_u * c_u * c_phi * (1 + a_d ^ 2 - c_d ^ 2) := by
    simp [vub_c, w12, w23, z12, z23, skewCayleyNumer, Cpx.normSq, Mat3C.mul, Mat3C.dagger]
    ring
  refine ⟨h_re, h_im, ?_, ?_⟩
  · rintro ⟨hc0, hs1⟩
    rw [h_re, h_im, hc0, hs1]
    constructor <;> ring
  · rintro ⟨h_cyc, h_unit⟩
    refine ⟨?_, ?_⟩
    · linear_combination 4 * h_unit - h_cyc
    · rw [h_re, h_unit]; ring

end ComplexSkewCayleyCkm

/-! ## §4. Consolidated Wave-7 `qou-w7a3` Master Theorem Package -/

/-- Master Stage-`T2` theorem package for `thm:weinberg-dim5-rg-and-chiral-ckm-alpha`, assembling
in exact 1-to-1 clause correspondence:
1. `SU(2)_L` gauge cancellation and top-Yukawa elimination for `15 α_κ` and `15 γ_{κ,3}`,
2. Higgs-leg (`6 y_t² + 6 y_b²`) cancellation in two-way Left–Right (`y_τ`) and Pati–Salam (`y_c`)
   seesaw running,
3. generalized and leading-order Weinberg–Dashen `Δ_EM`-cancelled extraction of `2 B m_u`,
   `2 B m_d`, and `2 B m_s`,
4. cleared quadratic and linearized (`2 m_s = S(m_u + m_d)`) Kaplan–Manohar chiral ellipse
   identities, and
5. cleared `(R × R)` nearest-neighbor skew-Cayley `SU(3)` unitarity, exact `θ̄_tree = 0`
   (`(det V_c).re = D_u³ D_d³`, `(det V_c).im = 0`), and polynomial `V_{ub}` / Bring `ℤ₅` pentagon
   holonomy interference over `[CommRing R]`. -/
theorem weinberg_dim5_rg_and_chiral_quark_ratio_package {R : Type*} [CommRing R]
    (g1_sq g2_sq g3_sq lam_H yt_sq yb_sq yc_sq ytau_sq : R)
    (B m_u m_d m_s d_em eps_em Q_sq S : R)
    (w12 w23 z12 z23 : Cpx R)
    (a_u c_u a_d c_d c_phi s_phi : R) :
    (15 * weinbergDim5Alpha g2_sq lam_H yt_sq yb_sq ytau_sq =
        cleared20TopGamma g1_sq g2_sq g3_sq yt_sq
          + 160 * g3_sq + 17 * g1_sq + 60 * lam_H + 90 * yb_sq + 30 * ytau_sq ∧
      15 * weinbergDim5Gamma3 g2_sq lam_H yt_sq yb_sq ytau_sq =
        cleared20TopGamma g1_sq g2_sq g3_sq yt_sq
          + 160 * g3_sq + 17 * g1_sq + 60 * lam_H + 90 * yb_sq - 15 * ytau_sq) ∧
    (2 * cleared4TauGamma g1_sq g2_sq yt_sq yb_sq ytau_sq
        - 4 * weinbergDim5Gamma3 g2_sq lam_H yt_sq yb_sq ytau_sq =
        24 * ytau_sq - 16 * lam_H - 6 * g2_sq - 18 * g1_sq ∧
      2 * cleared20CharmGamma g1_sq g2_sq g3_sq yt_sq yb_sq yc_sq ytau_sq
        - 20 * weinbergDim5Gamma3 g2_sq lam_H yt_sq yb_sq ytau_sq =
        180 * yc_sq + 60 * ytau_sq - 320 * g3_sq - 80 * lam_H - 30 * g2_sq - 34 * g1_sq) ∧
    (let mpi0_sq := B * (m_u + m_d)
     let mpip_sq := B * (m_u + m_d) + d_em
     let mkp_sq := B * (m_u + m_s) + eps_em * d_em
     let mk0_sq := B * (m_d + m_s)
     mkp_sq - mk0_sq + (1 + eps_em) * mpi0_sq - eps_em * mpip_sq = 2 * B * m_u ∧
     mk0_sq - mkp_sq + (1 - eps_em) * mpi0_sq + eps_em * mpip_sq = 2 * B * m_d ∧
     mk0_sq + mkp_sq + (eps_em - 1) * mpi0_sq - eps_em * mpip_sq = 2 * B * m_s) ∧
    ((4 * Q_sq * (m_d ^ 2 - m_u ^ 2) - (4 * m_s ^ 2 - (m_u + m_d) ^ 2) =
        -((4 * Q_sq - 1) * m_u ^ 2 - 2 * m_u * m_d
          + (4 * m_s ^ 2 - (4 * Q_sq + 1) * m_d ^ 2))) ∧
      (2 * m_s = S * (m_u + m_d) →
        4 * Q_sq * (m_d ^ 2 - m_u ^ 2) - (4 * m_s ^ 2 - (m_u + m_d) ^ 2) =
          (m_u + m_d) * ((4 * Q_sq - S ^ 2 + 1) * m_d - (4 * Q_sq + S ^ 2 - 1) * m_u))) ∧
    ((let Nu := skewCayleyNumer w12 w23
      let Nd := skewCayleyNumer z12 z23
      let Du := skewCayleyDenom w12 w23
      let Dd := skewCayleyDenom z12 z23
      let Vc := Mat3C.mul (Mat3C.dagger Nu) Nd
      Mat3C.mul (Mat3C.dagger Vc) Vc = Mat3C.scaleR (Du ^ 2 * Dd ^ 2) Mat3C.id3 ∧
      Mat3C.mul Vc (Mat3C.dagger Vc) = Mat3C.scaleR (Du ^ 2 * Dd ^ 2) Mat3C.id3 ∧
      (Mat3C.det Vc).re = Du ^ 3 * Dd ^ 3 ∧
      (Mat3C.det Vc).im = 0) ∧
     (let vub_c := (Mat3C.mul (Mat3C.dagger (skewCayleyNumer ⟨0, a_u⟩ ⟨c_u * c_phi, -(c_u * s_phi)⟩))
        (skewCayleyNumer ⟨a_d, 0⟩ ⟨c_d, 0⟩)).a02
      vub_c.re = 2 * a_d * c_d * (1 - a_u ^ 2 + c_u ^ 2 * (c_phi ^ 2 + s_phi ^ 2))
        + 2 * a_u * c_u * s_phi * (1 + a_d ^ 2 - c_d ^ 2) ∧
      vub_c.im = -4 * a_u * c_d + 2 * a_u * c_u * c_phi * (1 + a_d ^ 2 - c_d ^ 2))) := by
  have h1 :=
    weinberg_dim5_top_yukawa_su2_cancellation g1_sq g2_sq g3_sq lam_H yt_sq yb_sq ytau_sq
  have h2 :=
    weinberg_dim5_two_way_higgs_leg_cancellation g1_sq g2_sq g3_sq lam_H yt_sq yb_sq yc_sq ytau_sq
  obtain ⟨_, h3u, h3d, h3s, _⟩ :=
    weinberg_dashen_chiral_quark_extraction B m_u m_d m_s d_em eps_em
      (B * (m_u + m_d)) (B * (m_u + m_d) + d_em)
      (B * (m_u + m_s) + eps_em * d_em) (B * (m_d + m_s)) rfl rfl rfl rfl
  have h4 :=
    kaplan_manohar_ellipse_quadratic_and_linear_factorizations Q_sq S m_u m_d m_s
  have h5a := skewCayley_ckm_unitarity_and_unit_det w12 w23 z12 z23
  obtain ⟨h5re, h5im, _, _⟩ :=
    skewCayley_vub_cleared_interference_and_bring_z5 a_u c_u a_d c_d c_phi s_phi
  exact ⟨h1, h2, ⟨h3u, h3d, h3s⟩, h4, h5a, h5re, h5im⟩

/-- **The full statement of `thm:weinberg-dim5-rg-and-chiral-ckm-alpha`.** The ring package
`weinberg_dim5_rg_and_chiral_quark_ratio_package` together with the clauses it leaves out: the
`ε_EM = 1` reductions of item 3 (including `M_{K^+}² − M_{π^+}² = B(m_s − m_d)`), the `(0, 1)` and
Bring `ℤ₅` specialisations of item 5, and, over every strict ordered commutative ring, the
positivity of item 1 and the strict `m_u ≠ 0`, `0 < m_u < m_d < m_s` chain of item 4. -/
theorem weinberg_dim5_rg_and_chiral_quark_ratio_statement {R : Type u} [CommRing R]
    (g1_sq g2_sq g3_sq lam_H yt_sq yb_sq yc_sq ytau_sq : R)
    (B m_u m_d m_s d_em eps_em Q_sq S : R)
    (w12 w23 z12 z23 : Cpx R)
    (a_u c_u a_d c_d c_phi s_phi : R) :
    -- items 1–5 over the commutative ring (the package)
    ((15 * weinbergDim5Alpha g2_sq lam_H yt_sq yb_sq ytau_sq =
        cleared20TopGamma g1_sq g2_sq g3_sq yt_sq
          + 160 * g3_sq + 17 * g1_sq + 60 * lam_H + 90 * yb_sq + 30 * ytau_sq ∧
      15 * weinbergDim5Gamma3 g2_sq lam_H yt_sq yb_sq ytau_sq =
        cleared20TopGamma g1_sq g2_sq g3_sq yt_sq
          + 160 * g3_sq + 17 * g1_sq + 60 * lam_H + 90 * yb_sq - 15 * ytau_sq) ∧
    (2 * cleared4TauGamma g1_sq g2_sq yt_sq yb_sq ytau_sq
        - 4 * weinbergDim5Gamma3 g2_sq lam_H yt_sq yb_sq ytau_sq =
        24 * ytau_sq - 16 * lam_H - 6 * g2_sq - 18 * g1_sq ∧
      2 * cleared20CharmGamma g1_sq g2_sq g3_sq yt_sq yb_sq yc_sq ytau_sq
        - 20 * weinbergDim5Gamma3 g2_sq lam_H yt_sq yb_sq ytau_sq =
        180 * yc_sq + 60 * ytau_sq - 320 * g3_sq - 80 * lam_H - 30 * g2_sq - 34 * g1_sq) ∧
    (let mpi0_sq := B * (m_u + m_d)
     let mpip_sq := B * (m_u + m_d) + d_em
     let mkp_sq := B * (m_u + m_s) + eps_em * d_em
     let mk0_sq := B * (m_d + m_s)
     mkp_sq - mk0_sq + (1 + eps_em) * mpi0_sq - eps_em * mpip_sq = 2 * B * m_u ∧
     mk0_sq - mkp_sq + (1 - eps_em) * mpi0_sq + eps_em * mpip_sq = 2 * B * m_d ∧
     mk0_sq + mkp_sq + (eps_em - 1) * mpi0_sq - eps_em * mpip_sq = 2 * B * m_s) ∧
    ((4 * Q_sq * (m_d ^ 2 - m_u ^ 2) - (4 * m_s ^ 2 - (m_u + m_d) ^ 2) =
        -((4 * Q_sq - 1) * m_u ^ 2 - 2 * m_u * m_d
          + (4 * m_s ^ 2 - (4 * Q_sq + 1) * m_d ^ 2))) ∧
      (2 * m_s = S * (m_u + m_d) →
        4 * Q_sq * (m_d ^ 2 - m_u ^ 2) - (4 * m_s ^ 2 - (m_u + m_d) ^ 2) =
          (m_u + m_d) * ((4 * Q_sq - S ^ 2 + 1) * m_d - (4 * Q_sq + S ^ 2 - 1) * m_u))) ∧
    ((let Nu := skewCayleyNumer w12 w23
      let Nd := skewCayleyNumer z12 z23
      let Du := skewCayleyDenom w12 w23
      let Dd := skewCayleyDenom z12 z23
      let Vc := Mat3C.mul (Mat3C.dagger Nu) Nd
      Mat3C.mul (Mat3C.dagger Vc) Vc = Mat3C.scaleR (Du ^ 2 * Dd ^ 2) Mat3C.id3 ∧
      Mat3C.mul Vc (Mat3C.dagger Vc) = Mat3C.scaleR (Du ^ 2 * Dd ^ 2) Mat3C.id3 ∧
      (Mat3C.det Vc).re = Du ^ 3 * Dd ^ 3 ∧
      (Mat3C.det Vc).im = 0) ∧
     (let vub_c := (Mat3C.mul (Mat3C.dagger (skewCayleyNumer ⟨0, a_u⟩ ⟨c_u * c_phi, -(c_u * s_phi)⟩))
        (skewCayleyNumer ⟨a_d, 0⟩ ⟨c_d, 0⟩)).a02
      vub_c.re = 2 * a_d * c_d * (1 - a_u ^ 2 + c_u ^ 2 * (c_phi ^ 2 + s_phi ^ 2))
        + 2 * a_u * c_u * s_phi * (1 + a_d ^ 2 - c_d ^ 2) ∧
      vub_c.im = -4 * a_u * c_d + 2 * a_u * c_u * c_phi * (1 + a_d ^ 2 - c_d ^ 2)))) ∧
    -- item 3 at ε_EM = 1
    (eps_em = 1 →
      let mpi0_sq := B * (m_u + m_d)
      let mpip_sq := B * (m_u + m_d) + d_em
      let mkp_sq := B * (m_u + m_s) + eps_em * d_em
      let mk0_sq := B * (m_d + m_s)
      mkp_sq - mk0_sq + 2 * mpi0_sq - mpip_sq = 2 * B * m_u ∧
      mk0_sq - mkp_sq + mpip_sq = 2 * B * m_d ∧
      mk0_sq + mkp_sq - mpip_sq = 2 * B * m_s ∧
      mkp_sq - mpip_sq = B * (m_s - m_d)) ∧
    -- item 5 at (c_φ, s_φ) = (0, 1) and on the Bring ℤ₅ pentagon
    (let vub_c := (Mat3C.mul (Mat3C.dagger (skewCayleyNumer ⟨0, a_u⟩ ⟨c_u * c_phi, -(c_u * s_phi)⟩))
        (skewCayleyNumer ⟨a_d, 0⟩ ⟨c_d, 0⟩)).a02
     (c_phi = 0 ∧ s_phi = 1 →
        vub_c.re = 2 * a_d * c_d * (1 - a_u ^ 2 + c_u ^ 2)
          + 2 * a_u * c_u * (1 + a_d ^ 2 - c_d ^ 2) ∧
        vub_c.im = -4 * a_u * c_d) ∧
     (4 * c_phi ^ 2 + 2 * c_phi - 1 = 0 ∧ c_phi ^ 2 + s_phi ^ 2 = 1 →
        4 * s_phi ^ 2 = 3 + 2 * c_phi ∧
        vub_c.re = 2 * a_d * c_d * (1 - a_u ^ 2 + c_u ^ 2)
          + 2 * a_u * c_u * s_phi * (1 + a_d ^ 2 - c_d ^ 2))) ∧
    -- items 1 and 4 over every strict ordered commutative ring
    (∀ (K : Type u) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
        (g2_sq lam_H yt_sq yb_sq ytau_sq : K),
      (3 * g2_sq < 4 * lam_H + 6 * yt_sq → 0 ≤ yb_sq → 0 ≤ ytau_sq →
        0 < weinbergDim5Alpha g2_sq lam_H yt_sq yb_sq ytau_sq) ∧
      (3 * g2_sq + ytau_sq < 4 * lam_H + 6 * yt_sq → 0 ≤ yb_sq →
        0 < weinbergDim5Gamma3 g2_sq lam_H yt_sq yb_sq ytau_sq)) ∧
    (∀ (K : Type u) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
        (Q_sq S m_u m_d m_s : K),
      ((4 * Q_sq * (m_d ^ 2 - m_u ^ 2) = 4 * m_s ^ 2 - (m_u + m_d) ^ 2 →
        0 ≤ m_u → 0 < m_d → 0 < Q_sq → m_u + m_d < 2 * m_s →
        4 * m_s ^ 2 < (4 * Q_sq + 1) * m_d ^ 2 →
        m_u ≠ 0 ∧ 0 < m_u ∧ m_u < m_d)) ∧
      (((4 * Q_sq + S ^ 2 - 1) * m_u = (4 * Q_sq - S ^ 2 + 1) * m_d →
        2 * m_s = S * (m_u + m_d) →
        0 < m_d → 1 < S ^ 2 → S ^ 2 < 4 * Q_sq + 1 → 2 ≤ S →
        0 < m_u ∧ m_u < m_d ∧ m_d < m_s ∧ m_u ≠ 0))) := by
  refine ⟨weinberg_dim5_rg_and_chiral_quark_ratio_package g1_sq g2_sq g3_sq lam_H yt_sq yb_sq
      yc_sq ytau_sq B m_u m_d m_s d_em eps_em Q_sq S w12 w23 z12 z23 a_u c_u a_d c_d c_phi s_phi,
    fun he => (weinberg_dashen_chiral_quark_extraction B m_u m_d m_s d_em eps_em
      (B * (m_u + m_d)) (B * (m_u + m_d) + d_em)
      (B * (m_u + m_s) + eps_em * d_em) (B * (m_d + m_s)) rfl rfl rfl rfl).2.2.2.2 he,
    (skewCayley_vub_cleared_interference_and_bring_z5 a_u c_u a_d c_d c_phi s_phi).2.2,
    fun K _ _ _ g2 lam yt yb yta => weinberg_dim5_alpha_and_gamma3_pos g2 lam yt yb yta,
    fun K _ _ _ Q S' mu md ms => kaplan_manohar_ellipse_excludes_mu_zero_and_forces_strict_chain
      Q S' mu md ms⟩

/-! ## §5. Statement theorems of the split blocks -/

/-- **Items 1–2 of `thm:weinberg-dim5-rg-and-chiral-ckm-alpha`.** Over a commutative ring, the
cleared coefficient identities `15 α_κ`, `15 γ_{κ,3}` and the two Higgs-leg cancellations; over
every strict ordered commutative ring, positivity of `α_κ` and `γ_{κ,3}`. -/
theorem weinberg_dim5_coefficient_identities_statement {R : Type u} [CommRing R]
    (g1_sq g2_sq g3_sq lam_H yt_sq yb_sq yc_sq ytau_sq : R) :
    (15 * weinbergDim5Alpha g2_sq lam_H yt_sq yb_sq ytau_sq =
        cleared20TopGamma g1_sq g2_sq g3_sq yt_sq
          + 160 * g3_sq + 17 * g1_sq + 60 * lam_H + 90 * yb_sq + 30 * ytau_sq ∧
      15 * weinbergDim5Gamma3 g2_sq lam_H yt_sq yb_sq ytau_sq =
        cleared20TopGamma g1_sq g2_sq g3_sq yt_sq
          + 160 * g3_sq + 17 * g1_sq + 60 * lam_H + 90 * yb_sq - 15 * ytau_sq) ∧
    (2 * cleared4TauGamma g1_sq g2_sq yt_sq yb_sq ytau_sq
        - 4 * weinbergDim5Gamma3 g2_sq lam_H yt_sq yb_sq ytau_sq =
        24 * ytau_sq - 16 * lam_H - 6 * g2_sq - 18 * g1_sq ∧
      2 * cleared20CharmGamma g1_sq g2_sq g3_sq yt_sq yb_sq yc_sq ytau_sq
        - 20 * weinbergDim5Gamma3 g2_sq lam_H yt_sq yb_sq ytau_sq =
        180 * yc_sq + 60 * ytau_sq - 320 * g3_sq - 80 * lam_H - 30 * g2_sq - 34 * g1_sq) ∧
    (∀ (K : Type u) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
        (g2_sq lam_H yt_sq yb_sq ytau_sq : K),
      (3 * g2_sq < 4 * lam_H + 6 * yt_sq → 0 ≤ yb_sq → 0 ≤ ytau_sq →
        0 < weinbergDim5Alpha g2_sq lam_H yt_sq yb_sq ytau_sq) ∧
      (3 * g2_sq + ytau_sq < 4 * lam_H + 6 * yt_sq → 0 ≤ yb_sq →
        0 < weinbergDim5Gamma3 g2_sq lam_H yt_sq yb_sq ytau_sq)) :=
  ⟨weinberg_dim5_top_yukawa_su2_cancellation g1_sq g2_sq g3_sq lam_H yt_sq yb_sq ytau_sq,
    weinberg_dim5_two_way_higgs_leg_cancellation g1_sq g2_sq g3_sq lam_H yt_sq yb_sq yc_sq ytau_sq,
    fun _ _ _ _ g2 lam yt yb yta => weinberg_dim5_alpha_and_gamma3_pos g2 lam yt yb yta⟩

/-- **`prop:kaplan-manohar-ellipse-chain`.** Over a commutative ring, the cleared quadratic and
linearised factorisations of the Kaplan–Manohar ellipse; over every strict ordered commutative
ring, exclusion of `m_u = 0` and the strict chain `0 < m_u < m_d < m_s`. -/
theorem kaplan_manohar_ellipse_statement {R : Type u} [CommRing R] (Q_sq S m_u m_d m_s : R) :
    ((4 * Q_sq * (m_d ^ 2 - m_u ^ 2) - (4 * m_s ^ 2 - (m_u + m_d) ^ 2) =
        -((4 * Q_sq - 1) * m_u ^ 2 - 2 * m_u * m_d
          + (4 * m_s ^ 2 - (4 * Q_sq + 1) * m_d ^ 2))) ∧
      (2 * m_s = S * (m_u + m_d) →
        4 * Q_sq * (m_d ^ 2 - m_u ^ 2) - (4 * m_s ^ 2 - (m_u + m_d) ^ 2) =
          (m_u + m_d) * ((4 * Q_sq - S ^ 2 + 1) * m_d - (4 * Q_sq + S ^ 2 - 1) * m_u))) ∧
    (∀ (K : Type u) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
        (Q_sq S m_u m_d m_s : K),
      ((4 * Q_sq * (m_d ^ 2 - m_u ^ 2) = 4 * m_s ^ 2 - (m_u + m_d) ^ 2 →
        0 ≤ m_u → 0 < m_d → 0 < Q_sq → m_u + m_d < 2 * m_s →
        4 * m_s ^ 2 < (4 * Q_sq + 1) * m_d ^ 2 →
        m_u ≠ 0 ∧ 0 < m_u ∧ m_u < m_d)) ∧
      (((4 * Q_sq + S ^ 2 - 1) * m_u = (4 * Q_sq - S ^ 2 + 1) * m_d →
        2 * m_s = S * (m_u + m_d) →
        0 < m_d → 1 < S ^ 2 → S ^ 2 < 4 * Q_sq + 1 → 2 ≤ S →
        0 < m_u ∧ m_u < m_d ∧ m_d < m_s ∧ m_u ≠ 0))) :=
  ⟨kaplan_manohar_ellipse_quadratic_and_linear_factorizations Q_sq S m_u m_d m_s,
    fun _ _ _ _ Q S' mu md ms =>
      kaplan_manohar_ellipse_excludes_mu_zero_and_forces_strict_chain Q S' mu md ms⟩

/-- **`prop:skew-cayley-ckm-cleared-unitarity`.** Cleared two-sector unitarity and real cubic
determinant of `V_c = N_u† N_d` for arbitrary nearest-neighbour steps over `R × R`, and the real
and imaginary parts of its `(0, 2)` entry at the given specialisation, with the `(0, 1)` and
`4 c² + 2 c − 1 = 0` reductions. -/
theorem skewCayley_ckm_cleared_statement {R : Type*} [CommRing R]
    (w12 w23 z12 z23 : Cpx R) (a_u c_u a_d c_d c_phi s_phi : R) :
    (let Nu := skewCayleyNumer w12 w23
     let Nd := skewCayleyNumer z12 z23
     let Du := skewCayleyDenom w12 w23
     let Dd := skewCayleyDenom z12 z23
     let Vc := Mat3C.mul (Mat3C.dagger Nu) Nd
     Mat3C.mul (Mat3C.dagger Vc) Vc = Mat3C.scaleR (Du ^ 2 * Dd ^ 2) Mat3C.id3 ∧
     Mat3C.mul Vc (Mat3C.dagger Vc) = Mat3C.scaleR (Du ^ 2 * Dd ^ 2) Mat3C.id3 ∧
     (Mat3C.det Vc).re = Du ^ 3 * Dd ^ 3 ∧
     (Mat3C.det Vc).im = 0) ∧
    (let w12' : Cpx R := ⟨0, a_u⟩
     let w23' : Cpx R := ⟨c_u * c_phi, -(c_u * s_phi)⟩
     let z12' : Cpx R := ⟨a_d, 0⟩
     let z23' : Cpx R := ⟨c_d, 0⟩
     let vub_c := (Mat3C.mul (Mat3C.dagger (skewCayleyNumer w12' w23'))
       (skewCayleyNumer z12' z23')).a02
     vub_c.re = 2 * a_d * c_d * (1 - a_u ^ 2 + c_u ^ 2 * (c_phi ^ 2 + s_phi ^ 2))
       + 2 * a_u * c_u * s_phi * (1 + a_d ^ 2 - c_d ^ 2) ∧
     vub_c.im = -4 * a_u * c_d + 2 * a_u * c_u * c_phi * (1 + a_d ^ 2 - c_d ^ 2) ∧
     (c_phi = 0 ∧ s_phi = 1 →
       vub_c.re = 2 * a_d * c_d * (1 - a_u ^ 2 + c_u ^ 2)
         + 2 * a_u * c_u * (1 + a_d ^ 2 - c_d ^ 2) ∧
       vub_c.im = -4 * a_u * c_d) ∧
     (4 * c_phi ^ 2 + 2 * c_phi - 1 = 0 ∧ c_phi ^ 2 + s_phi ^ 2 = 1 →
       4 * s_phi ^ 2 = 3 + 2 * c_phi ∧
       vub_c.re = 2 * a_d * c_d * (1 - a_u ^ 2 + c_u ^ 2)
         + 2 * a_u * c_u * s_phi * (1 + a_d ^ 2 - c_d ^ 2))) :=
  ⟨skewCayley_ckm_unitarity_and_unit_det w12 w23 z12 z23,
    skewCayley_vub_cleared_interference_and_bring_z5 a_u c_u a_d c_d c_phi s_phi⟩

end QOU.StandardModel.WeinbergOperatorRgAndChiralQuarkRatio
