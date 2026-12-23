/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.Electrical.CitedStarTriangle
import MathlibExt.Electrical.SeriesSubdivision
import MathlibExt.Electrical.StellarRefinement
import ToricConicOpt.CollisionBarrier
import ToricConicOpt.LagrangianCollisionFlow
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Data.Fintype.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Electrical Collision Saddle, Kennelly Invariance, Augmented Dirichlet Lift, & Rebound Force

Constructive algebraic and ordered-field bridge connecting Kirchhoff/Kron electrical networks
(`MathlibExt.Electrical`), minimax state-transition barriers (`ToricConicOpt.CollisionBarrier`),
and Lagrangian dual landscapes (`ToricConicOpt.LagrangianCollisionFlow`), with zero
transcendental imports and zero axioms beyond Lean's standard kernel:

1. **Elastic Invariance (`kennelly_star_triangle_r3_exact`, `series_and_signed_parallel_r2_exact`,
   `conjugation_preserves_trace`, `writhe_invariant_r2_r3`):**
   - Eliminating a degree-3 star pocket recovers Kennelly's exact triangle conductances on all
     three boundary pairs simultaneously (`kron_r3_star_to_triangle_exact`).
   - Series two-edge elimination and signed `+δ / -δ` parallel cancellation leave boundary
     response and graph Laplacians invariant.
   - Matrix conjugation preserves trace and character-violation norms; signed crossing writhe is
     invariant under Reidemeister II and III and changes by `±1 ≠ 0` under a single boundary twist.

2. **Thomson Current Localization & Rank-1 Perturbation
   (`thomson_edge_power_zero_iff_current_zero`, `dirichlet_rank_one_edge_perturbation`):**
   - Edge Dirichlet power `(1/2) c_e (φ_u - φ_v)^2` vanishes if and only if edge current vanishes.
   - Modifying an unordered edge `{u, v}` by `Δc` shifts the Thomson potential energy
     `(1/2) ⟨φ, Δφ⟩` by `(1/2) Δc (φ_u - φ_v)^2`, vanishing identically on zero-current spectator
     subgraphs and concentrating sensitivity on active inter-cluster bridges.

3. **Sequential Minimax vs. Parallel Cut Composition
   (`sequential_gap_eq_max_and_avg_counterexample`, `parallel_cut_cost_eq_sum`):**
   - Sequential walks compose by `max` (`CollisionBarrier.reach_ultrametric`), never by arithmetic
     averaging or additive step sums; simultaneous parallel bond cuts compose additively.

4. **Augmented-Dirichlet Resolution of Complementary-Slackness Tie Flatness
   (`complementary_slackness_ties_fractional_support`,
   `augmented_dirichlet_strictly_separates_confined`):**
   - Every positive-weight state in an optimal primal relaxation mixture ties at `L_μ(s) = g*`,
     whether feasible or infeasible.
   - Adding the quadratic Dirichlet penalty `(ρ / 2) ∑_j max(0, -χ_j(s))^2` leaves feasible heights
     unchanged, lifts every infeasible state strictly above `g*` for all `ρ > 0`, and lifts any
     finite infeasible set strictly above any feasible target state above an explicit threshold.

5. **Inward Compliance Saturation & Outward Rebound Force
   (`rebound_force_scalar_mode`, `rebound_force_from_cushion_saturation`,
   `restitution_regimes_from_unitarity`):**
   - Combining bounded inward compliance absorption `-κ D(y)` with the quadratic violation wall
     `(ρ / 2) y^2` produces grazing inward capture (`U'_eff(0) < 0`), universal strong convexity,
     and strictly positive outward restoring force `F_rebound(y) > 0` past saturation `y > κ α / ρ`.
-/

set_option autoImplicit false

namespace ToricConicOpt.ElectricalCollisionSaddle

open Finset Matrix
open QOU.Optimization.CollisionBarrier
open QOU.Optimization.LagrangianCollisionFlow

/-! ## §1. Elastic Invariance: Kennelly R3, Series/Parallel R2, Conjugation, & Writhe -/

section ElasticInvariance

/-- Clearing-denominators polynomial form of Kennelly's star–triangle identity over any
commutative ring `R`. -/
theorem kennelly_star_degree_ring {R : Type*} [CommRing R] (x y z : R) :
    let s := x * y + y * z + z * x
    x * z + x * y + y * z = s := by
  intro s
  dsimp only [s]
  ring

/-- **Kennelly Star–Triangle R3 Exactness (`kennelly_star_triangle_r3_exact`):**
Over any field `K`, given nonzero triangle conductances `(x, y, z)` with nonzero
`s = x * y + y * z + z * x`, eliminating the interior star centre with legs
`g_a = s / y`, `g_b = s / z`, `g_c = s / x` recovers all three triangle conductances
`(x, y, z)` simultaneously and agrees with `MathlibExt.Electrical.Cited.kennellyYDelta`. -/
theorem kennelly_star_triangle_r3_exact {K : Type*} [Field K] {x y z : K}
    (hx : x ≠ 0) (hy : y ≠ 0) (hz : z ≠ 0)
    (hs : x * y + y * z + z * x ≠ 0) :
    let s := x * y + y * z + z * x
    let ga := s / y
    let gb := s / z
    let gc := s / x
    let d := ga + gb + gc
    ga * gb / d = x ∧ gb * gc / d = y ∧ gc * ga / d = z ∧
      MathlibExt.Electrical.Cited.kennellyYDelta gc ga gb = (x, y, z) := by
  intro s ga gb gc d
  have hs' : s ≠ 0 := hs
  have hsum : d = s ^ 2 / (x * y * z) := by
    dsimp only [d, ga, gb, gc, s]
    field_simp
    ring
  have _hd_ne : d ≠ 0 := by
    rw [hsum]
    exact div_ne_zero (pow_ne_zero 2 hs') (mul_ne_zero (mul_ne_zero hx hy) hz)
  have h1 : ga * gb / d = x := by
    rw [hsum]
    dsimp only [ga, gb]
    field_simp
  have h2 : gb * gc / d = y := by
    rw [hsum]
    dsimp only [gb, gc]
    field_simp
  have h3 : gc * ga / d = z := by
    rw [hsum]
    dsimp only [gc, ga]
    field_simp
  refine ⟨h1, h2, h3, ?_⟩
  simp only [MathlibExt.Electrical.Cited.kennellyYDelta, Prod.mk.injEq]
  have hd_perm : gc + ga + gb = d := by
    dsimp only [d]
    ring
  rw [hd_perm, mul_comm gc gb]
  exact ⟨h1, h2, h3⟩

/-- **Network-level Kron exactness of a degree-3 star pocket (`kron_r3_star_to_triangle_exact`):**
On a connected Liouville network `N` over an ordered field `K`, eliminating an interior degree-3
star vertex `u` with legs `s / y, s / z, s / x` (`x, y, z > 0`) restores `(x, y, z)` on all three
terminal pairs `(ab, bc, ca)`. -/
theorem kron_r3_star_to_triangle_exact
    {V : Type*} [Fintype V] [DecidableEq V]
    {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (N : MathlibExt.Electrical.Network V K) (hL : N.Liouville) (hN : N.Connected)
    (u : V) (hS : (univ.erase u).Nonempty)
    {a b c : (univ.erase u : Finset V)}
    (hab : a ≠ b) (hbc : b ≠ c) (hca : c ≠ a)
    {x y z : K} (hx : 0 < x) (hy : 0 < y) (hz : 0 < z)
    (hua : N.c u a = (x * y + y * z + z * x) / y)
    (hub : N.c u b = (x * y + y * z + z * x) / z)
    (huc : N.c u c = (x * y + y * z + z * x) / x)
    (hother : ∀ w, w ≠ (a : V) → w ≠ b → w ≠ c → N.c u w = 0) :
    (N.kron hL hS hN).c a b = N.c a b + x ∧
      (N.kron hL hS hN).c b c = N.c b c + y ∧
      (N.kron hL hS hN).c c a = N.c c a + z := by
  have habV : (a : V) ≠ b := Subtype.coe_injective.ne hab
  have hbcV : (b : V) ≠ c := Subtype.coe_injective.ne hbc
  have hcaV : (c : V) ≠ a := Subtype.coe_injective.ne hca
  refine ⟨?_, ?_, ?_⟩
  · exact N.stellar_exact hL hN u hS hab hbcV hcaV.symm hx hy hz hua hub huc hother
  · have hub' : N.c u b = (y * z + z * x + x * y) / z := by linear_combination hub
    have huc' : N.c u c = (y * z + z * x + x * y) / x := by linear_combination huc
    have hua' : N.c u a = (y * z + z * x + x * y) / y := by linear_combination hua
    exact N.stellar_exact hL hN u hS hbc hcaV habV.symm hy hz hx hub' huc' hua'
      (fun w hwb hwc hwa => hother w hwa hwb hwc)
  · have huc' : N.c u c = (z * x + x * y + y * z) / x := by linear_combination huc
    have hua' : N.c u a = (z * x + x * y + y * z) / y := by linear_combination hua
    have hub' : N.c u b = (z * x + x * y + y * z) / z := by linear_combination hub
    exact N.stellar_exact hL hN u hS hca habV hbcV.symm hz hx hy huc' hua' hub'
      (fun w hwc hwa hwb => hother w hwa hwb hwc)

/-- Symmetric conductance network over an arbitrary commutative ring `R`. -/
structure RingCondNet (V R : Type*) [CommRing R] where
  /-- Symmetric edge conductance `c x y`. -/
  c : V → V → R
  /-- Symmetry `c x y = c y x`. -/
  symm : ∀ x y, c x y = c y x

namespace RingCondNet

variable {V R : Type*} [Fintype V] [CommRing R]

/-- Ohm current `c x y * (φ x - φ y)` over `R`. -/
def current (N : RingCondNet V R) (φ : V → R) (x y : V) : R :=
  N.c x y * (φ x - φ y)

/-- Graph Laplacian `(Δ φ) x = ∑_y c x y * (φ x - φ y)` over `R`. -/
def lap (N : RingCondNet V R) (φ : V → R) (x : V) : R :=
  ∑ y, N.c x y * (φ x - φ y)

/-- Algebraic Green identity `∑_x ψ x * (Δ φ) x = ∑_x ∑_y c x y * (φ x - φ y) * ψ x`. -/
theorem green (N : RingCondNet V R) (φ ψ : V → R) :
    ∑ x, ψ x * N.lap φ x = ∑ x, ∑ y, N.c x y * (φ x - φ y) * ψ x := by
  simp only [lap, mul_sum]
  refine sum_congr rfl fun x _ => sum_congr rfl fun y _ => by ring

end RingCondNet

/-- Symmetric signed parallel superposition `+δ` and `-δ` on a `RingCondNet` over `[CommRing R]`. -/
def signedParallelCancel {V R : Type*} [CommRing R]
    (N : RingCondNet V R)
    (δ : V → V → R) (hδ : ∀ x y, δ x y = δ y x) :
    RingCondNet V R where
  c x y := N.c x y + δ x y + (-δ x y)
  symm x y := by rw [N.symm x y, hδ x y]

/-- **Series reduction & signed parallel Reidemeister-II exactness
(`series_and_signed_parallel_r2_exact`):**
1. Over any field `K` with `2 ≠ 0` and `c ≠ 0`, eliminating a series midpoint with equal legs
   `2 * c` and `2 * c` via star–mesh `(2c)(2c) / (2c + 2c)` recovers `c` identically (and on any
   connected loopless ordered-field network, `subdiv_effRes` preserves all effective resistances).
2. Over any commutative ring `R`, superposing opposite parallel conductances `+δ` and `-δ` leaves
   the network currents and graph Laplacian identically unchanged at every vertex. -/
theorem series_and_signed_parallel_r2_exact :
    (∀ {K : Type*} [Field K] {c : K}, (2 : K) ≠ 0 → c ≠ 0 →
      (2 * c) * (2 * c) / (2 * c + 2 * c) = c) ∧
    (∀ {V : Type*} [Fintype V] [DecidableEq V] [Nonempty V]
       {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       (N : MathlibExt.Electrical.Network V K) (_hN : N.Connected) (_hloop : ∀ x, N.c x x = 0)
       (a b : V),
       N.subdiv.effRes (Sum.inl a) (Sum.inl b) = N.effRes a b) ∧
    (∀ {V : Type*} [Fintype V] [DecidableEq V] {R : Type*} [CommRing R]
       (N : RingCondNet V R) (δ : V → V → R)
       (hδ : ∀ x y, δ x y = δ y x) (φ : V → R) (x y : V),
       (signedParallelCancel N δ hδ).current φ x y = N.current φ x y ∧
         (signedParallelCancel N δ hδ).lap φ x = N.lap φ x) := by
  refine ⟨?_, ?_, ?_⟩
  · intro K _ c h2 hc
    have hden : 2 * c + 2 * c ≠ 0 := by
      have h4 : 2 * c + 2 * c = (2 * 2) * c := by ring
      rw [h4]
      exact mul_ne_zero (mul_ne_zero h2 h2) hc
    exact (div_eq_iff hden).mpr (by ring)
  · intro V _ _ _ K _ _ _ N hN hloop a b
    exact N.subdiv_effRes hN hloop a b
  · intro V _ _ R _ N δ hδ φ x y
    constructor
    · simp [signedParallelCancel, RingCondNet.current]
    · simp [signedParallelCancel, RingCondNet.lap]

/-- **Conjugation preserves matrix trace (`conjugation_preserves_trace`):**
Over any commutative ring `R`, conjugating `W` by any pair `(g, g_inv)` with `g_inv * g = 1`
(in particular by any unit `u : (Matrix n n R)ˣ`) leaves `Matrix.trace` invariant, so elastic
conjugation steps incur zero character shift in every block. -/
theorem conjugation_preserves_trace {R : Type*} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n] :
    (∀ (g g_inv W : Matrix n n R), g_inv * g = 1 →
      Matrix.trace (g * W * g_inv) = Matrix.trace W) ∧
    (∀ (u : (Matrix n n R)ˣ) (W : Matrix n n R),
      Matrix.trace ((u : Matrix n n R) * W * (↑u⁻¹ : Matrix n n R)) = Matrix.trace W) := by
  refine ⟨?_, ?_⟩
  · intro g g_inv W hinv
    rw [Matrix.trace_mul_comm (g * W) g_inv, ← Matrix.mul_assoc, hinv, Matrix.one_mul]
  · intro u W
    rw [Matrix.trace_mul_comm ((u : Matrix n n R) * W) (↑u⁻¹ : Matrix n n R),
      ← Matrix.mul_assoc, Units.inv_mul, Matrix.one_mul]

/-- Signed Artin generator letter `(i, ±1)`. -/
structure SignedCrossing where
  /-- Strand generator index `i`. -/
  gen : ℕ
  /-- Crossing sign (`true` for `+1`, `false` for `-1`). -/
  pos : Bool
  deriving DecidableEq, Repr

/-- Integer sign `±1` of a `SignedCrossing`. -/
def crossingSign (x : SignedCrossing) : ℤ :=
  if x.pos then 1 else -1

/-- Exponent-sum writhe homomorphism `w : List SignedCrossing → ℤ`. -/
def writhe (w : List SignedCrossing) : ℤ :=
  (w.map crossingSign).sum

/-- `writhe` is additive under word concatenation. -/
theorem writhe_append (u v : List SignedCrossing) :
    writhe (u ++ v) = writhe u + writhe v := by
  simp [writhe, List.map_append, List.sum_append]

/-- **Writhe invariance under Reidemeister II & III vs. non-invariance under R1
(`writhe_invariant_r2_r3`):**
1. Inserting or cancelling `σ_i σ_i⁻¹` or `σ_i⁻¹ σ_i` anywhere in a word preserves `writhe`.
2. Applying `σ_i^ε σ_j^ε σ_i^ε ↔ σ_j^ε σ_i^ε σ_j^ε` anywhere in a word preserves `writhe`.
3. Inserting a single boundary twist `σ_i^ε` (`R1` / Markov stabilization) changes `writhe` by
   `±1 ≠ 0`, so writhe cannot change under interior `R2`/`R3` moves alone. -/
theorem writhe_invariant_r2_r3 (p s : List SignedCrossing) (i j : ℕ) (b : Bool) :
    writhe (p ++ [⟨i, true⟩, ⟨i, false⟩] ++ s) = writhe (p ++ s) ∧
      writhe (p ++ [⟨i, false⟩, ⟨i, true⟩] ++ s) = writhe (p ++ s) ∧
      writhe (p ++ [⟨i, b⟩, ⟨j, b⟩, ⟨i, b⟩] ++ s) =
        writhe (p ++ [⟨j, b⟩, ⟨i, b⟩, ⟨j, b⟩] ++ s) ∧
      writhe (p ++ [⟨i, b⟩] ++ s) ≠ writhe (p ++ s) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · simp [writhe, crossingSign]
  · simp [writhe, crossingSign]
  · cases b <;> simp [writhe, crossingSign]
  · cases b <;> simp [writhe, crossingSign]

end ElasticInvariance

/-! ## §2. Thomson Current Localization & Rank-1 Conductance Perturbation -/

section ThomsonLocalization

/-- **Thomson edge power vanishes iff edge current vanishes (`thomson_edge_power_zero_iff_current_zero`):**
On any network `N` over an ordered field `K`, for an active edge with `0 < N.c u v` and any
potential `φ : V → K`, the edge Thomson dissipation `(1 / 2) * N.c u v * (φ u - φ v) ^ 2`
vanishes if and only if the Ohm current `N.current φ u v` vanishes, if and only if `φ u = φ v`. -/
theorem thomson_edge_power_zero_iff_current_zero
    {V : Type*} [Fintype V] [DecidableEq V]
    {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (N : MathlibExt.Electrical.Network V K) (φ : V → K) {u v : V} (hc : 0 < N.c u v) :
    ((1 / 2 : K) * N.c u v * (φ u - φ v) ^ 2 = 0 ↔ N.current φ u v = 0) ∧
      (N.current φ u v = 0 ↔ φ u = φ v) := by
  have hc_ne : N.c u v ≠ 0 := hc.ne'
  have hhalf_ne : (1 / 2 : K) ≠ 0 := by norm_num
  have hcur : N.current φ u v = 0 ↔ φ u = φ v := by
    unfold MathlibExt.Electrical.Network.current
    rw [mul_eq_zero, or_iff_right hc_ne, sub_eq_zero]
  refine ⟨?_, hcur⟩
  rw [hcur, mul_assoc, mul_eq_zero, or_iff_right hhalf_ne, mul_eq_zero, or_iff_right hc_ne,
    sq_eq_zero_iff, sub_eq_zero]

/-- Symmetric rank-1 conductance perturbation of a single unordered edge `{u, v}` by `dc`. -/
def perturbEdge {V R : Type*} [DecidableEq V] [CommRing R]
    (N : RingCondNet V R) (u v : V) (dc : R) :
    RingCondNet V R where
  c x y := N.c x y + if (x = u ∧ y = v) ∨ (x = v ∧ y = u) then dc else 0
  symm x y := by
    rw [N.symm x y]
    congr 1
    by_cases h1 : x = u ∧ y = v
    · rcases h1 with ⟨rfl, rfl⟩
      simp
    · by_cases h2 : x = v ∧ y = u
      · rcases h2 with ⟨rfl, rfl⟩
        simp
      · have h3 : ¬ ((y = u ∧ x = v) ∨ (y = v ∧ x = u)) := by tauto
        simp [h1, h2, h3]

/-- Ring-level rank-1 conductance perturbation of `⟨φ, Δφ⟩`. -/
lemma dirichlet_rank_one_edge_perturbation_ring
    {V : Type*} [Fintype V] [DecidableEq V] {R : Type*} [CommRing R]
    (N : RingCondNet V R) {u v : V} (huv : u ≠ v) (dc : R) (φ : V → R) :
    (∑ x, φ x * (perturbEdge N u v dc).lap φ x) - (∑ x, φ x * N.lap φ x) =
      dc * (φ u - φ v) ^ 2 := by
  rw [(perturbEdge N u v dc).green φ φ, N.green φ φ, ← sum_sub_distrib]
  have hinner :
      ∀ x, (∑ y, (perturbEdge N u v dc).c x y * (φ x - φ y) * φ x) -
          (∑ y, N.c x y * (φ x - φ y) * φ x) =
        ∑ y, (if (x = u ∧ y = v) ∨ (x = v ∧ y = u) then dc * (φ x - φ y) * φ x else 0) := by
    intro x
    rw [← sum_sub_distrib]
    refine sum_congr rfl fun y _ => ?_
    simp only [perturbEdge]
    split_ifs <;> ring
  simp_rw [hinner]
  have hrow :
      ∀ x, (∑ y, if (x = u ∧ y = v) ∨ (x = v ∧ y = u) then dc * (φ x - φ y) * φ x else 0) =
        (if x = u then dc * (φ u - φ v) * φ u else 0) +
          (if x = v then dc * (φ v - φ u) * φ v else 0) := by
    intro x
    by_cases hxu : x = u
    · subst hxu
      have hne : x ≠ v := huv
      simp [hne]
    · by_cases hxv : x = v
      · subst hxv
        simp [hxu]
      · simp [hxu, hxv]
  simp_rw [hrow, sum_add_distrib, sum_ite_eq', mem_univ, if_true]
  ring

/-- **Rank-1 conductance perturbation of Dirichlet / Thomson energy
(`dirichlet_rank_one_edge_perturbation`):**
1. Over any commutative ring `R`, modifying an unordered edge `{u, v}` (`u ≠ v`) by `dc` shifts
   the quadratic form `⟨φ, Δφ⟩ = ∑_x φ(x) (Δφ)(x)` by `dc * (φ u - φ v) ^ 2`.
2. Over any ordered field `K`, multiplying by `1 / 2` gives the Thomson energy sensitivity
   `(1 / 2) ⟨φ, Δ_{N'} φ⟩ - (1 / 2) ⟨φ, Δ_N φ⟩ = (1 / 2) * dc * (φ u - φ v) ^ 2`, which vanishes
   identically whenever `φ u = φ v` (zero-current spectator edges). -/
theorem dirichlet_rank_one_edge_perturbation :
    (∀ {V : Type*} [Fintype V] [DecidableEq V] {R : Type*} [CommRing R]
       (N : RingCondNet V R) {u v : V} (_huv : u ≠ v) (dc : R) (φ : V → R),
       (∑ x, φ x * (perturbEdge N u v dc).lap φ x) - (∑ x, φ x * N.lap φ x) =
         dc * (φ u - φ v) ^ 2) ∧
    (∀ {V : Type*} [Fintype V] [DecidableEq V]
       {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       (N : RingCondNet V K) {u v : V} (_huv : u ≠ v) (dc : K) (φ : V → K),
       (1 / 2 : K) * (∑ x, φ x * (perturbEdge N u v dc).lap φ x) -
           (1 / 2 : K) * (∑ x, φ x * N.lap φ x) =
         (1 / 2 : K) * dc * (φ u - φ v) ^ 2) := by
  refine ⟨?_, ?_⟩
  · intro V _ _ R _ N u v huv dc φ
    exact dirichlet_rank_one_edge_perturbation_ring N huv dc φ
  · intro V _ _ K _ _ _ N u v huv dc φ
    have h1 := dirichlet_rank_one_edge_perturbation_ring N huv dc φ
    linear_combination (1 / 2 : K) * h1

end ThomsonLocalization

/-! ## §3. Sequential Minimax Barrier Law vs. Sum/Average & Parallel Cut Additivity -/

section SequentialVsParallel

/-- Symmetric two-step path graph `0 ↔ 1 ↔ 2` on `Fin 3` (no direct `0 ↔ 2` edge). -/
def twoStepAdj (i j : Fin 3) : Prop :=
  (i = 0 ∧ j = 1) ∨ (i = 1 ∧ j = 0) ∨ (i = 1 ∧ j = 2) ∨ (i = 2 ∧ j = 1)

/-- `twoStepAdj` is symmetric. -/
theorem twoStepAdj_symm (i j : Fin 3) (h : twoStepAdj i j) : twoStepAdj j i := by
  rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;>
    simp [twoStepAdj]

/-- Every walk from `x ≠ 2` to `2` on `twoStepAdj` traverses the saddle vertex `1`. -/
lemma reach_twoStep_saddle_le {h : Fin 3 → ℕ} {L : ℕ} {x y : Fin 3}
    (hr : Reach twoStepAdj h L x y) :
    y = 2 → x ≠ 2 → h 1 ≤ L ∧ h 2 ≤ L := by
  induction hr with
  | refl =>
      intro hy hx
      exact absurd hy hx
  | @tail b c _hab hbc _ih =>
      intro hc hx2
      subst hc
      rcases hbc with ⟨hadj, hbL, hcL⟩
      rcases hadj with ⟨_, hc⟩ | ⟨_, hc⟩ | ⟨hb, _⟩ | ⟨_, hc⟩
      · exact absurd hc (by decide)
      · exact absurd hc (by decide)
      · subst hb
        exact ⟨hbL, hcL⟩
      · exact absurd hc (by decide)

/-- Connectivity witness from `0` to `2` on `twoStepAdj` for feasible endpoints. -/
lemma twoStep_connected (h : Fin 3 → ℕ) (Confined : Fin 3 → Prop)
    (h0 : Confined 0) (h2 : Confined 2) :
    ∃ E, Allowed twoStepAdj h Confined E 0 2 := by
  refine ⟨max (h 1 - h 0) (h 2 - h 0), h0, h2, ?_⟩
  set L := h 0 + max (h 1 - h 0) (h 2 - h 0)
  have hs1 : Within twoStepAdj h L 0 1 := ⟨Or.inl ⟨rfl, rfl⟩, Nat.le_add_right _ _, by omega⟩
  have hs2 : Within twoStepAdj h L 1 2 := ⟨Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩)), by omega, by omega⟩
  exact Relation.ReflTransGen.tail (Relation.ReflTransGen.single hs1) hs2

/-- **Exact minimax gap on a two-step saddle path and refutation of step-averaging
(`sequential_gap_eq_max_and_avg_counterexample`):**
1. Sequential sublevel reachability obeys the ultrametric ceiling law `Reach (max L M)`
   (`CollisionBarrier.reach_ultrametric`).
2. On `0 ↔ 1 ↔ 2`, `gap 0 2 = max (h 1 - h 0) (h 2 - h 0)`.
3. On `![0, 10, 0]`, `gap 0 2 = 10` whereas the arithmetic mean of step rises is `5 < 10`.
4. Over any ordered field `K`, on the two-peak ripple `0 → 6 → 2 → 6 → 0`, the minimax barrier
   `max 6 6 = 6` lies strictly between the arithmetic mean `((6 : K) + 0 + 4 + 0) / 4 = 5 / 2 < 6`
   and the sum of positive rises `6 + 4 = 10 > 6`. -/
theorem sequential_gap_eq_max_and_avg_counterexample :
    (∀ {S : Type*} {Adj : S → S → Prop} {h : S → ℕ} {L M : ℕ} {a b c : S},
      Reach Adj h L a b → Reach Adj h M b c → Reach Adj h (max L M) a c) ∧
    (∀ (h : Fin 3 → ℕ) (Confined : Fin 3 → Prop) (h0 : Confined 0) (h2 : Confined 2),
      gap (Adj := twoStepAdj) (h := h) (Confined := Confined) 0 2
        (twoStep_connected h Confined h0 h2) = max (h 1 - h 0) (h 2 - h 0)) ∧
    (let hEx : Fin 3 → ℕ := ![0, 10, 0]
     let cEx : Fin 3 → Prop := fun i => i = 0 ∨ i = 2
     gap (Adj := twoStepAdj) (h := hEx) (Confined := cEx) 0 2
       (twoStep_connected hEx cEx (Or.inl rfl) (Or.inr rfl)) = 10 ∧
     ((hEx 1 - hEx 0) + (hEx 2 - hEx 1)) / 2 <
       gap (Adj := twoStepAdj) (h := hEx) (Confined := cEx) 0 2
         (twoStep_connected hEx cEx (Or.inl rfl) (Or.inr rfl))) ∧
    (∀ {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K],
      ((6 : K) + 0 + 4 + 0) / 4 < max (6 : K) 6 ∧ max (6 : K) 6 < (6 : K) + 4) := by
  have hgen :
      ∀ (h : Fin 3 → ℕ) (Confined : Fin 3 → Prop) (h0 : Confined 0) (h2 : Confined 2),
        gap (Adj := twoStepAdj) (h := h) (Confined := Confined) 0 2
          (twoStep_connected h Confined h0 h2) = max (h 1 - h 0) (h 2 - h 0) := by
    intro h Confined h0 h2
    set hc := twoStep_connected h Confined h0 h2
    apply le_antisymm
    · rw [← allowed_iff_gap_le hc]
      refine ⟨h0, h2, ?_⟩
      set L := h 0 + max (h 1 - h 0) (h 2 - h 0)
      have hs1 : Within twoStepAdj h L 0 1 := ⟨Or.inl ⟨rfl, rfl⟩, Nat.le_add_right _ _, by omega⟩
      have hs2 : Within twoStepAdj h L 1 2 := ⟨Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩)), by omega, by omega⟩
      exact Relation.ReflTransGen.tail (Relation.ReflTransGen.single hs1) hs2
    · have hall : Allowed twoStepAdj h Confined (gap 0 2 hc) 0 2 :=
        (allowed_iff_gap_le hc _).2 le_rfl
      obtain ⟨h1L, h2L⟩ := reach_twoStep_saddle_le hall.2.2 rfl (by decide)
      omega
  refine ⟨fun hab hbc => reach_ultrametric hab hbc, hgen, ?_, ?_⟩
  · intro hEx cEx
    have hgap :
        gap (Adj := twoStepAdj) (h := hEx) (Confined := cEx) 0 2
          (twoStep_connected hEx cEx (Or.inl rfl) (Or.inr rfl)) = 10 := by
      rw [hgen hEx cEx (Or.inl rfl) (Or.inr rfl)]
      simp [hEx]
    refine ⟨hgap, ?_⟩
    rw [hgap]
    simp [hEx]
  · intro K _ _ _
    constructor <;> norm_num

/-- **Simultaneous Parallel Cut Cost & Energy Additivity (`parallel_cut_cost_eq_sum`):**
Over any commutative ring `R`, across a parallel bond cut `C : Finset E` separating boundary
potentials `φ₁` and `φ₀`, edge Dirichlet energies, currents, and disjoint cut costs sum
additively. -/
theorem parallel_cut_cost_eq_sum {R : Type*} [CommRing R] {E : Type*} [DecidableEq E]
    (C C₁ C₂ : Finset E) (hdisj : Disjoint C₁ C₂) (c b : E → R) (φ₁ φ₀ : R) :
    (∑ e ∈ C, c e * (φ₁ - φ₀) ^ 2 = (∑ e ∈ C, c e) * (φ₁ - φ₀) ^ 2) ∧
      (∑ e ∈ C, c e * (φ₁ - φ₀) = (∑ e ∈ C, c e) * (φ₁ - φ₀)) ∧
      (∑ e ∈ C₁ ∪ C₂, b e = (∑ e ∈ C₁, b e) + (∑ e ∈ C₂, b e)) := by
  refine ⟨(Finset.sum_mul C c ((φ₁ - φ₀) ^ 2)).symm,
    (Finset.sum_mul C c (φ₁ - φ₀)).symm,
    Finset.sum_union hdisj⟩

/-- Alias preserving `parallel_cut_energy_eq_sum`. -/
theorem parallel_cut_energy_eq_sum {R : Type*} [CommRing R] {E : Type*} [DecidableEq E]
    (C C₁ C₂ : Finset E) (hdisj : Disjoint C₁ C₂) (c b : E → R) (φ₁ φ₀ : R) :
    (∑ e ∈ C, c e * (φ₁ - φ₀) ^ 2 = (∑ e ∈ C, c e) * (φ₁ - φ₀) ^ 2) ∧
      (∑ e ∈ C, c e * (φ₁ - φ₀) = (∑ e ∈ C, c e) * (φ₁ - φ₀)) ∧
      (∑ e ∈ C₁ ∪ C₂, b e = (∑ e ∈ C₁, b e) + (∑ e ∈ C₂, b e)) :=
  parallel_cut_cost_eq_sum C C₁ C₂ hdisj c b φ₁ φ₀

end SequentialVsParallel

/-! ## §4. Complementary-Slackness Tie Flatness & Augmented Dirichlet Separation -/

section AugmentedDirichlet

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
variable {ι : Type*} {m : ℕ}

/-- Componentwise constraint violation `violVec χs j = max 0 (-χs j)`. -/
def violVec (χs : Fin m → K) (j : Fin m) : K :=
  max 0 (-χs j)

/-- Quadratic Dirichlet violation norm `∑_j violVec(χs, j)²`. -/
def violSq (χs : Fin m → K) : K :=
  ∑ j : Fin m, (violVec χs j) ^ 2

/-- Linear LP-dual Lagrangian height `L_μ(s) = c(s) - μ ⬝ᵥ χ(s)`. -/
def linLagr (c : ι → K) (χ : ι → Fin m → K) (μ : Fin m → K) (s : ι) : K :=
  c s - μ ⬝ᵥ χ s

/-- **Augmented Dirichlet-Lagrangian height:**
`H_{μ, ρ}(s) = c(s) - μ ⬝ᵥ χ(s) + (ρ / 2) * ∑_j max(0, -χ_j(s))²`. -/
def augHeight (c : ι → K) (χ : ι → Fin m → K) (μ : Fin m → K) (ρ : K) (s : ι) : K :=
  linLagr c χ μ s + (ρ / 2) * violSq (χ s)

/-- `violSq` is non-negative for every character vector. -/
theorem violSq_nonneg (χs : Fin m → K) : 0 ≤ violSq χs :=
  Finset.sum_nonneg fun j _ => sq_nonneg (violVec χs j)

/-- On any feasible state (`∀ j, 0 ≤ χ(s)_j`), `violSq` vanishes identically. -/
theorem violSq_eq_zero_of_confined {χs : Fin m → K} (hconf : ∀ j, 0 ≤ χs j) :
    violSq χs = 0 := by
  unfold violSq violVec
  refine Finset.sum_eq_zero fun j _ => ?_
  have hneg : -χs j ≤ 0 := neg_nonpos.mpr (hconf j)
  rw [max_eq_left hneg, sq]
  ring

/-- **Zero perturbation on feasible states:** `H_{μ, ρ}(s) = L_μ(s)` whenever `∀ j, 0 ≤ χ s j`. -/
theorem augHeight_eq_linLagr_of_confined (c : ι → K) (χ : ι → Fin m → K)
    (μ : Fin m → K) (ρ : K) {s : ι} (hconf : ∀ j, 0 ≤ χ s j) :
    augHeight c χ μ ρ s = linLagr c χ μ s := by
  unfold augHeight
  rw [violSq_eq_zero_of_confined hconf, mul_zero, add_zero]

/-- On a state with identically zero character vector, `H_{μ, ρ}(s) = c(s)`. -/
theorem augHeight_eq_cost_of_zero_char (c : ι → K) (χ : ι → Fin m → K)
    (μ : Fin m → K) (ρ : K) {s : ι} (hz : ∀ j, χ s j = 0) :
    augHeight c χ μ ρ s = c s := by
  rw [augHeight_eq_linLagr_of_confined c χ μ ρ (fun j => le_of_eq (hz j).symm)]
  unfold linLagr dotProduct
  have hdot : (∑ j : Fin m, μ j * χ s j) = 0 :=
    Finset.sum_eq_zero fun j _ => by rw [hz j, mul_zero]
  rw [hdot, sub_zero]

/-- On any infeasible state (`∃ j, χ(s)_j < 0`), `violSq` is strictly positive. -/
theorem violSq_pos_of_unconfined {χs : Fin m → K} (hunconf : ∃ j, χs j < 0) :
    0 < violSq χs := by
  obtain ⟨j₀, hj₀⟩ := hunconf
  unfold violSq
  have hpos_j₀ : 0 < (violVec χs j₀) ^ 2 := by
    unfold violVec
    have hneg : 0 < -χs j₀ := neg_pos.mpr hj₀
    rw [max_eq_right hneg.le]
    exact pow_pos hneg 2
  exact lt_of_lt_of_le hpos_j₀
    (Finset.single_le_sum (fun j _ => sq_nonneg (violVec χs j)) (Finset.mem_univ j₀))

/-- **Weak duality and complementary-slackness tie flatness
(`complementary_slackness_ties_fractional_support`):**
On a finite candidate set `ι`, for any primal mixture `w : ι → K` (`w ≥ 0`, `∑_s w_s = 1`,
`∀ j, 0 ≤ ∑_s w_s χ_j(s)`) and dual multipliers `μ ≥ 0`:
1. Weak duality holds: `dual c χ μ ≤ ∑_s w_s c(s)`.
2. When strong duality holds (`∑_s w_s c(s) = dual c χ μ`), **every** state `s₀` carrying positive
   mixture weight (`0 < w s₀`) satisfies `linLagr c χ μ s₀ = dual c χ μ` (`Active c χ μ s₀`),
   flattening all infeasible support states to the exact dual value `g*`. -/
theorem complementary_slackness_ties_fractional_support [Fintype ι] [Nonempty ι]
    (c : ι → K) (χ : ι → Fin m → K) (μ : Fin m → K) (w : ι → K)
    (hw_nn : ∀ s, 0 ≤ w s) (hw_sum : ∑ s, w s = 1)
    (hμ_nn : ∀ j, 0 ≤ μ j) (hprim : ∀ j, 0 ≤ ∑ s, w s * χ s j) :
    dual c χ μ ≤ ∑ s, w s * c s ∧
      (∑ s, w s * c s = dual c χ μ →
        ∀ s₀, 0 < w s₀ → linLagr c χ μ s₀ = dual c χ μ ∧ Active c χ μ s₀) := by
  have hident :
      ∑ s, w s * linLagr c χ μ s = (∑ s, w s * c s) - ∑ j, μ j * (∑ s, w s * χ s j) := by
    have h1 : ∀ s, w s * linLagr c χ μ s = w s * c s - ∑ j, w s * (μ j * χ s j) := by
      intro s
      unfold linLagr dotProduct
      rw [mul_sub, Finset.mul_sum]
    simp_rw [h1, Finset.sum_sub_distrib]
    congr 1
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun s _ => by ring
  have hpen_nn : 0 ≤ ∑ j, μ j * (∑ s, w s * χ s j) :=
    Finset.sum_nonneg fun j _ => mul_nonneg (hμ_nn j) (hprim j)
  have hlow : dual c χ μ ≤ ∑ s, w s * linLagr c χ μ s := by
    have hconst : dual c χ μ = ∑ s, w s * dual c χ μ := by
      rw [← Finset.sum_mul, hw_sum, one_mul]
    rw [hconst]
    refine Finset.sum_le_sum fun s _ => ?_
    exact mul_le_mul_of_nonneg_left (dual_le c χ μ s) (hw_nn s)
  have hweak : dual c χ μ ≤ ∑ s, w s * c s := by linarith
  refine ⟨hweak, ?_⟩
  intro hstrong s₀ hws₀
  have hsum_slack : ∑ s, w s * (linLagr c χ μ s - dual c χ μ) = 0 := by
    have hexp : ∑ s, w s * (linLagr c χ μ s - dual c χ μ) =
        (∑ s, w s * linLagr c χ μ s) - (∑ s, w s) * dual c χ μ := by
      simp_rw [mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul]
    rw [hexp, hw_sum, one_mul]
    linarith
  have hterm_nn : ∀ s ∈ (Finset.univ : Finset ι), 0 ≤ w s * (linLagr c χ μ s - dual c χ μ) := by
    intro s _
    exact mul_nonneg (hw_nn s) (sub_nonneg.mpr (dual_le c χ μ s))
  have hall := (Finset.sum_eq_zero_iff_of_nonneg hterm_nn).mp hsum_slack s₀ (Finset.mem_univ s₀)
  rcases mul_eq_zero.mp hall with hw0 | hslack0
  · exact absurd hw0 hws₀.ne'
  · have heq : linLagr c χ μ s₀ = dual c χ μ := sub_eq_zero.mp hslack0
    exact ⟨heq, heq.symm⟩

/-- Explicit tight rational threshold lifting a finite infeasible set `U` above `s_conf`. -/
def rhoMinSeparate [DecidableEq ι] (c : ι → K) (χ : ι → Fin m → K) (μ : Fin m → K)
    (s_conf : ι) (U : Finset ι) : K :=
  if hU : U.Nonempty then
    U.sup' hU fun u => max 0 (2 * (linLagr c χ μ s_conf - linLagr c χ μ u) / violSq (χ u))
  else 0

omit [IsStrictOrderedRing K] in
/-- `rhoMinSeparate` is always non-negative. -/
theorem rhoMinSeparate_nonneg [DecidableEq ι] (c : ι → K) (χ : ι → Fin m → K) (μ : Fin m → K)
    (s_conf : ι) (U : Finset ι) :
    0 ≤ rhoMinSeparate c χ μ s_conf U := by
  unfold rhoMinSeparate
  split_ifs with hU
  · obtain ⟨u₀, hu₀⟩ := hU
    exact le_trans (le_max_left 0 _)
      (Finset.le_sup' (fun u => max 0 (2 * (linLagr c χ μ s_conf - linLagr c χ μ u) / violSq (χ u))) hu₀)
  · exact le_rfl

/-- **Pairwise & dual-level Augmented-Dirichlet lift (`augmented_dirichlet_strictly_lifts_unconfined`):**
1. Every state `s` with `g_star ≤ L_μ(s)` and `∃ j, χ_j(s) < 0` satisfies `g_star < H_{μ, ρ}(s)`
   for every `0 < ρ`.
2. On a finite nonempty candidate set, every infeasible state sits strictly above `dual c χ μ` for
   all `0 < ρ`.
3. Pairwise separation holds whenever `2 * (L_μ(s_conf) - L_μ(s_unconf)) / violSq(χ(s_unconf)) < ρ`
   and `0 < ρ`. -/
theorem augmented_dirichlet_strictly_lifts_unconfined :
    (∀ (c : ι → K) (χ : ι → Fin m → K) (μ : Fin m → K) {g_star ρ : K} {s : ι},
      g_star ≤ linLagr c χ μ s → (∃ j, χ s j < 0) → 0 < ρ →
      g_star < augHeight c χ μ ρ s) ∧
    (∀ [Fintype ι] [Nonempty ι] (c : ι → K) (χ : ι → Fin m → K) (μ : Fin m → K)
        {ρ : K} {s : ι},
      (∃ j, χ s j < 0) → 0 < ρ →
      dual c χ μ < augHeight c χ μ ρ s) ∧
    (∀ (c : ι → K) (χ : ι → Fin m → K) (μ : Fin m → K) {ρ : K} {s_conf s_unconf : ι},
      (∀ j, 0 ≤ χ s_conf j) →
      (∃ j, χ s_unconf j < 0) →
      0 < ρ →
      2 * (linLagr c χ μ s_conf - linLagr c χ μ s_unconf) / violSq (χ s_unconf) < ρ →
      augHeight c χ μ ρ s_conf < augHeight c χ μ ρ s_unconf) := by
  refine ⟨?_, ?_, ?_⟩
  · intro c χ μ g_star ρ s hdual hunconf hρ
    unfold augHeight
    have hv : 0 < violSq (χ s) := violSq_pos_of_unconfined hunconf
    have hterm : 0 < (ρ / 2) * violSq (χ s) := mul_pos (half_pos hρ) hv
    linarith
  · intro _ _ c χ μ ρ s hunconf hρ
    have hle : dual c χ μ ≤ linLagr c χ μ s := dual_le c χ μ s
    unfold augHeight
    have hv : 0 < violSq (χ s) := violSq_pos_of_unconfined hunconf
    have hterm : 0 < (ρ / 2) * violSq (χ s) := mul_pos (half_pos hρ) hv
    linarith
  · intro c χ μ ρ s_conf s_unconf hconf hunconf _hρ hthresh
    rw [augHeight_eq_linLagr_of_confined c χ μ ρ hconf]
    unfold augHeight
    have hv : 0 < violSq (χ s_unconf) := violSq_pos_of_unconfined hunconf
    have hmul : 2 * (linLagr c χ μ s_conf - linLagr c χ μ s_unconf) <
        ρ * violSq (χ s_unconf) := (div_lt_iff₀ hv).mp hthresh
    linarith

/-- **Uniform finite-set separation (`augmented_dirichlet_strictly_separates_confined`):**
For any feasible state `s_conf` (`∀ j, 0 ≤ χ_j(s_conf)`) and any finite set `U : Finset ι` of
infeasible states (`∀ u ∈ U, ∃ j, χ_j(u) < 0`), whenever `rhoMinSeparate c χ μ s_conf U < ρ`,
every state `u ∈ U` satisfies `augHeight c χ μ ρ s_conf < augHeight c χ μ ρ u` while
`augHeight c χ μ ρ s_conf = linLagr c χ μ s_conf`. -/
theorem augmented_dirichlet_strictly_separates_confined [DecidableEq ι]
    (c : ι → K) (χ : ι → Fin m → K) (μ : Fin m → K)
    {s_conf : ι} (hconf : ∀ j, 0 ≤ χ s_conf j)
    (U : Finset ι) (hU_unconf : ∀ u ∈ U, ∃ j, χ u j < 0)
    {ρ : K} (hρ : rhoMinSeparate c χ μ s_conf U < ρ) :
    augHeight c χ μ ρ s_conf = linLagr c χ μ s_conf ∧
      ∀ u ∈ U, augHeight c χ μ ρ s_conf < augHeight c χ μ ρ u := by
  have hρ_pos : 0 < ρ := lt_of_le_of_lt (rhoMinSeparate_nonneg c χ μ s_conf U) hρ
  refine ⟨augHeight_eq_linLagr_of_confined c χ μ ρ hconf, ?_⟩
  intro u hu
  have hne : U.Nonempty := ⟨u, hu⟩
  have hsup :
      max 0 (2 * (linLagr c χ μ s_conf - linLagr c χ μ u) / violSq (χ u)) ≤
        rhoMinSeparate c χ μ s_conf U := by
    unfold rhoMinSeparate
    rw [dif_pos hne]
    exact Finset.le_sup'
      (fun v => max 0 (2 * (linLagr c χ μ s_conf - linLagr c χ μ v) / violSq (χ v))) hu
  have hlt : 2 * (linLagr c χ μ s_conf - linLagr c χ μ u) / violSq (χ u) < ρ :=
    lt_of_le_of_lt (le_trans (le_max_right 0 _) hsup) hρ
  exact augmented_dirichlet_strictly_lifts_unconfined.2.2 c χ μ hconf (hU_unconf u hu) hρ_pos hlt

end AugmentedDirichlet

/-! ## §5. Inward Compliance Saturation, Outward Rebound Force, & Restitution Regimes -/

section ReboundForce

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Rank-one Sherman–Morrison inward compliance drop `D(y) = α * y / (1 + β * y)`. -/
def cushionDrop (α β y : K) : K :=
  α * y / (1 + β * y)

/-- Effective collision potential combining the quadratic violation wall `(ρ / 2) y²` and inward
compliance absorption `-κ D(y)`. -/
def effCollisionPotential (ρ κ α β y : K) : K :=
  (ρ / 2) * y ^ 2 - κ * cushionDrop α β y

/-- Exact algebraic generalised force `F_rebound(y) = U'_eff(y) = ρ y - κ α / (1 + β y)²`. -/
def reboundForce (ρ κ α β y : K) : K :=
  ρ * y - κ * α / (1 + β * y) ^ 2

/-- **Exact Sherman–Morrison compliance saturation & rebound theorem (`rebound_force_scalar_mode`):**
For `0 < ρ`, `0 < κ`, `0 < α`, `0 < β`:
1. **Bounded inward capacity:** For all `0 ≤ y`, `0 ≤ cushionDrop α β y` and
   `cushionDrop α β y < α / β` (finite saturation ceiling; if `α ≤ R₀ * β`, `< R₀`).
2. **Grazing inward capture:** `reboundForce ρ κ α β 0 = -(κ * α) < 0`.
3. **Exact algebraic strong-convexity remainder:** For all `0 ≤ y₁` and `0 ≤ y₂`,
   `U_eff(y₂) - U_eff(y₁) - F_rebound(y₁) * (y₂ - y₁) =
     (y₂ - y₁)² * (ρ / 2 + κ * α * β / ((1 + β * y₁)² * (1 + β * y₂))) ≥ (ρ / 2) * (y₂ - y₁)²`.
4. **Repulsive rebound past saturation:** For every `y > κ * α / ρ` (with `0 ≤ y`),
   `0 < reboundForce ρ κ α β y`. -/
theorem rebound_force_scalar_mode {ρ κ α β : K}
    (hρ : 0 < ρ) (hκ : 0 < κ) (hα : 0 < α) (hβ : 0 < β) :
    (∀ {y : K}, 0 ≤ y → 0 ≤ cushionDrop α β y ∧ cushionDrop α β y < α / β) ∧
    (reboundForce ρ κ α β 0 = -(κ * α) ∧ reboundForce ρ κ α β 0 < 0) ∧
    (∀ {y₁ y₂ : K}, 0 ≤ y₁ → 0 ≤ y₂ →
      effCollisionPotential ρ κ α β y₂ - effCollisionPotential ρ κ α β y₁ -
          reboundForce ρ κ α β y₁ * (y₂ - y₁) =
        (y₂ - y₁) ^ 2 * (ρ / 2 + κ * α * β / ((1 + β * y₁) ^ 2 * (1 + β * y₂))) ∧
      (ρ / 2) * (y₂ - y₁) ^ 2 ≤
        effCollisionPotential ρ κ α β y₂ - effCollisionPotential ρ κ α β y₁ -
          reboundForce ρ κ α β y₁ * (y₂ - y₁)) ∧
    (∀ {y : K}, 0 ≤ y → κ * α / ρ < y → 0 < reboundForce ρ κ α β y) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro y hy
    unfold cushionDrop
    have hden : 0 < 1 + β * y := by positivity
    refine ⟨div_nonneg (mul_nonneg hα.le hy) hden.le, ?_⟩
    rw [div_lt_div_iff₀ hden hβ]
    linarith
  · unfold reboundForce
    have h0 : ρ * 0 - κ * α / (1 + β * 0) ^ 2 = -(κ * α) := by ring
    exact ⟨h0, by rw [h0]; linarith [mul_pos hκ hα]⟩
  · intro y₁ y₂ hy₁ hy₂
    have hd1 : 0 < 1 + β * y₁ := by positivity
    have hd2 : 0 < 1 + β * y₂ := by positivity
    have hd1_ne : 1 + β * y₁ ≠ 0 := hd1.ne'
    have hd2_ne : 1 + β * y₂ ≠ 0 := hd2.ne'
    have hident :
        effCollisionPotential ρ κ α β y₂ - effCollisionPotential ρ κ α β y₁ -
            reboundForce ρ κ α β y₁ * (y₂ - y₁) =
          (y₂ - y₁) ^ 2 * (ρ / 2 + κ * α * β / ((1 + β * y₁) ^ 2 * (1 + β * y₂))) := by
      unfold effCollisionPotential reboundForce cushionDrop
      field_simp
      ring
    refine ⟨hident, ?_⟩
    rw [hident]
    have hextra : 0 ≤ (y₂ - y₁) ^ 2 * (κ * α * β / ((1 + β * y₁) ^ 2 * (1 + β * y₂))) := by
      positivity
    linarith
  · intro y hy hthresh
    unfold reboundForce
    have h1 : (1 : K) ≤ (1 + β * y) ^ 2 := by
      have hbase : (1 : K) ≤ 1 + β * y := by linarith [mul_nonneg hβ.le hy]
      nlinarith
    have hpos_sq : (0 : K) < (1 + β * y) ^ 2 := lt_of_lt_of_le zero_lt_one h1
    have hdiv_le : κ * α / (1 + β * y) ^ 2 ≤ κ * α := by
      rw [div_le_iff₀ hpos_sq]
      nlinarith [mul_pos hκ hα]
    have hρy : κ * α < ρ * y := by
      have h := (div_lt_iff₀ hρ).mp hthresh
      linarith
    linarith

/-- **General convex-resolvent rebound theorem (`rebound_force_from_cushion_saturation`):**
For any compliance profile `R : K → K` with subgradient `R' : K → K` satisfying grazing inward pull
`R' 0 < 0` and convexity `∀ y₁ y₂ ≥ 0, R' y₁ * (y₂ - y₁) ≤ R y₂ - R y₁`:
1. The subgradient is non-decreasing (`0 ≤ y → R' 0 ≤ R' y`).
2. At grazing contact `y = 0`, `ρ * 0 + κ * R' 0 < 0` (inward absorption).
3. Past `y > κ * (-R' 0) / ρ`, the restoring force `ρ * y + κ * R' y` is strictly positive
   (outward rebound).
4. `U(y) = (ρ / 2) * y² - κ * (R 0 - R y)` satisfies the strong-convexity bound
   `U(y₂) - U(y₁) - (ρ * y₁ + κ * R' y₁) * (y₂ - y₁) ≥ (ρ / 2) * (y₂ - y₁)²`. -/
theorem rebound_force_from_cushion_saturation
    (R R' : K → K) {ρ κ : K} (hρ : 0 < ρ) (hκ : 0 < κ)
    (hR'_zero : R' 0 < 0)
    (hconv : ∀ {y₁ y₂ : K}, 0 ≤ y₁ → 0 ≤ y₂ → R' y₁ * (y₂ - y₁) ≤ R y₂ - R y₁) :
    (∀ {y : K}, 0 ≤ y → R' 0 ≤ R' y) ∧
    (ρ * 0 + κ * R' 0 < 0) ∧
    (∀ {y : K}, 0 ≤ y → κ * (-R' 0) / ρ < y → 0 < ρ * y + κ * R' y) ∧
    (∀ {y₁ y₂ : K}, 0 ≤ y₁ → 0 ≤ y₂ →
      let U := fun z => (ρ / 2) * z ^ 2 - κ * (R 0 - R z)
      (ρ / 2) * (y₂ - y₁) ^ 2 ≤ U y₂ - U y₁ - (ρ * y₁ + κ * R' y₁) * (y₂ - y₁)) := by
  have hmono : ∀ {y : K}, 0 ≤ y → R' 0 ≤ R' y := by
    intro y hy
    rcases hy.eq_or_lt with rfl | hy_pos
    · exact le_rfl
    · have h1 := hconv le_rfl hy_pos.le
      have h2 := hconv hy_pos.le le_rfl
      have hsum : 0 ≤ (R' y - R' 0) * y := by linarith
      exact sub_nonneg.mp (nonneg_of_mul_nonneg_left hsum hy_pos)
  refine ⟨hmono, ?_, ?_, ?_⟩
  · nlinarith
  · intro y hy hthresh
    have hR' : R' 0 ≤ R' y := hmono hy
    have hmul : κ * (-R' 0) < ρ * y := by
      have h := (div_lt_iff₀ hρ).mp hthresh
      linarith
    have hκR : κ * R' 0 ≤ κ * R' y := mul_le_mul_of_nonneg_left hR' hκ.le
    linarith
  · intro y₁ y₂ hy₁ hy₂ U
    dsimp only [U]
    have hc := mul_le_mul_of_nonneg_left (hconv hy₁ hy₂) hκ.le
    have hquad :
        (ρ / 2) * y₂ ^ 2 - (ρ / 2) * y₁ ^ 2 - ρ * y₁ * (y₂ - y₁) =
          (ρ / 2) * (y₂ - y₁) ^ 2 := by ring
    linarith

/-- Squared restitution ratio `e² = E_out / E_cm = (E_cm - Q_diss - dH_int) / E_cm`. -/
def restitutionSq (E_cm Q_diss dH_int : K) : K :=
  (E_cm - Q_diss - dH_int) / E_cm

/-- **Three restitution regimes (`restitution_regimes_from_unitarity`):**
For incident collision energy `0 < E_cm`:
1. **Pure DC Ohmic dissipation (`Q_diss = E_cm`, `dH_int = 0`):** `restitutionSq = 0`
   (overdamped sticking, zero rebound).
2. **Unitary reactive below internal excitation (`Q_diss = 0`, `dH_int = 0`):**
   `restitutionSq = 1` (elastic rebound, full stored compliance energy returned at exit).
3. **Unitary reactive with trapped internal excitation (`Q_diss = 0`, `0 < dH_int < E_cm`):**
   `0 < restitutionSq ∧ restitutionSq < 1` (inelastic rebound). -/
theorem restitution_regimes_from_unitarity {E_cm dH_int : K}
    (hE : 0 < E_cm) (hdH_pos : 0 < dH_int) (hdH_lt : dH_int < E_cm) :
    restitutionSq E_cm E_cm 0 = 0 ∧
      restitutionSq E_cm 0 0 = 1 ∧
      (0 < restitutionSq E_cm 0 dH_int ∧ restitutionSq E_cm 0 dH_int < 1) := by
  have hE_ne : E_cm ≠ 0 := hE.ne'
  refine ⟨?_, ?_, ?_, ?_⟩
  · simp [restitutionSq]
  · simp [restitutionSq, div_self hE_ne]
  · unfold restitutionSq
    exact div_pos (by linarith) hE
  · unfold restitutionSq
    rw [div_lt_one hE]
    linarith

end ReboundForce

end ToricConicOpt.ElectricalCollisionSaddle
