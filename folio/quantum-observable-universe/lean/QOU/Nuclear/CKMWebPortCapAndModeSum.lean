/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.Order.Ring.Pow
import Mathlib.Data.Fintype.Perm
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Cautis–Kamnitzer–Morrison `𝔰𝔩₃` Web Port-Cap Theorem, `S₃`/`S₄` Invariance, & 3D Orbital Mode Sum

Pure commutative-ring, matrix, formal-power-series, and ordered-ring formalisation
(the `cap3Strand` port-sharing factor `min(1, 3·deg⁻¹)` uses `Ring.inverse` over an ordered
commutative ring; owner ruling 2026-12-07: no fractions) (`0 sorry`,
`0` custom axioms, `0` `ℝ`/`ℂ` imports, `outside boundary == 0`) proving:

1. **§1. Cautis–Kamnitzer–Morrison (`CKM 2014`) `𝔰𝔩₃` Web Valence & Port-Cap Theorem:**
   Resolves the factor-of-2 relation between the 3-port colour-singlet baryon ket cap (`3⌊A/2⌋`)
   and the 6-port baryon density-operator cap (`3A`):
   - A colour-singlet baryon state ket `|B⟩ ∈ Inv_{𝔰𝔩₃}(V^⊗3)` is a trivalent `(0, 3)`-web with
     `3` boundary ports (`A` nodes joined pairwise have handshaking bound `⌊3A / 2⌋`, and `3⌊A / 2⌋`
     full 3-strand colour tubes).
   - A baryon density / observable operator `ρ_B = |B⟩⟨B| ∈ End_{𝔰𝔩₃}(V^⊗3)` is a `(3, 3)`-web with
     `6 = 2 × 3` boundary ports, both `𝔰𝔩₃` colour-neutral (`(out - in) ≡ 0 (mod 3)`), so `A`
     density-operator nodes have handshaking cap `(6A) / 2 = 3A` internal strand pairs — matching
     the `3A` up-tetrahedron / bond saturation count and saturating all `6` ports per nucleon at
     `A = 4` (`K₄` degree `3 × 2 = 6`, whereas `K₅` degree `4 × 2 = 8 > 6` is excluded).

2. **§2. CKM Elliptic `𝔰𝔩₃` Web Reduction Identities Over `[CommRing R]`:**
   Constructs concrete `[CommRing R]` matrix evaluations on `Fin 3` and `Fin 3 × Fin 3` for any
   invertible `q` (`q * q_inv = 1`, `[2]_q = q + q_inv`, `[3]_q = q² + 1 + q_inv²`) proving:
   - `[2]_q² - [3]_q = 1` (`[2]_q² = [3]_q + 1`),
   - **Tadpole = `0`** (`ckmTadpoleTrace_eq_zero`: `q`-weighted trace of off-diagonal Chevalley
     generators vanishes identically),
   - **Circle = `[3]_q`** (`ckmCircleTrace_eq_qThree`),
   - **Bigon = `[2]_q`** (`ckmBigonGen_sq`: `(U_mer)² = [2]_q • U_mer`, and closed `Θ`-web
     `[2]_q [3]_q`),
   - **Square reduction (`square = idParallel + cupCapMeridian`):** concrete `9 × 9` cup-cap
     operator satisfying `E² = [3]_q • E` whose double-cap contraction evaluates
     `idParallel + cupCapMeridian` to `[3]_q + [3]_q² = [2]_q² [3]_q` (matching two-bigon reduction
     of the capped square).

3. **§3. Morrison–Peters–Snyder (`MPS 2017`) `S₃` / `S₄` Permutation Invariance:**
   Proves `|S₃| = 6` and `|S₄| = 24` (contrasting with `6! × 2 = 1,440` sequential 1D braid-word
   bond orderings on `K₄`), establishes exact `S₃` and `S₄` vertex-permutation invariance of the
   spherical `K₃` and `K₄` web evaluations for every symmetric pairwise interaction over
   `[CommRing R]`, and proves `det(I_A + P_σᵀ M P_σ) = det(I_A + M)` for all `σ ∈ Perm (Fin A)`.

4. **§4. Exact 3D Orbital Mode-Sum Moment `Li_{-2}(p)` & Proton-`q₀` Multiplier `ℳ₁`:**
   - Finite-`N` polynomial identity over `[CommRing R]`:
     `(1 - p)³ ∑_{n=1}^N n² p^n = p(1 + p) - p^{N+1}((N + 1)² - (2N² + 2N - 1)p + N² p²)`.
   - All-orders formal power-series identity in `PowerSeries ℚ`:
     `(1 - X)³ ∑_{n≥1} n² X^n = X(1 + X)` and
     `∑_{n≥1} n² X^n = X(1 + X) · ∑_{k≥0} ((k + 1)(k + 2) / 2) X^k`.
   - Closed-form specialization at `p = q⁻¹` (`ħ_q = 1 - q⁻¹`):
     `ℳ₁(q) := q · Li_{-2}(q⁻¹) = (1 + q⁻¹) / ħ_q³`, with certified rational bounds
     `1954 < ℳ₁(q) < 1955` and `1760 < Li_{-2}(q⁻¹) < 1761` for
     `1109978 ≤ 10⁶ q ≤ 1109979`, over any strict ordered commutative ring with `q` and `ħ_q`
     units (§7c: `/` and `⁻¹` are `Ring.inverse`).

-- Ref: [cautis-kamnitzer-morrison2014] S. Cautis, J. Kamnitzer, S. Morrison, Math. Ann. 360 (2014) 351–390.
-- Ref: [morrison-peters-snyder2017] S. Morrison, E. Peters, N. Snyder, Selecta Math. 23 (2017) 817–868.
-- Ref: [bressler-nest-tsygan2002a] P. Bressler, R. Nest, B. Tsygan, Adv. Math. 167 (2002) 1–25.
-/

set_option autoImplicit false

namespace QOU.Nuclear.CKMWebPortCapAndModeSum

open Finset Matrix

/-! ## §1. CKM `𝔰𝔩₃` Web Boundary Valence & Ket `(0, 3)` vs. Density `(3, 3)` Port Cap -/

section PortCap

/-- Boundary strand valence `(inPorts, outPorts)` of a fundamental `𝔰𝔩₃` web. -/
structure BoundaryWebValence where
  /-- Number of incoming fundamental `V` boundary strands (bra ports). -/
  inPorts : ℕ
  /-- Number of outgoing fundamental `V` boundary strands (ket ports). -/
  outPorts : ℕ
  deriving DecidableEq, Repr

/-- Total boundary port valence `inPorts + outPorts` available for inter-baryon strand pairing. -/
def BoundaryWebValence.totalPorts (w : BoundaryWebValence) : ℕ :=
  w.inPorts + w.outPorts

/-- An `𝔰𝔩₃` web is colour-singlet admissible iff `outPorts - inPorts ≡ 0 (mod 3)`. -/
def BoundaryWebValence.isSl3ColourNeutral (w : BoundaryWebValence) : Prop :=
  ((w.outPorts : ℤ) - (w.inPorts : ℤ)) % 3 = 0

/-- Colour-singlet baryon state ket `|B⟩ ∈ Inv_{𝔰𝔩₃}(V^⊗3)`: a trivalent `(0, 3)`-web. -/
def baryonKetWeb : BoundaryWebValence :=
  ⟨0, 3⟩

/-- Baryon density / observable operator `ρ_B = |B⟩⟨B| ∈ End_{𝔰𝔩₃}(V^⊗3)`: a `(3, 3)`-web. -/
def baryonDensityWeb : BoundaryWebValence :=
  ⟨3, 3⟩

/-- Pairwise handshaking strand cap `⌊(totalPorts · A) / 2⌋` across `A` identical web nodes. -/
def pairwiseHandshakeCap (w : BoundaryWebValence) (A : ℕ) : ℕ :=
  (w.totalPorts * A) / 2

/-- Full 3-strand colour-tube pairing cap `3 ⌊A / 2⌋` for `A` baryon ket `(0, 3)`-webs. -/
def ketColourTubeCap (A : ℕ) : ℕ :=
  3 * (A / 2)

/-- **CKM `(0, 3)` Ket vs. `(3, 3)` Density-Operator Port-Cap Theorem
(`ckm_ket_vs_density_port_cap`).**
1. `baryonKetWeb` has `3` boundary ports and `baryonDensityWeb` has `6 = 2 × 3` boundary ports.
2. Both `(0, 3)` and `(3, 3)` satisfy `𝔰𝔩₃` colour neutrality (`(out - in) % 3 = 0`).
3. Across `A` baryons, `baryonKetWeb` has handshaking bound `(3A) / 2` (bounding `3⌊A/2⌋` colour
   tubes), whereas `baryonDensityWeb` has exact handshaking cap `(6A) / 2 = 3A` internal strand
   pairs — matching the `3A` up-tetrahedron / bond saturation count!
4. On the complete graph `K_A` where each inter-baryon bond consumes one bra+ket strand pair
   (`2` ports at each endpoint, `2(A - 1)` ports per nucleon), `A ∈ {2, 3, 4}` satisfies
   `2(A - 1) ≤ 6` with exact `6 = 6` port saturation at `A = 4` (`⁴He` `K₄`), while `A = 5` (`K₅`)
   requires `2(5 - 1) = 8 > 6` ports and is excluded. -/
theorem ckm_ket_vs_density_port_cap (A : ℕ) :
    baryonKetWeb.totalPorts = 3 ∧
      baryonDensityWeb.totalPorts = 6 ∧
      baryonDensityWeb.totalPorts = 2 * baryonKetWeb.totalPorts ∧
      baryonKetWeb.isSl3ColourNeutral ∧
      baryonDensityWeb.isSl3ColourNeutral ∧
      ketColourTubeCap A ≤ pairwiseHandshakeCap baryonKetWeb A ∧
      pairwiseHandshakeCap baryonDensityWeb A = 3 * A ∧
      2 * (4 - 1) = baryonDensityWeb.totalPorts ∧
      baryonDensityWeb.totalPorts < 2 * (5 - 1) := by
  refine ⟨rfl, rfl, rfl, ?_, ?_, ?_, ?_, rfl, by decide⟩
  · norm_num [BoundaryWebValence.isSl3ColourNeutral, baryonKetWeb]
  · norm_num [BoundaryWebValence.isSl3ColourNeutral, baryonDensityWeb]
  · dsimp [ketColourTubeCap, pairwiseHandshakeCap, baryonKetWeb, BoundaryWebValence.totalPorts]
    omega
  · dsimp [pairwiseHandshakeCap, baryonDensityWeb, BoundaryWebValence.totalPorts]
    omega

/-- Total site-incident port weight `∑_i ∑_j W_{i,j}` across `A` baryon nodes. -/
def siteIncidentSum {R : Type*} [CommRing R] {A : ℕ} (W : Matrix (Fin A) (Fin A) R) : R :=
  ∑ i : Fin A, ∑ j : Fin A, W i j

/-- Sum over unordered inter-baryon bonds `∑_i ∑_{j > i} W_{i,j}` (`i < j`). -/
def unorderedBondSum {R : Type*} [CommRing R] {A : ℕ} (W : Matrix (Fin A) (Fin A) R) : R :=
  ∑ i : Fin A, ∑ j ∈ Finset.univ.filter (fun j : Fin A => i < j), W i j

/-- **Exact `[CommRing R]` Handshaking Identity (`siteIncidentSum_eq_two_mul_unorderedBondSum`).**
For every symmetric zero-diagonal `A × A` bond matrix `W` over `[CommRing R]`,
`siteIncidentSum W = 2 * unorderedBondSum W`. -/
theorem siteIncidentSum_eq_two_mul_unorderedBondSum
    {R : Type*} [CommRing R] {A : ℕ} (W : Matrix (Fin A) (Fin A) R)
    (hSym : ∀ i j : Fin A, W i j = W j i)
    (hDiag : ∀ i : Fin A, W i i = 0) :
    siteIncidentSum W = 2 * unorderedBondSum W := by
  unfold siteIncidentSum unorderedBondSum
  have hsplit : ∀ i : Fin A,
      (∑ j : Fin A, W i j) =
        (∑ j ∈ Finset.univ.filter (fun j : Fin A => j < i), W i j) +
        (∑ j ∈ Finset.univ.filter (fun j : Fin A => i < j), W i j) := by
    intro i
    have huniv : (Finset.univ : Finset (Fin A)) =
        insert i ((Finset.univ.filter (fun j : Fin A => j < i)) ∪
          (Finset.univ.filter (fun j : Fin A => i < j))) := by
      ext j
      simp only [Finset.mem_univ, Finset.mem_insert, Finset.mem_union, Finset.mem_filter,
        true_and, true_iff]
      rcases lt_trichotomy j i with hlt | rfl | hgt
      · exact Or.inr (Or.inl hlt)
      · exact Or.inl rfl
      · exact Or.inr (Or.inr hgt)
    have hnotmem : i ∉ (Finset.univ.filter (fun j : Fin A => j < i)) ∪
        (Finset.univ.filter (fun j : Fin A => i < j)) := by
      simp
    have hdisj : Disjoint (Finset.univ.filter (fun j : Fin A => j < i))
        (Finset.univ.filter (fun j : Fin A => i < j)) := by
      rw [Finset.disjoint_left]
      intro j hj1 hj2
      simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hj1 hj2
      exact lt_asymm hj1 hj2
    conv_lhs => rw [huniv]
    rw [Finset.sum_insert hnotmem, hDiag i, zero_add, Finset.sum_union hdisj]
  simp_rw [hsplit, Finset.sum_add_distrib]
  have hswap :
      (∑ i : Fin A, ∑ j ∈ Finset.univ.filter (fun j : Fin A => j < i), W i j) =
        ∑ i : Fin A, ∑ j ∈ Finset.univ.filter (fun j : Fin A => i < j), W i j := by
    calc (∑ i : Fin A, ∑ j ∈ Finset.univ.filter (fun j : Fin A => j < i), W i j)
        = ∑ i : Fin A, ∑ j : Fin A, if j < i then W i j else 0 := by
            refine Finset.sum_congr rfl fun i _ => ?_
            rw [Finset.sum_filter]
      _ = ∑ j : Fin A, ∑ i : Fin A, if j < i then W i j else 0 := Finset.sum_comm
      _ = ∑ j : Fin A, ∑ i : Fin A, if j < i then W j i else 0 := by
            refine Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun i _ => ?_
            rw [hSym i j]
      _ = ∑ i : Fin A, ∑ j ∈ Finset.univ.filter (fun j : Fin A => i < j), W i j := by
            refine Finset.sum_congr rfl fun i _ => ?_
            rw [← Finset.sum_filter]
  rw [hswap]
  ring

/-- Vertex port-sharing factor `cap3Strand(d) := min(1, 3 · d⁻¹)` (`1` when `d ≤ 0`) from the `3`
conjugate `(ket, bra)` strand-pair ports of a CKM `(3, 3)` baryon density operator. The inverse is
`Ring.inverse`, so the definition lives over an ordered commutative ring; over a field it is
`min(1, 3/d)` (`cap3Strand_eq_div`). -/
noncomputable def cap3Strand {K : Type*} [CommRing K] [LinearOrder K] (deg : K) : K :=
  if deg ≤ 0 then 1 else min 1 (3 * Ring.inverse deg)

section CapInverse

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- A positive unit has a positive inverse. -/
theorem ring_inverse_pos {d : K} (hu : IsUnit d) (hd : 0 < d) : 0 < Ring.inverse d := by
  have e : d * Ring.inverse d = 1 := Ring.mul_inverse_cancel d hu
  by_contra h
  push_neg at h
  have : d * Ring.inverse d ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hd.le h
  rw [e] at this
  exact absurd this (not_le.mpr one_pos)

/-- `1 ≤ c · d⁻¹` when `0 < d ≤ c` and `d` is a unit. -/
theorem one_le_mul_inverse {c d : K} (hu : IsUnit d) (hd : 0 < d) (hdc : d ≤ c) :
    1 ≤ c * Ring.inverse d := by
  have e : d * Ring.inverse d = 1 := Ring.mul_inverse_cancel d hu
  have hi := ring_inverse_pos hu hd
  nlinarith

/-- `c · d⁻¹ < 1` when `0 ≤ c < d` and `d` is a unit. -/
theorem mul_inverse_lt_one {c d : K} (hu : IsUnit d) (hd : 0 < d) (hcd : c < d) :
    c * Ring.inverse d < 1 := by
  have e : d * Ring.inverse d = 1 := Ring.mul_inverse_cancel d hu
  have hi := ring_inverse_pos hu hd
  nlinarith

end CapInverse

/-- Over a field, `cap3Strand d = min(1, 3/d)` for `d > 0`. -/
theorem cap3Strand_eq_div {K : Type*} [Field K] [LinearOrder K] {deg : K} (hd : ¬ deg ≤ 0) :
    cap3Strand deg = min 1 (3 / deg) := by
  rw [cap3Strand, if_neg hd, Ring.inverse_eq_inv', div_eq_mul_inv]

/-- For every nonnegative degree `deg ≥ 0`, `deg * cap3Strand(deg) ≤ 3`. -/
theorem mul_cap3Strand_le_three
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {deg : K} (hdeg : 0 ≤ deg) :
    deg * cap3Strand deg ≤ 3 := by
  unfold cap3Strand
  split_ifs with h0
  · have hdeg0 : deg = 0 := le_antisymm h0 hdeg
    rw [hdeg0]
    norm_num
  · push_neg at h0
    have hmin : min (1 : K) (3 * Ring.inverse deg) ≤ 3 * Ring.inverse deg := min_le_right _ _
    have hmul : deg * min (1 : K) (3 * Ring.inverse deg) ≤ deg * (3 * Ring.inverse deg) :=
      mul_le_mul_of_nonneg_left hmin (le_of_lt h0)
    by_cases hu : IsUnit deg
    · have hcancel : deg * (3 * Ring.inverse deg) = 3 := by
        rw [mul_left_comm, Ring.mul_inverse_cancel _ hu, mul_one]
      linarith
    · rw [Ring.inverse_non_unit _ hu, mul_zero, min_eq_right zero_le_one, mul_zero]
      norm_num

/-- **CKM `(3, 3)` Discharge of the `3A` Port-Cap Premise
(`ckm_discharges_three_strand_port_cap`).**
Over any strict ordered field `K`:
1. (**Single-strand port budget `≤ 6` per `(3, 3)` baryon density node**): if `W` is symmetric
   zero-diagonal and `∑_j W i j ≤ 6` for every nucleon `i : Fin A`, then
   `unorderedBondSum W ≤ 3 * (A : K)`.
2. (**Conjugate strand-pair port-sharing `cap_v = min(1, 3 / deg(v))`**): for any symmetric
   zero-diagonal nonnegative adjacency matrix `Adj` (`deg i := ∑_j Adj i j ≥ 0`) and any effective
   bond matrix `W_eff` with `2 · W_eff i j ≤ Adj i j * (cap3Strand (deg i) + cap3Strand (deg j))`
   (the arithmetic mean, cleared of its denominator)
   (including `Adj i j * min (cap_i) (cap_j)` and geometric-mean `Adj i j * √(cap_i cap_j)`),
   `unorderedBondSum W_eff ≤ 3 * (A : K)`, directly discharging `hE : E_eff ≤ 3 * A` in
   `ThreeDimTetrahedralVsOneDimChainSaturation.threeDimTetrahedralCluster_saturation`! -/
theorem ckm_discharges_three_strand_port_cap
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {A : ℕ} :
    (∀ (W : Matrix (Fin A) (Fin A) K),
      (∀ i j, W i j = W j i) → (∀ i, W i i = 0) →
      (∀ i, ∑ j : Fin A, W i j ≤ (baryonDensityWeb.totalPorts : K)) →
      unorderedBondSum W ≤ 3 * (A : K)) ∧
    (∀ (Adj W_eff : Matrix (Fin A) (Fin A) K),
      (∀ i j, Adj i j = Adj j i) → (∀ i, Adj i i = 0) → (∀ i j, 0 ≤ Adj i j) →
      (∀ i j, W_eff i j = W_eff j i) → (∀ i, W_eff i i = 0) →
      (∀ i j, 2 * W_eff i j ≤
        Adj i j * (cap3Strand (∑ k, Adj i k) + cap3Strand (∑ k, Adj j k))) →
      unorderedBondSum W_eff ≤ 3 * (A : K)) := by
  refine ⟨?_, ?_⟩
  · intro W hSym hDiag hCap
    have h2 := siteIncidentSum_eq_two_mul_unorderedBondSum W hSym hDiag
    have hsum : siteIncidentSum W ≤ ∑ _i : Fin A, (6 : K) := by
      unfold siteIncidentSum
      refine Finset.sum_le_sum fun i _ => ?_
      simpa [baryonDensityWeb, BoundaryWebValence.totalPorts] using hCap i
    have hconst : (∑ _i : Fin A, (6 : K)) = 6 * (A : K) := by
      simp [Finset.sum_const, Fintype.card_fin, nsmul_eq_mul, mul_comm]
    linarith
  · intro Adj W_eff hAdjSym hAdjDiag hAdjNN hWSym hWDiag hWDom
    let deg : Fin A → K := fun i => ∑ k : Fin A, Adj i k
    have hdegNN : ∀ i, 0 ≤ deg i := fun i =>
      Finset.sum_nonneg fun k _ => hAdjNN i k
    have h2W := siteIncidentSum_eq_two_mul_unorderedBondSum W_eff hWSym hWDiag
    have hdom_sum : 2 * siteIncidentSum W_eff ≤
        ∑ i : Fin A, ∑ j : Fin A, Adj i j * (cap3Strand (deg i) + cap3Strand (deg j)) := by
      unfold siteIncidentSum
      rw [Finset.mul_sum]
      exact Finset.sum_le_sum fun i _ => by
        rw [Finset.mul_sum]; exact Finset.sum_le_sum fun j _ => hWDom i j
    have hrhs_eq :
        (∑ i : Fin A, ∑ j : Fin A, Adj i j * (cap3Strand (deg i) + cap3Strand (deg j))) =
          2 * ∑ i : Fin A, deg i * cap3Strand (deg i) := by
      have hsplit :
          (∑ i : Fin A, ∑ j : Fin A, Adj i j * (cap3Strand (deg i) + cap3Strand (deg j))) =
            (∑ i : Fin A, ∑ j : Fin A, Adj i j * cap3Strand (deg i)) +
            (∑ i : Fin A, ∑ j : Fin A, Adj i j * cap3Strand (deg j)) := by
        rw [← Finset.sum_add_distrib]
        refine Finset.sum_congr rfl fun i _ => ?_
        rw [← Finset.sum_add_distrib]
        refine Finset.sum_congr rfl fun j _ => ?_
        ring
      have hfirst :
          (∑ i : Fin A, ∑ j : Fin A, Adj i j * cap3Strand (deg i)) =
            ∑ i : Fin A, deg i * cap3Strand (deg i) := by
        refine Finset.sum_congr rfl fun i _ => ?_
        rw [← Finset.sum_mul]
      have hsecond :
          (∑ i : Fin A, ∑ j : Fin A, Adj i j * cap3Strand (deg j)) =
            ∑ j : Fin A, deg j * cap3Strand (deg j) := by
        rw [Finset.sum_comm]
        refine Finset.sum_congr rfl fun j _ => ?_
        have hsym_sum : (∑ i : Fin A, Adj i j) = deg j := by
          dsimp [deg]
          exact Finset.sum_congr rfl fun i _ => hAdjSym i j
        rw [← Finset.sum_mul, hsym_sum]
      rw [hsplit, hfirst, hsecond]
      ring
    have hcap_sum : (∑ i : Fin A, deg i * cap3Strand (deg i)) ≤ ∑ _i : Fin A, (3 : K) :=
      Finset.sum_le_sum fun i _ => mul_cap3Strand_le_three (hdegNN i)
    have hconst3 : (∑ _i : Fin A, (3 : K)) = 3 * (A : K) := by
      simp [Finset.sum_const, Fintype.card_fin, nsmul_eq_mul, mul_comm]
    linarith

end PortCap

/-! ## §2. CKM Elliptic `𝔰𝔩₃` Web Reduction Identities Over `[CommRing R]` -/

section EllipticWebReductions

variable {R : Type*} [CommRing R]

/-- Quantum integer `[2]_q := q + q_inv` over `[CommRing R]`. -/
def qTwo (q q_inv : R) : R :=
  q + q_inv

/-- Quantum integer `[3]_q := q² + 1 + q_inv²` over `[CommRing R]`. -/
def qThree (q q_inv : R) : R :=
  q ^ 2 + 1 + q_inv ^ 2

/-- Fundamental `𝔰𝔩₃` quantum-dimension identity `[2]_q² - [3]_q = 1` for invertible `q`. -/
theorem qTwo_sq_sub_qThree {q q_inv : R} (hq : q * q_inv = 1) :
    qTwo q q_inv ^ 2 - qThree q q_inv = 1 := by
  unfold qTwo qThree
  linear_combination 2 * hq

/-- Pivotal Cartan weight matrix `K_piv = diag(q², 1, q⁻²)` on the fundamental `3`-representation
`Fin 3 → R`. -/
def sl3PivotalWeight (q q_inv : R) : Fin 3 → R
  | 0 => q ^ 2
  | 1 => 1
  | 2 => q_inv ^ 2

/-- Pivotal quantum trace `tr_q(M) := ∑_{i : Fin 3} K_piv(i) M_{i, i}` on `3 × 3` matrices. -/
def sl3QuantumTrace (q q_inv : R) (M : Matrix (Fin 3) (Fin 3) R) : R :=
  ∑ i : Fin 3, sl3PivotalWeight q q_inv i * M i i

/-- Elementary off-diagonal Chevalley root matrix `E_{i, j}` (`i ≠ j`) modelling a lollipop /
tadpole stem carrying non-singlet `𝔰𝔩₃` root weight. -/
def offDiagChevalley (i j : Fin 3) : Matrix (Fin 3) (Fin 3) R :=
  Matrix.single i j 1

/-- **CKM Circle Evaluation (`ckmCircleTrace_eq_qThree`):**
Closing an unknotted fundamental `𝔰𝔩₃` strand yields `tr_q(I₃) = [3]_q = q² + 1 + q⁻²`. -/
theorem ckmCircleTrace_eq_qThree (q q_inv : R) :
    sl3QuantumTrace q q_inv (1 : Matrix (Fin 3) (Fin 3) R) = qThree q q_inv := by
  simp [sl3QuantumTrace, sl3PivotalWeight, qThree, Fin.sum_univ_three]

/-- **CKM Tadpole Vanishing (`ckmTadpoleTrace_eq_zero`):**
Every off-diagonal Chevalley root stem `E_{i, j}` (`i ≠ j`) has identically zero pivotal quantum
trace `tr_q(E_{i, j}) = 0` over any `[CommRing R]`. -/
theorem ckmTadpoleTrace_eq_zero (q q_inv : R) {i j : Fin 3} (hij : i ≠ j) :
    sl3QuantumTrace q q_inv (offDiagChevalley i j) = 0 := by
  unfold sl3QuantumTrace offDiagChevalley
  fin_cases i <;> fin_cases j <;> simp_all [Fin.sum_univ_three, Matrix.single]

/-- Concrete `2 × 2` meridian web generator `U_mer` on the `(2, 2)` parallel-strand web space whose
composition forms an internal bigon `U_mer² = [2]_q • U_mer`. -/
def ckmBigonGen (q q_inv : R) : Matrix (Fin 2) (Fin 2) R :=
  !![0, 0; 1, qTwo q q_inv]

/-- **CKM Bigon Reduction (`ckmBigonGen_sq`):**
Composing two trivalent merge/split junctions forms an internal bigon that reduces to `[2]_q`:
`U_mer * U_mer = [2]_q • U_mer`. -/
theorem ckmBigonGen_sq (q q_inv : R) :
    ckmBigonGen q q_inv * ckmBigonGen q q_inv = qTwo q q_inv • ckmBigonGen q q_inv := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [ckmBigonGen, Matrix.mul_apply, Fin.sum_univ_two]

/-- Closed `Θ`-web evaluation `thetaWebEval(q) := [2]_q [3]_q` obtained by capping a bigon into a
fundamental loop. -/
def thetaWebEval (q q_inv : R) : R :=
  qTwo q q_inv * qThree q q_inv

/-- Concrete `9 × 9` meridian cup-cap operator `E_mer` on `(Fin 3 × Fin 3)` realising the oriented
meridian smoothing of a 4-boundary `(↑, ↓, ↑, ↓)` `𝔰𝔩₃` web. -/
def cupCapMeridian (q q_inv : R) : Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) R :=
  fun p r => if p.1 = p.2 ∧ r.1 = r.2 then sl3PivotalWeight q q_inv r.1 else 0

/-- Concrete `9 × 9` CKM square web operator `S_□ := I_parallel + E_mer` resolving the oriented
elliptic 4-gon into the sum of the parallel smoothing `1` and the meridian smoothing `E_mer`. -/
def ckmSquareOp (q q_inv : R) : Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) R :=
  1 + cupCapMeridian q q_inv

/-- Double-cap contraction `<cap | M | cup>` closing a 4-boundary `(↑, ↓, ↑, ↓)` operator into a
closed scalar `𝔰𝔩₃` web invariant. -/
def doubleCapContract (q q_inv : R) (M : Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) R) : R :=
  ∑ i : Fin 3, ∑ k : Fin 3, sl3PivotalWeight q q_inv i * M (i, i) (k, k)

/-- **CKM Elliptic Square & Loop Consistency Theorem (`ckm_elliptic_square_reduction`).**
Over any `[CommRing R]` with `q * q_inv = 1`:
1. The meridian cup-cap smoothing satisfies `E_mer * E_mer = [3]_q • E_mer`.
2. Double-cap contraction evaluates `1` (parallel smoothing) to `[3]_q` (one closed circle) and
   `E_mer` (meridian smoothing) to `[3]_q²` (two disjoint circles).
3. Double-cap contraction of `ckmSquareOp = 1 + E_mer` equals `[3]_q + [3]_q² = [2]_q² [3]_q`,
   matching two sequential `[2]_q` bigon reductions of the capped 4-gon! -/
theorem ckm_elliptic_square_reduction {q q_inv : R} (hq : q * q_inv = 1) :
    cupCapMeridian q q_inv * cupCapMeridian q q_inv =
        qThree q q_inv • cupCapMeridian q q_inv ∧
      doubleCapContract q q_inv (1 : Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) R) =
        qThree q q_inv ∧
      doubleCapContract q q_inv (cupCapMeridian q q_inv) =
        qThree q q_inv ^ 2 ∧
      doubleCapContract q q_inv (ckmSquareOp q q_inv) =
        qTwo q q_inv ^ 2 * qThree q q_inv := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · ext ⟨i1, i2⟩ ⟨k1, k2⟩
    simp only [Matrix.mul_apply, Matrix.smul_apply, smul_eq_mul, cupCapMeridian,
      Fintype.sum_prod_type]
    fin_cases i1 <;> fin_cases i2 <;> fin_cases k1 <;> fin_cases k2 <;>
      simp [Fin.sum_univ_three, sl3PivotalWeight, qThree] <;> ring
  · simp [doubleCapContract, Fin.sum_univ_three, sl3PivotalWeight, qThree]
  · simp [doubleCapContract, cupCapMeridian, Fin.sum_univ_three, sl3PivotalWeight, qThree]
    ring
  · have h23 : qTwo q q_inv ^ 2 - qThree q q_inv = 1 := qTwo_sq_sub_qThree hq
    have hsum : doubleCapContract q q_inv (ckmSquareOp q q_inv) =
        qThree q q_inv + qThree q q_inv ^ 2 := by
      simp [doubleCapContract, ckmSquareOp, cupCapMeridian, Fin.sum_univ_three,
        sl3PivotalWeight, qThree]
      ring
    rw [hsum]
    linear_combination -qThree q q_inv * h23

end EllipticWebReductions

/-! ## §3. Morrison–Peters–Snyder (`MPS 2017`) `S₃` / `S₄` Permutation Invariance -/

section PermutationInvariance

variable {R : Type*} [CommRing R]

/-- Sequential 1D braid-word bond-ordering count on `K₄` (`6! = 720` permutations of the `6` edges
times `2` chiral strand-transport conventions `= 1,440`). -/
def oneDimK4BraidOrderingCount : ℕ :=
  Nat.factorial 6 * 2

/-- Spherical pairwise web evaluation on `K_A` summing a symmetric edge functional `w` over all
ordered off-diagonal pairs `(i, j)` (`i ≠ j`, `2 × C(A, 2)` directed strands). -/
def sphericalCompleteWebEval {A : ℕ} (w : R → R → R) (x : Fin A → R) : R :=
  ∑ i : Fin A, ∑ j ∈ Finset.univ.erase i, w (x i) (x j)

/-- Spherical multiplicative web / determinant product `∏_{i} ∏_{j ≠ i} w(x_i, x_j)` on `K_A`. -/
def sphericalCompleteWebProd {A : ℕ} (w : R → R → R) (x : Fin A → R) : R :=
  ∏ i : Fin A, ∏ j ∈ Finset.univ.erase i, w (x i) (x j)

/-- Exact card counts: `|S₃| = 6`, `|S₄| = 24`, and `oneDimK4BraidOrderingCount = 1440`. -/
theorem perm_cards_and_braid_ordering_count :
    Fintype.card (Equiv.Perm (Fin 3)) = 6 ∧
      Fintype.card (Equiv.Perm (Fin 4)) = 24 ∧
      oneDimK4BraidOrderingCount = 1440 := by
  refine ⟨?_, ?_, ?_⟩
  · simp [Fintype.card_perm]; decide
  · simp [Fintype.card_perm]; decide
  · decide

/-- **MPS Spherical Web Permutation Invariance (`sphericalCompleteWeb_perm_invariant`).**
Over any `[CommRing R]`, for every `A : ℕ` (in particular `A = 3` for `K₃` and `A = 4` for the
tetrahedral `K₄` web) and every vertex relabelling `σ ∈ Equiv.Perm (Fin A)`, both
`sphericalCompleteWebEval` and `sphericalCompleteWebProd` are strictly invariant under `x ↦ x ∘ σ`,
reducing `1,440` sequential 1D braid-word orderings at `A = 4` to `1` canonical web value. -/
theorem sphericalCompleteWeb_perm_invariant {A : ℕ}
    (w : R → R → R) (x : Fin A → R) (σ : Equiv.Perm (Fin A)) :
    sphericalCompleteWebEval w (x ∘ σ) = sphericalCompleteWebEval w x ∧
      sphericalCompleteWebProd w (x ∘ σ) = sphericalCompleteWebProd w x := by
  refine ⟨?_, ?_⟩
  · unfold sphericalCompleteWebEval
    rw [← Equiv.sum_comp σ (fun a => ∑ b ∈ Finset.univ.erase a, w (x a) (x b))]
    refine Finset.sum_congr rfl fun i _ => ?_
    have herase : Finset.univ.erase (σ i) = (Finset.univ.erase i).map σ.toEmbedding := by
      ext y
      simp
    rw [herase, Finset.sum_map]
    rfl
  · unfold sphericalCompleteWebProd
    rw [← Equiv.prod_comp σ (fun a => ∏ b ∈ Finset.univ.erase a, w (x a) (x b))]
    refine Finset.prod_congr rfl fun i _ => ?_
    have herase : Finset.univ.erase (σ i) = (Finset.univ.erase i).map σ.toEmbedding := by
      ext y
      simp
    rw [herase, Finset.prod_map]
    rfl

/-- **Port-Determinant Relabelling Invariance (`port_det_perm_invariant`).**
Simultaneously relabelling rows and columns of any `A × A` Kirchhoff–Tellegen port matrix `M` by
`σ ∈ Equiv.Perm (Fin A)` preserves `det(I_A + M)` identically over any `[CommRing R]`. -/
theorem port_det_perm_invariant {A : ℕ}
    (M : Matrix (Fin A) (Fin A) R) (σ : Equiv.Perm (Fin A)) :
    (1 + M.submatrix σ σ).det = (1 + M).det := by
  have h1 : (1 : Matrix (Fin A) (Fin A) R) + M.submatrix σ σ = (1 + M).submatrix σ σ := by
    ext i j
    simp [Matrix.one_apply, σ.injective.eq_iff]
  rw [h1]
  exact Matrix.det_reindex_self σ.symm (1 + M)

/-- Specialized `S₃` and `S₄` invariance corollary for `K₃` (`A = 3`) and `K₄` (`A = 4`). -/
theorem mps_s3_s4_k3_k4_invariance
    (w : R → R → R)
    (x3 : Fin 3 → R) (σ3 : Equiv.Perm (Fin 3)) (M3 : Matrix (Fin 3) (Fin 3) R)
    (x4 : Fin 4 → R) (σ4 : Equiv.Perm (Fin 4)) (M4 : Matrix (Fin 4) (Fin 4) R) :
    sphericalCompleteWebEval w (x3 ∘ σ3) = sphericalCompleteWebEval w x3 ∧
      (1 + M3.submatrix σ3 σ3).det = (1 + M3).det ∧
      sphericalCompleteWebEval w (x4 ∘ σ4) = sphericalCompleteWebEval w x4 ∧
      (1 + M4.submatrix σ4 σ4).det = (1 + M4).det :=
  ⟨(sphericalCompleteWeb_perm_invariant w x3 σ3).1,
   port_det_perm_invariant M3 σ3,
   (sphericalCompleteWeb_perm_invariant w x4 σ4).1,
   port_det_perm_invariant M4 σ4⟩

end PermutationInvariance

/-! ## §4. Exact 3D Orbital Mode-Sum Moment `Li_{-2}(p)` & Proton-`q₀` Multiplier `ℳ₁` -/

section OrbitalModeSum

/-- Truncated 3D orbital mode-sum moment `∑_{n=1}^N n² p^n` over `[CommRing R]`. -/
def orbitalModeSumTrunc {R : Type*} [CommRing R] (p : R) (N : ℕ) : R :=
  ∑ n ∈ Finset.Icc 1 N, (n : R) ^ 2 * p ^ n

/-- Shifted orbital mode sum `∑_{n=1}^N n² p^{n-1}` over `[CommRing R]`. -/
def shiftedOrbitalModeSumTrunc {R : Type*} [CommRing R] (p : R) (N : ℕ) : R :=
  ∑ n ∈ Finset.Icc 1 N, (n : R) ^ 2 * p ^ (n - 1)

/-- Exact factorization `∑_{n=1}^N n² p^n = p · ∑_{n=1}^N n² p^{n-1}`. -/
theorem orbitalModeSumTrunc_eq_mul_shifted {R : Type*} [CommRing R] (p : R) (N : ℕ) :
    orbitalModeSumTrunc p N = p * shiftedOrbitalModeSumTrunc p N := by
  unfold orbitalModeSumTrunc shiftedOrbitalModeSumTrunc
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun n hn => ?_
  have hn1 : 1 ≤ n := (Finset.mem_Icc.mp hn).1
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn1
  simp [pow_succ]
  ring

/-- **Exact Finite-`N` Polynomial Identity for `∑_{n=1}^N n² p^n` (`orbitalModeSum_finite_identity`).**
Over any `[CommRing R]`, for all `N : ℕ` and `p : R`,
`(1 - p)³ ∑_{n=1}^N n² p^n = p(1 + p) - p^{N+1} ((N + 1)² - (2N² + 2N - 1)p + N² p²)`. -/
theorem orbitalModeSum_finite_identity {R : Type*} [CommRing R] (p : R) (N : ℕ) :
    (1 - p) ^ 3 * orbitalModeSumTrunc p N =
      p * (1 + p) -
        p ^ (N + 1) *
          (((N : R) + 1) ^ 2 - (2 * (N : R) ^ 2 + 2 * (N : R) - 1) * p +
            (N : R) ^ 2 * p ^ 2) := by
  induction N with
  | zero =>
    simp [orbitalModeSumTrunc]
  | succ m ih =>
    unfold orbitalModeSumTrunc at ih ⊢
    rw [Finset.sum_Icc_succ_top (Nat.le_add_left 1 m), mul_add, ih]
    simp only [pow_succ, Nat.cast_add, Nat.cast_one]
    ring

/-- Formal polylogarithm series `Li_{-2}(X) := ∑_{n≥1} n² X^n ∈ PowerSeries ℚ`
(at `n = 0`, `0² = 0`). -/
def polylogNegTwoSeries : PowerSeries ℚ :=
  PowerSeries.mk (fun n => (n : ℚ) ^ 2)

/-- Formal inverse series `((1 - X)³)⁻¹ = ∑_{k≥0} ((k + 1)(k + 2) / 2) X^k ∈ PowerSeries ℚ`. -/
def invOneSubCubedSeries : PowerSeries ℚ :=
  PowerSeries.mk (fun k => ((k + 1 : ℚ) * (k + 2)) / 2)

/-- Helper: `(1 - X)³ * invOneSubCubedSeries = 1` in `PowerSeries ℚ`. -/
theorem one_sub_X_cubed_mul_invSeries :
    (1 - PowerSeries.X : PowerSeries ℚ) ^ 3 * invOneSubCubedSeries = 1 := by
  let g2 : PowerSeries ℚ := PowerSeries.mk (fun k => (k : ℚ) + 1)
  let g1 : PowerSeries ℚ := PowerSeries.mk (fun _ => (1 : ℚ))
  have h1 : (1 - PowerSeries.X) * invOneSubCubedSeries = g2 := by
    ext n
    rw [sub_mul, one_mul, map_sub]
    cases n with
    | zero =>
      simp [invOneSubCubedSeries, g2]
    | succ m =>
      rw [PowerSeries.coeff_succ_X_mul]
      simp [invOneSubCubedSeries, g2, Nat.cast_add, Nat.cast_one]
      ring
  have h2 : (1 - PowerSeries.X) * g2 = g1 := by
    ext n
    rw [sub_mul, one_mul, map_sub]
    cases n with
    | zero =>
      simp [g2, g1]
    | succ m =>
      rw [PowerSeries.coeff_succ_X_mul]
      simp [g2, g1, Nat.cast_add, Nat.cast_one]
  have h3 : (1 - PowerSeries.X) * g1 = 1 := by
    ext n
    rw [sub_mul, one_mul, map_sub]
    cases n with
    | zero =>
      simp [g1]
    | succ m =>
      rw [PowerSeries.coeff_succ_X_mul]
      simp [g1]
  calc (1 - PowerSeries.X : PowerSeries ℚ) ^ 3 * invOneSubCubedSeries
      = (1 - PowerSeries.X) * ((1 - PowerSeries.X) * ((1 - PowerSeries.X) * invOneSubCubedSeries)) := by
          ring
    _ = (1 - PowerSeries.X) * ((1 - PowerSeries.X) * g2) := by rw [h1]
    _ = (1 - PowerSeries.X) * g1 := by rw [h2]
    _ = 1 := h3

/-- **Exact Formal Power-Series Identity for `Li_{-2}(X)` (`polylogNegTwoSeries_identities`).**
In `PowerSeries ℚ`:
1. `(1 - X)³ * polylogNegTwoSeries = X * (1 + X)`, and
2. `polylogNegTwoSeries = X * (1 + X) * invOneSubCubedSeries`. -/
theorem polylogNegTwoSeries_identities :
    (1 - PowerSeries.X : PowerSeries ℚ) ^ 3 * polylogNegTwoSeries =
        PowerSeries.X * (1 + PowerSeries.X) ∧
      polylogNegTwoSeries =
        PowerSeries.X * (1 + PowerSeries.X) * invOneSubCubedSeries := by
  let s1 : PowerSeries ℚ := PowerSeries.mk (fun n => if n = 0 then 0 else 2 * (n : ℚ) - 1)
  let s2 : PowerSeries ℚ := PowerSeries.mk (fun n => if n = 0 then 0 else if n = 1 then 1 else 2)
  have hs1 : (1 - PowerSeries.X) * polylogNegTwoSeries = s1 := by
    ext n
    rw [sub_mul, one_mul, map_sub]
    cases n with
    | zero =>
      simp [polylogNegTwoSeries, s1]
    | succ m =>
      rw [PowerSeries.coeff_succ_X_mul]
      simp [polylogNegTwoSeries, s1, Nat.cast_add, Nat.cast_one]
      ring
  have hs2 : (1 - PowerSeries.X) * s1 = s2 := by
    ext n
    rw [sub_mul, one_mul, map_sub]
    cases n with
    | zero =>
      simp [s1, s2]
    | succ m =>
      rw [PowerSeries.coeff_succ_X_mul]
      cases m with
      | zero =>
        simp [s1, s2]
        norm_num
      | succ k =>
        simp [s1, s2, Nat.cast_add, Nat.cast_one]
        ring
  have hs3 : (1 - PowerSeries.X) * s2 = PowerSeries.X * (1 + PowerSeries.X) := by
    ext n
    rw [sub_mul, one_mul, map_sub, mul_add, mul_one, map_add]
    cases n with
    | zero =>
      simp [s2]
    | succ m =>
      rw [PowerSeries.coeff_succ_X_mul, PowerSeries.coeff_succ_X_mul]
      cases m with
      | zero =>
        simp [s2]
      | succ k =>
        cases k with
        | zero =>
          simp [s2, PowerSeries.coeff_X]
          norm_num
        | succ l =>
          simp [s2, PowerSeries.coeff_X]
  have hmain :
      (1 - PowerSeries.X : PowerSeries ℚ) ^ 3 * polylogNegTwoSeries =
        PowerSeries.X * (1 + PowerSeries.X) := by
    calc (1 - PowerSeries.X : PowerSeries ℚ) ^ 3 * polylogNegTwoSeries
        = (1 - PowerSeries.X) * ((1 - PowerSeries.X) * ((1 - PowerSeries.X) * polylogNegTwoSeries)) := by
            ring
      _ = (1 - PowerSeries.X) * ((1 - PowerSeries.X) * s1) := by rw [hs1]
      _ = (1 - PowerSeries.X) * s2 := by rw [hs2]
      _ = PowerSeries.X * (1 + PowerSeries.X) := hs3
  refine ⟨hmain, ?_⟩
  calc polylogNegTwoSeries
      = 1 * polylogNegTwoSeries := (one_mul _).symm
    _ = ((1 - PowerSeries.X : PowerSeries ℚ) ^ 3 * invOneSubCubedSeries) * polylogNegTwoSeries := by
          rw [one_sub_X_cubed_mul_invSeries]
    _ = ((1 - PowerSeries.X : PowerSeries ℚ) ^ 3 * polylogNegTwoSeries) * invOneSubCubedSeries := by
          ring
    _ = PowerSeries.X * (1 + PowerSeries.X) * invOneSubCubedSeries := by rw [hmain]

/-- Closed rational form `Li_{-2}(p) := p(1 + p) / (1 - p)³` over a commutative ring
(`/` is `Ring.inverse`, §7c). -/
noncomputable def polylogNegTwoClosed {K : Type*} [CommRing K] (p : K) : K :=
  p * (1 + p) * Ring.inverse ((1 - p) ^ 3)

/-- Orbital mode-sum multiplier `ℳ₁(q) := q · Li_{-2}(q⁻¹) = (1 + q⁻¹) / (1 - q⁻¹)³`
(`= ∑_{n≥1} n² q^{-(n-1)}`; `⁻¹` is `Ring.inverse`). -/
noncomputable def modeSumMultiplierM1 {K : Type*} [CommRing K] (q : K) : K :=
  q * polylogNegTwoClosed (Ring.inverse q)

/-- Exact specialization identities at `p = q⁻¹` (`ħ_q = 1 - q⁻¹`) for a unit `q` in any
commutative ring: `ℳ₁(q) = (1 + q⁻¹) / (1 - q⁻¹)³` and `q⁻¹ · ℳ₁(q) = Li_{-2}(q⁻¹)`. -/
theorem modeSumMultiplierM1_closed {K : Type*} [CommRing K] {q : K} (hq : IsUnit q) :
    modeSumMultiplierM1 q = (1 + Ring.inverse q) * Ring.inverse ((1 - Ring.inverse q) ^ 3) ∧
      Ring.inverse q * modeSumMultiplierM1 q = polylogNegTwoClosed (Ring.inverse q) := by
  unfold modeSumMultiplierM1 polylogNegTwoClosed
  have e := Ring.mul_inverse_cancel _ hq
  constructor
  · linear_combination ((1 + Ring.inverse q) * Ring.inverse ((1 - Ring.inverse q) ^ 3)) * e
  · linear_combination (Ring.inverse q * (1 + Ring.inverse q) *
      Ring.inverse ((1 - Ring.inverse q) ^ 3)) * e

/-- Monotonicity helper: `p ↦ (1 + p) / (1 - p)³` is weakly increasing on `[0, 1)`
(`/` is `Ring.inverse`; `1 - x`, `1 - y` units, automatic over a field). -/
theorem shiftedModeSum_mono {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {x y : K} (hx0 : 0 ≤ x) (hxy : x ≤ y) (hy1 : y < 1)
    (hxu : IsUnit (1 - x)) (hyu : IsUnit (1 - y)) :
    (1 + x) * Ring.inverse ((1 - x) ^ 3) ≤ (1 + y) * Ring.inverse ((1 - y) ^ 3) := by
  have hx1 : 0 < 1 - x := by linarith
  have hy1' : 0 < 1 - y := by linarith
  have hx3 : 0 < (1 - x) ^ 3 := pow_pos hx1 3
  have hy3 : 0 < (1 - y) ^ 3 := pow_pos hy1' 3
  have eX := Ring.mul_inverse_cancel _ (hxu.pow 3)
  have eY := Ring.mul_inverse_cancel _ (hyu.pow 3)
  have hiX : 0 < Ring.inverse ((1 - x) ^ 3) :=
    pos_of_mul_pos_right (by rw [eX]; exact one_pos) hx3.le
  have hiY : 0 < Ring.inverse ((1 - y) ^ 3) :=
    pos_of_mul_pos_right (by rw [eY]; exact one_pos) hy3.le
  have hdecomp :
      (1 + y) * (1 - x) ^ 3 - (1 + x) * (1 - y) ^ 3 =
        (y - x) * ((1 - x) ^ 3 + (1 + x) * ((1 - x) ^ 2 + (1 - x) * (1 - y) + (1 - y) ^ 2)) := by
    ring
  have hsub : 0 ≤ y - x := sub_nonneg.mpr hxy
  have hx_pos : 0 ≤ 1 + x := by linarith
  have hquad : 0 ≤ (1 - x) ^ 2 + (1 - x) * (1 - y) + (1 - y) ^ 2 := by positivity
  have hbig : 0 ≤ (1 - x) ^ 3 + (1 + x) * ((1 - x) ^ 2 + (1 - x) * (1 - y) + (1 - y) ^ 2) :=
    add_nonneg (le_of_lt hx3) (mul_nonneg hx_pos hquad)
  have hprod : 0 ≤ (1 + y) * (1 - x) ^ 3 - (1 + x) * (1 - y) ^ 3 := by
    rw [hdecomp]
    exact mul_nonneg hsub hbig
  have key : (1 + y) * Ring.inverse ((1 - y) ^ 3) - (1 + x) * Ring.inverse ((1 - x) ^ 3) =
      ((1 + y) * (1 - x) ^ 3 - (1 + x) * (1 - y) ^ 3) *
        (Ring.inverse ((1 - x) ^ 3) * Ring.inverse ((1 - y) ^ 3)) := by
    linear_combination (-(1 + y) * Ring.inverse ((1 - y) ^ 3)) * eX +
      ((1 + x) * Ring.inverse ((1 - x) ^ 3)) * eY
  have := mul_nonneg hprod (mul_pos hiX hiY).le
  linarith

/-- **Proton-`q₀` Rational Enclosure for `ℳ₁(q)` and `Li_{-2}(q⁻¹)`
(`modeSumMultiplierM1_proton_bracket`).**
Over any strict ordered commutative ring `K`, for `1109978 ≤ 10⁶ q ≤ 1109979` with `q` and
`1 - q⁻¹` units (automatic over a field; §7c),
`1954 < modeSumMultiplierM1 q < 1955` and `1760 < polylogNegTwoClosed q⁻¹ < 1761`. -/
theorem modeSumMultiplierM1_proton_bracket
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hlo : (1109978 : K) ≤ 1000000 * q) (hhi : 1000000 * q ≤ 1109979)
    (hq : IsUnit q) (hu : IsUnit (1 - Ring.inverse q)) :
    1954 < modeSumMultiplierM1 q ∧ modeSumMultiplierM1 q < 1955 ∧
      1760 < polylogNegTwoClosed (Ring.inverse q) ∧
      polylogNegTwoClosed (Ring.inverse q) < 1761 := by
  have hqpos : 0 < q := by linarith
  have e := Ring.mul_inverse_cancel _ hq
  have hiq : 0 < Ring.inverse q := pos_of_mul_pos_right (by rw [e]; exact one_pos) hqpos.le
  have hiq_hi : (1109978 : K) * Ring.inverse q ≤ 1000000 := by
    nlinarith [mul_le_mul_of_nonneg_right hlo hiq.le]
  have hiq_lo : (1000000 : K) ≤ 1109979 * Ring.inverse q := by
    nlinarith [mul_le_mul_of_nonneg_right hhi hiq.le]
  rcases modeSumMultiplierM1_closed hq with ⟨hM1, _⟩
  rw [hM1]
  unfold polylogNegTwoClosed
  have eU := Ring.mul_inverse_cancel _ (hu.pow 3)
  generalize Ring.inverse ((1 - Ring.inverse q) ^ 3) = I at eU ⊢
  generalize hu_def : 1 - Ring.inverse q = u at eU
  have hx : Ring.inverse q = 1 - u := by rw [← hu_def]; ring
  rw [hx] at hiq_hi hiq_lo ⊢
  have e2 : (1 + (1 - u)) = 2 - u := by ring
  rw [e2]
  have hu_lo : (109978 : K) ≤ 1109978 * u := by linarith
  have hu_hi : 1109979 * u ≤ (109979 : K) := by linarith
  have hu_pos : 0 < u := by linarith
  have hI : 0 < I := pos_of_mul_pos_right (by rw [eU]; exact one_pos) (pow_pos hu_pos 3).le
  have c3l := pow_le_pow_left₀ (by norm_num) hu_lo 3
  have c3u := pow_le_pow_left₀ (by positivity) hu_hi 3
  have c2l := pow_le_pow_left₀ (by norm_num) hu_lo 2
  simp only [mul_pow] at c3l c3u c2l
  norm_num at c3l c3u c2l
  have b1 : 0 < (2 - u) - 1954 * u ^ 3 := by linarith
  have b2 : 0 < 1955 * u ^ 3 - (2 - u) := by linarith
  have b3 : 0 < (1 - u) * (2 - u) - 1760 * u ^ 3 := by nlinarith
  have b4 : 0 < 1761 * u ^ 3 - (1 - u) * (2 - u) := by nlinarith
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [← sub_pos, show (2 - u) * I - 1954 = ((2 - u) - 1954 * u ^ 3) * I by
      linear_combination 1954 * eU]
    exact mul_pos b1 hI
  · rw [← sub_pos, show (1955 : K) - (2 - u) * I = (1955 * u ^ 3 - (2 - u)) * I by
      linear_combination (-1955) * eU]
    exact mul_pos b2 hI
  · rw [← sub_pos, show (1 - u) * (2 - u) * I - 1760 = ((1 - u) * (2 - u) - 1760 * u ^ 3) * I by
      linear_combination 1760 * eU]
    exact mul_pos b3 hI
  · rw [← sub_pos, show (1761 : K) - (1 - u) * (2 - u) * I =
      (1761 * u ^ 3 - (1 - u) * (2 - u)) * I by linear_combination (-1761) * eU]
    exact mul_pos b4 hI

end OrbitalModeSum

end QOU.Nuclear.CKMWebPortCapAndModeSum
