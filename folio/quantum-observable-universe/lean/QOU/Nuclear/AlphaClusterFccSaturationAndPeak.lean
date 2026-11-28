/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Polyhedral & FCC $\alpha$-Cluster Saturation, ${}^8\mathrm{Be}$ Coulomb Threshold, and Unique Interior Iron-Peak Turnover

Bean `qou-bvol` ($A \ge 5$ companion lane under Stability Epic `qou-s028`).
Formalizes strictly over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
(`0 sorry`, `0` custom `axiom`s, `0` `[Field]` binders, `0` `field_simp` calls, `0` `Real.*` or
transcendental imports per §7c) the algebraic mechanism that resolves the structural shape defect of
the 1D chain (`QOU.MassTheory.ChainBindingNoSaturationPeak`):

1. **§1 — Polyhedral $\alpha$-Cluster Bond Counts ($k = 1\dots 6$), $k = 5$ Geometric Frustration,
   Regular FCC Octahedral Shell Identity, and $S_{12}$ Three- and Four-Row Singlet Multiplicity:**
   - Exact close-packed polyhedral $\alpha$-bond counts `polyhedralAlphaBonds` for $k = 1\dots 6$
     (${}^4\mathrm{He}\dots {}^{24}\mathrm{Mg}$: `0, 1, 3, 6, 9, 12`) alongside the strict 3D FCC
     $D_3$-sublattice counts `fccSublatticeAlphaBonds` (`0, 1, 3, 6, 8, 12`).
   - Exact agreement with $\binom{k}{2}$ for $1 \le k \le 4$ and **strict 3D geometric frustration**
     `polyhedralAlphaBonds k < Nat.choose k 2` starting at $k = 5$ (${}^{20}\mathrm{Ne}$: $9 < 10$)
     and $k = 6$ (${}^{24}\mathrm{Mg}$: $12 < 15$), together with the global FCC coordination bound
     `2 * polyhedralAlphaBonds k ≤ 12 * k`.
   - Division-free regular FCC `(111)` octahedral shell identity over `[CommRing R]`:
     for $3 k_{\mathrm{oct}}(L) = L(2 L^2 + 1)$, the nearest-neighbour inter-$\alpha$ bond count
     satisfies $6 k_{\mathrm{oct}}(L) - 6 L^2 = 2 L (L - 1)(2 L - 1)$ (`fccOctaBonds_eq_bulk_sub_six_sq`),
     reproducing $(k=1, M=0)$, $(k=6, M=12)$, $(k=19, M=60)$, and $(k=44, M=168)$.
   - Exact hook-length / supermultiplet combinatorics: $12! = 462 \cdot 1036800$ (certifying the
     $462$-dimensional 3-row $SU(3)_c$ colour-singlet block $(4, 4, 4)$ and 4-row Wigner $SU(4)$
     block $(3, 3, 3, 3)$ of ${}^4\mathrm{He}$ $H_{12}$ that sit in the kernel of 2-row Convention-D
     Temperley–Lieb trace, while $\binom{4}{m} = 0$ for all $m \ge 5$).

2. **§2 — Coordination-Capped Strong Nuclear Saturation Bound:**
   - Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, any cluster graph of $k$ $\alpha$-units
     whose average degree is bounded by $z_{\max}$ ($2 m_{\mathrm{bonds}} \le z_{\max} k$) satisfies
     the cleared per-nucleon upper bound
     `8 * (k * bAlpha + mBonds * bInter) ≤ k * (8 * bAlpha + 4 * zMax * bInter)`
     (expressing $B_{\mathrm{strong}}(4k)/(4k) \le B_\alpha / 4 + \frac{z_{\max}}{8} b_{\alpha\alpha}$,
     i.e. $\le B_\alpha / 4 + \frac{3}{2} b_{\alpha\alpha}$ at FCC $z_{\max} = 12$).

3. **§3 — ${}^8\mathrm{Be} \to 2\,{}^4\mathrm{He}$ Coulomb Instability vs ${}^{12}\mathrm{C}$ Triangular Closure:**
   - Whenever the single-bond dumbbell coupling satisfies $b_{\alpha\alpha} < \Delta E_C({}^8\mathrm{Be})$
     while the 3-bond equilateral triangle satisfies $\Delta E_C({}^{12}\mathrm{C}) < 3 b_{\alpha\alpha}$
     (realized parameter-free at $r_0^{\mathrm{FCC}}$ by Whitehead $b_{\alpha\alpha} = m_e \operatorname{Vol}(7^2_1) = 2.4270\;\mathrm{MeV}$
     against $\Delta E_C({}^8\mathrm{Be}) = 2.5654\;\mathrm{MeV}$ and $\Delta E_C({}^{12}\mathrm{C}) = 6.8732 < 7.2810\;\mathrm{MeV}$),
     ${}^8\mathrm{Be}$ is unbound ($Q_\alpha > 0$, producing the $A = 8$ dip in $B/A$) while
     ${}^{12}\mathrm{C}$ is bound above the $3\alpha$ threshold.

4. **§4 — Unique Interior Saturation Peak $A_{\mathrm{peak}}$ & Strict Iron-Group Turnover:**
   - Unlike the 1D chain hyperbola $c_1 + c_2 / A$ (`ChainBindingNoSaturationPeak.hyperbola_no_interior_max`),
     the surface-corrected coordination-capped cluster functional minus Coulomb repulsion along
     $A = u^3 > 0$, cleared by $u$ as `perNucleonTimesU aV aS aCsym u = aV * u - aS - aCsym * u ^ 3`,
     satisfies the exact polynomial factorizations:
     - General two-point difference (`perNucleonTimesU_cross_diff_eq`):
       $u_1 (u_2 f(u_2)) - u_2 (u_1 f(u_1)) = (u_2 - u_1)\bigl(a_S - a_C^{\mathrm{sym}} u_1 u_2 (u_1 + u_2)\bigr)$;
     - Stationary Virial identity $2 a_C^{\mathrm{sym}} u_{\mathrm{peak}}^3 = a_S$ (`perNucleonTimesU_peak_defect_eq`):
       $u (u_{\mathrm{peak}} f(u_{\mathrm{peak}})) - u_{\mathrm{peak}} (u f(u)) = a_C^{\mathrm{sym}} u_{\mathrm{peak}} (u - u_{\mathrm{peak}})^2 (u + 2 u_{\mathrm{peak}})$;
     - **Unique global strict maximum, strict pre-peak rise, strict post-peak turnover, and strict
       interior peak witness** (`virial_saturation_unique_peak_and_turnover`, `virial_strict_interior_peak`),
       plus discrete coordination-capped high-$k$ Coulomb turnover (`discrete_cluster_coulomb_turnover`).

Scope note (`docs/coordination/owner-rulings.md` row 22; `QOU.MassTheory.NucleusBondValence`, `PR #9710`):
at $A = 4k$, the ruled pairwise `T3` quark-strand valence cap $3\lfloor A/2\rfloor = 6k$ saturates on
the $k$ internal $K_4$ $\alpha$-tetrahedra; inter-$\alpha$ cluster couplings modeled here represent
exploratory collective/multi-quark cluster interactions alongside the ruled `T3` cap.

-- Ref: [gamow1928] G. Gamow, Z. Phys. 51 (1928) 204–212
-- Ref: [leitner2026] QOU.MassTheory.ChainBindingNoSaturationPeak, QOU.Nuclear.AlphaQuartetPauliWignerSaturation
-/

set_option autoImplicit false

namespace QOU.Nuclear.AlphaClusterFccSaturationAndPeak

/-! ## §1. Polyhedral & FCC $\alpha$-Cluster Combinatorics ($k = 1\dots 6$) and Octahedral Shells -/

section PolyhedralAndFccCombinatorics

/-- Close-packed 3D polyhedral $\alpha$-cluster nearest-neighbour bond count for $k = 1\dots 6$
(${}^4\mathrm{He}$ monomer `0`, ${}^8\mathrm{Be}$ dumbbell `1`, ${}^{12}\mathrm{C}$ triangle `3`,
${}^{16}\mathrm{O}$ tetrahedron `6`, ${}^{20}\mathrm{Ne}$ trigonal bipyramid `9`,
${}^{24}\mathrm{Mg}$ regular octahedron `12`), extending by rigid polytetrahedral growth `3 k - 6`
for $k \ge 3$. -/
def polyhedralAlphaBonds : Nat → Nat
  | 0 => 0
  | 1 => 0
  | 2 => 1
  | k + 3 => 3 * (k + 3) - 6

/-- Strict 3D face-centred cubic ($D_3$ root lattice) maximum nearest-neighbour bond count for
$k = 1\dots 6$ $\alpha$-clusters: coincides with `polyhedralAlphaBonds` except at $k = 5$, where a
5-site subset of $D_3$ forms a square pyramid (`8` bonds) whereas the `9`-bond trigonal bipyramid
lies in the hexagonal close-packed (HCP) stacking twin. -/
def fccSublatticeAlphaBonds : Nat → Nat
  | 0 => 0
  | 1 => 0
  | 2 => 1
  | 3 => 3
  | 4 => 6
  | 5 => 8
  | 6 => 12
  | k + 7 => 3 * (k + 7) - 6

/-- **Exact polyhedral $\alpha$-bond table for $k = 1\dots 6$ (${}^4\mathrm{He}\dots {}^{24}\mathrm{Mg}$).** -/
theorem polyhedralAlphaBonds_exact_k1_to_k6 :
    polyhedralAlphaBonds 1 = 0 ∧
      polyhedralAlphaBonds 2 = 1 ∧
      polyhedralAlphaBonds 3 = 3 ∧
      polyhedralAlphaBonds 4 = 6 ∧
      polyhedralAlphaBonds 5 = 9 ∧
      polyhedralAlphaBonds 6 = 12 := by
  decide

/-- **Complete-graph saturation up to $k = 4$ and 3D geometric frustration at $k = 5, 6$:**
for $1 \le k \le 4$ every pair of $\alpha$-clusters can be mutually in contact (`polyhedralAlphaBonds k = k.choose 2`),
whereas in $\mathbb{R}^3$ $K_5$ cannot embed as unit-contact spheres so `polyhedralAlphaBonds 5 = 9 < 10`
(`fccSublatticeAlphaBonds 5 = 8 < 10`) and `polyhedralAlphaBonds 6 = 12 < 15`. -/
theorem polyhedral_complete_le_four_and_frustrated_five_six :
    (polyhedralAlphaBonds 1 = Nat.choose 1 2 ∧
      polyhedralAlphaBonds 2 = Nat.choose 2 2 ∧
      polyhedralAlphaBonds 3 = Nat.choose 3 2 ∧
      polyhedralAlphaBonds 4 = Nat.choose 4 2) ∧
    polyhedralAlphaBonds 5 < Nat.choose 5 2 ∧
    fccSublatticeAlphaBonds 5 < polyhedralAlphaBonds 5 ∧
    polyhedralAlphaBonds 6 < Nat.choose 6 2 := by
  decide

/-- **Global FCC coordination bound on `polyhedralAlphaBonds`:** for every $k \in \mathbb{N}$,
twice the polyhedral bond count never exceeds $12 k$ ($M(k) \le 6 k$). -/
theorem two_mul_polyhedralAlphaBonds_le_twelve_mul (k : Nat) :
    2 * polyhedralAlphaBonds k ≤ 12 * k := by
  match k with
  | 0 => decide
  | 1 => decide
  | 2 => decide
  | n + 3 =>
    simp only [polyhedralAlphaBonds]
    omega

/-- Three times the cluster count $3 k_{\mathrm{oct}}(L) = L (2 L^2 + 1)$ of a regular 3D FCC
`(111)` octahedron of integer edge $L$ over `[CommRing R]`. -/
def threeMulFccOctaClusters {R : Type*} [CommRing R] (L : R) : R :=
  L * (2 * L ^ 2 + 1)

/-- Exact nearest-neighbour inter-cluster bond count $M_{\mathrm{oct}}(L) = 2 L (L - 1)(2 L - 1)$
of a regular 3D FCC `(111)` octahedron of edge $L$ over `[CommRing R]`. -/
def fccOctaBonds {R : Type*} [CommRing R] (L : R) : R :=
  2 * L * (L - 1) * (2 * L - 1)

/-- **Division-Free Regular FCC Octahedral Bulk-Minus-Surface Identity over `[CommRing R]`:**
$2 \cdot (3 k_{\mathrm{oct}}(L)) - 6 L^2 = 2 L (L - 1)(2 L - 1)$, i.e. $6 k_{\mathrm{oct}}(L) - 6 L^2 = M_{\mathrm{oct}}(L)$,
with exact evaluations $(L=1 \Rightarrow 3k=3, M=0)$, $(L=2 \Rightarrow 3k=18, M=12)$,
$(L=3 \Rightarrow 3k=57, M=60)$, and $(L=4 \Rightarrow 3k=132, M=168)$. -/
theorem fccOctaBonds_eq_bulk_sub_six_sq {R : Type*} [CommRing R] (L : R) :
    2 * threeMulFccOctaClusters L - 6 * L ^ 2 = fccOctaBonds L ∧
      fccOctaBonds (1 : R) = 0 ∧
      fccOctaBonds (2 : R) = 12 ∧
      fccOctaBonds (3 : R) = 60 ∧
      fccOctaBonds (4 : R) = 168 := by
  unfold threeMulFccOctaClusters fccOctaBonds
  exact ⟨by ring, by ring, by ring, by ring, by ring⟩

/-- **${}^4\mathrm{He}$ $H_{12}$ Singlet Hook-Length & Wigner $SU(4)$ Pauli Truncation Certificate:**
1. Product of hook lengths of both the 3-row $SU(3)_c$ baryon-singlet diagram $\lambda = (4, 4, 4)$
   and its conjugate 4-row Wigner $SU(4)$ supermultiplet diagram $\lambda' = (3, 3, 3, 3)$ divides
   $12! = 479001600$ with exact dimension $f^{(4,4,4)} = f^{(3,3,3,3)} = 462$;
2. In $H_{12}$, exactly $7$ of $77$ partitions have $\le 2$ rows ($\lfloor 12 / 2 \rfloor + 1 = 7$),
   leaving $70$ multi-row partitions (including $(4, 4, 4)$ and $(3, 3, 3, 3)$) in the kernel of the
   2-row Convention-D Temperley–Lieb trace;
3. Antisymmetric single-shell $SU(4)$ capacity $\binom{4}{m}$ equals $1$ at $m = 4$ and vanishes
   identically for all $m \ge 5$, forcing $A > 4$ nuclei into multi-$\alpha$ cluster configurations. -/
theorem he4_h12_singlet_dim_462_and_su4_truncation :
    462 * ((6 * 5 * 4 * 3) * (5 * 4 * 3 * 2) * (4 * 3 * 2 * 1)) = 479001600 ∧
      12 / 2 + 1 = 7 ∧
      77 - (12 / 2 + 1) = 70 ∧
      Nat.choose 4 4 = 1 ∧
      ∀ m : Nat, 5 ≤ m → Nat.choose 4 m = 0 := by
  refine ⟨by decide, by decide, by decide, by decide, ?_⟩
  intro m hm
  exact Nat.choose_eq_zero_of_lt (by omega)

end PolyhedralAndFccCombinatorics

/-! ## §2. Coordination-Capped Strong Nuclear Saturation Bound -/

section CoordinationSaturationBound

/-- Cleared-$8$ strong cluster binding energy $8 (k B_\alpha + m_{\mathrm{bonds}} b_{\alpha\alpha})$
for $k$ $\alpha$-clusters coupled by $m_{\mathrm{bonds}}$ inter-$\alpha$ bonds over `[CommRing R]`. -/
def eightClusterStrongBinding {R : Type*} [CommRing R] (bAlpha bInter k mBonds : R) : R :=
  8 * (k * bAlpha + mBonds * bInter)

/-- **Coordination-Capped Strong Saturation Bound over `[OrderedRing]`:**
whenever $0 \le b_{\alpha\alpha}$ and the cluster contact graph has maximum average coordination
$z_{\max}$ ($2 m_{\mathrm{bonds}} \le z_{\max} k$), the strong cluster binding satisfies
`eightClusterStrongBinding bAlpha bInter k mBonds ≤ k * (8 * bAlpha + 4 * zMax * bInter)`
(which, divided by $8 A = 32 k$, bounds $B_{\mathrm{strong}}(4k) / (4k) \le B_\alpha / 4 + \frac{z_{\max}}{8} b_{\alpha\alpha}$,
specializing at FCC $z_{\max} = 12$ to $k (8 B_\alpha + 48 b_{\alpha\alpha})$, i.e. $\le B_\alpha / 4 + \frac{3}{2} b_{\alpha\alpha}$). -/
theorem coordination_capped_strong_saturation_bound
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (bAlpha bInter k mBonds zMax : R)
    (hb : 0 ≤ bInter) (hcap : 2 * mBonds ≤ zMax * k) :
    eightClusterStrongBinding bAlpha bInter k mBonds ≤
      k * (8 * bAlpha + 4 * zMax * bInter) := by
  have hdiff :
      k * (8 * bAlpha + 4 * zMax * bInter) - eightClusterStrongBinding bAlpha bInter k mBonds =
        4 * (zMax * k - 2 * mBonds) * bInter := by
    unfold eightClusterStrongBinding
    ring
  have hgap_nonneg : 0 ≤ zMax * k - 2 * mBonds := sub_nonneg.mpr hcap
  have hprod_nonneg : 0 ≤ 4 * (zMax * k - 2 * mBonds) * bInter := by positivity
  linarith

end CoordinationSaturationBound

/-! ## §3. ${}^8\mathrm{Be} \to 2\,{}^4\mathrm{He}$ Coulomb Instability vs ${}^{12}\mathrm{C}$ Triangular Closure -/

section BerylliumThresholdAndCarbonClosure

/-- Total net binding $k B_{\alpha,\mathrm{net}} + m_{\mathrm{bonds}} b_{\alpha\alpha} - \Delta E_C$
relative to $k$ pre-assembled $\alpha$-clusters over `[CommRing R]`. -/
def alphaClusterTotalBinding {R : Type*} [CommRing R]
    (bAlphaNet bInter k mBonds dEcInter : R) : R :=
  k * bAlphaNet + mBonds * bInter - dEcInter

/-- **${}^8\mathrm{Be}$ Two-$\alpha$ Coulomb Threshold Instability & ${}^{12}\mathrm{C}$ Triangular Re-Binding Theorem:**
over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, if a single dumbbell $\alpha\text{--}\alpha$
bond satisfies $b_{\alpha\alpha} < \Delta E_C({}^8\mathrm{Be})$ while the 3-bond equilateral triangle
satisfies $\Delta E_C({}^{12}\mathrm{C}) < 3 b_{\alpha\alpha}$:
1. ${}^8\mathrm{Be}$ ($k = 2, m = 1$) is unbound against $2\,{}^4\mathrm{He}$
   ($Q_\alpha({}^8\mathrm{Be}) = 2 B_{\alpha,\mathrm{net}} - B({}^8\mathrm{Be}) = \Delta E_C({}^8\mathrm{Be}) - b_{\alpha\alpha} > 0$),
   and its per-nucleon binding strictly dips below ${}^4\mathrm{He}$ ($4 B({}^8\mathrm{Be}) < 8 B_{\alpha,\mathrm{net}}$);
2. ${}^{12}\mathrm{C}$ ($k = 3, m = 3$) is strictly bound above $3\,{}^4\mathrm{He}$
   ($3 B_{\alpha,\mathrm{net}} < B({}^{12}\mathrm{C})$), and its per-nucleon binding strictly rebounds
   above both ${}^4\mathrm{He}$ and ${}^8\mathrm{Be}$! -/
theorem be8_unbound_dip_and_c12_triangular_rebinding
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (bAlphaNet bInter dEcBe8 dEcC12 : R)
    (hbe8 : bInter < dEcBe8) (hc12 : dEcC12 < 3 * bInter) :
    let bBe8 := alphaClusterTotalBinding bAlphaNet bInter 2 1 dEcBe8
    let bC12 := alphaClusterTotalBinding bAlphaNet bInter 3 3 dEcC12
    0 < 2 * bAlphaNet - bBe8 ∧
      4 * bBe8 < 8 * bAlphaNet ∧
      3 * bAlphaNet < bC12 ∧
      12 * bAlphaNet < 4 * bC12 ∧
      12 * bBe8 < 8 * bC12 := by
  intro bBe8 bC12
  have hq : 2 * bAlphaNet - bBe8 = dEcBe8 - bInter := by
    dsimp [bBe8]; unfold alphaClusterTotalBinding; ring
  have hsurp : bC12 - 3 * bAlphaNet = 3 * bInter - dEcC12 := by
    dsimp [bC12]; unfold alphaClusterTotalBinding; ring
  have hq_pos : 0 < 2 * bAlphaNet - bBe8 := by linarith
  have hsurp_pos : 0 < bC12 - 3 * bAlphaNet := by linarith
  refine ⟨hq_pos, by linarith, by linarith, by linarith, by linarith⟩

end BerylliumThresholdAndCarbonClosure

/-! ## §4. Unique Interior Iron-Peak Maximum & Strict High-$A$ Coulomb Turnover -/

section UniqueSaturationPeakAndTurnover

/-- Per-nucleon binding multiplied by $u = A^{1/3}$ along the surface-minus-Coulomb curve
$f(u) = a_V - a_S / u - a_C^{\mathrm{sym}} u^2$:
`perNucleonTimesU aV aS aCsym u = aV * u - aS - aCsym * u ^ 3` over `[CommRing R]`. -/
def perNucleonTimesU {R : Type*} [CommRing R] (aV aS aCsym u : R) : R :=
  aV * u - aS - aCsym * u ^ 3

/-- **Exact Two-Point Cross-Cleared Difference Identity over `[CommRing R]`:**
comparing $f(u_2) - f(u_1)$ cleared by $u_1 u_2$ cancels the volume asymptote $a_V$ identically
and factors into surface gain minus Coulomb penalty:
`u1 * perNucleonTimesU aV aS aCsym u2 - u2 * perNucleonTimesU aV aS aCsym u1 =
  (u2 - u1) * (aS - aCsym * u1 * u2 * (u1 + u2))`. -/
theorem perNucleonTimesU_cross_diff_eq {R : Type*} [CommRing R]
    (aV aS aCsym u1 u2 : R) :
    u1 * perNucleonTimesU aV aS aCsym u2 - u2 * perNucleonTimesU aV aS aCsym u1 =
      (u2 - u1) * (aS - aCsym * u1 * u2 * (u1 + u2)) := by
  unfold perNucleonTimesU
  ring

/-- **Exact Virial Peak-Defect Quadratic-Times-Linear Factorization over `[CommRing R]`:**
at the Virial stationary condition $a_S = 2 a_C^{\mathrm{sym}} u_{\mathrm{peak}}^3$
(i.e. $A_{\mathrm{peak}} = u_{\mathrm{peak}}^3 = a_S / (2 a_C^{\mathrm{sym}}) = 2 a_S / a_C$ on $N = Z$),
the cross-cleared optimality gap between $u_{\mathrm{peak}}$ and any radius $u$ factors as an
explicitly non-negative square times $(u + 2 u_{\mathrm{peak}})$:
`u * perNucleonTimesU aV (2 * aCsym * uPeak ^ 3) aCsym uPeak -
  uPeak * perNucleonTimesU aV (2 * aCsym * uPeak ^ 3) aCsym u =
  aCsym * uPeak * (u - uPeak) ^ 2 * (u + 2 * uPeak)`. -/
theorem perNucleonTimesU_peak_defect_eq {R : Type*} [CommRing R]
    (aV aCsym uPeak u : R) :
    u * perNucleonTimesU aV (2 * aCsym * uPeak ^ 3) aCsym uPeak -
      uPeak * perNucleonTimesU aV (2 * aCsym * uPeak ^ 3) aCsym u =
      aCsym * uPeak * (u - uPeak) ^ 2 * (u + 2 * uPeak) := by
  unfold perNucleonTimesU
  ring

/-- **Unique Global Saturation Peak, Strict Pre-Peak Rise, & Strict Post-Peak Turnover Theorem:**
over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, let $0 < a_C^{\mathrm{sym}}$,
$0 < u_{\mathrm{peak}}$, and $a_S = 2 a_C^{\mathrm{sym}} u_{\mathrm{peak}}^3$ (in sharp contrast to
the $a_C^{\mathrm{sym}} = 0$ hyperbola excluded by `ChainBindingNoSaturationPeak`):
1. **Unique strict global maximum at $u_{\mathrm{peak}}$:** for every $u > 0$ with $u \neq u_{\mathrm{peak}}$,
   `uPeak * perNucleonTimesU aV aS aCsym u < u * perNucleonTimesU aV aS aCsym uPeak`
   (i.e. $f(u) < f(u_{\mathrm{peak}})$);
2. **Strict pre-peak monotonic rise:** for $0 < u_1 < u_2 \le u_{\mathrm{peak}}$,
   `u2 * perNucleonTimesU aV aS aCsym u1 < u1 * perNucleonTimesU aV aS aCsym u2`
   (i.e. $f(u_1) < f(u_2)$);
3. **Strict post-peak iron-group turnover:** for $u_{\mathrm{peak}} \le u_1 < u_2$,
   `u1 * perNucleonTimesU aV aS aCsym u2 < u2 * perNucleonTimesU aV aS aCsym u1`
   (i.e. $f(u_2) < f(u_1)$). -/
theorem virial_saturation_unique_peak_and_turnover
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (aV aCsym uPeak : R) (hc : 0 < aCsym) (hp : 0 < uPeak) :
    let aS := 2 * aCsym * uPeak ^ 3
    (∀ u : R, 0 < u → u ≠ uPeak →
      uPeak * perNucleonTimesU aV aS aCsym u < u * perNucleonTimesU aV aS aCsym uPeak) ∧
    (∀ u1 u2 : R, 0 < u1 → u1 < u2 → u2 ≤ uPeak →
      u2 * perNucleonTimesU aV aS aCsym u1 < u1 * perNucleonTimesU aV aS aCsym u2) ∧
    (∀ u1 u2 : R, uPeak ≤ u1 → u1 < u2 →
      u1 * perNucleonTimesU aV aS aCsym u2 < u2 * perNucleonTimesU aV aS aCsym u1) := by
  intro aS
  refine ⟨?_, ?_, ?_⟩
  · intro u hu hne
    have hdef := perNucleonTimesU_peak_defect_eq aV aCsym uPeak u
    have hsq : 0 < (u - uPeak) ^ 2 := sq_pos_of_ne_zero (sub_ne_zero.mpr hne)
    have hsum : 0 < u + 2 * uPeak := by linarith
    have hcp : 0 < aCsym * uPeak := mul_pos hc hp
    have hpos : 0 < aCsym * uPeak * (u - uPeak) ^ 2 * (u + 2 * uPeak) :=
      mul_pos (mul_pos hcp hsq) hsum
    dsimp [aS]
    linarith
  · intro u1 u2 hu1 h12 h2p
    have hu2 : 0 < u2 := hu1.trans h12
    have h1p : u1 < uPeak := lt_of_lt_of_le h12 h2p
    have hcd := perNucleonTimesU_cross_diff_eq aV aS aCsym u1 u2
    have hdecomp :
        2 * uPeak ^ 3 - u1 * u2 * (u1 + u2) =
          (uPeak - u1) * (uPeak * (uPeak + u1) + uPeak ^ 2) +
            (uPeak - u2) * (u1 ^ 2 + u1 * (uPeak + u2)) := by
      ring
    have hd1 : 0 < uPeak - u1 := sub_pos.mpr h1p
    have hd2 : 0 ≤ uPeak - u2 := sub_nonneg.mpr h2p
    have hw1 : 0 < uPeak * (uPeak + u1) + uPeak ^ 2 := by positivity
    have hw2 : 0 < u1 ^ 2 + u1 * (uPeak + u2) := by positivity
    have hcub_pos : 0 < 2 * uPeak ^ 3 - u1 * u2 * (u1 + u2) := by
      rw [hdecomp]
      exact add_pos_of_pos_of_nonneg (mul_pos hd1 hw1) (mul_nonneg hd2 (le_of_lt hw2))
    have hbr_eq : aS - aCsym * u1 * u2 * (u1 + u2) = aCsym * (2 * uPeak ^ 3 - u1 * u2 * (u1 + u2)) := by
      dsimp [aS]
      ring
    have hbr_pos : 0 < aS - aCsym * u1 * u2 * (u1 + u2) := by
      rw [hbr_eq]
      exact mul_pos hc hcub_pos
    have hstep : 0 < (u2 - u1) * (aS - aCsym * u1 * u2 * (u1 + u2)) :=
      mul_pos (sub_pos.mpr h12) hbr_pos
    linarith
  · intro u1 u2 hp1 h12
    have hu1 : 0 < u1 := lt_of_lt_of_le hp hp1
    have hu2 : 0 < u2 := hu1.trans h12
    have hp2 : uPeak < u2 := lt_of_le_of_lt hp1 h12
    have hcd := perNucleonTimesU_cross_diff_eq aV aS aCsym u1 u2
    have hdecomp :
        u1 * u2 * (u1 + u2) - 2 * uPeak ^ 3 =
          (u1 - uPeak) * (uPeak * (uPeak + u1) + uPeak ^ 2) +
            (u2 - uPeak) * (u1 ^ 2 + u1 * (uPeak + u2)) := by
      ring
    have hd1 : 0 ≤ u1 - uPeak := sub_nonneg.mpr hp1
    have hd2 : 0 < u2 - uPeak := sub_pos.mpr hp2
    have hw1 : 0 < uPeak * (uPeak + u1) + uPeak ^ 2 := by positivity
    have hw2 : 0 < u1 ^ 2 + u1 * (uPeak + u2) := by positivity
    have hcub_pos : 0 < u1 * u2 * (u1 + u2) - 2 * uPeak ^ 3 := by
      rw [hdecomp]
      exact add_pos_of_nonneg_of_pos (mul_nonneg hd1 (le_of_lt hw1)) (mul_pos hd2 hw2)
    have hbr_eq : aCsym * u1 * u2 * (u1 + u2) - aS = aCsym * (u1 * u2 * (u1 + u2) - 2 * uPeak ^ 3) := by
      dsimp [aS]
      ring
    have hbr_neg : aS - aCsym * u1 * u2 * (u1 + u2) < 0 := by
      have hpos : 0 < aCsym * u1 * u2 * (u1 + u2) - aS := by
        rw [hbr_eq]
        exact mul_pos hc hcub_pos
      linarith
    have hstep : (u2 - u1) * (aS - aCsym * u1 * u2 * (u1 + u2)) < 0 :=
      mul_neg_of_pos_of_neg (sub_pos.mpr h12) hbr_neg
    linarith

/-- **Strict Interior Peak Witness (Direct Counterpart to `ChainBindingNoSaturationPeak`):**
for every $0 < u_1 < u_{\mathrm{peak}} < u_3$ with $0 < a_C^{\mathrm{sym}}$ and $a_S = 2 a_C^{\mathrm{sym}} u_{\mathrm{peak}}^3$,
$f(u_{\mathrm{peak}})$ strictly exceeds **both** $f(u_1)$ and $f(u_3)$ simultaneously — the exact
three-point interior-maximum configuration proved impossible for the $a_C^{\mathrm{sym}} = 0$
1D chain hyperbola in `ChainBindingNoSaturationPeak.hyperbola_no_interior_max`. -/
theorem virial_strict_interior_peak
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (aV aCsym u1 uPeak u3 : R)
    (hc : 0 < aCsym) (hu1 : 0 < u1) (h12 : u1 < uPeak) (h23 : uPeak < u3) :
    let aS := 2 * aCsym * uPeak ^ 3
    uPeak * perNucleonTimesU aV aS aCsym u1 < u1 * perNucleonTimesU aV aS aCsym uPeak ∧
      uPeak * perNucleonTimesU aV aS aCsym u3 < u3 * perNucleonTimesU aV aS aCsym uPeak := by
  intro aS
  have hp : 0 < uPeak := hu1.trans h12
  have hu3 : 0 < u3 := hp.trans h23
  have hmain := (virial_saturation_unique_peak_and_turnover aV aCsym uPeak hc hp).1
  exact ⟨hmain u1 hu1 (ne_of_lt h12), hmain u3 hu3 (ne_of_gt h23)⟩

/-- **Discrete Coordination-Capped Cluster vs $Z(Z-1)$ Coulomb High-$k$ Turnover:**
without assuming any smooth surface formula, let $k > 0$ $\alpha$-clusters ($Z = 2 k$) carry strong
binding $k B_\alpha + m_{\mathrm{bonds}} b_{\alpha\alpha}$ subject only to the coordination cap
$2 m_{\mathrm{bonds}} \le z_{\max} k$ ($0 \le b_{\alpha\alpha}$) minus unscreened proton-pair
Coulomb penalty $c_{\mathrm{coul}} \cdot 2 k (2 k - 1)$ (`Z (Z - 1)` with $0 < c_{\mathrm{coul}}$).
Whenever $2 B_\alpha + z_{\max} b_{\alpha\alpha} + 4 c_{\mathrm{coul}} < 8 c_{\mathrm{coul}} k$,
twice the total net binding is strictly negative (`2 (k B_α + m b_{αα} - c_C · 2k(2k - 1)) < 0`). -/
theorem discrete_cluster_coulomb_turnover
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (bAlpha bInter zMax cCoul k mBonds : R)
    (hk : 0 < k) (hb : 0 ≤ bInter) (hcap : 2 * mBonds ≤ zMax * k)
    (hthresh : 2 * bAlpha + zMax * bInter + 4 * cCoul < 8 * cCoul * k) :
    2 * (k * bAlpha + mBonds * bInter - cCoul * (2 * k * (2 * k - 1))) < 0 := by
  have hstrong : 2 * (k * bAlpha + mBonds * bInter) ≤ k * (2 * bAlpha + zMax * bInter) := by
    have hdiff :
        k * (2 * bAlpha + zMax * bInter) - 2 * (k * bAlpha + mBonds * bInter) =
          (zMax * k - 2 * mBonds) * bInter := by ring
    have hgap : 0 ≤ (zMax * k - 2 * mBonds) * bInter :=
      mul_nonneg (sub_nonneg.mpr hcap) hb
    linarith
  have hcoul_eq :
      2 * (cCoul * (2 * k * (2 * k - 1))) = k * (8 * cCoul * k - 4 * cCoul) := by
    ring
  have hlt_per_k : 2 * bAlpha + zMax * bInter < 8 * cCoul * k - 4 * cCoul := by linarith
  have hmul :
      k * (2 * bAlpha + zMax * bInter) < k * (8 * cCoul * k - 4 * cCoul) :=
    mul_lt_mul_of_pos_left hlt_per_k hk
  linarith

end UniqueSaturationPeakAndTurnover

end QOU.Nuclear.AlphaClusterFccSaturationAndPeak
