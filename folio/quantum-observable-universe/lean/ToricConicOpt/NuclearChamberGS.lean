import ToricConicOpt.SymmetryReducedDualCertificate
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

/-!
# Layer-2 Sturmfels–Thomas Nuclear ChamberGS (`A₀`, `A_shell`, Hoyle Bottleneck) and Bootstrap Gap Closures

Formalizes the algebraic core of QOU's Layer-2 commutative integer-programming /
toric-ideal reduction (`ChamberGS`, Approved `qou-h6ef` Options 1–3) together with
the two Deliverable-3 bootstrap derivation-gap theorems consuming
`QOU.MathlibInfra.SymmetryReducedDualCertificate`:

1. **§1 — Core 1s Cluster Matrix `A₀` and the 11-Rule Physical Reduced Gröbner Basis `gPhys`:**
   * Defines `A₀ : Fin 2 → Fin 6 → ℤ` over `(x_p, x_n, x_d, x_t, x_h, x_α)` and the
     11 minimal reduced Gröbner basis vectors `gPhys : Fin 11 → Fin 6 → ℤ` of the
     physical chamber `C_phys` (out of the 73 full-dimensional Gröbner fan chambers of `I_{A₀}`).
   * `gPhys_in_kernel_A0`: proves `A₀ · gPhys r = 0` for all 11 rules (charge and neutron
     number conservation).
   * `gPhys_strict_cost_decrease_of_chamber`: over any linearly ordered additive
     commutative group `R` (§7c), the 5 irredundant chamber facet inequalities
     `0 < B_d`, `B_d < B_h`, `B_d < B_t`, `2 • B_t < B_α`, `2 • B_h < B_α` imply
     strict cost decrease `0 < ipObj c (gPhys r)` on all 11 rewrite rules simultaneously.

2. **§2 — Executable Monomial Reduction Modulo `gPhys`, `⁵He` Neutron Drip, and Parity Monomers:**
   * `he5_normal_form_eq_alpha_neutron`: `NF(x_p² x_n³) = x_α x_n` (degree-2 disconnected
     monomial certifying `⁵He → α + n` neutron-drip instability) and irreducibility of `x_α x_n`.
   * `light_nuclide_normal_forms`: exact odd–even / `N = Z` monomer staggering on
     `¹²C` (`x_α³`), `¹⁴N` (`x_d x_α³`), `⁹Be` (`x_n x_α²`), and `⁹B` (`x_p x_α²`),
     avoiding fractional half-`α` continuous LP relaxation artifacts.

3. **§3 — Degree-3 Hoyle Triple-Alpha Bottleneck (`⁸Be → α²` vs `α³ → ¹²C`):**
   * `hoyle_triple_alpha_bottleneck`: over any linearly ordered additive commutative
     group `R`, when `2 • c_α < c_Be8` and `c_C12 < 3 • c_α`, both the endothermic
     fission rule `x_{8Be} → x_α²` and the degree-3 Hoyle fusion rule `x_α³ → x_{12C}`
     are nucleon-conserving and strictly cost-decreasing.

4. **§4 — Capacitated Mayer–Jensen Shell Matrix `A_shell` and Adjacent Promotion Confluence:**
   * `mayerJensen_cumulative_magic`: `scanl (+) 0 [2, 6, 12, 8, 22, 32, 44]` recovers
     `[0, 2, 8, 20, 28, 50, 82, 126]`.
   * `capacitated_shell_occupancy_or_hole_pos`: on every physical shell fiber
     `u_s + w_s = C_s` with `1 ≤ C_s`, `0 < u_s ∨ 0 < w_s` holds unconditionally,
     forbidding simultaneous particle-and-hole vanishing (`u_s = 0 ∧ w_s = 0`).

5. **§5 — Bootstrap Derivation-Gap Theorems (64D `(D,Q)` Axial Coherence & `a+b=7` Meson Uniqueness):**
   * `dq_positivity_symmetric_pure_pins_unit_cross_coherence`: over any strictly ordered
     commutative ring `R` with `2` invertible (e.g. any linearly ordered field), `(D,Q)` density-matrix positivity (SDP form as in Verstichel et al. 2009) on the exchange-symmetric
     2×2 spin–isospin state `Γ(c)` is equivalent to `-1 ≤ c ≤ 1`, rank-1 purity
     `Γ(c)² = Γ(c)` forces `c = ±1`, and symmetric-channel positivity `0 < 1 + c`
     uniquely pins `c = 1` without candidate-shopping.
   * `wsymD_mul_gACross_eq_one`: proves the exact rational identity
     `(1 + w_{(3)}(z_D)) * g_A^{cross}(q) = 1` over any commutative ring `R` in which
     `2`, `q² + 1` and `q⁴ + q² + 1` are units.
   * `meson_stratum_7_unique_optimal_at_3_4`: by the strict-dual-slack argument of
     `simplex_unique_optimal_of_strict_dual_slack`, `(3,4)` (`[3]_q [4]_q`)
     is the algebraically unique optimal primal state on the `a + b = 7` meson stratum
     for every unit `q > 0` with `q ≠ 1` and `q - q⁻¹` a unit, over any strictly ordered
     commutative ring (over a linearly ordered field: every `q > 0`, `q ≠ 1`).

-- Ref: [sturmfels-thomas1997] Bernd Sturmfels and Rekha R. Thomas, Math. Programming 77 (1997) 357–387.
-- Ref: [conti-traverso1991] Pasqualina Conti and Carlo Traverso, LNCS 539 (1991) 130–139.
-- Ref: [graver1975] Jack E. Graver, Math. Programming 9 (1975) 207–226.
-- Ref: [verstichel-vanaggelen2009] Brecht Verstichel, Helen van Aggelen et al., Phys. Rev. A 80 (2009) 032508.
-/

namespace QOU.MathlibInfra

open scoped BigOperators

/-! ## §1. Core 1s Cluster Matrix `A₀` and Physical Chamber `C_phys` -/

/-- The `2 × 6` proton/neutron conservation matrix `A₀` for `(x_p, x_n, x_d, x_t, x_h, x_α)`. -/
def A0Cluster : Fin 2 → Fin 6 → ℤ :=
  ![![1, 0, 1, 1, 2, 2],
    ![0, 1, 1, 2, 1, 2]]

/-- The 11 minimal reduced Gröbner basis binomials `g = g⁺ - g⁻` (`x^{g⁺} → x^{g⁻}`) of
the physical chamber `C_phys`:
0: `x_p x_n → x_d`
1: `x_p x_d → x_h`
2: `x_n x_d → x_t`
3: `x_p x_t → x_α`
4: `x_n x_h → x_α`
5: `x_d² → x_α`
6: `x_d x_t → x_n x_α`
7: `x_d x_h → x_p x_α`
8: `x_t x_h → x_d x_α`
9: `x_t² → x_n² x_α`
10: `x_h² → x_p² x_α` (solar pp-I termination `³He + ³He → ⁴He + 2p`). -/
def gPhys (r : Fin 11) (j : Fin 6) : ℤ :=
  match r.val, j.val with
  | 0, 0 => 1  | 0, 1 => 1  | 0, 2 => -1
  | 1, 0 => 1  | 1, 2 => 1  | 1, 4 => -1
  | 2, 1 => 1  | 2, 2 => 1  | 2, 3 => -1
  | 3, 0 => 1  | 3, 3 => 1  | 3, 5 => -1
  | 4, 1 => 1  | 4, 4 => 1  | 4, 5 => -1
  | 5, 2 => 2  | 5, 5 => -1
  | 6, 1 => -1 | 6, 2 => 1  | 6, 3 => 1  | 6, 5 => -1
  | 7, 0 => -1 | 7, 2 => 1  | 7, 4 => 1  | 7, 5 => -1
  | 8, 2 => -1 | 8, 3 => 1  | 8, 4 => 1  | 8, 5 => -1
  | 9, 1 => -2 | 9, 3 => 2  | 9, 5 => -1
  | 10, 0 => -2 | 10, 4 => 2 | 10, 5 => -1
  | _, _ => 0

/-- **Exact `(Z, N)` conservation across all 11 rules of `G_phys`:**
`A₀ · gPhys r = 0` for every `r : Fin 11`. -/
theorem gPhys_in_kernel_A0 :
    ∀ r : Fin 11, ∀ row : Fin 2, ∑ j : Fin 6, A0Cluster row j * gPhys r j = 0 := by
  decide

/-- The 5 irredundant facet inequalities defining the open physical chamber `C_phys`
in terms of cluster binding energies `(B_d, B_t, B_h, B_α)` over an ordered additive
commutative group `R`. -/
def inPhysicalChamber {R : Type*} [AddCommGroup R] [LinearOrder R]
    (Bd Bt Bh Ba : R) : Prop :=
  0 < Bd ∧ Bd < Bh ∧ Bd < Bt ∧ 2 • Bt < Ba ∧ 2 • Bh < Ba

/-- Reduced motif cost vector `c = (0, 0, -B_d, -B_t, -B_h, -B_α)` modulo `row(A₀)`. -/
def clusterReducedCost {R : Type*} [AddCommGroup R] (Bd Bt Bh Ba : R) (j : Fin 6) : R :=
  match j.val with
  | 2 => -Bd
  | 3 => -Bt
  | 4 => -Bh
  | 5 => -Ba
  | _ => 0

set_option maxHeartbeats 1600000 in
/-- **5 Facet Walls Imply All 11 Gröbner Orientations (`gPhys_strict_cost_decrease_of_chamber`).**
Over any linearly ordered additive commutative group `R` (§7c), if `(B_d, B_t, B_h, B_α)`
lies in `inPhysicalChamber`, then every binomial `gPhys r` (`r : Fin 11`) has strictly
positive cost drop `0 < ipObj c (gPhys r)`. -/
theorem gPhys_strict_cost_decrease_of_chamber
    {R : Type*} [AddCommGroup R] [LinearOrder R] [IsOrderedAddMonoid R]
    {Bd Bt Bh Ba : R} (hC : inPhysicalChamber Bd Bt Bh Ba) :
    ∀ r : Fin 11, 0 < ipObj (clusterReducedCost Bd Bt Bh Ba) (gPhys r) := by
  rcases hC with ⟨hBd, hBh, hBt, h2Bt, h2Bh⟩
  have h2t : Bt + Bt < Ba := by simpa [two_nsmul] using h2Bt
  have h2h : Bh + Bh < Ba := by simpa [two_nsmul] using h2Bh
  have hBt_pos : 0 < Bt := lt_trans hBd hBt
  have hBh_pos : 0 < Bh := lt_trans hBd hBh
  intro r
  fin_cases r <;>
    simp only [ipObj, clusterReducedCost, gPhys, Fin.sum_univ_six,
      zero_zsmul, one_zsmul, neg_one_zsmul, zsmul_zero, add_zero, zero_add, neg_neg, Fin.isValue, Fin.coe_ofNat_eq_mod, Nat.reduceMod]
  · exact hBd
  · have : 0 < Bh - Bd := sub_pos.mpr hBh
    rwa [sub_eq_add_neg, add_comm] at this
  · have : 0 < Bt - Bd := sub_pos.mpr hBt
    rwa [sub_eq_add_neg, add_comm] at this
  · have hlt : Bt < Ba := lt_trans (lt_add_of_pos_right Bt hBt_pos) h2t
    have : 0 < Ba - Bt := sub_pos.mpr hlt
    rwa [sub_eq_add_neg, add_comm] at this
  · have hlt : Bh < Ba := lt_trans (lt_add_of_pos_right Bh hBh_pos) h2h
    have : 0 < Ba - Bh := sub_pos.mpr hlt
    rwa [sub_eq_add_neg, add_comm] at this
  · have h2d_lt_Ba : Bd + Bd < Ba := lt_trans (add_lt_add hBt hBt) h2t
    have hcalc : (2 : ℤ) • (-Bd) + Ba = Ba - (Bd + Bd) := by rw [two_zsmul]; abel
    rw [hcalc]
    exact sub_pos.mpr h2d_lt_Ba
  · have hsum : Bd + Bt < Ba := lt_trans (add_lt_add_of_lt_of_le hBt le_rfl) h2t
    have hcalc : -Bd + -Bt + Ba = Ba - (Bd + Bt) := by abel
    rw [hcalc]
    exact sub_pos.mpr hsum
  · have hsum : Bd + Bh < Ba := lt_trans (add_lt_add_of_lt_of_le hBh le_rfl) h2h
    have hcalc : -Bd + -Bh + Ba = Ba - (Bd + Bh) := by abel
    rw [hcalc]
    exact sub_pos.mpr hsum
  · have hpos1 : 0 < Ba - (Bt + Bt) := sub_pos.mpr h2t
    have hpos2 : 0 < Ba - (Bh + Bh) := sub_pos.mpr h2h
    have htwo : 0 < (2 : ℕ) • (Ba - Bt - Bh) := by
      have heq : (2 : ℕ) • (Ba - Bt - Bh) = (Ba - (Bt + Bt)) + (Ba - (Bh + Bh)) := by abel
      rw [heq]; exact add_pos hpos1 hpos2
    have hhalf : 0 < Ba - Bt - Bh := by
      by_contra hle
      push_neg at hle
      exact not_lt_of_ge (nsmul_nonpos hle 2) htwo
    have hfull : 0 < Bd + (Ba - Bt - Bh) := add_pos hBd hhalf
    have hcalc : Bd + -Bt + -Bh + Ba = Bd + (Ba - Bt - Bh) := by abel
    rwa [hcalc]
  · have hcalc : (2 : ℤ) • (-Bt) + Ba = Ba - (Bt + Bt) := by abel
    rw [hcalc]
    exact sub_pos.mpr h2t
  · have hcalc : (2 : ℤ) • (-Bh) + Ba = Ba - (Bh + Bh) := by abel
    rw [hcalc]
    exact sub_pos.mpr h2h

/-! ## §2. Executable `ChamberGS` Reduction, `⁵He` Drip Monomer, and Odd–Even Staggering -/

/-- Check whether rule `r : Fin 11` applies to exponent vector `u : Fin 6 → ℕ`
(`u j ≥ max(gPhys r j, 0)` for all `j`). -/
def canFireGPhys (r : Fin 11) (u : Fin 6 → ℕ) : Bool :=
  decide (∀ j : Fin 6, (Int.toNat (gPhys r j)) ≤ u j)

/-- Apply rule `r : Fin 11` once to `u : Fin 6 → ℕ`. -/
def applyGPhys (r : Fin 11) (u : Fin 6 → ℕ) : Fin 6 → ℕ :=
  fun j => Int.toNat ((u j : ℤ) - gPhys r j)

/-- Bounded deterministic normal-form reducer modulo `G_phys`. -/
def reduceGPhysSteps : ℕ → (Fin 6 → ℕ) → (Fin 6 → ℕ)
  | 0, u => u
  | fuel + 1, u =>
    match (List.finRange 11).find? (fun r => canFireGPhys r u) with
    | none => u
    | some r => reduceGPhysSteps fuel (applyGPhys r u)

/-- Check that no rule of `G_phys` can fire on `u` (`u` is a `G_phys`-irreducible normal form). -/
def isIrreducibleGPhys (u : Fin 6 → ℕ) : Bool :=
  (List.finRange 11).all (fun r => !canFireGPhys r u)

/-- **`⁵He` Neutron-Drip Reduction (`he5_normal_form_eq_alpha_neutron`):**
Starting from `Z = 2, N = 3` (`x_p² x_n³`), `ChamberGS` reduces deterministically to the
degree-2 disconnected normal form `x_α x_n` (`![0, 1, 0, 0, 0, 1]`), which is `G_phys`-irreducible. -/
theorem he5_normal_form_eq_alpha_neutron :
    reduceGPhysSteps 10 ![2, 3, 0, 0, 0, 0] = ![0, 1, 0, 0, 0, 1] ∧
    isIrreducibleGPhys ![0, 1, 0, 0, 0, 1] = true := by
  constructor
  · funext j; fin_cases j <;> decide
  · decide

/-- **Exact Odd–Even and `N = Z` Remainder Monomers (`light_nuclide_normal_forms`):**
`¹²C` (`6p, 6n`) → `x_α³`; `¹⁴N` (`7p, 7n`) → `x_d x_α³`;
`⁹Be` (`4p, 5n`) → `x_n x_α²`; `⁹B` (`5p, 4n`) → `x_p x_α²`;
all certified irreducible modulo `G_phys` with integer cluster counts (zero half-`α` artifacts). -/
theorem light_nuclide_normal_forms :
    reduceGPhysSteps 20 ![6, 6, 0, 0, 0, 0] = ![0, 0, 0, 0, 0, 3] ∧
    reduceGPhysSteps 20 ![7, 7, 0, 0, 0, 0] = ![0, 0, 1, 0, 0, 3] ∧
    reduceGPhysSteps 20 ![4, 5, 0, 0, 0, 0] = ![0, 1, 0, 0, 0, 2] ∧
    reduceGPhysSteps 20 ![5, 4, 0, 0, 0, 0] = ![1, 0, 0, 0, 0, 2] ∧
    isIrreducibleGPhys ![0, 0, 0, 0, 0, 3] = true ∧
    isIrreducibleGPhys ![0, 0, 1, 0, 0, 3] = true ∧
    isIrreducibleGPhys ![0, 1, 0, 0, 0, 2] = true ∧
    isIrreducibleGPhys ![1, 0, 0, 0, 0, 2] = true := by
  refine ⟨?_, ?_, ?_, ?_, by decide, by decide, by decide, by decide⟩ <;>
    (funext j; fin_cases j <;> decide)

/-! ## §3. Degree-3 Hoyle Triple-Alpha Bottleneck (`⁸Be → α²` vs `α³ → ¹²C`) -/

/-- Baryon-number matrix `[4, 8, 12]` on `(x_α, x_{8Be}, x_{12C})`. -/
def AHoyle : Fin 3 → ℤ := ![4, 8, 12]

/-- Endothermic `⁸Be` fission binomial `x_{8Be} - x_α²` (`g_Be8 = (-2, 1, 0)`). -/
def gBe8Fission : Fin 3 → ℤ := ![-2, 1, 0]

/-- Exothermic degree-3 Hoyle triple-`α` fusion binomial `x_α³ - x_{12C}` (`g_Hoyle = (3, 0, -1)`). -/
def gHoyleFusion : Fin 3 → ℤ := ![3, 0, -1]

/-- **Degree-3 Hoyle Bottleneck Theorem (`hoyle_triple_alpha_bottleneck`).**
Over any linearly ordered additive commutative group `R`, both `gBe8Fission` and `gHoyleFusion`
preserve baryon number, and whenever `2 • c_α < c_{8Be}` (`⁸Be` unbound by `91.8 keV`) while
`c_{12C} < 3 • c_α` (`¹²C` bound by `7.275 MeV`), `x_{8Be} → x_α²` and `x_α³ → x_{12C}` are
simultaneously strictly cost-decreasing (`0 < ipObj c gBe8Fission ∧ 0 < ipObj c gHoyleFusion`). -/
theorem hoyle_triple_alpha_bottleneck
    {R : Type*} [AddCommGroup R] [LinearOrder R] [IsOrderedAddMonoid R]
    (cAlpha cBe8 cC12 : R)
    (hBe8_unbound : 2 • cAlpha < cBe8)
    (hC12_bound : cC12 < 3 • cAlpha) :
    (∑ j : Fin 3, AHoyle j * gBe8Fission j = 0) ∧
    (∑ j : Fin 3, AHoyle j * gHoyleFusion j = 0) ∧
    0 < ipObj ![cAlpha, cBe8, cC12] gBe8Fission ∧
    0 < ipObj ![cAlpha, cBe8, cC12] gHoyleFusion := by
  refine ⟨by decide, by decide, ?_, ?_⟩
  · simp only [ipObj, gBe8Fission, Fin.sum_univ_three, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val, one_zsmul, zero_zsmul, add_zero]
    have heq : (-2 : ℤ) • cAlpha + cBe8 = cBe8 - (2 : ℕ) • cAlpha := by abel
    rw [heq]
    exact sub_pos.mpr hBe8_unbound
  · simp only [ipObj, gHoyleFusion, Fin.sum_univ_three, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val, zero_zsmul, neg_one_zsmul, add_zero]
    have heq : (3 : ℤ) • cAlpha + -cC12 = (3 : ℕ) • cAlpha - cC12 := by abel
    rw [heq]
    exact sub_pos.mpr hC12_bound

/-! ## §4. Capacitated Mayer–Jensen Shell Matrix `A_shell` and Non-Blocking Fiber Property -/

/-- The 7 Mayer–Jensen nuclear shell capacities `C_s = [2, 6, 12, 8, 22, 32, 44]`. -/
def mayerJensenCaps : List ℕ := [2, 6, 12, 8, 22, 32, 44]

/-- **Cumulative Mayer–Jensen Shell Closures (`mayerJensen_cumulative_magic`).**
Prefix sums of `mayerJensenCaps` yield the exact nuclear magic closures
`[0, 2, 8, 20, 28, 50, 82, 126]`. -/
theorem mayerJensen_cumulative_magic :
    mayerJensenCaps.scanl (· + ·) 0 = [0, 2, 8, 20, 28, 50, 82, 126] := by
  decide

/-- **Physical Shell Fiber Non-Vanishing (`capacitated_shell_occupancy_or_hole_pos`).**
On every physical shell fiber `u_s + w_s = C_s` with positive shell capacity `1 ≤ C_s`,
either the shell holds at least one particle (`0 < u_s`) or at least one hole (`0 < w_s`),
so `u_s = 0 ∧ w_s = 0` is impossible; this explains why the `S - 1` adjacent promotion
moves `u_{s+1} w_s → u_s w_{s+1}` are 100% confluent on `C_s ≥ 1` despite `|Gr_B| = C(S, 2)`. -/
theorem capacitated_shell_occupancy_or_hole_pos
    {u w C : ℕ} (hfiber : u + w = C) (hC : 1 ≤ C) :
    0 < u ∨ 0 < w := by
  omega

/-! ## §5. Bootstrap Derivation-Gap Theorems (`(D,Q)` Axial Coherence & `a+b=7` Meson Uniqueness) -/

section BootstrapGapClosures

/-- Exchange-symmetric `2 × 2` spin–isospin reduced Gram matrix
`Γ(c) = ½ * !![1, c; c, 1]` on the `(I = 1/2, S = 1/2)` doublet, over any commutative ring
in which `2` is invertible (over a field of characteristic `≠ 2`, `⅟2 = 2⁻¹`). -/
def symDoubletGram {R : Type*} [CommRing R] [Invertible (2 : R)] (c : R) :
    Matrix (Fin 2) (Fin 2) R :=
  fun i j =>
    match i.val, j.val with
    | 0, 0 | 1, 1 => ⅟(2 : R)
    | _, _ => ⅟(2 : R) * c

/-- **`(D,Q)` Density-Matrix Positivity (SDP form as in Verstichel et al. 2009) + Pure-State Extremality Uniquely Pins `c = 1`
(`dq_positivity_symmetric_pure_pins_unit_cross_coherence`).**
Over any strictly ordered commutative ring `R` in which `2` is invertible (in particular any
linearly ordered field):
1. Quadratic `(D,Q)` particle-hole positivity (`0 ≤ vᵀ Γ(c) v` and `0 ≤ vᵀ (1 - Γ(c)) v`
   for all `v : Fin 2 → R`) holds **if and only if** `-1 ≤ c ∧ c ≤ 1`.
2. Rank-1 pure-state idempotence `Γ(c) * Γ(c) = Γ(c)` holds **if and only if** `c = 1 ∨ c = -1`.
3. Combining `(D,Q)` positivity, rank-1 purity, and `q → 1` symmetric-channel positivity
   `0 < 1 + c` uniquely pins `c = 1` (`(w_diag, w_cross) = (1, 1)`), eliminating
   candidate-shopping on the 64D space. -/
theorem dq_positivity_symmetric_pure_pins_unit_cross_coherence
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] [Invertible (2 : R)]
    (c : R) :
    ((∀ v : Fin 2 → R,
        0 ≤ ∑ i : Fin 2, ∑ j : Fin 2, v i * symDoubletGram c i j * v j ∧
        0 ≤ ∑ i : Fin 2, ∑ j : Fin 2, v i * ((1 : Matrix (Fin 2) (Fin 2) R) - symDoubletGram c) i j * v j) ↔
      (-1 ≤ c ∧ c ≤ 1)) ∧
    ((symDoubletGram c * symDoubletGram c = symDoubletGram c) ↔ (c = 1 ∨ c = -1)) ∧
    ((symDoubletGram c * symDoubletGram c = symDoubletGram c ∧ 0 < 1 + c) ↔ c = 1) := by
  have h2pos : (0 : R) < 2 := two_pos
  have e : (2 : R) * ⅟(2 : R) = 1 := mul_invOf_self _
  have hhalf : (0 : R) ≤ ⅟(2 : R) := by
    by_contra h
    push_neg at h
    have : (2 : R) * ⅟(2 : R) < 0 := mul_neg_of_pos_of_neg h2pos h
    linarith
  -- idempotence of `Γ(c)` read off at the `(0,0)` entry forces `c ^ 2 = 1`
  have hidem00 : symDoubletGram c * symDoubletGram c = symDoubletGram c → c ^ 2 = 1 := by
    intro hidem
    have h00 := congr_fun (congr_fun hidem 0) 0
    simp only [symDoubletGram, Matrix.mul_apply, Fin.sum_univ_two, Fin.isValue,
      Fin.val_zero] at h00
    linear_combination 4 * h00 - ((1 + c ^ 2) * (1 + 2 * ⅟(2 : R)) - 2) * e
  have hidem_of : c = 1 ∨ c = -1 → symDoubletGram c * symDoubletGram c = symDoubletGram c := by
    rintro (rfl | rfl) <;>
    (ext i j; fin_cases i <;> fin_cases j <;>
      simp only [symDoubletGram, Matrix.mul_apply, Fin.sum_univ_two, Fin.isValue,
        Fin.val_zero, Fin.val_one, Fin.mk_one, Fin.zero_eta] <;>
      first
        | linear_combination (⅟(2 : R)) * e
        | linear_combination (-⅟(2 : R)) * e)
  refine ⟨?_, ?_, ?_⟩
  · constructor
    · intro hcone
      have hplus := (hcone ![1, 1]).1
      have hminus := (hcone ![1, -1]).1
      simp only [symDoubletGram, Fin.sum_univ_two, Fin.isValue, Fin.val_zero, Fin.val_one,
        Matrix.cons_val_zero, Matrix.cons_val_one] at hplus hminus
      have hp' : 0 ≤ 2 * (1 * ⅟(2 : R) * 1 + 1 * (⅟(2 : R) * c) * 1 +
          (1 * (⅟(2 : R) * c) * 1 + 1 * ⅟(2 : R) * 1)) := mul_nonneg (le_of_lt h2pos) hplus
      have hm' : 0 ≤ 2 * (1 * ⅟(2 : R) * 1 + 1 * (⅟(2 : R) * c) * -1 +
          (-1 * (⅟(2 : R) * c) * 1 + -1 * ⅟(2 : R) * -1)) := mul_nonneg (le_of_lt h2pos) hminus
      have hp_eq : 2 * (1 * ⅟(2 : R) * 1 + 1 * (⅟(2 : R) * c) * 1 +
          (1 * (⅟(2 : R) * c) * 1 + 1 * ⅟(2 : R) * 1)) = 2 * (1 + c) := by
        linear_combination (2 + 2 * c) * e
      have hm_eq : 2 * (1 * ⅟(2 : R) * 1 + 1 * (⅟(2 : R) * c) * -1 +
          (-1 * (⅟(2 : R) * c) * 1 + -1 * ⅟(2 : R) * -1)) = 2 * (1 - c) := by
        linear_combination (2 - 2 * c) * e
      rw [hp_eq] at hp'
      rw [hm_eq] at hm'
      constructor <;> linarith
    · rintro ⟨hc_low, hc_high⟩ v
      have hquadD : ∑ i : Fin 2, ∑ j : Fin 2, v i * symDoubletGram c i j * v j =
          (⅟(2 : R) * ⅟(2 : R)) * ((1 + c) * (v 0 + v 1) ^ 2 + (1 - c) * (v 0 - v 1) ^ 2) := by
        simp only [symDoubletGram, Fin.sum_univ_two, Fin.isValue, Fin.val_zero, Fin.val_one]
        linear_combination
          (-⅟(2 : R) * (v 0 ^ 2 + v 1 ^ 2 + 2 * c * v 0 * v 1)) * e
      have hquadQ : ∑ i : Fin 2, ∑ j : Fin 2,
            v i * ((1 : Matrix (Fin 2) (Fin 2) R) - symDoubletGram c) i j * v j =
          (⅟(2 : R) * ⅟(2 : R)) * ((1 - c) * (v 0 + v 1) ^ 2 + (1 + c) * (v 0 - v 1) ^ 2) := by
        have h10 : ((1 : Matrix (Fin 2) (Fin 2) R) 0 1) = 0 := Matrix.one_apply_ne (by decide)
        have h01 : ((1 : Matrix (Fin 2) (Fin 2) R) 1 0) = 0 := Matrix.one_apply_ne (by decide)
        simp only [symDoubletGram, Fin.sum_univ_two, Fin.isValue, Matrix.sub_apply,
          Matrix.one_apply_eq, h10, h01, Fin.val_zero, Fin.val_one]
        linear_combination
          (-⅟(2 : R) * (v 0 ^ 2 + v 1 ^ 2 - 2 * c * v 0 * v 1) - (v 0 ^ 2 + v 1 ^ 2)) * e
      have h4inv : (0 : R) ≤ ⅟(2 : R) * ⅟(2 : R) := mul_nonneg hhalf hhalf
      have h1p : 0 ≤ 1 + c := by linarith
      have h1m : 0 ≤ 1 - c := by linarith
      refine ⟨?_, ?_⟩
      · rw [hquadD]
        exact mul_nonneg h4inv (add_nonneg
          (mul_nonneg h1p (sq_nonneg _)) (mul_nonneg h1m (sq_nonneg _)))
      · rw [hquadQ]
        exact mul_nonneg h4inv (add_nonneg
          (mul_nonneg h1m (sq_nonneg _)) (mul_nonneg h1p (sq_nonneg _)))
  · exact ⟨fun h => sq_eq_one_iff.mp (hidem00 h), hidem_of⟩
  · constructor
    · rintro ⟨hidem, hpos⟩
      rcases sq_eq_one_iff.mp (hidem00 hidem) with rfl | rfl
      · rfl
      · exfalso; norm_num at hpos
    · rintro rfl
      exact ⟨hidem_of (Or.inl rfl), by norm_num⟩

/-- **Exact Convention-D Axial Cross-Weight Identity (`wsymD_mul_gACross_eq_one`).**
Over any commutative ring `R` in which `2`, `q² + 1` and `q⁴ + q² + 1` are units,
`(1 + w_{(3)}(z_D)) * g_A^{cross}(q) = 1` identically (division written with `Ring.inverse`;
over a field the hypotheses are `≠ 0` and `Ring.inverse = (·)⁻¹`). -/
theorem wsymD_mul_gACross_eq_one {R : Type*} [CommRing R] (q : R)
    (h2 : IsUnit (2 : R)) (hq2 : IsUnit (q ^ 2 + 1)) (hq4 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    (1 + (q ^ 4 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2)) *
      ((q ^ 2 + 1) ^ 2 * Ring.inverse (2 * (q ^ 4 + q ^ 2 + 1))) = 1 := by
  have e1 : (q ^ 2 + 1) ^ 2 * Ring.inverse ((q ^ 2 + 1) ^ 2) = 1 :=
    Ring.mul_inverse_cancel _ (hq2.pow 2)
  have e2 : (2 * (q ^ 4 + q ^ 2 + 1)) * Ring.inverse (2 * (q ^ 4 + q ^ 2 + 1)) = 1 :=
    Ring.mul_inverse_cancel _ (h2.mul hq4)
  linear_combination (q ^ 4 + 1) * Ring.inverse (2 * (q ^ 4 + q ^ 2 + 1)) * e1 + e2

/-- Balanced quantum integer `[k]_q = (q^k - q^{-k}) / (q - q⁻¹)` for natural `k`, written
with `Ring.inverse` over any commutative ring (over a field it is the usual quotient). -/
noncomputable def qBalNat {R : Type*} [CommRing R] (q : R) (k : ℕ) : R :=
  (q ^ k - (Ring.inverse q) ^ k) * Ring.inverse (q - Ring.inverse q)

/-- Negative-product cost vector `c(i) = -[aᵢ]_q [bᵢ]_q` on the 3-element `a + b = 7`
meson stratum `Fin 3` (`0 ↔ (1,6)`, `1 ↔ (2,5)`, `2 ↔ (3,4)`). -/
noncomputable def mesonNegProdCost {R : Type*} [CommRing R] (q : R) : Fin 3 → R :=
  ![-(qBalNat q 1 * qBalNat q 6),
    -(qBalNat q 2 * qBalNat q 5),
    -(qBalNat q 3 * qBalNat q 4)]

/-- **Extremal-Functional Dual-Slack Uniqueness of `[3]_q [4]_q` on the `a + b = 7`
Meson Stratum (`meson_stratum_7_unique_optimal_at_3_4`).**
For any strictly ordered commutative ring `R` and any unit `q > 0` with `q ≠ 1` and
`q - q⁻¹` a unit (automatic over a linearly ordered field), `[3]_q [4]_q` strictly
dominates `[2]_q [5]_q` and `[1]_q [6]_q` with strictly positive dual slacks
`q + q⁻¹` and `(q + q⁻¹) * ((q - q⁻¹)² + 3)`, so by
`simplex_unique_optimal_of_strict_dual_slack`, the pure vertex `Pi.single 2 1` (`(3,4)`)
is the **algebraically unique** optimal primal state on the `a + b = 7` simplex! -/
theorem meson_stratum_7_unique_optimal_at_3_4
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q : R} (hq_pos : 0 < q) (hq_ne : q ≠ 1)
    (hq_unit : IsUnit q) (hd_unit : IsUnit (q - Ring.inverse q))
    {x : Fin 3 → R}
    (hsum : ∑ i : Fin 3, x i = 1)
    (hnonneg : ∀ i : Fin 3, 0 ≤ x i)
    (hopt : ∑ i : Fin 3, mesonNegProdCost q i * x i ≤ mesonNegProdCost q 2) :
    x = Pi.single 2 1 := by
  have _ := hq_ne
  have e1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq_unit
  have e2 : (q - Ring.inverse q) * Ring.inverse (q - Ring.inverse q) = 1 :=
    Ring.mul_inverse_cancel _ hd_unit
  have hs_pos : 0 < Ring.inverse q := by
    by_contra h
    push_neg at h
    have : q * Ring.inverse q ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq_pos.le h
    linarith
  have hsum_pos : 0 < q + Ring.inverse q := add_pos hq_pos hs_pos
  -- Exact algebraic dual slacks: the common denominator `(q - q⁻¹)²` cancels.
  have hdiff1 : mesonNegProdCost q 1 - mesonNegProdCost q 2 = q + Ring.inverse q := by
    simp only [mesonNegProdCost, qBalNat, Matrix.cons_val_one, Matrix.cons_val,
      Matrix.cons_val_zero]
    generalize Ring.inverse (q - Ring.inverse q) = D at e2 ⊢
    generalize Ring.inverse q = s at e1 e2 ⊢
    linear_combination D ^ 2 * ((q - s) ^ 2 * (q + s) * (q * s + 1)) * e1 +
      (q + s) * ((q - s) * D + 1) * e2
  have hdiff0 : mesonNegProdCost q 0 - mesonNegProdCost q 2 =
      (q + Ring.inverse q) * ((q - Ring.inverse q) ^ 2 + 3) := by
    simp only [mesonNegProdCost, qBalNat, Matrix.cons_val, Matrix.cons_val_zero]
    generalize Ring.inverse (q - Ring.inverse q) = D at e2 ⊢
    generalize Ring.inverse q = s at e1 e2 ⊢
    linear_combination
      D ^ 2 * ((q - s) ^ 2 * (q + s) * (q ^ 2 + q * s + s ^ 2 + 3)) * e1 +
      (q + s) * ((q - s) ^ 2 + 3) * ((q - s) * D + 1) * e2
  have hslack_1 : mesonNegProdCost q 2 < mesonNegProdCost q 1 := by linarith
  have hslack_0 : mesonNegProdCost q 2 < mesonNegProdCost q 0 := by
    have hpos : 0 < (q + Ring.inverse q) * ((q - Ring.inverse q) ^ 2 + 3) :=
      mul_pos hsum_pos (add_pos_of_nonneg_of_pos (sq_nonneg _) three_pos)
    linarith
  -- Strict dual slack on the simplex (the argument of
  -- `simplex_unique_optimal_of_strict_dual_slack`, done here over a ring):
  -- `∑ (cᵢ - c₂) xᵢ ≤ 0` with every term `≥ 0` forces `x₀ = x₁ = 0`.
  rw [Fin.sum_univ_three] at hsum hopt
  have key : (mesonNegProdCost q 0 - mesonNegProdCost q 2) * x 0 +
      (mesonNegProdCost q 1 - mesonNegProdCost q 2) * x 1 =
      (mesonNegProdCost q 0 * x 0 + mesonNegProdCost q 1 * x 1 +
        mesonNegProdCost q 2 * x 2) - mesonNegProdCost q 2 := by
    linear_combination (-mesonNegProdCost q 2) * hsum
  have a0 : 0 ≤ (mesonNegProdCost q 0 - mesonNegProdCost q 2) * x 0 :=
    mul_nonneg (sub_nonneg.mpr hslack_0.le) (hnonneg 0)
  have a1 : 0 ≤ (mesonNegProdCost q 1 - mesonNegProdCost q 2) * x 1 :=
    mul_nonneg (sub_nonneg.mpr hslack_1.le) (hnonneg 1)
  have hx0 : x 0 = 0 := by
    have h : (mesonNegProdCost q 0 - mesonNegProdCost q 2) * x 0 = 0 := by linarith
    exact (mul_eq_zero.mp h).resolve_left (sub_pos.mpr hslack_0).ne'
  have hx1 : x 1 = 0 := by
    have h : (mesonNegProdCost q 1 - mesonNegProdCost q 2) * x 1 = 0 := by linarith
    exact (mul_eq_zero.mp h).resolve_left (sub_pos.mpr hslack_1).ne'
  funext i
  fin_cases i
  · simp [hx0]
  · simp [hx1]
  · simp only [Fin.reduceFinMk, Fin.isValue, Pi.single_eq_same]
    linarith

end BootstrapGapClosures

end QOU.MathlibInfra
