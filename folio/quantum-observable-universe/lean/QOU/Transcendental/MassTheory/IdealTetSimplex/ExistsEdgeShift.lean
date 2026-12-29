/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.EdgeShift
import QOU.Core.IdealGluingFree
import QOU.Transcendental.MassTheory.IdealGluingDeveloped.VtxNeZero
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedVertexData
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# Ideal tetrahedra as simplices: `exists_edge_shift`

One archimedean statement per module; the overview is in
`QOU.Transcendental.MassTheory.IdealTetSimplex`.

Archimedean step: T3 `exists_edge_shift`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Finset QOU.Core.PlacedTetSides QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.EdgeShift
open QOU.Core.MobiusDivisionRing QOU.Core.EdgeCycleDevelop QOU.Core.IdealGluingFree
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **Shifts of the edges of a placed gluing.** A face pairing scales the vertex vectors by numbers `d`. Round an
edge these cancel, because the holonomy is the identity. So the edges have shifts `S` that a face pairing
changes by the difference of the logarithms of `|d|²` at the two ends. No condition at the cusps is needed. -/
theorem exists_edge_shift {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) (hC : D.EdgeConditions) :
    ∃ (S : Fin n → Fin 4 → Fin 4 → ℝ) (d : Fin n → Fin 4 → Fin 4 → ℂ), (∀ i m u, S i u m = -S i m u) ∧
      (∀ i k m, m ≠ k → d i k m ≠ 0 ∧
        linSL (D.pair i k) (D.vtx (i, m)) = d i k m • D.vtx ((D.partner i k).1, D.perm i k m)) ∧
      ∀ i k m u, m ≠ k → u ≠ k → S (D.partner i k).1 (D.perm i k m) (D.perm i k u) =
        S i m u + (Real.log (Complex.normSq (d i k m)) - Real.log (Complex.normSq (d i k u))) := by
  have hwf := hC.wellFormed
  have hv := vtx_ne_zero D hC
  have hone : ∀ (c : Fin n × Fin 4) (z : ℂ), D.vtx c = z • D.vtx c → z = 1 := fun c z h => by
    have h1 : (1 - z) • D.vtx c = 0 := by rw [sub_smul, one_smul, ← h, sub_self]
    exact (sub_eq_zero.1 ((eq_zero_or_eq_zero_of_smul_eq_zero h1).resolve_right (hv c))).symm
  obtain ⟨hpv, -, -⟩ := D.placed_vertex_data hC
  have hpv' : ∀ i k m, m ≠ k → ∃ z : ℂ, z ≠ 0 ∧
      linSL (D.pair i k) (D.vtx (i, m)) = z • D.vtx ((D.partner i k).1, D.perm i k m) := fun i k m hm =>
    let ⟨z, h1, h2, _⟩ := hpv i k m hm; ⟨z, h1, h2⟩
  choose! d hd0 hd using hpv'
  let a : Fin n → Fin 4 → Fin 4 → ℝ := fun i k m => Real.log (Complex.normSq (d i k m))
  -- crossing back
  have ha : ∀ i k m, m ≠ k → a (D.partner i k).1 (D.perm i k k) (D.perm i k m) = -a i k m := by
    intro i k m hm
    have hm' : D.perm i k m ≠ D.perm i k k := fun e => hm (perm_injective hwf i k e)
    have h1 := hd (D.partner i k).1 _ _ hm'
    have h3 : D.perm (D.partner i k).1 (D.perm i k k) (D.perm i k m) = m := by
      rw [hwf.2.2.1 i k]; exact hwf.2.2.2.1 i k m
    have h4 : D.partner (D.partner i k).1 (D.perm i k k) = (i, k) := by
      rw [hwf.2.2.1 i k]; exact hwf.2.1 i k
    have h5 : D.pair (D.partner i k).1 (D.perm i k k) = (D.pair i k)⁻¹ := by
      rw [hwf.2.2.1 i k]; exact hC.pair_partner i k
    rw [h3, h4, h5] at h1
    have h6 := hone (i, m) (d i k m * d (D.partner i k).1 (D.perm i k k) (D.perm i k m)) (by
      conv_lhs => rw [← linSL_inv_linSL (D.pair i k) (D.vtx (i, m)), hd i k m hm, linSL_smul, h1, smul_smul])
    have h7 := congrArg (fun z => Real.log (Complex.normSq z)) h6
    simp only [map_mul, map_one, Real.log_one] at h7
    rw [Real.log_mul (Complex.normSq_pos.2 (hd0 i k m hm)).ne' (Complex.normSq_pos.2 (hd0 _ _ _ hm')).ne'] at h7
    exact eq_neg_of_add_eq_zero_right h7
  -- the scale along a walk round an edge
  have hwalk : ∀ (e : EndFlag n → Fin 4), (∀ y, e (nextEnd D.toGluing y) = D.perm y.1 y.2.1 (e y)) →
      (∀ y, Proper y → e y ≠ y.2.1) → ∀ (x : EndFlag n), Proper x → ∀ N, ∃ z : ℂ, z ≠ 0 ∧
        linSL (cycleHol D.toGluing D.pairF (x.1, x.2.1, x.2.2.1) N)⁻¹ (D.vtx (x.1, e x)) =
          z • D.vtx (((nextEnd D.toGluing)^[N] x).1, e ((nextEnd D.toGluing)^[N] x)) ∧
        Real.log (Complex.normSq z) = orbitSum (nextEnd D.toGluing) (fun y => a y.1 y.2.1 (e y)) N x ∧
        Proper ((nextEnd D.toGluing)^[N] x) ∧
        D.toGluing.next^[N] (x.1, x.2.1, x.2.2.1) = (((nextEnd D.toGluing)^[N] x).1,
          ((nextEnd D.toGluing)^[N] x).2.1, ((nextEnd D.toGluing)^[N] x).2.2.1) := by
    intro e he hne x hx N
    induction N with
    | zero => exact ⟨1, one_ne_zero, by simp [cycleHol_zero, linSL_one], by simp [orbitSum], hx, rfl⟩
    | succ N ih =>
      obtain ⟨z, hz, h1, h2, h3, h4⟩ := ih
      set y := (nextEnd D.toGluing)^[N] x with hy
      have hye := hne y h3
      have hs : (nextEnd D.toGluing)^[N + 1] x = nextEnd D.toGluing y := Function.iterate_succ_apply' _ _ _
      refine ⟨z * d y.1 y.2.1 (e y), mul_ne_zero hz (hd0 _ _ _ hye), ?_, ?_, ?_, ?_⟩
      · rw [cycleHol_succ, mul_inv_rev, inv_inv, linSL_mul, h1, linSL_smul, h4, hs, he]
        show z • linSL (D.pair y.1 y.2.1) _ = _
        rw [hd _ _ _ hye, smul_smul]
        rfl
      · rw [map_mul, Real.log_mul (Complex.normSq_pos.2 hz).ne' (Complex.normSq_pos.2 (hd0 _ _ _ hye)).ne', h2,
          orbitSum, orbitSum, sum_range_succ]
      · rw [hs]; exact proper_nextEnd hwf h3
      · rw [Function.iterate_succ_apply', h4, hs]; rfl
  have hloop : ∀ (e : EndFlag n → Fin 4), (∀ y, e (nextEnd D.toGluing y) = D.perm y.1 y.2.1 (e y)) →
      (∀ y, Proper y → e y ≠ y.2.1) → ∀ (x : EndFlag n) (N : ℕ), Proper x → (nextEnd D.toGluing)^[N] x = x →
        orbitSum (nextEnd D.toGluing) (fun y => a y.1 y.2.1 (e y)) N x = 0 := by
    intro e he hne x N hx hN
    obtain ⟨z, -, h1, h2, -, h4⟩ := hwalk e he hne x hx N
    rw [hN] at h1 h4
    have hkl : x.2.1 ≠ x.2.2.1 := fun h => by
      have := hx; rw [Proper, h] at this; simp at this
    obtain ⟨N₀, h5, h6, h7, -, h8⟩ := hC.edge (x.1, x.2.1, x.2.2.1) hkl
    rw [cycleHol_eq_one_of_return h5 h6 h7 h8 N h4, inv_one, linSL_one] at h1
    rw [← h2, hone _ z h1, map_one, Real.log_one]
  obtain ⟨M, s, hM, hs, hstep⟩ := exists_edgeShift hwf a ha fun x N hx hN => by
    have h1 := hloop (fun y => y.2.2.2.1) (fun _ => rfl) (fun y hy h => by
      change y.2.2.2.1 = y.2.1 at h; rw [Proper, h] at hy; simp at hy) x N hx hN
    have h2 := hloop (fun y => y.2.2.2.2) (fun _ => rfl) (fun y hy h => by
      change y.2.2.2.2 = y.2.1 at h; rw [Proper, h] at hy; simp at hy) x N hx hN
    simp only [orbitSum, sum_sub_distrib] at h1 h2 ⊢
    rw [h1, h2, sub_zero]
  have hM' : (M : ℝ) ≠ 0 := Nat.cast_ne_zero.2 hM.ne'
  refine ⟨fun i m u => s i m u / M, d, fun i m u => by simp only [hs i m u, neg_div],
    fun i k m hm => ⟨hd0 i k m hm, hd i k m hm⟩, fun i k m u hm hu => ?_⟩
  simp only [hstep i k m u hm hu, nsmul_eq_mul, add_div, mul_div_cancel_left₀ _ hM']
  rfl

end QOU.Archimedean.IdealPoincareGlobalStep
