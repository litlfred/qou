/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.VertexMoves.GoodVertexUp

set_option autoImplicit false

/-!
# The asymptotics move around a vertex: `Good.vertex_down`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

namespace Lab

open MathlibExt.Tetrahedron.Lab

variable {Φ : EdgeSpace → ℝ} {S T : Set Lab} {p : EdgeSpace}

/-- **From `(n₁₂ + 1, n₁₃ - 1)` to `(n₁₂, n₁₃)`.** -/
theorem Good.vertex_down (H : IsPhase Φ) (hp : p ∈ tetDom) (G : Good Φ S p)
    (hS : ∀ x f a b c d, (x + 1, f, a, b, c, d + 1) ∈ T → (x, f, a, b + 1, c, d) ∈ S ∧ (x + 2, f, a, b + 1, c, d) ∈ S) :
    Good Φ T p := by
  have hh : ∀ᶠ z : ℝ × Lab in nearLabels T p, 0 < z.1 := (near_h T p).eventually self_mem_nhdsWithin
  have base := (hh.and ((eventually_principal.2 fun _ h => h).filter_mono inf_le_right : ∀ᶠ z in nearLabels T p, z.2 ∈ T ∧ Adm z.2)).and (eventually_room (T := T) hp)
  refine G.vertex H hp (fun N => (N.1 - 1, N.2.1, N.2.2.1, N.2.2.2.1 + 1, N.2.2.2.2.1, N.2.2.2.2.2 - 1))
    (fun N => (N.1 + 1, N.2.1, N.2.2.1, N.2.2.2.1 + 1, N.2.2.2.2.1, N.2.2.2.2.2 - 1)) (σ := 1) (cd := -1)
    continuous_down₀ continuous_down₁ continuous_down₂ (down₀_pos hp).ne' ?_ ?_ ?_ ?_ ?_ fun ψ => ?_
  · refine base.mono ?_
    rintro ⟨h, x, f, a, b, c, d⟩ ⟨⟨-, hT, h1, h2, h3, h4⟩, r⟩
    obtain ⟨x, rfl⟩ := Nat.exists_eq_add_of_le' (show 1 ≤ x from (by norm_num : 1 ≤ 3).trans r.1)
    obtain ⟨r0, ⟨r1, r2, r3⟩, ⟨r4, r5, r6⟩, ⟨r7, r8, r9⟩⟩ := r
    dsimp only at *
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le' (show 1 ≤ d by omega)
    refine ⟨(hS _ _ _ _ _ _ hT).1, ?_, ?_, ?_, ?_⟩ <;> simp only [Nat.even_iff] at * <;> omega
  · refine base.mono ?_
    rintro ⟨h, x, f, a, b, c, d⟩ ⟨⟨-, hT, h1, h2, h3, h4⟩, r⟩
    obtain ⟨x, rfl⟩ := Nat.exists_eq_add_of_le' (show 1 ≤ x from (by norm_num : 1 ≤ 3).trans r.1)
    obtain ⟨r0, ⟨r1, r2, r3⟩, ⟨r4, r5, r6⟩, ⟨r7, r8, r9⟩⟩ := r
    dsimp only at *
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le' (show 1 ≤ d by omega)
    refine ⟨(hS _ _ _ _ _ _ hT).2, ?_, ?_, ?_, ?_⟩ <;> simp only [Nat.even_iff] at * <;> omega
  · refine base.mono ?_
    rintro ⟨h, x, f, a, b, c, d⟩ ⟨⟨-, hT, -⟩, r⟩
    obtain ⟨x, rfl⟩ := Nat.exists_eq_add_of_le' (show 1 ≤ x from (by norm_num : 1 ≤ 3).trans r.1)
    obtain ⟨r0, ⟨r1, r2, r3⟩, ⟨r4, r5, r6⟩, ⟨r7, r8, r9⟩⟩ := r
    dsimp only at *
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le' (show 1 ≤ d by omega)
    simp only [pos, shift, shiftB, shiftD, EdgeSpace.swap02, EdgeSpace.swap23, len, Prod.mk.injEq, Nat.add_sub_cancel]
    push_cast
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> first | trivial | ring
  · refine base.mono ?_
    rintro ⟨h, x, f, a, b, c, d⟩ ⟨⟨-, hT, -⟩, r⟩
    obtain ⟨r0, ⟨r1, r2, r3⟩, ⟨r4, r5, r6⟩, ⟨r7, r8, r9⟩⟩ := r
    dsimp only at *
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le' (show 1 ≤ d by omega)
    simp only [pos, shift, shiftB, shiftD, EdgeSpace.swap02, EdgeSpace.swap23, len, Prod.mk.injEq, Nat.add_sub_cancel]
    push_cast
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> first | trivial | ring
  · refine base.mono ?_
    rintro ⟨h, x, f, a, b, c, d⟩ ⟨⟨i0, hT, ad⟩, r⟩
    obtain ⟨x, rfl⟩ := Nat.exists_eq_add_of_le' (show 1 ≤ x from (by norm_num : 1 ≤ 3).trans r.1)
    obtain ⟨r0, ⟨r1, r2, r3⟩, ⟨r4, r5, r6⟩, ⟨r7, r8, r9⟩⟩ := r
    dsimp only at *
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le' (show 1 ≤ d by omega)
    have := val_down i0 ad (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
    rw [this, Nat.add_sub_cancel, Nat.add_sub_cancel]; ring
  · have := limit_down hp ψ
    rw [this]; ring_nf

end Lab

end

end QOU.TaylorWoodward
