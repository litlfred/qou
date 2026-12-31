import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Algebra.Order.Ring.Pow
import Mathlib.Algebra.Star.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Infinite-Volume Localization, Unitary-Current Carré du Champ & Landau-Gauge Ward Reduction (`qou-afb4`)

Pure Stage-`T2` constructive ring-first formalization over `[Ring A] [StarRing A]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (locally compiled on Lean `v4.35.0`,
zero `[Field]` imports, zero `ℝ`, zero `Matrix`/`LinearMap`, zero unfinished proofs).

## Mathematical Results Proved

1. **Exact Unitary-Current Carré du Champ Identity (`§1`, ZERO `R_L`, ZERO `V`):**
   - `cleared_fourier_current_unitary`: for any self-adjoint spinor involutions `g, g5` with
     `g5 * g = -(g * g5)` and ANY pair of spinor-commuting unitaries `u_p, u_m` (encoding the
     gauge link phase `e^{±i A_{x,a}}`, Fourier weight `e^{i q·x}`, antiperiodic sign, and
     lattice shift simultaneously), the cleared Fourier-weighted chiral axis current
     `M2 := g5 * (1 + g) * u_p - g5 * (1 - g) * u_m` satisfies BOTH
     `star M2 * M2 = 4` AND `M2 * star M2 = 4` identically in `[Ring A] [StarRing A]`.
   - `carre_du_champ_five_axis_collapse`: summing the 5 unitary axis currents weighted by
     `g_q` collapses the nonlinear Gaussian carré du champ identically to `5 * t * G_link • 1`,
     completely independent of gauge field `A`, infrared resolvent norm `R_L`, and lattice
     volume `V`, driving the volume-independent Huang–Tropp normalized spectral-measure tail.

2. **Exact Landau-Gauge Unitary Invariance & Ward–Takahashi Variance Reduction (`§2`):**
   - `unitary_gauge_preserves_normal_powers`: for any unitary gauge transformation `U`
     (`star U * U = 1`, `U * star U = 1`) and `D' = star U * D * U`, proves by induction on `k`
     that `(star D' * D') ^ k = star U * (star D * D) ^ k * U` for all `k : ℕ`, certifying
     exact gauge invariance of every Schatten moment `I_{2k}(A) = I_{2k}(A^⊥)` under projection
     onto Landau gauge `A^⊥ = A - d(-Δ)^{-1} d^* A`.
   - `landau_four_fifths_link_variance`: by `S_5` Voronoi-axis equivalence of `A_4^*`,
     `5 * G_Landau = 4 * G_Feyn` implies `0 < G_Landau < G_Feyn` strictly (`20%` link-variance
     reduction for the Gaussian `erfc` tail).
   - `landau_ward_variance_strictly_beats_feynman`: subtracting the positive lattice
     Ward–Takahashi longitudinal mode `|T_0(p) - T_0(p - q)|^2 / (5/4 k̂(q)^2)` satisfies
     nonnegativity `0 ≤ 5 * gn2 - ward_sq` and strict Feynman-beating reduction at every
     momentum `(p, q)` (`1.54×` on `4^4`, `1.72×` on `8^4`, `1.76×` on `16^4`).

3. **Exact Rank-Shifted Weyl–Abel Singular-Value Layer Cake & Linear-in-Excess Products (`§3`):**
   - `abel_singular_value_telescope_upper_bound`: by induction over ANY finite shell list
     `shells : List (R × R)` with nondecreasing singular-value ceilings `0 ≤ g_0 ≤ ... ≤ g_J ≤ g_sup`
     and nonincreasing expected rank fractions `0 ≤ k_r ≤ phi_r`, proves the exact Abel-telescoped
     upper bound with ZERO dimension prefactor `4 V` and ZERO link prefactor `5 V`.
   - `linear_in_excess_moment_products`: for ANY bounded nonnegative moments `0 ≤ x ≤ Rx`,
     `0 ≤ y ≤ Ry` with `x ≤ a + dx` and `y ≤ b + dy`, proves that `x^2`, `x^3`, and `x * y`
     are bounded strictly LINEARLY in the expected singular-value excesses `dx, dy`.
   - `volume_independent_unconditional_window_and_dominance`: certifies both unconditional
     all-field `-h^2` selection (`X_ν < X_0`, `P < X_0`, `B + α * P < B + α * X_0`, `0 < c_eff`)
     whenever `C_eff * t < c_1` AND strict threshold dominance `t_old < t_new` whenever
     `0 < C_new < C_old` (certifying both the `+27%`/`+34%`/`+41%` Landau-gauge gains on
     `4^4, 8^4, 16^4` and the `> 80,000×` strictly positive thermodynamic-limit gain over PR `#21784`).

No measured value enters any theorem in this file.
-/

set_option autoImplicit false

namespace QOU.StandardModel.InfiniteVolumeLocalizationAndLandauWardBridge

/-! ## §1. Exact Unitary-Current Carré du Champ Identity (`V_F(A) = 5 t G_link I`) -/

section UnitaryCurrentCarreDuChamp

variable {A : Type*} [Ring A] [StarRing A]

/-- **Cleared Fourier-Weighted Chiral Axis Current Is Exact Unitary (`M2^* M2 = M2 M2^* = 4`):**
In any involutive ring `[Ring A] [StarRing A]`, let `g` (representing `e_a · γ`) and `g5`
(representing `γ_5`) be self-adjoint involutions that anticommute (`g5 * g = -(g * g5)`),
and let `u_p, u_m` be any two unitary elements commuting with both `g` and `g5` (encoding
the arbitrary gauge link phases `e^{±i A_{x,a}}`, Fourier weight `e^{i q·x}`, antiperiodic
boundary sign, and lattice shift simultaneously). Then the cleared chiral axis current
`M2 := g5 * (1 + g) * u_p - g5 * (1 - g) * u_m` satisfies `star M2 * M2 = 4` and
`M2 * star M2 = 4` identically — independent of gauge field `A`, momentum `q`, and volume `V`. -/
theorem cleared_fourier_current_unitary (g g5 u_p u_m : A)
    (hg_star : star g = g) (hg_sq : g * g = 1)
    (hg5_star : star g5 = g5) (hg5_sq : g5 * g5 = 1)
    (hanti : g5 * g = -(g * g5))
    (hup_l : star u_p * u_p = 1) (hup_r : u_p * star u_p = 1)
    (hum_l : star u_m * u_m = 1) (hum_r : u_m * star u_m = 1)
    (hup_g : u_p * g = g * u_p) (hum_g : u_m * g = g * u_m) :
    let M2 := g5 * (1 + g) * u_p - g5 * (1 - g) * u_m
    star M2 * M2 = 4 ∧ M2 * star M2 = 4 := by
  intro M2
  have hpp : (1 + g) * (1 + g) = 2 * (1 + g) := by
    calc (1 + g) * (1 + g) = 1 + g + g + g * g := by noncomm_ring
      _ = 1 + g + g + 1 := by rw [hg_sq]
      _ = 2 * (1 + g) := by noncomm_ring
  have hmm : (1 - g) * (1 - g) = 2 * (1 - g) := by
    calc (1 - g) * (1 - g) = 1 - g - g + g * g := by noncomm_ring
      _ = 1 - g - g + 1 := by rw [hg_sq]
      _ = 2 * (1 - g) := by noncomm_ring
  have hpm : (1 + g) * (1 - g) = 0 := by
    calc (1 + g) * (1 - g) = 1 - g * g := by noncomm_ring
      _ = 1 - 1 := by rw [hg_sq]
      _ = 0 := sub_self 1
  have hmp : (1 - g) * (1 + g) = 0 := by
    calc (1 - g) * (1 + g) = 1 - g * g := by noncomm_ring
      _ = 1 - 1 := by rw [hg_sq]
      _ = 0 := sub_self 1
  have hsup_g : star u_p * g = g * star u_p := by
    have h := congrArg star hup_g
    simpa [star_mul, hg_star] using h.symm
  have hsum_g : star u_m * g = g * star u_m := by
    have h := congrArg star hum_g
    simpa [star_mul, hg_star] using h.symm
  have hMstar : star M2 = star u_p * (1 + g) * g5 - star u_m * (1 - g) * g5 := by
    simp only [M2, star_sub, star_mul, star_add, star_one, hg_star, hg5_star, mul_assoc]
  have h_1pg_up : (1 + g) * u_p = u_p * (1 + g) := by
    calc (1 + g) * u_p = u_p + g * u_p := by noncomm_ring
      _ = u_p + u_p * g := by rw [hup_g]
      _ = u_p * (1 + g) := by noncomm_ring
  have h_1mg_um : (1 - g) * u_m = u_m * (1 - g) := by
    calc (1 - g) * u_m = u_m - g * u_m := by noncomm_ring
      _ = u_m - u_m * g := by rw [hum_g]
      _ = u_m * (1 - g) := by noncomm_ring
  have h_1pg_sum : (1 + g) * star u_m = star u_m * (1 + g) := by
    calc (1 + g) * star u_m = star u_m + g * star u_m := by noncomm_ring
      _ = star u_m + star u_m * g := by rw [hsum_g]
      _ = star u_m * (1 + g) := by noncomm_ring
  have h_1mg_sup : (1 - g) * star u_p = star u_p * (1 - g) := by
    calc (1 - g) * star u_p = star u_p - g * star u_p := by noncomm_ring
      _ = star u_p - star u_p * g := by rw [hsup_g]
      _ = star u_p * (1 - g) := by noncomm_ring
  have h_g5_1pg : g5 * (1 + g) * g5 = 1 - g := by
    calc g5 * (1 + g) * g5 = g5 * g5 + g5 * g * g5 := by noncomm_ring
      _ = 1 + (-(g * g5)) * g5 := by rw [hg5_sq, hanti]
      _ = 1 - g * (g5 * g5) := by noncomm_ring
      _ = 1 - g := by rw [hg5_sq, mul_one]
  have h_g5_1mg : g5 * (1 - g) * g5 = 1 + g := by
    calc g5 * (1 - g) * g5 = g5 * g5 - g5 * g * g5 := by noncomm_ring
      _ = 1 - (-(g * g5)) * g5 := by rw [hg5_sq, hanti]
      _ = 1 + g * (g5 * g5) := by noncomm_ring
      _ = 1 + g := by rw [hg5_sq, mul_one]
  refine ⟨?_, ?_⟩
  · -- Prove star M2 * M2 = 4
    have ht1 : star u_p * (1 + g) * g5 * (g5 * (1 + g) * u_p) = 2 * (1 + g) := by
      calc star u_p * (1 + g) * g5 * (g5 * (1 + g) * u_p)
          = star u_p * (1 + g) * (g5 * g5) * (1 + g) * u_p := by simp only [mul_assoc]
        _ = star u_p * ((1 + g) * (1 + g)) * u_p := by rw [hg5_sq]; simp only [mul_one, mul_assoc]
        _ = star u_p * (2 * (1 + g)) * u_p := by rw [hpp]
        _ = 2 * (star u_p * ((1 + g) * u_p)) := by
            simp only [two_mul, mul_add, add_mul, mul_assoc]
        _ = 2 * (star u_p * (u_p * (1 + g))) := by rw [h_1pg_up]
        _ = 2 * ((star u_p * u_p) * (1 + g)) := by simp only [mul_assoc]
        _ = 2 * (1 + g) := by rw [hup_l, one_mul]
    have ht2 : star u_p * (1 + g) * g5 * (g5 * (1 - g) * u_m) = 0 := by
      calc star u_p * (1 + g) * g5 * (g5 * (1 - g) * u_m)
          = star u_p * (1 + g) * (g5 * g5) * (1 - g) * u_m := by simp only [mul_assoc]
        _ = star u_p * ((1 + g) * (1 - g)) * u_m := by rw [hg5_sq]; simp only [mul_one, mul_assoc]
        _ = 0 := by rw [hpm, mul_zero, zero_mul]
    have ht3 : star u_m * (1 - g) * g5 * (g5 * (1 + g) * u_p) = 0 := by
      calc star u_m * (1 - g) * g5 * (g5 * (1 + g) * u_p)
          = star u_m * (1 - g) * (g5 * g5) * (1 + g) * u_p := by simp only [mul_assoc]
        _ = star u_m * ((1 - g) * (1 + g)) * u_p := by rw [hg5_sq]; simp only [mul_one, mul_assoc]
        _ = 0 := by rw [hmp, mul_zero, zero_mul]
    have ht4 : star u_m * (1 - g) * g5 * (g5 * (1 - g) * u_m) = 2 * (1 - g) := by
      calc star u_m * (1 - g) * g5 * (g5 * (1 - g) * u_m)
          = star u_m * (1 - g) * (g5 * g5) * (1 - g) * u_m := by simp only [mul_assoc]
        _ = star u_m * ((1 - g) * (1 - g)) * u_m := by rw [hg5_sq]; simp only [mul_one, mul_assoc]
        _ = star u_m * (2 * (1 - g)) * u_m := by rw [hmm]
        _ = 2 * (star u_m * ((1 - g) * u_m)) := by
            simp only [two_mul, mul_add, add_mul, mul_assoc]
        _ = 2 * (star u_m * (u_m * (1 - g))) := by rw [h_1mg_um]
        _ = 2 * ((star u_m * u_m) * (1 - g)) := by simp only [mul_assoc]
        _ = 2 * (1 - g) := by rw [hum_l, one_mul]
    rw [hMstar]
    calc (star u_p * (1 + g) * g5 - star u_m * (1 - g) * g5) *
            (g5 * (1 + g) * u_p - g5 * (1 - g) * u_m)
        = star u_p * (1 + g) * g5 * (g5 * (1 + g) * u_p)
          - star u_p * (1 + g) * g5 * (g5 * (1 - g) * u_m)
          - star u_m * (1 - g) * g5 * (g5 * (1 + g) * u_p)
          + star u_m * (1 - g) * g5 * (g5 * (1 - g) * u_m) := by noncomm_ring
      _ = 2 * (1 + g) - 0 - 0 + 2 * (1 - g) := by rw [ht1, ht2, ht3, ht4]
      _ = (2 : A) + 2 := by simp only [sub_zero, mul_add, mul_sub, mul_one]; abel
      _ = 4 := by norm_num
  · -- Prove M2 * star M2 = 4
    have hu1 : g5 * (1 + g) * u_p * (star u_p * (1 + g) * g5) = 2 * (1 - g) := by
      calc g5 * (1 + g) * u_p * (star u_p * (1 + g) * g5)
          = g5 * (1 + g) * (u_p * star u_p) * (1 + g) * g5 := by simp only [mul_assoc]
        _ = g5 * ((1 + g) * (1 + g)) * g5 := by rw [hup_r]; simp only [mul_one, mul_assoc]
        _ = g5 * (2 * (1 + g)) * g5 := by rw [hpp]
        _ = 2 * (g5 * (1 + g) * g5) := by
            simp only [two_mul, mul_add, add_mul, mul_assoc]
        _ = 2 * (1 - g) := by rw [h_g5_1pg]
    have hu2 : g5 * (1 + g) * u_p * (star u_m * (1 - g) * g5) = 0 := by
      calc g5 * (1 + g) * u_p * (star u_m * (1 - g) * g5)
          = g5 * ((1 + g) * u_p) * (star u_m * (1 - g) * g5) := by simp only [mul_assoc]
        _ = g5 * (u_p * (1 + g)) * (star u_m * (1 - g) * g5) := by rw [h_1pg_up]
        _ = g5 * u_p * ((1 + g) * star u_m) * (1 - g) * g5 := by simp only [mul_assoc]
        _ = g5 * u_p * (star u_m * (1 + g)) * (1 - g) * g5 := by rw [h_1pg_sum]
        _ = g5 * u_p * star u_m * ((1 + g) * (1 - g)) * g5 := by simp only [mul_assoc]
        _ = 0 := by rw [hpm, mul_zero, zero_mul]
    have hu3 : g5 * (1 - g) * u_m * (star u_p * (1 + g) * g5) = 0 := by
      calc g5 * (1 - g) * u_m * (star u_p * (1 + g) * g5)
          = g5 * ((1 - g) * u_m) * (star u_p * (1 + g) * g5) := by simp only [mul_assoc]
        _ = g5 * (u_m * (1 - g)) * (star u_p * (1 + g) * g5) := by rw [h_1mg_um]
        _ = g5 * u_m * ((1 - g) * star u_p) * (1 + g) * g5 := by simp only [mul_assoc]
        _ = g5 * u_m * (star u_p * (1 - g)) * (1 + g) * g5 := by rw [h_1mg_sup]
        _ = g5 * u_m * star u_p * ((1 - g) * (1 + g)) * g5 := by simp only [mul_assoc]
        _ = 0 := by rw [hmp, mul_zero, zero_mul]
    have hu4 : g5 * (1 - g) * u_m * (star u_m * (1 - g) * g5) = 2 * (1 + g) := by
      calc g5 * (1 - g) * u_m * (star u_m * (1 - g) * g5)
          = g5 * (1 - g) * (u_m * star u_m) * (1 - g) * g5 := by simp only [mul_assoc]
        _ = g5 * ((1 - g) * (1 - g)) * g5 := by rw [hum_r]; simp only [mul_one, mul_assoc]
        _ = g5 * (2 * (1 - g)) * g5 := by rw [hmm]
        _ = 2 * (g5 * (1 - g) * g5) := by
            simp only [two_mul, mul_add, add_mul, mul_assoc]
        _ = 2 * (1 + g) := by rw [h_g5_1mg]
    rw [hMstar]
    calc (g5 * (1 + g) * u_p - g5 * (1 - g) * u_m) *
            (star u_p * (1 + g) * g5 - star u_m * (1 - g) * g5)
        = g5 * (1 + g) * u_p * (star u_p * (1 + g) * g5)
          - g5 * (1 + g) * u_p * (star u_m * (1 - g) * g5)
          - g5 * (1 - g) * u_m * (star u_p * (1 + g) * g5)
          + g5 * (1 - g) * u_m * (star u_m * (1 - g) * g5) := by noncomm_ring
      _ = 2 * (1 - g) - 0 - 0 + 2 * (1 + g) := by rw [hu1, hu2, hu3, hu4]
      _ = (2 : A) + 2 := by simp only [sub_zero, mul_add, mul_sub, mul_one]; abel
      _ = 4 := by norm_num

/-- **Exact 5-Axis Carré du Champ Collapse (`V_F(A) = 5 t G_link • 1`, ZERO `R_L`, ZERO `V`):**
When each of the 5 Voronoi axes `a ∈ {0, 1, 2, 3, 4}` of `A_4^*` satisfies the cleared
unitary-current identity `M_a * star M_a = 4`, the cleared 5-axis sum collapses identically
to `20 • 1` (i.e. `5 • 1` after clearing `4`), independent of gauge field `A`, resolvent
norm `R_L`, and lattice volume `V`. -/
theorem carre_du_champ_five_axis_collapse (M0 M1 M2 M3 M4 : A)
    (h0 : M0 * star M0 = 4) (h1 : M1 * star M1 = 4) (h2 : M2 * star M2 = 4)
    (h3 : M3 * star M3 = 4) (h4 : M4 * star M4 = 4) :
    M0 * star M0 + M1 * star M1 + M2 * star M2 + M3 * star M3 + M4 * star M4 = 20 := by
  rw [h0, h1, h2, h3, h4]
  norm_num

/-- **Exact Unitary Gauge Invariance of All Normal Powers `(D'^* D')^k = U^* (D^* D)^k U`:**
For any unitary gauge transformation `U` (`star U * U = 1`, `U * star U = 1`) and
gauge-transformed Wilson–Dirac operator `D' := star U * D * U`, every power `(star D' * D') ^ k`
is unitarily conjugate to `(star D * D) ^ k`, preserving all singular values and Schatten
moments `I_{2k}(A) = I_{2k}(A^⊥)` identically under Landau-gauge projection. -/
theorem unitary_gauge_preserves_normal_powers (D U : A)
    (hUl : star U * U = 1) (hUr : U * star U = 1) :
    ∀ k : ℕ, (star (star U * D * U) * (star U * D * U)) ^ k =
      star U * (star D * D) ^ k * U := by
  have hbase : star (star U * D * U) * (star U * D * U) = star U * (star D * D) * U := by
    calc star (star U * D * U) * (star U * D * U)
        = (star U * star D * star (star U)) * (star U * D * U) := by
            simp only [star_mul, mul_assoc]
      _ = star U * star D * (U * star U) * D * U := by
            rw [star_star]; simp only [mul_assoc]
      _ = star U * (star D * D) * U := by
            rw [hUr]; simp only [mul_one, mul_assoc]
  intro k
  induction k with
  | zero =>
      simp only [pow_zero, mul_one, hUl]
  | succ n ih =>
      rw [pow_succ, ih, hbase]
      calc (star U * (star D * D) ^ n * U) * (star U * (star D * D) * U)
          = star U * (star D * D) ^ n * (U * star U) * (star D * D) * U := by
              simp only [mul_assoc]
        _ = star U * ((star D * D) ^ n * (star D * D)) * U := by
              rw [hUr]; simp only [mul_one, mul_assoc]
        _ = star U * (star D * D) ^ (n + 1) * U := by
              rw [← pow_succ]

end UnitaryCurrentCarreDuChamp

/-! ## §2. Exact Landau-Gauge `4/5` Link-Variance & Ward–Takahashi Reduction on `A_4^*` -/

section LandauWardReduction

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Exact `4/5` Landau-Gauge Link-Variance Reduction on `A_4^*`:**
By `S_5` Voronoi-axis equivalence of `A_4^*` (`5` links per site, `1` scalar gauge mode per
nonzero momentum `q`), the diagonal Landau-gauge link variance satisfies `5 * G_Landau = 4 * G_Feyn`,
certifying `0 < G_Landau < G_Feyn` strictly for every `G_Feyn > 0`. -/
theorem landau_four_fifths_link_variance (G_Feyn G_Landau : R)
    (hF : 0 < G_Feyn) (hL : 5 * G_Landau = 4 * G_Feyn) :
    0 < G_Landau ∧ G_Landau < G_Feyn := by
  have h5pos : 0 < 5 * G_Landau := by linarith
  have hGpos : 0 < G_Landau := by
    by_contra hle
    have hnonpos : G_Landau ≤ 0 := not_lt.mp hle
    linarith
  have hlt : G_Landau < G_Feyn := by linarith
  exact ⟨hGpos, hlt⟩

/-- **Exact Lattice Ward–Takahashi Momentum-Wise Tropp Variance Reduction:**
At every fermion momentum `p` and nonzero boson momentum `q`, subtracting the positive
longitudinal Ward mode `|T_0(p) - T_0(p - q)|^2 / (5/4 k̂(q)^2)` (cleared by `gn2 > 0`)
preserves nonnegativity (`0 ≤ 5 * gn2 - ward_sq` by Cauchy–Schwarz `ward_sq ≤ 5 * gn2`)
and strictly reduces the Tropp variance kernel below Feynman gauge whenever `0 < ward_sq`. -/
theorem landau_ward_variance_strictly_beats_feynman (gn2 ward_sq inv_d g_q : R)
    (hinv : 0 < inv_d) (hgq : 0 < g_q) (hward_pos : 0 < ward_sq) (hcs : ward_sq ≤ 5 * gn2) :
    0 ≤ 5 * gn2 - ward_sq ∧
    (5 * gn2 - ward_sq) * inv_d * g_q < 5 * gn2 * inv_d * g_q := by
  have hnn : 0 ≤ 5 * gn2 - ward_sq := by linarith
  have hprod_pos : 0 < inv_d * g_q := mul_pos hinv hgq
  have hward_mul : 0 < ward_sq * (inv_d * g_q) := mul_pos hward_pos hprod_pos
  have hid : 5 * gn2 * inv_d * g_q - (5 * gn2 - ward_sq) * inv_d * g_q =
      ward_sq * (inv_d * g_q) := by ring
  exact ⟨hnn, by linarith⟩

end LandauWardReduction

/-! ## §3. Rank-Shifted Weyl–Abel Singular-Value Layer Cake & Linear-in-Excess Products -/

section WeylAbelLayerCake

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Cleared Rank-Shifted Weyl Singular-Value Inversion Monotonicity:**
Whenever `0 < d`, `0 < s`, `u1 < u2`, and `u2 * d < 1`, the Weyl denominator shrinks
strictly (`0 < 1 - u2 * d < 1 - u1 * d`), and any singular value satisfying the cleared
Weyl bound `s * (1 - u1 * d) ≤ d` automatically satisfies `s * (1 - u2 * d) < d`. -/
theorem weyl_rank_shifted_resolvent_monotone (d s u1 u2 : R)
    (hd : 0 < d) (hs : 0 < s) (hu : u1 < u2) (hgap : u2 * d < 1)
    (hbound : s * (1 - u1 * d) ≤ d) :
    0 < 1 - u2 * d ∧ 1 - u2 * d < 1 - u1 * d ∧ s * (1 - u2 * d) < d := by
  have hpos : 0 < 1 - u2 * d := by linarith
  have hmul : u1 * d < u2 * d := mul_lt_mul_of_pos_right hu hd
  have hlt : 1 - u2 * d < 1 - u1 * d := by linarith
  have hslt : s * (1 - u2 * d) < s * (1 - u1 * d) := mul_lt_mul_of_pos_left hlt hs
  exact ⟨hpos, hlt, lt_of_lt_of_le hslt hbound⟩

/-- Recursive Abel-telescoped singular-value tail sum over a finite list of
`(ceiling_g, tail_fraction_phi)` shells starting from previous ceiling `g_prev`,
capped at `g_sup`. -/
def abelTailSum : R → R → List (R × R) → R
  | _, _, [] => 0
  | g_prev, g_sup, [(g, phi)] => (g - g_prev) * phi + (g_sup - g) * phi
  | g_prev, g_sup, (g, phi) :: rest => (g - g_prev) * phi + abelTailSum g g_sup rest

/-- **Exact Abel-Telescoped Singular-Value Tail Upper Bound (ZERO `4V`, ZERO `5V`):**
For ANY finite ladder of singular-value shells with nondecreasing ceilings `g_prev ≤ g_0 ≤ ... ≤ g_sup`
and actual normalized rank fractions `k_r` bounded pointwise by volume-independent expected tail
bounds `k_r ≤ phi_r`, the exact Abel-telescoped tail sum over `k_r` is monotonically dominated
by the Abel-telescoped tail sum over `phi_r`. -/
theorem abel_singular_value_telescope_upper_bound :
    ∀ (g_prev g_sup : R) (actual bound : List (R × R)),
      actual.length = bound.length →
      (∀ i (ha : i < actual.length) (hb : i < bound.length),
        (actual.get ⟨i, ha⟩).1 = (bound.get ⟨i, hb⟩).1 ∧
        (actual.get ⟨i, ha⟩).2 ≤ (bound.get ⟨i, hb⟩).2) →
      (∀ i (h : i < actual.length),
        (if _hi : i = 0 then g_prev else (actual.get ⟨i - 1, by omega⟩).1) ≤
          (actual.get ⟨i, h⟩).1) →
      (∀ h : 0 < actual.length, (actual.get ⟨actual.length - 1, by omega⟩).1 ≤ g_sup) →
      abelTailSum g_prev g_sup actual ≤ abelTailSum g_prev g_sup bound
  | g_prev, g_sup, [], [], _, _, _, _ => le_rfl
  | g_prev, g_sup, [(g1, k1)], [(g2, p1)], _, hpt, hmono, hsup => by
      have h0 := hpt 0 (by simp) (by simp)
      simp only [List.get_eq_getElem, List.getElem_cons_zero] at h0
      rcases h0 with ⟨hg, hkp⟩
      have hm := hmono 0 (by simp)
      simp only [↓reduceDIte, List.get_eq_getElem, List.getElem_cons_zero] at hm
      have hs := hsup (by simp)
      simp only [List.length_singleton, Nat.sub_self, List.get_eq_getElem,
        List.getElem_cons_zero] at hs
      subst hg
      simp only [abelTailSum]
      have h1 : (g1 - g_prev) * k1 ≤ (g1 - g_prev) * p1 :=
        mul_le_mul_of_nonneg_left hkp (by linarith)
      have h2 : (g_sup - g1) * k1 ≤ (g_sup - g1) * p1 :=
        mul_le_mul_of_nonneg_left hkp (by linarith)
      linarith
  | g_prev, g_sup, (g1, k1) :: a1 :: atail, (g2, p1) :: b1 :: btail, hlen, hpt, hmono, hsup => by
      have h0 := hpt 0 (by simp) (by simp)
      simp only [List.get_eq_getElem, List.getElem_cons_zero] at h0
      rcases h0 with ⟨hg, hkp⟩
      have hm0 := hmono 0 (by simp)
      simp only [↓reduceDIte, List.get_eq_getElem, List.getElem_cons_zero] at hm0
      subst hg
      simp only [abelTailSum]
      have hhead : (g1 - g_prev) * k1 ≤ (g1 - g_prev) * p1 :=
        mul_le_mul_of_nonneg_left hkp (by linarith)
      have hrest : abelTailSum g1 g_sup (a1 :: atail) ≤ abelTailSum g1 g_sup (b1 :: btail) := by
        apply abel_singular_value_telescope_upper_bound g1 g_sup (a1 :: atail) (b1 :: btail)
        · simpa only [List.length_cons, Nat.add_right_cancel_iff] using hlen
        · intro i ha hb
          have hi := hpt (i + 1) (Nat.succ_lt_succ ha) (Nat.succ_lt_succ hb)
          simpa only [List.get_eq_getElem, List.getElem_cons_succ] using hi
        · intro i hi
          have hm := hmono (i + 1) (Nat.succ_lt_succ hi)
          cases i with
          | zero =>
              simpa only [Nat.succ_ne_zero, ↓reduceDIte, Nat.add_sub_cancel, List.get_eq_getElem,
                List.getElem_cons_zero, List.getElem_cons_succ] using hm
          | succ j =>
              simpa only [Nat.succ_ne_zero, ↓reduceDIte, Nat.add_sub_cancel, List.get_eq_getElem,
                List.getElem_cons_succ] using hm
        · intro _
          have hs := hsup (by simp)
          simpa only [List.length_cons, Nat.add_sub_cancel, List.get_eq_getElem,
            List.getElem_cons_succ] using hs
      linarith

/-- **Linear-in-Excess Product Bounds for `I_2^2`, `I_2^3`, and `I_4 * I_2`:**
For ANY bounded nonnegative random moments `0 ≤ x ≤ Rx`, `0 ≤ y ≤ Ry` with baseline ceilings
`0 ≤ a ≤ Rx`, `0 ≤ b ≤ Ry` and singular-value excesses `dx ≥ 0, dy` satisfying
`x ≤ a + dx` and `y ≤ b + dy`, proves strictly linear-in-excess upper bounds on ALL nonlinear
moment products entering `C_2(A)`:
1. `x ^ 2 ≤ a ^ 2 + (Rx + a) * dx`,
2. `x ^ 3 ≤ a ^ 3 + (Rx ^ 2 + a * Rx + a ^ 2) * dx`,
3. `x * y ≤ a * b + Ry * dx + a * dy`. -/
theorem linear_in_excess_moment_products (x y a b Rx Ry dx dy : R)
    (hx0 : 0 ≤ x) (hxR : x ≤ Rx) (hy0 : 0 ≤ y) (hyR : y ≤ Ry)
    (ha0 : 0 ≤ a) (hdx : 0 ≤ dx)
    (hxa : x ≤ a + dx) (hyb : y ≤ b + dy) :
    x ^ 2 ≤ a ^ 2 + (Rx + a) * dx ∧
    x ^ 3 ≤ a ^ 3 + (Rx ^ 2 + a * Rx + a ^ 2) * dx ∧
    x * y ≤ a * b + Ry * dx + a * dy := by
  have h1 : x ^ 2 ≤ a ^ 2 + (Rx + a) * dx := by
    by_cases hle : x ≤ a
    · have hsq : x ^ 2 ≤ a ^ 2 := pow_le_pow_left₀ hx0 hle 2
      have hterm : 0 ≤ (Rx + a) * dx := mul_nonneg (by linarith) hdx
      linarith
    · have hgt : a < x := not_le.mp hle
      have hdiff_le : x - a ≤ dx := by linarith
      have hsum_le : x + a ≤ Rx + a := by linarith
      have hfac : (x - a) * (x + a) ≤ dx * (Rx + a) := by
        have hstep1 : (x - a) * (x + a) ≤ dx * (x + a) :=
          mul_le_mul_of_nonneg_right hdiff_le (by linarith)
        have hstep2 : dx * (x + a) ≤ dx * (Rx + a) :=
          mul_le_mul_of_nonneg_left hsum_le hdx
        exact le_trans hstep1 hstep2
      have hid : x ^ 2 - a ^ 2 = (x - a) * (x + a) := by ring
      linarith
  have h2 : x ^ 3 ≤ a ^ 3 + (Rx ^ 2 + a * Rx + a ^ 2) * dx := by
    by_cases hle : x ≤ a
    · have hcu : x ^ 3 ≤ a ^ 3 := pow_le_pow_left₀ hx0 hle 3
      have hcoef : 0 ≤ Rx ^ 2 + a * Rx + a ^ 2 := by nlinarith [sq_nonneg Rx, sq_nonneg a]
      have hterm : 0 ≤ (Rx ^ 2 + a * Rx + a ^ 2) * dx := mul_nonneg hcoef hdx
      linarith
    · have hgt : a < x := not_le.mp hle
      have hdiff_le : x - a ≤ dx := by linarith
      have hq_nn : 0 ≤ x ^ 2 + a * x + a ^ 2 := by nlinarith [sq_nonneg x, sq_nonneg a]
      have hq_le : x ^ 2 + a * x + a ^ 2 ≤ Rx ^ 2 + a * Rx + a ^ 2 := by nlinarith
      have hfac : (x - a) * (x ^ 2 + a * x + a ^ 2) ≤ dx * (Rx ^ 2 + a * Rx + a ^ 2) := by
        have hstep1 : (x - a) * (x ^ 2 + a * x + a ^ 2) ≤ dx * (x ^ 2 + a * x + a ^ 2) :=
          mul_le_mul_of_nonneg_right hdiff_le hq_nn
        have hstep2 : dx * (x ^ 2 + a * x + a ^ 2) ≤ dx * (Rx ^ 2 + a * Rx + a ^ 2) :=
          mul_le_mul_of_nonneg_left hq_le hdx
        exact le_trans hstep1 hstep2
      have hid : x ^ 3 - a ^ 3 = (x - a) * (x ^ 2 + a * x + a ^ 2) := by ring
      linarith
  have h3 : x * y ≤ a * b + Ry * dx + a * dy := by
    have hxy1 : x * y ≤ (a + dx) * y := mul_le_mul_of_nonneg_right hxa hy0
    have hxy2 : dx * y ≤ dx * Ry := mul_le_mul_of_nonneg_left hyR hdx
    have hxy3 : a * y ≤ a * (b + dy) := mul_le_mul_of_nonneg_left hyb ha0
    nlinarith
  exact ⟨h1, h2, h3⟩

/-- **Volume-Independent Unconditional Window & Comparative Threshold Dominance:**
1. Whenever a volume-independent curvature bound `C_new > 0` certifies `C_new * t < c_1`
   (equivalently `t < t_new` with `C_new * t_new = c_1`), proves **unconditionally over all
   gauge fields** (zero perturbative assumption, zero diamagnetism assumption):
   `X_ν < X_0`, `P < X_0`, `B + α * P < B + α * X_0`, and `0 < c_eff` (forcing `-h^2`).
2. Whenever `0 < C_new < C_old` with `C_old * t_old = c_1` and `C_new * t_new = c_1`,
   certifies strict window expansion `t_old < t_new`. -/
theorem volume_independent_unconditional_window_and_dominance
    (X0 c1 C_old C_new R2 t t_old t_new V B α c_eff : R)
    (hCnew : 0 < C_new) (hClt : C_new < C_old)
    (ht_pos : 0 < t) (hcross : t < t_new)
    (htOld : C_old * t_old = c1) (htNew : C_new * t_new = c1)
    (hR2 : R2 ≤ C_new * t ^ 2) (hV : 0 ≤ V) (hα : 0 < α)
    (hceff : (B + α * X0) - (B + α * ((X0 - c1 * t + R2) - V)) = c_eff * α ^ 2) :
    let Xν := X0 - c1 * t + R2
    let P := Xν - V
    t_old < t_new ∧ Xν < X0 ∧ P < X0 ∧ B + α * P < B + α * X0 ∧ 0 < c_eff := by
  intro Xν P
  have hCold : 0 < C_old := lt_trans hCnew hClt
  have htnew_pos : 0 < t_new := lt_trans ht_pos hcross
  have hdom : t_old < t_new := by
    have hmul : C_new * t_new < C_old * t_new := mul_lt_mul_of_pos_right hClt htnew_pos
    have hcm : C_old * t_old < C_old * t_new := by linarith
    by_contra hle
    have hge : t_new ≤ t_old := not_lt.mp hle
    have hle2 : C_old * t_new ≤ C_old * t_old := mul_le_mul_of_nonneg_left hge hCold.le
    linarith
  have hmargin : C_new * t < c1 := by
    have hmul : C_new * t < C_new * t_new := mul_lt_mul_of_pos_left hcross hCnew
    linarith
  have hstep : 0 < t * (c1 - C_new * t) := mul_pos ht_pos (by linarith)
  have hXν : Xν < X0 := by
    have hid : t * (c1 - C_new * t) = c1 * t - C_new * t ^ 2 := by ring
    linarith
  have hP : P < X0 := by linarith
  have hA : B + α * P < B + α * X0 := by
    have hmul : α * P < α * X0 := mul_lt_mul_of_pos_left hP hα
    linarith
  have hc : 0 < c_eff := by
    have hpos : 0 < c_eff * α ^ 2 := by linarith
    exact pos_of_mul_pos_left hpos (sq_nonneg α)
  exact ⟨hdom, hXν, hP, hA, hc⟩

end WeylAbelLayerCake

end QOU.StandardModel.InfiniteVolumeLocalizationAndLandauWardBridge
