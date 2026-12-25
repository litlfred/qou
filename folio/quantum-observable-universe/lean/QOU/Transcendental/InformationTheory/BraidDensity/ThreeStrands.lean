import QOU.Transcendental.InformationTheory.BraidDensity.ThreeStrands.ThreePaths

/-!
# Three strands: the start of the induction

On three strands the block at the vertex `1` of the linear graph has two paths, through `0` and
through `2`. Suppose some power of the braid generator has two eigenvalues at distance less than one.
Then the closed commutator subgroup has a tangent direction `X ≠ 0`, and `X` is off-diagonal for the
projection of the last generator. One of its two corners is nonzero, and all four entries of this
corner are nonzero. The corners of the first generator, which is diagonal, cut out the two
off-diagonal units.

Archimedean step: T3 `offDiag_three`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory

universe u

section Braid

variable {V : Type u} [Fintype V] [DecidableEq V] (B : Braiding V)

/-- **Three strands.** On the linear graph with at least three vertices, if a power of the braid
generator has two eigenvalues at distance less than one, the tangent directions contain both
off-diagonal units at the vertex `1` on level `3`. -/
theorem offDiag_three {m : ℕ} (hm : 3 ≤ m) (B : Braiding (Fin m))
    (hA : ∀ a b : Fin m, B.A a b ↔ a.val + 1 = b.val ∨ b.val + 1 = a.val) (h0 : B.base.val = 0)
    {k : ℕ} (hk : B.a ^ k ≠ B.b ^ k) (hk1 : ‖B.b ^ k - B.a ^ k‖ < 1) :
    OffDiag (tanSpan B) 3 ⟨1, by omega⟩ := by
  set v0 : Fin m := ⟨0, by omega⟩ with hv0
  set v1 : Fin m := ⟨1, by omega⟩ with hv1
  set v2 : Fin m := ⟨2, by omega⟩ with hv2
  have h01 : B.A v0 v1 := (hA _ _).2 (Or.inl rfl)
  have h10 : B.A v1 v0 := (hA _ _).2 (Or.inr rfl)
  have h21 : B.A v2 v1 := (hA _ _).2 (Or.inr rfl)
  have h12 : B.A v1 v2 := (hA _ _).2 (Or.inl rfl)
  obtain ⟨s⟩ := nonempty_P hA h0 (by omega) 0 v0 le_rfl rfl
  -- the only path with one step to the vertex `1`, and the two paths with three steps
  set r : P B.toData 1 v1 := st _ h01 s with hr
  set p : P B.toData 3 v1 := st _ h01 (st _ h10 r) with hp
  set q : P B.toData 3 v1 := st _ h21 (st _ h12 r) with hq
  obtain ⟨hpq, hall, hLp, hLq, hFp, hFq⟩ := 
    three_paths hm B.toData hA h0 hv0 hv1 hv2 h01 h10 h21 h12 r hp hq
  have hν0 : ∀ v, B.ν v ≠ 0 := fun v h => by
    have := B.inv v; rw [h, zero_mul] at this; exact zero_ne_one this
  have hν0' : ∀ v, B.ν' v ≠ 0 := fun v h => by
    have := B.inv v; rw [h, mul_zero] at this; exact zero_ne_one this
  -- the two generators do not commute
  have hL : ∀ {n}, (toAlg B.toData (n + 2)) (proj B (n + 1) (Fin.last n)) = B.δ⁻¹ • last n := by
    intro n; rw [proj, map_smul, AlgEquiv.apply_symm_apply, gen_last]
  have hF : (toAlg B.toData 3) (proj B 2 0) = B.δ⁻¹ • gen 2 0 := by
    rw [proj, map_smul, AlgEquiv.apply_symm_apply]
  have hδ := B.δ_ne
  have hsingle : ∀ d : Fin m, d ≠ v1 → ∀ x y : P B.toData 3 d, x = y := by
    intro d hd x y
    have e := end_le hA h0 x
    refine subsingleton_P hA h0 3 d ?_ x y
    have : d.val ≠ 1 := fun h => hd (Fin.ext h)
    omega
  have hcomm : proj B 2 0 * proj B 2 (Fin.last 1) ≠ proj B 2 (Fin.last 1) * proj B 2 0 := by
    intro h
    have h1 := congrArg (toAlg B.toData 3) h
    rw [map_mul, map_mul, hL, hF, smul_mul_smul_comm, smul_mul_smul_comm] at h1
    have h2 : gen 2 0 * last 1 = last (D := B.toData) 1 * gen 2 0 :=
      smul_right_injective (Alg B.toData 3)
        (mul_ne_zero (inv_ne_zero hδ) (inv_ne_zero hδ) : B.δ⁻¹ * B.δ⁻¹ ≠ 0) h1
    have h3 : gen 2 0 v1 (last 1 v1 (sg p)) q = last 1 v1 (gen 2 0 v1 (sg p)) q :=
      congrFun (LinearMap.congr_fun (congrFun h2 v1) (sg p)) q
    rw [hFq, hLq, hFp, hFq, sg_self] at h3
    have : (B.ν v2 * B.ν' v1) * ((B.ν v0 * B.ν' v1) * B.δ) = 0 := by
      rw [h3]; ring
    exact mul_ne_zero (mul_ne_zero (hν0 _) (hν0' _))
      (mul_ne_zero (mul_ne_zero (hν0 _) (hν0' _)) hδ) this
  obtain ⟨X, hX, hX0, hd1, hd2⟩ := exists_offdiagonal_tangent B hk hk1 hcomm
  set T := toAlg B.toData 3 X with hT
  set L : Alg B.toData 3 := last 1 with hLdef
  have hTm : T ∈ tanSpan B 3 := ⟨X, hX, rfl⟩
  have hLL : L * L = B.δ • L := last_sq 1
  have hT0 : T ≠ 0 := fun h => hX0 ((toAlg B.toData 3).injective (by rw [← hT, h, map_zero]))
  have t1 : L * T * L = 0 := by
    have h1 := congrArg (toAlg B.toData 3) hd1
    rw [map_mul, map_mul, hL, map_zero, smul_mul_assoc, smul_mul_smul_comm] at h1
    exact (eq_zero_or_eq_zero_of_smul_eq_zero h1).resolve_left (mul_ne_zero (inv_ne_zero hδ) (inv_ne_zero hδ))
  have t2 : (B.δ • 1 - L) * T * (B.δ • 1 - L) = 0 := by
    have h1 := congrArg (toAlg B.toData 3) hd2
    rw [map_mul, map_mul, map_sub, map_one, hL, map_zero] at h1
    have e : B.δ • (1 : Alg B.toData 3) - L = B.δ • (1 - B.δ⁻¹ • L) := by
      rw [smul_sub, smul_smul, mul_inv_cancel₀ hδ, one_smul]
    rw [e, smul_mul_assoc, smul_mul_smul_comm]
    exact smul_eq_zero_of_right _ h1
  -- away from the vertex `1` the blocks have dimension at most one
  have hTd : ∀ d, d ≠ v1 → T d = 0 := by
    intro d hd
    exact eq_zero_of_corners (comm_of_subsingleton (hsingle d hd)) hδ.isUnit (congrFun hLL d)
      (congrFun t1 d) (congrFun t2 d)
  have hS : ∀ Y ∈ tanSpan B 3, gen 2 0 * Y * (B.δ • 1 - gen 2 0) ∈ tanSpan B 3 ∧
      (B.δ • 1 - gen 2 0) * Y * gen 2 0 ∈ tanSpan B 3 := fun Y hY => corners B 0 hY
  have hcl := closed_tower B
  have fin : E p q ∈ tanSpan B 3 ∧ E q p ∈ tanSpan B 3 := by
    have hα : ∀ v, B.ν v * B.ν' v1 ≠ 0 := fun v => mul_ne_zero (hν0 _) (hν0' _)
    have hz : ∀ (R R' : Alg B.toData 3) (d), d ≠ v1 → (R * T * R') d = 0 := fun R R' d hd => by
      show _ * T d * _ = 0
      rw [hTd d hd, mul_zero, zero_mul]
    have cancel : ((∃ s : ℂ, s ≠ 0 ∧ s • E p q ∈ tanSpan B 3) ∧ ∃ s : ℂ, s ≠ 0 ∧ s • E q p ∈ tanSpan B 3) →
        E p q ∈ tanSpan B 3 ∧ E q p ∈ tanSpan B 3 := fun ⟨⟨_, hs, h1⟩, ⟨_, ht, h2⟩⟩ =>
      ⟨((tanSpan B 3).smul_mem_iff hs).1 h1, ((tanSpan B 3).smul_mem_iff ht).1 h2⟩
    rcases corner_cases hδ.isUnit hLL hT0 t1 t2 with h | h
    · exact cancel <| units_of_corner hpq hall hδ (hα v0) (hα v2) hFp hFq hLp hLq hS (hcl.left hTm) h.1
        (hz _ _) (Or.inl h.2)
    · exact cancel <| units_of_corner hpq hall hδ (hα v0) (hα v2) hFp hFq hLp hLq hS (hcl.right hTm) h.1
        (hz _ _) (Or.inr h.2)
  intro x y hxy
  rcases hall x with rfl | rfl <;> rcases hall y with rfl | rfl
  · exact absurd rfl hxy
  · exact fin.1
  · exact fin.2
  · exact absurd rfl hxy

end Braid

end QOU.PathTower
