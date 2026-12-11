/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import QOU.Nuclear.SimplicialRegimeBoundary

/-!
# Unified `2,548`-Nuclide (`A = 2..270`) Simplicial Topological Regime Partition, Cross-Boundary `Q_α` Continuity, and Isobaric `Q_{β⁻}` Atlas Weld (`qou-w8a5`)

Stage-`T2` pure natural-number, commutative-ring, and strict-ordered-ring formalization for Wave-8
Target `C1` (`w8a5`), strictly respecting the three-calibration anti-fit discipline (`0` fitted
parameters, `0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `ModuleCat`, `0` `[Field]`,
`0` `field_simp`, `0` `classical`, `0` `ℝ`/`ℂ`, `0` `Float`, `0` decimal literals, `0` division,
`0` `noncomputable`):

1. **Exhaustive Three-Regime Simplicial Interior-Cell Partition of `A ≥ 2` (`SimplicialAtlasRegime`):**
   Using the ordered 3-simplex product `24 T(K_A) = A (A - 1) (A - 2) (A - 3)` (`twentyFourSimplicialTets`),
   every multi-nucleon pair `(Z, N)` (`2 ≤ Z + N`) partitions exhaustively and without ad-hoc
   mass-number cutoffs into:
   - `subTetrahedralK2K3` (`24 T(K_A) = 0 ↔ A ∈ {2, 3}`): open pair/triangle `K_2 / K_3` few-body
     regime with zero 3-simplex interior;
   - `singleTetrahedronK4` (`24 T(K_A) = 24 ↔ A = 4`): single-tetrahedron `K_4` flux-ring closure
     with `1` interior 3-cell and `0` shared inter-tetrahedral faces (`singleK4SharedFacePairs 4 = 0`),
     within which `(0s)^4` Kramers spin closure `Z ≤ 2 ∧ N ≤ 2` selects `(Z, N) = (2, 2)` (`⁴He`)
     uniquely while routing `Z > 2 ∨ N > 2` (`⁴H`, `⁴Li`) to `0p` Pauli promotion;
   - `multiSimplexComplex` (`24 < 24 T(K_A) ↔ 5 ≤ A`): multi-simplex tetrahedral–octahedral complex
     with strictly positive inter-tetrahedral pairs (`0 < singleK4SharedFacePairs A`), refining via
     `balancedFourRowContentTwo A` (`QOU.Nuclear.SimplicialRegimeBoundary`) into the Ikeda
     `α`-polyhedral regime (`5 ≤ A ≤ 16`) and the 3D bulk honeycomb peel regime (`17 ≤ A`).
2. **Cross-Boundary `Q_α` Well-Typedness (`A ∈ {6, 7, 8} → A - 4 ∈ {2, 3, 4}`) and `⁸Be / ⁵He / ⁵Li`
   Resonance Signs:**
   Across the light-cluster peel boundary `6 ≤ Z + N` (`2 ≤ Z, 2 ≤ N`), `unifiedQAlpha` dispatches
   daughter `A - 4 ∈ {2, 3}` (`A ∈ {6, 7}`) to `subTetrahedralK2K3`, dispatches `(4, 4) → (2, 2) + (2, 2)`
   (`⁸Be → 2 ⁴He`) to two `singleTetrahedronK4` clusters, and keeps `9 ≤ A` inside
   `multiSimplexComplex`. Touching-tetrahedra `2α` Tait saturation (`h(2) = 0`,
   `B(⁸Be) = 2 B(⁴He) - V_coul`) implies `0 < B(⁴He)`, `0 < B(⁸Be)` (for `V_coul < 2 B(⁴He)`), and
   `Q_α(⁸Be) = 2 B(⁴He) - B(⁸Be) = V_coul > 0`, while `A = 5` (`⁵He`, `⁵Li`) satisfies single-nucleon
   instability `S_{1N} < 0 ↔ ΔB_val < ΔE_pauli`.
3. **Isobaric `Q_{β⁻}` Regime Conservation Across All `A ≥ 3` (`³H → ³He` Restored):**
   Every `β⁻` step `(Z, N) → (Z + 1, N - 1)` (`1 ≤ Z, 1 ≤ N, 3 ≤ Z + N`) preserves both
   `classifySimplicialAtlas` and `classifyNuclearPhase` identically, restores sub-tetrahedral
   `³H(1, 2) → ³He(2, 1)` inside the unified chart with
   `Q_{β⁻}(1, 2) = Q_n - ΔE_C(³He) + (B_e(2) - B_e(1)) > 0`, and telescopes additively across
   multi-step isobaric chains.

-- Ref: [wigner1937] E. Wigner, Phys. Rev. 51 (1937) 106–119.
-- Ref: [ikeda-takigawa-horiuchi1968] K. Ikeda, N. Takigawa, H. Horiuchi, Prog. Theor. Phys. Suppl. E68 (1968) 464–475.
-- Ref: [saito1969] S. Saito, Prog. Theor. Phys. 41 (1969) 705–722.
-- Ref: [ame2020] M. Wang, W. J. Huang, F. G. Kondev, G. Audi, S. Naimi, Chin. Phys. C 45 (2021) 030003.
-/

set_option autoImplicit false

namespace QOU.Nuclear.UnifiedTopologicalAtlasWeld

open QOU.Nuclear.SimplicialRegimeBoundary

/-! ## §1. Exhaustive Three-Regime Simplicial Interior-Cell Partition of `A ≥ 2` -/

/-- `576` times the unordered pair count of distinct interior `K_4` 3-simplices in `K_A`:
`24 T(K_A) * (24 T(K_A) - 24)`. Vanishes for `A ≤ 4` (`0` shared inter-tetrahedral faces on a
single `K_4` 3-cell) and is strictly positive for all `5 ≤ A`. -/
def singleK4SharedFacePairs (A : ℕ) : ℕ :=
  twentyFourSimplicialTets A * (twentyFourSimplicialTets A - 24)

/-- Exhaustive natural-number trichotomy of `twentyFourSimplicialTets A = A (A - 1) (A - 2) (A - 3)`
for `2 ≤ A`: `= 0 ↔ A ∈ {2, 3}`, `= 24 ↔ A = 4`, and `> 24 ↔ 5 ≤ A`, together with `0` shared
inter-tetrahedral pairs at `A = 4` and strictly positive inter-tetrahedral pairs for `5 ≤ A`. -/
theorem twentyFourSimplicialTets_trichotomy (A : ℕ) (hA : 2 ≤ A) :
    (twentyFourSimplicialTets A = 0 ↔ A = 2 ∨ A = 3) ∧
      (twentyFourSimplicialTets A = 24 ↔ A = 4) ∧
      (24 < twentyFourSimplicialTets A ↔ 5 ≤ A) ∧
      singleK4SharedFacePairs 4 = 0 ∧
      (5 ≤ A → 0 < singleK4SharedFacePairs A) := by
  have h0 := (few_body_no_k4_cavity_iff A hA).2
  have h5_ge120 : ∀ m : ℕ, 5 ≤ m → 120 ≤ twentyFourSimplicialTets m := by
    intro m hm
    unfold twentyFourSimplicialTets
    have hm1 : 4 ≤ m - 1 := by omega
    have hm2 : 3 ≤ m - 2 := by omega
    have hm3 : 2 ≤ m - 3 := by omega
    have h12 : 20 ≤ m * (m - 1) := Nat.mul_le_mul hm hm1
    have h123 : 60 ≤ m * (m - 1) * (m - 2) := Nat.mul_le_mul h12 hm2
    exact Nat.mul_le_mul h123 hm3
  refine ⟨h0, ?_, ?_, rfl, ?_⟩
  · constructor
    · intro h24
      rcases lt_or_ge A 5 with hlt | hge
      · have h234 : A = 2 ∨ A = 3 ∨ A = 4 := by omega
        rcases h234 with rfl | rfl | rfl
        · exfalso; revert h24; decide
        · exfalso; revert h24; decide
        · rfl
      · have h120 := h5_ge120 A hge
        omega
    · intro h4
      subst h4
      rfl
  · constructor
    · intro hgt
      rcases lt_or_ge A 5 with hlt | hge
      · have h234 : A = 2 ∨ A = 3 ∨ A = 4 := by omega
        rcases h234 with rfl | rfl | rfl
        · exfalso; revert hgt; decide
        · exfalso; revert hgt; decide
        · exfalso; revert hgt; decide
      · exact hge
    · intro hge
      have h120 := h5_ge120 A hge
      omega
  · intro hge
    unfold singleK4SharedFacePairs
    have h120 := h5_ge120 A hge
    exact Nat.mul_pos (by omega) (by omega)

/-- Unique `(0s)^4` Pauli spin-quartet closure at `A = 4`: under `0s` Kramers capacity `Z ≤ 2` and
`N ≤ 2`, a four-nucleon state `Z + N = 4` fits inside a single unpromoted `K_4` quartet if and only
if `(Z, N) = (2, 2)` (`⁴He`), forcing `Z > 2 ∨ N > 2` (`⁴H`, `⁴Li`) into `0p` Pauli promotion. -/
theorem pauliSingleK4Quartet_unique (Z N : ℕ) (h4 : Z + N = 4) :
    (Z ≤ 2 ∧ N ≤ 2) ↔ (Z = 2 ∧ N = 2) := by
  omega

/-- Simplicial interior-cell regime classifier across `A = Z + N ≥ 2`:
- `subTetrahedralK2K3`: `24 T(K_A) = 0` (`A ∈ {2, 3}`, zero 3-simplex interior);
- `singleTetrahedronK4`: `24 T(K_A) = 24` (`A = 4`, `1` interior 3-cell and `0` shared faces);
- `multiSimplexComplex`: `24 < 24 T(K_A)` (`5 ≤ A`, multi-simplex tetrahedral–octahedral complex). -/
inductive SimplicialAtlasRegime : Type
  | subTetrahedralK2K3
  | singleTetrahedronK4
  | multiSimplexComplex
  deriving DecidableEq, Repr

/-- Cutoff-free simplicial interior-cell regime selector determined purely by
`twentyFourSimplicialTets (Z + N)`. -/
def classifySimplicialAtlas (Z N : ℕ) : SimplicialAtlasRegime :=
  let t24 := twentyFourSimplicialTets (Z + N)
  if t24 = 0 then
    SimplicialAtlasRegime.subTetrahedralK2K3
  else if t24 = 24 then
    SimplicialAtlasRegime.singleTetrahedronK4
  else
    SimplicialAtlasRegime.multiSimplexComplex

/-- **Exhaustive Three-Regime Simplicial Atlas Partition (`classifySimplicialAtlas_trichotomy`):**
For every `2 ≤ Z + N`, `classifySimplicialAtlas Z N` partitions `(Z, N)` uniquely into
`A ∈ {2, 3}`, `A = 4`, and `5 ≤ A`, and is invariant under mirror reflection `(Z, N) ↔ (N, Z)`. -/
theorem classifySimplicialAtlas_trichotomy (Z N : ℕ) (hA : 2 ≤ Z + N) :
    classifySimplicialAtlas Z N = classifySimplicialAtlas N Z ∧
      (classifySimplicialAtlas Z N = SimplicialAtlasRegime.subTetrahedralK2K3 ↔
        Z + N = 2 ∨ Z + N = 3) ∧
      (classifySimplicialAtlas Z N = SimplicialAtlasRegime.singleTetrahedronK4 ↔
        Z + N = 4) ∧
      (classifySimplicialAtlas Z N = SimplicialAtlasRegime.multiSimplexComplex ↔
        5 ≤ Z + N) := by
  have h_comm : classifySimplicialAtlas Z N = classifySimplicialAtlas N Z := by
    unfold classifySimplicialAtlas
    rw [Nat.add_comm Z N]
  refine ⟨h_comm, ?_⟩
  have hT := twentyFourSimplicialTets_trichotomy (Z + N) hA
  unfold classifySimplicialAtlas
  dsimp only []
  by_cases hz : twentyFourSimplicialTets (Z + N) = 0
  · have h23 : Z + N = 2 ∨ Z + N = 3 := hT.1.mp hz
    rw [if_pos hz]
    simp only [reduceCtorEq, false_iff, true_iff]
    exact ⟨h23, by omega, by omega⟩
  · rw [if_neg hz]
    by_cases h24 : twentyFourSimplicialTets (Z + N) = 24
    · have h4 : Z + N = 4 := hT.2.1.mp h24
      rw [if_pos h24]
      simp only [reduceCtorEq, false_iff, true_iff]
      exact ⟨by omega, h4, by omega⟩
    · have h5 : 5 ≤ Z + N := by
        rcases lt_or_ge (Z + N) 5 with hlt | hge
        · have h234 : (Z + N = 2 ∨ Z + N = 3) ∨ Z + N = 4 := by omega
          rcases h234 with h23 | h4
          · exfalso; exact hz (hT.1.mpr h23)
          · exfalso; exact h24 (hT.2.1.mpr h4)
        · exact hge
      rw [if_neg h24]
      simp only [reduceCtorEq, false_iff, true_iff]
      exact ⟨by omega, by omega, h5⟩

/-- Exact refinement compatibility between `classifySimplicialAtlas` and the four-row Jucys–Murphy
topological phase classifier `classifyNuclearPhase`: `subTetrahedralK2K3` coincides with
`openFewBodyK2K3`, `singleTetrahedronK4` sits inside `ikedaAlphaPolyhedra`, and
`multiSimplexComplex` splits cleanly at `balancedFourRowContentTwo (Z + N) ≤ 0` (`5 ≤ A ≤ 16`)
versus `0 < balancedFourRowContentTwo (Z + N)` (`17 ≤ A`, `bulkFccHoneycomb`). -/
theorem classifySimplicialAtlas_refines_jm4_phase (Z N : ℕ) (hA : 2 ≤ Z + N) :
    (classifySimplicialAtlas Z N = SimplicialAtlasRegime.subTetrahedralK2K3 ↔
        classifyNuclearPhase Z N = NuclearTopologicalPhase.openFewBodyK2K3) ∧
      (classifySimplicialAtlas Z N = SimplicialAtlasRegime.singleTetrahedronK4 →
        classifyNuclearPhase Z N = NuclearTopologicalPhase.ikedaAlphaPolyhedra) ∧
      ((classifySimplicialAtlas Z N = SimplicialAtlasRegime.multiSimplexComplex ∧
          balancedFourRowContentTwo (Z + N) ≤ 0) ↔
        (5 ≤ Z + N ∧ Z + N ≤ 16)) ∧
      ((classifySimplicialAtlas Z N = SimplicialAtlasRegime.multiSimplexComplex ∧
          0 < balancedFourRowContentTwo (Z + N)) ↔
        classifyNuclearPhase Z N = NuclearTopologicalPhase.bulkFccHoneycomb) := by
  have hS := classifySimplicialAtlas_trichotomy Z N hA
  have hP := classifyNuclearPhase_trichotomy_and_boundaries Z N hA
  have hC := balancedFourRowContentTwo_pos_iff_seventeen_le (Z + N)
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [hS.2.1, hP.1]
  · intro h4
    have hA4 : Z + N = 4 := hS.2.2.1.mp h4
    exact hP.2.1.mpr (by omega)
  · rw [hS.2.2.2, hC.2.1]
  · rw [hS.2.2.2, hC.1, hP.2.2]
    omega

/-! ## §2. Unified Piecewise Binding Operator, Cross-Boundary `Q_α` Continuity, and `⁸Be / ⁵He` Signs -/

/-- Unified piecewise binding operator across all `A = Z + N ≥ 2`, dispatching strictly via
`classifySimplicialAtlas Z N` with zero hand-picked cutoff constants. -/
def unifiedAtlasBinding {R : Type*}
    (B_sub B_k4 B_multi : ℕ → ℕ → R) (Z N : ℕ) : R :=
  match classifySimplicialAtlas Z N with
  | SimplicialAtlasRegime.subTetrahedralK2K3 => B_sub Z N
  | SimplicialAtlasRegime.singleTetrahedronK4 => B_k4 Z N
  | SimplicialAtlasRegime.multiSimplexComplex => B_multi Z N

/-- Unified self-consistent four-nucleon `α`-decay release `B(Z - 2, N - 2) + B(2, 2) - B(Z, N)`
internal to a single unified binding map `B : ℕ → ℕ → R`. -/
def unifiedQAlpha {R : Type*} [CommRing R] (B : ℕ → ℕ → R) (Z N : ℕ) : R :=
  B (Z - 2) (N - 2) + B 2 2 - B Z N

/-- **Cross-Boundary Light-Cluster `Q_α` Well-Typedness & Dispatch (`unifiedQAlpha_light_boundary_dispatch`):**
For every `(Z, N)` with `2 ≤ Z`, `2 ≤ N`, and `6 ≤ Z + N`:
1. Daughter mass number satisfies `2 ≤ (Z - 2) + (N - 2)` and `((Z - 2) + (N - 2)) + 4 = Z + N`;
2. Across `A ∈ {6, 7}` (`A - 4 ∈ {2, 3}`), `unifiedQAlpha` couples the `multiSimplexComplex` parent
   to `B_k4 2 2` and the `subTetrahedralK2K3` daughter `B_sub (Z - 2) (N - 2)`;
3. At `(Z, N) = (4, 4)` (`⁸Be → ⁴He + ⁴He`), `unifiedQAlpha` evaluates `2 * B_k4 2 2 - B_multi 4 4`;
4. Across all `9 ≤ Z + N` (`5 ≤ A - 4`), both parent and daughter evaluate inside
   `multiSimplexComplex`, recovering `B_multi (Z - 2) (N - 2) + B_k4 2 2 - B_multi Z N`. -/
theorem unifiedQAlpha_light_boundary_dispatch
    {R : Type*} [CommRing R]
    (B_sub B_k4 B_multi : ℕ → ℕ → R)
    (Z N : ℕ) (hZ : 2 ≤ Z) (hN : 2 ≤ N) (hA : 6 ≤ Z + N) :
    (2 ≤ (Z - 2) + (N - 2) ∧ ((Z - 2) + (N - 2)) + 4 = Z + N) ∧
      (Z + N = 6 ∨ Z + N = 7 →
        unifiedQAlpha (unifiedAtlasBinding B_sub B_k4 B_multi) Z N =
          B_sub (Z - 2) (N - 2) + B_k4 2 2 - B_multi Z N) ∧
      (Z = 4 ∧ N = 4 →
        unifiedQAlpha (unifiedAtlasBinding B_sub B_k4 B_multi) 4 4 =
          2 * B_k4 2 2 - B_multi 4 4) ∧
      (9 ≤ Z + N →
        unifiedQAlpha (unifiedAtlasBinding B_sub B_k4 B_multi) Z N =
          B_multi (Z - 2) (N - 2) + B_k4 2 2 - B_multi Z N) := by
  have hd_ge2 : 2 ≤ (Z - 2) + (N - 2) := by omega
  have hd_sum : ((Z - 2) + (N - 2)) + 4 = Z + N := by omega
  have h_par_multi : classifySimplicialAtlas Z N = SimplicialAtlasRegime.multiSimplexComplex :=
    (classifySimplicialAtlas_trichotomy Z N (by omega)).2.2.2.mpr (by omega)
  have h_he4_k4 : classifySimplicialAtlas 2 2 = SimplicialAtlasRegime.singleTetrahedronK4 := rfl
  refine ⟨⟨hd_ge2, hd_sum⟩, ?_, ?_, ?_⟩
  · intro h67
    have hd23 : (Z - 2) + (N - 2) = 2 ∨ (Z - 2) + (N - 2) = 3 := by omega
    have h_dau_sub :
        classifySimplicialAtlas (Z - 2) (N - 2) = SimplicialAtlasRegime.subTetrahedralK2K3 :=
      (classifySimplicialAtlas_trichotomy (Z - 2) (N - 2) hd_ge2).2.1.mpr hd23
    unfold unifiedQAlpha unifiedAtlasBinding
    rw [h_dau_sub, h_he4_k4, h_par_multi]
  · intro _
    have h_be8_multi : classifySimplicialAtlas 4 4 = SimplicialAtlasRegime.multiSimplexComplex := rfl
    unfold unifiedQAlpha unifiedAtlasBinding
    change
      (match classifySimplicialAtlas 2 2 with
        | SimplicialAtlasRegime.subTetrahedralK2K3 => B_sub 2 2
        | SimplicialAtlasRegime.singleTetrahedronK4 => B_k4 2 2
        | SimplicialAtlasRegime.multiSimplexComplex => B_multi 2 2) +
      (match classifySimplicialAtlas 2 2 with
        | SimplicialAtlasRegime.subTetrahedralK2K3 => B_sub 2 2
        | SimplicialAtlasRegime.singleTetrahedronK4 => B_k4 2 2
        | SimplicialAtlasRegime.multiSimplexComplex => B_multi 2 2) -
      (match classifySimplicialAtlas 4 4 with
        | SimplicialAtlasRegime.subTetrahedralK2K3 => B_sub 4 4
        | SimplicialAtlasRegime.singleTetrahedronK4 => B_k4 4 4
        | SimplicialAtlasRegime.multiSimplexComplex => B_multi 4 4) =
      2 * B_k4 2 2 - B_multi 4 4
    rw [h_he4_k4, h_be8_multi]
    ring
  · intro h9
    have hd5 : 5 ≤ (Z - 2) + (N - 2) := by omega
    have h_dau_multi :
        classifySimplicialAtlas (Z - 2) (N - 2) = SimplicialAtlasRegime.multiSimplexComplex :=
      (classifySimplicialAtlas_trichotomy (Z - 2) (N - 2) hd_ge2).2.2.2.mpr hd5
    unfold unifiedQAlpha unifiedAtlasBinding
    rw [h_dau_multi, h_he4_k4, h_par_multi]

/-- **`⁸Be → ⁴He + ⁴He` Unbound Resonance Sign, `⁴He` Boundness, and `A = 5` (`⁵He / ⁵Li`)
Single-Nucleon Drip-Line Instability (`be8_alpha_resonance_and_a5_drip_instability`):**
Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, whenever `0 < B_he4`, `0 < V_coul`,
`V_coul < 2 * B_he4`, and the zero-hinge touching-`2α` dumb-bell satisfies
`B_be8 = 2 * B_he4 - V_coul`:
1. `0 < B_he4` (`⁴He` bound) and `0 < B_be8` (`⁸Be` bound against `8`-nucleon breakup);
2. `2 * B_he4 - B_be8 = V_coul` and `0 < 2 * B_he4 - B_be8` (`⁸Be` exothermic `Q_α > 0` resonance);
3. Adding one `0p`-shell nucleon with attraction `ΔB_val` and Pauli promotion cost `ΔE_pauli` yields
   negative separation energy `(B_he4 + ΔB_val - ΔE_pauli) - B_he4 < 0` iff `ΔB_val < ΔE_pauli`. -/
theorem be8_alpha_resonance_and_a5_drip_instability
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (B_he4 V_coul B_be8 ΔB_val ΔE_pauli : R)
    (h_he4 : 0 < B_he4)
    (h_vc : 0 < V_coul)
    (h_vc_lt : V_coul < 2 * B_he4)
    (h_be8 : B_be8 = 2 * B_he4 - V_coul) :
    0 < B_he4 ∧
      0 < B_be8 ∧
      (2 * B_he4 - B_be8 = V_coul) ∧
      (0 < 2 * B_he4 - B_be8) ∧
      (((B_he4 + ΔB_val - ΔE_pauli) - B_he4 < 0) ↔ ΔB_val < ΔE_pauli) := by
  have h_be8_pos : 0 < B_be8 := by linarith
  have h_qa_eq : 2 * B_he4 - B_be8 = V_coul := by
    rw [h_be8]
    ring
  have h_qa_pos : 0 < 2 * B_he4 - B_be8 := by
    rw [h_qa_eq]
    exact h_vc
  have h_a5 : ((B_he4 + ΔB_val - ΔE_pauli) - B_he4 < 0) ↔ ΔB_val < ΔE_pauli := by
    have hid : (B_he4 + ΔB_val - ΔE_pauli) - B_he4 = ΔB_val - ΔE_pauli := by ring
    rw [hid]
    constructor <;> intro h <;> linarith
  exact ⟨h_he4, h_be8_pos, h_qa_eq, h_qa_pos, h_a5⟩

/-! ## §3. Isobaric `Q_{β⁻}` Regime Conservation Across All `A ≥ 3` (`³H → ³He` Restored) -/

/-- Unified neutral-atom `β⁻` decay release `Q_n + (B(Z + 1, N - 1) - B(Z, N)) + (B_e(Z + 1) - B_e(Z))`
evaluated on a unified nuclear binding map `B : ℕ → ℕ → R` and atomic electron binding `B_e : ℕ → R`. -/
def unifiedQBetaMinus {R : Type*} [CommRing R]
    (Q_n : R) (B : ℕ → ℕ → R) (B_e : ℕ → R) (Z N : ℕ) : R :=
  Q_n + (B (Z + 1) (N - 1) - B Z N) + (B_e (Z + 1) - B_e Z)

/-- **Isobaric `Q_{β⁻}` Regime Conservation Across All `A ≥ 3` & `³H → ³He` Mirror Restoration
(`isobaric_qbeta_regime_conservation_and_triton_restoration`):**
For every `(Z, N)` with `1 ≤ Z`, `1 ≤ N`, and `3 ≤ Z + N`:
1. Mass number `(Z + 1) + (N - 1) = Z + N` is conserved, keeping parent and daughter inside the
   exact same `SimplicialAtlasRegime` and `NuclearTopologicalPhase` (`0` cross-regime `β⁻` jumps);
2. Restoring `³He(2, 1)` inside the `A ≥ 2` atlas evaluates `³H(1, 2) → ³He(2, 1)` entirely within
   `subTetrahedralK2K3` as `Q_n - ΔE_C_3He + (B_e 2 - B_e 1) > 0` whenever
   `ΔE_C_3He < Q_n + (B_e 2 - B_e 1)`;
3. Two consecutive isobaric `β⁻` steps `(Z, N) → (Z + 1, N - 1) → (Z + 2, N - 2)` (`2 ≤ N`)
   telescope identically to `2 * Q_n + (B(Z + 2, N - 2) - B(Z, N)) + (B_e(Z + 2) - B_e(Z))`. -/
theorem isobaric_qbeta_regime_conservation_and_triton_restoration
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (Q_n B_3H ΔE_C_3He : R)
    (B_sub B_k4 B_multi : ℕ → ℕ → R)
    (B_e : ℕ → R)
    (Z N : ℕ) (hZ : 1 ≤ Z) (hN : 1 ≤ N) (hA : 3 ≤ Z + N)
    (h_3h : B_sub 1 2 = B_3H)
    (h_3he : B_sub 2 1 = B_3H - ΔE_C_3He)
    (h_exo : ΔE_C_3He < Q_n + (B_e 2 - B_e 1)) :
    ((Z + 1) + (N - 1) = Z + N) ∧
      (classifySimplicialAtlas (Z + 1) (N - 1) = classifySimplicialAtlas Z N) ∧
      (classifyNuclearPhase (Z + 1) (N - 1) = classifyNuclearPhase Z N) ∧
      (unifiedQBetaMinus Q_n (unifiedAtlasBinding B_sub B_k4 B_multi) B_e 1 2 =
        Q_n - ΔE_C_3He + (B_e 2 - B_e 1)) ∧
      (0 < unifiedQBetaMinus Q_n (unifiedAtlasBinding B_sub B_k4 B_multi) B_e 1 2) ∧
      (2 ≤ N →
        unifiedQBetaMinus Q_n (unifiedAtlasBinding B_sub B_k4 B_multi) B_e Z N +
            unifiedQBetaMinus Q_n (unifiedAtlasBinding B_sub B_k4 B_multi) B_e (Z + 1) (N - 1) =
          2 * Q_n +
            (unifiedAtlasBinding B_sub B_k4 B_multi (Z + 2) (N - 2) -
              unifiedAtlasBinding B_sub B_k4 B_multi Z N) +
            (B_e (Z + 2) - B_e Z)) := by
  have _ := hZ
  have _ := hA
  have h_mass : (Z + 1) + (N - 1) = Z + N := by omega
  have h_atlas : classifySimplicialAtlas (Z + 1) (N - 1) = classifySimplicialAtlas Z N := by
    unfold classifySimplicialAtlas
    rw [h_mass]
  have h_phase : classifyNuclearPhase (Z + 1) (N - 1) = classifyNuclearPhase Z N := by
    unfold classifyNuclearPhase
    rw [h_mass]
  have h_12_sub : classifySimplicialAtlas 1 2 = SimplicialAtlasRegime.subTetrahedralK2K3 := rfl
  have h_21_sub : classifySimplicialAtlas 2 1 = SimplicialAtlasRegime.subTetrahedralK2K3 := rfl
  have h_trit_eq :
      unifiedQBetaMinus Q_n (unifiedAtlasBinding B_sub B_k4 B_multi) B_e 1 2 =
        Q_n - ΔE_C_3He + (B_e 2 - B_e 1) := by
    unfold unifiedQBetaMinus unifiedAtlasBinding
    change
      Q_n +
        ((match classifySimplicialAtlas 2 1 with
          | SimplicialAtlasRegime.subTetrahedralK2K3 => B_sub 2 1
          | SimplicialAtlasRegime.singleTetrahedronK4 => B_k4 2 1
          | SimplicialAtlasRegime.multiSimplexComplex => B_multi 2 1) -
        (match classifySimplicialAtlas 1 2 with
          | SimplicialAtlasRegime.subTetrahedralK2K3 => B_sub 1 2
          | SimplicialAtlasRegime.singleTetrahedronK4 => B_k4 1 2
          | SimplicialAtlasRegime.multiSimplexComplex => B_multi 1 2)) +
        (B_e 2 - B_e 1) =
      Q_n - ΔE_C_3He + (B_e 2 - B_e 1)
    rw [h_21_sub, h_12_sub, h_3he, h_3h]
    ring
  have h_trit_pos :
      0 < unifiedQBetaMinus Q_n (unifiedAtlasBinding B_sub B_k4 B_multi) B_e 1 2 := by
    rw [h_trit_eq]
    linarith
  have h_tele :
      2 ≤ N →
        unifiedQBetaMinus Q_n (unifiedAtlasBinding B_sub B_k4 B_multi) B_e Z N +
            unifiedQBetaMinus Q_n (unifiedAtlasBinding B_sub B_k4 B_multi) B_e (Z + 1) (N - 1) =
          2 * Q_n +
            (unifiedAtlasBinding B_sub B_k4 B_multi (Z + 2) (N - 2) -
              unifiedAtlasBinding B_sub B_k4 B_multi Z N) +
            (B_e (Z + 2) - B_e Z) := by
    intro hN2
    unfold unifiedQBetaMinus
    have hZ2 : Z + 1 + 1 = Z + 2 := by omega
    have hN_sub : N - 1 - 1 = N - 2 := by omega
    rw [hZ2, hN_sub]
    ring
  exact ⟨h_mass, h_atlas, h_phase, h_trit_eq, h_trit_pos, h_tele⟩

/-! ## §4. Explicit `[Conditional]` Hypothesis Class & Master Stage-`T2` Package Theorem -/

/-- Explicit `[Conditional]` hypothesis carrier (`0` global instances) packaging the physical
scale identifications evaluated across all `2,548` measured `A ≥ 2` AME2020 nuclides in
`computations/nuclear/unified_2548_nuclide_topological_atlas_weld_probe.py`
(`conj:unified-2548-nuclide-topological-atlas-weld`): the coupled `³S₁–³D₁` Reeb deuteron and
open-`K_3` Watson–`Λ_FCC` `³He` Coulomb split (`ΔE_C(³He) < Q_n + ΔB_e(1)`), the `(0s)^4` `K_4`
`⁴He` binding `B_he4 > 0`, the zero-hinge touching-`2α` `⁸Be` Coulomb repulsion
`0 < V_coul < 2 B_he4`, and the `0s → 0p` Pauli promotion excess `ΔB_val < ΔE_pauli` at `A = 5`. -/
class UnifiedTopologicalAtlasWeldClass
    (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  /-- Single-tetrahedron `K_4` `⁴He` binding energy `B(⁴He) > 0`. -/
  bHe4 : R
  /-- Touching-`2α` inter-cluster Coulomb repulsion `V_coul(2α) > 0` on `⁸Be`. -/
  vCoul2Alpha : R
  /-- Valence attraction `ΔB_val` vs `0s → 0p` Pauli promotion cost `ΔE_pauli` at `A = 5`. -/
  deltaBVal5 : R
  deltaEPauli5 : R
  /-- Free-neutron Cottingham release `Q_n`, Watson–`Λ_FCC` `³He` Coulomb shift `ΔE_C(³He)`,
  and neutral-atom `Z = 1 → 2` Thomas–Fermi–Scott electron rearrangement `ΔB_e(1)`. -/
  qNeutron : R
  deltaEC3He : R
  deltaBElec1 : R
  h_he4_pos : 0 < bHe4
  h_vcoul_pos : 0 < vCoul2Alpha
  h_vcoul_lt_2he4 : vCoul2Alpha < 2 * bHe4
  h_pauli_exceeds_val : deltaBVal5 < deltaEPauli5
  h_triton_exo : deltaEC3He < qNeutron + deltaBElec1

/-- Constructive `ℤ` consistency witness (`def`, NOT a global `instance`) certifying non-vacuity of
`UnifiedTopologicalAtlasWeldClass`. -/
def trivialModelUnifiedTopologicalAtlasWeld :
    UnifiedTopologicalAtlasWeldClass ℤ where
  bHe4 := 27
  vCoul2Alpha := 1
  deltaBVal5 := 3
  deltaEPauli5 := 4
  qNeutron := 782
  deltaEC3He := 758
  deltaBElec1 := 1
  h_he4_pos := by decide
  h_vcoul_pos := by decide
  h_vcoul_lt_2he4 := by decide
  h_pauli_exceeds_val := by decide
  h_triton_exo := by decide

/-- **Master Stage-`T2` Package Theorem (`thm:unified-2548-nuclide-topological-atlas-weld`):**
Bundles the exhaustive three-regime simplicial interior-cell partition of `A ≥ 2`
(`A ∈ {2, 3}` sub-tetrahedral `0` interior 3-cells, `A = 4` single-tetrahedron `K_4` with `1`
interior 3-cell and `0` shared faces plus unique `(2, 2)` `(0s)^4` Pauli closure, and `5 ≤ A`
multi-simplex complex refining into `5 ≤ A ≤ 16` and `17 ≤ A`), cross-boundary `Q_α` dispatch
across `A ∈ {6, 7, 8} → A - 4 ∈ {2, 3, 4}` and `9 ≤ A`, `⁸Be → 2 ⁴He` resonance sign `Q_α > 0`
and `A = 5` single-nucleon drip-line instability, and isobaric `Q_{β⁻}` regime conservation across
all `A ≥ 3` restoring `³H → ³He` inside the unified `A = 2..270` nuclear atlas. -/
theorem unified_topological_atlas_weld_package
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (B_sub B_k4 B_multi : ℕ → ℕ → R) (B_e : ℕ → R)
    (Z_a N_a : ℕ) (hZa : 2 ≤ Z_a) (hNa : 2 ≤ N_a) (hAa : 6 ≤ Z_a + N_a)
    (B_he4 V_coul B_be8 ΔB_val ΔE_pauli : R)
    (h_he4 : 0 < B_he4) (h_vc : 0 < V_coul) (h_vc_lt : V_coul < 2 * B_he4)
    (h_be8 : B_be8 = 2 * B_he4 - V_coul)
    (Q_n B_3H ΔE_C_3He : R)
    (Z_b N_b : ℕ) (hZb : 1 ≤ Z_b) (hNb : 1 ≤ N_b) (hAb : 3 ≤ Z_b + N_b)
    (h_3h : B_sub 1 2 = B_3H) (h_3he : B_sub 2 1 = B_3H - ΔE_C_3He)
    (h_exo : ΔE_C_3He < Q_n + (B_e 2 - B_e 1)) :
    (∀ (Z N : ℕ), 2 ≤ Z + N →
      (classifySimplicialAtlas Z N = SimplicialAtlasRegime.subTetrahedralK2K3 ↔
          Z + N = 2 ∨ Z + N = 3) ∧
        (classifySimplicialAtlas Z N = SimplicialAtlasRegime.singleTetrahedronK4 ↔
          Z + N = 4) ∧
        (classifySimplicialAtlas Z N = SimplicialAtlasRegime.multiSimplexComplex ↔
          5 ≤ Z + N) ∧
        singleK4SharedFacePairs 4 = 0 ∧
        (Z + N = 4 → ((Z ≤ 2 ∧ N ≤ 2) ↔ (Z = 2 ∧ N = 2)))) ∧
    ((2 ≤ (Z_a - 2) + (N_a - 2) ∧ ((Z_a - 2) + (N_a - 2)) + 4 = Z_a + N_a) ∧
      (Z_a + N_a = 6 ∨ Z_a + N_a = 7 →
        unifiedQAlpha (unifiedAtlasBinding B_sub B_k4 B_multi) Z_a N_a =
          B_sub (Z_a - 2) (N_a - 2) + B_k4 2 2 - B_multi Z_a N_a) ∧
      (unifiedQAlpha (unifiedAtlasBinding B_sub B_k4 B_multi) 4 4 =
        2 * B_k4 2 2 - B_multi 4 4) ∧
      (9 ≤ Z_a + N_a →
        unifiedQAlpha (unifiedAtlasBinding B_sub B_k4 B_multi) Z_a N_a =
          B_multi (Z_a - 2) (N_a - 2) + B_k4 2 2 - B_multi Z_a N_a)) ∧
    (0 < B_he4 ∧ 0 < B_be8 ∧ (2 * B_he4 - B_be8 = V_coul) ∧ (0 < 2 * B_he4 - B_be8) ∧
      (((B_he4 + ΔB_val - ΔE_pauli) - B_he4 < 0) ↔ ΔB_val < ΔE_pauli)) ∧
    (((Z_b + 1) + (N_b - 1) = Z_b + N_b) ∧
      (classifySimplicialAtlas (Z_b + 1) (N_b - 1) = classifySimplicialAtlas Z_b N_b) ∧
      (classifyNuclearPhase (Z_b + 1) (N_b - 1) = classifyNuclearPhase Z_b N_b) ∧
      (unifiedQBetaMinus Q_n (unifiedAtlasBinding B_sub B_k4 B_multi) B_e 1 2 =
        Q_n - ΔE_C_3He + (B_e 2 - B_e 1)) ∧
      (0 < unifiedQBetaMinus Q_n (unifiedAtlasBinding B_sub B_k4 B_multi) B_e 1 2)) := by
  have h_qa := unifiedQAlpha_light_boundary_dispatch B_sub B_k4 B_multi Z_a N_a hZa hNa hAa
  have h_qa_44 :=
    (unifiedQAlpha_light_boundary_dispatch B_sub B_k4 B_multi 4 4 (by decide) (by decide) (by decide)).2.2.1
      ⟨rfl, rfl⟩
  have h_res := be8_alpha_resonance_and_a5_drip_instability B_he4 V_coul B_be8 ΔB_val ΔE_pauli
    h_he4 h_vc h_vc_lt h_be8
  have h_qb := isobaric_qbeta_regime_conservation_and_triton_restoration
    Q_n B_3H ΔE_C_3He B_sub B_k4 B_multi B_e Z_b N_b hZb hNb hAb h_3h h_3he h_exo
  refine ⟨?_, ⟨h_qa.1, h_qa.2.1, h_qa_44, h_qa.2.2.2⟩, h_res,
    ⟨h_qb.1, h_qb.2.1, h_qb.2.2.1, h_qb.2.2.2.1, h_qb.2.2.2.2.1⟩⟩
  intro Z N hA
  have hS := classifySimplicialAtlas_trichotomy Z N hA
  exact ⟨hS.2.1, hS.2.2.1, hS.2.2.2, rfl, pauliSingleK4Quartet_unique Z N⟩

end QOU.Nuclear.UnifiedTopologicalAtlasWeld
