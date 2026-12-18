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

Ring-first: no `ℝ`, no `ℂ`, no `Field`, no `sorry`, no axioms beyond Lean's core three.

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

end QOU.StandardModel.CkmCyclicSelectionRuleTexture
