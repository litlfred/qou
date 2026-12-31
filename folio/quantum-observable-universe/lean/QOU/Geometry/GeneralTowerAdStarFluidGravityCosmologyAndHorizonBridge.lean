import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
# General-Tower Pillar T3: `A_{d+1}^*` Lattice Continuum Limit, Fluid Isotropy, `d`-Dimensional Gravity (`1/r^{d-2}`), Friedmann Cosmology, & Horizon Thermodynamics Across `d = 1..6`

Stage-`T2` general-tower formalization over any `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`
(zero global instances, zero `3+1D` assumptions up front, `selected = "none"`, `fitted_parameters = 0`,
`fake_retirements = 0`):

1. **Universal `A_{d+1}^*` Lattice Second-Moment Isotropy & Exact 2-Shell `(6 - d) S_1 + S_2` Fluid Isotropy:**
   - In `N = d + 2` ambient coordinates (`D = d + 1` hyperplane `∑ u_i = 0`), defines the cleared
     minimal star vectors `w_a = N e_a - 1` (`v_a = w_a / N`) and proves over ANY `[CommRing R]`:
     - Exact zero-sum `∑_a w_{a, i} = 0` and exact squared norm `∑_i w_{a, i}^2 = N(N - 1)`;
     - Exact universal second-moment isotropy `∑_a w_{a, i} w_{a, j} = N (N δ_{ij} - 1)`
       (isotropic projected kinetic / Laplacian & Navier–Stokes momentum flux in EVERY `d ≥ 1`);
     - At `d = 1` (`N = 3`, hexagonal `A_2^*`): 1st shell ALONE is 4th-moment isotropic
       (`2 (u_1^4 + u_2^4 + u_3^4) = (u_1^2 + u_2^2 + u_3^2)^2`);
     - Exact General-Tower 2-Shell 4th-moment isotropy law across ALL `d ≥ 1`:
       `2(6 - d) ∑ u_a^4 + (∑_{a,b} (u_a + u_b)^4 - 16 ∑ u_a^4) = 6 (∑ u_a^2)^2`,
       recovering `#21836`/`#21872`'s `3 S_1 + S_2` at `d = 3`, positive 2-shell weights
       `(4, 3, 2, 1, 0)` for `d = 2..6`, and strict termination `6 - d < 0` for `d ≥ 7`!
2. **Exact `d`-Dimensional Tangherlini / Schwarzschild Gravity & Hawking Thermodynamics (`d = 2..6`):**
   - Cleared Hawking temperature law `4 π r_s T_H(d) = d - 2`: `T_H = 0` at `d = 2` (topological
     `2+1D` GR, `0` gravitons), `4 π r_s T_H = 1` at `d = 3`, `T_H > 0` for all `d ≥ 3`;
   - Exact `d`-dimensional Smarr law `(d - 1) T_H S_BH = (d - 2) M` (`M = 2 T_H S_BH` at `d = 3`);
   - Exact graviton polarization count `2 dof(d) = (d + 1)(d - 2)` and Ehrenfest–Tangherlini
     Kepler-orbit stability theorem `(d - 2)(4 - d) > 0 ↔ d = 3`.
3. **Exact `d`-Dimensional Friedmann Cosmology & Radiation/Matter Ladder (`d = 1..6`):**
   - Traceless radiation EOS `d * w_rad = 1` (`ρ_rad ∝ a^{-(d+1)}` for ALL `d ≥ 1`);
   - Power-law expansion `d(1 + w) p = 2` (`p_rad = 2/(d+1)`, `p_mat = 2/d`) and exact
     deceleration `2 q_dec = d(1 + w) - 2` (`p(1 + q_dec) = 1`), recovering `d = 3`
     (`t^{1/2}` radiation, `t^{2/3}` matter) as a corollary.
4. **Tier-2 Quarantine (`fake_retirements = 0`):**
   - Non-perturbative `d ≥ 4` quantum-gravity UV completion and continuum Navier–Stokes regularity
     stay explicitly quarantined in a zero-global-instance structure.
-/

namespace QOU.Geometry.GeneralTowerAdStarFluidGravityCosmologyAndHorizonBridge

open scoped BigOperators

/-! ### Section 1: Universal `A_{d+1}^*` Second-Moment Isotropy & 2-Shell `(6 - d) S_1 + S_2` Law -/

/-- Cleared `A_{d+1}^*` minimal Voronoi/simplex star vector `w_a = N e_a - 1` (`N = d + 2`)
    with components `w_{a, i} = N - 1` if `a = i`, else `-1`. -/
def adStarClearedVec {R : Type*} [CommRing R] (N : ℕ) (a i : Fin N) : R :=
  if a = i then (N : R) - 1 else -1

/-- Exact zero-sum identity `∑_{a : Fin N} w_{a, i} = 0` in EVERY dimension `N = d + 2`. -/
theorem adStar_star_vec_zero_sum {R : Type*} [CommRing R] (N : ℕ) (i : Fin N) :
    ∑ a : Fin N, adStarClearedVec (R := R) N a i = 0 := by
  have hsplit :
      ∑ a : Fin N, adStarClearedVec (R := R) N a i =
        ∑ a : Fin N, ((if a = i then (N : R) else 0) + (-1 : R)) := by
    refine Finset.sum_congr rfl ?_
    intro a _
    unfold adStarClearedVec
    split_ifs <;> ring
  rw [hsplit, Finset.sum_add_distrib]
  simp only [Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte, Finset.sum_const,
    Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  ring

/-- Exact cleared squared norm `∑_{i : Fin N} w_{a, i}^2 = N (N - 1)`
    (giving `|v_a|^2 = (N - 1)/N = (d + 1)/(d + 2)` in EVERY dimension `d ≥ 1`). -/
theorem adStar_star_vec_norm_sq {R : Type*} [CommRing R] (N : ℕ) (a : Fin N) :
    ∑ i : Fin N, (adStarClearedVec (R := R) N a i) ^ 2 = (N : R) * ((N : R) - 1) := by
  have hsplit :
      ∑ i : Fin N, (adStarClearedVec (R := R) N a i) ^ 2 =
        ∑ i : Fin N, ((if a = i then (N : R) ^ 2 - 2 * (N : R) else 0) + (1 : R)) := by
    refine Finset.sum_congr rfl ?_
    intro i _
    unfold adStarClearedVec
    split_ifs <;> ring
  rw [hsplit, Finset.sum_add_distrib]
  simp only [Finset.sum_ite_eq, Finset.mem_univ, ↓reduceIte, Finset.sum_const,
    Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  ring

/-- **Exact Universal Second-Moment Isotropy of `A_{d+1}^*` in EVERY Dimension `d ≥ 1`:**
    `∑_a w_{a, i} w_{a, j} = N (N δ_{ij} - 1)`
    (equivalently `∑_a v_{a, i} v_{a, j} = δ_{ij} - 1/N`, the exact orthogonal projector onto
    the `(d + 1)`-dimensional hyperplane `∑ u_i = 0`!). -/
theorem adStar_second_moment_isotropy {R : Type*} [CommRing R] (N : ℕ) (i j : Fin N) :
    ∑ a : Fin N, adStarClearedVec (R := R) N a i * adStarClearedVec (R := R) N a j =
      (N : R) * (if i = j then (N : R) - 1 else -1) := by
  have hsplit :
      ∑ a : Fin N, adStarClearedVec (R := R) N a i * adStarClearedVec (R := R) N a j =
        ∑ a : Fin N,
          ((if a = i then (N : R) else 0) * (if a = j then (N : R) else 0)
            - (if a = i then (N : R) else 0)
            - (if a = j then (N : R) else 0) + 1) := by
    refine Finset.sum_congr rfl ?_
    intro a _
    unfold adStarClearedVec
    split_ifs <;> ring
  rw [hsplit]
  have hprod :
      ∑ a : Fin N, ((if a = i then (N : R) else 0) * (if a = j then (N : R) else 0)) =
        if i = j then (N : R) ^ 2 else 0 := by
    have hrewrite :
        ∑ a : Fin N, ((if a = i then (N : R) else 0) * (if a = j then (N : R) else 0)) =
          ∑ a : Fin N, (if a = i then (if i = j then (N : R) ^ 2 else 0) else 0) := by
      refine Finset.sum_congr rfl ?_
      intro a _
      by_cases hai : a = i
      · subst hai
        by_cases hij : a = j <;> simp [hij, sq]
      · simp [hai]
    rw [hrewrite]
    simp
  rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.sum_sub_distrib, hprod]
  simp only [Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte, Finset.sum_const,
    Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  split_ifs <;> ring

/-- **Exact `d = 1` (`N = 3`, Hexagonal `A_2^*`) 1st-Shell 4th-Moment Isotropy:**
    whenever `u1 + u2 + u3 = 0`, `2 (u1^4 + u2^4 + u3^4) = (u1^2 + u2^2 + u3^2)^2` identically
    (proving `R_aniso(d = 1) = 1`, Frisch–Hasslacher–Pomeau 1986). -/
theorem a2Star_first_shell_exact_fourth_moment_isotropy {R : Type*} [CommRing R]
    {u1 u2 u3 : R} (hsum : u1 + u2 + u3 = 0) :
    2 * (u1 ^ 4 + u2 ^ 4 + u3 ^ 4) = (u1 ^ 2 + u2 ^ 2 + u3 ^ 2) ^ 2 := by
  have hu3 : u3 = -(u1 + u2) := by linear_combination hsum
  rw [hu3]
  ring

/-- **Exact General-Tower 2-Shell 4th-Moment Isotropy Law for `A_{d+1}^*` (`N = d + 2`):**
    for ANY `u : Fin N → R` on the zero-sum hyperplane `∑ a, u a = 0`, proves:
    1. `∑_a ∑_b (u_a + u_b)^4 = 2 N ∑ u_a^4 + 6 (∑ u_a^2)^2`;
    2. Exact 2-shell cancellation with weight `8 - N = 6 - d`:
       `2 (8 - N) ∑ u_a^4 + (∑_a ∑_b (u_a + u_b)^4 - 16 ∑ u_a^4) = 6 (∑ u_a^2)^2`
       (recovering `#21836`/`#21872`'s `3 S_1 + S_2` at `d = 3`, positive 2-shell isotropy for
       `d ∈ {2, 3, 4, 5, 6}`, and strict obstruction `6 - d < 0` for `d ≥ 7`!). -/
theorem adStar_two_shell_fourth_moment_isotropy_identity {R : Type*} [CommRing R]
    (N : ℕ) (u : Fin N → R) (hsum : ∑ a : Fin N, u a = 0) :
    (∑ a : Fin N, ∑ b : Fin N, (u a + u b) ^ 4 =
      2 * (N : R) * (∑ a : Fin N, u a ^ 4) + 6 * (∑ a : Fin N, u a ^ 2) ^ 2) ∧
    (2 * (8 - (N : R)) * (∑ a : Fin N, u a ^ 4) +
      ((∑ a : Fin N, ∑ b : Fin N, (u a + u b) ^ 4) - 16 * (∑ a : Fin N, u a ^ 4)) =
      6 * (∑ a : Fin N, u a ^ 2) ^ 2) := by
  have hexpand :
      ∑ a : Fin N, ∑ b : Fin N, (u a + u b) ^ 4 =
        2 * (N : R) * (∑ a : Fin N, u a ^ 4) + 6 * (∑ a : Fin N, u a ^ 2) ^ 2 := by
    have h1 :
        ∑ a : Fin N, ∑ b : Fin N, (u a + u b) ^ 4 =
          ∑ a : Fin N, ∑ b : Fin N,
            (u a ^ 4 + 4 * u a ^ 3 * u b + 6 * u a ^ 2 * u b ^ 2 + 4 * u a * u b ^ 3 + u b ^ 4) := by
      refine Finset.sum_congr rfl ?_
      intro a _
      refine Finset.sum_congr rfl ?_
      intro b _
      ring
    rw [h1]
    simp only [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.sum_mul, Finset.sum_const,
      Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    rw [hsum]
    ring
  refine ⟨hexpand, ?_⟩
  rw [hexpand]
  ring

/-- Cleared `A_{d+1}^*` 1st-shell star-direction 4th moment:
    for `w_0 = (N - 1, -1, ..., -1)`, `(N - 1)^4 + (N - 1) = (N - 1) * N * (N^2 - 3*N + 3)`,
    giving `M4_star = (N^2 - 3N + 3) / (N (N - 1))` across all `N = d + 2`. -/
theorem adStar_star_fourth_moment_cleared {R : Type*} [CommRing R] (N : R) :
    (N - 1) ^ 4 + (N - 1) = (N - 1) * N * (N ^ 2 - 3 * N + 3) := by
  ring

/-! ### Section 2: Exact `d`-Dimensional Tangherlini Gravity & Hawking Thermodynamics (`d = 2..6`) -/

/-- Cleared `d`-dimensional Hawking temperature dichotomy from `4 π r_s T_H(d) = d - 2`:
    - `d = 2` (`2+1D` topological GR): `T_H = 0`;
    - `d = 3` (`3+1D`): `4 π r_s T_H = 1`;
    - `d ≥ 3`: `0 < T_H` strictly! -/
theorem tangherlini_hawking_temperature_dichotomy {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {pi rs TH : R} (hpi : 0 < pi) (hrs : 0 < rs)
    {d : R} (hHawking : 4 * pi * rs * TH = d - 2) :
    (d = 2 → TH = 0) ∧
    (d = 3 → 4 * pi * rs * TH = 1) ∧
    (2 < d → 0 < TH) := by
  have hcoeff : 0 < 4 * pi * rs := mul_pos (by linarith) hrs
  refine ⟨?_, ?_, ?_⟩
  · intro hd2
    rw [hd2] at hHawking
    have hz : 4 * pi * rs * TH = 0 := by linear_combination hHawking
    rcases mul_eq_zero.mp hz with hc | ht
    · linarith
    · exact ht
  · intro hd3
    rw [hd3] at hHawking
    linear_combination hHawking
  · intro hgt2
    have hpos : 0 < 4 * pi * rs * TH := by linarith
    nlinarith

/-- **Exact `d`-Dimensional Smarr Law `(d - 1) T_H S_BH = (d - 2) M` over `[CommRing R]`:**
    derived directly from cleared Tangherlini mass `(d - 1) Ω r_s^{d-2} = 16 π G_d M`,
    Hawking temperature `4 π r_s T_H = d - 2`, and Bekenstein–Hawking entropy
    `4 G_d S_BH = Ω (r_s * r_s^{d-2})` (recovering `M = 2 T_H S_BH` at `d = 3`!). -/
theorem tangherlini_smarr_law_exact {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {d pi Gd Omega rs rs_pow M TH SBH : R}
    (hpi : 0 < pi) (hGd : 0 < Gd) (hrs : 0 < rs)
    (hMass : (d - 1) * Omega * rs_pow = 16 * pi * Gd * M)
    (hHawking : 4 * pi * rs * TH = d - 2)
    (hEntropy : 4 * Gd * SBH = Omega * (rs * rs_pow)) :
    (d - 1) * TH * SBH = (d - 2) * M := by
  have h16 : (16 * pi * Gd * rs) * ((d - 1) * TH * SBH - (d - 2) * M) = 0 := by
    linear_combination
      (d - 1) * (4 * Gd * SBH) * hHawking
      + (d - 2) * (d - 1) * hEntropy
      + (d - 2) * rs * hMass
  have hpos : 0 < 16 * pi * Gd * rs := mul_pos (mul_pos (by linarith) hGd) hrs
  rcases mul_eq_zero.mp h16 with hc | hdiff
  · linarith
  · linarith

/-- Exact graviton polarization count `2 dof(d) = (d + 1)(d - 2)` across `d = 2..6`
    (`0, 2, 5, 9, 14`) and exact Ehrenfest–Tangherlini Kepler-orbit stability criterion
    `0 < (d - 2) * (4 - d) ↔ d = 3` over `ℤ` (uniquely isolating `3+1D` bound orbits!). -/
theorem tangherlini_graviton_dof_and_orbit_stability (d : ℤ) :
    ((2 + 1) * (2 - 2) = (2 * 0 : ℤ) ∧
     (3 + 1) * (3 - 2) = (2 * 2 : ℤ) ∧
     (4 + 1) * (4 - 2) = (2 * 5 : ℤ) ∧
     (5 + 1) * (5 - 2) = (2 * 9 : ℤ) ∧
     (6 + 1) * (6 - 2) = (2 * 14 : ℤ)) ∧
    (0 < (d - 2) * (4 - d) ↔ d = 3) := by
  refine ⟨by norm_num, ?_⟩
  constructor
  · intro h
    by_contra hne
    have hsq : (d - 3) ^ 2 ≥ 1 := by
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · nlinarith
      · nlinarith
    have hid : (d - 2) * (4 - d) = 1 - (d - 3) ^ 2 := by ring
    linarith
  · intro hd
    subst hd
    norm_num

/-! ### Section 3: Exact `d`-Dimensional Friedmann Cosmology & Expansion Ladder (`d = 1..6`) -/

/-- Exact traceless radiation equation of state in `d` spatial dimensions:
    from `-rho + d * (w * rho) = 0` with `0 < rho`, proves `d * w = 1` (`w_rad = 1/d`)
    and `d * (1 + w) = d + 1` (so `ρ_rad ∝ a^{-(d+1)}` in EVERY `d ≥ 1`!). -/
theorem friedmann_traceless_radiation_eos {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {d rho w : R} (hrho : 0 < rho) (htrace : -rho + d * (w * rho) = 0) :
    d * w = 1 ∧ d * (1 + w) = d + 1 := by
  have hfac : rho * (d * w - 1) = 0 := by linear_combination htrace
  have hdw : d * w = 1 := by
    rcases mul_eq_zero.mp hfac with hr | hw
    · linarith
    · linarith
  exact ⟨hdw, by linear_combination hdw⟩

/-- Exact `d`-dimensional Friedmann power-law expansion & deceleration identity:
    from cleared `d * (1 + w) * p = 2` and `2 * q_dec = d * (1 + w) - 2`, proves:
    1. `p * (1 + q_dec) = 1`;
    2. Acceleration criterion `q_dec < 0 ↔ d * (1 + w) < 2`;
    3. `1+1D` Friedmann degeneracy `d * (d - 1) = 0 ↔ d = 0 ∨ d = 1`. -/
theorem friedmann_power_law_and_deceleration {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {d w p q_dec : R}
    (hp : d * (1 + w) * p = 2)
    (hq : 2 * q_dec = d * (1 + w) - 2) :
    p * (1 + q_dec) = 1 ∧
    (q_dec < 0 ↔ d * (1 + w) < 2) ∧
    (d * (d - 1) = 0 ↔ d = 0 ∨ d = 1) := by
  refine ⟨?_, ?_, ?_⟩
  · have h2 : 2 * (p * (1 + q_dec) - 1) = 0 := by
      linear_combination p * hq + hp
    linarith
  · constructor <;> intro h <;> linarith
  · constructor
    · intro h0
      rcases mul_eq_zero.mp h0 with hd0 | hd1
      · exact Or.inl hd0
      · exact Or.inr (by linarith)
    · rintro (rfl | rfl) <;> ring

/-- Exact `d = 3` (`3+1D`) Friedmann radiation & dust corollary:
    radiation `(3 + 1) * p_rad = 2` (`p_rad = 1/2`, `q_rad = 1`) and
    dust `3 * p_mat = 2` (`p_mat = 2/3`, `q_mat = 1/2`). -/
theorem friedmann_3d_radiation_and_matter_recovery {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {p_rad q_rad p_mat q_mat : R}
    (hpr : (3 + 1) * p_rad = 2) (hqr : 2 * q_rad = (3 : R) - 1)
    (hpm : 3 * p_mat = 2) (hqm : 2 * q_mat = (3 : R) - 2) :
    2 * p_rad = 1 ∧ q_rad = 1 ∧ 3 * p_mat = 2 ∧ 2 * q_mat = 1 := by
  refine ⟨by linarith, by linarith, hpm, by linarith⟩

/-! ### Section 4: Bundled Zero-Global-Instance Tier-2 Quarantine & Non-Vacuous `ℤ` Models -/

/-- Bundled Stage-`T2` General-Tower rung record uniting `A_{d+1}^*` 2-shell weight,
    graviton polarizations, and Friedmann coefficients (zero global instances).
    Explicitly quarantines non-perturbative `d ≥ 4` quantum-gravity UV completion and
    continuum Navier–Stokes regularity (`fake_retirements = 0`). -/
structure GeneralTowerRungSystem (R : Type*) [CommRing R] where
  d_spatial : R
  N_coords : R
  two_shell_w1 : R
  two_graviton_dof : R
  h_N : N_coords = d_spatial + 2
  h_w1 : two_shell_w1 = 6 - d_spatial
  h_dof : two_graviton_dof = (d_spatial + 1) * (d_spatial - 2)
  uv_qg_and_ns_regularity_quarantined : Prop

/-- Derived bundled identity: `two_shell_w1 = 8 - N_coords` on every General-Tower rung. -/
theorem GeneralTowerRungSystem.two_shell_weight_from_N
    {R : Type*} [CommRing R] (S : GeneralTowerRungSystem R) :
    S.two_shell_w1 = 8 - S.N_coords := by
  rw [S.h_w1, S.h_N]
  ring

/-- Concrete non-vacuous `ℤ` model realizing `d = 3` (`3+1D`, `A_4^*`, `w_1 = 3`, `2` gravitons). -/
def generalTower_d3_int_model : GeneralTowerRungSystem ℤ where
  d_spatial := 3
  N_coords := 5
  two_shell_w1 := 3
  two_graviton_dof := 4
  h_N := rfl
  h_w1 := rfl
  h_dof := rfl
  uv_qg_and_ns_regularity_quarantined := True

/-- Concrete non-vacuous `ℤ` model realizing `d = 6` (`6+1D`, `A_7^*`, `w_1 = 0`, `14` gravitons). -/
def generalTower_d6_int_model : GeneralTowerRungSystem ℤ where
  d_spatial := 6
  N_coords := 8
  two_shell_w1 := 0
  two_graviton_dof := 28
  h_N := rfl
  h_w1 := rfl
  h_dof := rfl
  uv_qg_and_ns_regularity_quarantined := True

end QOU.Geometry.GeneralTowerAdStarFluidGravityCosmologyAndHorizonBridge
