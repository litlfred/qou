import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# Defined Bott Mod-8 / Mod-4 Parity Predicates on `d = 1..9`, Dimension-Formula Evaluations, & Odd/Even Power Sums `w^k + (-w)^k`

General QOU Tower Pillar T5: Pure Stage-`T2` (`[CommRing R]`, `[LinearOrder R]
[IsStrictOrderedRing R]`, and `ℕ`) arithmetic formalization of the defined modular parity
predicates (`hasWeylSpinor`, `hasRealMajoranaStructure`, `hasMassiveMajorana`,
`isSymplecticMajoranaOnly`, `hasMajoranaWeyl`, `hasComplexChiralWeyl`,
`hasPureGravitationalAnomaly`), the defined dimension formulas (`cliffordDim`, `diracComplexDim`,
`weylComplexDim`, `minimalIrrepRealDim`, `anomalyFormDegree`, `anomalyPolygonVertices`), and the
opposite-sign power-sum identity `w^(2m+1) + (-w)^(2m+1) = 0` vs `0 < w^(2m+2) + (-w)^(2m+2)`.

**Scope note:** In this file, `hasWeylSpinor`, `hasPureGravitationalAnomaly`, and the Bott mod-8
classes are **defined directly as parity/modular conditions on `d`**. Identification of these
arithmetic predicates with Lorentzian Clifford modules, Atiyah–Bott–Shapiro classification, and
Alvarez-Gaumé–Witten continuum gravitational anomalies is external (recorded in
`ContinuumIndexAnomalyPremise`). The `d = 3` results are the solutions within `1 ≤ d ≤ 9` (or
`1 ≤ d ≤ 8`) of adjoining those defined modular parity conditions.

## Literature (External Context for the Defined Predicates)
- R. Bott, *The stable homotopy of the classical groups*, Ann. of Math. **70**, 313–337 (1959).
- M. F. Atiyah, R. Bott, and A. Shapiro, *Clifford modules*, Topology **3** (Suppl. 1),
  3–38 (1964).
- L. Alvarez-Gaumé and E. Witten, *Gravitational anomalies*, Nucl. Phys. B **234**,
  269–330 (1984).
- J. Polchinski, *String Theory, Vol. II* (Appendix B: Spinors and SUSY in Various
  Dimensions), Cambridge Univ. Press (1998).
- J. Figueroa-O'Farrill, *Majorana Spinors*, Univ. of Edinburgh Lecture Notes (2006).
- M. Stone, *Gamma matrices, Majorana fermions, and discrete symmetries in Minkowski and
  Euclidean signature*, J. Phys. A **55**, 205401 (2022), arXiv:2009.00518.
-/

namespace QOU.Foundations.GeneralTowerCliffordBottSpinor

section BottMod8SpinorClassification

/-- Spacetime dimension `D = d + 1` for spatial dimension `d` in signature `(1, d)`. -/
def spacetimeDim (d : ℕ) : ℕ :=
  d + 1

/-- Real dimension of the Lorentzian Clifford algebra `Cl(1, d)`: `2^(d + 1)`. -/
def cliffordDim (d : ℕ) : ℕ :=
  2 ^ (d + 1)

/-- Complex dimension of the Dirac spinor representation in spacetime dimension `D = d + 1`:
`2^(D / 2)`. -/
def diracComplexDim (d : ℕ) : ℕ :=
  2 ^ ((d + 1) / 2)

/-- Complex dimension of a single chiral Weyl spinor in even spacetime `D = d + 1`:
`2^((d + 1) / 2 - 1)`. -/
def weylComplexDim (d : ℕ) : ℕ :=
  2 ^ ((d + 1) / 2 - 1)

/-- Real dimension of a single Weyl spinor (`2 * weylComplexDim d` for complex/pseudoreal,
halved to `weylComplexDim d` when Majorana–Weyl exists at `D % 8 = 2`). -/
def minimalIrrepRealDim (d : ℕ) : ℕ :=
  let D := d + 1
  if D % 8 = 2 then
    2 ^ (D / 2 - 1)
  else if D % 8 = 3 ∨ D % 8 = 1 then
    2 ^ (D / 2)
  else if D % 8 = 4 ∨ D % 8 = 0 then
    2 ^ (D / 2)
  else if D % 8 = 6 then
    2 ^ (D / 2)
  else
    2 * 2 ^ (D / 2)

/-- Existence predicate for chiral Weyl spinors: `Even (d + 1)`. -/
def hasWeylSpinor (d : ℕ) : Prop :=
  Even (d + 1)

/-- Bott mod-8 existence predicate for a real (Majorana or pseudo-Majorana) spinor structure
in Lorentzian `(1, d)` signature: `(d + 1) % 8 ∈ {0, 1, 2, 3, 4}`. -/
def hasRealMajoranaStructure (d : ℕ) : Prop :=
  let m := (d + 1) % 8
  m = 0 ∨ m = 1 ∨ m = 2 ∨ m = 3 ∨ m = 4

/-- Bott mod-8 predicate for standard massive Majorana spinors (`m ψ^T C ψ ≠ 0`, `C`
antisymmetric): `(d + 1) % 8 ∈ {2, 3, 4}`. -/
def hasMassiveMajorana (d : ℕ) : Prop :=
  let m := (d + 1) % 8
  m = 2 ∨ m = 3 ∨ m = 4

/-- Bott mod-8 predicate for pseudoreal / symplectic-Majorana-only spinors:
`(d + 1) % 8 ∈ {5, 6, 7}`. -/
def isSymplecticMajoranaOnly (d : ℕ) : Prop :=
  let m := (d + 1) % 8
  m = 5 ∨ m = 6 ∨ m = 7

/-- Bott mod-8 existence predicate for Majorana–Weyl spinors in `(1, d)`:
`(d + 1) % 8 = 2`. -/
def hasMajoranaWeyl (d : ℕ) : Prop :=
  (d + 1) % 8 = 2

/-- Bott mod-8 predicate for genuinely complex chiral Weyl spinors (`S_+^* ≅ S_-`,
`S_+ ≠ S_+^*`): `(d + 1) % 8 = 0 ∨ (d + 1) % 8 = 4`. -/
def hasComplexChiralWeyl (d : ℕ) : Prop :=
  (d + 1) % 8 = 0 ∨ (d + 1) % 8 = 4

/-- **Weyl Chirality Parity Lock (`Even D ↔ Odd d`):**
Chiral Weyl spinors exist in `(1, d)` spacetime IF AND ONLY IF spatial dimension `d` is odd. -/
theorem weyl_spinor_exists_iff_odd_spatial_dim (d : ℕ) :
    hasWeylSpinor d ↔ Odd d := by
  unfold hasWeylSpinor
  constructor
  · rintro ⟨k, hk⟩
    cases k with
    | zero => omega
    | succ m => exact ⟨m, by omega⟩
  · rintro ⟨m, hm⟩
    exact ⟨m + 1, by omega⟩

/-- **Bott Mod-8 Exhaustive Partition of Lorentzian Spinor Reality:**
Every spatial dimension `d : ℕ` falls into EXACTLY ONE of:
(a) real Majorana structure (`D % 8 ∈ {0, 1, 2, 3, 4}`), or
(b) symplectic-Majorana-only (`D % 8 ∈ {5, 6, 7}`). -/
theorem bott_mod8_majorana_vs_symplectic_partition (d : ℕ) :
    (hasRealMajoranaStructure d ∨ isSymplecticMajoranaOnly d)
      ∧ ¬ (hasRealMajoranaStructure d ∧ isSymplecticMajoranaOnly d) := by
  unfold hasRealMajoranaStructure isSymplecticMajoranaOnly
  omega

/-- **Bott Mod-8 Periodicity of Complex-Chiral, Majorana–Weyl, and Massive-Majorana Classes:**
Shifting spatial dimension by `8` preserves every Bott spinor reality class identically. -/
theorem bott_periodicity_mod8_invariance (d : ℕ) :
    (hasRealMajoranaStructure (d + 8) ↔ hasRealMajoranaStructure d)
      ∧ (hasMassiveMajorana (d + 8) ↔ hasMassiveMajorana d)
      ∧ (hasMajoranaWeyl (d + 8) ↔ hasMajoranaWeyl d)
      ∧ (hasComplexChiralWeyl (d + 8) ↔ hasComplexChiralWeyl d) := by
  unfold hasRealMajoranaStructure hasMassiveMajorana hasMajoranaWeyl hasComplexChiralWeyl
  refine ⟨?_, ?_, ?_, ?_⟩ <;> omega

/-- **Exact Dirac Spinor Complex Dimension Census Across `d = 1..9` (`D = 2..10`):**
`(2, 2, 4, 4, 8, 8, 16, 16, 32)` and Weyl complex dimensions `(1, 2, 4, 8, 16)` at odd `d`. -/
theorem tower_d1_to_d9_dirac_and_weyl_dimensions :
    (diracComplexDim 1 = 2 ∧ diracComplexDim 2 = 2 ∧ diracComplexDim 3 = 4
      ∧ diracComplexDim 4 = 4 ∧ diracComplexDim 5 = 8 ∧ diracComplexDim 6 = 8
      ∧ diracComplexDim 7 = 16 ∧ diracComplexDim 8 = 16 ∧ diracComplexDim 9 = 32)
    ∧ (weylComplexDim 1 = 1 ∧ weylComplexDim 3 = 2 ∧ weylComplexDim 5 = 4
      ∧ weylComplexDim 7 = 8 ∧ weylComplexDim 9 = 16) := by
  unfold diracComplexDim weylComplexDim
  decide

/-- **Majorana–Weyl Selection Across `d = 1..9` (`d = 1` and `d = 9` ONLY):**
Across spatial dimensions `1 ≤ d ≤ 9`, Majorana–Weyl spinors exist IF AND ONLY IF
`d = 1` (`1+1D` worldsheet) or `d = 9` (`9+1D` superstring). -/
theorem majorana_weyl_in_d1_to_d9_iff_d1_or_d9 (d : ℕ) (h1 : 1 ≤ d) (h9 : d ≤ 9) :
    hasMajoranaWeyl d ↔ (d = 1 ∨ d = 9) := by
  unfold hasMajoranaWeyl
  omega

/-- **Symplectic-Majorana-Only Window Across `d = 1..9` (`d = 4, 5, 6` ONLY):**
Across `1 ≤ d ≤ 9`, real Majorana spinors are obstructed IF AND ONLY IF `d ∈ {4, 5, 6}`
(`D ∈ {5, 6, 7}`). -/
theorem symplectic_only_in_d1_to_d9_iff_d4_d5_d6 (d : ℕ) (h1 : 1 ≤ d) (h9 : d ≤ 9) :
    isSymplecticMajoranaOnly d ↔ (d = 4 ∨ d = 5 ∨ d = 6) := by
  unfold isSymplecticMajoranaOnly
  omega

/-- **`d = 3` (`D = 4`) Uniqueness for Complex-Chiral Weyl + Massive Majorana in `d ∈ [1, 8]`:**
Across spatial dimensions `1 ≤ d ≤ 8`, `d = 3` (`D = 4`) is the UNIQUE dimension supporting
BOTH complex-conjugate chiral Weyl spinors (`S_+^* ≅ S_-`) AND massive Majorana spinors
(`D % 8 ∈ {2, 3, 4}`), achieving minimal `2`-complex = `4`-real components without doubling! -/
theorem d3_unique_complex_chiral_massive_majorana_in_d1_to_d8
    (d : ℕ) (h1 : 1 ≤ d) (h8 : d ≤ 8) :
    (hasComplexChiralWeyl d ∧ hasMassiveMajorana d) ↔ d = 3 := by
  unfold hasComplexChiralWeyl hasMassiveMajorana
  omega

/-- **Even Without Doubling: `d = 3` (`D = 4`) Weyl = Majorana Real-Dimension Coincidence:**
In `d = 3` (`D = 4`), `2 * weylComplexDim 3 = 4 = diracComplexDim 3 = minimalIrrepRealDim 3`. -/
theorem d3_weyl_majorana_no_doubling_identity :
    2 * weylComplexDim 3 = 4
      ∧ diracComplexDim 3 = 4
      ∧ minimalIrrepRealDim 3 = 4
      ∧ cliffordDim 3 = 16 := by
  unfold weylComplexDim diracComplexDim minimalIrrepRealDim cliffordDim
  decide

end BottMod8SpinorClassification

section AnomalyPolygonAndPureGravitationalParity

/-- Anomaly polynomial form-degree `D + 2 = d + 3` in spacetime dimension `D = d + 1`. -/
def anomalyFormDegree (d : ℕ) : ℕ :=
  d + 3

/-- 1-loop anomaly-polygon vertex count `k + 1 = D / 2 + 1` in even spacetime `D = d + 1 = 2 k`:
`d = 1 -> 2`-gon, `d = 3 -> 3`-gon (triangle), `d = 5 -> 4`-gon (box), `d = 7 -> 5`-gon,
`d = 9 -> 6`-gon (hexagon). -/
def anomalyPolygonVertices (d : ℕ) : ℕ :=
  (d + 1) / 2 + 1

/-- Pure gravitational anomaly existence predicate (Alvarez-Gaumé–Witten 1984):
Pontryagin classes have degree `4 m`, so a pure gravitational anomaly `I_{D+2}^{grav}`
exists in even spacetime `D = d + 1` iff `4 ∣ (D + 2)`. -/
def hasPureGravitationalAnomaly (d : ℕ) : Prop :=
  4 ∣ anomalyFormDegree d

/-- **Exact Anomaly-Polygon Ladder Across Odd Spatial Dimensions `d = 1, 3, 5, 7, 9`:**
`(2-gon, 3-gon triangle, 4-gon box, 5-gon pentagon, 6-gon hexagon)`. -/
theorem anomaly_polygon_ladder_odd_d :
    anomalyPolygonVertices 1 = 2
      ∧ anomalyPolygonVertices 3 = 3
      ∧ anomalyPolygonVertices 5 = 4
      ∧ anomalyPolygonVertices 7 = 5
      ∧ anomalyPolygonVertices 9 = 6 := by
  unfold anomalyPolygonVertices
  decide

/-- **Alvarez-Gaumé–Witten `D ≡ 2 (mod 4)` Pure Gravitational Anomaly Theorem:**
A pure gravitational anomaly exists (`4 ∣ (D + 2)`) IF AND ONLY IF `D % 4 = 2` (equivalently
`d % 4 = 1`). In particular, pure gravitational anomalies vanish identically for every
`D ≡ 0 (mod 4)` (`d % 4 = 3`: `d = 3, 7, ...`)! -/
theorem pure_gravitational_anomaly_iff_D_mod4_eq_2 (d : ℕ) :
    hasPureGravitationalAnomaly d ↔ (d + 1) % 4 = 2 := by
  unfold hasPureGravitationalAnomaly anomalyFormDegree
  omega

/-- **Exact Pure Gravitational Anomaly Census Across `d = 1..9`:**
Across `1 ≤ d ≤ 9`, pure gravitational anomalies occur IF AND ONLY IF `d ∈ {1, 5, 9}`
(`D ∈ {2, 6, 10}`), and vanish identically at `d = 3` (`D = 4`) and `d = 7` (`D = 8`). -/
theorem pure_gravitational_anomaly_in_d1_to_d9_iff_d1_d5_d9
    (d : ℕ) (h1 : 1 ≤ d) (h9 : d ≤ 9) :
    hasPureGravitationalAnomaly d ↔ (d = 1 ∨ d = 5 ∨ d = 9) := by
  rw [pure_gravitational_anomaly_iff_D_mod4_eq_2]
  omega

/-- **Anomaly-Polygon Parity Dichotomy (`D = 4 m` Odd Polygon vs `D = 4 m + 2` Even Polygon):**
For every chiral dimension (`Odd d`):
- When `hasPureGravitationalAnomaly d` (`D % 4 = 2`: `d = 1, 5, 9`), the anomaly polygon
  `anomalyPolygonVertices d` is EVEN (`2, 4, 6`);
- When `¬ hasPureGravitationalAnomaly d` (`D % 4 = 0`: `d = 3, 7`), the anomaly polygon
  `anomalyPolygonVertices d` is ODD (`3, 5`)! -/
theorem chiral_anomaly_polygon_parity_dichotomy (d : ℕ) (hodd : Odd d) :
    (hasPureGravitationalAnomaly d ↔ Even (anomalyPolygonVertices d))
      ∧ (¬ hasPureGravitationalAnomaly d ↔ Odd (anomalyPolygonVertices d)) := by
  rw [pure_gravitational_anomaly_iff_D_mod4_eq_2]
  unfold anomalyPolygonVertices
  rcases hodd with ⟨m, rfl⟩
  constructor
  · constructor
    · intro h
      refine ⟨(m + 2) / 2, ?_⟩
      omega
    · rintro ⟨q, hq⟩
      omega
  · constructor
    · intro h
      refine ⟨(m + 1) / 2, ?_⟩
      omega
    · rintro ⟨q, hq⟩
      omega

/-- Solution of the conjunction of three defined parity predicates within `1 ≤ d ≤ 9`:
1. `hasWeylSpinor d ∧ ¬ hasPureGravitationalAnomaly d ↔ (d = 3 ∨ d = 7)`;
2. Adjoining `hasMassiveMajorana d` yields `d = 3` as the sole solution within `1 ≤ d ≤ 9`;
3. For `d ∈ {3, 7}`, `2 ≤ weylComplexDim d`. -/
theorem general_tower_d3_uniqueness_in_d1_to_d9 (d : ℕ) (h1 : 1 ≤ d) (h9 : d ≤ 9) :
    ((hasWeylSpinor d ∧ ¬ hasPureGravitationalAnomaly d) ↔ (d = 3 ∨ d = 7))
      ∧ ((hasWeylSpinor d ∧ ¬ hasPureGravitationalAnomaly d ∧ hasMassiveMajorana d) ↔ d = 3)
      ∧ ((hasWeylSpinor d ∧ ¬ hasPureGravitationalAnomaly d) → 2 ≤ weylComplexDim d) := by
  have hweyl := weyl_spinor_exists_iff_odd_spatial_dim d
  have hgrav := pure_gravitational_anomaly_iff_D_mod4_eq_2 d
  refine ⟨?_, ?_, ?_⟩
  · rw [hweyl, hgrav]
    constructor
    · rintro ⟨⟨m, hm⟩, hne⟩
      omega
    · rintro (rfl | rfl)
      · exact ⟨⟨1, by decide⟩, by decide⟩
      · exact ⟨⟨3, by decide⟩, by decide⟩
  · rw [hweyl, hgrav]
    unfold hasMassiveMajorana
    constructor
    · rintro ⟨⟨m, hm⟩, hne, hmaj⟩
      omega
    · rintro rfl
      exact ⟨⟨1, by decide⟩, by decide, by decide⟩
  · intro hpair
    have h37 : d = 3 ∨ d = 7 := by
      rw [hweyl, hgrav] at hpair
      rcases hpair with ⟨⟨m, hm⟩, hne⟩
      omega
    rcases h37 with rfl | rfl <;> (unfold weylComplexDim; decide)

end AnomalyPolygonAndPureGravitationalParity

section OddVsEvenPolygonTraceObstruction

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Algebraic Polygon-Parity Trace Dichotomy (Why `D = 4 m` Allows Self-Conjugate Gauge
Groups While `D = 4 m + 2` Obstructs Even Real/Pseudoreal Reps):**
For any opposite-weight pair `(w, -w)` of a real or pseudoreal gauge representation:
- At an ODD polygon `2 m + 1` (`D = 4 m`: `3`-gon in `D = 4`, `5`-gon in `D = 8`),
  `w^(2m+1) + (-w)^(2m+1) = 0` identically;
- At an EVEN polygon `2 m + 2` (`D = 4 m + 2`: `2`-gon in `D = 2`, `4`-gon in `D = 6`,
  `6`-gon in `D = 10`), `w^(2m+2) + (-w)^(2m+2) = 2 * w^(2m+2) > 0` strictly for EVERY `w ≠ 0`! -/
theorem polygon_parity_opposite_weight_dichotomy (w : R) (m : ℕ) (hw : w ≠ 0) :
    w ^ (2 * m + 1) + (-w) ^ (2 * m + 1) = 0
      ∧ (0 : R) < w ^ (2 * m + 2) + (-w) ^ (2 * m + 2) := by
  have hsq_pos : (0 : R) < w ^ 2 := by
    rcases lt_or_gt_of_ne hw with hlt | hgt
    · have hneg : (0 : R) < -w := by linarith
      have hmul : (0 : R) < (-w) * (-w) := mul_pos hneg hneg
      have heq : w ^ 2 = (-w) * (-w) := by ring
      rw [heq]; exact hmul
    · have hmul : (0 : R) < w * w := mul_pos hgt hgt
      have heq : w ^ 2 = w * w := by ring
      rw [heq]; exact hmul
  constructor
  · have hneg : (-w) ^ (2 * m + 1) = -(w ^ (2 * m + 1)) := by
      rw [pow_succ, pow_mul, neg_sq, ← pow_mul]
      ring
    rw [hneg]
    ring
  · have heven : (-w) ^ (2 * m + 2) = w ^ (2 * m + 2) := by
      have hexp : 2 * m + 2 = 2 * (m + 1) := by omega
      rw [hexp, pow_mul, neg_sq, ← pow_mul]
    rw [heven]
    have hpow_pos : (0 : R) < w ^ (2 * m + 2) := by
      have hexp : 2 * m + 2 = 2 * (m + 1) := by omega
      rw [hexp, pow_mul]
      exact pow_pos hsq_pos (m + 1)
    linarith

end OddVsEvenPolygonTraceObstruction

section Tier2ContinuumQuarantineAndCapstone

/-- Zero-global-typeclass Tier-2 quarantine record isolating continuum Atiyah–Singer index
and Alvarez-Gaumé–Witten chiral determinant theorems from the Tier-1 combinatorial/algebraic
tower proofs (`fake_retirements = 0`). -/
structure ContinuumIndexAnomalyPremise where
  atiyahBottShapiroPeriod : ℕ
  pontryaginClassDegreeStep : ℕ
  greenSchwarzCancelDim10 : Bool

/-- Constructive witness for the Tier-2 continuum index premise record. -/
def canonicalContinuumIndexPremise : ContinuumIndexAnomalyPremise :=
  { atiyahBottShapiroPeriod := 8
    pontryaginClassDegreeStep := 4
    greenSchwarzCancelDim10 := true }

/-- **Master Capstone (General-Tower Pillar T5 — Clifford, Bott Mod-8, & Anomaly Parity):**
Bundles Bott mod-8 periodicity, `d = 3` (`D = 4`) uniqueness across `d = 1..9`, the
Alvarez-Gaumé–Witten `D ≡ 2 (mod 4)` gravitational anomaly lock, and the `2`-complex /
`4`-real no-doubling spinor identity. -/
theorem general_tower_clifford_bott_anomaly_capstone (d : ℕ) :
    (hasWeylSpinor d ↔ Odd d)
      ∧ (hasPureGravitationalAnomaly d ↔ (d + 1) % 4 = 2)
      ∧ (hasMajoranaWeyl (d + 8) ↔ hasMajoranaWeyl d)
      ∧ (hasComplexChiralWeyl 3 ∧ hasMassiveMajorana 3 ∧ ¬ hasPureGravitationalAnomaly 3)
      ∧ weylComplexDim 3 = 2
      ∧ anomalyPolygonVertices 3 = 3 := by
  refine ⟨weyl_spinor_exists_iff_odd_spatial_dim d,
    pure_gravitational_anomaly_iff_D_mod4_eq_2 d,
    (bott_periodicity_mod8_invariance d).2.2.1,
    ⟨by unfold hasComplexChiralWeyl; decide,
     by unfold hasMassiveMajorana; decide,
     by unfold hasPureGravitationalAnomaly anomalyFormDegree; decide⟩,
    by unfold weylComplexDim; decide,
    by unfold anomalyPolygonVertices; decide⟩

/-- Bundled Stage-`T2` monograph package uniting the modular arithmetic consequences of the
defined Bott mod-8 and mod-4 parity predicates on `ℕ` (evaluations on `d = 1..9`, shift-8
invariance, and the `d = 3` solution of adjoining the three defined parity conditions within
`1 ≤ d ≤ 9`), the defined dimension-formula tables, and the odd/even power-sum identity
`w^(2m+1) + (-w)^(2m+1) = 0` vs `0 < w^(2m+2) + (-w)^(2m+2)` over `[CommRing R]`. -/
theorem general_tower_clifford_bott_and_anomaly_parity_package {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (d d19 d18 dOdd mPoly : ℕ) (w : R)
    (hd19_lo : 1 ≤ d19) (hd19_hi : d19 ≤ 9)
    (hd18_lo : 1 ≤ d18) (hd18_hi : d18 ≤ 8)
    (hodd : Odd dOdd) (hw : w ≠ 0) :
    (hasWeylSpinor d ↔ Odd d) ∧
    ((hasRealMajoranaStructure d ∨ isSymplecticMajoranaOnly d) ∧
      ¬ (hasRealMajoranaStructure d ∧ isSymplecticMajoranaOnly d)) ∧
    ((hasRealMajoranaStructure (d + 8) ↔ hasRealMajoranaStructure d) ∧
      (hasMassiveMajorana (d + 8) ↔ hasMassiveMajorana d) ∧
      (hasMajoranaWeyl (d + 8) ↔ hasMajoranaWeyl d) ∧
      (hasComplexChiralWeyl (d + 8) ↔ hasComplexChiralWeyl d)) ∧
    ((diracComplexDim 1 = 2 ∧ diracComplexDim 2 = 2 ∧ diracComplexDim 3 = 4 ∧
      diracComplexDim 4 = 4 ∧ diracComplexDim 5 = 8 ∧ diracComplexDim 6 = 8 ∧
      diracComplexDim 7 = 16 ∧ diracComplexDim 8 = 16 ∧ diracComplexDim 9 = 32) ∧
     (weylComplexDim 1 = 1 ∧ weylComplexDim 3 = 2 ∧ weylComplexDim 5 = 4 ∧
      weylComplexDim 7 = 8 ∧ weylComplexDim 9 = 16)) ∧
    ((hasMajoranaWeyl d19 ↔ (d19 = 1 ∨ d19 = 9)) ∧
      (isSymplecticMajoranaOnly d19 ↔ (d19 = 4 ∨ d19 = 5 ∨ d19 = 6)) ∧
      ((hasComplexChiralWeyl d18 ∧ hasMassiveMajorana d18) ↔ d18 = 3) ∧
      (2 * weylComplexDim 3 = 4 ∧ diracComplexDim 3 = 4 ∧
        minimalIrrepRealDim 3 = 4 ∧ cliffordDim 3 = 16)) ∧
    ((anomalyPolygonVertices 1 = 2 ∧ anomalyPolygonVertices 3 = 3 ∧
      anomalyPolygonVertices 5 = 4 ∧ anomalyPolygonVertices 7 = 5 ∧
      anomalyPolygonVertices 9 = 6) ∧
      (hasPureGravitationalAnomaly d ↔ (d + 1) % 4 = 2) ∧
      (hasPureGravitationalAnomaly d19 ↔ (d19 = 1 ∨ d19 = 5 ∨ d19 = 9)) ∧
      ((hasPureGravitationalAnomaly dOdd ↔ Even (anomalyPolygonVertices dOdd)) ∧
        (¬ hasPureGravitationalAnomaly dOdd ↔ Odd (anomalyPolygonVertices dOdd))) ∧
      (((hasWeylSpinor d19 ∧ ¬ hasPureGravitationalAnomaly d19) ↔ (d19 = 3 ∨ d19 = 7)) ∧
        ((hasWeylSpinor d19 ∧ ¬ hasPureGravitationalAnomaly d19 ∧ hasMassiveMajorana d19) ↔ d19 = 3) ∧
        ((hasWeylSpinor d19 ∧ ¬ hasPureGravitationalAnomaly d19) → 2 ≤ weylComplexDim d19))) ∧
    (w ^ (2 * mPoly + 1) + (-w) ^ (2 * mPoly + 1) = 0 ∧
      (0 : R) < w ^ (2 * mPoly + 2) + (-w) ^ (2 * mPoly + 2)) := by
  exact ⟨weyl_spinor_exists_iff_odd_spatial_dim d,
    bott_mod8_majorana_vs_symplectic_partition d,
    bott_periodicity_mod8_invariance d,
    tower_d1_to_d9_dirac_and_weyl_dimensions,
    ⟨majorana_weyl_in_d1_to_d9_iff_d1_or_d9 d19 hd19_lo hd19_hi,
      symplectic_only_in_d1_to_d9_iff_d4_d5_d6 d19 hd19_lo hd19_hi,
      d3_unique_complex_chiral_massive_majorana_in_d1_to_d8 d18 hd18_lo hd18_hi,
      d3_weyl_majorana_no_doubling_identity⟩,
    ⟨anomaly_polygon_ladder_odd_d,
      pure_gravitational_anomaly_iff_D_mod4_eq_2 d,
      pure_gravitational_anomaly_in_d1_to_d9_iff_d1_d5_d9 d19 hd19_lo hd19_hi,
      chiral_anomaly_polygon_parity_dichotomy dOdd hodd,
      general_tower_d3_uniqueness_in_d1_to_d9 d19 hd19_lo hd19_hi⟩,
    polygon_parity_opposite_weight_dichotomy w mPoly hw⟩

end Tier2ContinuumQuarantineAndCapstone

end QOU.Foundations.GeneralTowerCliffordBottSpinor
