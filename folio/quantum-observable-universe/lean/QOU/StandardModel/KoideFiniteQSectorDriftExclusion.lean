/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FinCases

/-!
# Division-Free Koide Sector-Ratio Formula, Positive-Cone Exclusion of Naive $2 : 1$ Weighting, and Finite-$q$ `TL_3` $\equiv$ `V^{⊗3}` Sector-Drift Exclusion

Extends `QOU.StandardModel.KoideSingletDoubletEquipartition` strictly over `[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0 sorry`, `0` custom `axiom`s,
`0` `[Field]` binders, `0` `field_simp` calls, `0` transcendental tokens):

1. **§1 — Division-Free Weighted Sector-Ratio Koide Formula (`Q = (1 + R_sd) / 3`):**
   For every root-mass vector $u \in R^3$ and sector weights $(w_{\mathrm{sing}}, w_{\mathrm{doub}}) \in R^2$,
   proves the unconditional `[CommRing R]` identities
   $$3\bigl(3 w_{\mathrm{sing}} \|u\|_3^2 - (w_{\mathrm{sing}} + w_{\mathrm{doub}})(u_0 + u_1 + u_2)^2\bigr)
     = \|3 P_{\mathrm{std}} u\|_3^2 \cdot w_{\mathrm{sing}} - \|3 P_{\mathbf{1}} u\|_3^2 \cdot w_{\mathrm{doub}},$$
   $$3 w_{\mathrm{sing}}\bigl(3\|u\|_3^2 - 2(u_0 + u_1 + u_2)^2\bigr)
     = \bigl(\|3 P_{\mathrm{std}} u\|_3^2 \cdot w_{\mathrm{sing}} - \|3 P_{\mathbf{1}} u\|_3^2 \cdot w_{\mathrm{doub}}\bigr)
       + 3(w_{\mathrm{doub}} - w_{\mathrm{sing}})(u_0 + u_1 + u_2)^2.$$
   Consequently, under $\|3 P_{\mathrm{std}} u\|_3^2 \cdot w_{\mathrm{sing}} = \|3 P_{\mathbf{1}} u\|_3^2 \cdot w_{\mathrm{doub}}$,
   Koide's relation $3\|u\|_3^2 = 2(u_0 + u_1 + u_2)^2$ holds for non-zero sum **if and only if**
   $w_{\mathrm{doub}} = w_{\mathrm{sing}}$ ($1 : 1$ Euclidean norm equipartition).

2. **§2 — Positive-Cone Impossibility of Naive $\dim V_{(2, 1)} / \dim V_{(3)} = 2 : 1$ Weighting:**
   Proves over any strict ordered ring that for **every** triple of strictly positive root-masses
   $0 < u_0, u_1, u_2$,
   $$2 \|3 P_{\mathbf{1}} u\|_3^2 - \|3 P_{\mathrm{std}} u\|_3^2
     = 18(u_0 u_1 + u_1 u_2 + u_2 u_0) > 0,$$
   so $\|3 P_{\mathrm{std}} u\|_3^2 = 2 \|3 P_{\mathbf{1}} u\|_3^2$ (`Q = 1`) is algebraically
   impossible anywhere on the positive root-mass octant $R_{>0}^3$.

3. **§3 — Exact `TL_3(q)` Convention-D $\equiv$ `V^{⊗3}` Schur–Weyl Equivalence & Strict Finite-$q$ Drift:**
   Proves over `[CommRing R]` that the trace-weighted `TL_3(q)` Convention-D sector pair
   $\bigl(y_{(3)}^D(q),\; 2 y_{(2, 1)}^D(q)\bigr)$ (cleared by $(q^2 + 1)^2$ to $(q^4 + 1,\; 2 q^2)$)
   and the `V^{⊗3}` Schur–Weyl quantum-dimension pair $\bigl(q^3 [4]_q,\; 2 q^3 [2]_q\bigr)$ satisfy
   the **exact cross-multiplied identity**
   $$\mathrm{q3SchurWeylSingletDim}(q) \cdot (2 q^2) = \mathrm{q3SchurWeylDoubletDim}(q) \cdot (q^4 + 1),$$
   defining the **identical** deformed sector ratio $2 q^2 / (q^4 + 1) = 2 / (q^2 + q^{-2})$.
   Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, whenever $q^2 \neq 1$ and
   $u_0 + u_1 + u_2 \neq 0$, $(q^2 - 1)^2 > 0$ forces $2 q^2 < q^4 + 1$, strictly depressing the
   sector-weighted Koide numerator below $2/3$ by $(q^2 - 1)^2 (u_0 + u_1 + u_2)^2 > 0$ (and
   strictly overshooting $2/3$ by the same positive margin under the inverted assignment).

-- Ref: [koide1983prd] Y. Koide, Phys. Rev. D 28 (1983) 252–254, doi:10.1103/PhysRevD.28.252
-- Ref: [wenzl1988] H. Wenzl, Invent. Math. 92 (1988) 349–383
-/

set_option autoImplicit false

namespace QOU.StandardModel.KoideFiniteQSectorDriftExclusion

/-! ## §1. Division-Free Weighted Sector-Ratio Koide Identities over `[CommRing R]` -/

section WeightedSectorRatioKoide

variable {R : Type*} [CommRing R]

/-- Squared Euclidean norm on `Fin 3 → R`. -/
def normSq3 (v : Fin 3 → R) : R :=
  v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2

/-- Scaled $S_3$-singlet vector $3 P_{\mathbf{1}} v = (v_0 + v_1 + v_2)(1, 1, 1) \in R^3$. -/
def threeSingletVec (v : Fin 3 → R) : Fin 3 → R :=
  ![v 0 + v 1 + v 2, v 0 + v 1 + v 2, v 0 + v 1 + v 2]

/-- Scaled zero-sum $S_3$-doublet vector $3 P_{\mathrm{std}} v = 3 v - (v_0 + v_1 + v_2)(1, 1, 1) \in R^3$. -/
def threeDoubletVec (v : Fin 3 → R) : Fin 3 → R :=
  ![2 * v 0 - v 1 - v 2, 2 * v 1 - v 0 - v 2, 2 * v 2 - v 0 - v 1]

/-- Cleared-$q^3$ quantum dimension of the $S_3$-singlet Schur–Weyl sector $V_{3/2} \otimes \mathbf{1}$
inside $V^{\otimes 3}$: $q^3 [4]_q = q^6 + q^4 + q^2 + 1$. -/
def q3SchurWeylSingletDim (q : R) : R :=
  q ^ 6 + q ^ 4 + q ^ 2 + 1

/-- Cleared-$q^3$ quantum dimension of the $S_3$-doublet Schur–Weyl sector $V_{1/2} \otimes V_{\mathrm{std}}$
inside $V^{\otimes 3}$: $2 q^3 [2]_q = 2 q^2 (q^2 + 1)$. -/
def q3SchurWeylDoubletDim (q : R) : R :=
  2 * q ^ 2 * (q ^ 2 + 1)

/-- Division-free Pythagorean norm decomposition $9\|u\|_3^2 = \|3 P_{\mathbf{1}} u\|_3^2 + \|3 P_{\mathrm{std}} u\|_3^2$
and singlet norm identity $\|3 P_{\mathbf{1}} u\|_3^2 = 3(u_0 + u_1 + u_2)^2$ over `[CommRing R]`. -/
theorem normSq3_threeSinglet_and_pythagorean (u : Fin 3 → R) :
    normSq3 (threeSingletVec u) = 3 * (u 0 + u 1 + u 2) ^ 2 ∧
      9 * normSq3 u = normSq3 (threeSingletVec u) + normSq3 (threeDoubletVec u) := by
  refine ⟨?_, ?_⟩ <;> simp [normSq3, threeSingletVec, threeDoubletVec] <;> ring

/-- **Division-Free Weighted Sector-Ratio Koide Master Identities over `[CommRing R]`:**
for every $u : \mathrm{Fin}\;3 \to R$ and weights $w_{\mathrm{sing}}, w_{\mathrm{doub}} \in R$:
1. $3\bigl(3 w_{\mathrm{sing}} \|u\|_3^2 - (w_{\mathrm{sing}} + w_{\mathrm{doub}})(u_0 + u_1 + u_2)^2\bigr)
   = \|3 P_{\mathrm{std}} u\|_3^2 \cdot w_{\mathrm{sing}} - \|3 P_{\mathbf{1}} u\|_3^2 \cdot w_{\mathrm{doub}}$;
2. $3 w_{\mathrm{sing}}\bigl(3\|u\|_3^2 - 2(u_0 + u_1 + u_2)^2\bigr)
   = \bigl(\|3 P_{\mathrm{std}} u\|_3^2 \cdot w_{\mathrm{sing}} - \|3 P_{\mathbf{1}} u\|_3^2 \cdot w_{\mathrm{doub}}\bigr)
     + 3(w_{\mathrm{doub}} - w_{\mathrm{sing}})(u_0 + u_1 + u_2)^2$. -/
theorem weighted_sector_ratio_koide_master (u : Fin 3 → R) (wSing wDoub : R) :
    3 * (3 * wSing * normSq3 u - (wSing + wDoub) * (u 0 + u 1 + u 2) ^ 2) =
        normSq3 (threeDoubletVec u) * wSing - normSq3 (threeSingletVec u) * wDoub ∧
      3 * wSing * (3 * normSq3 u - 2 * (u 0 + u 1 + u 2) ^ 2) =
        (normSq3 (threeDoubletVec u) * wSing - normSq3 (threeSingletVec u) * wDoub) +
          3 * (wDoub - wSing) * (u 0 + u 1 + u 2) ^ 2 := by
  refine ⟨?_, ?_⟩ <;> simp [normSq3, threeSingletVec, threeDoubletVec] <;> ring

/-- **Sector-Weighted Koide Deviation Theorem over $3$-Torsion-Free `[CommRing R]`:**
whenever $\|3 P_{\mathrm{std}} u\|_3^2 \cdot w_{\mathrm{sing}} = \|3 P_{\mathbf{1}} u\|_3^2 \cdot w_{\mathrm{doub}}$
and $3$ is a non-zero-divisor in $R$:
1. $3 w_{\mathrm{sing}} \|u\|_3^2 = (w_{\mathrm{sing}} + w_{\mathrm{doub}})(u_0 + u_1 + u_2)^2$;
2. $w_{\mathrm{sing}}\bigl(3\|u\|_3^2 - 2(u_0 + u_1 + u_2)^2\bigr) = (w_{\mathrm{doub}} - w_{\mathrm{sing}})(u_0 + u_1 + u_2)^2$. -/
theorem weighted_sector_ratio_koide_deviation
    (h3 : ∀ z : R, 3 * z = 0 → z = 0)
    (u : Fin 3 → R) (wSing wDoub : R)
    (hw : normSq3 (threeDoubletVec u) * wSing = normSq3 (threeSingletVec u) * wDoub) :
    3 * wSing * normSq3 u = (wSing + wDoub) * (u 0 + u 1 + u 2) ^ 2 ∧
      wSing * (3 * normSq3 u - 2 * (u 0 + u 1 + u 2) ^ 2) =
        (wDoub - wSing) * (u 0 + u 1 + u 2) ^ 2 := by
  rcases weighted_sector_ratio_koide_master u wSing wDoub with ⟨hm1, hm2⟩
  have hz1 : 3 * (3 * wSing * normSq3 u - (wSing + wDoub) * (u 0 + u 1 + u 2) ^ 2) = 0 := by
    linear_combination hm1 + hw
  have hz2 :
      3 * (wSing * (3 * normSq3 u - 2 * (u 0 + u 1 + u 2) ^ 2) -
        (wDoub - wSing) * (u 0 + u 1 + u 2) ^ 2) = 0 := by
    linear_combination hm2 + hw
  exact ⟨by linear_combination h3 _ hz1, by linear_combination h3 _ hz2⟩

end WeightedSectorRatioKoide

/-! ## §2. Positive-Cone Exclusion of Naive $\dim V_{(2, 1)} / \dim V_{(3)} = 2 : 1$ Weighting -/

section NaiveTwoToOneExclusion

/-- **Naive $2 : 1$ Dimension-Ratio Identity & Strict Positive-Cone Exclusion Theorem:**
1. Over any `[CommRing R]`, $2 \|3 P_{\mathbf{1}} u\|_3^2 - \|3 P_{\mathrm{std}} u\|_3^2
   = 9\bigl((u_0 + u_1 + u_2)^2 - \|u\|_3^2\bigr) = 18(u_0 u_1 + u_1 u_2 + u_2 u_0)$;
2. Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, for **any** three strictly
   positive root-masses $0 < u_0, 0 < u_1, 0 < u_2$, we have
   `normSq3 (threeDoubletVec u) < 2 * normSq3 (threeSingletVec u)` (and `normSq3 u < (u 0 + u 1 + u 2) ^ 2`),
   so naive $\dim V_{(2, 1)} / \dim V_{(3)} = 2 : 1$ sector-norm weighting is **strictly impossible**
   across the entire positive root-mass cone $R_{>0}^3$. -/
theorem naive_two_to_one_sector_ratio_excluded
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (u : Fin 3 → R) (hu0 : 0 < u 0) (hu1 : 0 < u 1) (hu2 : 0 < u 2) :
    2 * normSq3 (threeSingletVec u) - normSq3 (threeDoubletVec u) =
        18 * (u 0 * u 1 + u 1 * u 2 + u 2 * u 0) ∧
      normSq3 (threeDoubletVec u) < 2 * normSq3 (threeSingletVec u) ∧
      normSq3 (threeDoubletVec u) ≠ 2 * normSq3 (threeSingletVec u) ∧
      normSq3 u < (u 0 + u 1 + u 2) ^ 2 := by
  have hid :
      2 * normSq3 (threeSingletVec u) - normSq3 (threeDoubletVec u) =
        18 * (u 0 * u 1 + u 1 * u 2 + u 2 * u 0) := by
    simp [normSq3, threeSingletVec, threeDoubletVec]
    ring
  have hsq_gap : (u 0 + u 1 + u 2) ^ 2 - normSq3 u =
      2 * (u 0 * u 1 + u 1 * u 2 + u 2 * u 0) := by
    simp [normSq3]; ring
  have h01 : 0 < u 0 * u 1 := mul_pos hu0 hu1
  have h12 : 0 < u 1 * u 2 := mul_pos hu1 hu2
  have h20 : 0 < u 2 * u 0 := mul_pos hu2 hu0
  have hlt : normSq3 (threeDoubletVec u) < 2 * normSq3 (threeSingletVec u) := by linarith
  exact ⟨hid, hlt, ne_of_lt hlt, by linarith⟩

end NaiveTwoToOneExclusion

/-! ## §3. Exact `TL_3(q)` Convention-D $\equiv$ `V^{⊗3}` Schur–Weyl Equivalence & Strict Finite-$q$ Drift -/

section Tl3SchurWeylEquivalenceAndDrift

/-- Cleared-$(q^2 + 1)^2$ `TL_3(q)` Convention-D singlet sector weight:
$(q^2 + 1)^2 y_{(3)}^D(q) = q^4 + 1$. -/
def tl3ConvDSingletNum {R : Type*} [CommRing R] (q : R) : R :=
  q ^ 4 + 1

/-- Cleared-$(q^2 + 1)^2$ trace-multiplicity-weighted `TL_3(q)` Convention-D doublet sector weight:
$(q^2 + 1)^2 \bigl(2 y_{(2, 1)}^D(q)\bigr) = 2 q^2$. -/
def tl3ConvDDoubletTwoNum {R : Type*} [CommRing R] (q : R) : R :=
  2 * q ^ 2

/-- Common cleared denominator $(q^2 + 1)^2$ of `TL_3(q)` Convention-D weights. -/
def tl3ConvDDenom {R : Type*} [CommRing R] (q : R) : R :=
  (q ^ 2 + 1) ^ 2

/-- **Exact `TL_3(q)` Convention-D $\equiv$ `V^{⊗3}` Schur–Weyl Sector-Ratio Equivalence over `[CommRing R]`:**
1. Partition of unity: `(q^4 + 1) + 2 q^2 = (q^2 + 1)^2`;
2. Singlet–doublet excess: `(q^4 + 1) - 2 q^2 = (q^2 - 1)^2`;
3. **Exact cross-multiplied equivalence with `q3SchurWeylSingletDim` and `q3SchurWeylDoubletDim`:**
   `q3SchurWeylSingletDim q * tl3ConvDDoubletTwoNum q = q3SchurWeylDoubletDim q * tl3ConvDSingletNum q`,
   proving that finite-$q$ `TL_3` Convention-D trace weights and `V^{⊗3}` Schur–Weyl quantum
   dimensions induce the **exact same** singlet–doublet sector ratio $2 q^2 / (q^4 + 1)$ over
   every commutative ring! -/
theorem tl3_convD_schur_weyl_sector_ratio_equivalence {R : Type*} [CommRing R] (q : R) :
    tl3ConvDSingletNum q + tl3ConvDDoubletTwoNum q = tl3ConvDDenom q ∧
      tl3ConvDSingletNum q - tl3ConvDDoubletTwoNum q = (q ^ 2 - 1) ^ 2 ∧
      q3SchurWeylSingletDim q * tl3ConvDDoubletTwoNum q =
        q3SchurWeylDoubletDim q * tl3ConvDSingletNum q ∧
      q3SchurWeylSingletDim q = (q ^ 2 + 1) * tl3ConvDSingletNum q ∧
      q3SchurWeylDoubletDim q = (q ^ 2 + 1) * tl3ConvDDoubletTwoNum q := by
  unfold tl3ConvDSingletNum tl3ConvDDoubletTwoNum tl3ConvDDenom
    q3SchurWeylSingletDim q3SchurWeylDoubletDim
  exact ⟨by ring, by ring, by ring, by ring, by ring⟩

/-- **Strict Finite-$q$ Koide Sector-Drift Exclusion Theorem over `[OrderedRing]`:**
over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, for every $q \in R$ with
$q^2 \neq 1$ (in particular every $q > 1$) and every $u : \mathrm{Fin}\;3 \to R$ with
$u_0 + u_1 + u_2 \neq 0$:
1. Both `tl3ConvDDoubletTwoNum q < tl3ConvDSingletNum q` and
   `q3SchurWeylDoubletDim q < q3SchurWeylSingletDim q` hold strictly;
2. Under finite-$q$ doublet-over-singlet weighting
   $\|3 P_{\mathrm{std}} u\|_3^2 \cdot (q^4 + 1) = \|3 P_{\mathbf{1}} u\|_3^2 \cdot (2 q^2)$
   (equivalently Schur–Weyl $\|3 P_{\mathrm{std}} u\|_3^2 \cdot (q^3 [4]_q) = \|3 P_{\mathbf{1}} u\|_3^2 \cdot (2 q^3 [2]_q)$),
   the Koide balance strictly undershoots $2/3$:
   $$3 (q^4 + 1) \|u\|_3^2 = (q^2 + 1)^2 (u_0 + u_1 + u_2)^2 < 2 (q^4 + 1) (u_0 + u_1 + u_2)^2$$
   with exact deficit $(q^2 - 1)^2 (u_0 + u_1 + u_2)^2 > 0$;
3. Under the inverted singlet-over-doublet weighting
   $\|3 P_{\mathrm{std}} u\|_3^2 \cdot (2 q^2) = \|3 P_{\mathbf{1}} u\|_3^2 \cdot (q^4 + 1)$,
   the Koide balance strictly overshoots $2/3$:
   $$2 (2 q^2) (u_0 + u_1 + u_2)^2 < 3 (2 q^2) \|u\|_3^2$$
   by the exact same positive amount $(q^2 - 1)^2 (u_0 + u_1 + u_2)^2 > 0$. -/
theorem finite_q_sector_drift_strictly_breaks_koide
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q : R) (hq : q ^ 2 ≠ 1) (u : Fin 3 → R) (hsum : u 0 + u 1 + u 2 ≠ 0) :
    tl3ConvDDoubletTwoNum q < tl3ConvDSingletNum q ∧
      q3SchurWeylDoubletDim q < q3SchurWeylSingletDim q ∧
      (normSq3 (threeDoubletVec u) * tl3ConvDSingletNum q =
          normSq3 (threeSingletVec u) * tl3ConvDDoubletTwoNum q →
        3 * tl3ConvDSingletNum q * normSq3 u = tl3ConvDDenom q * (u 0 + u 1 + u 2) ^ 2 ∧
          3 * tl3ConvDSingletNum q * normSq3 u <
            2 * tl3ConvDSingletNum q * (u 0 + u 1 + u 2) ^ 2 ∧
          3 * normSq3 u ≠ 2 * (u 0 + u 1 + u 2) ^ 2) ∧
      (normSq3 (threeDoubletVec u) * tl3ConvDDoubletTwoNum q =
          normSq3 (threeSingletVec u) * tl3ConvDSingletNum q →
        2 * tl3ConvDDoubletTwoNum q * (u 0 + u 1 + u 2) ^ 2 <
          3 * tl3ConvDDoubletTwoNum q * normSq3 u ∧
          3 * normSq3 u ≠ 2 * (u 0 + u 1 + u 2) ^ 2) := by
  have h3 : ∀ z : R, 3 * z = 0 → z = 0 := by
    intro z hz
    rcases lt_trichotomy z 0 with hlt | rfl | hgt
    · linarith
    · rfl
    · linarith
  have hqdiff_ne : q ^ 2 - 1 ≠ 0 := sub_ne_zero.mpr hq
  have hqsq_pos : 0 < (q ^ 2 - 1) ^ 2 := sq_pos_of_ne_zero hqdiff_ne
  have hq2_nonneg : 0 ≤ q ^ 2 := sq_nonneg q
  have hsum_pos : 0 < (u 0 + u 1 + u 2) ^ 2 := sq_pos_of_ne_zero hsum
  have hprod_pos : 0 < (q ^ 2 - 1) ^ 2 * (u 0 + u 1 + u 2) ^ 2 := mul_pos hqsq_pos hsum_pos
  have hgap_tl3 : tl3ConvDSingletNum q - tl3ConvDDoubletTwoNum q = (q ^ 2 - 1) ^ 2 := by
    unfold tl3ConvDSingletNum tl3ConvDDoubletTwoNum; ring
  have hgap_sw :
      q3SchurWeylSingletDim q - q3SchurWeylDoubletDim q = (q ^ 2 + 1) * (q ^ 2 - 1) ^ 2 := by
    unfold q3SchurWeylSingletDim q3SchurWeylDoubletDim; ring
  have hq2p1_pos : 0 < q ^ 2 + 1 := by linarith
  have hsw_pos : 0 < (q ^ 2 + 1) * (q ^ 2 - 1) ^ 2 := mul_pos hq2p1_pos hqsq_pos
  have hsing_pos : 0 < tl3ConvDSingletNum q := by
    have hq4_nonneg : 0 ≤ (q ^ 2) ^ 2 := sq_nonneg (q ^ 2)
    have hq4_eq : tl3ConvDSingletNum q = (q ^ 2) ^ 2 + 1 := by unfold tl3ConvDSingletNum; ring
    linarith
  refine ⟨by linarith, by linarith, ?_, ?_⟩
  · intro hw
    rcases weighted_sector_ratio_koide_deviation h3 u
        (tl3ConvDSingletNum q) (tl3ConvDDoubletTwoNum q) hw with ⟨heq1, heq2⟩
    have hsum_w : tl3ConvDSingletNum q + tl3ConvDDoubletTwoNum q = tl3ConvDDenom q := by
      unfold tl3ConvDSingletNum tl3ConvDDoubletTwoNum tl3ConvDDenom; ring
    have heq_den : 3 * tl3ConvDSingletNum q * normSq3 u = tl3ConvDDenom q * (u 0 + u 1 + u 2) ^ 2 := by
      rw [← hsum_w]; exact heq1
    have hdef :
        2 * tl3ConvDSingletNum q * (u 0 + u 1 + u 2) ^ 2 -
            3 * tl3ConvDSingletNum q * normSq3 u =
          (q ^ 2 - 1) ^ 2 * (u 0 + u 1 + u 2) ^ 2 := by
      linear_combination -heq2 + (u 0 + u 1 + u 2) ^ 2 * hgap_tl3
    have hlt_koide :
        3 * tl3ConvDSingletNum q * normSq3 u < 2 * tl3ConvDSingletNum q * (u 0 + u 1 + u 2) ^ 2 := by
      linarith
    refine ⟨heq_den, hlt_koide, ?_⟩
    intro hkoide
    have heq_bad :
        3 * tl3ConvDSingletNum q * normSq3 u = 2 * tl3ConvDSingletNum q * (u 0 + u 1 + u 2) ^ 2 := by
      linear_combination tl3ConvDSingletNum q * hkoide
    exact (ne_of_lt hlt_koide) heq_bad
  · intro hw_inv
    rcases weighted_sector_ratio_koide_deviation h3 u
        (tl3ConvDDoubletTwoNum q) (tl3ConvDSingletNum q) hw_inv with ⟨_, heq2_inv⟩
    have hexcess :
        3 * tl3ConvDDoubletTwoNum q * normSq3 u -
            2 * tl3ConvDDoubletTwoNum q * (u 0 + u 1 + u 2) ^ 2 =
          (q ^ 2 - 1) ^ 2 * (u 0 + u 1 + u 2) ^ 2 := by
      linear_combination heq2_inv + (u 0 + u 1 + u 2) ^ 2 * hgap_tl3
    have hlt_inv :
        2 * tl3ConvDDoubletTwoNum q * (u 0 + u 1 + u 2) ^ 2 <
          3 * tl3ConvDDoubletTwoNum q * normSq3 u := by
      linarith
    refine ⟨hlt_inv, ?_⟩
    intro hkoide
    have heq_bad :
        3 * tl3ConvDDoubletTwoNum q * normSq3 u =
          2 * tl3ConvDDoubletTwoNum q * (u 0 + u 1 + u 2) ^ 2 := by
      linear_combination tl3ConvDDoubletTwoNum q * hkoide
    exact (ne_of_lt hlt_inv) heq_bad.symm

end Tl3SchurWeylEquivalenceAndDrift

end QOU.StandardModel.KoideFiniteQSectorDriftExclusion
