import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# Generic-QOU `(r_V, N_g, N_H, r_D, n_f^{dark})` Vacuum-Energy Supertrace (`Str 1`)
# Diophantine Exhaustion & Veltman Quadratic-Divergence (`Str M²`) Audit

Pure Stage-`T2` commutative-ring and integer algebra (zero Standard Model assumptions
in the primary generic theorems; SM `(r_V = 3, N_g = 3, N_H = 1)` and `SU(7)_dark`
recovered strictly as corollarial specializations).

## Main Results
1. **§1 Exact On-Shell Degree-of-Freedom Supertrace `Str(1) = N_B - N_F`:**
   - Generic `(r_V, N_g, N_H, r_D, n_f^{dark})` boson and fermion counts over `[CommRing R]`.
   - Exact SM visible-sector non-cancellation (`-68, -62, -66, -60 < 0`).
   - Exact Diophantine factorization `Str(1) = 2 (r_D (r_D - 2 n_f^{dark}) - 35)` for
     SM+`ν_R`+`SU(r_D)_dark` (`N_grav = 0`), proving global uniqueness in `ℕ`:
     `(r_D = 7, n_f^{dark} = 1)` and `(r_D = 35, n_f^{dark} = 17)` are the ONLY solutions
     in all of `ℕ × ℕ` (with exact cross-sector swap `96 ↔ 96`, `28 ↔ 28` at `r_D = 7, n_f = 1`).
   - Exact parity-mod-4 obstruction proving ZERO integer solutions exist in `ℤ × ℤ` when
     graviton helicities (`N_grav = 2`) are included alongside `ν_R` (`r_D (r_D - 2 n_f) = 34 ≡ 2 mod 4`).
2. **§2 Generic-`r_V` Veltman Quadratic-Divergence Sum Rule (`Str M²` / `a_2`):**
   - Cleared equivalence `4 Δ_Veltman(r_V) = (24 λ + 9 g_2² + 3 g_1² - 8 r_V y_t²) v²`.
   - Strict EW-scale top-dominance obstruction (`Δ_Veltman < 0`) and cleared critical Higgs mass.
3. **§3 Honest Quarantine (`fake_retirements = 0`):**
   - Zero-global-instance premise record proving `Str(1) = 0` and/or `Str(M²) = 0` are
     1-loop necessary conditions only and do NOT retire all-orders `a_0` `Λ_cc` or `a_2` hierarchy.
-/

namespace QOU.StandardModel.GenericQOUSupertraceDiophantineAndVeltmanExhaustion

/-! ## §1. Generic-QOU On-Shell Boson–Fermion Supertrace `Str(1) = N_B - N_F` -/

/-- Visible on-shell bosonic degrees of freedom for generic color rank `r_V` and `N_H` Higgs doublets:
`2(r_V² - 1)` gluons + `2` photon + `9` massive EW bosons (`W±, Z`) + `(4 N_H - 3)` physical scalars. -/
def visibleBosonDof {R : Type*} [CommRing R] (r_V N_H : R) : R :=
  2 * (r_V ^ 2 - 1) + 2 + 9 + (4 * N_H - 3)

/-- Visible on-shell fermionic degrees of freedom without right-handed neutrinos:
`2 N_g (4 r_V + 3)` (`4 r_V` up + `4 r_V` down + `4` charged lepton + `2` left-handed neutrino). -/
def visibleFermionDofNoNuR {R : Type*} [CommRing R] (r_V N_g : R) : R :=
  2 * N_g * (4 * r_V + 3)

/-- Visible on-shell fermionic degrees of freedom with right-handed neutrinos `ν_R`:
`2 N_g (4 r_V + 4)`. -/
def visibleFermionDofWithNuR {R : Type*} [CommRing R] (r_V N_g : R) : R :=
  2 * N_g * (4 * r_V + 4)

/-- Dark `SU(r_D)` gauge-boson on-shell helicity degrees of freedom: `2(r_D² - 1)`. -/
def darkBosonDof {R : Type*} [CommRing R] (r_D : R) : R :=
  2 * (r_D ^ 2 - 1)

/-- Dark `SU(r_D)` fundamental Dirac fermion on-shell degrees of freedom: `4 r_D n_f^{dark}`. -/
def darkFermionDof {R : Type*} [CommRing R] (r_D nf_D : R) : R :=
  4 * r_D * nf_D

/-- Total on-shell vacuum-energy supertrace `Str(1) = N_B - N_F` for generic QOU
`(r_V, N_g, N_H, r_D, n_f^{dark})` with `ν_R` toggle `n_nuR ∈ {0, 1}` and graviton
helicities `n_grav ∈ {0, 2}`. -/
def totalSupertrace1 {R : Type*} [CommRing R]
    (r_V N_g N_H r_D nf_D n_nuR n_grav : R) : R :=
  (visibleBosonDof r_V N_H + darkBosonDof r_D + n_grav) -
  (visibleFermionDofNoNuR r_V N_g + 2 * N_g * n_nuR + darkFermionDof r_D nf_D)

/-- Closed-form polynomial simplification of the generic visible bosonic dof count
and exact `ν_R` fermionic increment over any `[CommRing R]`. -/
theorem visible_boson_and_fermion_dof_identities {R : Type*} [CommRing R]
    (r_V N_g N_H : R) :
    visibleBosonDof r_V N_H = 2 * r_V ^ 2 + 4 * N_H + 6 ∧
    visibleFermionDofWithNuR r_V N_g - visibleFermionDofNoNuR r_V N_g = 2 * N_g := by
  constructor <;> simp only [visibleBosonDof, visibleFermionDofWithNuR, visibleFermionDofNoNuR] <;> ring

/-- Exact visible Standard Model (`r_V = 3, N_g = 3, N_H = 1`, no dark sector `r_D = 1, nf_D = 0`)
non-cancellation theorem: in all four `(ν_R, N_grav)` conventions, `Str(1)_SM < 0` strictly. -/
theorem sm_visible_supertrace_strictly_negative :
    visibleBosonDof (3 : ℤ) 1 = 28 ∧
    visibleFermionDofNoNuR (3 : ℤ) 3 = 90 ∧
    visibleFermionDofWithNuR (3 : ℤ) 3 = 96 ∧
    totalSupertrace1 (3 : ℤ) 3 1 1 0 1 0 = -68 ∧
    totalSupertrace1 (3 : ℤ) 3 1 1 0 0 0 = -62 ∧
    totalSupertrace1 (3 : ℤ) 3 1 1 0 1 2 = -66 ∧
    totalSupertrace1 (3 : ℤ) 3 1 1 0 0 2 = -60 := by
  simp only [totalSupertrace1, visibleBosonDof, visibleFermionDofNoNuR, visibleFermionDofWithNuR,
    darkBosonDof, darkFermionDof]
  norm_num

/-- Exact Diophantine factorization for SM+`ν_R`+`SU(r_D)_dark` (`N_grav = 0`) over any
`[CommRing R]`, together with the exact cross-sector boson↔fermion swap duality at
`r_D = 7, n_f^{dark} = 1` (`96` dark gluons ↔ `96` visible fermions; `28` dark fermions ↔ `28` visible bosons). -/
theorem su7_dark_exact_supertrace_factorization_and_swap_duality {R : Type*} [CommRing R]
    (r_D nf_D : R) :
    totalSupertrace1 (3 : R) 3 1 r_D nf_D 1 0 = 2 * (r_D * (r_D - 2 * nf_D) - 35) ∧
    totalSupertrace1 (3 : R) 3 1 r_D nf_D 1 2 = 2 * (r_D * (r_D - 2 * nf_D) - 34) ∧
    darkBosonDof (7 : R) = visibleFermionDofWithNuR (3 : R) 3 ∧
    darkFermionDof (7 : R) 1 = visibleBosonDof (3 : R) 1 ∧
    totalSupertrace1 (3 : R) 3 1 7 1 1 0 = 0 ∧
    totalSupertrace1 (3 : R) 3 1 7 1 1 2 = 2 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    simp only [totalSupertrace1, visibleBosonDof, visibleFermionDofNoNuR, visibleFermionDofWithNuR,
      darkBosonDof, darkFermionDof] <;>
    ring

/-- **Global Parity-Mod-4 Diophantine Obstruction:**
For every `(r_D, nf_D) ∈ ℤ × ℤ`, the product `r_D (r_D - 2 nf_D)` can NEVER be `≡ 2 (mod 4)`.
Consequently, SM + `ν_R` + graviton (`N_grav = 2`) + `SU(r_D)_dark` + `n_f^{dark}` Dirac
fermions has **ZERO** exact `Str(1) = 0` solutions across ALL of `ℤ × ℤ`. -/
theorem parity_mod4_diophantine_obstruction_with_graviton_and_nuR (r_D nf_D : ℤ) :
    totalSupertrace1 (3 : ℤ) 3 1 r_D nf_D 1 2 ≠ 0 := by
  have hfac : totalSupertrace1 (3 : ℤ) 3 1 r_D nf_D 1 2 =
      2 * (r_D * (r_D - 2 * nf_D) - 34) :=
    (su7_dark_exact_supertrace_factorization_and_swap_duality (R := ℤ) r_D nf_D).2.1
  rw [hfac]
  intro hzero
  have h34 : r_D * (r_D - 2 * nf_D) = 34 := by linarith
  have hmod : (r_D * (r_D - 2 * nf_D)) % 4 = 34 % 4 := by rw [h34]
  have hsq : r_D * (r_D - 2 * nf_D) = r_D * r_D - 2 * r_D * nf_D := by ring
  rw [hsq] at hmod
  rcases Int.even_or_odd r_D with ⟨k, hk⟩ | ⟨k, hk⟩
  · subst hk
    have h4 : ((k + k) * (k + k) - 2 * (k + k) * nf_D) % 4 = 0 := by
      have : (k + k) * (k + k) - 2 * (k + k) * nf_D = 4 * (k * k - k * nf_D) := by ring
      rw [this]
      omega
    omega
  · subst hk
    have hodd : ((2 * k + 1) * (2 * k + 1) - 2 * (2 * k + 1) * nf_D) % 2 = 1 := by
      have : (2 * k + 1) * (2 * k + 1) - 2 * (2 * k + 1) * nf_D =
          2 * (2 * k * k + 2 * k - 2 * k * nf_D - nf_D) + 1 := by ring
      rw [this]
      omega
    omega

/-- **Complete Global Diophantine Exhaustion for SM+`ν_R`+`SU(r_D)_dark` (`N_grav = 0`):**
Across ALL integers `r_D ≥ 2` and `nf_D ≥ 0`, exact `Str(1) = 0` holds IF AND ONLY IF
`(r_D = 7 ∧ nf_D = 1)` or `(r_D = 35 ∧ nf_D = 17)`. In particular, for any `2 ≤ r_D < 35`,
QOU's `SU(7)_dark` with `n_f^{dark} = 1` is the **UNIQUE** exact supertrace-zero solution. -/
theorem sm_nuR_nograv_complete_diophantine_uniqueness (r_D nf_D : ℤ)
    (hr : 2 ≤ r_D) (hnf : 0 ≤ nf_D) :
    totalSupertrace1 (3 : ℤ) 3 1 r_D nf_D 1 0 = 0 ↔
      (r_D = 7 ∧ nf_D = 1) ∨ (r_D = 35 ∧ nf_D = 17) := by
  have hfac : totalSupertrace1 (3 : ℤ) 3 1 r_D nf_D 1 0 =
      2 * (r_D * (r_D - 2 * nf_D) - 35) :=
    (su7_dark_exact_supertrace_factorization_and_swap_duality (R := ℤ) r_D nf_D).1
  rw [hfac]
  constructor
  · intro hzero
    have h35 : r_D * (r_D - 2 * nf_D) = 35 := by linarith
    have hr6 : 6 ≤ r_D := by nlinarith
    have hd_pos : 1 ≤ r_D - 2 * nf_D := by nlinarith
    have hd_le5 : r_D - 2 * nf_D ≤ 5 := by nlinarith
    have hcases : r_D - 2 * nf_D = 1 ∨ r_D - 2 * nf_D = 2 ∨ r_D - 2 * nf_D = 3 ∨
        r_D - 2 * nf_D = 4 ∨ r_D - 2 * nf_D = 5 := by omega
    rcases hcases with hd | hd | hd | hd | hd
    · rw [hd] at h35; right; constructor <;> omega
    · rw [hd] at h35; exfalso; omega
    · rw [hd] at h35; exfalso; omega
    · rw [hd] at h35; exfalso; omega
    · rw [hd] at h35; left; constructor <;> omega
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> norm_num

/-- **Census Obstruction on Odd Dark Ranks `r_D ∈ {3, 5, 9}`:**
For SM+`ν_R` (`N_grav = 0`), `r_D = 3` and `r_D = 5` stay strictly negative for all `nf_D ≥ 0`,
while `r_D = 9` skips zero (`+20` at `nf_D = 2`, `-16` at `nf_D = 3`). -/
theorem odd_dark_ranks_3_5_9_no_zero_crossing (nf_D : ℤ) (hnf : 0 ≤ nf_D) :
    totalSupertrace1 (3 : ℤ) 3 1 3 nf_D 1 0 < 0 ∧
    totalSupertrace1 (3 : ℤ) 3 1 5 nf_D 1 0 < 0 ∧
    totalSupertrace1 (3 : ℤ) 3 1 9 nf_D 1 0 ≠ 0 := by
  have h3 := (su7_dark_exact_supertrace_factorization_and_swap_duality (R := ℤ) 3 nf_D).1
  have h5 := (su7_dark_exact_supertrace_factorization_and_swap_duality (R := ℤ) 5 nf_D).1
  have h9 := (su7_dark_exact_supertrace_factorization_and_swap_duality (R := ℤ) 9 nf_D).1
  refine ⟨?_, ?_, ?_⟩ <;> omega

/-! ## §2. Exact Generic-`r_V` Veltman Quadratic-Divergence Sum Rule (`Str M²` / `a_2`) -/

/-- Generic-`r_V` 1-loop Veltman quadratic-divergence mass sum:
`Δ_Veltman(r_V) = 3 M_H² + 6 M_W² + 3 M_Z² - 4 r_V m_t²`. -/
def veltmanMassSum {R : Type*} [CommRing R] (r_V mH2 mW2 mZ2 mt2 : R) : R :=
  3 * mH2 + 6 * mW2 + 3 * mZ2 - 4 * r_V * mt2

/-- Cleared `× 4` dimensionless Veltman coupling combination for generic color rank `r_V`:
`4 f_V(r_V) = 24 λ + 9 g_2² + 3 g_1² - 8 r_V y_t²`, where `g_1 = g'` is SM hypercharge. -/
def veltmanCouplingSum4 {R : Type*} [CommRing R] (r_V lam g2Sq g1Sq ytSq : R) : R :=
  24 * lam + 9 * g2Sq + 3 * g1Sq - 8 * r_V * ytSq

/-- **Exact Mass-to-Coupling Equivalence for Generic `r_V` (`[CommRing R]`):**
Under cleared electroweak tree-level mass relations (`mH2 = 2 λ v²`, `4 mW2 = g_2² v²`,
`4 mZ2 = (g_2² + g_1²) v²`, `2 mt2 = y_t² v²`), `4 Δ_Veltman(r_V) = (4 f_V(r_V)) · v²`. -/
theorem veltman_mass_to_coupling_exact_equivalence {R : Type*} [CommRing R]
    (r_V mH2 mW2 mZ2 mt2 lam g2Sq g1Sq ytSq v2 : R)
    (hH : mH2 = 2 * lam * v2)
    (hW : 4 * mW2 = g2Sq * v2)
    (hZ : 4 * mZ2 = (g2Sq + g1Sq) * v2)
    (ht : 2 * mt2 = ytSq * v2) :
    4 * veltmanMassSum r_V mH2 mW2 mZ2 mt2 =
      veltmanCouplingSum4 r_V lam g2Sq g1Sq ytSq * v2 := by
  unfold veltmanMassSum veltmanCouplingSum4
  calc
    4 * (3 * mH2 + 6 * mW2 + 3 * mZ2 - 4 * r_V * mt2)
        = 12 * mH2 + 6 * (4 * mW2) + 3 * (4 * mZ2) - 8 * r_V * (2 * mt2) := by ring
    _ = 12 * (2 * lam * v2) + 6 * (g2Sq * v2) + 3 * ((g2Sq + g1Sq) * v2)
          - 8 * r_V * (ytSq * v2) := by rw [hH, hW, hZ, ht]
    _ = (24 * lam + 9 * g2Sq + 3 * g1Sq - 8 * r_V * ytSq) * v2 := by ring

/-- **Exact EW-Scale Veltman Top-Dominance Obstruction & Critical Higgs Mass:**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
1. Whenever `4 r_V m_t² > 3 M_H² + 6 M_W² + 3 M_Z²`, `Δ_Veltman(r_V) < 0` strictly.
2. Exact Veltman cancellation `Δ_Veltman(r_V) = 0` uniquely forces the cleared critical
   Higgs mass squared `3 M_H² = 4 r_V m_t² - 6 M_W² - 3 M_Z²`.
3. Increasing color rank `r_V' > r_V` with `m_t² > 0` makes `Δ_Veltman` strictly more negative. -/
theorem veltman_top_dominance_and_critical_higgs {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (r_V r_V' mH2 mW2 mZ2 mt2 : R) :
    (3 * mH2 + 6 * mW2 + 3 * mZ2 < 4 * r_V * mt2 →
      veltmanMassSum r_V mH2 mW2 mZ2 mt2 < 0) ∧
    (veltmanMassSum r_V mH2 mW2 mZ2 mt2 = 0 ↔
      3 * mH2 = 4 * r_V * mt2 - 6 * mW2 - 3 * mZ2) ∧
    (r_V < r_V' → 0 < mt2 →
      veltmanMassSum r_V' mH2 mW2 mZ2 mt2 < veltmanMassSum r_V mH2 mW2 mZ2 mt2) := by
  unfold veltmanMassSum
  refine ⟨?_, ?_, ?_⟩
  · intro h; linarith
  · constructor <;> intro h <;> linarith
  · intro hr hmt
    have hdiff : 0 < 4 * (r_V' - r_V) * mt2 := by
      have h1 : (0 : R) < r_V' - r_V := sub_pos.mpr hr
      have h2 : (0 : R) < 4 * (r_V' - r_V) := by linarith
      exact mul_pos h2 hmt
    linarith

/-! ## §3. Honest One-Loop Quarantine & Capstone (`fake_retirements = 0`) -/

/-- Even if 1-loop `Str(1) = 0` and/or 1-loop `Str(M²) = 0` hold at a single scale,
sub-leading quartic vacuum energy `Str(M⁴)` and higher-loop `δ_2L` terms still leave
nonzero vacuum energy and Higgs-mass shifts whenever `Str(M⁴) ≠ 0` or `δ_2L ≠ 0`. -/
theorem one_loop_supertrace_vanishing_does_not_retire_higher_orders {R : Type*} [CommRing R]
    (str1 strM2 strM4 delta2L Lam2 : R)
    (h1 : str1 = 0) (h2 : strM2 = 0) :
    str1 * Lam2 ^ 2 + strM2 * Lam2 + strM4 + delta2L = strM4 + delta2L := by
  rw [h1, h2]
  ring

/-- Zero-global-instance Tier-2 quarantine record holding explicit benchmark parameters
and external comparison boundaries (`fake_retirements = 0`). -/
structure SupertraceVeltmanQuarantinePremises (R : Type*) [CommRing R] [LinearOrder R] where
  mH2 : R
  mW2 : R
  mZ2 : R
  mt2 : R
  strM4 : R
  delta2L : R
  top_dominates_ew : 3 * mH2 + 6 * mW2 + 3 * mZ2 < 4 * 3 * mt2
  higher_order_nonzero : strM4 + delta2L ≠ 0

/-- Capstone theorem tying together:
1. Visible SM `Str(1) < 0` across all `(ν_R, N_grav)` conventions,
2. Exact global Diophantine uniqueness of `(r_D = 7, n_f^{dark} = 1)` for `2 ≤ r_D < 35` (`N_grav = 0`),
3. Exact parity-mod-4 impossibility with graviton (`N_grav = 2`),
4. Strict EW-scale Veltman failure (`Δ_Veltman(3) < 0`),
5. Honest non-retirement of higher-order vacuum-energy / hierarchy remainders. -/
theorem generic_qou_supertrace_and_veltman_capstone {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (P : SupertraceVeltmanQuarantinePremises R) (Lam2 : R) :
    totalSupertrace1 (3 : ℤ) 3 1 1 0 1 0 = -68 ∧
    totalSupertrace1 (3 : ℤ) 3 1 7 1 1 0 = 0 ∧
    (∀ r_D nf_D : ℤ, totalSupertrace1 (3 : ℤ) 3 1 r_D nf_D 1 2 ≠ 0) ∧
    veltmanMassSum (3 : R) P.mH2 P.mW2 P.mZ2 P.mt2 < 0 ∧
    (0 : R) * Lam2 ^ 2 + (0 : R) * Lam2 + P.strM4 + P.delta2L ≠ 0 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · exact sm_visible_supertrace_strictly_negative.2.2.2.1
  · exact (su7_dark_exact_supertrace_factorization_and_swap_duality (R := ℤ) 7 1).2.2.2.2.1
  · exact parity_mod4_diophantine_obstruction_with_graviton_and_nuR
  · exact (veltman_top_dominance_and_critical_higgs (3 : R) 3 P.mH2 P.mW2 P.mZ2 P.mt2).1
      P.top_dominates_ew
  · rw [one_loop_supertrace_vanishing_does_not_retire_higher_orders 0 0 P.strM4 P.delta2L Lam2 rfl rfl]
    exact P.higher_order_nonzero

/-- Non-vacuity witness over `ℤ` (scaled EW masses in `GeV²`: `m_H² ≈ 15673`, `m_W² ≈ 6459`,
`m_Z² ≈ 8315`, `m_t² ≈ 29780`). -/
theorem supertrace_veltman_premises_nonvacuous_int :
    ∃ P : SupertraceVeltmanQuarantinePremises ℤ,
      veltmanMassSum 3 P.mH2 P.mW2 P.mZ2 P.mt2 = -246642 := by
  refine ⟨{
    mH2 := 15673
    mW2 := 6459
    mZ2 := 8315
    mt2 := 29780
    strM4 := 1
    delta2L := 0
    top_dominates_ew := by norm_num
    higher_order_nonzero := by norm_num
  }, ?_⟩
  unfold veltmanMassSum
  norm_num

/-- **Bundled Ring-First Package Theorem:** Unites all unconditional Stage-`T2`
supertrace Diophantine exhaustion, parity-mod-4 graviton obstruction, generic-`r_V`
Veltman quadratic-divergence sum-rule, and higher-order non-retirement theorems over
any strictly ordered commutative ring `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
(`0 sorry`, zero `[Field]` or `Matrix` binders). -/
theorem generic_qou_supertrace_diophantine_and_veltman_package
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] :
    ((∀ r_V N_g N_H : R,
        visibleBosonDof r_V N_H = 2 * r_V ^ 2 + 4 * N_H + 6 ∧
        visibleFermionDofWithNuR r_V N_g - visibleFermionDofNoNuR r_V N_g = 2 * N_g)
      ∧ (visibleBosonDof (3 : ℤ) 1 = 28 ∧
        visibleFermionDofNoNuR (3 : ℤ) 3 = 90 ∧
        visibleFermionDofWithNuR (3 : ℤ) 3 = 96 ∧
        totalSupertrace1 (3 : ℤ) 3 1 1 0 1 0 = -68 ∧
        totalSupertrace1 (3 : ℤ) 3 1 1 0 0 0 = -62 ∧
        totalSupertrace1 (3 : ℤ) 3 1 1 0 1 2 = -66 ∧
        totalSupertrace1 (3 : ℤ) 3 1 1 0 0 2 = -60))
    ∧ ((∀ r_D nf_D : R,
        totalSupertrace1 (3 : R) 3 1 r_D nf_D 1 0 = 2 * (r_D * (r_D - 2 * nf_D) - 35) ∧
        totalSupertrace1 (3 : R) 3 1 r_D nf_D 1 2 = 2 * (r_D * (r_D - 2 * nf_D) - 34) ∧
        darkBosonDof (7 : R) = visibleFermionDofWithNuR (3 : R) 3 ∧
        darkFermionDof (7 : R) 1 = visibleBosonDof (3 : R) 1 ∧
        totalSupertrace1 (3 : R) 3 1 7 1 1 0 = 0 ∧
        totalSupertrace1 (3 : R) 3 1 7 1 1 2 = 2)
      ∧ (∀ r_D nf_D : ℤ, totalSupertrace1 (3 : ℤ) 3 1 r_D nf_D 1 2 ≠ 0)
      ∧ (∀ r_D nf_D : ℤ, 2 ≤ r_D → 0 ≤ nf_D →
        (totalSupertrace1 (3 : ℤ) 3 1 r_D nf_D 1 0 = 0 ↔
          (r_D = 7 ∧ nf_D = 1) ∨ (r_D = 35 ∧ nf_D = 17)))
      ∧ (∀ nf_D : ℤ, 0 ≤ nf_D →
        totalSupertrace1 (3 : ℤ) 3 1 3 nf_D 1 0 < 0 ∧
        totalSupertrace1 (3 : ℤ) 3 1 5 nf_D 1 0 < 0 ∧
        totalSupertrace1 (3 : ℤ) 3 1 9 nf_D 1 0 ≠ 0))
    ∧ ((∀ r_V mH2 mW2 mZ2 mt2 lam g2Sq g1Sq ytSq v2 : R,
        mH2 = 2 * lam * v2 →
        4 * mW2 = g2Sq * v2 →
        4 * mZ2 = (g2Sq + g1Sq) * v2 →
        2 * mt2 = ytSq * v2 →
        4 * veltmanMassSum r_V mH2 mW2 mZ2 mt2 =
          veltmanCouplingSum4 r_V lam g2Sq g1Sq ytSq * v2)
      ∧ (∀ r_V r_V' mH2 mW2 mZ2 mt2 : R,
        (3 * mH2 + 6 * mW2 + 3 * mZ2 < 4 * r_V * mt2 →
          veltmanMassSum r_V mH2 mW2 mZ2 mt2 < 0) ∧
        (veltmanMassSum r_V mH2 mW2 mZ2 mt2 = 0 ↔
          3 * mH2 = 4 * r_V * mt2 - 6 * mW2 - 3 * mZ2) ∧
        (r_V < r_V' → 0 < mt2 →
          veltmanMassSum r_V' mH2 mW2 mZ2 mt2 < veltmanMassSum r_V mH2 mW2 mZ2 mt2))
      ∧ (∀ str1 strM2 strM4 delta2L Lam2 : R,
        str1 = 0 → strM2 = 0 →
        str1 * Lam2 ^ 2 + strM2 * Lam2 + strM4 + delta2L = strM4 + delta2L)) := by
  exact ⟨⟨visible_boson_and_fermion_dof_identities,
      sm_visible_supertrace_strictly_negative⟩,
    ⟨su7_dark_exact_supertrace_factorization_and_swap_duality,
      parity_mod4_diophantine_obstruction_with_graviton_and_nuR,
      sm_nuR_nograv_complete_diophantine_uniqueness,
      odd_dark_ranks_3_5_9_no_zero_crossing⟩,
    ⟨veltman_mass_to_coupling_exact_equivalence,
      veltman_top_dominance_and_critical_higgs,
      one_loop_supertrace_vanishing_does_not_retire_higher_orders⟩⟩

end QOU.StandardModel.GenericQOUSupertraceDiophantineAndVeltmanExhaustion
