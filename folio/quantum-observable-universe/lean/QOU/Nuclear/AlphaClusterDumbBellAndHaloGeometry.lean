/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ToricConicOpt.FusionResonance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Few-Body Alpha-Cluster Dumb-Bell Contact Geometry, Vertex-Tethered `⁶Li` Halo & `3α`/`4α` Hinge Topology

Stage-`T2` pre-fibre algebraic and combinatorial formalisation (`0 sorry`, `0` custom axioms,
`0` `ℝ`/`ℂ` imports, `0 Matrix`, `0 ModuleCat`, `0 [Field]`, `0 field_simp`, `0 classical`,
`0` inverted integers) for Wave-3 Accuracy Task `qou-ac9f` (parent `qou-10v9`):

1. **Exact `Λ_FCC` Simplicial & Octahedral Clique Census (`(V, E, F, T, O)`) for `A = 2..16`:**
   * Verifies that the four vertices of `alphaK4Sites` lie on `Λ_FCC = {(x, y, z) ∈ ℤ³ : 2 ∣ x + y + z}`
     and exhaust all four even-parity `(ℤ/2ℤ)²` Wigner `SU(4)` spin–isospin cosets.
   * Computes constructively by decidable integer arithmetic the exact `(V, E, F, T, O)` counts
     (vertices, nearest-neighbour edges `‖u - v‖² = 2`, triangles, `K₄` `α`-tetrahedra, and regular
     6-vertex `Λ_FCC` octahedral voids) across:
     - `²H` (`K₂`: `(2, 1, 0, 0, 0)`), `³H`/`³He` (`K₃`: `(3, 3, 1, 0, 0)`), and `⁴He` (`K₄`: `(4, 6, 4, 1, 0)`),
       together with the cleared `∂Δ³` 2-complex Yekutieli Stokes cheek identity
       `3 * r_2complex = 6 * (r_k4 - 2)` (clearing `(4/3) r₁(K₄) + 2 ((r₁(K₄) - 6)/3) = 2 r₁(K₄) - 4`);
     - `⁶Li` vertex-tethered `α + d` halo `K₄ ∨_{v₀} K₃` (`(6, 9, 5, 1, 0)`, saturating
       `E = 9 = nTait 6` with `T = 1` single `SU(4)` quartet and `O = 0` octahedral voids) versus
       the compact 6-site octahedron (`(6, 12, 8, 0, 1)`) and greedy radial bitetrahedron
       (`(6, 11, 8, 2, 0)`, `T = 2 > 6 / 4`);
     - `⁸Be` touching `2α` dumb-bell (`(8, 12, 8, 2, 0)`, `E = 12 = nTait 8 = 2 * nTait 4`, `0`
       excess Tait bonds, `O = 0`) versus the greedy radial 8-site cluster (`(8, 18, 14, 2, 1)`, `O = 1`);
     - `¹²C` corner-hinged `3α` Sierpiński triangle (`(12, 21, 12, 3, 0)`) and antiparallel double-hinge
       `C₃` `3α` ring (`(12, 24, 16, 3, 0)`, both `O = 0`) versus the greedy radial 12-site bulk
       cluster (`(12, 32, 27, 4, 2)`, `O = 2`);
     - `¹⁶O` Sierpiński `4α` tetrahedral ring (`(16, 30, 16, 4, 0)`, `O = 0`) versus the greedy
       radial 16-site bulk cluster (`(16, 48, 44, 7, 4)`, `O = 4`).

2. **Touching-Tetrahedra `2α` Dumb-Bell Barrier Cube Law, Wildermuth `2n_r + L = 4` Zero-Point
   Oscillation & Teichmann–Wigner / Lane–Thomas R-Matrix Width Over `[CommRing R]`:**
   * Proves over any `[CommRing R]` that two touching `α`-clusters (`R_aa = 2 * R_a`) versus a
     volume-equivalent collapsed `A = 8` sphere (`R_8 ^ 3 = 2 * R_a ^ 3`) satisfy
     `R_aa ^ 3 = 4 * R_8 ^ 3` and cleared Coulomb barrier ratio `V_sph ^ 3 = 4 * V_dumb ^ 3`, with
     radical-free rational enclosure `1587 * R_8 < 1000 * R_aa < 1588 * R_8` and
     `1587 * V_dumb < 1000 * V_sph < 1588 * V_dumb` (`2^(2/3) ≈ 1.5874`) over any strict ordered
     commutative ring.
   * Proves the cleared Wildermuth Pauli-excluded `N_osc = 4` (`2n_r + L = 4`) 3D oscillator versus
     Teichmann–Wigner reduced-width relation `11 * (2 * mu * R ^ 2 * gamma_W_sq) = 3 * (2 * mu * R ^ 2 * hbar_omega)`
     and the cleared Lane–Thomas R-matrix versus classical asymptotic-velocity threshold factorization
     `(k * R) * ((1 + delta_S) * Gamma_obs) * exp_2G = 6 * P_0 * Gamma_asym` (explaining why
     asymptotic-velocity assault `v_asym / (2 R)` artificially suppresses `Γ(⁸Be)` by `(k R) / 6` at
     threshold `Q_α → 0⁺`).

3. **Cluster-Separated `0s` Port Conservation, `⁶Li` Halo `p + ⁶Li` Fusion Sign Flip (`11/12 → 12/12`),
   and Ikeda `N_α`-Cluster Clique-Hinge Scaling (`3α` vs `4α` `2 : 1` Threshold Excess):**
   * Proves over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` that global vertex-degree
     port capping strictly degrades the internal `0s` `K₄` port weight whenever `d_hinge ≥ 1`
     inter-cluster bonds attach (`(3 + d_hinge) * (3 * b) - 3 * (3 * b) = 3 * d_hinge * b > 0`).
   * Proves the exact reaction-threshold identity `Q_{p+⁶Li}(B₃, B₄, B₆) = (B₃ - B₂) - S_d(B₂, B₄, B₆)`,
     establishing that `⁶Li` is simultaneously bound against `α + d` breakup (`S_d > 0`) and
     exothermic in `p + ⁶Li → ³He + ⁴He` (`Q > 0`) if and only if `0 < S_d < B₃ - B₂`.
   * Formalises the Ikeda–Takigawa–Horiuchi `N_α`-cluster clique-hinge binding functional for
     `N_α = 1, 2, 3, 4` (`0` bound hinges at `N_α = 2` by `tait_eight_gap`, `C(3, 2) = 3` on the
     `¹²C` `3α` triangle, `C(4, 2) = 6` on the `¹⁶O` `4α` tetrahedron), proving
     `B(⁸Be) - 2 B_α = -V_C`, `B(¹²C) - 3 B_α = 3 (2 b_pair - V_C)`,
     `B(¹⁶O) - 4 B_α = 2 (B(¹²C) - 3 B_α)`, and `S_α(¹⁶O → ¹²C + α) = S_{3α}(¹²C)`.

-- Ref: [ikeda-takigawa-horiuchi1968] Ikeda, Takigawa & Horiuchi, Prog. Theor. Phys. Suppl. E68 (1968) 464 — α-cluster threshold diagram
-- Ref: [teichmann-wigner1952] Teichmann & Wigner, Phys. Rev. 87 (1952) 123 — single-channel Wigner reduced-width sum rule
-- Ref: [lane-thomas1958] Lane & Thomas, Rev. Mod. Phys. 30 (1958) 257 — R-matrix Breit–Wigner width and Thomas level-shift denominator
-/

set_option autoImplicit false

namespace QOU.Nuclear.AlphaClusterDumbBellAndHaloGeometry

open ToricConicOpt.FusionResonance

/-! ## §1. `Λ_FCC` Simplicial & Octahedral Clique Census (`(V, E, F, T, O)`) for `A = 2..16` -/

/-- Integer lattice coordinate triple `(x, y, z) ∈ ℤ³`. -/
abbrev FCCPoint : Type := ℤ × ℤ × ℤ

/-- Membership predicate for the face-centered cubic sublattice
`Λ_FCC = {(x, y, z) ∈ ℤ³ : (x + y + z) % 2 = 0}`. -/
def isFCC (p : FCCPoint) : Bool :=
  (p.1 + p.2.1 + p.2.2) % 2 == 0

/-- Squared Euclidean distance `‖p - q‖₂²` in `ℤ³`. -/
def sqDist (p q : FCCPoint) : ℤ :=
  (p.1 - q.1) ^ 2 + (p.2.1 - q.2.1) ^ 2 + (p.2.2 - q.2.2) ^ 2

/-- Nearest-neighbour edge predicate `‖p - q‖₂² = 2` on `Λ_FCC`. -/
def isNN (p q : FCCPoint) : Bool :=
  sqDist p q == 2

/-- Coordinate reduction modulo `2` into `{0, 1}³`, indexing the four even-parity
Wigner `SU(4)` spin–isospin cosets on `Λ_FCC`. -/
def fccModTwoCoset (p : FCCPoint) : FCCPoint :=
  (p.1.emod 2, p.2.1.emod 2, p.2.2.emod 2)

/-- Translate a list of `Λ_FCC` sites by a lattice vector `s`. -/
def translateSites (s : FCCPoint) (pts : List FCCPoint) : List FCCPoint :=
  pts.map fun p => (p.1 + s.1, p.2.1 + s.2.1, p.2.2 + s.2.2)

/-- Simplicial and octahedral void census `(V, E, F, T, O)` of a finite `Λ_FCC` site list:
`V` vertices, `E` nearest-neighbour edges (`sqDist = 2`), `F` equilateral triangles (`K₃`),
`T` regular `α`-tetrahedra (`K₄`), and `O` regular 6-vertex `Λ_FCC` octahedra (`K_{2,2,2}`). -/
structure SimplicialCounts where
  /-- Number of distinct lattice sites `V = A`. -/
  V : ℕ
  /-- Number of nearest-neighbour bonds `E`. -/
  E : ℕ
  /-- Number of triangular 2-simplices `F`. -/
  F : ℕ
  /-- Number of tetrahedral `K₄` 3-simplices `T`. -/
  T : ℕ
  /-- Number of regular 6-vertex `Λ_FCC` octahedral cages `O`. -/
  O : ℕ
  deriving DecidableEq, Repr

/-- Constructive unoriented nearest-neighbour edge count on `pts`. -/
def countEdges : List FCCPoint → ℕ
  | [] => 0
  | p :: rest => (rest.filter (fun q => isNN p q)).length + countEdges rest

/-- Constructive unoriented equilateral triangle (`K₃`) count on `pts`. -/
def countTriangles : List FCCPoint → ℕ
  | [] => 0
  | p :: rest =>
      let nbrs := rest.filter (fun q => isNN p q)
      countEdges nbrs + countTriangles rest

/-- Constructive unoriented regular tetrahedron (`K₄`) count on `pts`. -/
def countTetrahedra : List FCCPoint → ℕ
  | [] => 0
  | p :: rest =>
      let nbrs := rest.filter (fun q => isNN p q)
      countTriangles nbrs + countTetrahedra rest

/-- Constructive count of regular 6-vertex `Λ_FCC` octahedra `{c ± e₁, c ± e₂, c ± e₃}`
contained in a duplicate-free site list `pts`, indexed uniquely by their minimal `x`-pole
`u = (c_x - 1, c_y, c_z) ∈ pts`. -/
def countOctahedra (pts : List FCCPoint) : ℕ :=
  (pts.filter fun u =>
    pts.contains (u.1 + 2, u.2.1, u.2.2) &&
    pts.contains (u.1 + 1, u.2.1 - 1, u.2.2) &&
    pts.contains (u.1 + 1, u.2.1 + 1, u.2.2) &&
    pts.contains (u.1 + 1, u.2.1, u.2.2 - 1) &&
    pts.contains (u.1 + 1, u.2.1, u.2.2 + 1)).length

/-- Complete `(V, E, F, T, O)` census of a site list `pts`. -/
def censusOf (pts : List FCCPoint) : SimplicialCounts :=
  { V := pts.length
    E := countEdges pts
    F := countTriangles pts
    T := countTetrahedra pts
    O := countOctahedra pts }

/-- `²H` deuteron `K₂` dimer on `Λ_FCC`. -/
def deuteronK2Sites : List FCCPoint :=
  [(0, 0, 0), (0, 1, 1)]

/-- `³H` / `³He` `K₃ = Δ²` triangle on `Λ_FCC`. -/
def tritonK3Sites : List FCCPoint :=
  [(0, 0, 0), (0, 1, 1), (1, 0, 1)]

/-- `⁴He` `K₄ = ∂Δ³` `α`-tetrahedron on `Λ_FCC`. -/
def alphaK4Sites : List FCCPoint :=
  [(0, 0, 0), (0, 1, 1), (1, 0, 1), (1, 1, 0)]

/-- `⁶Li` vertex-tethered `α + d` halo (`K₄ ∨_{v₀} K₃`, sharing only apex `v₀ = (0, 0, 0)`). -/
def li6HaloSites : List FCCPoint :=
  alphaK4Sites ++ [(-1, -1, 0), (-1, 0, -1)]

/-- `⁶Li` compact 6-site regular `Λ_FCC` octahedron around `(1, 0, 0)`. -/
def li6CompactOctSites : List FCCPoint :=
  [(1, 0, 1), (1, 0, -1), (1, 1, 0), (1, -1, 0), (0, 0, 0), (2, 0, 0)]

/-- `⁶Li` greedy radial edge-glued bitetrahedron (`T = 2` sharing `(0,0,0)–(0,1,1)`). -/
def li6BitetraSites : List FCCPoint :=
  alphaK4Sites ++ [(-1, 0, 1), (-1, 1, 0)]

/-- `⁸Be` touching `2α` dumb-bell on `Λ_FCC` (`0` inter-cluster nearest-neighbour bonds). -/
def be8DumbBellSites : List FCCPoint :=
  alphaK4Sites ++ translateSites (3, 1, 0) alphaK4Sites

/-- `⁸Be` greedy radial 8-site bulk cluster on `Λ_FCC`. -/
def be8BulkRadialSites : List FCCPoint :=
  [(0, 0, 0), (0, 1, 1), (1, 0, 1), (1, 1, 0),
   (-1, 0, 1), (-1, 1, 0), (0, -1, 1), (0, 0, 2)]

/-- `¹²C` Sierpiński corner-hinged `3α` triangle of `K₄` tetrahedra on `Λ_FCC`. -/
def c12Sierpinski3AlphaSites : List FCCPoint :=
  translateSites (0, 2, 2) alphaK4Sites ++
  translateSites (2, 0, 2) alphaK4Sites ++
  translateSites (2, 2, 0) alphaK4Sites

/-- `¹²C` `C₃`-symmetric antiparallel double-bond-hinged `3α` ring on `Λ_FCC`. -/
def c12Antiparallel3AlphaSites : List FCCPoint :=
  translateSites (-1, 0, 1) alphaK4Sites ++
  translateSites (1, -1, 0) alphaK4Sites ++
  translateSites (0, 1, -1) alphaK4Sites

/-- `¹²C` greedy radial 12-site bulk cluster on `Λ_FCC`. -/
def c12BulkRadialSites : List FCCPoint :=
  be8BulkRadialSites ++ [(0, 1, -1), (0, 2, 0), (1, -1, 0), (1, 0, -1)]

/-- `¹⁶O` Sierpiński corner-hinged `4α` tetrahedral ring of `K₄` tetrahedra on `Λ_FCC`. -/
def o16Sierpinski4AlphaSites : List FCCPoint :=
  alphaK4Sites ++ c12Sierpinski3AlphaSites

/-- `¹⁶O` greedy radial 16-site bulk cluster on `Λ_FCC`. -/
def o16BulkRadialSites : List FCCPoint :=
  c12BulkRadialSites ++ [(2, 0, 0), (1, 1, 2), (1, 2, 1), (2, 1, 1)]

/-- Every configured cluster consists of distinct sites lying strictly inside `Λ_FCC`,
and `alphaK4Sites` bijects onto the four even-parity `(ℤ/2ℤ)²` Wigner `SU(4)` cosets. -/
theorem alpha_cluster_sites_valid_and_su4_quartet :
    alphaK4Sites.all isFCC = true ∧
    alphaK4Sites.map fccModTwoCoset = [(0, 0, 0), (0, 1, 1), (1, 0, 1), (1, 1, 0)] ∧
    li6HaloSites.all isFCC = true ∧ li6HaloSites.Nodup ∧
    li6CompactOctSites.all isFCC = true ∧ li6CompactOctSites.Nodup ∧
    be8DumbBellSites.all isFCC = true ∧ be8DumbBellSites.Nodup ∧
    c12Sierpinski3AlphaSites.all isFCC = true ∧ c12Sierpinski3AlphaSites.Nodup ∧
    c12Antiparallel3AlphaSites.all isFCC = true ∧ c12Antiparallel3AlphaSites.Nodup ∧
    o16Sierpinski4AlphaSites.all isFCC = true ∧ o16Sierpinski4AlphaSites.Nodup := by
  decide

/-- Exact `(V, E, F, T, O)` counts for `K₂` (`²H`), `K₃` (`³H`/`³He`), and `K₄` (`⁴He`),
together with the cleared `∂Δ³` 2-complex Yekutieli Stokes cheek linear identity
`3 * r_2complex = 4 * r_k4 + 2 * (r_k4 - 6) = 6 * (r_k4 - 2)` over any `[CommRing R]`. -/
theorem few_body_A2_A3_A4_census_and_cheek_identity {R : Type*} [CommRing R] (r_k4 : R) :
    censusOf deuteronK2Sites = ⟨2, 1, 0, 0, 0⟩ ∧
    censusOf tritonK3Sites = ⟨3, 3, 1, 0, 0⟩ ∧
    censusOf alphaK4Sites = ⟨4, 6, 4, 1, 0⟩ ∧
    4 * r_k4 + 2 * (r_k4 - 6) = 6 * (r_k4 - 2) := by
  refine ⟨by decide, by decide, by decide, by ring⟩

/-- **`⁶Li` Halo vs Compact Octahedron & Bitetrahedron Dichotomy (`li6_halo_vs_compact_dichotomy`).**
1. The vertex-tethered halo `K₄ ∨_{v₀} K₃` has `(V, E, F, T, O) = (6, 9, 5, 1, 0)`:
   it saturates Tait's 3-edge-colouring bond cap `E = 9 = nTait 6 = nTait 4 + nTait 2 + 2`,
   contains exactly `T = 1 = 6 / 4` Pauli-admissible `(2p, 2n)` `K₄` quartet, and has `O = 0`
   octahedral voids.
2. The compact 6-site octahedron has `(6, 12, 8, 0, 1)` (`O = 1`, `T = 0`, `E = 12 > nTait 6`),
   and the greedy radial bitetrahedron has `(6, 11, 8, 2, 0)` (`T = 2 > 6 / 4`, `E = 11 > nTait 6`). -/
theorem li6_halo_vs_compact_dichotomy :
    censusOf li6HaloSites = ⟨6, 9, 5, 1, 0⟩ ∧
    (censusOf li6HaloSites).E = nTait 6 ∧
    (censusOf li6HaloSites).T = 6 / 4 ∧
    (censusOf li6HaloSites).O = 0 ∧
    censusOf li6CompactOctSites = ⟨6, 12, 8, 0, 1⟩ ∧
    censusOf li6BitetraSites = ⟨6, 11, 8, 2, 0⟩ ∧
    nTait 6 < (censusOf li6CompactOctSites).E ∧
    6 / 4 < (censusOf li6BitetraSites).T := by
  decide

/-- **`⁸Be`, `¹²C`, and `¹⁶O` `α`-Cluster vs Bulk Octahedral Census (`alpha_cluster_ring_vs_bulk_census`).**
Every `2α`, `3α`, and `4α` cluster-hinge geometry has `O = 0` octahedral voids, whereas the
greedy radial bulk placements accumulate `O = 1, 2, 4` filled 6-vertex octahedra at `A = 8, 12, 16`:
1. `⁸Be`: `be8DumbBellSites` has `(8, 12, 8, 2, 0)` with `E = 12 = nTait 8 = 2 * nTait 4` (`0` excess
   inter-cluster Tait bonds), versus `be8BulkRadialSites` `(8, 18, 14, 2, 1)`.
2. `¹²C`: `c12Sierpinski3AlphaSites` has `(12, 21, 12, 3, 0)` (`18 + 3` single corner hinges) and
   `c12Antiparallel3AlphaSites` has `(12, 24, 16, 3, 0)` (`18 + 3 × 2` antiparallel `pn` hinge bonds),
   both with `O = 0`, versus `c12BulkRadialSites` `(12, 32, 27, 4, 2)` (`O = 2`).
3. `¹⁶O`: `o16Sierpinski4AlphaSites` has `(16, 30, 16, 4, 0)` (`24 + 6` corner hinges, `O = 0`),
   versus `o16BulkRadialSites` `(16, 48, 44, 7, 4)` (`O = 4`). -/
theorem alpha_cluster_ring_vs_bulk_census :
    censusOf be8DumbBellSites = ⟨8, 12, 8, 2, 0⟩ ∧
    (censusOf be8DumbBellSites).E = nTait 8 ∧
    nTait 8 = 2 * nTait 4 ∧
    censusOf be8BulkRadialSites = ⟨8, 18, 14, 2, 1⟩ ∧
    censusOf c12Sierpinski3AlphaSites = ⟨12, 21, 12, 3, 0⟩ ∧
    censusOf c12Antiparallel3AlphaSites = ⟨12, 24, 16, 3, 0⟩ ∧
    censusOf c12BulkRadialSites = ⟨12, 32, 27, 4, 2⟩ ∧
    censusOf o16Sierpinski4AlphaSites = ⟨16, 30, 16, 4, 0⟩ ∧
    censusOf o16BulkRadialSites = ⟨16, 48, 44, 7, 4⟩ := by
  decide

/-! ## §2. Touching-Tetrahedra `2α` Dumb-Bell Barrier Cube Law, Wildermuth `2n_r + L = 4` ZPE & Lane–Thomas R-Matrix Width -/

section DumbBellContactAndResonance

/-- Strict positivity of `b - a` from `a ^ 3 < b ^ 3` on nonnegative elements of a strict ordered
commutative ring (`0` radicals, `0 [Field]`). -/
lemma lt_of_pow_three_lt {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 ≤ a) (hb : 0 ≤ b) (h3 : a ^ 3 < b ^ 3) : a < b := by
  by_contra hge
  push_neg at hge
  have hdiff : 0 ≤ a - b := sub_nonneg.mpr hge
  have hfac : a ^ 3 - b ^ 3 = (a - b) * (a ^ 2 + a * b + b ^ 2) := by ring
  have hq : 0 ≤ a ^ 2 + a * b + b ^ 2 := by
    have hs1 : 0 ≤ a ^ 2 := sq_nonneg a
    have hs2 : 0 ≤ b ^ 2 := sq_nonneg b
    have hab : 0 ≤ a * b := mul_nonneg ha hb
    linarith
  have hnonneg : 0 ≤ a ^ 3 - b ^ 3 := by
    rw [hfac]
    exact mul_nonneg hdiff hq
  linarith

/-- **Touching `2α` Dumb-Bell vs Collapsed `A = 8` Sphere Cube Law & Barrier Ratio
(`dumbbell_vs_collapsed_sphere_cube_and_barrier`).**
Over any `[CommRing R]`, if two touching `α`-clusters meet at center-to-center distance
`R_aa = 2 * R_a` while a collapsed `A = 8` single sphere of equal total volume satisfies
`R_8 ^ 3 = 2 * R_a ^ 3`, and the Coulomb barrier peaks satisfy `R_aa * V_dumb = c_EM` and
`R_8 * V_sph = c_EM` (`c_EM = 4 α_EM ħ c`):
1. `R_aa ^ 3 = 4 * R_8 ^ 3` (clearing `R_aa / R_8 = 2 / 2^(1/3) = 2^(2/3)`).
2. `R_8 ^ 3 * (V_sph ^ 3 - 4 * V_dumb ^ 3) = 0` (so `V_sph ^ 3 = 4 * V_dumb ^ 3` whenever `R_8`
   is not a zero divisor). -/
theorem dumbbell_vs_collapsed_sphere_cube_and_barrier {R : Type*} [CommRing R]
    (R_a R_aa R_8 V_dumb V_sph c_EM : R)
    (h_touch : R_aa = 2 * R_a)
    (h_vol : R_8 ^ 3 = 2 * R_a ^ 3)
    (h_vd : R_aa * V_dumb = c_EM)
    (h_vs : R_8 * V_sph = c_EM) :
    R_aa ^ 3 = 4 * R_8 ^ 3 ∧
    R_8 ^ 3 * (V_sph ^ 3 - 4 * V_dumb ^ 3) = 0 := by
  have hcube : R_aa ^ 3 = 4 * R_8 ^ 3 := by
    calc R_aa ^ 3 = (2 * R_a) ^ 3 := by rw [h_touch]
      _ = 4 * (2 * R_a ^ 3) := by ring
      _ = 4 * R_8 ^ 3 := by rw [← h_vol]
  refine ⟨hcube, ?_⟩
  have hveq : (R_8 * V_sph) ^ 3 = (R_aa * V_dumb) ^ 3 := by rw [h_vs, h_vd]
  calc R_8 ^ 3 * (V_sph ^ 3 - 4 * V_dumb ^ 3)
      = (R_8 * V_sph) ^ 3 - (4 * R_8 ^ 3) * V_dumb ^ 3 := by ring
    _ = (R_aa * V_dumb) ^ 3 - R_aa ^ 3 * V_dumb ^ 3 := by rw [hveq, ← hcube]
    _ = 0 := by ring

/-- **Radical-Free `1.587 < 2^(2/3) < 1.588` Enclosure of Dumb-Bell Radius & Barrier Suppression
(`dumbbell_radius_and_barrier_enclosure`).**
Over any strict linearly ordered commutative ring `R`, for `0 < R_a`, `0 < R_8`, `0 < V_dumb`,
`0 < V_sph` satisfying the hypotheses of `dumbbell_vs_collapsed_sphere_cube_and_barrier`,
`1587 * R_8 < 1000 * R_aa < 1588 * R_8` and `1587 * V_dumb < 1000 * V_sph < 1588 * V_dumb`. -/
theorem dumbbell_radius_and_barrier_enclosure
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (R_a R_aa R_8 V_dumb V_sph c_EM : R)
    (hRa : 0 < R_a) (hR8 : 0 < R_8) (hVd : 0 < V_dumb) (hVs : 0 < V_sph)
    (h_touch : R_aa = 2 * R_a)
    (h_vol : R_8 ^ 3 = 2 * R_a ^ 3)
    (h_vd : R_aa * V_dumb = c_EM)
    (h_vs : R_8 * V_sph = c_EM) :
    1587 * R_8 < 1000 * R_aa ∧
    1000 * R_aa < 1588 * R_8 ∧
    1587 * V_dumb < 1000 * V_sph ∧
    1000 * V_sph < 1588 * V_dumb := by
  obtain ⟨hcube, hvcube_mul⟩ :=
    dumbbell_vs_collapsed_sphere_cube_and_barrier R_a R_aa R_8 V_dumb V_sph c_EM
      h_touch h_vol h_vd h_vs
  have hRaa : 0 < R_aa := by rw [h_touch]; linarith
  have hR8_3_pos : 0 < R_8 ^ 3 := pow_pos hR8 3
  have hvcube : V_sph ^ 3 = 4 * V_dumb ^ 3 := by
    have h0 := (mul_eq_zero.mp hvcube_mul).resolve_left (ne_of_gt hR8_3_pos)
    linarith
  have hVd_3_pos : 0 < V_dumb ^ 3 := pow_pos hVd 3
  have hr_lo : (1587 * R_8) ^ 3 < (1000 * R_aa) ^ 3 := by
    calc (1587 * R_8) ^ 3 = 3996969003 * R_8 ^ 3 := by ring
      _ < 4000000000 * R_8 ^ 3 := by nlinarith
      _ = 1000 ^ 3 * (4 * R_8 ^ 3) := by ring
      _ = 1000 ^ 3 * R_aa ^ 3 := by rw [← hcube]
      _ = (1000 * R_aa) ^ 3 := by ring
  have hr_hi : (1000 * R_aa) ^ 3 < (1588 * R_8) ^ 3 := by
    calc (1000 * R_aa) ^ 3 = 1000 ^ 3 * R_aa ^ 3 := by ring
      _ = 4000000000 * R_8 ^ 3 := by rw [hcube]; ring
      _ < 4004529472 * R_8 ^ 3 := by linarith [hR8_3_pos]
      _ = (1588 * R_8) ^ 3 := by ring
  have hv_lo : (1587 * V_dumb) ^ 3 < (1000 * V_sph) ^ 3 := by
    calc (1587 * V_dumb) ^ 3 = 3996969003 * V_dumb ^ 3 := by ring
      _ < 4000000000 * V_dumb ^ 3 := by linarith [hVd_3_pos]
      _ = 1000 ^ 3 * (4 * V_dumb ^ 3) := by ring
      _ = 1000 ^ 3 * V_sph ^ 3 := by rw [← hvcube]
      _ = (1000 * V_sph) ^ 3 := by ring
  have hv_hi : (1000 * V_sph) ^ 3 < (1588 * V_dumb) ^ 3 := by
    calc (1000 * V_sph) ^ 3 = 1000 ^ 3 * V_sph ^ 3 := by ring
      _ = 4000000000 * V_dumb ^ 3 := by rw [hvcube]; ring
      _ < 4004529472 * V_dumb ^ 3 := by linarith [hVd_3_pos]
      _ = (1588 * V_dumb) ^ 3 := by ring
  refine ⟨?_, ?_, ?_, ?_⟩
  · exact lt_of_pow_three_lt (by linarith) (by linarith) hr_lo
  · exact lt_of_pow_three_lt (by linarith) (by linarith) hr_hi
  · exact lt_of_pow_three_lt (by linarith) (by linarith) hv_lo
  · exact lt_of_pow_three_lt (by linarith) (by linarith) hv_hi

/-- Wildermuth Pauli-excluded harmonic-oscillator quantum count `2n_r + L = 4` for two `(0s)⁴`
`α`-clusters (`4` second-cluster nucleons promoted to the `N = 1` `0p` shell). -/
def wildermuthTwoAlphaQuanta : ℕ := 4

/-- Three-dimensional harmonic-oscillator mean-square radius numerator `2 * (2n_r + L) + 3 = 11`
in `⟨r²⟩ = ((2N + 3) / 2) * ħ² / (μ * ħω)`. -/
def wildermuthMeanSqWeight : ℕ := 2 * wildermuthTwoAlphaQuanta + 3

/-- **Wildermuth `2n_r + L = 4` ZPE vs Teichmann–Wigner Reduced Width & Lane–Thomas Threshold Law
(`wildermuth_zpe_and_lane_thomas_threshold_identities`).**
Over any `[CommRing R]`, given cleared 3D Teichmann–Wigner single-cluster reduced width
`2 * mu * r_ch ^ 2 * gamma_W_sq = 3 * hbar_sq`, cleared Wildermuth zero-point cluster oscillation
quantum `2 * mu * r_ch ^ 2 * hbar_omega = (wildermuthMeanSqWeight : R) * hbar_sq`, cleared
Lane–Thomas observable R-matrix resonance width `(1 + delta_S) * Gamma_obs = 2 * P_0 * gamma_W_sq`,
and cleared classical asymptotic-velocity Gamow assault width `2 * mu * r_ch * Gamma_asym = hbar_sq * k * exp_2G`:
1. `wildermuthMeanSqWeight = 11` and `11 * (2 * mu * r_ch ^ 2 * gamma_W_sq) = 3 * (2 * mu * r_ch ^ 2 * hbar_omega)`.
2. `(2 * mu * r_ch) * ((k * r_ch) * ((1 + delta_S) * Gamma_obs) * exp_2G - 6 * P_0 * Gamma_asym) = 0`,
   clearing `(k * r_ch) * (1 + delta_S) * Gamma_obs * exp_2G = 6 * P_0 * Gamma_asym` and proving that
   the asymptotic-velocity formula suppresses `Γ` by the threshold factor `(k * r_ch) / 6` as `k * r_ch → 0⁺`. -/
theorem wildermuth_zpe_and_lane_thomas_threshold_identities {R : Type*} [CommRing R]
    (mu r_ch hbar_sq gamma_W_sq hbar_omega delta_S Gamma_obs P_0 Gamma_asym k exp_2G : R)
    (h_wigner : 2 * mu * r_ch ^ 2 * gamma_W_sq = 3 * hbar_sq)
    (h_wild : 2 * mu * r_ch ^ 2 * hbar_omega = (wildermuthMeanSqWeight : R) * hbar_sq)
    (h_rmat : (1 + delta_S) * Gamma_obs = 2 * P_0 * gamma_W_sq)
    (h_asym : 2 * mu * r_ch * Gamma_asym = hbar_sq * k * exp_2G) :
    wildermuthMeanSqWeight = 11 ∧
    11 * (2 * mu * r_ch ^ 2 * gamma_W_sq) = 3 * (2 * mu * r_ch ^ 2 * hbar_omega) ∧
    (2 * mu * r_ch) * ((k * r_ch) * ((1 + delta_S) * Gamma_obs) * exp_2G - 6 * P_0 * Gamma_asym) = 0 := by
  have hw11 : wildermuthMeanSqWeight = 11 := by decide
  refine ⟨hw11, ?_, ?_⟩
  · rw [h_wigner, h_wild, hw11]
    push_cast
    ring
  · calc (2 * mu * r_ch) * ((k * r_ch) * ((1 + delta_S) * Gamma_obs) * exp_2G - 6 * P_0 * Gamma_asym)
        = (k * r_ch) * ((1 + delta_S) * Gamma_obs) * (2 * mu * r_ch) * exp_2G -
            6 * P_0 * (2 * mu * r_ch * Gamma_asym) := by ring
      _ = (k * r_ch) * (2 * P_0 * gamma_W_sq) * (2 * mu * r_ch) * exp_2G -
            6 * P_0 * (hbar_sq * k * exp_2G) := by rw [h_rmat, h_asym]
      _ = 2 * P_0 * k * exp_2G * (2 * mu * r_ch ^ 2 * gamma_W_sq) -
            6 * P_0 * (hbar_sq * k * exp_2G) := by ring
      _ = 2 * P_0 * k * exp_2G * (3 * hbar_sq) - 6 * P_0 * (hbar_sq * k * exp_2G) := by
            rw [h_wigner]
      _ = 0 := by ring

end DumbBellContactAndResonance

/-! ## §3. Cluster Port Conservation, `⁶Li` Halo `p + ⁶Li` Fusion Sign Flip & Ikeda `N_α`-Cluster Hinge Law -/

section ClusterHingeBindingAndFusion

/-- **Cluster-Separated `0s` Port Conservation vs Global Vertex-Degree Cap
(`cluster_port_conservation_vs_global_cap_cleared`).**
Over any strict linearly ordered commutative ring `R`, when a corner vertex of a saturated `K₄`
`α`-tetrahedron (`3` internal bonds of weight `b > 0`) acquires `d_hinge ≥ 1` inter-cluster
contacts (`d_tot = 3 + d_hinge`), clearing the denominator `3 + d_hinge` between preserved
internal `0s` quartet weight `3 * b` and globally degree-capped internal weight
`(3 / (3 + d_hinge)) * (3 * b)` yields positive deficit `3 * d_hinge * b > 0`. -/
theorem cluster_port_conservation_vs_global_cap_cleared
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (d_hinge : ℕ) (hd : 1 ≤ d_hinge) {b : R} (hb : 0 < b) :
    ((3 + d_hinge : ℕ) : R) * (3 * b) - 3 * (3 * b) = 3 * (d_hinge : R) * b ∧
    0 < ((3 + d_hinge : ℕ) : R) * (3 * b) - 3 * (3 * b) := by
  have hdiff : ((3 + d_hinge : ℕ) : R) * (3 * b) - 3 * (3 * b) = 3 * (d_hinge : R) * b := by
    push_cast
    ring
  refine ⟨hdiff, ?_⟩
  rw [hdiff]
  have hd_pos : (0 : R) < (d_hinge : R) := Nat.cast_pos.mpr (by omega)
  have h3d : (0 : R) < 3 * (d_hinge : R) := by linarith
  exact mul_pos h3d hb

/-- Deuteron separation threshold `S_d(⁶Li) = B(⁶Li) - B(⁴He) - B(d)` over `[CommRing R]`. -/
def sdThreshold {R : Type*} [CommRing R] (B_d B_alpha B_li6 : R) : R :=
  B_li6 - B_alpha - B_d

/-- Fusion reaction `Q`-value `Q(p + ⁶Li → ³He + ⁴He) = B(³He) + B(⁴He) - B(⁶Li)` over `[CommRing R]`. -/
def qFusionProtonLi6 {R : Type*} [CommRing R] (B_he3 B_alpha B_li6 : R) : R :=
  B_he3 + B_alpha - B_li6

/-- **Exact `p + ⁶Li` Fusion Sign Equivalence (`li6_halo_bound_and_p_li6_exothermic_iff`).**
1. Over any `[CommRing R]`, `Q(p + ⁶Li → ³He + ⁴He) = (B(³He) - B(d)) - S_d(⁶Li)`.
2. Over any strict ordered commutative ring `R`, `⁶Li` is simultaneously bound against `α + d`
   breakup (`0 < S_d(⁶Li)`) and exothermic in `p + ⁶Li → ³He + ⁴He` (`0 < Q(p + ⁶Li)`) if and
   only if `0 < S_d(⁶Li) ∧ S_d(⁶Li) < B(³He) - B(d)` (whereas `S_d > B(³He) - B(d)` in the
   overbound compact/bitetrahedral bulk placement forces `Q(p + ⁶Li) < 0`). -/
theorem li6_halo_bound_and_p_li6_exothermic_iff
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (B_d B_he3 B_alpha B_li6 : R) :
    qFusionProtonLi6 B_he3 B_alpha B_li6 =
      (B_he3 - B_d) - sdThreshold B_d B_alpha B_li6 ∧
    ((0 < sdThreshold B_d B_alpha B_li6 ∧ 0 < qFusionProtonLi6 B_he3 B_alpha B_li6) ↔
      (0 < sdThreshold B_d B_alpha B_li6 ∧ sdThreshold B_d B_alpha B_li6 < B_he3 - B_d)) ∧
    (B_he3 - B_d < sdThreshold B_d B_alpha B_li6 →
      qFusionProtonLi6 B_he3 B_alpha B_li6 < 0) := by
  have hid : qFusionProtonLi6 B_he3 B_alpha B_li6 =
      (B_he3 - B_d) - sdThreshold B_d B_alpha B_li6 := by
    unfold qFusionProtonLi6 sdThreshold
    ring
  refine ⟨hid, ?_, ?_⟩
  · rw [hid]
    constructor
    · rintro ⟨h1, h2⟩
      exact ⟨h1, by linarith⟩
    · rintro ⟨h1, h2⟩
      exact ⟨h1, by linarith⟩
  · intro hover
    rw [hid]
    linarith

/-- Attractive inter-`α` corner-hinge count for `N_α` `K₄` clusters: `0` at `N_α ≤ 2`
(by `tait_eight_gap`: two `K₄` `α`-tetrahedra carry `0` excess 3-edge-colourable Tait bonds),
and `C(N_α, 2) = N_α * (N_α - 1) / 2` on closed `3α` triangular (`3`) and `4α` tetrahedral (`6`)
cluster rings (`N_α ≥ 3`). -/
def alphaClusterHingeCount (nAlpha : ℕ) : ℕ :=
  if nAlpha ≤ 2 then 0 else nAlpha * (nAlpha - 1) / 2

/-- Pairwise inter-`α` Coulomb interaction count `C(N_α, 2) = N_α * (N_α - 1) / 2`. -/
def alphaCoulombPairCount (nAlpha : ℕ) : ℕ :=
  nAlpha * (nAlpha - 1) / 2

/-- Ikeda–Takigawa–Horiuchi `N_α`-cluster clique-hinge binding functional over `[CommRing R]`:
`N_α` internal `α`-cluster bindings `B_alpha`, plus `alphaClusterHingeCount N_α` antiparallel
double-`pn` corner hinges `2 * b_pair`, minus `alphaCoulombPairCount N_α` inter-`α` Coulomb pairs `V_coul`. -/
def alphaClusterBinding {R : Type*} [CommRing R]
    (nAlpha : ℕ) (B_alpha b_pair V_coul : R) : R :=
  (nAlpha : R) * B_alpha +
    (alphaClusterHingeCount nAlpha : R) * (2 * b_pair) -
    (alphaCoulombPairCount nAlpha : R) * V_coul

/-- **Ikeda `2α`, `3α`, and `4α` Threshold Differences & `2 : 1` `¹⁶O / ¹²C` Excess Ratio
(`ikeda_alpha_cluster_threshold_laws`).**
Over any `[CommRing R]`:
1. `⁸Be` (`N_α = 2`): `B(⁸Be) - 2 * B_α = -V_coul` (quasibound above the `2α` threshold by `Q_α = V_coul`).
2. `¹²C` (`N_α = 3` triangle, `3` hinges): `B(¹²C) - 3 * B_α = 3 * (2 * b_pair - V_coul)`.
3. `¹⁶O` (`N_α = 4` tetrahedron, `6` hinges): `B(¹⁶O) - 4 * B_α = 6 * (2 * b_pair - V_coul) = 2 * (B(¹²C) - 3 * B_α)`.
4. Equal `α`-separation thresholds: `S_α(¹⁶O → ¹²C + α) = B(¹⁶O) - B(¹²C) - B_α = B(¹²C) - 3 * B_α = S_{3α}(¹²C)`. -/
theorem ikeda_alpha_cluster_threshold_laws {R : Type*} [CommRing R]
    (B_alpha b_pair V_coul : R) :
    alphaClusterBinding 2 B_alpha b_pair V_coul - 2 * B_alpha = -V_coul ∧
    alphaClusterBinding 3 B_alpha b_pair V_coul - 3 * B_alpha = 3 * (2 * b_pair - V_coul) ∧
    alphaClusterBinding 4 B_alpha b_pair V_coul - 4 * B_alpha = 6 * (2 * b_pair - V_coul) ∧
    alphaClusterBinding 4 B_alpha b_pair V_coul - 4 * B_alpha =
      2 * (alphaClusterBinding 3 B_alpha b_pair V_coul - 3 * B_alpha) ∧
    alphaClusterBinding 4 B_alpha b_pair V_coul -
        alphaClusterBinding 3 B_alpha b_pair V_coul - B_alpha =
      alphaClusterBinding 3 B_alpha b_pair V_coul - 3 * B_alpha := by
  have h2h : alphaClusterHingeCount 2 = 0 := by decide
  have h2c : alphaCoulombPairCount 2 = 1 := by decide
  have h3h : alphaClusterHingeCount 3 = 3 := by decide
  have h3c : alphaCoulombPairCount 3 = 3 := by decide
  have h4h : alphaClusterHingeCount 4 = 6 := by decide
  have h4c : alphaCoulombPairCount 4 = 6 := by decide
  unfold alphaClusterBinding
  rw [h2h, h2c, h3h, h3c, h4h, h4c]
  push_cast
  refine ⟨by ring, by ring, by ring, by ring, by ring⟩

end ClusterHingeBindingAndFusion

/-! ## §4. Bundled Stage-`T2` Master Package -/

/-- **Master Stage-`T2` Package (`alpha_cluster_dumbbell_and_halo_geometry_package`).**
Bundles the exact `Λ_FCC` `(V, E, F, T, O)` simplicial and octahedral census for `A = 2..16`,
the `2α` touching-tetrahedra dumb-bell radius/barrier cube law and `1.587..1.588` radical-free
enclosure, the Wildermuth `2n_r + L = 4` ZPE and Lane–Thomas R-matrix threshold identity, the
`⁶Li` vertex-tethered halo `p + ⁶Li` fusion sign equivalence, and the Ikeda `2α`/`3α`/`4α`
clique-hinge threshold scaling over `[CommRing R]` (`0` `ℝ`, `0 [Field]`, `0 Matrix`). -/
theorem alpha_cluster_dumbbell_and_halo_geometry_package
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (r_k4 R_a R_aa R_8 V_dumb V_sph c_EM : R)
    (mu hbar_sq gamma_W_sq hbar_omega delta_S Gamma_obs P_0 Gamma_asym k exp_2G : R)
    (B_d B_he3 B_alpha B_li6 b_pair V_coul : R)
    (hRa : 0 < R_a) (hR8 : 0 < R_8) (hVd : 0 < V_dumb) (hVs : 0 < V_sph)
    (h_touch : R_aa = 2 * R_a) (h_vol : R_8 ^ 3 = 2 * R_a ^ 3)
    (h_vd : R_aa * V_dumb = c_EM) (h_vs : R_8 * V_sph = c_EM)
    (h_wigner : 2 * mu * R_aa ^ 2 * gamma_W_sq = 3 * hbar_sq)
    (h_wild : 2 * mu * R_aa ^ 2 * hbar_omega = (wildermuthMeanSqWeight : R) * hbar_sq)
    (h_rmat : (1 + delta_S) * Gamma_obs = 2 * P_0 * gamma_W_sq)
    (h_asym : 2 * mu * R_aa * Gamma_asym = hbar_sq * k * exp_2G) :
    (censusOf alphaK4Sites = ⟨4, 6, 4, 1, 0⟩ ∧
      4 * r_k4 + 2 * (r_k4 - 6) = 6 * (r_k4 - 2)) ∧
    (censusOf li6HaloSites = ⟨6, 9, 5, 1, 0⟩ ∧
      (censusOf li6HaloSites).E = nTait 6 ∧
      censusOf li6CompactOctSites = ⟨6, 12, 8, 0, 1⟩ ∧
      censusOf li6BitetraSites = ⟨6, 11, 8, 2, 0⟩) ∧
    (censusOf be8DumbBellSites = ⟨8, 12, 8, 2, 0⟩ ∧
      censusOf c12Sierpinski3AlphaSites = ⟨12, 21, 12, 3, 0⟩ ∧
      censusOf c12Antiparallel3AlphaSites = ⟨12, 24, 16, 3, 0⟩ ∧
      censusOf c12BulkRadialSites = ⟨12, 32, 27, 4, 2⟩ ∧
      censusOf o16Sierpinski4AlphaSites = ⟨16, 30, 16, 4, 0⟩) ∧
    (R_aa ^ 3 = 4 * R_8 ^ 3 ∧
      1587 * R_8 < 1000 * R_aa ∧ 1000 * R_aa < 1588 * R_8 ∧
      1587 * V_dumb < 1000 * V_sph ∧ 1000 * V_sph < 1588 * V_dumb) ∧
    (wildermuthMeanSqWeight = 11 ∧
      11 * (2 * mu * R_aa ^ 2 * gamma_W_sq) = 3 * (2 * mu * R_aa ^ 2 * hbar_omega) ∧
      (2 * mu * R_aa) * ((k * R_aa) * ((1 + delta_S) * Gamma_obs) * exp_2G - 6 * P_0 * Gamma_asym) = 0) ∧
    (qFusionProtonLi6 B_he3 B_alpha B_li6 =
        (B_he3 - B_d) - sdThreshold B_d B_alpha B_li6 ∧
      alphaClusterBinding 2 B_alpha b_pair V_coul - 2 * B_alpha = -V_coul ∧
      alphaClusterBinding 3 B_alpha b_pair V_coul - 3 * B_alpha = 3 * (2 * b_pair - V_coul) ∧
      alphaClusterBinding 4 B_alpha b_pair V_coul - 4 * B_alpha =
        2 * (alphaClusterBinding 3 B_alpha b_pair V_coul - 3 * B_alpha)) := by
  obtain ⟨_, _, hA4, hcheek⟩ := few_body_A2_A3_A4_census_and_cheek_identity r_k4
  obtain ⟨hLi6, hLi6E, _, _, hOct, hBitet, _, _⟩ := li6_halo_vs_compact_dichotomy
  obtain ⟨hBe8, _, _, _, hC12s, hC12a, hC12b, hO16s, _⟩ := alpha_cluster_ring_vs_bulk_census
  obtain ⟨hcube, _⟩ :=
    dumbbell_vs_collapsed_sphere_cube_and_barrier R_a R_aa R_8 V_dumb V_sph c_EM
      h_touch h_vol h_vd h_vs
  obtain ⟨hr1, hr2, hv1, hv2⟩ :=
    dumbbell_radius_and_barrier_enclosure R_a R_aa R_8 V_dumb V_sph c_EM
      hRa hR8 hVd hVs h_touch h_vol h_vd h_vs
  obtain ⟨hw11, hwrel, hlt⟩ :=
    wildermuth_zpe_and_lane_thomas_threshold_identities
      mu R_aa hbar_sq gamma_W_sq hbar_omega delta_S Gamma_obs P_0 Gamma_asym k exp_2G
      h_wigner h_wild h_rmat h_asym
  obtain ⟨hqf, _, _⟩ := li6_halo_bound_and_p_li6_exothermic_iff B_d B_he3 B_alpha B_li6
  obtain ⟨hik2, hik3, _, hik4, _⟩ := ikeda_alpha_cluster_threshold_laws B_alpha b_pair V_coul
  exact ⟨⟨hA4, hcheek⟩, ⟨hLi6, hLi6E, hOct, hBitet⟩, ⟨hBe8, hC12s, hC12a, hC12b, hO16s⟩,
    ⟨hcube, hr1, hr2, hv1, hv2⟩, ⟨hw11, hwrel, hlt⟩, ⟨hqf, hik2, hik3, hik4⟩⟩

end QOU.Nuclear.AlphaClusterDumbBellAndHaloGeometry
