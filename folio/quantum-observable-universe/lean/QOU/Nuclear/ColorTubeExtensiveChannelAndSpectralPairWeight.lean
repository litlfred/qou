/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import QOU.Nuclear.ProductionBindingHypotheses
import QOU.Nuclear.LinearSpectralMeasureReduction
import QOU.Nuclear.OctahedralCellTerm
import QOU.Nuclear.OctahedralShelling

/-!
# Inter-Nucleon Color-Tube Extensive Channel & `3A`-Strand Pivotal Pair Weight `q · ℳ₁(q⁻¹)`

Stage-`T2` pre-fibre formalisation (`0 sorry`, `0` custom axioms, `0` `ℝ`/`ℂ` imports,
`0 [Field]`, `0 field_simp`, `0 classical`, `0 Matrix`, `0 ModuleCat`, generic `[CommRing R]`
and `[CommRing K] [LinearOrder K] [IsStrictOrderedRing K]` throughout) for `qou-ac3b`
(`qou-0c19`, `qou-h1e0`):

## §1. `3A`-Strand Two-Endpoint Pivotal Framing & Rayleigh Spectral-Current Bridge
* `pivotalMarkovEndpointRatio_cleared`: over `[CommRing R]`, Convention D's open Markov trace
  `z_D` (`z_D * (q² + 1) = q³`) and the unframed symmetric closed-link quantum-dimension share
  `s_sym` (`s_sym * (q + q_inv) = 1`, `q * q_inv = 1`) satisfy `z_D * (q + q_inv) = q²` and
  `z_D = q² * s_sym` — one pivotal framing factor `q` at each endpoint of a two-nucleon
  color-singlet bridge.
* `pivotalFramedModeWeight` & `pivotal_spectral_series_eq_q_mul_casimir`: on a closed persistent
  inter-nucleon current loop (without the single-strand absorbing observation stop `ħ_q = 1 - ρ`),
  weighting activated mode `k ≥ 1` by `w_k^piv(q, ρ) = q · ρ^{k - 1}` yields
  `∑_{k=1}^N k² w_k^piv(q, ρ) = q · casimirGeneratingTrunc ρ N`, with cleared cubic residue
  `q * (1 + ρ) = q + 1` at `q * ρ = 1` (versus `1 + q⁻¹` for the unframed moment `ℳ₁(q⁻¹)`).
* `TwoEndpointPivotalClosedLoopUnit` (explicit `[Conditional]` `Prop` class, no fabricated
  instance) & `pivotal_bridge_discharges_linearSpectralMeasure`: proves that removing the terminal
  observation stop `1 - q⁻¹` while inserting the two-endpoint pivotal framing `q²`
  (`c * (1 - q⁻¹) = q² ↔ c * (q - 1) = q³`) maps `diracSpectralMeasure (q⁻¹)` to
  `q * spectralMultiplierM1 (q⁻¹)`, satisfies `LinearSpectralMeasure`, and preserves the
  injective Rayleigh equivalence `LinearSpectralMeasure ↔ x = q⁻¹` with positive framing lift
  `q * ℳ₁(q⁻¹) - ℳ₁(q⁻¹) = (q - 1) * ℳ₁(q⁻¹) > 0`.

## §2. `Λ_FCC` Tetrahedral–Octahedral Delaunay Honeycomb, Euler Void Identity & Hodge-2 Grading
* `fcc_bipartite_delaunay_face_balance`: in the `Λ_FCC` tetrahedral–octahedral honeycomb, no two
  regular tetrahedra and no two regular octahedra share a `2`-face, so partitioning `F` faces
  into `(F₀₀, F₁₀, F₀₁, F₁₁)` by `(tet ∈ {0,1}, oct ∈ {0,1})` (`4 T = F₁₀ + F₁₁`,
  `8 O_int = F₀₁ + F₁₁`) proves `4 * (T - 2 * O_int) = F₁₀ - F₀₁` (`T = 2 O_int` in periodic bulk),
  `F - F₀₀ = 4 * (T + 2 * O_int) - F₁₁`, and the polyhedral Hodge-`2` trace
  `3 * F + 4 * T + 8 * O_int = 3 * F₀₀ + 4 * (F₁₀ + F₀₁) + 5 * F₁₁` (`= 16 * (T + 2 * O_int) - 3 * F₁₁`
  when `F₀₀ = 0`, generalising `EquatorialPolarKineticAndSimplicialHodge`'s `16 N_α - 3 F_int`).
* `polyhedral_euler_void_identity`: when the filled tetrahedral–octahedral complex has Euler
  characteristic `V - E + F - T - O_int = 1`, the tetrahedral-only clique complex has
  `(V - E + F - T) - 1 = O_int`, identifying `O_int` with its unfilled `S²` octahedral voids.
* `octahedra_empty_of_card_le_five`: any family of `6`-vertex octahedral subsets of a vertex set
  `V` with `V.card ≤ 5` is provably empty (`octs = ∅`), guaranteeing zero shift on `K₂, K₃, K₄`.

## §3. Polar Four-Hinge Color-Tube Triangulation, Linear `O(A)` Bounds & Isobaric `Q_β` Invariance
* `octahedron_polar_equator_four_edges`: verifies constructively on `OctahedralShelling.octAdj`
  that along each of the `3` opposite polar color axes `(0,3)`, `(1,4)`, `(2,5)` of `K_{2,2,2}`,
  the `4` equatorial vertices span exactly `4` cyclic edges, triangulating the octahedron around
  its polar chord into `4` tetrahedra glued across `4` cyclic Turaev–Viro hinges (`4 * w_hinge`),
  alongside `OctahedralShelling.shelling_oct_weight` (`b * ρ⁴`).
* `InterNucleonColorTubeExtensiveChannel` (explicit `[Conditional]` `Prop` class, no fabricated
  instance), `colorTube_vanishes_le_five`, `colorTube_extensive_bounds`, and
  `colorTube_flavorBlind_preserves_isobaric_qbeta`.

-- Ref: [turaev-viro1992] V. G. Turaev, O. Y. Viro, Topology 31 (1992) 865–902.
-- Ref: [balsam2010] A. Kirillov Jr., B. Balsam, arXiv:1004.1533 (2010).
-- Ref: [eckmann1944] B. Eckmann, Comment. Math. Helv. 17 (1944) 240–255.
-- Ref: [woronowicz1987] S. L. Woronowicz, Commun. Math. Phys. 111 (1987) 613–665.
-/

set_option autoImplicit false

namespace QOU.Nuclear.ColorTubeExtensiveChannelAndSpectralPairWeight

open Finset
open QOU.MassTheory.MTower.SpectralLoopCurrent
open QOU.Nuclear.ProductionBindingHypotheses
open QOU.Nuclear.LinearSpectralMeasureReduction
open QOU.Nuclear.OctahedralCellTerm
open QOU.Nuclear.OctahedralShelling

/-! ## §1. `3A`-Strand Two-Endpoint Pivotal Framing & Rayleigh Spectral-Current Bridge -/

section PivotalSpectralPairWeight

/-- **Two-Endpoint Pivotal Framing Ratio (`pivotalMarkovEndpointRatio_cleared`).**
Over any `[CommRing R]`, if `q * q_inv = 1`, Convention D's open Markov trace weight satisfies
`z_D * (q ^ 2 + 1) = q ^ 3`, and the unframed symmetric closed-link quantum-dimension share
satisfies `s_sym * (q + q_inv) = 1`, then:
1. `z_D * (q + q_inv) = q ^ 2`, and
2. `z_D = q ^ 2 * s_sym` (one pivotal framing factor `q` at each of the two color-singlet bridge
   endpoints). -/
theorem pivotalMarkovEndpointRatio_cleared {R : Type*} [CommRing R]
    {q q_inv z_D s_sym : R}
    (hq : q * q_inv = 1)
    (hz : z_D * (q ^ 2 + 1) = q ^ 3)
    (hs : s_sym * (q + q_inv) = 1) :
    z_D * (q + q_inv) = q ^ 2 ∧ z_D = q ^ 2 * s_sym := by
  have hz_two : z_D * (q + q_inv) = q ^ 2 := by
    linear_combination q_inv * hz + (q ^ 2 - z_D * q) * hq
  refine ⟨hz_two, ?_⟩
  calc z_D = z_D * (s_sym * (q + q_inv)) := by rw [hs, mul_one]
    _ = (z_D * (q + q_inv)) * s_sym := by ring
    _ = q ^ 2 * s_sym := by rw [hz_two]

/-- Forward pivotal-framed mode weight `w_k^piv(q, ρ) = q · ρ^{k - 1}` for activated closed-loop
mode `k ≥ 1` (carrying one pivotal framing factor `q` across the color-singlet bridge relative to
the bare step attenuation `ρ^{k - 1}`). -/
def pivotalFramedModeWeight {R : Type*} [CommRing R] (q ρ : R) (k : ℕ) : R :=
  q * ρ ^ (k - 1)

/-- **Pivotal-Framed Closed-Loop Casimir Series (`pivotal_spectral_series_eq_q_mul_casimir`).**
Over any `[CommRing R]`, for all `q, ρ : R` and `N : ℕ`:
1. `∑_{k=1}^N k² w_k^piv(q, ρ) = q * casimirGeneratingTrunc ρ N`;
2. `(1 - ρ)³ ∑_{k=1}^N k² w_k^piv(q, ρ) = q * (1 + ρ) - q * ρ^N * ((N + 1)² - (2N² + 2N - 1) ρ + N² ρ²)`;
3. Whenever `q * ρ = 1`, the leading cubic-pole numerator simplifies to `q * (1 + ρ) = 1 + q`. -/
theorem pivotal_spectral_series_eq_q_mul_casimir {R : Type*} [CommRing R]
    (q ρ : R) (N : ℕ) :
    (∑ k ∈ Finset.Icc 1 N, (k : R) ^ 2 * pivotalFramedModeWeight q ρ k) =
        q * casimirGeneratingTrunc ρ N ∧
      (1 - ρ) ^ 3 * (∑ k ∈ Finset.Icc 1 N, (k : R) ^ 2 * pivotalFramedModeWeight q ρ k) =
        q * (1 + ρ) -
          q * ρ ^ N * (((N : R) + 1) ^ 2 - (2 * (N : R) ^ 2 + 2 * (N : R) - 1) * ρ +
            (N : R) ^ 2 * ρ ^ 2) ∧
      (q * ρ = 1 → q * (1 + ρ) = 1 + q) := by
  have hsum :
      (∑ k ∈ Finset.Icc 1 N, (k : R) ^ 2 * pivotalFramedModeWeight q ρ k) =
        q * casimirGeneratingTrunc ρ N := by
    unfold casimirGeneratingTrunc pivotalFramedModeWeight
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun k _ => ?_
    ring
  refine ⟨hsum, ?_, fun hqρ => by linear_combination hqρ⟩
  rw [hsum]
  have hcub := cubic_casimir_generating_series ρ N
  linear_combination q * hcub

/-- **Explicit `[Conditional]` Hypothesis (`TwoEndpointPivotalClosedLoopUnit`, no global instance):**
passing from a single-strand absorbing Dirac observation word (`ħ_q = 1 - q⁻¹`) to an unstopped
closed two-nucleon color-singlet persistent current loop divides out the terminal observation stop
`1 - q⁻¹` and inserts the two-endpoint pivotal framing `q² = z_D · [2]_q`:
`c * (1 - q⁻¹) = q²`. -/
class TwoEndpointPivotalClosedLoopUnit (K : Type*) [CommRing K] (q c : K) : Prop where
  closed_loop_pivotal_eq : c * (1 - Ring.inverse q) = q ^ 2

/-- Over `[CommRing K]` with `q` a unit, the closed-loop pivotal unit law
`c * (1 - q⁻¹) = q²` is equivalent to the cleared cubic law `c * (q - 1) = q³`, and maps
`diracSpectralMeasure (q⁻¹)` directly to `q * spectralMultiplierM1 (q⁻¹)`. -/
theorem twoEndpointPivotalClosedLoopUnit_iff_cleared {K : Type*} [CommRing K]
    {q c : K} (hu : IsUnit q) :
    (TwoEndpointPivotalClosedLoopUnit K q c ↔ c * (q - 1) = q ^ 3) ∧
      (TwoEndpointPivotalClosedLoopUnit K q c →
        c * diracSpectralMeasure (Ring.inverse q) =
          q * spectralMultiplierM1 (Ring.inverse q)) := by
  have hmul : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hu
  refine ⟨⟨fun h => ?_, fun h => ⟨?_⟩⟩, fun h => ?_⟩
  · have hc := h.closed_loop_pivotal_eq
    linear_combination q * hc + c * hmul
  · linear_combination Ring.inverse q * h + (q ^ 2 - c) * hmul
  · have hc := h.closed_loop_pivotal_eq
    unfold diracSpectralMeasure
    have hcoeff : c * (1 - Ring.inverse q) * Ring.inverse q = q := by
      linear_combination Ring.inverse q * hc + q * hmul
    calc c * ((1 - Ring.inverse q) * Ring.inverse q * spectralMultiplierM1 (Ring.inverse q))
        = (c * (1 - Ring.inverse q) * Ring.inverse q) *
            spectralMultiplierM1 (Ring.inverse q) := by ring
      _ = q * spectralMultiplierM1 (Ring.inverse q) := by rw [hcoeff]

/-- **Theorem 1(a) — Pivotal Bridge Discharges `LinearSpectralMeasure` & Quantifies Forward Lift
(`pivotal_bridge_discharges_linearSpectralMeasure`).**
Over any strict linearly ordered commutative ring `K` with `1 < q` (`q`, `1 - q⁻¹`, `m_e`, `b₁`
units):
1. Under `[TwoEndpointPivotalClosedLoopUnit K q c]`, the closed-loop Dirac pair weight
   `m_e * c * diracSpectralMeasure (q⁻¹) * b₁` equals `m_e * (q * ℳ₁(q⁻¹)) * b₁` and satisfies
   `LinearSpectralMeasure K q m_e b₁`;
2. Under the Rayleigh product shape (`I₀² = m_e`, `R_sep - R_join = b₁`), for any candidate step
   weight `0 ≤ x < 1` (`1 - x` a unit), `LinearSpectralMeasure` on
   `spectralScaledBinding I₀ (q * ℳ₁(x)) R_sep R_join` holds if and only if `x = q⁻¹`;
3. The forward pivotal factor `q` strictly lifts the spectral multiplier by
   `q * ℳ₁(q⁻¹) - ℳ₁(q⁻¹) = (q - 1) * ℳ₁(q⁻¹) > 0` (`2169.19` vs `1954.26` at `q₀`). -/
theorem pivotal_bridge_discharges_linearSpectralMeasure {K : Type*}
    [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {q me b1 c x I0 Rsep Rjoin : K}
    [hpiv : TwoEndpointPivotalClosedLoopUnit K q c]
    (hq : 1 < q) (hu : IsUnit q) (uρ : IsUnit (1 - Ring.inverse q))
    (hme : IsUnit me) (hb1 : IsUnit b1)
    (hx0 : 0 ≤ x) (hx1 : x < 1) (ux : IsUnit (1 - x))
    (hI : I0 ^ 2 = me) (hR : Rsep - Rjoin = b1) :
    me * c * diracSpectralMeasure (Ring.inverse q) * b1 =
        me * (q * spectralMultiplierM1 (Ring.inverse q)) * b1 ∧
      LinearSpectralMeasure K q me b1
        (me * c * diracSpectralMeasure (Ring.inverse q) * b1) ∧
      (LinearSpectralMeasure K q me b1
          (spectralScaledBinding I0 (q * spectralMultiplierM1 x) Rsep Rjoin) ↔
        x = Ring.inverse q) ∧
      q * spectralMultiplierM1 (Ring.inverse q) - spectralMultiplierM1 (Ring.inverse q) =
        (q - 1) * spectralMultiplierM1 (Ring.inverse q) ∧
      0 < q * spectralMultiplierM1 (Ring.inverse q) - spectralMultiplierM1 (Ring.inverse q) := by
  have hbridge := (twoEndpointPivotalClosedLoopUnit_iff_cleared (c := c) hu).2 hpiv
  have hpw :
      me * c * diracSpectralMeasure (Ring.inverse q) * b1 =
        me * (q * spectralMultiplierM1 (Ring.inverse q)) * b1 := by
    calc me * c * diracSpectralMeasure (Ring.inverse q) * b1
        = me * (c * diracSpectralMeasure (Ring.inverse q)) * b1 := by ring
      _ = me * (q * spectralMultiplierM1 (Ring.inverse q)) * b1 := by rw [hbridge]
  obtain ⟨hρ0, hρ1⟩ := inverse_mem_Ioo hq hu
  have hM_pos : 0 < spectralMultiplierM1 (Ring.inverse q) :=
    spectralMultiplierM1_pos hρ0.le hρ1 uρ
  have hdiff :
      q * spectralMultiplierM1 (Ring.inverse q) - spectralMultiplierM1 (Ring.inverse q) =
        (q - 1) * spectralMultiplierM1 (Ring.inverse q) := by ring
  refine ⟨hpw, ⟨hpw⟩,
    linearSpectralMeasure_rayleigh_iff hq hu hx0 hx1 ux uρ hme hb1 hI hR,
    hdiff, ?_⟩
  rw [hdiff]
  exact mul_pos (sub_pos.mpr hq) hM_pos

end PivotalSpectralPairWeight

/-! ## §2. `Λ_FCC` Tetrahedral–Octahedral Delaunay Honeycomb, Euler Void Identity & Hodge-2 Grading -/

section FccTetrahedralOctahedralHoneycomb

/-- **`Λ_FCC` Bipartite Tetrahedral–Octahedral Face Balance & Polyhedral Hodge-2 Trace
(`fcc_bipartite_delaunay_face_balance`).**
In any finite subcomplex of the `Λ_FCC` Delaunay honeycomb, no two regular tetrahedra and no two
regular octahedra share a `2`-face. Partitioning the `F` triangular `2`-faces into
`F = F₀₀ + F₁₀ + F₀₁ + F₁₁` by `(tet incidence ∈ {0,1}, oct incidence ∈ {0,1})` with
`4 * T = F₁₀ + F₁₁` and `8 * O_int = F₀₁ + F₁₁` proves over `[CommRing R]`:
1. `4 * (T - 2 * O_int) = F₁₀ - F₀₁` (exact boundary-face control of the bulk `T = 2 O_int` ratio);
2. `F - F₀₀ = 4 * (T + 2 * O_int) - F₁₁` (effective cell count `N_α^eff = T + 2 O_int`);
3. `3 * F + 4 * T + 8 * O_int = 3 * F₀₀ + 4 * (F₁₀ + F₀₁) + 5 * F₁₁`;
4. When `F₀₀ = 0`, `3 * F + 4 * T + 8 * O_int = 16 * (T + 2 * O_int) - 3 * F₁₁`
   (generalising the pure tetrahedral `16 N_α - 3 F_int` trace to the filled `Λ_FCC` honeycomb). -/
theorem fcc_bipartite_delaunay_face_balance {R : Type*} [CommRing R]
    {F T O_int F00 F10 F01 F11 : R}
    (hF : F = F00 + F10 + F01 + F11)
    (hT : 4 * T = F10 + F11)
    (hO : 8 * O_int = F01 + F11) :
    4 * (T - 2 * O_int) = F10 - F01 ∧
      F - F00 = 4 * (T + 2 * O_int) - F11 ∧
      3 * F + 4 * T + 8 * O_int = 3 * F00 + 4 * (F10 + F01) + 5 * F11 ∧
      (F00 = 0 → 3 * F + 4 * T + 8 * O_int = 16 * (T + 2 * O_int) - 3 * F11) := by
  refine ⟨?_, ?_, ?_, fun h0 => ?_⟩
  · linear_combination hT - hO
  · linear_combination hF - hT - hO
  · linear_combination 3 * hF + hT + hO
  · subst h0
    linear_combination 3 * hF - 3 * hT - 3 * hO

/-- **Polyhedral vs Tetrahedral-Clique Euler Characteristic Identity
(`polyhedral_euler_void_identity`).**
Over `[CommRing R]`, whenever the filled tetrahedral–octahedral polyhedral complex is contractible
(`V - E + F - T - O_int = 1`), the tetrahedral-only clique complex Euler characteristic
`χ_tet = V - E + F - T` satisfies `χ_tet = 1 + O_int` (`χ_tet - 1 = O_int`, counting the `O_int`
unfilled `S²` octahedral cavities). -/
theorem polyhedral_euler_void_identity {R : Type*} [CommRing R]
    {V E F T O_int : R}
    (hchi : V - E + F - T - O_int = 1) :
    V - E + F - T = 1 + O_int ∧ (V - E + F - T) - 1 = O_int := by
  refine ⟨?_, ?_⟩
  · linear_combination hchi
  · linear_combination hchi

/-- **Zero Complete Octahedra for `A ≤ 5` (`octahedra_empty_of_card_le_five`).**
If every complete octahedron `o ∈ octs` is represented by a `6`-element vertex subset
`verts o ⊆ V` (`(verts o).card = 6`) and `V.card ≤ 5` (covering `K₂, K₃, K₄` — deuteron, triton,
helion, `${}^4\mathrm{He}`, and `A = 5`), then `octs = ∅`. -/
theorem octahedra_empty_of_card_le_five {α ι : Type*} [DecidableEq ι]
    (V : Finset α) (octs : Finset ι) (verts : ι → Finset α)
    (hsub : ∀ o ∈ octs, verts o ⊆ V)
    (hcard6 : ∀ o ∈ octs, (verts o).card = 6)
    (hV : V.card ≤ 5) :
    octs = ∅ := by
  refine Finset.eq_empty_of_forall_notMem fun o ho => ?_
  have hle : (verts o).card ≤ V.card := Finset.card_le_card (hsub o ho)
  have h6 : (verts o).card = 6 := hcard6 o ho
  omega

end FccTetrahedralOctahedralHoneycomb

/-! ## §3. Polar Four-Hinge Color-Tube Triangulation, Linear `O(A)` Bounds & Isobaric `Q_β` Invariance -/

section ColorTubeExtensiveChannel

/-- Number of octahedral edges (`octAdj u v = true`) among the `4` equatorial vertices orthogonal
to polar axis `(p, (p + 3) % 6)` in `K_{2,2,2}` (counting ordered adjacent pairs, so `8` ordered
pairs = `4` undirected equatorial cycle edges = `4` cyclic Turaev–Viro hinges around the polar
color-tube chord). -/
def polarEquatorOrderedEdges (p : Fin 3) : ℕ :=
  let poles : List (Fin 6) := [⟨p.val, by omega⟩, ⟨p.val + 3, by omega⟩]
  let eqVerts : List (Fin 6) := (List.finRange 6).filter fun v => !(poles.contains v)
  (eqVerts.flatMap fun u => (eqVerts.filter fun v => octAdj u v)).length

/-- **Constructive Polar Color-Axis Four-Hinge Verification (`octahedron_polar_equator_four_edges`).**
Along each of the three opposite polar color-tube axes `(0,3)`, `(1,4)`, `(2,5)` of `K_{2,2,2}`,
the remaining `4` equatorial vertices induce `8` ordered adjacencies (`4` cyclic equatorial edges),
splitting the `8` octahedral faces into `4` interior tetrahedra around the polar chord meeting
across `4` cyclic `2`-tetrahedron Turaev–Viro hinges. -/
theorem octahedron_polar_equator_four_edges :
    polarEquatorOrderedEdges 0 = 8 ∧
      polarEquatorOrderedEdges 1 = 8 ∧
      polarEquatorOrderedEdges 2 = 8 := by
  decide

/-- **Explicit `[Conditional]` Hypothesis (`InterNucleonColorTubeExtensiveChannel`, no global
instance):**
carrier for `conj:inter-nucleon-color-tube` / `OctahedralCellTerm`, asserting that filling the
`O_int` complete octahedral color-tube cavities adds `w_tube * ∑ o ∈ octs, cap o` to the base
tetrahedral strong binding (`w_tube = 4 * w_hinge = 4 * b * ρ² * η_tv` on the `4`-hinge polar
Turaev–Viro triangulation, or `w_tube = b * ρ⁴` under `ShellingProductWeight`). -/
class InterNucleonColorTubeExtensiveChannel {K ι : Type*} [CommRing K]
    (strong base w_tube : K) (octs : Finset ι) (cap : ι → K) : Prop where
  strong_eq : strong = base + w_tube * ∑ o ∈ octs, cap o

/-- `InterNucleonColorTubeExtensiveChannel` induces `OctahedralCellTerm` over any strict linearly
ordered commutative ring. -/
theorem octahedralCellTerm_of_colorTube {K ι : Type*}
    [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {strong base w_tube : K} {octs : Finset ι} {cap : ι → K}
    [h : InterNucleonColorTubeExtensiveChannel strong base w_tube octs cap] :
    OctahedralCellTerm strong base w_tube octs cap :=
  ⟨h.strong_eq⟩

/-- **Light-Cluster Invariance (`colorTube_vanishes_le_five`).**
Over any `[CommRing K]`, under `[InterNucleonColorTubeExtensiveChannel strong base w_tube octs cap]`,
if every `o ∈ octs` is a `6`-vertex subset of a cluster `V` with `V.card ≤ 5` (in particular for
all `A ≤ 4`: deuteron `K₂`, triton/helion `K₃`, and `${}^4\mathrm{He}` `K₄`), then `octs = ∅` and
`strong = base` identically (`0` shift on light clusters). -/
theorem colorTube_vanishes_le_five {K α ι : Type*} [CommRing K] [DecidableEq ι]
    {strong base w_tube : K} {octs : Finset ι} {cap : ι → K}
    [h : InterNucleonColorTubeExtensiveChannel strong base w_tube octs cap]
    (V : Finset α) (verts : ι → Finset α)
    (hsub : ∀ o ∈ octs, verts o ⊆ V)
    (hcard6 : ∀ o ∈ octs, (verts o).card = 6)
    (hV : V.card ≤ 5) :
    octs = ∅ ∧ strong = base := by
  have hempty : octs = ∅ := octahedra_empty_of_card_le_five V octs verts hsub hcard6 hV
  refine ⟨hempty, ?_⟩
  rw [h.strong_eq, hempty]
  simp

/-- **Two-Sided Extensive Linear `O(A)` Saturation Bounds (`colorTube_extensive_bounds`).**
Over any strict linearly ordered commutative ring `K`, if `0 ≤ w_tube` and every complete
octahedron satisfies `c_min ≤ cap o ≤ c_max` (for instance `cap o ≥ 1/4` at maximum interior
`Λ_FCC` degree `12` under the `3`-strand port cap, `cap o ≤ 1` everywhere), then
`w_tube * octs.card * c_min ≤ strong - base ≤ w_tube * octs.card * c_max`, and combining with
`4 * (T - 2 * O_int) = F₁₀ - F₀₁` relates `8 * (strong - base)` directly to `4 * T - (F₁₀ - F₀₁)`. -/
theorem colorTube_extensive_bounds {K ι : Type*}
    [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {strong base w_tube c_min c_max : K} {octs : Finset ι} {cap : ι → K}
    [h : InterNucleonColorTubeExtensiveChannel strong base w_tube octs cap]
    (hw : 0 ≤ w_tube)
    (hlo : ∀ o ∈ octs, c_min ≤ cap o)
    (hhi : ∀ o ∈ octs, cap o ≤ c_max) :
    w_tube * (octs.card : K) * c_min ≤ strong - base ∧
      strong - base ≤ w_tube * (octs.card : K) * c_max := by
  have hdiff : strong - base = w_tube * ∑ o ∈ octs, cap o := by
    linear_combination h.strong_eq
  have hsum_lo : (octs.card : K) * c_min ≤ ∑ o ∈ octs, cap o := by
    calc (octs.card : K) * c_min
        = ∑ _o ∈ octs, c_min := by simp [mul_comm]
      _ ≤ ∑ o ∈ octs, cap o := Finset.sum_le_sum hlo
  have hsum_hi : ∑ o ∈ octs, cap o ≤ (octs.card : K) * c_max := by
    calc ∑ o ∈ octs, cap o
        ≤ ∑ _o ∈ octs, c_max := Finset.sum_le_sum hhi
      _ = (octs.card : K) * c_max := by simp [mul_comm]
  rw [hdiff]
  refine ⟨?_, ?_⟩
  · calc w_tube * (octs.card : K) * c_min
        = w_tube * ((octs.card : K) * c_min) := by ring
      _ ≤ w_tube * ∑ o ∈ octs, cap o := mul_le_mul_of_nonneg_left hsum_lo hw
  · calc w_tube * ∑ o ∈ octs, cap o
        ≤ w_tube * ((octs.card : K) * c_max) := mul_le_mul_of_nonneg_left hsum_hi hw
      _ = w_tube * (octs.card : K) * c_max := by ring

/-- **Isobaric `Q_{β⁻}` Invariance vs Four-Nucleon `Q_α` Separation Slope
(`colorTube_flavorBlind_preserves_isobaric_qbeta`).**
Over any `[CommRing R]`, for any base binding functional `B_base : ℕ → ℕ → R` and any flavor-blind
extensive color-tube term `ΔB_tube : ℕ → R` depending only on mass number `A = Z + N`
(`B_tot(Z, N) = B_base(Z, N) + ΔB_tube(Z + N)`):
1. On every `β⁻` transition `(Z, N) → (Z + 1, N - 1)` with `1 ≤ N`, `ΔB_tube` cancels identically:
   `q_n + B_tot(Z + 1, N - 1) - B_tot(Z, N) = q_n + B_base(Z + 1, N - 1) - B_base(Z, N)`;
2. On every `α`-decay transition `(Z + 2, N + 2) → (Z, N) + (2, 2)` where `ΔB_tube 4 = 0`,
   the `α`-decay `Q`-value shifts by `-(ΔB_tube(Z + N + 4) - ΔB_tube(Z + N))` (lifting the
   four-nucleon separation slope `B_tot(Z + 2, N + 2) - B_tot(Z, N)` by
   `ΔB_tube(Z + N + 4) - ΔB_tube(Z + N)`). -/
theorem colorTube_flavorBlind_preserves_isobaric_qbeta {R : Type*} [CommRing R]
    (B_base : ℕ → ℕ → R) (ΔB_tube : ℕ → R) (q_n B_alpha : R) :
    let B_tot : ℕ → ℕ → R := fun Z N => B_base Z N + ΔB_tube (Z + N)
    (∀ Z N : ℕ, 1 ≤ N →
      q_n + B_tot (Z + 1) (N - 1) - B_tot Z N =
        q_n + B_base (Z + 1) (N - 1) - B_base Z N) ∧
      (ΔB_tube 4 = 0 → ∀ Z N : ℕ,
        (B_tot Z N + B_tot 2 2 - B_tot (Z + 2) (N + 2)) =
          (B_base Z N + B_base 2 2 - B_base (Z + 2) (N + 2)) -
            (ΔB_tube (Z + N + 4) - ΔB_tube (Z + N)) ∧
          (B_alpha + B_tot Z N - B_tot (Z + 2) (N + 2)) =
            (B_alpha + B_base Z N - B_base (Z + 2) (N + 2)) -
              (ΔB_tube (Z + N + 4) - ΔB_tube (Z + N))) := by
  dsimp only
  refine ⟨fun Z N hN => ?_, fun h4 Z N => ?_⟩
  · have hA : (Z + 1) + (N - 1) = Z + N := by omega
    rw [hA]
    ring
  · have h22 : (2 : ℕ) + 2 = 4 := rfl
    have hA4 : (Z + 2) + (N + 2) = Z + N + 4 := by omega
    rw [h22, h4, hA4]
    constructor <;> ring

end ColorTubeExtensiveChannel

/-! ## §4. Master Packaged Stage-`T2` Theorem (`colorTube_extensive_and_spectralPairWeight_package`) -/

/-- **Master Packaged Theorem (`colorTube_extensive_and_spectralPairWeight_package`):**
bundles the two-endpoint pivotal framing ratio `z_D = q² s_sym`, the closed-loop pivotal Casimir
series `q · S₂(q⁻¹, N)` and `LinearSpectralMeasure` Rayleigh bridge, the `Λ_FCC` bipartite
tetrahedral–octahedral face-balance and Hodge-`2` trace `16 (T + 2 O_int) - 3 F₁₁` with Euler void
identity `χ_tet - 1 = O_int`, constructive `4`-hinge polar color-axis verification on `K_{2,2,2}`,
exact vanishing on `A ≤ 5` (`K₂, K₃, K₄`), linear `O(A)` extensive bounds, and isobaric `Q_{β⁻}`
invariance. -/
theorem colorTube_extensive_and_spectralPairWeight_package :
    (∀ {R : Type} [CommRing R] {q q_inv z_D s_sym ρ : R} (N : ℕ),
      q * q_inv = 1 → z_D * (q ^ 2 + 1) = q ^ 3 → s_sym * (q + q_inv) = 1 →
      (z_D * (q + q_inv) = q ^ 2 ∧ z_D = q ^ 2 * s_sym) ∧
        ((∑ k ∈ Finset.Icc 1 N, (k : R) ^ 2 * pivotalFramedModeWeight q ρ k) =
            q * casimirGeneratingTrunc ρ N ∧
          (1 - ρ) ^ 3 * (∑ k ∈ Finset.Icc 1 N, (k : R) ^ 2 * pivotalFramedModeWeight q ρ k) =
            q * (1 + ρ) -
              q * ρ ^ N * (((N : R) + 1) ^ 2 - (2 * (N : R) ^ 2 + 2 * (N : R) - 1) * ρ +
                (N : R) ^ 2 * ρ ^ 2) ∧
          (q * ρ = 1 → q * (1 + ρ) = 1 + q))) ∧
    (∀ {K : Type} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
       {q me b1 c x I0 Rsep Rjoin : K}
       [TwoEndpointPivotalClosedLoopUnit K q c],
      1 < q → IsUnit q → IsUnit (1 - Ring.inverse q) → IsUnit me → IsUnit b1 →
      0 ≤ x → x < 1 → IsUnit (1 - x) → I0 ^ 2 = me → Rsep - Rjoin = b1 →
      me * c * diracSpectralMeasure (Ring.inverse q) * b1 =
          me * (q * spectralMultiplierM1 (Ring.inverse q)) * b1 ∧
        LinearSpectralMeasure K q me b1
          (me * c * diracSpectralMeasure (Ring.inverse q) * b1) ∧
        (LinearSpectralMeasure K q me b1
            (spectralScaledBinding I0 (q * spectralMultiplierM1 x) Rsep Rjoin) ↔
          x = Ring.inverse q) ∧
        q * spectralMultiplierM1 (Ring.inverse q) - spectralMultiplierM1 (Ring.inverse q) =
          (q - 1) * spectralMultiplierM1 (Ring.inverse q) ∧
        0 < q * spectralMultiplierM1 (Ring.inverse q) - spectralMultiplierM1 (Ring.inverse q)) ∧
    ((∀ {R : Type} [CommRing R] {V E F T O_int F00 F10 F01 F11 : R},
        F = F00 + F10 + F01 + F11 → 4 * T = F10 + F11 → 8 * O_int = F01 + F11 →
        V - E + F - T - O_int = 1 →
        (4 * (T - 2 * O_int) = F10 - F01 ∧
          F - F00 = 4 * (T + 2 * O_int) - F11 ∧
          3 * F + 4 * T + 8 * O_int = 3 * F00 + 4 * (F10 + F01) + 5 * F11 ∧
          (F00 = 0 → 3 * F + 4 * T + 8 * O_int = 16 * (T + 2 * O_int) - 3 * F11)) ∧
          (V - E + F - T = 1 + O_int ∧ (V - E + F - T) - 1 = O_int)) ∧
      (polarEquatorOrderedEdges 0 = 8 ∧
        polarEquatorOrderedEdges 1 = 8 ∧
        polarEquatorOrderedEdges 2 = 8)) ∧
    ((∀ {K α ι : Type} [CommRing K] [DecidableEq ι]
        {strong base w_tube : K} {octs : Finset ι} {cap : ι → K}
        [InterNucleonColorTubeExtensiveChannel strong base w_tube octs cap]
        (V : Finset α) (verts : ι → Finset α),
        (∀ o ∈ octs, verts o ⊆ V) → (∀ o ∈ octs, (verts o).card = 6) → V.card ≤ 5 →
        octs = ∅ ∧ strong = base) ∧
      (∀ {K ι : Type} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
         {strong base w_tube c_min c_max : K} {octs : Finset ι} {cap : ι → K}
         [InterNucleonColorTubeExtensiveChannel strong base w_tube octs cap],
        0 ≤ w_tube → (∀ o ∈ octs, c_min ≤ cap o) → (∀ o ∈ octs, cap o ≤ c_max) →
        w_tube * (octs.card : K) * c_min ≤ strong - base ∧
          strong - base ≤ w_tube * (octs.card : K) * c_max) ∧
      (∀ {R : Type} [CommRing R] (B_base : ℕ → ℕ → R) (ΔB_tube : ℕ → R) (q_n B_alpha : R),
        let B_tot : ℕ → ℕ → R := fun Z N => B_base Z N + ΔB_tube (Z + N)
        (∀ Z N : ℕ, 1 ≤ N →
          q_n + B_tot (Z + 1) (N - 1) - B_tot Z N =
            q_n + B_base (Z + 1) (N - 1) - B_base Z N) ∧
          (ΔB_tube 4 = 0 → ∀ Z N : ℕ,
            (B_tot Z N + B_tot 2 2 - B_tot (Z + 2) (N + 2)) =
              (B_base Z N + B_base 2 2 - B_base (Z + 2) (N + 2)) -
                (ΔB_tube (Z + N + 4) - ΔB_tube (Z + N)) ∧
              (B_alpha + B_tot Z N - B_tot (Z + 2) (N + 2)) =
                (B_alpha + B_base Z N - B_base (Z + 2) (N + 2)) -
                  (ΔB_tube (Z + N + 4) - ΔB_tube (Z + N))))) := by
  refine ⟨?_, ?_, ⟨?_, octahedron_polar_equator_four_edges⟩, ⟨?_, ?_, ?_⟩⟩
  · intro R _ q q_inv z_D s_sym ρ N hq hz hs
    exact ⟨pivotalMarkovEndpointRatio_cleared hq hz hs,
      pivotal_spectral_series_eq_q_mul_casimir q ρ N⟩
  · intro K _ _ _ q me b1 c x I0 Rsep Rjoin _ hq hu uρ hme hb1 hx0 hx1 ux hI hR
    exact pivotal_bridge_discharges_linearSpectralMeasure
      (c := c) hq hu uρ hme hb1 hx0 hx1 ux hI hR
  · intro R _ V E F T O_int F00 F10 F01 F11 hF hT hO hchi
    exact ⟨fcc_bipartite_delaunay_face_balance hF hT hO,
      polyhedral_euler_void_identity hchi⟩
  · intro K α ι _ _ strong base w_tube octs cap _ V verts hsub hcard6 hV
    exact colorTube_vanishes_le_five (w_tube := w_tube) (cap := cap) V verts hsub hcard6 hV
  · intro K ι _ _ _ strong base w_tube c_min c_max octs cap _ hw hlo hhi
    exact colorTube_extensive_bounds (cap := cap) hw hlo hhi
  · intro R _ B_base ΔB_tube q_n B_alpha
    exact colorTube_flavorBlind_preserves_isobaric_qbeta B_base ΔB_tube q_n B_alpha

end QOU.Nuclear.ColorTubeExtensiveChannelAndSpectralPairWeight
