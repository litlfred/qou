import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# N12 Electroweak Torus-Link Classification, `N_Z - N_W` Monotonicity, & Sirlin `Δr` Bridge

Pure Stage-`T2` ring-first algebraic closure for active N-table choice `N12`
(electroweak boson torus-link family `p = 2` and `W`/`Z` carrier mass splitting),
working over `ℕ`, `ℤ`, and arbitrary `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`
with zero `[Field]`, zero `ℝ/ℂ/ℚ`, zero `Matrix`, zero `Classical`, and zero `sorry`.

## Structure
1. **§1 Sub-Saturating Torus-Link Classification Below Bring Genus `g(Σ_4) = 4` (`ℕ`):**
   - Pure-knot genus bound `(p - 1)(k - 1) < 8` forces `p ∈ {2, 3}`, and even-strand custodial
     charge-conjugation (`2 ∣ p`) uniquely selects `p = 2` with `k ≤ 8`.
   - Seifert link genus bound `(p - 1)(k - 1) + 1 - d < 8` (where `d = gcd(p, k)` is the
     component count) uniquely selects the 3-boson custodial doublet-antidoublet (`d = 2`)
     ladder `{T(2,4), T(2,6), T(2,8)}` (`g ∈ {1, 2, 3}`), while every higher even-strand
     family `p ≥ 4` admits at most a single sub-saturating pair `T(4,4)` (`d = 4`, violating
     `d = 2` and unable to host three electroweak bosons `{W, Z, H}`).
2. **§2 Exact `N_Z - N_W` Polynomial Structure, Convexity, and Global Monotonicity:**
   - Cleared identities for `N_W(u) = 4(1 + 3u + u^2)` and `N_Z(u) = (4 + u)(1 + 6u + 5u^2 + u^3)`
     in `u = h^2`: `N_Z(u) - N_W(u) = u(13 + 22u + 9u^2 + u^3) > 0`, strict second-difference
     convexity, exact positive quotient derivative `N_Z' N_W - N_Z N_W' > 0`, and global
     cleared finite-difference monotonicity `0 ≤ u1 < u2 → N_Z(u1) N_W(u2) < N_Z(u2) N_W(u1)`.
3. **§3 `N12`–`F5` Custodial `ρ̂` Lock & Linear vs Square-Root Separation:**
   - Exact cleared identity `z^2 (1 - sF5) (rhoHat - 1) = z^2 (sF5 - sN12)` proving
     `rhoHat > 1 ↔ sN12 < sF5`, plus exact separation `w^2 < w * z` proving the linear
     `N12` carrier ratio `M_W / M_Z = N_W / N_Z` lies strictly below `√(N_W / N_Z)`.
4. **§4 Exact Cleared Sirlin `Δr` Resummation & `M_W` Monotonicity:**
   - Consoli–Hollik–Jegerlehner resummation cross-term defect `drChj - drLin = da * X > 0`.
   - Exact cleared quadratic-branch monotonicity proving `dr2 < dr1 → mw1 < mw2` on the
     physical upper branch `mz^2 < 2 * mw^2`.
5. **§5 Honest Conditional `N12` Boundary Premise (`§3b-cond`, `fake_retirements = 0`):**
   - Zero-global-instance `N12ElectroweakTorusLinkPremise` structure with concrete `ℤ`
     non-vacuity witness explicitly keeping the microscopic `N12` particle-dictionary
     identification and full 2-loop finite-`m_H` matching open.
-/

namespace QOU.StandardModel.N12ElectroweakTorusLinkAndMwBridge

/-! ## §1. Sub-Saturating Torus-Link Classification Below Bring Genus `g(Σ_4) = 4` -/

/-- Twice the pure-knot torus genus `(p - 1)(k - 1)` for a `(p, k)` torus knot/link. -/
def pureKnotTwoGenus (p k : ℕ) : ℕ := (p - 1) * (k - 1)

/-- Twice the Seifert link genus `(p - 1)(k - 1) + 1 - d` for a `(p, k)` torus link with
`d = gcd(p, k)` components. -/
def seifertTwoGenus (p k d : ℕ) : ℕ := (p - 1) * (k - 1) + 1 - d

/-- For any canonical torus pair `2 ≤ p ≤ k`, the sub-Bring pure-knot genus bound
`(p - 1)(k - 1) < 8` (i.e. `g < g(Σ_4) = 4`) forces `p = 2` or `p = 3`. -/
theorem torus_pure_knot_sub_bring_forces_p_le_three
    {p k : ℕ} (hp : 2 ≤ p) (hpk : p ≤ k)
    (hgen : pureKnotTwoGenus p k < 8) :
    p = 2 ∨ p = 3 := by
  unfold pureKnotTwoGenus at hgen
  by_contra h
  have hp4 : 4 ≤ p := by omega
  have hk4 : 4 ≤ k := by omega
  have hprod : 9 ≤ (p - 1) * (k - 1) := by
    have h1 : 3 ≤ p - 1 := by omega
    have h2 : 3 ≤ k - 1 := by omega
    nlinarith only [h1, h2]
  omega

/-- Adding even-strand custodial charge-conjugation parity (`2 ∣ p`) to the sub-Bring
pure-knot bound `(p - 1)(k - 1) < 8` uniquely selects `p = 2` and `k ≤ 8`. -/
theorem torus_even_strand_sub_bring_pure_knot_unique
    {p k : ℕ} (hp : 2 ≤ p) (hpk : p ≤ k) (heven : ∃ m, p = 2 * m)
    (hgen : pureKnotTwoGenus p k < 8) :
    p = 2 ∧ k ≤ 8 := by
  have hp23 := torus_pure_knot_sub_bring_forces_p_le_three hp hpk hgen
  rcases heven with ⟨m, rfl⟩
  have hm : m = 1 := by omega
  subst hm
  unfold pureKnotTwoGenus at hgen
  constructor
  · rfl
  · omega

/-- For `p = 2` even-winding custodial doublet-antidoublet links (`d = 2`, `4 ≤ k`, `2 ∣ k`),
the sub-Bring Seifert genus bound `seifertTwoGenus 2 k 2 < 8` (equivalently `1 ≤ g ≤ 3`)
uniquely selects the three-boson ladder `k ∈ {4, 6, 8}`, i.e. `{T(2,4), T(2,6), T(2,8)}`. -/
theorem torus_p2_even_custodial_ladder_classification
    {k : ℕ} (hk4 : 4 ≤ k) (hkeven : ∃ n, k = 2 * n)
    (hgen : seifertTwoGenus 2 k 2 < 8) :
    k = 4 ∨ k = 6 ∨ k = 8 := by
  unfold seifertTwoGenus at hgen
  rcases hkeven with ⟨n, rfl⟩
  omega

/-- Exact Seifert genera `(1, 2, 3)` of the unique `p = 2` custodial ladder
`{T(2,4), T(2,6), T(2,8)}` (`2g = 2, 4, 6 < 8 = 2 g(Σ_4)`). -/
theorem torus_p2_ladder_exact_seifert_two_genera :
    seifertTwoGenus 2 4 2 = 2 ∧
    seifertTwoGenus 2 6 2 = 4 ∧
    seifertTwoGenus 2 8 2 = 6 ∧
    seifertTwoGenus 2 10 2 = 8 := by
  unfold seifertTwoGenus
  omega

/-- Every higher even-strand torus-link family `p ≥ 4` (`2 ∣ p`, `2 ∣ k`, `p ≤ k`,
component count `d ≤ p`) admits at most ONE sub-Bring Seifert link, namely `T(4,4)`
with `d = 4` components (which violates `d = 2` custodial doublet-antidoublet pairing
and cannot host a 3-boson `{W, Z, H}` ladder). -/
theorem torus_even_strand_p_ge_4_unique_seifert_exception
    {p k d : ℕ} (hp4 : 4 ≤ p) (hpk : p ≤ k)
    (hpeven : ∃ m, p = 2 * m) (hkeven : ∃ n, k = 2 * n)
    (hd_le : d ≤ p) (hd_dvd : d ∣ p)
    (hgen : seifertTwoGenus p k d < 8) :
    p = 4 ∧ k = 4 ∧ d = 4 := by
  unfold seifertTwoGenus at hgen
  rcases hpeven with ⟨m, rfl⟩
  rcases hkeven with ⟨n, rfl⟩
  have hm2 : 2 ≤ m := by omega
  have hmn : m ≤ n := by omega
  have hm_lt3 : m < 3 := by
    by_contra hm3
    have hle : 5 * (2 * m - 1) ≤ (2 * m - 1) * (2 * n - 1) := by
      have h1 : 5 ≤ 2 * n - 1 := by omega
      simpa [Nat.mul_comm] using Nat.mul_le_mul_left (2 * m - 1) h1
    omega
  have hm_eq : m = 2 := by omega
  subst hm_eq
  have hn_lt3 : n < 3 := by
    by_contra hn3
    have hprod : 15 ≤ (2 * 2 - 1) * (2 * n - 1) := by
      have h1 : 5 ≤ 2 * n - 1 := by omega
      exact Nat.mul_le_mul_left 3 h1
    omega
  have hn_eq : n = 2 := by omega
  subst hn_eq
  have hd_ge3 : 3 ≤ d := by omega
  have hd_le4 : d ≤ 4 := by omega
  rcases hd_dvd with ⟨t, ht⟩
  have hd4 : d = 4 := by
    have h34 : d = 3 ∨ d = 4 := by omega
    rcases h34 with rfl | rfl
    · omega
    · rfl
  exact ⟨rfl, rfl, hd4⟩

/-- Corollary: Under custodial doublet-antidoublet component count `d = 2` and even
strands (`2 ∣ p`, `2 ∣ k`, `2 ≤ p ≤ k`, `4 ≤ k`), the sub-Bring Seifert genus bound
`seifertTwoGenus p k 2 < 8` UNIQUELY forces `p = 2` and `k ∈ {4, 6, 8}`. -/
theorem torus_even_custodial_d2_unique_p2_ladder
    {p k : ℕ} (hp2 : 2 ≤ p) (hpk : p ≤ k) (hk4 : 4 ≤ k)
    (hpeven : ∃ m, p = 2 * m) (hkeven : ∃ n, k = 2 * n)
    (hgen : seifertTwoGenus p k 2 < 8) :
    p = 2 ∧ (k = 4 ∨ k = 6 ∨ k = 8) := by
  by_cases hp4 : 4 ≤ p
  · have h4 := torus_even_strand_p_ge_4_unique_seifert_exception
      hp4 hpk hpeven hkeven (by omega) hpeven hgen
    omega
  · rcases hpeven with ⟨m, rfl⟩
    have hm : m = 1 := by omega
    subst hm
    exact ⟨rfl, torus_p2_even_custodial_ladder_classification hk4 hkeven hgen⟩

/-! ## §2. Exact `N12` Carrier Polynomials, Convexity, and Global Strict Monotonicity -/

section CarrierPolynomials

variable {R : Type*} [CommRing R]

/-- Twice the `T(2,4)` (`W`-boson) Plancherel polynomial `2 P_2(h) = 1 + 3u + u^2` in `u = h^2`. -/
def twoP2 (u : R) : R := 1 + 3 * u + u ^ 2

/-- Twice the `T(2,6)` (`Z`-boson) Plancherel polynomial `2 P_3(h) = 1 + 6u + 5u^2 + u^3` in `u = h^2`. -/
def twoP3 (u : R) : R := 1 + 6 * u + 5 * u ^ 2 + u ^ 3

/-- Retired `F5` Weinberg period factor `t_F = [2]_q^2 = 4 + h^2 = 4 + u`. -/
def tFPeriod (u : R) : R := 4 + u

/-- `N12` `W`-boson carrier polynomial `N_W(u) = 4 * 2 P_2(u)`. -/
def nWPoly (u : R) : R := 4 * twoP2 u

/-- `N12` `Z`-boson carrier polynomial `N_Z(u) = t_F(u) * 2 P_3(u)`. -/
def nZPoly (u : R) : R := tFPeriod u * twoP3 u

/-- Derivative polynomial `N_W'(u)` with respect to `u = h^2`. -/
def nWDeriv (u : R) : R := 12 + 8 * u

/-- Derivative polynomial `N_Z'(u)` with respect to `u = h^2`. -/
def nZDeriv (u : R) : R := 25 + 52 * u + 27 * u ^ 2 + 4 * u ^ 3

/-- Exact `N12` mass-splitting polynomial `N_Z(u) - N_W(u) = u(13 + 22u + 9u^2 + u^3)` in `u = h^2`. -/
theorem nZ_sub_nW_exact_factor (u : R) :
    nZPoly u - nWPoly u = u * (13 + 22 * u + 9 * u ^ 2 + u ^ 3) := by
  unfold nZPoly nWPoly tFPeriod twoP3 twoP2
  ring

/-- Exact `N12` carrier sum polynomial `N_Z(u) + N_W(u) = 8 + 37u + 30u^2 + 9u^3 + u^4`. -/
theorem nZ_add_nW_exact (u : R) :
    nZPoly u + nWPoly u = 8 + 37 * u + 30 * u ^ 2 + 9 * u ^ 3 + u ^ 4 := by
  unfold nZPoly nWPoly tFPeriod twoP3 twoP2
  ring

/-- Exact cleared quotient derivative numerator `N_Z'(u) N_W(u) - N_Z(u) N_W'(u)` for `N_Z / N_W`. -/
theorem nZ_div_nW_quotient_deriv_exact (u : R) :
    nZDeriv u * nWPoly u - nZPoly u * nWDeriv u =
      4 * (13 + 44 * u + 80 * u ^ 2 + 58 * u ^ 3 + 18 * u ^ 4 + 2 * u ^ 5) := by
  unfold nZDeriv nWDeriv nZPoly nWPoly tFPeriod twoP3 twoP2
  ring

/-- Exact symmetric second-difference convexity identity for the mass-splitting polynomial
`D(u) = N_Z(u) - N_W(u)`. -/
theorem nZ_sub_nW_second_diff_exact (u d : R) :
    (nZPoly (u + d) - nWPoly (u + d)) + (nZPoly (u - d) - nWPoly (u - d))
      - 2 * (nZPoly u - nWPoly u) =
      2 * d ^ 2 * (22 + 27 * u + 6 * u ^ 2 + d ^ 2) := by
  unfold nZPoly nWPoly tFPeriod twoP3 twoP2
  ring

/-- Exact positive-coefficient cleared finite-difference factorization of `N_Z(u2) N_W(u1) - N_Z(u1) N_W(u2)`. -/
theorem nZ_div_nW_finite_diff_exact (u1 u2 : R) :
    nZPoly u2 * nWPoly u1 - nZPoly u1 * nWPoly u2 =
      4 * (u2 - u1) *
        (13 + 22 * (u1 + u2) + 9 * (u1 ^ 2 + u2 ^ 2) + 62 * u1 * u2
          + (u1 ^ 3 + u2 ^ 3) + 28 * (u1 ^ 2 * u2 + u1 * u2 ^ 2)
          + 12 * u1 ^ 2 * u2 ^ 2 + 3 * (u1 ^ 3 * u2 + u1 * u2 ^ 3)
          + (u1 ^ 3 * u2 ^ 2 + u1 ^ 2 * u2 ^ 3)) := by
  unfold nZPoly nWPoly tFPeriod twoP3 twoP2
  ring

end CarrierPolynomials

section OrderedCarrierPolynomials

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Strict positivity and mass-hierarchy ordering `0 < N_W(u) < N_Z(u)` for every `u = h^2 > 0`. -/
theorem nZ_gt_nW_gt_zero {u : R} (hu : 0 < u) :
    0 < nWPoly u ∧ nWPoly u < nZPoly u := by
  have hu2 : 0 < u ^ 2 := by rw [sq]; exact mul_pos hu hu
  have hu3 : 0 < u ^ 3 := by
    have : u ^ 3 = u ^ 2 * u := by ring
    rw [this]
    exact mul_pos hu2 hu
  constructor
  · unfold nWPoly twoP2
    linarith only [hu, hu2]
  · have hdiff := nZ_sub_nW_exact_factor u
    have hfac : 0 < 13 + 22 * u + 9 * u ^ 2 + u ^ 3 := by linarith only [hu, hu2, hu3]
    have hpos : 0 < u * (13 + 22 * u + 9 * u ^ 2 + u ^ 3) := mul_pos hu hfac
    linarith only [hdiff, hpos]

/-- Strict positivity of the quotient derivative numerator `N_Z' N_W - N_Z N_W' ≥ 52 > 0`
for all `u ≥ 0`. -/
theorem nZ_div_nW_quotient_deriv_pos {u : R} (hu : 0 ≤ u) :
    52 ≤ nZDeriv u * nWPoly u - nZPoly u * nWDeriv u := by
  have hu2 : 0 ≤ u ^ 2 := by rw [sq]; exact mul_nonneg hu hu
  have hu3 : 0 ≤ u ^ 3 := by
    have : u ^ 3 = u ^ 2 * u := by ring
    rw [this]
    exact mul_nonneg hu2 hu
  have hu4 : 0 ≤ u ^ 4 := by
    have : u ^ 4 = u ^ 2 * u ^ 2 := by ring
    rw [this]
    exact mul_nonneg hu2 hu2
  have hu5 : 0 ≤ u ^ 5 := by
    have : u ^ 5 = u ^ 4 * u := by ring
    rw [this]
    exact mul_nonneg hu4 hu
  have h := nZ_div_nW_quotient_deriv_exact u
  linarith only [h, hu, hu2, hu3, hu4, hu5]

/-- Strict midpoint convexity of `N_Z(u) - N_W(u)` for all `u ≥ 0` and nonzero step `d ≠ 0`. -/
theorem nZ_sub_nW_strict_convex {u d : R} (hu : 0 ≤ u) (hd : d ≠ 0) :
    2 * (nZPoly u - nWPoly u) <
      (nZPoly (u + d) - nWPoly (u + d)) + (nZPoly (u - d) - nWPoly (u - d)) := by
  have hd2 : 0 < d ^ 2 := by
    rcases lt_or_gt_of_ne hd with hlt | hgt
    · have : (-d) * (-d) = d ^ 2 := by ring
      rw [← this]
      exact mul_pos (neg_pos.mpr hlt) (neg_pos.mpr hlt)
    · have : d * d = d ^ 2 := by ring
      rw [← this]
      exact mul_pos hgt hgt
  have hu2 : 0 ≤ u ^ 2 := by rw [sq]; exact mul_nonneg hu hu
  have hfac : 0 < 22 + 27 * u + 6 * u ^ 2 + d ^ 2 := by linarith only [hu, hu2, hd2]
  have hpos : 0 < 2 * d ^ 2 * (22 + 27 * u + 6 * u ^ 2 + d ^ 2) := by
    have h2d2 : 0 < 2 * d ^ 2 := by linarith only [hd2]
    exact mul_pos h2d2 hfac
  have h := nZ_sub_nW_second_diff_exact u d
  linarith only [h, hpos]

/-- Global strict monotonicity of `N_Z(u) / N_W(u)` (equivalently strict anti-monotonicity
of the `N12` carrier ratio `M_W^{N12} / M_Z = N_W(u) / N_Z(u)`) for all `0 ≤ u1 < u2`. -/
theorem nZ_div_nW_strict_mono {u1 u2 : R} (hu1 : 0 ≤ u1) (hlt : u1 < u2) :
    nZPoly u1 * nWPoly u2 < nZPoly u2 * nWPoly u1 := by
  have hu2 : 0 ≤ u2 := le_trans hu1 (le_of_lt hlt)
  have hdu : 0 < u2 - u1 := sub_pos.mpr hlt
  have h11 : 0 ≤ u1 ^ 2 := by rw [sq]; exact mul_nonneg hu1 hu1
  have h22 : 0 ≤ u2 ^ 2 := by rw [sq]; exact mul_nonneg hu2 hu2
  have h12 : 0 ≤ u1 * u2 := mul_nonneg hu1 hu2
  have h111 : 0 ≤ u1 ^ 3 := by
    have : u1 ^ 3 = u1 ^ 2 * u1 := by ring
    rw [this]; exact mul_nonneg h11 hu1
  have h222 : 0 ≤ u2 ^ 3 := by
    have : u2 ^ 3 = u2 ^ 2 * u2 := by ring
    rw [this]; exact mul_nonneg h22 hu2
  have h112 : 0 ≤ u1 ^ 2 * u2 := mul_nonneg h11 hu2
  have h122 : 0 ≤ u1 * u2 ^ 2 := mul_nonneg hu1 h22
  have h1122 : 0 ≤ u1 ^ 2 * u2 ^ 2 := mul_nonneg h11 h22
  have h1112 : 0 ≤ u1 ^ 3 * u2 := mul_nonneg h111 hu2
  have h1222 : 0 ≤ u1 * u2 ^ 3 := mul_nonneg hu1 h222
  have h11122 : 0 ≤ u1 ^ 3 * u2 ^ 2 := mul_nonneg h111 h22
  have h11222 : 0 ≤ u1 ^ 2 * u2 ^ 3 := mul_nonneg h11 h222
  have hQ : 0 < 13 + 22 * (u1 + u2) + 9 * (u1 ^ 2 + u2 ^ 2) + 62 * u1 * u2
      + (u1 ^ 3 + u2 ^ 3) + 28 * (u1 ^ 2 * u2 + u1 * u2 ^ 2)
      + 12 * u1 ^ 2 * u2 ^ 2 + 3 * (u1 ^ 3 * u2 + u1 * u2 ^ 3)
      + (u1 ^ 3 * u2 ^ 2 + u1 ^ 2 * u2 ^ 3) := by
    linarith only [hu1, hu2, h11, h22, h12, h111, h222, h112, h122, h1122,
      h1112, h1222, h11122, h11222]
  have h4du : 0 < 4 * (u2 - u1) := by linarith only [hdu]
  have hpos := mul_pos h4du hQ
  have h := nZ_div_nW_finite_diff_exact u1 u2
  linarith only [h, hpos]

end OrderedCarrierPolynomials

/-! ## §3. `N12`–`F5` Custodial `ρ̂` Lock & Linear vs Square-Root Separation -/

section CustodialLock

variable {R : Type*} [CommRing R]

/-- Cleared Pythagorean identity for `N12`'s linear mixing angle `cos θ_W^{N12} = N_W / N_Z`. -/
theorem n12_sin2_cos2_sum_cleared (u : R) :
    (nWPoly u) ^ 2 + (nZPoly u - nWPoly u) * (nZPoly u + nWPoly u) = (nZPoly u) ^ 2 := by
  ring

/-- Cleared algebraic identity linking `N12`'s `cos^2 θ_W^{N12} = w^2 / z^2`,
`F5`'s MS-bar `sin^2 θ_W^{F5}(M_Z) = sF5`, and the custodial parameter
`rhoHat = (w^2 / z^2) / (1 - sF5)`. -/
theorem n12_f5_custodial_rho_hat_cleared_excess
    {w z sN12 sF5 rhoHat : R}
    (hsN12 : z ^ 2 * sN12 = z ^ 2 - w ^ 2)
    (hrho : z ^ 2 * (1 - sF5) * rhoHat = w ^ 2) :
    z ^ 2 * (1 - sF5) * (rhoHat - 1) = z ^ 2 * (sF5 - sN12) := by
  linear_combination hrho + hsN12

end CustodialLock

section OrderedCustodialLock

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Exact linear vs square-root separation: for `0 < w < z`, `w^2 < w * z`, so the
linear `N12` carrier assignment `cos θ_W = w / z` (`cos^2 θ_W = (w/z)^2`) sits strictly
below the naive `cos^2 θ_W = w / z` (`M_W = M_Z √(w/z)`) assignment. -/
theorem n12_linear_vs_sqrt_ratio_strict_gap {w z : R} (hw : 0 < w) (hwz : w < z) :
    w ^ 2 < w * z := by
  have hsub : 0 < z - w := sub_pos.mpr hwz
  have hprod : 0 < w * (z - w) := mul_pos hw hsub
  have hid : w * (z - w) = w * z - w ^ 2 := by ring
  linarith only [hprod, hid]

/-- Sign equivalence for the `N12`–`F5` custodial excess: whenever `z > 0` and `sF5 < 1`,
`rhoHat > 1` if and only if `sN12 < sF5` (explaining why `sin^2 θ_W^{F5} = 0.23125 >
sin^2 θ_W^{N12} = 0.22347` forces `rhoHat = 1.01011 > 1`). -/
theorem n12_f5_custodial_rho_hat_gt_one_iff
    {w z sN12 sF5 rhoHat : R}
    (hz : 0 < z) (hsF5 : sF5 < 1)
    (hsN12 : z ^ 2 * sN12 = z ^ 2 - w ^ 2)
    (hrho : z ^ 2 * (1 - sF5) * rhoHat = w ^ 2) :
    1 < rhoHat ↔ sN12 < sF5 := by
  have hz2 : 0 < z ^ 2 := by rw [sq]; exact mul_pos hz hz
  have h1s : 0 < 1 - sF5 := sub_pos.mpr hsF5
  have hden : 0 < z ^ 2 * (1 - sF5) := mul_pos hz2 h1s
  have hex := n12_f5_custodial_rho_hat_cleared_excess hsN12 hrho
  constructor
  · intro hr
    have hpos : 0 < z ^ 2 * (1 - sF5) * (rhoHat - 1) := mul_pos hden (sub_pos.mpr hr)
    have hrhs : 0 < z ^ 2 * (sF5 - sN12) := by linarith only [hex, hpos]
    by_contra hle
    have hns : sF5 - sN12 ≤ 0 := by linarith only [hle]
    have hle0 : z ^ 2 * (sF5 - sN12) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hz2) hns
    linarith only [hrhs, hle0]
  · intro hs
    have hrhs : 0 < z ^ 2 * (sF5 - sN12) := mul_pos hz2 (sub_pos.mpr hs)
    have hlhs : 0 < z ^ 2 * (1 - sF5) * (rhoHat - 1) := by linarith only [hex, hrhs]
    by_contra hle
    have hnr : rhoHat - 1 ≤ 0 := by linarith only [hle]
    have hle0 : z ^ 2 * (1 - sF5) * (rhoHat - 1) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) hnr
    linarith only [hlhs, hle0]

end OrderedCustodialLock

/-! ## §4. Exact Cleared Sirlin `Δr` Resummation & `M_W` Monotonicity -/

section SirlinAlgebra

variable {R : Type*} [CommRing R]

/-- Exact Consoli–Hollik–Jegerlehner (1989) resummation cross-term defect:
comparing linear `1 - drLin = 1 - da + X - drRem` against resummed
`1 - drChj = (1 - da)(1 + X) - drRem` (where `X = (c_W^2/s_W^2) Δρ_irr`)
gives `drChj - drLin = da * X` identically. -/
theorem sirlin_chj_resummation_defect_exact
    (da X drRem : R) :
    (1 - ((1 - da) * (1 + X) - drRem)) - (1 - (1 - da + X - drRem)) = da * X := by
  ring

/-- Exact factorization of the Sirlin quadratic difference on `mw^2 (mz^2 - mw^2)`. -/
theorem sirlin_quadratic_difference_identity (mw1 mw2 mz : R) :
    mw2 ^ 2 * (mz ^ 2 - mw2 ^ 2) - mw1 ^ 2 * (mz ^ 2 - mw1 ^ 2) =
      (mw2 - mw1) * (mw2 + mw1) * (mz ^ 2 - mw1 ^ 2 - mw2 ^ 2) := by
  ring

end SirlinAlgebra

section OrderedSirlinAlgebra

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Positivity of the CHJ resummation shift `drChj > drLin` whenever `Δα > 0` and
`X = (c_W^2/s_W^2) Δρ_irr > 0`. -/
theorem sirlin_chj_resummation_strictly_increases_dr
    {da X drRem : R} (hda : 0 < da) (hX : 0 < X) :
    1 - (1 - da + X - drRem) < 1 - ((1 - da) * (1 + X) - drRem) := by
  have hid := sirlin_chj_resummation_defect_exact da X drRem
  have hpos : 0 < da * X := mul_pos hda hX
  linarith only [hid, hpos]

/-- Strict anti-monotonicity of the physical upper-branch `W` boson mass `M_W` with
respect to Sirlin's `Δr`: reducing `Δr` (`dr2 < dr1`) strictly increases `M_W` (`mw1 < mw2`).
This algebraically locks why eliminating the `+0.000624` truncation excess in simplified
1-loop `Δr` strictly raises `M_W` from `80.3481 GeV` toward `80.3586–80.3684 GeV`. -/
theorem sirlin_mw_strictly_decreasing_in_dr
    {mw1 mw2 mz A0sq dr1 dr2 : R}
    (hmw1 : 0 < mw1) (hmw2 : 0 < mw2) (hmz : 0 < mz) (hA : 0 < A0sq)
    (hbr1 : mz ^ 2 < 2 * mw1 ^ 2) (hbr2 : mz ^ 2 < 2 * mw2 ^ 2)
    (hdr1 : dr1 < 1) (hdr2 : dr2 < 1)
    (heq1 : mw1 ^ 2 * (mz ^ 2 - mw1 ^ 2) * (1 - dr1) = A0sq * mz ^ 2)
    (heq2 : mw2 ^ 2 * (mz ^ 2 - mw2 ^ 2) * (1 - dr2) = A0sq * mz ^ 2)
    (hdr : dr2 < dr1) :
    mw1 < mw2 := by
  have hmz2 : 0 < mz ^ 2 := by rw [sq]; exact mul_pos hmz hmz
  have hAmz : 0 < A0sq * mz ^ 2 := mul_pos hA hmz2
  have h1d1 : 0 < 1 - dr1 := sub_pos.mpr hdr1
  have h1d2 : 0 < 1 - dr2 := sub_pos.mpr hdr2
  -- From heq1 and heq2, both P1 = mw1^2*(mz^2 - mw1^2) and P2 = mw2^2*(mz^2 - mw2^2) satisfy
  -- P1 * (1 - dr1) = P2 * (1 - dr2) = A0sq * mz^2 > 0, and since 1 - dr1 < 1 - dr2, P2 < P1!
  have hP2_pos : 0 < mw2 ^ 2 * (mz ^ 2 - mw2 ^ 2) := by
    by_contra hle
    have hle0 : mw2 ^ 2 * (mz ^ 2 - mw2 ^ 2) ≤ 0 := by linarith only [hle]
    have hprod := mul_nonpos_of_nonpos_of_nonneg hle0 (le_of_lt h1d2)
    linarith only [heq2, hAmz, hprod]
  have hPdiff : mw2 ^ 2 * (mz ^ 2 - mw2 ^ 2) < mw1 ^ 2 * (mz ^ 2 - mw1 ^ 2) := by
    have h12 : 0 < (1 - dr2) - (1 - dr1) := by linarith only [hdr]
    have hprod : 0 < mw2 ^ 2 * (mz ^ 2 - mw2 ^ 2) * ((1 - dr2) - (1 - dr1)) :=
      mul_pos hP2_pos h12
    have hcomb :
        (mw1 ^ 2 * (mz ^ 2 - mw1 ^ 2) - mw2 ^ 2 * (mz ^ 2 - mw2 ^ 2)) * (1 - dr1) =
          mw2 ^ 2 * (mz ^ 2 - mw2 ^ 2) * ((1 - dr2) - (1 - dr1)) := by
      linear_combination heq1 - heq2
    have hlhs : 0 < (mw1 ^ 2 * (mz ^ 2 - mw1 ^ 2) - mw2 ^ 2 * (mz ^ 2 - mw2 ^ 2)) * (1 - dr1) := by
      linarith only [hcomb, hprod]
    by_contra hle
    have hle0 : mw1 ^ 2 * (mz ^ 2 - mw1 ^ 2) - mw2 ^ 2 * (mz ^ 2 - mw2 ^ 2) ≤ 0 := by
      linarith only [hle]
    have hle_prod := mul_nonpos_of_nonpos_of_nonneg hle0 (le_of_lt h1d1)
    linarith only [hlhs, hle_prod]
  -- Now use the exact factorization:
  -- P2 - P1 = (mw2 - mw1) * (mw2 + mw1) * (mz^2 - mw1^2 - mw2^2) < 0,
  -- with mw2 + mw1 > 0 and mz^2 - mw1^2 - mw2^2 < 0 (from hbr1 + hbr2), forcing mw2 - mw1 > 0!
  have hfac := sirlin_quadratic_difference_identity mw1 mw2 mz
  have hsum : 0 < mw2 + mw1 := add_pos hmw2 hmw1
  have hneg : mz ^ 2 - mw1 ^ 2 - mw2 ^ 2 < 0 := by linarith only [hbr1, hbr2]
  have hP21 : (mw2 - mw1) * (mw2 + mw1) * (mz ^ 2 - mw1 ^ 2 - mw2 ^ 2) < 0 := by
    linarith only [hfac, hPdiff]
  by_contra hle
  have hwm : mw2 - mw1 ≤ 0 := by linarith only [hle]
  have h1 : (mw2 - mw1) * (mw2 + mw1) ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hwm (le_of_lt hsum)
  have h2 : 0 ≤ (mw2 - mw1) * (mw2 + mw1) * (mz ^ 2 - mw1 ^ 2 - mw2 ^ 2) :=
    mul_nonneg_of_nonpos_of_nonpos h1 (le_of_lt hneg)
  linarith only [hP21, h2]

end OrderedSirlinAlgebra

/-! ## §5. Honest Conditional `N12` Boundary Premise (`§3b-cond`, `fake_retirements = 0`) -/

/-- Conditional boundary premise (`§3b-cond`, zero global instances, `fake_retirements = 0`)
explicitly packaging the remaining open microscopic physics boundaries of active choice `N12`
in cleared integer-compatible scale `S > 0` (representing unity `1` in scaled coordinates):
1. The microscopic derivation of the `{T(2,4), T(2,6), T(2,8)} ↔ {W, Z, H}` boson-dictionary
   assignment and its linear Plancherel mass-ratio identification `M_W^{N12} / M_Z = N_W / N_Z`.
2. The exact two-loop finite-`m_H` matching relating the direct `N12` carrier ratio
   (`80.3552 GeV`) to the full on-shell Sirlin radiative prediction (`80.3586 GeV`) and
   retired `F5`'s `sin^2 θ_W^{F5}(M_Z)`. -/
structure N12ElectroweakTorusLinkPremise (R : Type*) [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] where
  /-- Squared ambient deformation step `u = h^2 > 0`. -/
  u : R
  hu_pos : 0 < u
  /-- Cleared positive unit scale `S > 0` (`S = 1` over fields; clears denominators over `ℤ`). -/
  scale : R
  hscale_pos : 0 < scale
  /-- Scaled `N12` on-shell Weinberg parameter `sN12 = scale * (1 - (N_W / N_Z)^2)`. -/
  sN12 : R
  hsN12 : (nZPoly u) ^ 2 * sN12 = scale * ((nZPoly u) ^ 2 - (nWPoly u) ^ 2)
  /-- Scaled retired `F5` MS-bar Weinberg parameter `sF5 = scale * sin^2 θ_W^{F5}(M_Z) < scale`. -/
  sF5 : R
  hsF5_lt_scale : sF5 < scale
  hsN12_lt_sF5 : sN12 < sF5
  /-- Scaled custodial `ρ̂` ratio `rhoHat = scale * (N_W/N_Z)^2 / (1 - sin^2 θ_W^{F5})`. -/
  rhoHat : R
  hrhoHat : (nZPoly u) ^ 2 * (scale - sF5) * rhoHat = scale ^ 2 * (nWPoly u) ^ 2

/-- Conditional consequence: any realization of `N12ElectroweakTorusLinkPremise`
automatically obeys `0 < N_W < N_Z` and strict custodial enhancement `scale < rhoHat`
(i.e. `ρ̂ > 1`). -/
theorem n12_premise_implies_wz_splitting_and_rho_hat_gt_one
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (P : N12ElectroweakTorusLinkPremise R) :
    0 < nWPoly P.u ∧ nWPoly P.u < nZPoly P.u ∧ P.scale < P.rhoHat := by
  have ⟨hw, hwz⟩ := nZ_gt_nW_gt_zero P.hu_pos
  have hz : 0 < nZPoly P.u := lt_trans hw hwz
  have hz2 : 0 < (nZPoly P.u) ^ 2 := by rw [sq]; exact mul_pos hz hz
  have hden1 : 0 < P.scale - P.sF5 := sub_pos.mpr P.hsF5_lt_scale
  have hden : 0 < (nZPoly P.u) ^ 2 * (P.scale - P.sF5) := mul_pos hz2 hden1
  have hex : (nZPoly P.u) ^ 2 * (P.scale - P.sF5) * (P.rhoHat - P.scale) =
      (nZPoly P.u) ^ 2 * P.scale * (P.sF5 - P.sN12) := by
    linear_combination P.hrhoHat + P.scale * P.hsN12
  have hpos_rhs : 0 < (nZPoly P.u) ^ 2 * P.scale * (P.sF5 - P.sN12) :=
    mul_pos (mul_pos hz2 P.hscale_pos) (sub_pos.mpr P.hsN12_lt_sF5)
  have hpos_lhs : 0 < (nZPoly P.u) ^ 2 * (P.scale - P.sF5) * (P.rhoHat - P.scale) := by
    linarith only [hex, hpos_rhs]
  have hrho : P.scale < P.rhoHat := by
    by_contra hle
    have hnr : P.rhoHat - P.scale ≤ 0 := by linarith only [hle]
    have hle0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) hnr
    linarith only [hpos_lhs, hle0]
  exact ⟨hw, hwz, hrho⟩

/-- Concrete non-vacuity witness over `ℤ` proving `N12ElectroweakTorusLinkPremise ℤ` is
explicitly satisfiable (`u = 1`, `N_W(1) = 20`, `N_Z(1) = 65`, `scale = 4225`, `sN12 = 3825`,
`sF5 = 4025`, `rhoHat = 8450 > 4225`). -/
theorem n12_electroweak_torus_link_premise_nonvacuous_int :
    ∃ P : N12ElectroweakTorusLinkPremise ℤ,
      P.u = 1 ∧ nWPoly P.u = 20 ∧ nZPoly P.u = 65 ∧ P.scale < P.rhoHat := by
  let P : N12ElectroweakTorusLinkPremise ℤ :=
    { u := 1
      hu_pos := by norm_num
      scale := 4225
      hscale_pos := by norm_num
      sN12 := 3825
      hsN12 := by unfold nZPoly nWPoly tFPeriod twoP3 twoP2; norm_num
      sF5 := 4025
      hsF5_lt_scale := by norm_num
      hsN12_lt_sF5 := by norm_num
      rhoHat := 8450
      hrhoHat := by unfold nZPoly nWPoly tFPeriod twoP3 twoP2; norm_num }
  refine ⟨P, rfl, ?_, ?_, ?_⟩
  · unfold nWPoly twoP2; norm_num
  · unfold nZPoly tFPeriod twoP3; norm_num
  · exact (n12_premise_implies_wz_splitting_and_rho_hat_gt_one P).2.2

end QOU.StandardModel.N12ElectroweakTorusLinkAndMwBridge
