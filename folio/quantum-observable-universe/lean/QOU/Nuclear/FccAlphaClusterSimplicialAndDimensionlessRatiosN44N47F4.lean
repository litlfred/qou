import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.Basic

set_option autoImplicit false

/-!
# N-Table Tier 2D Ring-First Formalization: `N44` FCC Simplicial Dihedral Closure Polynomial, `N47` Simplex vs 3D Spatial Ratios, and `F4` `|S_3| = 6` Weyl-Chamber Higgs Fold

Division-free commutative-ring (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`)
and integer (`ℕ` / `ℤ`) formalization accompanying `ntable_tier2_n44_fcc_cluster_n47_f4_probe.py`
(`#15364`), with `0` unproved goals, `0` custom axioms, `0` array/grid or linear-space imports,
`0` choice/division-ring/analytic imports, and `0` fitted constants beyond `(Cal_e, Cal_q, Cal_pi)`:

1. **Section 1 — `N44` Closed Tetrahedral `D_3` FCC Layer Polynomials `A_n, E_n, α_dih(L_n)`,
   Asymptotic `(16/3)^{1/3} A_n^{-1/3}` Surface Constant, and Explicit `2 D_3` / `D_{3h}`
   Hafstad–Teller `α`-Cluster Polyhedra (`N_α = 1..10`):**
   - **Closed tetrahedral layer counts (`fcc_layer_nucleon_and_edge_table`,
     `fcc_layer_edge_partition_identity`):**
     Formalizes cleared nucleon count `3 A_n = 2 n(n + 1)(n + 2)` (`A_n ∈ {4, 16, 40, 80, 140}` and
     `N_α(n) ∈ {1, 4, 10, 20, 35}` for `n = 1..5`), simplicial edge count `E_n = 2 n(2n - 1)(n + 2)`
     (`6, 48, 150, 336, 630`), and the exact boundary/interior `(t_e, o_e)` edge partition
     `6 + 12(n - 1) + 12 n(n - 1) + E_{n-1} = E_n` (`#(1,0) = 6`, `#(0,1) = 12(n - 1)`,
     `#(1,1) = 12 n(n - 1)`, `#(k = 3) = 0`, `#(2,2) = E_{n-1} = 2(n - 1)(2n - 3)(n + 1)`).
   - **Dihedral closure rational fraction & strict monotonicity
     (`fcc_dihedral_closure_fraction_identities`, `fcc_dihedral_closure_strictly_increasing`):**
     Proves `Σ_{e ∈ L_n} (k_e - 1) = 6 (n - 1)² (2n + 3)` and `3 E_n = 6 n(2n - 1)(n + 2)`, so
     `α_dih(L_n) = (n - 1)² (2n + 3) / (n(2n - 1)(n + 2))` (`0, 7/24, 12/25, 33/56, 208/315` for
     `n = 1..5`), and proves cross-multiplied strict monotonicity across all `n ≥ 1` via the
     all-positive shifted polynomial `8 m⁴ + 56 m³ + 136 m² + 118 m + 21 > 0` (`n = m + 1`).
   - **Surface complement & degree-9/degree-8 asymptotic cancellation `c_surf³ = 16/3`
     (`fcc_surface_complement_and_asymptotic_16_over_3`):**
     Proves `den(n) - num(n) = 4n² + 2n - 3` (`E_n - N_dih(n) = 2(4n² + 2n - 3)`), and proves that
     in `(1 - α_dih(L_n))³ · 3 A_n` vs `16` (`c_surf³ = 16/3`), **both** the `128 n⁹` leading terms
     and the `O(n⁸)` subleading terms cancel identically:
     `(4n² + 2n - 3)³ · 2n(n + 1)(n + 2) = 16 (n(2n - 1)(n + 2))³ + 160 n⁷ + 256 n⁶ - 576 n⁵ - 580 n⁴ + 686 n³ + 54 n² - 108 n`.
   - **Explicit `2 D_3` Hafstad–Teller `α`-cluster polyhedra (`N_α = 1..10`) + `D_{3h}` `20Ne` twin
     (`hafstad_teller_2d3_alpha_polyhedra_and_ne20_twin`):**
     Certifies all `10` explicit vertex-disjoint `2 D_3` `K_4`-cluster polyhedra (`4He` through
     `40Ca`), confirming every nucleon site lies in `D_3`, all `4 N_α` sites are distinct, and both
     the `2 D_3` centre-contact sequence (`dist² = 8`) and inter-`K_4` nucleon hinge sequence
     (`E_total - 6 N_α` at `dist² = 2`) equal `[0, 1, 3, 6, 8, 12, 15, 18, 21, 24]`, while the
     `{111}`-reflected `D_{3h}` trigonal-bipyramid twin for `20Ne` (`N_α = 5`, cleared apex `(8,8,8)`
     in `3 ×` integer coordinates) has exact inter-`α` bond count `9`.

2. **Section 2 — `N47` Regular Tetrahedron `1/4` Altitude vs `1/3` Circumradius / Dihedral /
   3D Directional Ratios and Two-Pion Screening Threshold `μ λ̄_π = 2`:**
   - **Cube-inscribed regular tetrahedron ratios (`regular_tetrahedron_quarter_and_third_ratios`):**
     On `{(1,1,1), (1,-1,-1), (-1,1,-1), (-1,-1,1)}`, proves all `6` pairwise squared edge lengths
     equal `8`, all `4` squared circumradii equal `R_circ² = 3`, cleared opposite-face centroid
     `3 f_0 = (-1, -1, -1)` has squared norm `3` (`9 r_in² = R_circ²`, i.e. `r_in / R_circ = 1/3`),
     cleared altitude vector `3(v_0 - f_0) = (4, 4, 4)` has squared norm `48 = 16 · 3`
     (`16 r_in² = H_alt²`, i.e. `r_in / H_alt = 1/4`), outward face-normal dihedral inner product
     satisfies `3 (-n_0 · n_1) = ‖n_0‖²` (`cos θ_T = 1/3`), and 3-axis isotropic directional
     variance satisfies `(u · e_x)² + (u · e_y)² + (u · e_z)² = ‖u‖²` (`mean / ‖u‖² = 1/3`).
   - **Homothety-invariant two-pion Compton-diameter screening (`yukawa_two_pion_compton_diameter_invariants`):**
     Over any `[CommRing R]`, given `2 a = λ_pi`, `2 d = 3 λ_pi` (`d = 3 a`), and `μ * a = 1`,
     proves `μ * λ_pi = 2` and `μ * d = 3`, preserved identically under every invertible spatial
     homothety `κ * κ_inv = 1`.

3. **Section 3 — `F4` `|S_3| = 6` Weyl-Chamber Higgs Fold:**
   - **Constructive `|S_3| = 6` braid-transposition closure (`s3_weyl_chambers_order_six_and_braid`):**
     Verifies the `6` distinct permutations of `{0, 1, 2}` generated by `s_1 = (0 1)` and
     `s_2 = (1 2)` together with the braid relation `s_1 ∘ s_2 ∘ s_1 = s_2 ∘ s_1 ∘ s_2`.
   - **Cleared `|S_3| = 6` Higgs fold identities & strict `q > 1` ordering
     (`f4_weyl_fold_higgs_identities_and_positivity`):**
     For `6 m_H = (q + 1 + qi) v` and `6 m_H^{Pl} = (q² + 1 + qi²) v` with `q * qi = 1`:
     proves `q² + 1 + qi² = 3 + (q - qi)²`, `(q² + 1 + qi²)² - 9 = (q - qi)² (6 + (q - qi)²)`,
     `6 m_H = 3 v` and `6 m_H^{Pl} = 3 v` (`2 m_H = 2 m_H^{Pl} = v`) at `q = qi = 1`, and strict
     inequalities `v < 2 m_H` and `2 m_H < 2 m_H^{Pl}` (`v < 2 m_H^{Pl}`) for all `1 < q` and `0 < v`
     over any `[IsStrictOrderedRing R]`.

Substrate deformation note: `q(x) > 1` is a **locally varying substrate deformation field** across
cosmic and gravitational patches (increasing in gravitational cusps and approaching `1⁺` near
conformal/horizon boundaries); `q_0 ≈ 1.10997858` is solely our local solar/galactic ambient patch
benchmark (`q0Anchor = "proton"`).
-/

namespace QOU.Nuclear.FccAlphaClusterSimplicialAndDimensionlessRatiosN44N47F4

/-! ## Section 1: `N44` Closed Tetrahedral `D_3` FCC Layer Polynomials & Hafstad–Teller Polyhedra -/

/-- Cleared nucleon count `3 * A_n = 2 * n * (n + 1) * (n + 2)` of the `n`-th closed tetrahedral
`D_3` FCC layer `L_n`. -/
def fccLayerThreeMulA {R : Type*} [CommRing R] (n : R) : R :=
  2 * n * (n + 1) * (n + 2)

/-- Exact integer nucleon count `A_n = 2 * n * (n + 1) * (n + 2) / 3` (`4, 16, 40, 80, 140`). -/
def fccLayerNucleonCount (n : ℕ) : ℕ :=
  2 * n * (n + 1) * (n + 2) / 3

/-- Exact `α`-cluster count `N_α(n) = n * (n + 1) * (n + 2) / 6` (`1, 4, 10, 20, 35`). -/
def fccLayerAlphaCount (n : ℕ) : ℕ :=
  n * (n + 1) * (n + 2) / 6

/-- Total simplicial `D_3` edge count `E_n = 2 * n * (2n - 1) * (n + 2)` of layer `L_n`. -/
def fccLayerEdgeCount {R : Type*} [CommRing R] (n : R) : R :=
  2 * n * (2 * n - 1) * (n + 2)

/-- Interior `k_e = 4` (`(t_e, o_e) = (2, 2)`) edge count `E_{n-1} = 2(n - 1)(2n - 3)(n + 1)`. -/
def fccLayerInteriorK4Edges {R : Type*} [CommRing R] (n : R) : R :=
  2 * (n - 1) * (2 * n - 3) * (n + 1)

/-- Terrace `k_e = 2` (`(t_e, o_e) = (1, 1)`) edge count `12 * n * (n - 1)`. -/
def fccLayerTerraceK2Edges {R : Type*} [CommRing R] (n : R) : R :=
  12 * n * (n - 1)

/-- Octahedral ridge `(t_e, o_e) = (0, 1)` edge count `12 * (n - 1)`. -/
def fccLayerRidgeK01Edges {R : Type*} [CommRing R] (n : R) : R :=
  12 * (n - 1)

/-- Corner-tetrahedron `(t_e, o_e) = (1, 0)` edge count `6`. -/
def fccLayerCornerK10Edges {R : Type*} [CommRing R] : R :=
  6

/-- Reduced numerator `(n - 1)² (2n + 3)` of the closed-layer dihedral closure fraction
`α_dih(L_n)`. -/
def alphaDihNum {R : Type*} [CommRing R] (n : R) : R :=
  (n - 1) ^ 2 * (2 * n + 3)

/-- Reduced denominator `n(2n - 1)(n + 2)` of the closed-layer dihedral closure fraction
`α_dih(L_n)` (`E_n = 2 · alphaDihDen n`). -/
def alphaDihDen {R : Type*} [CommRing R] (n : R) : R :=
  n * (2 * n - 1) * (n + 2)

/-- Total dihedral cell-excess sum `Σ_{e ∈ L_n} (k_e - 1) = 1 · #(k=2) + 3 · #(k=4)`. -/
def fccLayerDihedralExcessSum {R : Type*} [CommRing R] (n : R) : R :=
  fccLayerTerraceK2Edges n + 3 * fccLayerInteriorK4Edges n

/-- Exact integer table of closed tetrahedral `D_3` layers `n = 1..5`:
`A_n ∈ [4, 16, 40, 80, 140]`, `N_α(n) ∈ [1, 4, 10, 20, 35]`, and
`E_n ∈ [6, 48, 150, 336, 630]`, with `A_n = 4 * N_α(n)` and `3 * A_n = 2 n(n + 1)(n + 2)` for all
`n ∈ ℕ`. -/
theorem fcc_layer_nucleon_and_edge_table (n : ℕ) :
    [1, 2, 3, 4, 5].map fccLayerNucleonCount = [4, 16, 40, 80, 140] ∧
      [1, 2, 3, 4, 5].map fccLayerAlphaCount = [1, 4, 10, 20, 35] ∧
      [1, 2, 3, 4, 5].map (fun k : ℤ => fccLayerEdgeCount k) = [6, 48, 150, 336, 630] ∧
      3 * fccLayerNucleonCount n = 2 * n * (n + 1) * (n + 2) ∧
      fccLayerNucleonCount n = 4 * fccLayerAlphaCount n := by
  have hdiv6 : ∀ k : ℕ, 6 ∣ k * (k + 1) * (k + 2) := by
    intro k
    induction k with
    | zero => exact ⟨0, rfl⟩
    | succ k ih =>
      rcases ih with ⟨q, hq⟩
      have h2 : 2 ∣ (k + 1) * (k + 2) := by
        rcases Nat.even_or_odd k with ⟨m, rfl⟩ | ⟨m, rfl⟩
        · exact ⟨(2 * m + 1) * (m + 1), by ring⟩
        · exact ⟨(m + 1) * (2 * m + 3), by ring⟩
      rcases h2 with ⟨a, ha⟩
      refine ⟨q + a, ?_⟩
      calc (k + 1) * (k + 1 + 1) * (k + 1 + 2)
          = k * (k + 1) * (k + 2) + 3 * ((k + 1) * (k + 2)) := by ring
        _ = 6 * q + 3 * (2 * a) := by rw [hq, ha]
        _ = 6 * (q + a) := by ring
  rcases hdiv6 n with ⟨q, hq⟩
  refine ⟨by decide, by decide, by decide, ?_, ?_⟩
  · unfold fccLayerNucleonCount
    have h2q : 2 * n * (n + 1) * (n + 2) = 3 * (4 * q) := by
      calc 2 * n * (n + 1) * (n + 2) = 2 * (n * (n + 1) * (n + 2)) := by ring
        _ = 2 * (6 * q) := by rw [hq]
        _ = 3 * (4 * q) := by ring
    rw [h2q, Nat.mul_div_right _ (by norm_num)]
  · unfold fccLayerNucleonCount fccLayerAlphaCount
    have h2q : 2 * n * (n + 1) * (n + 2) = 3 * (4 * q) := by
      calc 2 * n * (n + 1) * (n + 2) = 2 * (n * (n + 1) * (n + 2)) := by ring
        _ = 2 * (6 * q) := by rw [hq]
        _ = 3 * (4 * q) := by ring
    rw [h2q, hq, Nat.mul_div_right _ (by norm_num), Nat.mul_div_right _ (by norm_num)]

/-- **Exact `(t_e, o_e)` Boundary/Interior Edge Partition (`N44`, Part A):**
Over ANY `[CommRing R]`, the `k_e ∈ {1, 2, 4}` boundary/interior edge classes sum identically to
`E_n`: `6 + 12(n - 1) + 12 n(n - 1) + E_{n-1} = E_n`, with `E_{n-1}(n) = fccLayerEdgeCount (n - 1)`. -/
theorem fcc_layer_edge_partition_identity {R : Type*} [CommRing R] (n : R) :
    fccLayerCornerK10Edges + fccLayerRidgeK01Edges n +
        fccLayerTerraceK2Edges n + fccLayerInteriorK4Edges n =
      fccLayerEdgeCount n ∧
      fccLayerInteriorK4Edges n = fccLayerEdgeCount (n - 1) := by
  refine ⟨?_, ?_⟩
  · unfold fccLayerCornerK10Edges fccLayerRidgeK01Edges fccLayerTerraceK2Edges
      fccLayerInteriorK4Edges fccLayerEdgeCount
    ring
  · unfold fccLayerInteriorK4Edges fccLayerEdgeCount
    ring

/-- **Cleared Dihedral Closure Fraction Identities (`N44`, Part B):**
Over ANY `[CommRing R]`:
1. `Σ_{e ∈ L_n} (k_e - 1) = 6 * (n - 1)² * (2n + 3) = 6 * alphaDihNum n`;
2. `3 * E_n = 6 * n * (2n - 1) * (n + 2) = 6 * alphaDihDen n`;
3. Cross-multiplied exact closure values for `n = 1..5`:
   `(0/1, 7/24, 12/25, 33/56, 208/315)`. -/
theorem fcc_dihedral_closure_fraction_identities {R : Type*} [CommRing R] (n : R) :
    fccLayerDihedralExcessSum n = 6 * alphaDihNum n ∧
      3 * fccLayerEdgeCount n = 6 * alphaDihDen n ∧
      alphaDihNum (1 : ℤ) = 0 ∧
      alphaDihNum (2 : ℤ) * 24 = 7 * alphaDihDen (2 : ℤ) ∧
      alphaDihNum (3 : ℤ) * 25 = 12 * alphaDihDen (3 : ℤ) ∧
      alphaDihNum (4 : ℤ) * 56 = 33 * alphaDihDen (4 : ℤ) ∧
      alphaDihNum (5 : ℤ) * 315 = 208 * alphaDihDen (5 : ℤ) := by
  refine ⟨?_, ?_, by decide, by decide, by decide, by decide, by decide⟩
  · unfold fccLayerDihedralExcessSum fccLayerTerraceK2Edges fccLayerInteriorK4Edges alphaDihNum
    ring
  · unfold fccLayerEdgeCount alphaDihDen
    ring

/-- **Strict Monotonicity of Closed-Layer Dihedral Closure `α_dih(L_n)` (`N44`, Part C):**
Over ANY `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, for every `n ≥ 1` (`1 ≤ n`),
`0 < alphaDihDen n`, `alphaDihNum n < alphaDihDen n`, and
`alphaDihNum n * alphaDihDen (n + 1) < alphaDihNum (n + 1) * alphaDihDen n` (strictly increasing
toward `1` from below). -/
theorem fcc_dihedral_closure_strictly_increasing {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {n : R} (hn : 1 ≤ n) :
    0 < alphaDihDen n ∧
      alphaDihNum n < alphaDihDen n ∧
      alphaDihNum n * alphaDihDen (n + 1) < alphaDihNum (n + 1) * alphaDihDen n := by
  set m : R := n - 1
  have hm : 0 ≤ m := sub_nonneg.mpr hn
  have hnm : n = m + 1 := by simp [m]
  have hden_eq : alphaDihDen n = (m + 1) * (2 * m + 1) * (m + 3) := by
    rw [hnm]; unfold alphaDihDen; ring
  have hcomp_eq : alphaDihDen n - alphaDihNum n = 4 * m ^ 2 + 10 * m + 3 := by
    rw [hnm]; unfold alphaDihDen alphaDihNum; ring
  have hmono_eq :
      alphaDihNum (n + 1) * alphaDihDen n - alphaDihNum n * alphaDihDen (n + 1) =
        8 * m ^ 4 + 56 * m ^ 3 + 136 * m ^ 2 + 118 * m + 21 := by
    rw [hnm]; unfold alphaDihNum alphaDihDen; ring
  have hm2 : 0 ≤ m ^ 2 := sq_nonneg m
  have hm3 : 0 ≤ m ^ 3 := by
    have : m ^ 3 = m * m ^ 2 := by ring
    rw [this]; exact mul_nonneg hm hm2
  have hm4 : 0 ≤ m ^ 4 := by
    have : m ^ 4 = m ^ 2 * m ^ 2 := by ring
    rw [this]; exact mul_nonneg hm2 hm2
  refine ⟨?_, ?_, ?_⟩
  · rw [hden_eq]
    have h1 : 0 < m + 1 := by linarith
    have h2 : 0 < 2 * m + 1 := by linarith
    have h3 : 0 < m + 3 := by linarith
    exact mul_pos (mul_pos h1 h2) h3
  · have hpos : 0 < alphaDihDen n - alphaDihNum n := by
      rw [hcomp_eq]; linarith
    linarith
  · have hpos :
        0 < alphaDihNum (n + 1) * alphaDihDen n - alphaDihNum n * alphaDihDen (n + 1) := by
      rw [hmono_eq]; linarith
    linarith

/-- **Surface Complement Identity and Exact Degree-9/Degree-8 Cancellation for `c_surf³ = 16/3`
(`N44`, Part D):**
Over ANY `[CommRing R]`:
1. `alphaDihDen n - alphaDihNum n = 4 n² + 2 n - 3` (so `E_n - 2 · alphaDihNum n = 2(4n² + 2n - 3)`);
2. In the cleared asymptotic surface-cube product `(4n² + 2n - 3)³ · (3 A_n)` vs
   `16 · (alphaDihDen n)³` (encoding `3 · (1 - α_dih(L_n))³ · A_n → 16`, i.e.
   `c_surf³ = 16/3`), **both** the `128 n⁹` leading terms and the `O(n⁸)` subleading terms cancel
   identically, leaving the exact degree-7 polynomial remainder
   `160 n⁷ + 256 n⁶ - 576 n⁵ - 580 n⁴ + 686 n³ + 54 n² - 108 n` (establishing
   `1 - α_dih(L_n) = (16/3)^{1/3} A_n^{-1/3} + O(A_n^{-1})` with zero `O(A_n^{-2/3})` term on
   closed tetrahedral layers!). -/
theorem fcc_surface_complement_and_asymptotic_16_over_3 {R : Type*} [CommRing R] (n : R) :
    alphaDihDen n - alphaDihNum n = 4 * n ^ 2 + 2 * n - 3 ∧
      fccLayerEdgeCount n - 2 * alphaDihNum n = 2 * (4 * n ^ 2 + 2 * n - 3) ∧
      (4 * n ^ 2 + 2 * n - 3) ^ 3 * fccLayerThreeMulA n =
        16 * (alphaDihDen n) ^ 3 +
          (160 * n ^ 7 + 256 * n ^ 6 - 576 * n ^ 5 - 580 * n ^ 4 +
            686 * n ^ 3 + 54 * n ^ 2 - 108 * n) := by
  refine ⟨?_, ?_, ?_⟩
  · unfold alphaDihDen alphaDihNum; ring
  · unfold fccLayerEdgeCount alphaDihNum; ring
  · unfold fccLayerThreeMulA alphaDihDen; ring

/-- Integer lattice point in `ℤ³`. -/
abbrev LatticePt := ℤ × ℤ × ℤ

/-- The `4` nucleon sites of the fundamental `K_4` `α`-tetrahedron in `D_3`. -/
def alphaK4Sites : List LatticePt :=
  [(0, 0, 0), (0, 1, 1), (1, 0, 1), (1, 1, 0)]

/-- Squared Euclidean distance in `ℤ³`. -/
def sqDist3 (p q : LatticePt) : ℤ :=
  (p.1 - q.1) ^ 2 + (p.2.1 - q.2.1) ^ 2 + (p.2.2 - q.2.2) ^ 2

/-- Pure `Bool` pairwise-distinctness test on `List LatticePt`. -/
def nodupPtsBool : List LatticePt → Bool
  | [] => true
  | p :: ps => !(ps.contains p) && nodupPtsBool ps

/-- Count unordered pairs in `pts` at exact squared Euclidean distance `d2`. -/
def countPairsAtSqDist (d2 : ℤ) : List LatticePt → ℕ
  | [] => 0
  | p :: ps => (ps.filter (fun q => sqDist3 p q == d2)).length + countPairsAtSqDist d2 ps

/-- Expand a list of `2 D_3` `α`-cluster centres into its `4 N_α` nucleon sites `c + u` (`u ∈ K_4`). -/
def expandAlphaPolyhedron (centres : List LatticePt) : List LatticePt :=
  centres.flatMap (fun c =>
    alphaK4Sites.map (fun u => (c.1 + u.1, c.2.1 + u.2.1, c.2.2 + u.2.2)))

/-- Verify an `N_α`-cluster `2 D_3` specification: all `4 N_α` nucleon sites lie in `D_3`
(`x + y + z ≡ 0 mod 2`) and are pairwise distinct, and return its inter-`α` nucleon hinge count
`E_total - 6 N_α` (also checking `centre_bonds == E_total - 6 N_α`). -/
def evalAlphaPolyhedronHinges (centres : List LatticePt) : Option ℕ :=
  let nAlpha := centres.length
  let pts := expandAlphaPolyhedron centres
  let inD3 := pts.all (fun p => (p.1 + p.2.1 + p.2.2) % 2 == 0)
  let disjoint := (pts.length == 4 * nAlpha) && nodupPtsBool pts
  let centreBonds := countPairsAtSqDist 8 centres
  let totalEdges := countPairsAtSqDist 2 pts
  let interHinges := totalEdges - 6 * nAlpha
  if inD3 && disjoint && (totalEdges >= 6 * nAlpha) && (centreBonds == interHinges) then
    some interHinges
  else
    none

/-- The `10` explicit `2 D_3` `α`-cluster centre configurations for `N_α = 1..10` (`4He` through
`40Ca`, matching `ntable_tier2_n44_fcc_cluster_n47_f4_probe.py`). -/
def tenFccAlphaPolyhedraCentres : List (List LatticePt) :=
  [ [(0, 0, 0)],
    [(0, 0, 0), (0, 2, 2)],
    [(0, 0, 0), (0, 2, 2), (2, 0, 2)],
    [(0, 0, 0), (0, 2, 2), (2, 0, 2), (2, 2, 0)],
    [(0, 2, 2), (2, 0, 2), (2, 4, 2), (4, 2, 2), (2, 2, 0)],
    [(0, 2, 2), (2, 0, 2), (2, 2, 0), (2, 4, 2), (4, 2, 2), (2, 2, 4)],
    [(0, 0, 0), (0, 2, 2), (2, 0, 2), (2, 2, 0), (2, 4, 2), (4, 2, 2), (2, 2, 4)],
    [(0, 0, 0), (0, 2, 2), (2, 0, 2), (2, 2, 0), (2, 4, 2), (4, 2, 2), (2, 2, 4), (0, 4, 4)],
    [(0, 0, 0), (0, 2, 2), (2, 0, 2), (2, 2, 0), (2, 4, 2), (4, 2, 2), (2, 2, 4), (0, 4, 4),
     (4, 0, 4)],
    [(0, 0, 0), (0, 2, 2), (2, 0, 2), (2, 2, 0), (0, 4, 4), (4, 0, 4), (4, 4, 0), (2, 2, 4),
     (2, 4, 2), (4, 2, 2)] ]

/-- Cleared `3 ×` integer coordinates of the `{111}`-reflected `D_{3h}` trigonal-bipyramid twin
for `20Ne` (`N_α = 5`, mirror apex `(8/3, 8/3, 8/3) → (8, 8, 8)`, squared bond distance
`9 × 8 = 72`). -/
def ne20TrigonalBipyramidCentres3x : List LatticePt :=
  [(0, 0, 0), (0, 6, 6), (6, 0, 6), (6, 6, 0), (8, 8, 8)]

/-- **Explicit `2 D_3` Hafstad–Teller `α`-Cluster Bond Table (`N_α = 1..10`) and `D_{3h}` `20Ne`
Twin (`N44`, Part E):**
All `10` vertex-disjoint `2 D_3` `α`-cluster polyhedra (`4He..40Ca`) lie in `D_3` with `4 N_α`
distinct nucleon sites and exact inter-`α` hinge sequence `[0, 1, 3, 6, 8, 12, 15, 18, 21, 24]`,
while the `{111}`-reflected `D_{3h}` trigonal bipyramid twin for `20Ne` (`N_α = 5`) realizes
Hafstad–Teller's `9` equilateral `α`–`α` bonds. -/
theorem hafstad_teller_2d3_alpha_polyhedra_and_ne20_twin :
    tenFccAlphaPolyhedraCentres.map evalAlphaPolyhedronHinges =
      ([0, 1, 3, 6, 8, 12, 15, 18, 21, 24] : List ℕ).map Option.some ∧
      nodupPtsBool ne20TrigonalBipyramidCentres3x = true ∧
      countPairsAtSqDist 72 ne20TrigonalBipyramidCentres3x = 9 := by
  decide

/-! ## Section 2: `N47` Regular Tetrahedron `1/4` Altitude vs `1/3` Spatial Ratios & `μ λ̄_π = 2` -/

/-- `3`-vector over `[CommRing R]` (`Fin 3 → R`). -/
abbrev Vec3R (R : Type*) := Fin 3 → R

/-- Standard Euclidean dot product `u_0 v_0 + u_1 v_1 + u_2 v_2` on `Vec3R R`. -/
def dot3 {R : Type*} [CommRing R] (u v : Vec3R R) : R :=
  u 0 * v 0 + u 1 * v 1 + u 2 * v 2

/-- Squared Euclidean norm `u · u` on `Vec3R R`. -/
def normSq3 {R : Type*} [CommRing R] (u : Vec3R R) : R :=
  dot3 u u

/-- Difference `u - v` on `Vec3R R`. -/
def sub3 {R : Type*} [CommRing R] (u v : Vec3R R) : Vec3R R :=
  fun i => u i - v i

/-- The `4` vertices `{(1,1,1), (1,-1,-1), (-1,1,-1), (-1,-1,1)}` of the cube-inscribed regular
tetrahedron over `[CommRing R]`. -/
def cubeTetVertex {R : Type*} [CommRing R] : Fin 4 → Vec3R R
  | 0 => fun | 0 => 1 | 1 => 1 | 2 => 1
  | 1 => fun | 0 => 1 | 1 => -1 | 2 => -1
  | 2 => fun | 0 => -1 | 1 => 1 | 2 => -1
  | 3 => fun | 0 => -1 | 1 => -1 | 2 => 1

/-- Cleared `3 ×` centroid `v_1 + v_2 + v_3 = (-1, -1, -1)` of face `F_0` opposite `v_0`. -/
def cubeTetThreeMulFace0 {R : Type*} [CommRing R] : Vec3R R :=
  fun i => cubeTetVertex 1 i + cubeTetVertex 2 i + cubeTetVertex 3 i

/-- Cleared `3 ×` altitude vector `3 v_0 - 3 f_0 = (4, 4, 4)` from face `F_0` to apex `v_0`. -/
def cubeTetThreeMulAlt0 {R : Type*} [CommRing R] : Vec3R R :=
  fun i => 3 * cubeTetVertex 0 i - cubeTetThreeMulFace0 i

/-- Outward normal direction `(-1, -1, -1)` of face `F_0` (opposite `v_0 = (1, 1, 1)`). -/
def cubeTetOutwardNormal0 {R : Type*} [CommRing R] : Vec3R R
  | 0 => -1 | 1 => -1 | 2 => -1

/-- Outward normal direction `(-1, 1, 1)` of face `F_1` (opposite `v_1 = (1, -1, -1)`). -/
def cubeTetOutwardNormal1 {R : Type*} [CommRing R] : Vec3R R
  | 0 => -1 | 1 => 1 | 2 => 1

/-- Standard `i`-th Cartesian basis vector `e_i` on `Vec3R R`. -/
def axisBasis3 {R : Type*} [CommRing R] (a : Fin 3) : Vec3R R :=
  fun i => if i = a then 1 else 0

/-- **`N47` Regular Tetrahedron `1/4` Altitude vs `1/3` Circumradius, Dihedral Cosine, and 3-Axis
Isotropic Variance Theorem:**
Over ANY `[CommRing R]`:
1. Every distinct vertex pair `(a ≠ b)` of `cubeTetVertex` has squared edge length `8`;
2. Every vertex `a : Fin 4` has squared circumradius `R_circ² = normSq3 (cubeTetVertex a) = 3`;
3. Cleared opposite-face centroid `3 f_0 = (-1, -1, -1)` has `‖3 f_0‖² = 3`, establishing
   `9 r_in² = R_circ²` (**`r_in / R_circ = 1/3`**);
4. Cleared altitude `3 H_alt = 3 v_0 - 3 f_0 = (4, 4, 4)` has `‖3 H_alt‖² = 48 = 16 · ‖3 f_0‖²`,
   establishing `16 r_in² = H_alt²` (**`r_in / H_alt = 1/4`**);
5. Dihedral cosine between adjacent face normals satisfies
   `3 * (- dot3 n_0 n_1) = normSq3 n_0` (`cos θ_T = 1/3`, with `‖n_0‖² = ‖n_1‖² = 3`);
6. 3-axis isotropic directional projection satisfies
   `(u · e_0)² + (u · e_1)² + (u · e_2)² = ‖u‖²` for EVERY `u : Vec3R R` (so the 3-axis mean
   projection equals `(1/3) ‖u‖²`). -/
theorem regular_tetrahedron_quarter_and_third_ratios {R : Type*} [CommRing R] (u : Vec3R R) :
    (∀ a b : Fin 4, a ≠ b → normSq3 (sub3 (cubeTetVertex (R := R) a) (cubeTetVertex b)) = 8) ∧
      (∀ a : Fin 4, normSq3 (cubeTetVertex (R := R) a) = 3) ∧
      normSq3 (cubeTetThreeMulFace0 (R := R)) = 3 ∧
      normSq3 (cubeTetThreeMulFace0 (R := R)) = normSq3 (cubeTetVertex 0) ∧
      normSq3 (cubeTetThreeMulAlt0 (R := R)) = 16 * normSq3 (cubeTetThreeMulFace0 (R := R)) ∧
      normSq3 (cubeTetOutwardNormal0 (R := R)) = 3 ∧
      normSq3 (cubeTetOutwardNormal1 (R := R)) = 3 ∧
      3 * (-dot3 (cubeTetOutwardNormal0 (R := R)) cubeTetOutwardNormal1) =
        normSq3 (cubeTetOutwardNormal0 (R := R)) ∧
      (dot3 u (axisBasis3 0)) ^ 2 + (dot3 u (axisBasis3 1)) ^ 2 + (dot3 u (axisBasis3 2)) ^ 2 =
        normSq3 u := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intros a b hab
    fin_cases a <;> fin_cases b <;>
      first
      | exact absurd rfl hab
      | (simp [normSq3, dot3, sub3, cubeTetVertex]; norm_num)
  · intro a
    fin_cases a <;> (simp [normSq3, dot3, cubeTetVertex]; norm_num)
  · simp [normSq3, dot3, cubeTetThreeMulFace0, cubeTetVertex]; norm_num
  · simp [normSq3, dot3, cubeTetThreeMulFace0, cubeTetVertex]
  · simp [normSq3, dot3, cubeTetThreeMulAlt0, cubeTetThreeMulFace0, cubeTetVertex]; norm_num
  · simp [normSq3, dot3, cubeTetOutwardNormal0]; norm_num
  · simp [normSq3, dot3, cubeTetOutwardNormal1]; norm_num
  · simp [normSq3, dot3, cubeTetOutwardNormal0, cubeTetOutwardNormal1]; norm_num
  · simp [normSq3, dot3, axisBasis3]; ring

/-- **`N47` Two-Pion Compton-Diameter Screening & Homothety Invariance (`μ λ̄_π = 2`, `μ d = 3`):**
Over ANY `[CommRing R]`, if the strand-pair Yukawa range `a` and close-packed nucleon spacing `d`
satisfy `2 * a = lam_pi` and `2 * d = 3 * lam_pi`, and the inverse-range screening mass `μ`
satisfies `μ * a = 1`, then `d = 3 * a` (or `2 * d = 6 * a`), `μ * lam_pi = 2`, and `μ * d = 3`
(or `2 * (μ * d) = 6`), and both products are invariant under any invertible spatial homothety
`κ * κ_inv = 1`. -/
theorem yukawa_two_pion_compton_diameter_invariants {R : Type*} [CommRing R]
    {a d lam_pi μ κ κ_inv : R} (ha : 2 * a = lam_pi) (hd : 2 * d = 3 * lam_pi)
    (hμ : μ * a = 1) (hκ : κ * κ_inv = 1) :
    2 * d = 6 * a ∧
      μ * lam_pi = 2 ∧
      (μ * κ_inv) * (κ * lam_pi) = 2 ∧
      2 * (μ * d) = 6 ∧
      2 * ((μ * κ_inv) * (κ * d)) = 6 := by
  have hml : μ * lam_pi = 2 := by
    linear_combination -μ * ha + 2 * hμ
  have h2md : 2 * (μ * d) = 6 := by
    linear_combination μ * hd - 3 * μ * ha + 6 * hμ
  refine ⟨?_, hml, ?_, h2md, ?_⟩
  · linear_combination hd - 3 * ha
  · linear_combination (μ * lam_pi) * hκ + hml
  · linear_combination 2 * (μ * d) * hκ + h2md

/-! ## Section 3: `F4` `|S_3| = 6` Weyl-Chamber Higgs Fold -/

/-- Adjacent transposition `s_1 = (0 1)` on `{0, 1, 2}` represented as a length-3 image list. -/
def s3Gen1 : List ℕ := [1, 0, 2]

/-- Adjacent transposition `s_2 = (1 2)` on `{0, 1, 2}` represented as a length-3 image list. -/
def s3Gen2 : List ℕ := [0, 2, 1]

/-- Composition `(p ∘ q)(i) = p[q[i]]` on length-3 permutations. -/
def compPerm3 (p q : List ℕ) : List ℕ :=
  [p.getD (q.getD 0 0) 0, p.getD (q.getD 1 0) 0, p.getD (q.getD 2 0) 0]

/-- The `6` Weyl chambers of `S_3 ≅ B_3 / P_3` generated as `{id, s_1, s_2, s_1 s_2, s_2 s_1, s_1 s_2 s_1}`. -/
def s3SixChambers : List (List ℕ) :=
  [ [0, 1, 2],
    s3Gen1,
    s3Gen2,
    compPerm3 s3Gen1 s3Gen2,
    compPerm3 s3Gen2 s3Gen1,
    compPerm3 (compPerm3 s3Gen1 s3Gen2) s3Gen1 ]

/-- Pure `Bool` pairwise-distinctness test on `List (List ℕ)`. -/
def nodupPermsBool : List (List ℕ) → Bool
  | [] => true
  | p :: ps => !(ps.contains p) && nodupPermsBool ps

/-- Constructive verification that `|S_3| = 6`, all `6` Weyl-chamber words are pairwise distinct
and closed under left multiplication by `s_1` and `s_2`, and `s_1 ∘ s_2 ∘ s_1 = s_2 ∘ s_1 ∘ s_2`. -/
theorem s3_weyl_chambers_order_six_and_braid :
    s3SixChambers.length = 6 ∧
      nodupPermsBool s3SixChambers = true ∧
      compPerm3 (compPerm3 s3Gen1 s3Gen2) s3Gen1 =
        compPerm3 (compPerm3 s3Gen2 s3Gen1) s3Gen2 ∧
      (s3SixChambers.all (fun w =>
        s3SixChambers.contains (compPerm3 s3Gen1 w) &&
          s3SixChambers.contains (compPerm3 s3Gen2 w))) = true := by
  decide

/-- **`F4` `|S_3| = 6` Weyl-Chamber Higgs Fold Algebraic & Ordered-Ring Theorem:**
Over ANY `[CommRing R]` with `q * qi = 1`, let `6 m_H = (q + 1 + qi) v` (half-step Hecke symmetric
fold) and `6 m_H_Pl = (q² + 1 + qi²) v` (balanced `U_q(su_2)` spin-1 Plancherel fold):
1. Cleared excess identities:
   `6 * m_H - 3 * v = (q - 1) * (1 - qi) * v` and
   `6 * m_H_Pl = (3 + (q - qi) ^ 2) * v`;
2. Quartic Plancherel skein identity (`72 λ_Pl = (q² + 1 + qi²)²`):
   `(q ^ 2 + 1 + qi ^ 2) ^ 2 - 9 = (q - qi) ^ 2 * (6 + (q - qi) ^ 2)`;
3. Balanced-minus-halfstep separation:
   `6 * m_H_Pl - 6 * m_H = (q - 1) * (1 - qi) * (q + qi + 1) * v`;
4. Classical `q = qi = 1` limit: `(1 + 1 + 1) * v = 3 * v` and `(1 ^ 2 + 1 + 1 ^ 2) * v = 3 * v`
   (`2 m_H = 2 m_H_Pl = v`);
5. Strict `q > 1` ordering over `[IsStrictOrderedRing R]`: whenever `1 < q` and `0 < v`,
   **`v < 2 * m_H`** and **`2 * m_H < 2 * m_H_Pl`** (`v < 2 * m_H_Pl`). -/
theorem f4_weyl_fold_higgs_identities_and_positivity {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {q qi v m_H m_H_Pl : R}
    (hq : q * qi = 1)
    (hmH : 6 * m_H = (q + 1 + qi) * v)
    (hmPl : 6 * m_H_Pl = (q ^ 2 + 1 + qi ^ 2) * v) :
    6 * m_H - 3 * v = (q - 1) * (1 - qi) * v ∧
      6 * m_H_Pl = (3 + (q - qi) ^ 2) * v ∧
      (q ^ 2 + 1 + qi ^ 2) ^ 2 - 9 = (q - qi) ^ 2 * (6 + (q - qi) ^ 2) ∧
      6 * m_H_Pl - 6 * m_H = (q - 1) * (1 - qi) * (q + qi + 1) * v ∧
      (q = 1 → qi = 1 → 2 * m_H = v ∧ 2 * m_H_Pl = v) ∧
      (1 < q → 0 < v → v < 2 * m_H ∧ 2 * m_H < 2 * m_H_Pl ∧ v < 2 * m_H_Pl) := by
  have hexcess : 6 * m_H - 3 * v = (q - 1) * (1 - qi) * v := by
    linear_combination hmH + v * hq
  have hbal : 6 * m_H_Pl = (3 + (q - qi) ^ 2) * v := by
    linear_combination hmPl + 2 * v * hq
  have hquartic : (q ^ 2 + 1 + qi ^ 2) ^ 2 - 9 = (q - qi) ^ 2 * (6 + (q - qi) ^ 2) := by
    linear_combination (4 * q ^ 2 - 4 * q * qi + 4 * qi ^ 2 + 8) * hq
  have hgap : 6 * m_H_Pl - 6 * m_H = (q - 1) * (1 - qi) * (q + qi + 1) * v := by
    linear_combination hmPl - hmH + (q + qi - 1) * v * hq
  refine ⟨hexcess, hbal, hquartic, hgap, ?_, ?_⟩
  · intros hq1 hqi1
    subst hq1; subst hqi1
    constructor <;> linarith
  · intros hq1 hv
    have hqpos : 0 < q := lt_trans zero_lt_one hq1
    have hqipos : 0 < qi := by
      by_contra hle
      push_neg at hle
      have hmul : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hqpos) hle
      rw [hq] at hmul
      exact not_lt_of_ge hmul zero_lt_one
    have hqilt1 : qi < 1 := by
      have hmul : (q - 1) * qi > 0 := mul_pos (sub_pos.mpr hq1) hqipos
      have hexp : (q - 1) * qi = 1 - qi := by linear_combination hq
      linarith
    have h1 : 0 < (q - 1) * (1 - qi) * v :=
      mul_pos (mul_pos (sub_pos.mpr hq1) (sub_pos.mpr hqilt1)) hv
    have h2 : 0 < (q - 1) * (1 - qi) * (q + qi + 1) * v :=
      mul_pos (mul_pos (mul_pos (sub_pos.mpr hq1) (sub_pos.mpr hqilt1)) (by linarith)) hv
    have hgt1 : v < 2 * m_H := by linarith
    have hgt2 : 2 * m_H < 2 * m_H_Pl := by linarith
    exact ⟨hgt1, hgt2, lt_trans hgt1 hgt2⟩

end QOU.Nuclear.FccAlphaClusterSimplicialAndDimensionlessRatiosN44N47F4
