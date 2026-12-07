/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Algebra.Order.Ring.Pow
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Zify

/-!
# 3D `q`-Tetrahedral Simplicial Network Saturation vs. 1D Sorted-Chain Proxy Deficit

Pure combinatorial, commutative-ring, and ordered-field formalisation (`0 sorry`, `0` custom
axioms, `0` `ℝ`/`ℂ` imports, `0 [Coev]`; Refs: `qou-clkh`, `qou-ijm3`) proving both:

1. **§1. Legacy 1D Sorted-Chain (`p..p n..n`) Linear Deficit & Saturation No-Go
   (`oneDimSortedChain_linear_deficit`):**
   Formalises the exact graph combinatorics of `mass_table_comprehensive.py:547, 624-626`:
   - `n_pp = Z - 1`, `n_nn = N - 1`, `n_pn = 1` (`Z, N ≥ 1`), total edges `E = A - 1`,
     cycle rank `β₁(P_A) = 0`, Yekutieli 2-facets `F = 0`, and `q`-tetrahedra `T = 0`.
   - Vanishing `p-n` interface fraction `n_pn / A = 1 / A → 0` and strict isobaric `Z`-flatness
     `chain1DBinding b_like B₂ Z₁ (A - Z₁) = chain1DBinding b_like B₂ Z₂ (A - Z₂)` across all
     `1 ≤ Z₁, Z₂ ≤ A - 1` (explaining why composite `Q_β` is constant in 1D).
   - Over any strict ordered commutative ring `[CommRing K] [LinearOrder K] [IsStrictOrderedRing K]`
     (§7c: `/` is `Ring.inverse` of the unit `A`, and `19/5`, `68/100` are cleared), any
     edge-bounded / Kirchhoff-concave tree functional `B_tree ≤ (A - 1) B₂` (`B₂ > 0`) satisfies
     `B_tree / A < B₂`, so for any nuclear saturation plateau `B_sat ≥ (19 / 5) B₂` (`3.8 × B₂`),
     `B_tree / A < B_sat` with relative deficit `(B_sat - B_tree / A) / B_sat > 14 / 19 > 68 / 100`.

2. **§2. 3D `2p + 2n` `q`-Tetrahedral Simplices, FCC Unit-Cube Hinges, & Wigner `SU(4)` Coloring:**
   - Single `2p + 2n` `α`-tetrahedron (`K₄`): `V = 4`, `E = 6` (`4` `p-n` + `2` like-nucleon),
     `β₁ = 3`, `F = 4` Yekutieli 2-facets, `T = 1` `q`-tetrahedron, `V - E + F - T = 1`, and `4k`
     intra-quartet `p-n` bonds across `k` `α`-tetrahedra (`A = 4k`) vs `1` in the sorted 1D chain.
   - Polytetrahedral face/hinge-assembled stack of `T ≥ 1` tetrahedra (`V = T + 3`, `E = 3T + 3`,
     `F = 3T + 1`, `β₁ = 2T + 1`, `V - E + F - T = 1`).
   - Kernel-checked 3D FCC (`x + y + z` even in `ℤ³`) unit-cube stella-octangula theorem: every
     unit cube contains `4` FCC vertices forming a regular nearest-neighbour `q`-tetrahedron with
     one site in each of the `4` `(ℤ/2ℤ)²` Wigner `SU(4)` sublattices (`p↑, p↓, n↑, n↓`), adjacent
     unit cubes share an exact 2-vertex **hinge edge**, and no `5` FCC vertices can be mutually
     nearest neighbours (`K₅` exclusion in `Λ_FCC`, forcing Coulomb softening for all `Z ≥ 5`).

3. **§3. 3D Tetrahedral Simplicial Saturation, Surface Deficit, Symmetry Deficit, & Coulomb
   Softening (`threeDimTetrahedralCluster_saturation`):**
   Establishes without any fitted Weizsäcker parameters (`a_V, a_S, a_sym, a_C`):
   - **(i) Volume saturation `∝ A`** under 3-quark-strand port sharing (`E_eff ≤ 3A`,
     `F_eff ≤ 4A`, `T_eff ≤ A`), exceeding `(19/5) B₂ / 4` already on a single `K₄` `α`-cell
     at Kenyon `q`-tetrahedral weight `ρ ≥ 6/5` (`(6 + 4ρ + ρ²)/4 ≥ 153/50 > 3`, `> 4×` the 1D
     `3/4` per-nucleon chain rate);
   - **(ii) Surface tension deficit** from boundary missing coordination (`12A - 2E = 4(3R²+3R+1)`
     on FCC cuboctahedra and `6(R+1)(R+2)` on FCC tetrahedral simplices);
   - **(iii) Symmetry deficit when `Z ≠ N`:** at least `|N - Z|` nucleons cannot complete `2p + 2n`
     `α`-tetrahedra (`(Z + N) - 4 min(Z/2, N/2) ≥ |N - Z|`), and `(Z + N)² - 4 Z N = (N - Z)²`
     induces a nonnegative `(N - Z)²` pair-symmetry penalty vanishing iff `Z = N`;
   - **(iv) 3D network Coulomb softening & neutron-rich valley shift:** strict `1 / r_{ij} < 1`
     softening below `C(Z, 2)` whenever a non-contact pair exists (`Z ≥ 5`), and unique concave
     isobaric maximizer `Z* = 2 c_sym A / (4 c_sym + c_C) < A / 2` whenever `c_C > 0`.

-- Ref: [weyl1923] H. Weyl, Rev. Mat. Hisp.-Amer. 5 (1923) 153–164.
-- Ref: [lyons-peres2016] R. Lyons, Y. Peres, Probability on Trees and Networks (2016), Ch. 2.
-- Ref: [wigner1937] E. Wigner, Phys. Rev. 51 (1937) 106–119.
-- Ref: [gamow1928] G. Gamow, Z. Phys. 51 (1928) 204–212.
-/

set_option autoImplicit false

namespace QOU.Nuclear.ThreeDimTetrahedralVsOneDimChainSaturation

open Finset

/-! ## §1. Legacy 1D Sorted Chain (`p..p n..n`) Combinatorics & Linear Saturation Deficit -/

section OneDimSortedChain

/-- Like-proton adjacent bond count `n_pp = Z - 1` of the legacy sorted chain `p..p n..n`
(`mass_table_comprehensive.py:624`). -/
def chainNpp (Z : ℕ) : ℕ := Z - 1

/-- Like-neutron adjacent bond count `n_nn = N - 1` of the legacy sorted chain `p..p n..n`
(`mass_table_comprehensive.py:625`). -/
def chainNnn (N : ℕ) : ℕ := N - 1

/-- Single proton-neutron interface bond count `n_pn = 1` when `Z, N ≥ 1`, else `0`
(`mass_table_comprehensive.py:626`). -/
def chainNpn (Z N : ℕ) : ℕ := if 1 ≤ Z ∧ 1 ≤ N then 1 else 0

/-- Total edge count `E(P_A) = A - 1` of the 1D path graph on `A` nucleons. -/
def chainEdges (A : ℕ) : ℕ := A - 1

/-- Cycle rank `β₁(P_A) = 0` of any connected 1D tree/path on `A ≥ 1` vertices. -/
def chainCycleRank : ℕ := 0

/-- Number of 2-dimensional Yekutieli plaquette facets in a 1D chain (`0`). -/
def chainTwoFacets : ℕ := 0

/-- Number of 3-dimensional `q`-tetrahedra in a 1D chain (`0`). -/
def chainThreeTetrahedra : ℕ := 0

/-- Exact `T_z`-even free-baseline 1D chain binding functional (`mass_table_comprehensive.py:567`):
`(A - 2) * b_like + b_pn` for composite nuclei with `Z, N ≥ 1` (`A = Z + N`). -/
def chain1DBinding {R : Type*} [CommRing R] (b_like b_pn : R) (Z N : ℕ) : R :=
  (((Z + N : ℕ) : R) - 2) * b_like + b_pn

/-- **1D Sorted-Chain Combinatorics, Isobaric Flatness, & Saturation No-Go
(`oneDimSortedChain_linear_deficit`).**
For any proton count `Z ≥ 1` and neutron count `N ≥ 1` with mass number `A = Z + N`:
1. The sorted chain `p..p n..n` has `n_pp + n_nn + n_pn = A - 1` edges, `n_pn = 1`, cycle rank
   `(A - 1) + 1 - A = 0`, `0` triangular 2-facets, and `0` 3-tetrahedra.
2. Over any commutative ring `R`, `chain1DBinding b_like B₂ Z₁ (A - Z₁) =
   chain1DBinding b_like B₂ Z₂ (A - Z₂)` for all `1 ≤ Z₁, Z₂ ≤ A - 1` (zero isobaric curvature).
3. Over any strict ordered commutative ring `K` in which `(A : K)` is a unit (§7c: `/` and `⁻¹`
   are `Ring.inverse`; the rational constants are cleared, `19 B₂ ≤ 5 B_sat` and
   `68 B_sat < 100 (B_sat - B_tree / A)`):
   - the `p-n` bond density per nucleon `(chainNpn Z N : K) / (A : K) = 1 / (A : K)` satisfies
     `(chainNpn Z N : K) / (A : K) < ε` whenever `0 < ε` is a unit and `ε⁻¹ < (A : K)`;
   - for `0 ≤ b_like ≤ B₂` (`0 < B₂`), `chain1DBinding b_like B₂ Z N ≤ ((A : K) - 1) * B₂` and
     every tree functional `B_tree ≤ ((A : K) - 1) * B₂` satisfies `B_tree / (A : K) < B₂`;
   - against any saturation plateau `B_sat ≥ (19 / 5) * B₂` (`3.8 × B₂`), `B_tree / (A : K) < B_sat`
     with relative shortfall `(B_sat - B_tree / (A : K)) / B_sat > 14 / 19` (`> 68 / 100`). -/
theorem oneDimSortedChain_linear_deficit.{u} :
    (∀ {Z N : ℕ}, 1 ≤ Z → 1 ≤ N →
      chainNpn Z N = 1 ∧
      chainNpp Z + chainNnn N + chainNpn Z N = chainEdges (Z + N) ∧
      chainEdges (Z + N) + 1 - (Z + N) = chainCycleRank ∧
      chainTwoFacets = 0 ∧
      chainThreeTetrahedra = 0) ∧
    (∀ {R : Type u} [CommRing R] (b_like B2 : R) {A Z1 Z2 : ℕ},
      Z1 ≤ A → Z2 ≤ A →
      chain1DBinding b_like B2 Z1 (A - Z1) = chain1DBinding b_like B2 Z2 (A - Z2)) ∧
    (∀ {K : Type u} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
       {Z N : ℕ} {B2 b_like B_tree B_sat ε : K},
      1 ≤ Z → 1 ≤ N → IsUnit ((Z + N : ℕ) : K) →
      0 ≤ b_like → b_like ≤ B2 → 0 < B2 →
      B_tree ≤ (((Z + N : ℕ) : K) - 1) * B2 →
      19 * B2 ≤ 5 * B_sat →
      0 < ε → IsUnit ε → Ring.inverse ε < ((Z + N : ℕ) : K) →
      (chainNpn Z N : K) * Ring.inverse ((Z + N : ℕ) : K) = 1 * Ring.inverse ((Z + N : ℕ) : K) ∧
      (chainNpn Z N : K) * Ring.inverse ((Z + N : ℕ) : K) < ε ∧
      chain1DBinding b_like B2 Z N ≤ (((Z + N : ℕ) : K) - 1) * B2 ∧
      B_tree * Ring.inverse ((Z + N : ℕ) : K) < B2 ∧
      B_tree * Ring.inverse ((Z + N : ℕ) : K) < B_sat ∧
      68 * B_sat < 100 * (B_sat - B_tree * Ring.inverse ((Z + N : ℕ) : K))) := by
  refine ⟨?_, ?_, ?_⟩
  · intro Z N hZ hN
    have hpn : chainNpn Z N = 1 := by simp [chainNpn, hZ, hN]
    refine ⟨hpn, ?_, ?_, rfl, rfl⟩
    · unfold chainNpp chainNnn chainEdges
      rw [hpn]
      omega
    · unfold chainEdges chainCycleRank
      omega
  · intro R _ b_like B2 A Z1 Z2 hZ1 hZ2
    unfold chain1DBinding
    rw [Nat.add_sub_of_le hZ1, Nat.add_sub_of_le hZ2]
  · intro K _ _ _ Z N B2 b_like B_tree B_sat ε hZ hN hAu hbl0 hblB hB2 hBtree hBsat hε hεu hAε
    have hpn : chainNpn Z N = 1 := by simp [chainNpn, hZ, hN]
    have hA_nat : 2 ≤ Z + N := by omega
    have hA_ge2 : (2 : K) ≤ ((Z + N : ℕ) : K) := by exact_mod_cast hA_nat
    have hA_pos : (0 : K) < ((Z + N : ℕ) : K) := by linarith
    have eA := Ring.mul_inverse_cancel _ hAu
    have eε := Ring.mul_inverse_cancel _ hεu
    have hiA : 0 < Ring.inverse ((Z + N : ℕ) : K) :=
      pos_of_mul_pos_right (by rw [eA]; exact one_pos) hA_pos.le
    have h1 : (chainNpn Z N : K) * Ring.inverse ((Z + N : ℕ) : K) =
        1 * Ring.inverse ((Z + N : ℕ) : K) := by
      rw [hpn, Nat.cast_one]
    have h2 : (chainNpn Z N : K) * Ring.inverse ((Z + N : ℕ) : K) < ε := by
      rw [h1, one_mul]
      have hm := mul_lt_mul_of_pos_right hAε (mul_pos hε hiA)
      have r1 : Ring.inverse ε * (ε * Ring.inverse ((Z + N : ℕ) : K)) =
          Ring.inverse ((Z + N : ℕ) : K) := by
        linear_combination Ring.inverse ((Z + N : ℕ) : K) * eε
      have r2 : ((Z + N : ℕ) : K) * (ε * Ring.inverse ((Z + N : ℕ) : K)) = ε := by
        linear_combination ε * eA
      rw [r1, r2] at hm
      exact hm
    have h3 : chain1DBinding b_like B2 Z N ≤ (((Z + N : ℕ) : K) - 1) * B2 := by
      unfold chain1DBinding
      have hAm2 : (0 : K) ≤ ((Z + N : ℕ) : K) - 2 := by linarith
      have hmul : (((Z + N : ℕ) : K) - 2) * b_like ≤ (((Z + N : ℕ) : K) - 2) * B2 :=
        mul_le_mul_of_nonneg_left hblB hAm2
      linarith
    have h4 : B_tree * Ring.inverse ((Z + N : ℕ) : K) < B2 := by
      have hlt : B_tree < ((Z + N : ℕ) : K) * B2 := by linarith
      have hm := mul_lt_mul_of_pos_right hlt hiA
      have r : ((Z + N : ℕ) : K) * B2 * Ring.inverse ((Z + N : ℕ) : K) = B2 := by
        linear_combination B2 * eA
      linarith
    have h5 : B_tree * Ring.inverse ((Z + N : ℕ) : K) < B_sat := by linarith
    have h6 : 68 * B_sat < 100 * (B_sat - B_tree * Ring.inverse ((Z + N : ℕ) : K)) := by
      linarith
    exact ⟨h1, h2, h3, h4, h5, h6⟩

end OneDimSortedChain

/-! ## §2. 3D `2p + 2n` `q`-Tetrahedra, Polytetrahedral Hinges, & FCC Unit-Cube Sublattices -/

section SimplicialAndFccHinges

/-- Exact simplicial vector `(V, E, F, T, β₁, E_pn)` of a single `2p + 2n` `α`-tetrahedron `K₄`. -/
def alphaTetCounts : ℕ × ℕ × ℕ × ℕ × ℕ × ℕ :=
  (4, Nat.choose 4 2, Nat.choose 4 3, Nat.choose 4 4, Nat.choose 4 2 + 1 - 4, 2 * 2)

/-- **Exact Simplicial & Isospin Counts of the `2p + 2n` `α`-Tetrahedron (`K₄`) and `k`-Quartet
Clusters (`alphaTetrahedron_simplicial_counts`).**
1. A single `2p + 2n` `q`-tetrahedron has `V = 4`, `E = 6` (`4` `p-n` + `2` like-nucleon),
   `F = 4` Yekutieli 2-facets, `T = 1` `q`-tetrahedron, cycle rank `β₁ = 3`, and contractible
   Euler characteristic `V + F = E + T + 1` (`4 - 6 + 4 - 1 = 1`).
2. Across `k ≥ 1` `2p + 2n` `α`-tetrahedra (`A = 4k`), the intra-tetrahedral `p-n` bond count
   alone is `4k = A`, strictly exceeding the sorted 1D chain's single `p-n` bond (`1 < 4k`). -/
theorem alphaTetrahedron_simplicial_counts :
    alphaTetCounts = (4, 6, 4, 1, 3, 4) ∧
    (4 : ℤ) - 6 + 4 - 1 = 1 ∧
    (∀ k : ℕ, 1 ≤ k → chainNpn (2 * k) (2 * k) = 1 ∧ 1 < 4 * k) := by
  refine ⟨by decide, by decide, ?_⟩
  intro k hk
  refine ⟨?_, by omega⟩
  have h2k : 1 ≤ 2 * k := by omega
  simp [chainNpn, h2k]

/-- Simplicial counts `(V, E, F, β₁)` of a face-glued polytetrahedral stack of `T ≥ 1` tetrahedra. -/
def polytetStackV (T : ℕ) : ℕ := T + 3
def polytetStackE (T : ℕ) : ℕ := 3 * T + 3
def polytetStackFInt (T : ℕ) : ℕ := T - 1
def polytetStackFBdry (T : ℕ) : ℕ := 2 * T + 2
def polytetStackF (T : ℕ) : ℕ := 3 * T + 1
def polytetStackBeta1 (T : ℕ) : ℕ := 2 * T + 1

/-- **Polytetrahedral Stack Combinatorics & Boundary-Facet Partition (`polytetrahedralStack_counts`).**
For every `T ≥ 1`:
- `E = 3 V - 6`, `β₁ = E + 1 - V = 2T + 1`,
- `F = F_int + F_bdry` with `4T = 2 F_int + F_bdry` (every interior 2-facet is shared by `2`
  tetrahedra while `2T + 2` boundary 2-facets stay exposed), and
- contractible Euler identity `V - E + F - T = 1` over `ℤ`. -/
theorem polytetrahedralStack_counts {T : ℕ} (hT : 1 ≤ T) :
    polytetStackE T = 3 * polytetStackV T - 6 ∧
    polytetStackE T + 1 - polytetStackV T = polytetStackBeta1 T ∧
    polytetStackFInt T + polytetStackFBdry T = polytetStackF T ∧
    2 * polytetStackFInt T + polytetStackFBdry T = 4 * T ∧
    (polytetStackV T : ℤ) - (polytetStackE T : ℤ) + (polytetStackF T : ℤ) - (T : ℤ) = 1 := by
  unfold polytetStackV polytetStackE polytetStackFInt polytetStackFBdry polytetStackF
    polytetStackBeta1
  refine ⟨by omega, by omega, by omega, by omega, ?_⟩
  omega

/-- Squared Euclidean distance on `ℤ³`. -/
def distSqZ3 (p q : ℤ × ℤ × ℤ) : ℤ :=
  (p.1 - q.1) ^ 2 + (p.2.1 - q.2.1) ^ 2 + (p.2.2 - q.2.2) ^ 2

/-- FCC parity predicate `x₁ + x₂ + x₃ ≡ 0 (mod 2)`. -/
def isFccSite (p : ℤ × ℤ × ℤ) : Bool :=
  (p.1 + p.2.1 + p.2.2) % 2 == 0

/-- Canonical `(ℤ/2ℤ)²` Wigner `SU(4)` sublattice color `(x mod 2, y mod 2, z mod 2)` on `ℤ³`. -/
def fccWignerColor (p : ℤ × ℤ × ℤ) : ℤ × ℤ × ℤ :=
  (p.1 % 2, p.2.1 % 2, p.2.2 % 2)

/-- Even-parity vertices of a unit cube `[x₀, x₀+1] × [y₀, y₀+1] × [z₀, z₀+1]`. -/
def unitCubeFccTet (x0 y0 z0 : ℤ) : List (ℤ × ℤ × ℤ) :=
  ([x0, x0 + 1].flatMap fun x =>
    [y0, y0 + 1].flatMap fun y =>
      [z0, z0 + 1].map fun z => (x, y, z)).filter isFccSite

/-- The 13-site closed FCC neighborhood `{0} ∪ N_FCC(0)` around the origin. -/
def fccOriginBall : List (ℤ × ℤ × ℤ) :=
  ([-1, 0, 1].flatMap fun x =>
    [-1, 0, 1].flatMap fun y =>
      [-1, 0, 1].map fun z => (x, y, z)).filter
    fun p => isFccSite p && decide (distSqZ3 p (0, 0, 0) ≤ 2)

/-- **FCC Unit-Cube `q`-Tetrahedron, Exact 2-Vertex Hinge Sharing, Wigner `SU(4)` 4-Coloring, &
`K₅` Exclusion (`fccUnitCubeHinge_combinatorics`).**
1. The unit cube `[0, 1]³` contains **exact `4` FCC sites** forming a regular nearest-neighbour
   tetrahedron (all `12` ordered distinct pairs have `distSqZ3 = 2`), carrying `4` distinct
   `(ℤ/2ℤ)²` Wigner `SU(4)` colors (`2p + 2n` spin-isospin singlet quartet!).
2. Adjacent unit cubes `[0, 1]³` and `[0, 1] × [0, 1] × [-1, 0]` intersect in an **exact 2-vertex
   hinge edge** `[(0, 0, 0), (1, 1, 0)]` of length `√2`.
3. The closed FCC nearest-neighbour ball around `(0, 0, 0)` has `1 + 12 = 13` sites (`12` nearest
   neighbours), and **no `4` neighbours of `(0, 0, 0)` are mutually at `distSqZ3 = 2`**, proving
   that `K₅` cannot embed in the FCC nearest-neighbour graph (`Z ≥ 5` forces at least one proton
   pair at `r_{ij} > d_NN`). -/
theorem fccUnitCubeHinge_combinatorics :
    (unitCubeFccTet 0 0 0).length = 4 ∧
    ((unitCubeFccTet 0 0 0).flatMap fun p =>
      ((unitCubeFccTet 0 0 0).filter fun q => decide (p ≠ q)).map
        fun q => distSqZ3 p q).all (· == 2) = true ∧
    ((unitCubeFccTet 0 0 0).map fccWignerColor).Nodup ∧
    ((unitCubeFccTet 0 0 0).filter fun p => decide (p ∈ unitCubeFccTet 0 0 (-1))) =
      [(0, 0, 0), (1, 1, 0)] ∧
    fccOriginBall.length = 13 ∧
    (let nbrs := fccOriginBall.filter fun p => decide (p ≠ (0, 0, 0))
     nbrs.length = 12 ∧
     ¬ ∃ a ∈ nbrs, ∃ b ∈ nbrs, ∃ c ∈ nbrs, ∃ d ∈ nbrs,
       distSqZ3 a b = 2 ∧ distSqZ3 a c = 2 ∧ distSqZ3 a d = 2 ∧
       distSqZ3 b c = 2 ∧ distSqZ3 b d = 2 ∧ distSqZ3 c d = 2) := by
  decide

end SimplicialAndFccHinges

/-! ## §3. 3D Tetrahedral Simplicial Saturation, Surface, Symmetry, & Coulomb Softening -/

section ThreeDimSaturationLaws

/-- Strong 3D simplicial binding functional `w₁ E_eff + w₂ F_eff + w₃ T_eff` over `[CommRing R]`,
combining 1-skeleton bond drop `w₁`, Yekutieli 2-facet plaquette weight `w₂`, and `q`-tetrahedral
3-cell weight `w₃`. -/
def simplicialStrongBinding {R : Type*} [CommRing R] (w1 w2 w3 E_eff F_eff T_eff : R) : R :=
  w1 * E_eff + w2 * F_eff + w3 * T_eff

/-- Bulk per-nucleon saturation ceiling `a_V := 3 w₁ + 4 w₂ + w₃` under 3-quark-strand port sharing
(`E_eff ≤ 3A` as on `K₄` where `6` edges / `4` nucleons `= 3/2` or `3`-edge Tait coloring `≤ 3A`,
`F_eff ≤ 4A`, `T_eff ≤ A`). -/
def simplicialBulkRate {R : Type*} [CommRing R] (w1 w2 w3 : R) : R :=
  3 * w1 + 4 * w2 + w3

/-- **Master 3D Tetrahedral Simplicial Saturation, Surface Tension, Symmetry Deficit, & 3D Coulomb
Softening Theorem (`threeDimTetrahedralCluster_saturation`).**
1. **(i) Volume Saturation `∝ A` & Overcoming the 1D Barrier:**
   Over any strict ordered commutative ring `K`, whenever `0 ≤ w₁, w₂, w₃` and `E_eff ≤ 3 A`,
   `F_eff ≤ 4 A`, `T_eff ≤ A` (`0 < A` a unit; `/` is `Ring.inverse`, §7c),
   `simplicialStrongBinding w1 w2 w3 E_eff F_eff T_eff / A ≤ simplicialBulkRate w1 w2 w3`.
   Moreover, already on a single `2p + 2n` `K₄` `α`-tetrahedron (`A = 4, E = 6, F = 4, T = 1`) with
   Kenyon `q`-tetrahedral face/cell weights `w₂ = ρ w₁`, `w₃ = ρ² w₁` (`0 < w₁`, `6 / 5 ≤ ρ`, satisfied
   at `q₀` by `ρ_Q1 = √([2]_q[3]_q/[4]_q) ≈ 1.2204 > 1.2`), the per-nucleon binding `(6 + 4ρ + ρ²) w₁ / 4`
   satisfies `(153 / 50) * w₁ ≤ B(K₄) / 4`, exceeding the `A = 4` 1D chain rate `(3 / 4) * w₁` by
   more than `4×` (`4 * ((3 / 4) * w₁) < B(K₄) / 4`)! (Stated with denominators cleared:
   `6 ≤ 5 ρ`, `4 · 153 w₁ ≤ 50 B(K₄)` and `4 · 4 · 3 w₁ < 4 B(K₄)`.)
2. **(ii) Parameter-Free Surface Tension Deficit (`a_S` from Missing Boundary Simplices):**
   Over any `[CommRing R]`, `simplicialBulkRate w1 w2 w3 * A - simplicialStrongBinding w1 w2 w3 E F T =
   w₁ (3A - E) + w₂ (4A - F) + w₃ (A - T)`, and on canonical 3D FCC cuboctahedra (`3A = 10R³+15R²+11R+3`,
   `E = 20R³+12R²+4R`) and simplices (`6A = (R+1)(R+2)(R+3)`, `E = R(R+1)(R+2)`), the exact boundary
   coordination deficits scale as `O(R²) = O(A^{2/3})` with zero fitted parameters:
   `4 * (10R³ + 15R² + 11R + 3) - 2 * (20R³ + 12R² + 4R) = 12 * (3R² + 3R + 1)` and
   `2 * (R+1)(R+2)(R+3) - 2 * R(R+1)(R+2) = 6 * (R+1)(R+2)`.
3. **(iii) Parameter-Free Symmetry Deficit (`Z ≠ N`):**
   - For every `Z, N : ℕ`, the maximum `2p + 2n` quartet count `k_max := min (Z / 2) (N / 2)` leaves
     at least `|N - Z|` unpaired nucleons: `Int.natAbs ((N : ℤ) - (Z : ℤ)) ≤ (Z + N) - 4 * min (Z / 2) (N / 2)`.
   - Over any `[CommRing R]`, `(Z + N)² - 4 * Z * N = (N - Z)²`, and over `[CommRing K] [LinearOrder K] [IsStrictOrderedRing K]`
     with `w_like < w_pn`, `(w_pn - w_like) * (N - Z)² ≥ 0`, vanishing **if and only if `Z = N`**.
4. **(iv) 3D Network Coulomb Softening & Neutron-Rich Isobaric Maximizer (`Z* < A / 2`):**
   - For any `m ≥ 1` proton pairs with inverse distances `w : Fin m → K` satisfying `∀ p, 0 < w p ∧ w p ≤ 1`
     and `∃ p₀, w p₀ < 1` (automatic for all `Z ≥ 5` on `Λ_FCC` by `fccUnitCubeHinge_combinatorics`),
     `0 < ∑ p, w p` and `∑ p, w p < (m : K)`.
   - For any `0 < A`, `0 < c_sym`, `0 < c_C` (with `4 c_sym + c_C` a unit), the isobaric binding functional
     `B_iso(Z) := a_V * A - c_sym * (A - 2 * Z)² - c_C * Z²` attains its unique global maximum at
     `Z_star := (2 * c_sym / (4 * c_sym + c_C)) * A`, which satisfies `0 < Z_star`, `2 Z_star < A`
     (strict neutron excess `A - Z_star > Z_star`), and `B_iso(Z) < B_iso(Z_star)` for all `Z ≠ Z_star`. -/
theorem threeDimTetrahedralCluster_saturation.{u} :
    (∀ {K : Type u} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
       {w1 w2 w3 E_eff F_eff T_eff A ρ : K},
      0 < A → IsUnit A → 0 < w1 → 0 ≤ w2 → 0 ≤ w3 →
      E_eff ≤ 3 * A → F_eff ≤ 4 * A → T_eff ≤ A →
      6 ≤ 5 * ρ →
      simplicialStrongBinding w1 w2 w3 E_eff F_eff T_eff * Ring.inverse A ≤
        simplicialBulkRate w1 w2 w3 ∧
      4 * (153 * w1) ≤
        50 * simplicialStrongBinding w1 (ρ * w1) (ρ ^ 2 * w1) 6 4 1 ∧
      4 * (4 * (3 * w1)) <
        4 * simplicialStrongBinding w1 (ρ * w1) (ρ ^ 2 * w1) 6 4 1) ∧
    (∀ {R : Type u} [CommRing R] (w1 w2 w3 E F T A rad : R),
      simplicialBulkRate w1 w2 w3 * A - simplicialStrongBinding w1 w2 w3 E F T =
        w1 * (3 * A - E) + w2 * (4 * A - F) + w3 * (A - T) ∧
      4 * (10 * rad ^ 3 + 15 * rad ^ 2 + 11 * rad + 3) -
          2 * (20 * rad ^ 3 + 12 * rad ^ 2 + 4 * rad) =
        12 * (3 * rad ^ 2 + 3 * rad + 1) ∧
      2 * ((rad + 1) * (rad + 2) * (rad + 3)) - 2 * (rad * (rad + 1) * (rad + 2)) =
        6 * ((rad + 1) * (rad + 2))) ∧
    ((∀ Z N : ℕ,
        Int.natAbs ((N : ℤ) - (Z : ℤ)) ≤ (Z + N) - 4 * min (Z / 2) (N / 2)) ∧
     (∀ {K : Type u} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
        {w_pn w_like Z N : K},
        w_like < w_pn →
        (Z + N) ^ 2 - 4 * Z * N = (N - Z) ^ 2 ∧
        0 ≤ (w_pn - w_like) * (N - Z) ^ 2 ∧
        ((w_pn - w_like) * (N - Z) ^ 2 = 0 ↔ Z = N))) ∧
    ((∀ {K : Type u} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
        {m : ℕ} (_hm : 1 ≤ m) (w : Fin m → K),
        (∀ p, 0 < w p ∧ w p ≤ 1) → (∃ p0, w p0 < 1) →
        0 < ∑ p, w p ∧ ∑ p, w p < (m : K)) ∧
     (∀ {K : Type u} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
        {a_V c_sym c_C A Z : K},
        0 < A → 0 < c_sym → 0 < c_C → IsUnit (4 * c_sym + c_C) →
        let Z_star := (2 * c_sym * Ring.inverse (4 * c_sym + c_C)) * A
        let B_iso := fun z : K => a_V * A - c_sym * (A - 2 * z) ^ 2 - c_C * z ^ 2
        0 < Z_star ∧ 2 * Z_star < A ∧
        (Z ≠ Z_star → B_iso Z < B_iso Z_star))) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro K _ _ _ w1 w2 w3 E_eff F_eff T_eff A ρ hA hAu hw1 hw2 hw3 hE hF hT hρ
    unfold simplicialStrongBinding simplicialBulkRate
    have hsq : 0 ≤ (5 * ρ - 6) ^ 2 := sq_nonneg (5 * ρ - 6)
    refine ⟨?_, ?_, ?_⟩
    · have eA := Ring.mul_inverse_cancel _ hAu
      have hiA : 0 < Ring.inverse A := pos_of_mul_pos_right (by rw [eA]; exact one_pos) hA.le
      have h1 : w1 * E_eff ≤ w1 * (3 * A) := mul_le_mul_of_nonneg_left hE hw1.le
      have h2 : w2 * F_eff ≤ w2 * (4 * A) := mul_le_mul_of_nonneg_left hF hw2
      have h3 : w3 * T_eff ≤ w3 * A := mul_le_mul_of_nonneg_left hT hw3
      have hle : w1 * E_eff + w2 * F_eff + w3 * T_eff ≤ (3 * w1 + 4 * w2 + w3) * A := by linarith
      have hm := mul_le_mul_of_nonneg_right hle hiA.le
      have r : (3 * w1 + 4 * w2 + w3) * A * Ring.inverse A = 3 * w1 + 4 * w2 + w3 := by
        linear_combination (3 * w1 + 4 * w2 + w3) * eA
      linarith
    · have hpoly : (612 : K) ≤ 50 * (6 + 4 * ρ + ρ ^ 2) := by nlinarith
      have hm := mul_le_mul_of_nonneg_right hpoly hw1.le
      nlinarith
    · have hpoly : (12 : K) < 6 + 4 * ρ + ρ ^ 2 := by nlinarith
      have hm := mul_lt_mul_of_pos_right hpoly hw1
      nlinarith
  · intro R _ w1 w2 w3 E F T A rad
    unfold simplicialBulkRate simplicialStrongBinding
    exact ⟨by ring, by ring, by ring⟩
  · refine ⟨?_, ?_⟩
    · intro Z N
      rcases le_total Z N with hZN | hNZ
      · have hmin : min (Z / 2) (N / 2) = Z / 2 := Nat.min_eq_left (Nat.div_le_div_right hZN)
        rw [hmin]
        omega
      · have hmin : min (Z / 2) (N / 2) = N / 2 := Nat.min_eq_right (Nat.div_le_div_right hNZ)
        rw [hmin]
        omega
    · intro K _ _ _ w_pn w_like Z N hw
      have hpos : 0 < w_pn - w_like := sub_pos.mpr hw
      refine ⟨by ring, mul_nonneg hpos.le (sq_nonneg _), ?_⟩
      constructor
      · intro h0
        rcases mul_eq_zero.mp h0 with hbad | hsq0
        · exfalso; exact hpos.ne' hbad
        · have hsub : N - Z = 0 := pow_eq_zero hsq0
          linarith
      · intro hZN
        rw [hZN, sub_self]
        ring
  · refine ⟨?_, ?_⟩
    · intro K _ _ _ m _hm w hw hp0
      rcases hp0 with ⟨p0, hp0_lt⟩
      have hp0_mem : p0 ∈ (Finset.univ : Finset (Fin m)) := Finset.mem_univ p0
      have hpos : 0 < ∑ p : Fin m, w p :=
        Finset.sum_pos (fun p _ => (hw p).1) ⟨p0, hp0_mem⟩
      have hlt : ∑ p : Fin m, w p < ∑ _p : Fin m, (1 : K) :=
        Finset.sum_lt_sum (fun p _ => (hw p).2) ⟨p0, hp0_mem, hp0_lt⟩
      have hcard : (∑ _p : Fin m, (1 : K)) = (m : K) := by
        simp [Finset.sum_const]
      rw [hcard] at hlt
      exact ⟨hpos, hlt⟩
    · intro K _ _ _ a_V c_sym c_C A Z hA hcs hcC hDu
      dsimp only
      set D : K := 4 * c_sym + c_C with hDdef
      have hD : 0 < D := by positivity
      have eD : D * Ring.inverse D = 1 := Ring.mul_inverse_cancel _ hDu
      have hiD : 0 < Ring.inverse D := pos_of_mul_pos_right (by rw [eD]; exact one_pos) hD.le
      set Z_star : K := (2 * c_sym * Ring.inverse D) * A with hZdef
      have hZ_pos : 0 < Z_star := mul_pos (mul_pos (by positivity) hiD) hA
      have hZ_lt_half : 2 * Z_star < A := by
        have hk : 2 * Z_star - A = -(c_C * A) * Ring.inverse D := by
          simp only [hZdef]
          linear_combination (-A*Ring.inverse D) * hDdef + (A) * eD
        have : 0 < c_C * A * Ring.inverse D := mul_pos (mul_pos hcC hA) hiD
        linarith
      refine ⟨hZ_pos, hZ_lt_half, ?_⟩
      intro hZne
      have hdiff_pos : 0 < D * (Z - Z_star) ^ 2 :=
        mul_pos hD (sq_pos_of_ne_zero (sub_ne_zero.mpr hZne))
      have hid :
          (a_V * A - c_sym * (A - 2 * Z_star) ^ 2 - c_C * Z_star ^ 2) -
            (a_V * A - c_sym * (A - 2 * Z) ^ 2 - c_C * Z ^ 2) =
          D * (Z - Z_star) ^ 2 := by
        simp only [hZdef]
        linear_combination (-4*D*c_sym*A*Z*Ring.inverse D^2 + 4*c_sym^2*A^2*Ring.inverse D^2
            + 4*c_sym*A*Z*Ring.inverse D - Z^2) * hDdef
            + (4*c_sym*A*(D*Z*Ring.inverse D - 2*c_sym*A*Ring.inverse D
            - 4*c_sym*Z*Ring.inverse D - c_C*Z*Ring.inverse D + Z)) * eD
      linarith

end ThreeDimSaturationLaws

/-! ## §4. Spectral Cushion Resolvent Trace Identity & `q`-Tetrahedral Parameter Enclosures -/

section SpectralCushionAndQTetEnclosures

/-- Symmetric Laurent quantum integer `[2]_q = q + q⁻¹` over a commutative ring
(`⁻¹` is `Ring.inverse`, §7c). -/
noncomputable def qTwo {K : Type*} [CommRing K] (q : K) : K := q + Ring.inverse q

/-- Symmetric Laurent quantum integer `[3]_q = q² + 1 + q⁻²`. -/
noncomputable def qThree {K : Type*} [CommRing K] (q : K) : K := q ^ 2 + 1 + Ring.inverse q ^ 2

/-- Symmetric Laurent quantum integer `[4]_q = (q + q⁻¹)(q² + q⁻²)`. -/
noncomputable def qFour {K : Type*} [CommRing K] (q : K) : K :=
  (q + Ring.inverse q) * (q ^ 2 + Ring.inverse q ^ 2)

/-- Squared Kenyon `q`-tetrahedral conductance ratio `ρ_Q1²(q) = [2]_q [3]_q / [4]_q`. -/
noncomputable def kenyonRhoSq {K : Type*} [CommRing K] (q : K) : K :=
  qTwo q * qThree q * Ring.inverse (qFour q)

/-- Turaev–Viro `θ`-net inter-tetrahedral hinge gluing weight `η_TV(q) = [2]_q² / ([3]_q² [4]_q)`. -/
noncomputable def turaevViroHinge {K : Type*} [CommRing K] (q : K) : K :=
  (qTwo q) ^ 2 * Ring.inverse ((qThree q) ^ 2 * qFour q)

set_option maxHeartbeats 1600000 in
/-- **Sherman–Morrison Laplacian Resolvent Trace Identity, Passive `D_∞` Ceiling, & `q₀`
`q`-Tetrahedral / Hinge Rational Enclosures (`shermanMorrisonSpectralCushion_and_qtet_enclosures`).**
Over commutative rings (§7c: `/` and `⁻¹` are `Ring.inverse` of units; over a field every unit
hypothesis below is the original nonvanishing / positivity hypothesis):
1. If `β` and every `1 + β μ m` are units, for any `A`-mode Laplacian spectrum `μ : Fin A → K`,
   `∑ m : Fin A, α * μ m / (1 + β * μ m) = (α / β) * ((A : K) - ∑ m : Fin A, (1 + β * μ m)⁻¹)`.
2. Over any strict ordered commutative ring, if `0 < α`, `0 < β`, `1 ≤ A`, `μ ⟨0, _⟩ = 0`, and
   `∀ m, 0 ≤ μ m` (with `A`, `β`, `1 + β μ m` units), the total passive 1-skeleton Kirchhoff
   Cushion drop satisfies `(∑ m : Fin A, α * μ m / (1 + β * μ m)) / (A : K) < α / β`.
3. If `q` and `[4]_q` are units, `kenyonRhoSq q = 1 + (q ^ 2 + q⁻²)⁻¹`. The numerical values at
   the input `q₀` are an evaluation (see `kenyonRho_turaevViro_q0_window_evaluation`). -/
theorem shermanMorrisonSpectralCushion_and_qtet_enclosures.{u} :
    (∀ {K : Type u} [CommRing K] {A : ℕ} (α β : K) (μ : Fin A → K),
      IsUnit β → (∀ m, IsUnit (1 + β * μ m)) →
      (∑ m : Fin A, α * μ m * Ring.inverse (1 + β * μ m)) =
        (α * Ring.inverse β) * ((A : K) - ∑ m : Fin A, Ring.inverse (1 + β * μ m))) ∧
    (∀ {K : Type u} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
       {A : ℕ} (hA : 1 ≤ A) (α β : K) (μ : Fin A → K),
      0 < α → 0 < β → μ ⟨0, hA⟩ = 0 → (∀ m, 0 ≤ μ m) →
      IsUnit (A : K) → IsUnit β → (∀ m, IsUnit (1 + β * μ m)) →
      (∑ m : Fin A, α * μ m * Ring.inverse (1 + β * μ m)) * Ring.inverse (A : K) <
        α * Ring.inverse β) ∧
    (∀ {K : Type u} [CommRing K] {q : K}, IsUnit q → IsUnit (qFour q) →
      kenyonRhoSq q = 1 + Ring.inverse (q ^ 2 + Ring.inverse q ^ 2)) := by
  -- termwise Sherman–Morrison step
  have hterm : ∀ {K : Type u} [CommRing K] (α β x : K), IsUnit β → IsUnit (1 + β * x) →
      α * x * Ring.inverse (1 + β * x) =
        (α * Ring.inverse β) * (1 - Ring.inverse (1 + β * x)) := by
    intro K _ α β x hβ hd
    have e1 := Ring.mul_inverse_cancel _ hβ
    have e2 := Ring.mul_inverse_cancel _ hd
    linear_combination (α * Ring.inverse β) * e2 - (α * x * Ring.inverse (1 + β * x)) * e1
  refine ⟨?_, ?_, ?_⟩
  · intro K _ A α β μ hβ hden
    simp_rw [fun m => hterm α β (μ m) hβ (hden m), ← Finset.mul_sum, Finset.sum_sub_distrib,
      Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, mul_one]
  · intro K _ _ _ A hA α β μ hα hβ hμ0 hμnn hAu hβu hden
    have hA_pos : (0 : K) < (A : K) := by exact_mod_cast hA
    have eA := Ring.mul_inverse_cancel _ hAu
    have hiA : 0 < Ring.inverse (A : K) :=
      pos_of_mul_pos_right (by rw [eA]; exact one_pos) hA_pos.le
    have eβ := Ring.mul_inverse_cancel _ hβu
    have hiβ : 0 < Ring.inverse β := pos_of_mul_pos_right (by rw [eβ]; exact one_pos) hβ.le
    have hc : 0 < α * Ring.inverse β := mul_pos hα hiβ
    have hle : ∀ m : Fin A, α * μ m * Ring.inverse (1 + β * μ m) ≤ α * Ring.inverse β := by
      intro m
      have hd : 0 < 1 + β * μ m := by have := hμnn m; positivity
      have ed := Ring.mul_inverse_cancel _ (hden m)
      have hid : 0 < Ring.inverse (1 + β * μ m) :=
        pos_of_mul_pos_right (by rw [ed]; exact one_pos) hd.le
      rw [hterm α β (μ m) hβu (hden m)]
      nlinarith [mul_pos hc hid]
    have hlt0 : α * μ ⟨0, hA⟩ * Ring.inverse (1 + β * μ ⟨0, hA⟩) < α * Ring.inverse β := by
      rw [hμ0]; simp only [mul_zero, zero_mul]; exact hc
    have hsum_lt :
        (∑ m : Fin A, α * μ m * Ring.inverse (1 + β * μ m)) <
          ∑ _m : Fin A, (α * Ring.inverse β) :=
      Finset.sum_lt_sum (fun m _ => hle m) ⟨⟨0, hA⟩, Finset.mem_univ _, hlt0⟩
    have hconst : (∑ _m : Fin A, (α * Ring.inverse β)) = (α * Ring.inverse β) * (A : K) := by
      simp [Finset.sum_const, Fintype.card_fin, nsmul_eq_mul, mul_comm]
    rw [hconst] at hsum_lt
    have hm := mul_lt_mul_of_pos_right hsum_lt hiA
    have r : α * Ring.inverse β * (A : K) * Ring.inverse (A : K) = α * Ring.inverse β := by
      linear_combination (α * Ring.inverse β) * eA
    linarith
  · intro K _ q hqu h4u
    have eq : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hqu
    have hs_def : q ^ 2 + Ring.inverse q ^ 2 = qTwo q ^ 2 - 2 := by
      unfold qTwo; linear_combination (-2) * eq
    have h3_def : qThree q = qTwo q ^ 2 - 1 := by
      unfold qThree qTwo; linear_combination (-2) * eq
    have h4_def : qFour q = qTwo q * (qTwo q ^ 2 - 2) := by
      unfold qFour; rw [hs_def]; rfl
    have hsu : IsUnit (q ^ 2 + Ring.inverse q ^ 2) := by
      unfold qFour at h4u; exact isUnit_of_mul_isUnit_right h4u
    have htu : IsUnit (qTwo q) := by
      unfold qFour at h4u; exact isUnit_of_mul_isUnit_left h4u
    have es := Ring.mul_inverse_cancel _ hsu
    have et := Ring.mul_inverse_cancel _ htu
    have e4 := Ring.mul_inverse_cancel _ h4u
    have hsimp_rho : kenyonRhoSq q = 1 + Ring.inverse (q ^ 2 + Ring.inverse q ^ 2) := by
      unfold kenyonRhoSq qFour qThree
      rw [Ring.mul_inverse_rev]
      unfold qTwo at et ⊢
      generalize Ring.inverse q = iq at *
      linear_combination (-q*Ring.inverse (q ^ 2 + iq ^ 2)*Ring.inverse (q
          + iq) - iq*Ring.inverse (q ^ 2 + iq ^ 2)*Ring.inverse (q + iq) + Ring.inverse (q ^ 2
          + iq ^ 2) + 1) * es + (Ring.inverse (q ^ 2 + iq ^ 2)*(q^2
          + iq^2)*(Ring.inverse (q ^ 2 + iq ^ 2) + 1)) * et
    exact hsimp_rho

/-- **Evaluation on the `q₀` window (retirement candidate).** On the rational window
`110997 ≤ 10⁵ q ≤ 110998` around the input `q₀`: `36 < 25 kenyonRhoSq q`, `6 < 5 ρ` for any
`0 ≤ ρ` with `ρ² = kenyonRhoSq q`, and `1/10 < η_TV(q) < 11/100`. Split out of
`shermanMorrisonSpectralCushion_and_qtet_enclosures`, which is now symbolic in `q`; per the owner
ruling of 2026-12-07 these values are an evaluation at the input `q₀`, not a theorem, and this
declaration is kept only until it is retired. -/
theorem kenyonRho_turaevViro_q0_window_evaluation
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {q ρ : K}
    (hlo : (110997 : K) ≤ 100000 * q) (hhi : 100000 * q ≤ 110998)
    (hqu : IsUnit q) (h3u : IsUnit (qThree q)) (h4u : IsUnit (qFour q))
    (hρ0 : 0 ≤ ρ) (hρsq : ρ ^ 2 = kenyonRhoSq q) :
    kenyonRhoSq q = 1 + Ring.inverse (q ^ 2 + Ring.inverse q ^ 2) ∧
      (36 : K) < 25 * kenyonRhoSq q ∧
      (6 : K) < 5 * ρ ∧
      (1 : K) < 10 * turaevViroHinge q ∧
      100 * turaevViroHinge q < (11 : K) := by
  have hq0 : 0 < q := by linarith
  have eq : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hqu
  have hiq : 0 < Ring.inverse q := pos_of_mul_pos_right (by rw [eq]; exact one_pos) hq0.le
  have hiq_hi : (110997 : K) * Ring.inverse q ≤ 100000 := by
    nlinarith [mul_le_mul_of_nonneg_right hlo hiq.le]
  have hiq_lo : (100000 : K) ≤ 110998 * Ring.inverse q := by
    nlinarith [mul_le_mul_of_nonneg_right hhi hiq.le]
  -- `t = [2]_q`, `s = q² + q⁻²`
  have ht_gt : (20108 : K) < 10000 * qTwo q := by unfold qTwo; linarith
  have ht_lt : 10000 * qTwo q < (20110 : K) := by unfold qTwo; linarith
  have hs_def : q ^ 2 + Ring.inverse q ^ 2 = qTwo q ^ 2 - 2 := by
    unfold qTwo; linear_combination (-2) * eq
  have h3_def : qThree q = qTwo q ^ 2 - 1 := by
    unfold qThree qTwo; linear_combination (-2) * eq
  have h4_def : qFour q = qTwo q * (qTwo q ^ 2 - 2) := by
    unfold qFour; rw [hs_def]; rfl
  have hsu : IsUnit (q ^ 2 + Ring.inverse q ^ 2) := by
    unfold qFour at h4u; exact isUnit_of_mul_isUnit_right h4u
  have htu : IsUnit (qTwo q) := by
    unfold qFour at h4u; exact isUnit_of_mul_isUnit_left h4u
  have es := Ring.mul_inverse_cancel _ hsu
  have et := Ring.mul_inverse_cancel _ htu
  have e4 := Ring.mul_inverse_cancel _ h4u
  have hsimp_rho : kenyonRhoSq q = 1 + Ring.inverse (q ^ 2 + Ring.inverse q ^ 2) := by
    unfold kenyonRhoSq qFour qThree
    rw [Ring.mul_inverse_rev]
    unfold qTwo at et ⊢
    generalize Ring.inverse q = iq at *
    linear_combination (-q*Ring.inverse (q ^ 2 + iq ^ 2)*Ring.inverse (q
        + iq) - iq*Ring.inverse (q ^ 2 + iq ^ 2)*Ring.inverse (q + iq) + Ring.inverse (q ^ 2
        + iq ^ 2) + 1) * es + (Ring.inverse (q ^ 2 + iq ^ 2)*(q^2
        + iq^2)*(Ring.inverse (q ^ 2 + iq ^ 2) + 1)) * et
  set t := qTwo q with ht
  have ht_pos : 0 < t := by linarith
  have p2l := pow_lt_pow_left₀ ht_gt (by norm_num) (by norm_num : (2 : ℕ) ≠ 0)
  have p2u := pow_lt_pow_left₀ ht_lt (by positivity) (by norm_num : (2 : ℕ) ≠ 0)
  have p3l := pow_lt_pow_left₀ ht_gt (by norm_num) (by norm_num : (3 : ℕ) ≠ 0)
  have p3u := pow_lt_pow_left₀ ht_lt (by positivity) (by norm_num : (3 : ℕ) ≠ 0)
  have p5l := pow_lt_pow_left₀ ht_gt (by norm_num) (by norm_num : (5 : ℕ) ≠ 0)
  have p5u := pow_lt_pow_left₀ ht_lt (by positivity) (by norm_num : (5 : ℕ) ≠ 0)
  have p7l := pow_lt_pow_left₀ ht_gt (by norm_num) (by norm_num : (7 : ℕ) ≠ 0)
  have p7u := pow_lt_pow_left₀ ht_lt (by positivity) (by norm_num : (7 : ℕ) ≠ 0)
  simp only [mul_pow] at p2l p2u p3l p3u p5l p5u p7l p7u
  norm_num at p2l p2u p3l p3u p5l p5u p7l p7u
  have hs_pos : 0 < q ^ 2 + Ring.inverse q ^ 2 := by rw [hs_def]; linarith
  have his : 0 < Ring.inverse (q ^ 2 + Ring.inverse q ^ 2) :=
    pos_of_mul_pos_right (by rw [es]; exact one_pos) hs_pos.le
  have hrho_gt : (36 : K) < 25 * kenyonRhoSq q := by
    rw [hsimp_rho]
    have hlt : 11 * (q ^ 2 + Ring.inverse q ^ 2) < 25 := by rw [hs_def]; linarith
    have hm := mul_lt_mul_of_pos_right hlt his
    have r : 11 * (q ^ 2 + Ring.inverse q ^ 2) * Ring.inverse (q ^ 2 + Ring.inverse q ^ 2) =
        11 := by linear_combination 11 * es
    linarith
  have hρ_gt : (6 : K) < 5 * ρ := by
    by_contra hle
    push_neg at hle
    have hsq_le : (5 * ρ) ^ 2 ≤ 6 ^ 2 := pow_le_pow_left₀ (by positivity) hle 2
    linarith
  -- Turaev–Viro hinge: `D = [3]² [4] = (t² - 1)² t (t² - 2)`
  have hDu : IsUnit ((qThree q) ^ 2 * qFour q) := (h3u.pow 2).mul h4u
  have eD := Ring.mul_inverse_cancel _ hDu
  have hD_t : (qThree q) ^ 2 * qFour q = t ^ 7 - 4 * t ^ 5 + 5 * t ^ 3 - 2 * t := by
    rw [h3_def, h4_def]; ring
  have hD_pos : 0 < (qThree q) ^ 2 * qFour q := by rw [hD_t]; linarith
  have hiD : 0 < Ring.inverse ((qThree q) ^ 2 * qFour q) :=
    pos_of_mul_pos_right (by rw [eD]; exact one_pos) hD_pos.le
  have b1 : 0 < 10 * t ^ 2 - (qThree q) ^ 2 * qFour q := by rw [hD_t]; linarith
  have b2 : 0 < 11 * ((qThree q) ^ 2 * qFour q) - 100 * t ^ 2 := by rw [hD_t]; linarith
  have htv_gt : (1 : K) < 10 * turaevViroHinge q := by
    unfold turaevViroHinge
    rw [← ht, ← sub_pos, show 10 * (t ^ 2 * Ring.inverse ((qThree q) ^ 2 * qFour q)) - 1 =
      (10 * t ^ 2 - (qThree q) ^ 2 * qFour q) * Ring.inverse ((qThree q) ^ 2 * qFour q) by
        linear_combination eD]
    exact mul_pos b1 hiD
  have htv_lt : 100 * turaevViroHinge q < (11 : K) := by
    unfold turaevViroHinge
    rw [← ht, ← sub_pos, show (11 : K) - 100 * (t ^ 2 * Ring.inverse ((qThree q) ^ 2 * qFour q)) =
      (11 * ((qThree q) ^ 2 * qFour q) - 100 * t ^ 2) *
        Ring.inverse ((qThree q) ^ 2 * qFour q) by linear_combination (-11) * eD]
    exact mul_pos b2 hiD
  exact ⟨hsimp_rho, hrho_gt, hρ_gt, htv_gt, htv_lt⟩

end SpectralCushionAndQTetEnclosures

/-! ## §5. Multi-Tetrahedron Equatorial Belt Folding (`28, 50, 82, 126`) & Heavy `Q_α` Shell Kink -/

section EquatorialBeltFoldingAndAlphaKink

universe u

/-- Smooth local 2-tetrahedron hinge layer capacity `(N + 1)(N + 2)`. -/
def hoLayerCap (N : ℕ) : ℕ := (N + 1) * (N + 2)

/-- Cumulative closure of smooth local tetrahedral layers `[2, 8, 20, 40, 70, 112, 168]`. -/
def localTetrahedralClosure (K : ℕ) : ℕ :=
  ∑ N ∈ Finset.range (K + 1), hoLayerCap N

/-- Perimeter length `m_N = 2(N + 1)` of the equatorial tetrahedron belt in layer `N`. -/
def equatorialBeltLen (N : ℕ) : ℕ := 2 * (N + 1)

/-- Remaining interior oscillator capacity `N(N + 1)` of layer `N`. -/
def interiorLayerCap (N : ℕ) : ℕ := N * (N + 1)

/-- `B₃` Borromean belt-extrusion threshold `N(N + 1) > |S₃| = 3! = 6` (`N ≥ 3`). -/
def borromeanBeltActive (N : ℕ) : Bool :=
  decide (Nat.factorial 3 < N * (N + 1))

/-- Major-shell assignment under `|S₃| = 6` equatorial belt folding (matching
`QOU.BraidKnot.assignedMajorShell`). -/
def beltAssignedShell (N : ℕ) (isBelt : Bool) : ℕ :=
  if borromeanBeltActive N then
    if isBelt then N else N + 1
  else
    N

/-- Derived major-shell capacity under equatorial belt folding (`[2, 6, 12, 8, 22, 32, 44, 58]`). -/
def beltMajorShellCap (M : ℕ) : ℕ :=
  ∑ N ∈ Finset.range (M + 2),
    ((if beltAssignedShell N true = M then equatorialBeltLen N else 0) +
      (if beltAssignedShell N false = M then interiorLayerCap N else 0))

/-- Cumulative magic closure under equatorial belt folding (`[2, 8, 20, 28, 50, 82, 126, 184]`). -/
def beltMagicClosure (K : ℕ) : ℕ :=
  ∑ M ∈ Finset.range (K + 1), beltMajorShellCap M

private lemma borromeanBeltActive_eq_true_of_three_le {N : ℕ} (hN : 3 ≤ N) :
    borromeanBeltActive N = true := by
  unfold borromeanBeltActive
  simp only [Nat.factorial, Nat.mul_one, decide_eq_true_eq]
  nlinarith

private lemma beltMajorShellCap_of_four_le {M : ℕ} (hM : 4 ≤ M) :
    beltMajorShellCap M = interiorLayerCap (M - 1) + equatorialBeltLen M := by
  obtain ⟨m0, rfl⟩ : ∃ m0, M = m0 + 4 := ⟨M - 4, by omega⟩
  unfold beltMajorShellCap
  have hsplit : Finset.range (m0 + 4 + 2) =
      insert (m0 + 5) (insert (m0 + 4) (insert (m0 + 3) (Finset.range (m0 + 3)))) := by
    have h1 : m0 + 4 + 2 = (m0 + 5) + 1 := by omega
    have h2 : m0 + 5 = (m0 + 4) + 1 := by omega
    have h3 : m0 + 4 = (m0 + 3) + 1 := by omega
    rw [h1, Finset.range_add_one, h2, Finset.range_add_one, h3, Finset.range_add_one]
  rw [hsplit]
  have hm1 : m0 + 5 ∉ insert (m0 + 4) (insert (m0 + 3) (Finset.range (m0 + 3))) := by
    simp only [Finset.mem_insert, Finset.mem_range]; omega
  have hm0 : m0 + 4 ∉ insert (m0 + 3) (Finset.range (m0 + 3)) := by
    simp only [Finset.mem_insert, Finset.mem_range]; omega
  have hmm1 : m0 + 3 ∉ Finset.range (m0 + 3) := Finset.notMem_range_self
  rw [Finset.sum_insert hm1, Finset.sum_insert hm0, Finset.sum_insert hmm1]
  have hzero : ∀ N ∈ Finset.range (m0 + 3),
      (if beltAssignedShell N true = m0 + 4 then equatorialBeltLen N else 0) +
      (if beltAssignedShell N false = m0 + 4 then interiorLayerCap N else 0) = 0 := by
    intro N hN
    rw [Finset.mem_range] at hN
    unfold beltAssignedShell
    split_ifs <;> omega
  rw [Finset.sum_eq_zero hzero, add_zero]
  have hb_m1 : borromeanBeltActive (m0 + 5) = true :=
    borromeanBeltActive_eq_true_of_three_le (by omega)
  have hb_m : borromeanBeltActive (m0 + 4) = true :=
    borromeanBeltActive_eq_true_of_three_le (by omega)
  have hb_pred : borromeanBeltActive (m0 + 3) = true :=
    borromeanBeltActive_eq_true_of_three_le (by omega)
  unfold beltAssignedShell
  rw [hb_m1, hb_m, hb_pred]
  simp only [↓reduceIte, Bool.false_eq_true]
  have hne1 : m0 + 5 ≠ m0 + 4 := by omega
  have hne2 : m0 + 5 + 1 ≠ m0 + 4 := by omega
  have hne3 : m0 + 4 + 1 ≠ m0 + 4 := by omega
  have hne4 : m0 + 3 ≠ m0 + 4 := by omega
  have hsub_pred : m0 + 4 - 1 = m0 + 3 := by omega
  rw [if_neg hne1, if_neg hne2, if_neg hne3, if_neg hne4, hsub_pred]
  omega

/-- Smooth `α`-decay `Q`-value `Q_α(Z, N) = B(Z - 2, N - 2) + B(2, 2) - B(Z, N)`. -/
def qAlphaOf {R : Type u} [CommRing R] (B : ℕ → ℕ → R) (Z N : ℕ) : R :=
  B (Z - 2) (N - 2) + B 2 2 - B Z N

/-- Total binding `B(Z, N) + β_p(Z) + β_n(N)` including proton and neutron equatorial belt locks. -/
def withBeltBonus {R : Type u} [CommRing R] (B : ℕ → ℕ → R) (β_p β_n : ℕ → R) (Z N : ℕ) : R :=
  B Z N + β_p Z + β_n N

/-- Linear port-occlusion roof-belt energy `(m_K - v) * w_h` as `v` valence nucleons occlude
roof hinges of a closed `m_K`-tetrahedron belt (`0 ≤ v ≤ m_K`). -/
def beltPortOcclusion {R : Type u} [CommRing R] (w_h : R) (m_K v : ℕ) : R :=
  (((m_K - v : ℕ) : R)) * w_h

/-- **Multi-tetrahedron equatorial belt folding (`28, 50, 82, 126`), closed-hoop vs. loose
`α`-corner cycle rank, and strict positivity of the heavy `Q_α` shell kink:**
1. Smooth 2-tetrahedron hinge layers give `[2, 8, 20, 40, 70, 112]`, whereas `|S₃| = 6` equatorial
   belt folding gives major-shell capacities `[2, 6, 12, 8, 22, 32, 44]` and closures
   `[2, 8, 20, 28, 50, 82, 126]`; universally for **every** `K ≥ 3`,
   `beltMagicClosure K = localTetrahedralClosure (K - 1) + equatorialBeltLen K`.
2. For every `N ≥ 3`, the closed equatorial belt `C_{m_N}` (`m_N = 2(N + 1) ≥ 8`) has cycle rank
   `β₁ = 1`, whereas any incomplete `v`-arc with `1 ≤ v < m_N` (in particular `v = 2 < 8 ≤ m_N`
   for the 2 protons or 2 neutrons of a loose `α`-tetrahedron outside a closed core) has cycle rank
   `β₁ = 0` and at least `m_N - 2 ≥ 6` missing belt hinges.
3. Over any strict ordered commutative ring `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
   a positive closed-belt roof lock `β_p(Z*) = ΔB_p > 0`, `β_n(N*) = ΔB_n > 0` that breaks open on
   incomplete 2-nucleon arcs (`Z* ± 2`, `N* ± 2`, and `Z = N = 2`) strictly raises post-closure
   `Q_α(Z* + 2, N* + 2)` by `ΔB_p + ΔB_n > 0` (`212Po = 208Pb + α`), suppresses closed-core
   `Q_α(Z*, N*)` by `-(ΔB_p + ΔB_n) < 0` (`208Pb → 204Hg + α`), and creates a doubly-magic kink
   jump of `2(ΔB_p + ΔB_n) > 0`.
4. Under port-by-port roof occlusion `beltPortOcclusion w_h m_K v` (`w_h > 0`, `2 ≤ v ≤ m_K`),
   removing 2 valence nucleons (`v → v - 2`) increases daughter belt stability by `2 w_h > 0`
   per species across the entire `2 ≤ v ≤ m_K` α-emitter belt. -/
theorem beltFolding_magic_closures_and_alpha_kink :
    (([0, 1, 2, 3, 4, 5, 6].map localTetrahedralClosure) = [2, 8, 20, 40, 70, 112, 168] ∧
      ([0, 1, 2, 3, 4, 5, 6].map beltMajorShellCap) = [2, 6, 12, 8, 22, 32, 44] ∧
      ([0, 1, 2, 3, 4, 5, 6].map beltMagicClosure) = [2, 8, 20, 28, 50, 82, 126] ∧
      (∀ K : ℕ, 3 ≤ K →
        beltMagicClosure K = localTetrahedralClosure (K - 1) + equatorialBeltLen K)) ∧
    (∀ {N v : ℕ}, 3 ≤ N → 1 ≤ v → v < equatorialBeltLen N →
      8 ≤ equatorialBeltLen N ∧
      equatorialBeltLen N + 1 - equatorialBeltLen N = 1 ∧
      (v - 1) + 1 - v = 0 ∧
      6 ≤ equatorialBeltLen N - 2) ∧
    (∀ {R : Type u} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
       (B : ℕ → ℕ → R) (β_p β_n : ℕ → R) {Z_star N_star : ℕ} {ΔB_p ΔB_n : R},
      2 ≤ Z_star → 2 ≤ N_star →
      0 < ΔB_p → 0 < ΔB_n →
      β_p Z_star = ΔB_p → β_n N_star = ΔB_n →
      β_p (Z_star + 2) = 0 → β_n (N_star + 2) = 0 →
      β_p (Z_star - 2) = 0 → β_n (N_star - 2) = 0 →
      β_p 2 = 0 → β_n 2 = 0 →
      let B_tot := withBeltBonus B β_p β_n
      qAlphaOf B_tot (Z_star + 2) (N_star + 2) - qAlphaOf B (Z_star + 2) (N_star + 2) =
        ΔB_p + ΔB_n ∧
      0 < qAlphaOf B_tot (Z_star + 2) (N_star + 2) - qAlphaOf B (Z_star + 2) (N_star + 2) ∧
      qAlphaOf B_tot Z_star N_star - qAlphaOf B Z_star N_star = -(ΔB_p + ΔB_n) ∧
      (qAlphaOf B_tot (Z_star + 2) (N_star + 2) - qAlphaOf B_tot Z_star N_star) -
        (qAlphaOf B (Z_star + 2) (N_star + 2) - qAlphaOf B Z_star N_star) =
        2 * (ΔB_p + ΔB_n)) ∧
    (∀ {R : Type u} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
       {w_h : R} {m_K v : ℕ},
      0 < w_h → 2 ≤ v → v ≤ m_K →
      beltPortOcclusion w_h m_K (v - 2) - beltPortOcclusion w_h m_K v = 2 * w_h ∧
      0 < beltPortOcclusion w_h m_K (v - 2) - beltPortOcclusion w_h m_K v) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · refine ⟨by decide, by decide, by decide, ?_⟩
    intro K hK
    obtain ⟨d, rfl⟩ : ∃ d, K = d + 3 := ⟨K - 3, by omega⟩
    induction d with
    | zero => decide
    | succ d ih =>
        have h3 : 3 ≤ d + 3 := by omega
        have ih' := ih h3
        have hbm : beltMagicClosure (d + 3 + 1) =
            beltMagicClosure (d + 3) + beltMajorShellCap (d + 4) := by
          unfold beltMagicClosure
          rw [Finset.range_add_one, Finset.sum_insert Finset.notMem_range_self]
          ring
        have hcap : beltMajorShellCap (d + 4) =
            interiorLayerCap (d + 3) + equatorialBeltLen (d + 4) :=
          beltMajorShellCap_of_four_le (by omega)
        have hltc : localTetrahedralClosure (d + 3) =
            localTetrahedralClosure (d + 2) + hoLayerCap (d + 3) := by
          unfold localTetrahedralClosure
          have hs : d + 3 + 1 = (d + 2 + 1) + 1 := by omega
          rw [hs, Finset.range_add_one, Finset.sum_insert Finset.notMem_range_self]
          ring
        have hsub1 : d + 3 - 1 = d + 2 := by omega
        have hsub2 : d + 3 + 1 - 1 = d + 3 := by omega
        rw [hsub1] at ih'
        rw [hsub2, hbm, ih', hcap, hltc]
        unfold equatorialBeltLen interiorLayerCap hoLayerCap
        ring
  · intro N v hN hv _hvlt
    unfold equatorialBeltLen
    omega
  · intro R _ _ _ B β_p β_n Z_star N_star ΔB_p ΔB_n _hZ _hN hp hn hbpZ hbnN hbpZ2 hbnN2
      hbpZm hbnNm hbp2 hbn2
    dsimp only
    unfold qAlphaOf withBeltBonus
    have hsubZ : Z_star + 2 - 2 = Z_star := by omega
    have hsubN : N_star + 2 - 2 = N_star := by omega
    rw [hsubZ, hsubN, hbpZ, hbnN, hbpZ2, hbnN2, hbpZm, hbnNm, hbp2, hbn2]
    refine ⟨by ring, by linarith, by ring, by ring⟩
  · intro R _ _ _ w_h m_K v hwh hv hvm
    unfold beltPortOcclusion
    have hnat : m_K - (v - 2) = (m_K - v) + 2 := by omega
    rw [hnat]
    push_cast
    exact ⟨by ring, by linarith⟩

end EquatorialBeltFoldingAndAlphaKink

end QOU.Nuclear.ThreeDimTetrahedralVsOneDimChainSaturation
