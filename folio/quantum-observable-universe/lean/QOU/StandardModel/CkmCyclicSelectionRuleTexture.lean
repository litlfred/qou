/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Abel
import QOU.StandardModel.ComplexSkewCayleyJarlskog

/-!
# A cyclic selection rule forces the nearest-neighbour skew-Cayley texture

`conj:common-scale-skew-cayley-ckm-texture` assumes that the left-handed up and down
rotations are Cayley transforms `U = (I + K)(I - K)⁻¹` of skew-Hermitian generators with
`z₁₃ = 0` and zero diagonal (the nearest-neighbour texture). This file proves that this
texture is *forced* by an abelian selection rule of the following shape:

* each generation carries a charge `q i` in an additive group `G`;
* the generator `K` transforms as a spurion of charge `±s`, so the entry `K i j` may be
  non-zero only when `q i - q j = s` or `q i - q j = -s`.

Results.

1. `triangle_forces_three_torsion` (standard, any `AddCommGroup`): three charges pairwise
   `±s`-adjacent force `s = 0` or `3 • s = 0`. So in `ZMod 5` with `s ≠ 0` the selection graph
   has no triangle (`zmod5_no_triangle`).
2. `zmod5_unique_connecting_step` (standard, `decide`): any three distinct charges in `ZMod 5`
   admit a step `s ≠ 0`, unique up to sign, for which the selection graph is connected; for
   every other non-zero step it is disconnected. Comparison (`decide`): `ZMod 3` has a triangle,
   `ZMod 4` behaves like `ZMod 5`, and `ZMod 6`, `ZMod 7` have three-charge sets with no
   connecting step. So `n = 4, 5` are exactly the cyclic orders, among `3 … 7`, for which every
   three distinct charges give a connected, triangle-free selection graph.
3. `selection_supported_is_nearest_neighbour` (standard): a generator supported on the
   selection graph, in the ordering whose middle vertex is generation 2, has zero diagonal and
   `K₁₃ = 0`, i.e. it equals `skewNearest3 K₁₂ K₂₃`.
4. `det_one_add_skew_im_is_triangle_flux` (standard): for a zero-diagonal skew-Hermitian
   generator, `Im det(I + K) = 2 Im(z₁₃ · conj(z₁₂ z₂₃))`. The `θ̄_tree = 0` consequence of the
   conditional is the vanishing of this triangle flux, automatic on a tree.
5. `CyclicSpurionTextureBridge` (`[Conditional]`, zero instances) and
   `cyclic_spurion_bridge_gives_common_texture`: the framework premise (generation charges in
   `ZMod 5`, one spurion step shared by both sectors, both sectors connected) implies the
   texture part of `ComplexSkewCayleyJarlskogClass`: `z₁₃ = 0` and zero diagonal in both
   sectors, in a common ordering. The phase `w₁₂ = i a_u` and the positivity of `a_d, c_d` are
   *not* derived here.
6. `zmod5_no_negation_stable_triple`, `zmod5_dropped_charge_is_step`, `zmod5_unit_scaling_adj`
   (standard, `decide`): no three `C₅` lines of `W` are stable under `D₅` or complex conjugation;
   dropping the line of charge `d` forces the spurion step `±d` (one choice, not two); the four
   choices form one orbit of `N_{S₅}(C₅)`.
7. `hodge_projection_intertwines_J` (standard), `HodgeDualSpurionBridge` (`[Conditional]`, zero
   instances) and `hodge_dual_spurion_gives_phase_shape`: if the up spurion is the Hodge dual of
   the down spurion, then `w₁₂ = i a_u`, `w₂₃ = i c_u`, `a_d, c_d > 0`;
   `complexSkewCayley_hodge_subcase_consistent_int` (plaquette `-96768 ≠ 0`) and
   `real_spurions_no_cp`.
8. `ThreePlusOneLinesPremise` (`[Conditional]`, zero instances; `conj:ckm-three-plus-one-lines`):
   three `C₅` lines of `H^{1,0}(Bring)` are generations, the fourth is the coupling line.
   `three_plus_one_coupling_iff_connects`: given the lines, "the spurion has the coupling-line
   charge" is equivalent to "the spurion connects all three generations";
   `three_plus_one_gives_common_texture`: the nearest-neighbour texture in both sectors, with no
   hop non-vanishing assumed; `three_plus_one_and_hodge_dual_give_ckm_shape`: with
   `HodgeDualSpurionBridge` (`conj:ckm-hodge-dual-coupling`), the texture, phase and positivity
   fields of `ComplexSkewCayleyJarlskogClass`.
9. Attacks (standard): `holomorphic_definite_cp_parity` (a `J`-linear map of the `H¹` multiplicity
   plane with definite parity under the real structure is a scalar or a multiple of `J`),
   `cp_even_map_gives_no_cp`; `zmod5_units_simply_transitive`, `zmod5_doubling_orbit_full`,
   `zmod5_negation_does_not_mark` (marking the coupling line breaks all of `N_{S₅}(C₅)/C₅`).
10. `CpOddHolomorphicCouplingMap` (`[Conditional]`, zero instances; `conj:ckm-hodge-dual-coupling`
   as restated on the owner card of 2026-12-18 19:31Z): the down→up coupling map is holomorphic,
   CP-odd and non-zero. `cpOddCouplingMap_iff_hodgeDualSpurionBridge` (equivalent to the Hodge-dual
   bridge), `cp_odd_coupling_map_gives_phase_shape`, `cpOddHolomorphicCouplingMap_consistent_int`.
11. Why CP-odd (standard): `reflection_sq`, `cp_parity_iff_conj`,
   `sigma_invariant_holomorphic_is_scalar`: a map invariant under the full group of holomorphic and
   antiholomorphic automorphisms is CP-even, so a non-zero CP-odd coupling map must carry the
   orientation character; symmetry of Bring's curve alone cannot supply it.
12. `OrientationOddFlipPremise` (`[Conditional]`, zero instances; `conj:ckm-hodge-dual-coupling` as
   restated on the owner card of 2026-12-18 19:52Z): the up/down flip carries the orientation
   character (`σ X σ = -X`), and is holomorphic and non-zero. `orientationOddFlip_iff_cpOddCouplingMap`,
   `orientation_odd_flip_gives_phase_shape`, `orientation_odd_exchanges_copies` (it swaps
   `[2,1,1,1]^±`), `orientation_odd_not_holomorphic_example` (holomorphy is a separate field),
   `plaquette_odd_under_orientation_flip` (flipping the orientation bit negates the plaquette).
13. The orientation character inside the rank-two vacuum ring (owner card 2026-12-18 20:19Z):
   `hodgeJ_mirrors_coev` (`Jᵀ E_s J = -E_sᵀ`: `J` maps the quantum vacuum ring onto its mirror),
   `holomorphic_vacuum_morphism_dichotomy` (for `0 < s ≠ 1` a holomorphic automorphism is a scalar and
   a holomorphic mirror map is `r J`), `classical_point_mixes` (the dichotomy fails at `s = 1`).
14. `VacuumMirrorCouplingPremise` (`[Conditional]`, zero instances; `conj:ckm-hodge-dual-coupling` as
   restated on the owner card of 2026-12-18 20:56:57Z): the up/down flip is a holomorphic map of the
   rank-two fibre carrying the vacuum algebra `Vac(V)` onto its orientation reversal
   (`Xᵀ E_s X = μ E_sᵀ`), at `0 < s ≠ 1`. `vacuumMirrorCoupling_gives_orientationOddFlip` and its
   converse `orientationOddFlip_gives_vacuumMirrorCoupling`, `vacuum_mirror_coupling_gives_phase_shape`,
   `vacuumMirrorCouplingPremise_consistent_int`; helpers `holomorphic_eq_mk`, `multJ_orientation_odd`.

Ring-first: no `ℝ`, no `ℂ`, no `Field`, no proof holes, no axioms beyond Lean's core three.

-- Ref: [grimus-joshipura-lavoura-tanimoto2004]
-- Ref: [branco-emmanuel-costa-simoes2010]
-- Ref: [fritzsch-xing2000]
-/

set_option autoImplicit false

namespace QOU.StandardModel.CkmCyclicSelectionRuleTexture

open QOU.StandardModel.ComplexSkewCayleyJarlskog

/-! ## §1. The selection graph and its triangles, in any additive group -/

/-- Two charges are adjacent for the spurion step `s` when they differ by `s` or `-s`. -/
def Adj {G : Type*} [AddCommGroup G] (s a b : G) : Prop := a - b = s ∨ a - b = -s

instance {G : Type*} [AddCommGroup G] [DecidableEq G] (s a b : G) : Decidable (Adj s a b) := by
  unfold Adj; infer_instance

/-- **Triangle lemma (standard).** If three charges are pairwise `±s`-adjacent, then `s = 0`
or `3 • s = 0`. -/
theorem triangle_forces_three_torsion {G : Type*} [AddCommGroup G] (s a b c : G)
    (hab : Adj s a b) (hbc : Adj s b c) (hac : Adj s a c) :
    s = 0 ∨ s + s + s = 0 := by
  have hsum : a - c = (a - b) + (b - c) := by abel
  rcases hab with h1 | h1 <;> rcases hbc with h2 | h2 <;> rcases hac with h3 | h3 <;>
    rw [h1, h2, h3] at hsum
  · -- s = s + s
    left
    have : s + s - s = s - s := by rw [← hsum]
    simpa using this
  · -- -s = s + s
    right
    have : s + s + s = s + s - (s + s) := by
      rw [← hsum]; abel
    simpa using this
  · -- s = s + -s
    left; simpa using hsum
  · -- -s = s + -s
    left; simpa using hsum
  · -- s = -s + s
    left; simpa using hsum
  · -- -s = -s + s
    left
    have h : -s + s = -s := hsum.symm
    simpa using h
  · -- s = -s + -s
    right
    have : s + s + s = s - s := by
      calc s + s + s = s + s + (-s + -s) := by rw [← hsum]
        _ = s - s := by abel
    simpa using this
  · -- -s = -s + -s
    left
    have h : -s + -s = -s := hsum.symm
    have h' : -s = 0 := by
      have := congrArg (· + s) h
      simpa using this
    simpa using h'

/-- In `ZMod 5`, a non-zero spurion step never closes a triangle (`Cay(ℤ/5, {±s})` is a
5-cycle). -/
theorem zmod5_no_triangle :
    ∀ s a b c : ZMod 5, s ≠ 0 → ¬ (Adj s a b ∧ Adj s b c ∧ Adj s a c) := by
  decide

/-! ## §2. Connectivity of the induced graph on three charges -/

/-- The selection graph on three charges is connected (as a graph on three vertices: at least
two of the three pairs are adjacent). -/
def Connected3 {G : Type*} [AddCommGroup G] (s a b c : G) : Prop :=
  (Adj s a b ∧ Adj s b c) ∨ (Adj s a b ∧ Adj s a c) ∨ (Adj s a c ∧ Adj s b c)

instance {G : Type*} [AddCommGroup G] [DecidableEq G] (s a b c : G) :
    Decidable (Connected3 s a b c) := by
  unfold Connected3; infer_instance

/-- Three pairwise distinct charges. -/
def Distinct3 {G : Type*} (a b c : G) : Prop := a ≠ b ∧ b ≠ c ∧ a ≠ c

instance {G : Type*} [DecidableEq G] (a b c : G) : Decidable (Distinct3 a b c) := by
  unfold Distinct3; infer_instance

/-- **`ZMod 5` (standard, `decide`).** Every three distinct charges admit a non-zero step,
unique up to sign, making the selection graph connected. -/
theorem zmod5_unique_connecting_step :
    ∀ a b c : ZMod 5, Distinct3 a b c →
      ∃ s : ZMod 5, s ≠ 0 ∧ Connected3 s a b c ∧
        ∀ t : ZMod 5, t ≠ 0 → Connected3 t a b c → (t = s ∨ t = -s) := by
  decide

/-- In `ZMod 5`, a connected selection graph on three charges is a path: exactly one charge is
adjacent to both others. -/
theorem zmod5_connected_is_path :
    ∀ s a b c : ZMod 5, s ≠ 0 → Connected3 s a b c →
      ((Adj s a b ∧ Adj s b c ∧ ¬ Adj s a c) ∨
       (Adj s a b ∧ Adj s a c ∧ ¬ Adj s b c) ∨
       (Adj s a c ∧ Adj s b c ∧ ¬ Adj s a b)) := by
  decide

/-- Comparison: `ZMod 3` has a triangle (`q = (0, 1, 2)`, `s = 1`), so a `ℤ/3` charge (as in
`A₄` or `Δ(27)` triplet bases) cannot force `z₁₃ = 0` by itself. -/
theorem zmod3_has_triangle : Adj (1 : ZMod 3) 0 1 ∧ Adj (1 : ZMod 3) 1 2 ∧ Adj (1 : ZMod 3) 0 2 := by
  decide

/-- Comparison: `ZMod 4` behaves like `ZMod 5` (this is the cyclic group of the minimal
abelian NNI realisation of Branco–Emmanuel-Costa–Simões). -/
theorem zmod4_unique_connecting_step :
    ∀ a b c : ZMod 4, Distinct3 a b c →
      ∃ s : ZMod 4, s ≠ 0 ∧ Connected3 s a b c ∧
        ∀ t : ZMod 4, t ≠ 0 → Connected3 t a b c → (t = s ∨ t = -s) := by
  decide

theorem zmod4_no_triangle :
    ∀ s a b c : ZMod 4, s ≠ 0 → ¬ (Adj s a b ∧ Adj s b c ∧ Adj s a c) := by
  decide

/-- Comparison: in `ZMod 6` the charges `(0, 1, 3)` admit no connecting step. -/
theorem zmod6_no_connecting_step : ∀ s : ZMod 6, ¬ Connected3 s 0 1 3 := by
  decide

/-- Comparison: in `ZMod 7` the charges `(0, 1, 3)` admit no connecting step. -/
theorem zmod7_no_connecting_step : ∀ s : ZMod 7, ¬ Connected3 s 0 1 3 := by
  decide

/-- In `ZMod 5`, two non-zero steps that both connect the same three distinct charges give the
same adjacency on every pair. -/
theorem zmod5_common_adjacency :
    ∀ s t a b c : ZMod 5, Distinct3 a b c → s ≠ 0 → t ≠ 0 →
      Connected3 s a b c → Connected3 t a b c →
        ((Adj s a b ↔ Adj t a b) ∧ (Adj s b c ↔ Adj t b c) ∧ (Adj s a c ↔ Adj t a c)) := by
  decide

/-! ## §3. Selection-supported generators are nearest-neighbour -/

/-- A general skew-Hermitian `3 × 3` generator over `CkmGauss R`: imaginary diagonal
`(i d₁, i d₂, i d₃)` and upper entries `z₁₂, z₁₃, z₂₃`. -/
def skewGeneral3 {R : Type*} [CommRing R] (d1 d2 d3 : R) (z12 z13 z23 : CkmGauss R) :
    CkmMat3 R :=
  { a11 := ⟨0, d1⟩
    a12 := z12
    a13 := z13
    a21 := CkmGauss.neg (CkmGauss.conj z12)
    a22 := ⟨0, d2⟩
    a23 := z23
    a31 := CkmGauss.neg (CkmGauss.conj z13)
    a32 := CkmGauss.neg (CkmGauss.conj z23)
    a33 := ⟨0, d3⟩ }

/-- The selection rule for charges `(q₁, q₂, q₃)` and step `s`: every entry whose charge
difference is not `±s` vanishes (the diagonal has difference `0`). -/
def SelectionSupported {G : Type*} [AddCommGroup G] {R : Type*} [CommRing R]
    (s q1 q2 q3 : G) (d1 d2 d3 : R) (z12 z13 z23 : CkmGauss R) : Prop :=
  (¬ Adj s q1 q1 → d1 = 0) ∧ (¬ Adj s q2 q2 → d2 = 0) ∧ (¬ Adj s q3 q3 → d3 = 0) ∧
  (¬ Adj s q1 q2 → z12 = CkmGauss.zero) ∧ (¬ Adj s q1 q3 → z13 = CkmGauss.zero) ∧
  (¬ Adj s q2 q3 → z23 = CkmGauss.zero)

/-- A charge is never adjacent to itself for a step with `s ≠ 0` (`0 = ±s` forces `s = 0`). -/
theorem not_adj_self {G : Type*} [AddCommGroup G] (s a : G) (hs : s ≠ 0) : ¬ Adj s a a := by
  rintro (h | h)
  · exact hs (by simpa using h.symm)
  · exact hs (by simpa using (neg_eq_zero.mp (by simpa using h.symm)))

/-- **Selection rule ⇒ nearest-neighbour texture (standard).** If the generator is supported
on the selection graph, `s ≠ 0`, and generation 1 is not adjacent to generation 3, then the
generator is exactly the nearest-neighbour generator `skewNearest3 z₁₂ z₂₃`. -/
theorem selection_supported_is_nearest_neighbour {G : Type*} [AddCommGroup G]
    {R : Type*} [CommRing R] (s q1 q2 q3 : G) (hs : s ≠ 0) (h13 : ¬ Adj s q1 q3)
    (d1 d2 d3 : R) (z12 z13 z23 : CkmGauss R)
    (hsel : SelectionSupported s q1 q2 q3 d1 d2 d3 z12 z13 z23) :
    skewGeneral3 d1 d2 d3 z12 z13 z23 = skewNearest3 z12 z23 := by
  obtain ⟨hd1, hd2, hd3, -, hz13, -⟩ := hsel
  have e1 := hd1 (not_adj_self s q1 hs)
  have e2 := hd2 (not_adj_self s q2 hs)
  have e3 := hd3 (not_adj_self s q3 hs)
  have e13 := hz13 h13
  subst e1 e2 e3 e13
  ext <;> simp [skewGeneral3, skewNearest3, CkmGauss.neg, CkmGauss.conj, CkmGauss.zero]

/-! ## §4. `θ̄_tree` is the triangle flux -/

/-- **Triangle flux (standard).** For a zero-diagonal skew-Hermitian generator,
`det(I + K) = (1 + |z₁₂|² + |z₁₃|² + |z₂₃|², 2 Im(z₁₃ · conj(z₁₂ z₂₃)))`. The imaginary part
is the flux of the generation triangle; it vanishes when `z₁₃ = 0` (a tree). -/
theorem det_one_add_skew_im_is_triangle_flux {R : Type*} [CommRing R]
    (z12 z13 z23 : CkmGauss R) :
    CkmMat3.det3 (CkmMat3.add CkmMat3.one3 (skewGeneral3 0 0 0 z12 z13 z23)) =
      ⟨1 + CkmGauss.normSq z12 + CkmGauss.normSq z13 + CkmGauss.normSq z23,
        2 * (CkmGauss.mul z13 (CkmGauss.conj (CkmGauss.mul z12 z23))).im⟩ := by
  ext <;>
    dsimp [CkmMat3.det3, CkmMat3.add, CkmMat3.one3, skewGeneral3, CkmGauss.add, CkmGauss.sub,
      CkmGauss.mul, CkmGauss.neg, CkmGauss.conj, CkmGauss.one, CkmGauss.zero,
      CkmGauss.normSq] <;>
    ring

/-- On the tree (`z₁₃ = 0`) the flux vanishes: `det(I + K)` is real. -/
theorem det_one_add_nearest_is_real {R : Type*} [CommRing R] (z12 z23 : CkmGauss R) :
    (CkmMat3.det3 (CkmMat3.add CkmMat3.one3 (skewNearest3 z12 z23))).im = 0 := by
  dsimp [CkmMat3.det3, CkmMat3.add, CkmMat3.one3, skewNearest3, CkmGauss.add, CkmGauss.sub,
    CkmGauss.mul, CkmGauss.neg, CkmGauss.conj, CkmGauss.one, CkmGauss.zero]
  ring

/-! ## §5. `[Conditional]` cyclic-spurion bridge (zero instances) -/

/-- **`[Conditional]` `CyclicSpurionTextureBridge` (zero instances).** Framework premise: the
three left-handed quark generations carry distinct `ℤ/5` charges `q₁, q₂, q₃` (the
face-rotation `C₅ ⊂ A₅ ⊂ S₅` of Bring's curve), the up and down generators are spurions of
one common charge `±s`, `s ≠ 0`, and both generators connect all three generations
(`z₁₂ ≠ 0`, `z₂₃ ≠ 0` in each sector). Generation 2 is the label of the middle vertex. -/
class CyclicSpurionTextureBridge {R : Type*} [CommRing R]
    (s q1 q2 q3 : ZMod 5)
    (du1 du2 du3 : R) (w12 w13 w23 : CkmGauss R)
    (dd1 dd2 dd3 : R) (z12 z13 z23 : CkmGauss R) : Prop where
  distinct : Distinct3 q1 q2 q3
  step_ne_zero : s ≠ 0
  up_supported : SelectionSupported s q1 q2 q3 du1 du2 du3 w12 w13 w23
  down_supported : SelectionSupported s q1 q2 q3 dd1 dd2 dd3 z12 z13 z23
  up_hops : w12 ≠ CkmGauss.zero ∧ w23 ≠ CkmGauss.zero
  down_hops : z12 ≠ CkmGauss.zero ∧ z23 ≠ CkmGauss.zero

/-- **Bridge ⇒ common nearest-neighbour texture.** Under `CyclicSpurionTextureBridge`, both
sector generators are nearest-neighbour in the same ordering: `w₁₃ = z₁₃ = 0` and zero
diagonals, so `V = U_u† U_d` is the two-sector product of `ComplexSkewCayleyJarlskog`. -/
theorem cyclic_spurion_bridge_gives_common_texture {R : Type*} [CommRing R]
    (s q1 q2 q3 : ZMod 5)
    (du1 du2 du3 : R) (w12 w13 w23 : CkmGauss R)
    (dd1 dd2 dd3 : R) (z12 z13 z23 : CkmGauss R)
    [inst : CyclicSpurionTextureBridge s q1 q2 q3 du1 du2 du3 w12 w13 w23 dd1 dd2 dd3 z12 z13 z23] :
    skewGeneral3 du1 du2 du3 w12 w13 w23 = skewNearest3 w12 w23 ∧
    skewGeneral3 dd1 dd2 dd3 z12 z13 z23 = skewNearest3 z12 z23 := by
  have hs := inst.step_ne_zero
  -- the up hops force `q₁ ~ q₂` and `q₂ ~ q₃`
  have h12 : Adj s q1 q2 := by
    by_contra h
    exact inst.up_hops.1 (inst.up_supported.2.2.2.1 h)
  have h23 : Adj s q2 q3 := by
    by_contra h
    exact inst.up_hops.2 (inst.up_supported.2.2.2.2.2 h)
  -- no triangle in `ℤ/5`
  have h13 : ¬ Adj s q1 q3 := fun h => zmod5_no_triangle s q1 q2 q3 hs ⟨h12, h23, h⟩
  exact ⟨selection_supported_is_nearest_neighbour s q1 q2 q3 hs h13 _ _ _ _ _ _
      inst.up_supported,
    selection_supported_is_nearest_neighbour s q1 q2 q3 hs h13 _ _ _ _ _ _
      inst.down_supported⟩

/-- Consistency witness (not an instance): charges `(1, 2, 3)`, step `1`, `w₁₂ = (0, 1)`,
`w₂₃ = (1, 0)`, `z₁₂ = (2, 0)`, `z₂₃ = (3, 0)` over `ℤ` (the integer point of
`complexSkewCayleyJarlskogClass_consistent_int`). -/
theorem cyclicSpurionTextureBridge_consistent_int :
    CyclicSpurionTextureBridge (R := ℤ) 1 1 2 3 0 0 0 ⟨0, 1⟩ CkmGauss.zero ⟨1, 0⟩
      0 0 0 ⟨2, 0⟩ CkmGauss.zero ⟨3, 0⟩ := by
  refine
    { distinct := by decide
      step_ne_zero := by decide
      up_supported := ⟨fun _ => rfl, fun _ => rfl, fun _ => rfl,
        fun h => absurd (by decide) h, fun _ => rfl, fun h => absurd (by decide) h⟩
      down_supported := ⟨fun _ => rfl, fun _ => rfl, fun _ => rfl,
        fun h => absurd (by decide) h, fun _ => rfl, fun h => absurd (by decide) h⟩
      up_hops := ⟨by simp [CkmGauss.zero, CkmGauss.mk.injEq], by simp [CkmGauss.zero]⟩
      down_hops := ⟨by simp [CkmGauss.zero], by simp [CkmGauss.zero]⟩ }

/-! ## §6. Three of the four `C₅` lines of `W`, and the spurion plane

`H^{1,0}(Bring) ≅ W` restricted to the face rotation `C₅` has the four non-trivial characters
`{1, 2, 3, 4} ⊂ ℤ/5`. Keeping three lines means dropping one charge `d`. -/

/-- `x` is one of `a, b, c`. -/
def InTriple {G : Type*} (x a b c : G) : Prop := x = a ∨ x = b ∨ x = c

instance {G : Type*} [DecidableEq G] (x a b c : G) : Decidable (InTriple x a b c) := by
  unfold InTriple; infer_instance

/-- **No real or `D₅`-stable triple (standard, `decide`).** No three distinct non-zero charges of
`ℤ/5` are closed under negation. Negation is induced both by the reflection generating
`D₅ = N_{A₅}(C₅)` and by complex conjugation, so a choice of three `C₅` lines of `W` breaks
`D₅` and is not defined over `ℝ`: no `A₅`-natural choice of three lines exists. -/
theorem zmod5_no_negation_stable_triple :
    ∀ a b c : ZMod 5, a ≠ b → b ≠ c → a ≠ c → a ≠ 0 → b ≠ 0 → c ≠ 0 →
      ¬ (InTriple (-a) a b c ∧ InTriple (-b) a b c ∧ InTriple (-c) a b c) := by
  decide

/-- **The dropped charge is the spurion step (standard, `decide`).** Dropping the line of charge
`d ≠ 0` keeps the charges `2d, 3d, 4d`; the selection graph on them is connected for the step `t`
exactly when `t = ±d`, and it is then the path `2d — 3d — 4d` (middle `3d`). So "which three lines"
and "which spurion plane `P_{±t}`" are one choice, not two. -/
theorem zmod5_dropped_charge_is_step :
    ∀ d : ZMod 5, d ≠ 0 →
      (∀ x : ZMod 5, x ≠ 0 → x ≠ d → (x = 2 * d ∨ x = 3 * d ∨ x = 4 * d)) ∧
      Distinct3 (2 * d) (3 * d) (4 * d) ∧
      (∀ t : ZMod 5, t ≠ 0 → (Connected3 t (2 * d) (3 * d) (4 * d) ↔ (t = d ∨ t = -d))) ∧
      (Adj d (2 * d) (3 * d) ∧ Adj d (3 * d) (4 * d) ∧ ¬ Adj d (2 * d) (4 * d)) := by
  decide

/-- **One orbit (standard, `decide`).** Multiplication by a unit `u` of `ℤ/5` (the action of
`N_{S₅}(C₅) = F₂₀` on `C₅`-characters) preserves adjacency, so the four choices of dropped charge
give the same texture up to the `S₅` symmetry of Bring's curve: no free choice is left. -/
theorem zmod5_unit_scaling_adj :
    ∀ u s a b : ZMod 5, u ≠ 0 → (Adj (u * s) (u * a) (u * b) ↔ Adj s a b) := by
  decide

/-! ## §7. The `i` phase from the Hodge star

On `H¹(Σ; ℝ)` the Hodge star `J` (`J² = -1`) commutes with the holomorphic `S₅`-action, and the
projection `H¹(Σ; ℝ) → H^{1,0}` intertwines `J` with multiplication by `i`. In a basis
`(x, y) ↦ x + i y` of a `J`-stable real plane, `J (x, y) = (-y, x)`. -/

/-- **Hodge projection intertwines `J` with `i` (standard).** -/
theorem hodge_projection_intertwines_J {R : Type*} [CommRing R] (x y : R) :
    (⟨-y, x⟩ : CkmGauss R) = CkmGauss.mul ⟨0, 1⟩ ⟨x, y⟩ := by
  ext <;> simp [CkmGauss.mul]

/-- **`[Conditional]` `HodgeDualSpurionBridge` (zero instances).** Framework premise, on top of the
`C₅` selection rule: each sector's hops are real Clebsch coefficients times one sector spurion
(`w_{ij} = y^u_{ij} φ_u`, `z_{ij} = y^d_{ij} φ_d`), the down spurion is real and positive
(gauge), and the up spurion is the Hodge dual of the down spurion, `φ_u = J φ_d`, so its
`H^{1,0}` component is `i φ_d`. -/
class HodgeDualSpurionBridge {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (yu12 yu23 yd12 yd23 phid : R) (w12 w23 z12 z23 : CkmGauss R) : Prop where
  phid_pos : 0 < phid
  yd_pos : 0 < yd12 ∧ 0 < yd23
  yu12_pos : 0 < yu12
  up_hops : w12 = CkmGauss.mul ⟨0, 1⟩ ⟨yu12 * phid, 0⟩ ∧
    w23 = CkmGauss.mul ⟨0, 1⟩ ⟨yu23 * phid, 0⟩
  down_hops : z12 = ⟨yd12 * phid, 0⟩ ∧ z23 = ⟨yd23 * phid, 0⟩

/-- **Bridge ⇒ the phase shape of `ComplexSkewCayleyJarlskogClass`, and more.** Under
`HodgeDualSpurionBridge`, `w₁₂ = i a_u` with `a_u > 0` and `z₁₂ = a_d > 0`, `z₂₃ = c_d > 0`
(the class's phase and positivity fields), and in addition `w₂₃ = i c_u` is pinned purely
imaginary: both relative phases equal `π/2`. The class leaves `w₂₃` free; its integer witness
uses `w₂₃ = 1`, which this bridge excludes. -/
theorem hodge_dual_spurion_gives_phase_shape {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (yu12 yu23 yd12 yd23 phid : R) (w12 w23 z12 z23 : CkmGauss R)
    [inst : HodgeDualSpurionBridge yu12 yu23 yd12 yd23 phid w12 w23 z12 z23] :
    w12 = ⟨0, yu12 * phid⟩ ∧ 0 < yu12 * phid ∧
    w23 = ⟨0, yu23 * phid⟩ ∧
    z12 = ⟨yd12 * phid, 0⟩ ∧ 0 < yd12 * phid ∧
    z23 = ⟨yd23 * phid, 0⟩ ∧ 0 < yd23 * phid := by
  obtain ⟨hw12, hw23⟩ := inst.up_hops
  obtain ⟨hz12, hz23⟩ := inst.down_hops
  have hp := inst.phid_pos
  refine ⟨?_, mul_pos inst.yu12_pos hp, ?_, hz12, mul_pos inst.yd_pos.1 hp, hz23,
    mul_pos inst.yd_pos.2 hp⟩
  · rw [hw12]; ext <;> simp [CkmGauss.mul]
  · rw [hw23]; ext <;> simp [CkmGauss.mul]

/-- The Hodge-dual sub-case of the CKM class is non-empty and CP-violating: at
`(a_u, a_d, w₂₃, c_d) = (1, 2, (0, 1), 3)` the cleared plaquette is `-96768 ≠ 0`. -/
theorem complexSkewCayley_hodge_subcase_consistent_int :
    ComplexSkewCayleyJarlskogClass ℤ 1 2 ⟨0, 1⟩ 3 ∧
    jarlskogPlaquette1122 (ckmTwoSectorNumer (⟨0, 1⟩ : CkmGauss ℤ) ⟨0, 1⟩ ⟨2, 0⟩ ⟨3, 0⟩) =
      -96768 := by
  refine ⟨?_, by decide⟩
  exact
    { au_pos := by norm_num
      ad_pos := by norm_num
      cd_pos := by norm_num
      jarlskog_plaquette_nonzero := by decide }

/-- Uniform real phases give no CP violation: with both spurions real (`w₁₂, w₂₃` real) the
plaquette vanishes, so the Hodge `i` is what makes `J ≠ 0` in this route. -/
theorem real_spurions_no_cp {R : Type*} [CommRing R] (au cu ad cd : R) :
    jarlskogPlaquette1122 (ckmTwoSectorNumer ⟨au, 0⟩ ⟨cu, 0⟩ ⟨ad, 0⟩ ⟨cd, 0⟩) = 0 := by
  dsimp [jarlskogPlaquette1122, ckmTwoSectorNumer, cayleySectorNumer, CkmMat3.mul,
    CkmMat3.sum3, CkmMat3.conjTranspose, CkmGauss.mul, CkmGauss.conj, CkmGauss.add,
    CkmGauss.ofReal, CkmGauss.scaleReal, CkmGauss.normSq]
  ring

/-! ## §8. `[Conditional]` three-plus-one lines (zero instances)

Owner card 2026-12-18 ("Name both, keep attacking"): the four non-zero `C₅` charges of
`H^{1,0}(Bring)` split as three generation lines and one coupling line. -/

/-- **`[Conditional]` `ThreePlusOneLinesPremise` (zero instances).** Framework premise
(`conj:ckm-three-plus-one-lines`): the three generations carry three distinct non-zero `C₅`
charges `q₁, q₂, q₃` (three of the four eigenlines of the face rotation on `H^{1,0}(Bring)`),
the remaining non-zero charge `d` is the coupling line, and the quark spurion carries the
charge of the coupling line, `s = ±d` (it lies in the real rotation plane `P_{±d}`). -/
class ThreePlusOneLinesPremise (q1 q2 q3 d s : ZMod 5) : Prop where
  gen_lines : q1 ≠ 0 ∧ q2 ≠ 0 ∧ q3 ≠ 0
  gen_distinct : Distinct3 q1 q2 q3
  coupling_line : d ≠ 0 ∧ d ≠ q1 ∧ d ≠ q2 ∧ d ≠ q3
  coupling_charge : s = d ∨ s = -d

/-- The finite core of the premise (standard, `decide`): three distinct non-zero charges of
`ℤ/5` and the fourth non-zero charge `d`. A non-zero step `t` connects the three if and only if
`t = ±d`; with `t = ±d`, the charge `3d` is the unique middle vertex. -/
theorem zmod5_three_plus_one_core :
    ∀ q1 q2 q3 d : ZMod 5, q1 ≠ 0 → q2 ≠ 0 → q3 ≠ 0 → Distinct3 q1 q2 q3 →
      d ≠ 0 → d ≠ q1 → d ≠ q2 → d ≠ q3 →
      (∀ t : ZMod 5, t ≠ 0 → (Connected3 t q1 q2 q3 ↔ (t = d ∨ t = -d))) ∧
      ((Adj d q1 q2 ∧ Adj d q2 q3) ↔ q2 = 3 * d) := by
  decide

/-- **What the coupling field says (standard given the lines).** Under the line part of the
premise, "the spurion carries the charge of the coupling line" is equivalent to "the spurion
is charged and connects all three generations". So the premise has one content beyond the
selection rule: which three of the four lines are generations. -/
theorem three_plus_one_coupling_iff_connects (q1 q2 q3 d s : ZMod 5)
    [inst : ThreePlusOneLinesPremise q1 q2 q3 d s] (t : ZMod 5) :
    (t = d ∨ t = -d) ↔ (t ≠ 0 ∧ Connected3 t q1 q2 q3) := by
  obtain ⟨h1, h2, h3⟩ := inst.gen_lines
  obtain ⟨hd, hd1, hd2, hd3⟩ := inst.coupling_line
  have core := zmod5_three_plus_one_core q1 q2 q3 d h1 h2 h3 inst.gen_distinct hd hd1 hd2 hd3
  constructor
  · intro ht
    have ht0 : t ≠ 0 := by
      rcases ht with rfl | rfl
      · exact hd
      · exact neg_ne_zero.mpr hd
    exact ⟨ht0, (core.1 t ht0).2 ht⟩
  · rintro ⟨ht0, hc⟩
    exact (core.1 t ht0).1 hc

/-- **Three-plus-one ⇒ the common nearest-neighbour texture.** Under the premise, label as
generation 2 the middle line `3d`. Then every pair of generators supported on the selection
rule of the coupling charge is nearest-neighbour in this common ordering: zero diagonal and
`w₁₃ = z₁₃ = 0`. Unlike `CyclicSpurionTextureBridge`, no non-vanishing of hops is assumed: the
connectivity comes from the lines. -/
theorem three_plus_one_gives_common_texture {R : Type*} [CommRing R]
    (q1 q2 q3 d s : ZMod 5) [inst : ThreePlusOneLinesPremise q1 q2 q3 d s]
    (hmid : q2 = 3 * d)
    (du1 du2 du3 : R) (w12 w13 w23 : CkmGauss R)
    (dd1 dd2 dd3 : R) (z12 z13 z23 : CkmGauss R)
    (hu : SelectionSupported s q1 q2 q3 du1 du2 du3 w12 w13 w23)
    (hd : SelectionSupported s q1 q2 q3 dd1 dd2 dd3 z12 z13 z23) :
    skewGeneral3 du1 du2 du3 w12 w13 w23 = skewNearest3 w12 w23 ∧
    skewGeneral3 dd1 dd2 dd3 z12 z13 z23 = skewNearest3 z12 z23 := by
  obtain ⟨h1, h2, h3⟩ := inst.gen_lines
  obtain ⟨hd0, hd1, hd2, hd3⟩ := inst.coupling_line
  have core := zmod5_three_plus_one_core q1 q2 q3 d h1 h2 h3 inst.gen_distinct hd0 hd1 hd2 hd3
  have hpath : Adj d q1 q2 ∧ Adj d q2 q3 := core.2.mpr hmid
  -- adjacency for `s = ±d` is adjacency for `d`
  have hadj : ∀ a b : ZMod 5, Adj s a b ↔ Adj d a b := by
    intro a b
    rcases inst.coupling_charge with rfl | rfl
    · exact Iff.rfl
    · unfold Adj; rw [neg_neg]; exact or_comm
  have hs : s ≠ 0 := by
    rcases inst.coupling_charge with rfl | rfl
    · exact hd0
    · exact neg_ne_zero.mpr hd0
  have h12 : Adj s q1 q2 := (hadj _ _).mpr hpath.1
  have h23 : Adj s q2 q3 := (hadj _ _).mpr hpath.2
  have h13 : ¬ Adj s q1 q3 := fun h => zmod5_no_triangle s q1 q2 q3 hs ⟨h12, h23, h⟩
  exact ⟨selection_supported_is_nearest_neighbour s q1 q2 q3 hs h13 _ _ _ _ _ _ hu,
    selection_supported_is_nearest_neighbour s q1 q2 q3 hs h13 _ _ _ _ _ _ hd⟩

/-- Consistency witness (not an instance): generation charges `(2, 3, 4)`, coupling line
`d = 1`, spurion charge `s = 1`; the middle is `3 = 3 · 1`. -/
theorem threePlusOneLinesPremise_consistent :
    ThreePlusOneLinesPremise 2 3 4 1 1 ∧ (3 : ZMod 5) = 3 * 1 :=
  ⟨{ gen_lines := by decide
     gen_distinct := by decide
     coupling_line := by decide
     coupling_charge := Or.inl rfl }, by decide⟩

/-- **Both named premises ⇒ the texture and phase shape of the CKM conjecture.** Under
`ThreePlusOneLinesPremise` (lines) and `HodgeDualSpurionBridge` (phase), with generation 2 the
middle line, selection-supported generators are `K_u = skewNearest3 (i a_u) (i c_u)` and
`K_d = skewNearest3 a_d c_d` with `a_u, a_d, c_d > 0`: the texture, phase and positivity fields
of `ComplexSkewCayleyJarlskogClass`. The `J ≠ 0` field is not derived (it is generic). -/
theorem three_plus_one_and_hodge_dual_give_ckm_shape {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    (q1 q2 q3 d s : ZMod 5) [ThreePlusOneLinesPremise q1 q2 q3 d s] (hmid : q2 = 3 * d)
    (yu12 yu23 yd12 yd23 phid : R)
    (du1 du2 du3 : R) (w12 w13 w23 : CkmGauss R)
    (dd1 dd2 dd3 : R) (z12 z13 z23 : CkmGauss R)
    [HodgeDualSpurionBridge yu12 yu23 yd12 yd23 phid w12 w23 z12 z23]
    (hu : SelectionSupported s q1 q2 q3 du1 du2 du3 w12 w13 w23)
    (hd : SelectionSupported s q1 q2 q3 dd1 dd2 dd3 z12 z13 z23) :
    skewGeneral3 du1 du2 du3 w12 w13 w23 =
        skewNearest3 ⟨0, yu12 * phid⟩ ⟨0, yu23 * phid⟩ ∧
    skewGeneral3 dd1 dd2 dd3 z12 z13 z23 =
        skewNearest3 ⟨yd12 * phid, 0⟩ ⟨yd23 * phid, 0⟩ ∧
    0 < yu12 * phid ∧ 0 < yd12 * phid ∧ 0 < yd23 * phid := by
  obtain ⟨tu, td⟩ :=
    three_plus_one_gives_common_texture q1 q2 q3 d s hmid du1 du2 du3 w12 w13 w23
      dd1 dd2 dd3 z12 z13 z23 hu hd
  obtain ⟨hw12, hau, hw23, hz12, had, hz23, hcd⟩ :=
    hodge_dual_spurion_gives_phase_shape yu12 yu23 yd12 yd23 phid w12 w23 z12 z23
  refine ⟨?_, ?_, hau, had, hcd⟩
  · rw [tu, hw12, hw23]
  · rw [td, hz12, hz23]

/-! ## §9. Attacks on the two premises (2026-12-18, after "Name both, keep attacking")

**Hodge-dual coupling.** `H¹(Bring; ℝ) ≅ W ⊗ ℝ²` as an `S₅`-module (`W` absolutely irreducible),
so an `S₅`-equivariant endomorphism is an endomorphism of the multiplicity plane `ℝ²`. The Hodge
star `J` acts there as the rotation `(x, y) ↦ (-y, x)`. Bring's curve is defined over `ℚ` by
`S₅`-invariant equations, so complex conjugation is an antiholomorphic involution `σ` commuting
with `S₅`; on the multiplicity plane it is a reflection `(a, b; b, -a)` with `a² + b² = 1`, and
`σ J = -J σ`. We prove: an endomorphism of the plane that commutes with `J` (holomorphic) and has
a definite parity under `σ` (CP-even or CP-odd) is a real scalar (even) or a real multiple of `J`
(odd). With `real_spurions_no_cp`, the even case has no CP violation. So the Hodge-dual premise is
equivalent to: *the map from the down coupling to the up coupling is `S₅`-equivariant,
holomorphic, CP-odd and non-zero*.

**Three-plus-one lines.** The four `C₅` lines of `H^{1,0}` correspond to the four points of
Bring's curve fixed by the face rotation (the centres of the four pentagons it stabilises) by
equal tangent character. The arithmetic behind it: the units of `ℤ/5` (`N_{S₅}(C₅)/C₅`) act simply
transitively on the non-zero charges, and the doubling map alone has one orbit of size four. So
marking the coupling line is marking one of four fixed face centres, and its stabiliser in
`N_{S₅}(C₅)` is `C₅`: an orientation-type bit (`x ↦ -x`) is not enough; a second bit, the class of
the doubling map (an odd permutation of `S₅`), must also be broken. -/

/-- An endomorphism of a real plane, by its four entries. -/
@[ext]
structure PlaneEndo (R : Type*) where
  e11 : R
  e12 : R
  e21 : R
  e22 : R

namespace PlaneEndo

variable {R : Type*} [CommRing R]

/-- Composition `X ∘ Y`. -/
def comp (X Y : PlaneEndo R) : PlaneEndo R :=
  ⟨X.e11 * Y.e11 + X.e12 * Y.e21, X.e11 * Y.e12 + X.e12 * Y.e22,
   X.e21 * Y.e11 + X.e22 * Y.e21, X.e21 * Y.e12 + X.e22 * Y.e22⟩

/-- Negation. -/
def neg (X : PlaneEndo R) : PlaneEndo R := ⟨-X.e11, -X.e12, -X.e21, -X.e22⟩

/-- The scalar `p`. -/
def scalar (p : R) : PlaneEndo R := ⟨p, 0, 0, p⟩

/-- The Hodge star on the multiplicity plane, `(x, y) ↦ (-y, x)`. -/
def hodgeJ : PlaneEndo R := ⟨0, -1, 1, 0⟩

/-- A reflection `(a, b; b, -a)`: the real structure on the multiplicity plane. -/
def reflection (a b : R) : PlaneEndo R := ⟨a, b, b, -a⟩

/-- `r J`. -/
def multJ (r : R) : PlaneEndo R := ⟨0, -r, r, 0⟩

/-- `J² = -1` and a reflection anticommutes with `J` (standard). -/
theorem hodgeJ_sq_and_reflection_anticomm (a b : R) :
    comp (hodgeJ (R := R)) hodgeJ = neg (scalar 1) ∧
    comp (reflection a b) hodgeJ = neg (comp hodgeJ (reflection a b)) := by
  constructor <;> ext <;> simp [comp, hodgeJ, neg, scalar, reflection]

end PlaneEndo

open PlaneEndo in
/-- **CP-parity dichotomy (standard).** Let `σ = (a, b; b, -a)` with `a² + b² = 1`. An
endomorphism `X` of the plane commuting with the Hodge star `J` is `p + r J`; if moreover `X` is
CP-even (`X σ = σ X`) then `X` is the scalar `p`, and if `X` is CP-odd (`X σ = -σ X`) then
`X = r J`. -/
theorem holomorphic_definite_cp_parity {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (a b : R) (hab : a * a + b * b = 1) (X : PlaneEndo R)
    (hJ : comp X hodgeJ = comp hodgeJ X) :
    (comp X (reflection a b) = comp (reflection a b) X → X = scalar X.e11) ∧
    (comp X (reflection a b) = neg (comp (reflection a b) X) → X = multJ X.e21) := by
  obtain ⟨x11, x12, x21, x22⟩ := X
  simp only [comp, hodgeJ, PlaneEndo.mk.injEq] at hJ
  obtain ⟨h1, h2, h3, h4⟩ := hJ
  have e12 : x12 = -x21 := by linarith
  have e22 : x11 = x22 := by linarith
  subst e12 e22
  constructor
  · intro h
    simp only [comp, reflection, PlaneEndo.mk.injEq] at h
    obtain ⟨g1, g2, g3, g4⟩ := h
    have hra : x21 * a = 0 := by linarith
    have hrb : x21 * b = 0 := by linarith
    have hr : x21 = 0 := by
      have : x21 * (a * a + b * b) = 0 := by linear_combination a * hra + b * hrb
      rwa [hab, mul_one] at this
    subst hr
    ext <;> simp [scalar]
  · intro h
    simp only [comp, reflection, neg, PlaneEndo.mk.injEq] at h
    obtain ⟨g1, g2, g3, g4⟩ := h
    have hpa : x11 * a = 0 := by linarith
    have hpb : x11 * b = 0 := by linarith
    have hp : x11 = 0 := by
      have : x11 * (a * a + b * b) = 0 := by linear_combination a * hpa + b * hpb
      rwa [hab, mul_one] at this
    subst hp
    ext <;> simp [multJ]

/-- **The Hodge-dual premise, reduced (standard + `real_spurions_no_cp`).** In the
`CkmGauss` coordinates of the `H^{1,0}` component, a holomorphic map is multiplication by
`p + i r`. The CP-even one (`r = 0`) sends a real down coupling to a real up coupling, and real
couplings in both sectors give a vanishing plaquette; the CP-odd one (`p = 0`) sends it to `i r`
times it, the Hodge dual. -/
theorem cp_even_map_gives_no_cp {R : Type*} [CommRing R] (p yu12 yu23 yd12 yd23 phid : R) :
    CkmGauss.mul ⟨p, 0⟩ ⟨yu12 * phid, 0⟩ = ⟨p * (yu12 * phid), 0⟩ ∧
    jarlskogPlaquette1122 (ckmTwoSectorNumer ⟨p * (yu12 * phid), 0⟩ ⟨p * (yu23 * phid), 0⟩
      ⟨yd12 * phid, 0⟩ ⟨yd23 * phid, 0⟩) = 0 := by
  refine ⟨?_, real_spurions_no_cp _ _ _ _⟩
  ext <;> simp [CkmGauss.mul]

/-- **Units act simply transitively on the non-zero charges (standard, `decide`).** For non-zero
`a, b ∈ ℤ/5` there is exactly one `u` with `u a = b`; so the stabiliser in `N_{S₅}(C₅)/C₅ ≅ (ℤ/5)ˣ`
of a marked coupling line is trivial. -/
theorem zmod5_units_simply_transitive :
    ∀ a b : ZMod 5, a ≠ 0 → b ≠ 0 → ∃ u : ZMod 5, u * a = b ∧ ∀ v : ZMod 5, v * a = b → v = u := by
  decide

/-- **The doubling map has one orbit of size four (standard, `decide`).** For `j ≠ 0`,
`j, 2j, 4j, 3j` are the four non-zero charges. If an orientation-preserving symmetry `n` with
`n g n⁻¹ = g²` maps a `g`-fixed point of tangent character `j` to one of character `3j`
(`2⁻¹ = 3` in `ℤ/5`), the four `g`-fixed face centres carry the four characters once each. -/
theorem zmod5_doubling_orbit_full :
    ∀ j : ZMod 5, j ≠ 0 → ∀ x : ZMod 5, x ≠ 0 →
      (x = j ∨ x = 2 * j ∨ x = 4 * j ∨ x = 3 * j) := by
  decide

/-- **Negation alone leaves a choice (standard, `decide`).** The subgroup `{±1}` (the `D₅` /
orientation bit) does not fix a non-zero charge: `-d ≠ d` for `d ≠ 0`, and the doubling class
is still free (`2d ≠ ±d`). -/
theorem zmod5_negation_does_not_mark :
    ∀ d : ZMod 5, d ≠ 0 → (-d ≠ d ∧ 2 * d ≠ d ∧ 2 * d ≠ -d) := by
  decide

/-! ## §10. `[Conditional]` CP-odd holomorphic coupling map (zero instances)

Owner card 2026-12-18 19:31Z ("Restate as CP-odd map"): `conj:ckm-hodge-dual-coupling` says the
map taking the down coupling to the up coupling is `S₅`-equivariant (an endomorphism `X` of the
multiplicity plane of `H¹(Bring; ℝ)`), holomorphic (`X J = J X`), CP-odd (`X σ = -σ X` for the real
structure `σ = (a, b; b, -a)`) and non-zero. On the `H^{1,0}` component a holomorphic `X = p + r J`
acts as multiplication by `p + i r` (`hodge_projection_intertwines_J`). The sign of `r` against the
up Clebsch is the orientation convention that makes `a_u > 0`. -/

/-- **`[Conditional]` `CpOddHolomorphicCouplingMap` (zero instances).** The down hops are real
Clebsches times a real positive coupling `φ_d`; the up hops are the image under `X` of real
Clebsches `c^u_{ij}` times `φ_d`, where `X` is holomorphic and CP-odd, with `r · c^u_{12} > 0`
(`X ≠ 0`, oriented). -/
class CpOddHolomorphicCouplingMap {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (a b : R) (X : PlaneEndo R) (cu12 cu23 yd12 yd23 phid : R)
    (w12 w23 z12 z23 : CkmGauss R) : Prop where
  real_structure : a * a + b * b = 1
  holomorphic : PlaneEndo.comp X PlaneEndo.hodgeJ = PlaneEndo.comp PlaneEndo.hodgeJ X
  cp_odd : PlaneEndo.comp X (PlaneEndo.reflection a b) =
    PlaneEndo.neg (PlaneEndo.comp (PlaneEndo.reflection a b) X)
  oriented_nonzero : 0 < X.e21 * cu12
  phid_pos : 0 < phid
  yd_pos : 0 < yd12 ∧ 0 < yd23
  up_hops : w12 = CkmGauss.mul ⟨X.e11, X.e21⟩ ⟨cu12 * phid, 0⟩ ∧
    w23 = CkmGauss.mul ⟨X.e11, X.e21⟩ ⟨cu23 * phid, 0⟩
  down_hops : z12 = ⟨yd12 * phid, 0⟩ ∧ z23 = ⟨yd23 * phid, 0⟩

/-- **The CP-odd map is the Hodge dual (R9 as an equivalence).** For fixed hops and down data,
some CP-odd holomorphic coupling map exists iff some Hodge-dual bridge exists: forward,
`holomorphic_definite_cp_parity` forces `X = r J` and the up Clebsches are `r c^u_{ij}`; backward,
take `σ = (1, 0; 0, -1)`, `X = J`, `c^u = y^u`. -/
theorem cpOddCouplingMap_iff_hodgeDualSpurionBridge {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (yd12 yd23 phid : R) (w12 w23 z12 z23 : CkmGauss R) :
    (∃ (a b : R) (X : PlaneEndo R) (cu12 cu23 : R),
        CpOddHolomorphicCouplingMap a b X cu12 cu23 yd12 yd23 phid w12 w23 z12 z23) ↔
    (∃ yu12 yu23 : R, HodgeDualSpurionBridge yu12 yu23 yd12 yd23 phid w12 w23 z12 z23) := by
  constructor
  · rintro ⟨a, b, X, cu12, cu23, inst⟩
    have hX : X = PlaneEndo.multJ X.e21 :=
      (holomorphic_definite_cp_parity a b inst.real_structure X inst.holomorphic).2 inst.cp_odd
    have h11 : X.e11 = 0 := by rw [hX]; rfl
    obtain ⟨hw12, hw23⟩ := inst.up_hops
    refine ⟨X.e21 * cu12, X.e21 * cu23,
      { phid_pos := inst.phid_pos
        yd_pos := inst.yd_pos
        yu12_pos := inst.oriented_nonzero
        up_hops := ⟨?_, ?_⟩
        down_hops := inst.down_hops }⟩
    · rw [hw12, h11]; ext <;> simp [CkmGauss.mul]; ring
    · rw [hw23, h11]; ext <;> simp [CkmGauss.mul]; ring
  · rintro ⟨yu12, yu23, inst⟩
    refine ⟨1, 0, PlaneEndo.multJ 1, yu12, yu23,
      { real_structure := by ring
        holomorphic := by
          ext <;> simp [PlaneEndo.comp, PlaneEndo.multJ, PlaneEndo.hodgeJ]
        cp_odd := by
          ext <;> simp [PlaneEndo.comp, PlaneEndo.multJ, PlaneEndo.reflection, PlaneEndo.neg]
        oriented_nonzero := by simpa [PlaneEndo.multJ] using inst.yu12_pos
        phid_pos := inst.phid_pos
        yd_pos := inst.yd_pos
        up_hops := ?_
        down_hops := inst.down_hops }⟩
    obtain ⟨hw12, hw23⟩ := inst.up_hops
    exact ⟨by rw [hw12]; rfl, by rw [hw23]; rfl⟩

/-- **CP-odd map ⇒ the phase shape (via the bridge).** Under `CpOddHolomorphicCouplingMap`,
`w₁₂ = i a_u`, `w₂₃ = i c_u` with `a_u = r c^u_{12} φ_d > 0`, and the down hops are positive reals. -/
theorem cp_odd_coupling_map_gives_phase_shape {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (a b : R) (X : PlaneEndo R) (cu12 cu23 yd12 yd23 phid : R)
    (w12 w23 z12 z23 : CkmGauss R)
    [inst : CpOddHolomorphicCouplingMap a b X cu12 cu23 yd12 yd23 phid w12 w23 z12 z23] :
    w12 = ⟨0, X.e21 * cu12 * phid⟩ ∧ 0 < X.e21 * cu12 * phid ∧
    w23 = ⟨0, X.e21 * cu23 * phid⟩ ∧
    z12 = ⟨yd12 * phid, 0⟩ ∧ 0 < yd12 * phid ∧
    z23 = ⟨yd23 * phid, 0⟩ ∧ 0 < yd23 * phid := by
  have hX : X = PlaneEndo.multJ X.e21 :=
    (holomorphic_definite_cp_parity a b inst.real_structure X inst.holomorphic).2 inst.cp_odd
  have h11 : X.e11 = 0 := by rw [hX]; rfl
  obtain ⟨hw12, hw23⟩ := inst.up_hops
  obtain ⟨hz12, hz23⟩ := inst.down_hops
  have hp := inst.phid_pos
  refine ⟨?_, mul_pos inst.oriented_nonzero hp, ?_, hz12, mul_pos inst.yd_pos.1 hp, hz23,
    mul_pos inst.yd_pos.2 hp⟩
  · rw [hw12, h11]; ext <;> simp [CkmGauss.mul]; ring
  · rw [hw23, h11]; ext <;> simp [CkmGauss.mul]; ring

/-- Consistency witness (not an instance): `σ = (1, 0; 0, -1)`, `X = J`, `c^u = (1, 1)`,
`y^d = (2, 3)`, `φ_d = 1`, i.e. the Hodge sub-case point of
`complexSkewCayley_hodge_subcase_consistent_int`. -/
theorem cpOddHolomorphicCouplingMap_consistent_int :
    CpOddHolomorphicCouplingMap (R := ℤ) 1 0 (PlaneEndo.multJ 1) 1 1 2 3 1
      ⟨0, 1⟩ ⟨0, 1⟩ ⟨2, 0⟩ ⟨3, 0⟩ :=
  { real_structure := by norm_num
    holomorphic := by ext <;> simp [PlaneEndo.comp, PlaneEndo.multJ, PlaneEndo.hodgeJ]
    cp_odd := by
      ext <;> simp [PlaneEndo.comp, PlaneEndo.multJ, PlaneEndo.reflection, PlaneEndo.neg]
    oriented_nonzero := by simp [PlaneEndo.multJ]
    phid_pos := by norm_num
    yd_pos := by norm_num
    up_hops := by constructor <;> ext <;> simp [CkmGauss.mul, PlaneEndo.multJ]
    down_hops := by constructor <;> ext <;> simp }

/-! ## §11. Why CP-odd? The orientation character

`Aut^±(Bring) = S₅ × ⟨σ⟩` (holomorphic and antiholomorphic automorphisms; `σ` complex conjugation,
central because Bring's equations are real and `S₅`-symmetric). On the `S₅`-equivariant
holomorphic maps `p + r J` of the multiplicity plane, `σ` acts by conjugation `X ↦ σ X σ`. A map
invariant under all of `Aut^±(Bring)` is CP-even, hence a scalar, hence gives no CP violation. A
CP-odd map is exactly one that changes sign under `σ`: it carries the orientation character
`Aut^±(Bring) → {±1}`. So a Bring reason for the premise must make the down→up map an
orientation-odd (pseudo-scalar) datum; `Aut^±(Bring)`-invariance alone forbids it. -/

namespace PlaneEndo

variable {R : Type*} [CommRing R]

theorem comp_assoc (X Y Z : PlaneEndo R) : comp (comp X Y) Z = comp X (comp Y Z) := by
  ext <;> simp [comp] <;> ring

theorem comp_neg (X Y : PlaneEndo R) : comp X (neg Y) = neg (comp X Y) := by
  ext <;> simp [comp, neg] <;> ring

theorem one_comp (X : PlaneEndo R) : comp (scalar 1) X = X := by
  ext <;> simp [comp, scalar]

end PlaneEndo

open PlaneEndo in
/-- The real structure is an involution (standard). -/
theorem reflection_sq {R : Type*} [CommRing R] (a b : R) (hab : a * a + b * b = 1) :
    comp (reflection a b) (reflection a b) = scalar 1 := by
  ext <;> simp [comp, reflection, scalar] <;>
    first | linear_combination hab | ring

open PlaneEndo in
/-- **CP parity = parity under conjugation by `σ` (standard).** For the involution `σ`,
`X σ = -σ X` iff `σ X σ = -X`, and `X σ = σ X` iff `σ X σ = X`. -/
theorem cp_parity_iff_conj {R : Type*} [CommRing R] (a b : R) (hab : a * a + b * b = 1)
    (X : PlaneEndo R) :
    (comp X (reflection a b) = neg (comp (reflection a b) X) ↔
      comp (reflection a b) (comp X (reflection a b)) = neg X) ∧
    (comp X (reflection a b) = comp (reflection a b) X ↔
      comp (reflection a b) (comp X (reflection a b)) = X) := by
  have hσ : comp (reflection a b) (reflection a b) = scalar 1 := reflection_sq a b hab
  have hss : ∀ Y : PlaneEndo R, comp (reflection a b) (comp (reflection a b) Y) = Y := fun Y => by
    rw [← comp_assoc, hσ, one_comp]
  refine ⟨⟨fun h => ?_, fun h => ?_⟩, ⟨fun h => ?_, fun h => ?_⟩⟩
  · rw [h, comp_neg, hss]
  · have := congrArg (comp (reflection a b)) h
    rw [hss, comp_neg] at this
    exact this
  · rw [h, hss]
  · have := congrArg (comp (reflection a b)) h
    rw [hss] at this
    exact this

open PlaneEndo in
/-- **`Aut^±`-invariance forbids the CP-odd map (standard, with R9).** A holomorphic map of the
multiplicity plane invariant under conjugation by the real structure is a scalar, and if it is also
CP-odd it is zero. So a non-zero CP-odd coupling map is never `σ`-invariant: it carries the
orientation character. -/
theorem sigma_invariant_holomorphic_is_scalar {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (a b : R) (hab : a * a + b * b = 1) (X : PlaneEndo R)
    (hJ : comp X hodgeJ = comp hodgeJ X)
    (hinv : comp (reflection a b) (comp X (reflection a b)) = X) :
    X = scalar X.e11 ∧
      (comp X (reflection a b) = neg (comp (reflection a b) X) → X = scalar 0) := by
  have heven : comp X (reflection a b) = comp (reflection a b) X :=
    ((cp_parity_iff_conj a b hab X).2).2 hinv
  have hsc : X = scalar X.e11 := (holomorphic_definite_cp_parity a b hab X hJ).1 heven
  refine ⟨hsc, fun hodd => ?_⟩
  have hmj : X = multJ X.e21 := (holomorphic_definite_cp_parity a b hab X hJ).2 hodd
  have h11 : X.e11 = 0 := by rw [hmj]; rfl
  rw [hsc, h11]

/-! ## §12. `[Conditional]` the orientation-odd up/down flip (zero instances)

Owner card 2026-12-18 19:52Z ("Orientation-odd flip premise"): the remaining premise of
`conj:ckm-hodge-dual-coupling` is that the up/down flip acts on `H¹(Bring)` orientation-oddly, i.e.
it carries the orientation character of `Aut^±(Bring) = S₅ × ⟨c⟩`. On the multiplicity plane the
orientation reversal `c` is the reflection `σ`, and "carries the orientation character" means
`σ X σ = -X`. Its `±1`-eigenlines are the two copies `[2,1,1,1]^±` of `H¹`
(`prop:hypercharge-sign-is-bring-orientation`), and an orientation-odd `X` exchanges them
(`orientation_odd_exchanges_copies`). Orientation-oddness alone does not make `X` holomorphic
(`X = r J + s σ J`), so holomorphy and non-vanishing stay explicit fields. -/

open PlaneEndo in
/-- **Orientation-odd maps exchange the two copies (standard).** Let `σ = (a, b; b, -a)` with
`a² + b² = 1` and `σ X σ = -X`. If `v = (v₁, v₂)` lies on the `σ = +1` line (the `[2,1,1,1]^+`
copy), then `X v = (u₁, u₂)` lies on the `σ = -1` line (the `[2,1,1,1]^-` copy), and conversely. -/
theorem orientation_odd_exchanges_copies {R : Type*} [CommRing R] (a b : R)
    (hab : a * a + b * b = 1) (X : PlaneEndo R)
    (hodd : comp (reflection a b) (comp X (reflection a b)) = neg X) (v1 v2 : R) :
    (a * v1 + b * v2 = v1 → b * v1 - a * v2 = v2 →
      a * (X.e11 * v1 + X.e12 * v2) + b * (X.e21 * v1 + X.e22 * v2) =
          -(X.e11 * v1 + X.e12 * v2) ∧
      b * (X.e11 * v1 + X.e12 * v2) - a * (X.e21 * v1 + X.e22 * v2) =
          -(X.e21 * v1 + X.e22 * v2)) ∧
    (a * v1 + b * v2 = -v1 → b * v1 - a * v2 = -v2 →
      a * (X.e11 * v1 + X.e12 * v2) + b * (X.e21 * v1 + X.e22 * v2) =
          X.e11 * v1 + X.e12 * v2 ∧
      b * (X.e11 * v1 + X.e12 * v2) - a * (X.e21 * v1 + X.e22 * v2) =
          X.e21 * v1 + X.e22 * v2) := by
  have hcomm : comp X (reflection a b) = neg (comp (reflection a b) X) :=
    ((cp_parity_iff_conj a b hab X).1).2 hodd
  obtain ⟨x11, x12, x21, x22⟩ := X
  simp only [comp, reflection, neg, PlaneEndo.mk.injEq] at hcomm
  obtain ⟨g1, g2, g3, g4⟩ := hcomm
  refine ⟨fun h1 h2 => ⟨?_, ?_⟩, fun h1 h2 => ⟨?_, ?_⟩⟩
  · linear_combination (-x11) * h1 + (-x12) * h2 + v1 * g1 + v2 * g2
  · linear_combination (-x21) * h1 + (-x22) * h2 + v1 * g3 + v2 * g4
  · linear_combination (-x11) * h1 + (-x12) * h2 + v1 * g1 + v2 * g2
  · linear_combination (-x21) * h1 + (-x22) * h2 + v1 * g3 + v2 * g4

/-- **Flipping the orientation bit negates the plaquette (standard).** Replacing the Hodge-dual
up couplings `i a_u, i c_u` by their orientation-reversed images `-i a_u, -i c_u` (`r J ↦ -r J`,
the conjugation by `σ`) negates the Jarlskog plaquette. So the sign of CP violation is the
orientation bit of the coupling map. -/
theorem plaquette_odd_under_orientation_flip {R : Type*} [CommRing R] (au cu ad cd : R) :
    jarlskogPlaquette1122 (ckmTwoSectorNumer ⟨0, -au⟩ ⟨0, -cu⟩ ⟨ad, 0⟩ ⟨cd, 0⟩) =
      - jarlskogPlaquette1122 (ckmTwoSectorNumer ⟨0, au⟩ ⟨0, cu⟩ ⟨ad, 0⟩ ⟨cd, 0⟩) := by
  dsimp [jarlskogPlaquette1122, ckmTwoSectorNumer, cayleySectorNumer, CkmMat3.mul,
    CkmMat3.sum3, CkmMat3.conjTranspose, CkmGauss.mul, CkmGauss.conj, CkmGauss.add,
    CkmGauss.ofReal, CkmGauss.scaleReal, CkmGauss.normSq]
  ring

/-- **`[Conditional]` `OrientationOddFlipPremise` (zero instances).** The map `X` taking the down
coupling to the up coupling (the up/down flip on the multiplicity plane of `H¹(Bring)`) carries the
orientation character, `σ X σ = -X`; it is holomorphic and non-zero (oriented so that `a_u > 0`);
the down data and the hop shapes are as in `CpOddHolomorphicCouplingMap`. -/
class OrientationOddFlipPremise {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (a b : R) (X : PlaneEndo R) (cu12 cu23 yd12 yd23 phid : R)
    (w12 w23 z12 z23 : CkmGauss R) : Prop where
  real_structure : a * a + b * b = 1
  orientation_odd : PlaneEndo.comp (PlaneEndo.reflection a b)
    (PlaneEndo.comp X (PlaneEndo.reflection a b)) = PlaneEndo.neg X
  holomorphic : PlaneEndo.comp X PlaneEndo.hodgeJ = PlaneEndo.comp PlaneEndo.hodgeJ X
  oriented_nonzero : 0 < X.e21 * cu12
  phid_pos : 0 < phid
  yd_pos : 0 < yd12 ∧ 0 < yd23
  up_hops : w12 = CkmGauss.mul ⟨X.e11, X.e21⟩ ⟨cu12 * phid, 0⟩ ∧
    w23 = CkmGauss.mul ⟨X.e11, X.e21⟩ ⟨cu23 * phid, 0⟩
  down_hops : z12 = ⟨yd12 * phid, 0⟩ ∧ z23 = ⟨yd23 * phid, 0⟩

/-- **The orientation-odd flip is the CP-odd coupling map (equivalence).** With the same data,
`OrientationOddFlipPremise` holds iff `CpOddHolomorphicCouplingMap` holds (`cp_parity_iff_conj`). -/
theorem orientationOddFlip_iff_cpOddCouplingMap {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (a b : R) (X : PlaneEndo R) (cu12 cu23 yd12 yd23 phid : R)
    (w12 w23 z12 z23 : CkmGauss R) :
    OrientationOddFlipPremise a b X cu12 cu23 yd12 yd23 phid w12 w23 z12 z23 ↔
      CpOddHolomorphicCouplingMap a b X cu12 cu23 yd12 yd23 phid w12 w23 z12 z23 := by
  constructor
  · intro h
    exact
      { real_structure := h.real_structure
        holomorphic := h.holomorphic
        cp_odd := ((cp_parity_iff_conj a b h.real_structure X).1).2 h.orientation_odd
        oriented_nonzero := h.oriented_nonzero
        phid_pos := h.phid_pos
        yd_pos := h.yd_pos
        up_hops := h.up_hops
        down_hops := h.down_hops }
  · intro h
    exact
      { real_structure := h.real_structure
        orientation_odd := ((cp_parity_iff_conj a b h.real_structure X).1).1 h.cp_odd
        holomorphic := h.holomorphic
        oriented_nonzero := h.oriented_nonzero
        phid_pos := h.phid_pos
        yd_pos := h.yd_pos
        up_hops := h.up_hops
        down_hops := h.down_hops }

/-- **Orientation-odd flip ⇒ Hodge dual and the CKM phase.** Under `OrientationOddFlipPremise`,
`X = r J` and `w₁₂ = i a_u`, `w₂₃ = i c_u` with `a_u > 0`, and the down hops are positive reals. -/
theorem orientation_odd_flip_gives_phase_shape {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (a b : R) (X : PlaneEndo R) (cu12 cu23 yd12 yd23 phid : R)
    (w12 w23 z12 z23 : CkmGauss R)
    [inst : OrientationOddFlipPremise a b X cu12 cu23 yd12 yd23 phid w12 w23 z12 z23] :
    X = PlaneEndo.multJ X.e21 ∧
    w12 = ⟨0, X.e21 * cu12 * phid⟩ ∧ 0 < X.e21 * cu12 * phid ∧
    w23 = ⟨0, X.e21 * cu23 * phid⟩ ∧
    z12 = ⟨yd12 * phid, 0⟩ ∧ 0 < yd12 * phid ∧
    z23 = ⟨yd23 * phid, 0⟩ ∧ 0 < yd23 * phid := by
  have hc : CpOddHolomorphicCouplingMap a b X cu12 cu23 yd12 yd23 phid w12 w23 z12 z23 :=
    (orientationOddFlip_iff_cpOddCouplingMap a b X cu12 cu23 yd12 yd23 phid w12 w23 z12 z23).1
      inst
  exact ⟨(holomorphic_definite_cp_parity a b hc.real_structure X hc.holomorphic).2 hc.cp_odd,
    cp_odd_coupling_map_gives_phase_shape a b X cu12 cu23 yd12 yd23 phid w12 w23 z12 z23⟩

/-- **Holomorphy is needed (standard).** `σ J` is orientation-odd and non-zero but not
holomorphic: it anticommutes with `J`. So the orientation character alone does not give a
holomorphic coupling map. -/
theorem orientation_odd_not_holomorphic_example {R : Type*} [CommRing R] [Nontrivial R] :
    PlaneEndo.comp (PlaneEndo.reflection (1 : R) 0)
        (PlaneEndo.comp (PlaneEndo.comp (PlaneEndo.reflection 1 0) PlaneEndo.hodgeJ)
          (PlaneEndo.reflection 1 0)) =
      PlaneEndo.neg (PlaneEndo.comp (PlaneEndo.reflection 1 0) PlaneEndo.hodgeJ) ∧
    PlaneEndo.comp (PlaneEndo.comp (PlaneEndo.reflection (1 : R) 0) PlaneEndo.hodgeJ)
        PlaneEndo.hodgeJ =
      PlaneEndo.neg (PlaneEndo.comp PlaneEndo.hodgeJ
        (PlaneEndo.comp (PlaneEndo.reflection 1 0) PlaneEndo.hodgeJ)) ∧
    PlaneEndo.comp (PlaneEndo.reflection (1 : R) 0) PlaneEndo.hodgeJ ≠ PlaneEndo.scalar 0 := by
  refine ⟨?_, ?_, ?_⟩
  · ext <;> simp [PlaneEndo.comp, PlaneEndo.reflection, PlaneEndo.hodgeJ, PlaneEndo.neg]
  · ext <;> simp [PlaneEndo.comp, PlaneEndo.reflection, PlaneEndo.hodgeJ, PlaneEndo.neg]
  · intro h
    have := congrArg PlaneEndo.e12 h
    simp [PlaneEndo.comp, PlaneEndo.reflection, PlaneEndo.hodgeJ, PlaneEndo.scalar] at this

/-! ## §13. The orientation character inside the rank-two vacuum ring

Owner card 2026-12-18 20:19Z ("Seek covariance in vacuum ring"). At fibre rank two the vacuum ring
`A_E = R⟨x, y⟩/(Σ E_ij x_i x_j)` is the quantum plane, with duality matrix `E_s = (0, 1; -s, 0)`
(`s = q⁻¹` in the standard form of `prop:transcription-fibre-rank-two`). A linear map `X` of the fibre
`τ(V) ≅ R²` pulls `τ(coev)` back to `Xᵀ E X`. Reversing the orientation of the cup turns `τ(coev)` into
its transpose (`A_{Eᵀ} = A_E^op`, the mirror `q ↦ q⁻¹`). So the orientation character of `X` is
intrinsic: `+1` if `Xᵀ E X` is a multiple of `E` (an automorphism of the vacuum ring), `-1` if it is a
multiple of `Eᵀ` (an isomorphism onto the mirror). Results:

* `hodgeJ_mirrors_coev`: the rotation `J` sends `E_s` to `-E_sᵀ` for every `s`: `J` is a mirror map.
* `holomorphic_vacuum_morphism_dichotomy`: for `0 < s ≠ 1`, a map `p + r J` that is an automorphism has
  `r = 0`, and one that is a mirror map has `p = 0`. So a holomorphic morphism of the quantum vacuum
  ring has a definite orientation character, and it is a scalar (even) or `r J` (odd).
* `classical_point_mixes`: at `s = 1` the map `1 + J` is an automorphism up to the scalar `2`, so the
  dichotomy needs `q ≠ ±1`.

This matches the literature on the quantum plane: for `q ≠ ±1` its automorphisms are the diagonal
torus (Alev–Chamarie 1992), and swapping the generators identifies it with the `q⁻¹` plane. -/

namespace PlaneEndo

variable {R : Type*} [CommRing R]

/-- Transpose. -/
def transpose (X : PlaneEndo R) : PlaneEndo R := ⟨X.e11, X.e21, X.e12, X.e22⟩

/-- The rank-two duality matrix `E_s = (0, 1; -s, 0)` of the quantum vacuum ring. -/
def vacuumE (s : R) : PlaneEndo R := ⟨0, 1, -s, 0⟩

/-- The pull-back `Xᵀ E X` of the duality matrix. -/
def pullback (X E : PlaneEndo R) : PlaneEndo R := comp (transpose X) (comp E X)

/-- `λ E`. -/
def smul (c : R) (X : PlaneEndo R) : PlaneEndo R := ⟨c * X.e11, c * X.e12, c * X.e21, c * X.e22⟩

end PlaneEndo

open PlaneEndo in
/-- **`J` is a mirror map (standard).** For every `s`, `Jᵀ E_s J = -E_sᵀ`. -/
theorem hodgeJ_mirrors_coev {R : Type*} [CommRing R] (s : R) :
    pullback hodgeJ (vacuumE s) = neg (transpose (vacuumE s)) := by
  ext <;> simp [pullback, transpose, comp, hodgeJ, vacuumE, neg]

open PlaneEndo in
/-- **Holomorphic morphisms of the quantum vacuum ring have a definite orientation character.**
For `0 < s`, `s ≠ 1`, and `X = p + r J`: if `Xᵀ E_s X = λ E_s` then `r = 0`, and if
`Xᵀ E_s X = μ E_sᵀ` then `p = 0`. -/
theorem holomorphic_vacuum_morphism_dichotomy {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (s p r : R) (hs : 0 < s) (hs1 : s ≠ 1) :
    (∀ c : R, pullback ⟨p, -r, r, p⟩ (vacuumE s) = smul c (vacuumE s) → r = 0) ∧
    (∀ c : R, pullback ⟨p, -r, r, p⟩ (vacuumE s) = smul c (transpose (vacuumE s)) → p = 0) := by
  have hss : s * s - 1 ≠ 0 := by
    intro h
    have h' : (s - 1) * (s + 1) = 0 := by linear_combination h
    rcases mul_eq_zero.mp h' with h1 | h1
    · exact hs1 (by linear_combination h1)
    · linarith
  constructor
  · intro c h
    simp only [pullback, transpose, comp, vacuumE, smul, PlaneEndo.mk.injEq] at h
    obtain ⟨-, h12, h21, -⟩ := h
    have key : (r * r) * (s * s - 1) = 0 := by linear_combination h21 + s * h12
    rcases mul_eq_zero.mp key with h0 | h0
    · exact mul_self_eq_zero.mp h0
    · exact absurd h0 hss
  · intro c h
    simp only [pullback, transpose, comp, vacuumE, smul, PlaneEndo.mk.injEq] at h
    obtain ⟨-, h12, h21, -⟩ := h
    have key : (p * p) * (s * s - 1) = 0 := by linear_combination (-1 : R) * h12 - s * h21
    rcases mul_eq_zero.mp key with h0 | h0
    · exact mul_self_eq_zero.mp h0
    · exact absurd h0 hss

open PlaneEndo in
/-- **At the classical point the dichotomy fails (standard).** At `s = 1`, `1 + J` pulls `E_1` back
to `2 E_1`: a holomorphic automorphism with both parts non-zero. -/
theorem classical_point_mixes {R : Type*} [CommRing R] :
    pullback (⟨1, -1, 1, 1⟩ : PlaneEndo R) (vacuumE 1) = smul 2 (vacuumE 1) := by
  ext <;> simp [pullback, transpose, comp, vacuumE, smul] <;> ring

/-! ## §14. The coupling premise stated in the rank-two vacuum algebra

Owner card 2026-12-18 20:56:57Z ("Restate over the vacuum ring"). `conj:ckm-hodge-dual-coupling` is
restated in the rank-two vacuum algebra `Vac(V) = R⟨τ(V)⟩/(τ(coev))` (the quantum plane with duality
matrix `E_s`; owner naming ruling 2026-12-18 19:15Z). The premise is that the down→up coupling `X`
is a holomorphic map of the fibre `τ(V)` that carries `Vac(V)` onto its orientation reversal:
`Xᵀ E_s X = μ E_sᵀ` for some `μ`. For `q ≠ ±1` (here `0 < s ≠ 1`) this implies
`OrientationOddFlipPremise` (`vacuumMirrorCoupling_gives_orientationOddFlip`, via
`holomorphic_vacuum_morphism_dichotomy`), and conversely
(`orientationOddFlip_gives_vacuumMirrorCoupling`). The implication still needs data that the vacuum
algebra does not carry; they are explicit fields:

* `real_structure`: the reflection `σ = (a, b; b, -a)`, `a² + b² = 1`. It is the real structure of the
  `S₅`-multiplicity plane of `H¹(Bring)`; identifying the fibre with that plane is the stated
  interpretation step (bridge 2 of the 2026-12-18 audit §6f).
* the orientation, positivity and hop data, as in `OrientationOddFlipPremise`. -/

/-- **`[Conditional]` `VacuumMirrorCouplingPremise` (zero instances).** The down→up coupling `X` is a
holomorphic map of the rank-two fibre (`X J = J X`) that carries the vacuum algebra onto its
orientation reversal (`Xᵀ E_s X = μ E_sᵀ`), at a deformed point `0 < s ≠ 1` (`q ≠ ±1`). The real
structure, orientation, positivity and hop data are explicit fields. -/
class VacuumMirrorCouplingPremise {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (s a b : R) (X : PlaneEndo R) (cu12 cu23 yd12 yd23 phid : R)
    (w12 w23 z12 z23 : CkmGauss R) : Prop where
  deformed : 0 < s ∧ s ≠ 1
  holomorphic : PlaneEndo.comp X PlaneEndo.hodgeJ = PlaneEndo.comp PlaneEndo.hodgeJ X
  mirror : ∃ μ : R, PlaneEndo.pullback X (PlaneEndo.vacuumE s) =
    PlaneEndo.smul μ (PlaneEndo.transpose (PlaneEndo.vacuumE s))
  real_structure : a * a + b * b = 1
  oriented_nonzero : 0 < X.e21 * cu12
  phid_pos : 0 < phid
  yd_pos : 0 < yd12 ∧ 0 < yd23
  up_hops : w12 = CkmGauss.mul ⟨X.e11, X.e21⟩ ⟨cu12 * phid, 0⟩ ∧
    w23 = CkmGauss.mul ⟨X.e11, X.e21⟩ ⟨cu23 * phid, 0⟩
  down_hops : z12 = ⟨yd12 * phid, 0⟩ ∧ z23 = ⟨yd23 * phid, 0⟩

/-- A map commuting with `J` has the form `p + r J`. -/
theorem holomorphic_eq_mk {R : Type*} [CommRing R] (X : PlaneEndo R)
    (h : PlaneEndo.comp X PlaneEndo.hodgeJ = PlaneEndo.comp PlaneEndo.hodgeJ X) :
    X = ⟨X.e11, -X.e21, X.e21, X.e11⟩ := by
  simp only [PlaneEndo.comp, PlaneEndo.hodgeJ, PlaneEndo.mk.injEq] at h
  obtain ⟨h11, h12, -, -⟩ := h
  ext
  · rfl
  · linear_combination h11
  · rfl
  · linear_combination h12

/-- `r J` is orientation-odd for every real structure `σ = (a, b; b, -a)`. -/
theorem multJ_orientation_odd {R : Type*} [CommRing R] (a b r : R) (hab : a * a + b * b = 1) :
    PlaneEndo.comp (PlaneEndo.reflection a b)
      (PlaneEndo.comp (PlaneEndo.multJ r) (PlaneEndo.reflection a b)) =
      PlaneEndo.neg (PlaneEndo.multJ r) := by
  ext <;> simp only [PlaneEndo.comp, PlaneEndo.reflection, PlaneEndo.multJ, PlaneEndo.neg] <;>
    first | linear_combination r * hab | linear_combination (-r) * hab | ring

/-- **The vacuum-algebra premise implies the orientation-odd flip premise (`q ≠ ±1`).** A holomorphic
`X` carrying `Vac(V)` onto its orientation reversal is `r J` (`holomorphic_vacuum_morphism_dichotomy`),
and `r J` is orientation-odd for the real structure `σ`. -/
theorem vacuumMirrorCoupling_gives_orientationOddFlip {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (s a b : R) (X : PlaneEndo R) (cu12 cu23 yd12 yd23 phid : R)
    (w12 w23 z12 z23 : CkmGauss R)
    [h : VacuumMirrorCouplingPremise s a b X cu12 cu23 yd12 yd23 phid w12 w23 z12 z23] :
    OrientationOddFlipPremise a b X cu12 cu23 yd12 yd23 phid w12 w23 z12 z23 := by
  have hX := holomorphic_eq_mk X h.holomorphic
  obtain ⟨μ, hμ⟩ := h.mirror
  have hp : X.e11 = 0 := by
    refine (holomorphic_vacuum_morphism_dichotomy s X.e11 X.e21 h.deformed.1 h.deformed.2).2 μ ?_
    rw [← hX]
    exact hμ
  have hJ : X = PlaneEndo.multJ X.e21 := by
    rw [hX]
    ext <;> simp [PlaneEndo.multJ, hp]
  exact
    { real_structure := h.real_structure
      orientation_odd := by
        rw [hJ]
        exact multJ_orientation_odd a b X.e21 h.real_structure
      holomorphic := h.holomorphic
      oriented_nonzero := h.oriented_nonzero
      phid_pos := h.phid_pos
      yd_pos := h.yd_pos
      up_hops := h.up_hops
      down_hops := h.down_hops }

/-- **Converse.** At a deformed point `0 < s ≠ 1`, `OrientationOddFlipPremise` gives the
vacuum-algebra premise: `X = r J` and `(r J)ᵀ E_s (r J) = -r² E_sᵀ`. So the two premises are
equivalent for `q ≠ ±1`. -/
theorem orientationOddFlip_gives_vacuumMirrorCoupling {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (s a b : R) (hs : 0 < s ∧ s ≠ 1) (X : PlaneEndo R)
    (cu12 cu23 yd12 yd23 phid : R) (w12 w23 z12 z23 : CkmGauss R)
    [h : OrientationOddFlipPremise a b X cu12 cu23 yd12 yd23 phid w12 w23 z12 z23] :
    VacuumMirrorCouplingPremise s a b X cu12 cu23 yd12 yd23 phid w12 w23 z12 z23 := by
  have hJ : X = PlaneEndo.multJ X.e21 :=
    (orientation_odd_flip_gives_phase_shape a b X cu12 cu23 yd12 yd23 phid w12 w23 z12 z23).1
  exact
    { deformed := hs
      holomorphic := h.holomorphic
      mirror := by
        refine ⟨-(X.e21 * X.e21), ?_⟩
        rw [hJ]
        ext <;> simp [PlaneEndo.pullback, PlaneEndo.transpose, PlaneEndo.comp,
          PlaneEndo.vacuumE, PlaneEndo.smul, PlaneEndo.multJ]
        all_goals ring
      real_structure := h.real_structure
      oriented_nonzero := h.oriented_nonzero
      phid_pos := h.phid_pos
      yd_pos := h.yd_pos
      up_hops := h.up_hops
      down_hops := h.down_hops }

/-- **Vacuum-algebra premise ⇒ the CKM phase shape.** Under `VacuumMirrorCouplingPremise`, `X = r J`,
`w₁₂ = i a_u`, `w₂₃ = i c_u` with `a_u > 0`, and the down hops are positive reals. -/
theorem vacuum_mirror_coupling_gives_phase_shape {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (s a b : R) (X : PlaneEndo R) (cu12 cu23 yd12 yd23 phid : R)
    (w12 w23 z12 z23 : CkmGauss R)
    [VacuumMirrorCouplingPremise s a b X cu12 cu23 yd12 yd23 phid w12 w23 z12 z23] :
    X = PlaneEndo.multJ X.e21 ∧
    w12 = ⟨0, X.e21 * cu12 * phid⟩ ∧ 0 < X.e21 * cu12 * phid ∧
    w23 = ⟨0, X.e21 * cu23 * phid⟩ ∧
    z12 = ⟨yd12 * phid, 0⟩ ∧ 0 < yd12 * phid ∧
    z23 = ⟨yd23 * phid, 0⟩ ∧ 0 < yd23 * phid := by
  haveI := vacuumMirrorCoupling_gives_orientationOddFlip s a b X cu12 cu23 yd12 yd23 phid
    w12 w23 z12 z23
  exact orientation_odd_flip_gives_phase_shape a b X cu12 cu23 yd12 yd23 phid w12 w23 z12 z23

/-- Consistency witness (not an instance): `s = 2`, `σ = (1, 0; 0, -1)`, `X = J`, `c^u = (1, 1)`,
`y^d = (2, 3)`, `φ_d = 1`; `Jᵀ E_2 J = -E_2ᵀ`. -/
theorem vacuumMirrorCouplingPremise_consistent_int :
    VacuumMirrorCouplingPremise (R := ℤ) 2 1 0 (PlaneEndo.multJ 1) 1 1 2 3 1
      ⟨0, 1⟩ ⟨0, 1⟩ ⟨2, 0⟩ ⟨3, 0⟩ :=
  { deformed := by norm_num
    holomorphic := by ext <;> simp [PlaneEndo.comp, PlaneEndo.multJ, PlaneEndo.hodgeJ]
    mirror := ⟨-1, by
      ext <;> simp [PlaneEndo.pullback, PlaneEndo.transpose, PlaneEndo.comp, PlaneEndo.vacuumE,
        PlaneEndo.smul, PlaneEndo.multJ]⟩
    real_structure := by norm_num
    oriented_nonzero := by simp [PlaneEndo.multJ]
    phid_pos := by norm_num
    yd_pos := by norm_num
    up_hops := by constructor <;> ext <;> simp [CkmGauss.mul, PlaneEndo.multJ]
    down_hops := by constructor <;> ext <;> simp }

end QOU.StandardModel.CkmCyclicSelectionRuleTexture
