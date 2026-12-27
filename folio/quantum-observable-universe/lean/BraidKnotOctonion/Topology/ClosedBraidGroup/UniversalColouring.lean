/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.ClosedBraidGroup.CocycleColouring

set_option autoImplicit false

/-!
# The universal colouring of a closed braid

The complement of a closed braid is path connected, and its fundamental group carries a universal admissible colouring of
the regions of the diagram: the colours of the regions at the beginning generate the group, and every admissible
colouring with values in a group `K` is the image of this one under a homomorphism to `K`
(`Shape.exists_universal`).
-/

namespace BraidKnotOctonion.ClosedBraidPlane

open Set Topology MathlibExt

namespace Shape

variable (B : Shape)

/-- The complement of the closed braid. -/
abbrev Compl : Type := {p : (ℝ × ℝ) × ℝ // p ∉ B.L}

variable {B}

/-- The point `P 0 0` in the core is off the projection. -/
theorem core_mem_W : P 0 0 ∈ B.W := by
  rw [mem_W_iff]
  intro z hz
  obtain ⟨-, j, hj, e⟩ := (outer_fibre (P_not_strip (Or.inl rfl) 0) z).1 hz
  rw [ρ_P (Nat.zero_le _)] at e
  have : (1 : ℝ) ≤ j := by exact_mod_cast hj.1
  norm_num at e; linarith

/-- A point over a region lies in all charts over it. -/
theorem mem_Ch_of_W {q : ℝ × ℝ} (hq : q ∈ B.W) (z : ℝ) (i : B.Lay) (hi : q ∈ (cov B).N i) : (q, z) ∈ (cov B).Ch i :=
  vChart_mem_iff.2 ⟨hi, fun z' _ => mem_W_iff.1 hq z'⟩

/-- The points at the side of a crossing are off the projection. -/
theorem M_mem_W (s : Fin B.m) : M B s (1 / 4) 0 ∈ B.W := by
  have m0 := M_mem (B := B) s (ξ := 1 / 4) (by norm_num) (by norm_num) (i := 0) (by norm_num)
  refine (box_mem_W m0).2 ?_
  have f0 := f_M (B := B) s (1 / 4) 0
  have k0 := k_M (B := B) s (1 / 4) 0
  norm_num at f0 k0
  rcases sgn_cases (B := B) s with ⟨-, h, h'⟩ | ⟨-, -, h, h'⟩ <;> rw [h, h', f0, k0] <;> norm_num

variable (B) in
/-- The base point, above the axis. -/
noncomputable def base : B.Compl := ⟨(P 0 0, 2), mem_W_iff.1 core_mem_W 2⟩

/-- All points above the regions are joined to the base point. -/
theorem joined_base {q : ℝ × ℝ} (hq : q ∈ B.W) (z : ℝ) : Joined (base B) ⟨(q, z), mem_W_iff.1 hq z⟩ := by
  obtain ⟨γ, -⟩ := exists_path_vChart ((cov B).convex_N .top) ((cov B).free .top) (x := base B)
    (y := ⟨(q, z), mem_W_iff.1 hq z⟩) (mem_Ch_of_W core_mem_W 2 .top (mem_univ _)) (mem_Ch_of_W hq z .top (mem_univ _))
  exact ⟨γ⟩

/-- Every chart has a point that is joined to the base point. -/
theorem exists_joined (i : B.Lay) : ∃ y : B.Compl, y.1 ∈ (cov B).Ch i ∧ Joined (base B) y := by
  rcases i with _ | _ | s
  · exact ⟨_, mem_Ch_of_W core_mem_W 0 .top (mem_univ _), joined_base core_mem_W 0⟩
  · exact ⟨_, mem_Ch_of_W core_mem_W 0 .bot (mem_univ _), joined_base core_mem_W 0⟩
  · exact ⟨_, mem_Ch_of_W (M_mem_W s) 0 (.mid s) (M_mem s (by norm_num) (by norm_num) (by norm_num)), joined_base (M_mem_W s) 0⟩

instance : PathConnectedSpace B.Compl where
  nonempty := ⟨base B⟩
  joined := by
    have key : ∀ p : B.Compl, Joined (base B) p := by
      intro p
      obtain ⟨i, hi⟩ := (cov B).cover p.1 p.2
      obtain ⟨y, hy, h⟩ := exists_joined i
      obtain ⟨γ, -⟩ := exists_path_vChart ((cov B).convex_N i) ((cov B).free i) hy hi
      exact h.trans ⟨γ⟩
    exact fun p q => (key p).symm.trans (key q)

/-- **The group of a closed braid by regions.** There is an admissible family with values in the fundamental group of
the complement whose values before the first crossing generate it, and every admissible family with the value `1` at
the axis is its image under a homomorphism. -/
theorem exists_universal (B : Shape) : ∃ τ : ℕ → ℕ → FundamentalGroup B.Compl (base B), B.Adm τ ∧ τ 0 0 = 1 ∧
    (∀ H : Subgroup (FundamentalGroup B.Compl (base B)), (∀ j ≤ B.n, τ 0 j ∈ H) → H = ⊤) ∧
    ∀ (K : Type) [Group K] (S : ℕ → ℕ → K), B.Adm S → S 0 0 = 1 →
      ∃ F : FundamentalGroup B.Compl (base B) →* K, ∀ j ≤ B.n, F (τ 0 j) = S 0 j := by
  obtain ⟨T, hgen, huniv⟩ := (cov B).exists_universal .top (base B) (mem_Ch_of_W core_mem_W 2 .top (mem_univ _)) exists_joined
  let a : B.Lay → FundamentalGroup B.Compl (base B) := fun
    | .top => 1
    | .bot => T.t .top .bot (P 0 0)
    | .mid s => T.t .top .bot (P 0 0) * T.t .bot (.mid s) (M B s (1 / 4) 0)
  let c : (cov B).Cocycle (FundamentalGroup B.Compl (base B)) :=
    { t := fun i j q => a i * T.t i j q * (a j)⁻¹
      t_self := fun i q hq => by rw [T.t_self i q hq]; group
      t_mul := fun i j k q h1 h2 h3 => by rw [← T.t_mul i j k q h1 h2 h3]; group
      t_const := fun i j q hq => by filter_upwards [T.t_const i j q hq] with y e; rw [e] }
  refine ⟨fun s j => c.t .top .bot (P s j), adm c, ?_, fun H hH => ?_, fun K _ S hS h1 => ?_⟩
  · show 1 * T.t .top .bot (P 0 0) * (T.t .top .bot (P 0 0))⁻¹ = 1
    group
  · refine hgen a rfl H (cocycle_mem c hH fun s => ?_)
    show T.t .top .bot (P 0 0) * T.t .bot (.mid s) (M B s (1 / 4) 0) * (T.t .top .bot (P 0 0) * T.t .bot (.mid s) (M B s (1 / 4) 0))⁻¹ = 1
    group
  · obtain ⟨F, g, hg, hF⟩ := huniv K hS.cocycle
    have hP : ∀ j ≤ B.n, P 0 j ∈ B.W := by
      intro j hj
      rw [mem_W_iff]
      intro z hz
      obtain ⟨-, i, hi, e⟩ := (outer_fibre (P_not_strip (Or.inl rfl) j) z).1 hz
      rw [ρ_P (Nat.zero_le _)] at e
      have e' : 2 * j + 1 = 2 * i := by
        have : (2 : ℝ) * j + 1 = 2 * i := by linarith
        exact_mod_cast this
      omega
    refine ⟨F, fun j hj => ?_⟩
    show F (1 * T.t .top .bot (P 0 j) * (T.t .top .bot (P 0 0))⁻¹) = _
    rw [one_mul, map_mul, map_inv, hF _ _ _ (V_top_bot.2 (hP j hj)), hF _ _ _ (V_top_bot.2 core_mem_W), hg]
    show 1 * B.val S (P 0 j) * (g .bot)⁻¹ * (1 * B.val S (P 0 0) * (g .bot)⁻¹)⁻¹ = _
    rw [val_P (Nat.zero_le _) hj, val_P (Nat.zero_le _) (Nat.zero_le _), h1]
    group

end Shape
end BraidKnotOctonion.ClosedBraidPlane
