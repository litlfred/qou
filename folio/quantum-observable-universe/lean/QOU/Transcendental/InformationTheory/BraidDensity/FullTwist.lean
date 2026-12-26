import QOU.Transcendental.InformationTheory.BraidDensity.FullTwist.TwistMem

/-!
# The full twist on three strands

The full twist `(σ₀ σ₁ σ₀)²` acts on each block of level `3` by a scalar: `a⁶` at the vertex `3` and
`x⁶` at the vertex `1`, where the generators are `a + x e`. So it has two eigenvalues on every level
above, with a different ratio from the one of a single generator (`twist_eq`).

Archimedean step: T3 `twist_eq`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory

universe u

section Braid

variable {m : ℕ} (B : Braiding (Fin m))

/-- **The full twist is a scalar on each block.** -/
theorem twist_eq (hm : 3 ≤ m)
    (hA : ∀ a b : Fin m, B.A a b ↔ a.val + 1 = b.val ∨ b.val + 1 = a.val) (h0 : B.base.val = 0)
    (hB : (B.b - B.a) ^ 2 * B.δ⁻¹ ^ 2 = -(B.a * B.b)) :
    toAlg B.toData 3 (twist B) = xc B ^ 6 • 1 + (B.a ^ 6 - xc B ^ 6) • away B.toData := by
  have hr : B.a ^ 2 + B.a * xc B * B.δ + xc B ^ 2 = 0 := param_relation (mul_inv_cancel₀ B.δ_ne) hB
  have hbr := gen_braid (D := B.toData) 2 0 1 rfl
  have h1 : toAlg B.toData 3 (twist B) = B.a ^ 6 • 1 +
      (B.a ^ 2 * xc B ^ 2 * (xc B ^ 2 - B.a ^ 2)) •
        (B.δ • (gen 2 0 + gen 2 1) - gen 2 0 * gen 2 1 - gen 2 1 * gen 2 0) := by
    rw [← twist_identity (gen_sq 2 0) (gen_sq 2 1) hbr.1 hbr.2 hr, ← toAlg_gate, ← toAlg_gate]
    simp only [← map_mul]; rfl
  have hL1 : gen (D := B.toData) 2 1 = last 1 := gen_last 1
  rw [hL1] at h1
  rw [h1]
  funext d
  by_cases hd : d.val = 1
  · set v0 : Fin m := ⟨0, by omega⟩ with hv0
    set v2 : Fin m := ⟨2, by omega⟩ with hv2
    have h01 : B.A v0 d := (hA _ _).2 (by simp [hv0, hd])
    have h21 : B.A v2 d := (hA _ _).2 (by simp [hv2, hd])
    obtain ⟨r⟩ := nonempty_P hA h0 (by omega) 1 d (by omega) (by omega)
    obtain ⟨hpq, hall, hLp, hLq, hFp, hFq⟩ :=
      three_paths hm B.toData hA h0 hv0 (Fin.ext hd) hv2 h01 (B.symm h01) h21 (B.symm h21) r rfl rfl
    set p := st B.toData h01 (st B.toData (B.symm h01) r)
    set q := st B.toData h21 (st B.toData (B.symm h21) r)
    set α := B.ν v0 * B.ν' d
    set β := B.ν v2 * B.ν' d
    have hν0 : ∀ v, B.ν v ≠ 0 := fun v h => by
      have := B.inv v; rw [h, zero_mul] at this; exact zero_ne_one this
    have hα : α ≠ 0 := mul_ne_zero (hν0 _) fun h => by
      have := B.inv d; rw [h, mul_zero] at this; exact zero_ne_one this
    have sp : (sg p : P B.toData 3 d → ℂ) p = 1 := sg_self p
    have sq : (sg p : P B.toData 3 d → ℂ) q = 0 := sg_ne (Ne.symm hpq)
    have r1 : α ^ 2 + β ^ 2 = B.δ := by
      have h2 : last 1 d (last 1 d (sg p)) p = B.δ * last 1 d (sg p) p :=
        congrFun (LinearMap.congr_fun (congrFun (last_sq (D := B.toData) 1) d) (sg p)) p
      rw [hLp, hLp, hLq, sp, sq] at h2
      apply mul_left_cancel₀ (pow_ne_zero 2 hα)
      linear_combination h2
    have r2 : B.δ * α ^ 2 = 1 := by
      have h2 : gen 2 0 d (gen 2 1 d (gen 2 0 d (sg p))) p = gen 2 0 d (sg p) p :=
        congrFun (LinearMap.congr_fun (congrFun hbr.1 d) (sg p)) p
      rw [hL1, hFp, hLp, hFp, hFq, sp] at h2
      apply mul_left_cancel₀ B.δ_ne
      linear_combination h2
    have hr6 : B.a ^ 6 + B.a ^ 2 * xc B ^ 2 * (xc B ^ 2 - B.a ^ 2) * (B.δ ^ 2 - 1) = xc B ^ 6 := by
      linear_combination (xc B ^ 2 - B.a ^ 2) * (B.a * xc B * B.δ - (B.a ^ 2 + xc B ^ 2)) * hr
    refine LinearMap.ext fun w => funext fun u => ?_
    show B.a ^ 6 * w u + B.a ^ 2 * xc B ^ 2 * (xc B ^ 2 - B.a ^ 2) *
      (B.δ * (gen 2 0 d w u + last 1 d w u) - gen 2 0 d (last 1 d w) u - last 1 d (gen 2 0 d w) u) =
      xc B ^ 6 * w u + (B.a ^ 6 - xc B ^ 6) * (if d.val = 1 then 0 else 1 : Module.End ℂ _) w u
    rw [if_pos hd]
    show _ = xc B ^ 6 * w u + (B.a ^ 6 - xc B ^ 6) * 0
    set κ := B.a ^ 2 * xc B ^ 2 * (xc B ^ 2 - B.a ^ 2)
    rcases hall u with rfl | rfl
    · rw [hFp, hFp, hLp, hLp, hFp, hFq]
      linear_combination w p * hr6 - κ * w p * r2
    · rw [hFq, hFq, hLq, hLq, hFp, hFq]
      linear_combination w q * hr6 + κ * w q * (B.δ * r1 - r2)
  · refine LinearMap.ext fun w => funext fun u => ?_
    show B.a ^ 6 * w u + B.a ^ 2 * xc B ^ 2 * (xc B ^ 2 - B.a ^ 2) *
      (B.δ * (gen 2 0 d w u + last 1 d w u) - gen 2 0 d (last 1 d w) u - last 1 d (gen 2 0 d w) u) =
      xc B ^ 6 * w u + (B.a ^ 6 - xc B ^ 6) * (if d.val = 1 then 0 else 1 : Module.End ℂ _) w u
    rw [if_neg hd]
    show _ = xc B ^ 6 * w u + (B.a ^ 6 - xc B ^ 6) * w u
    have z1 : ∀ (w : P B.toData 3 d → ℂ) (u : P B.toData 3 d), last 1 d w u = 0 := by
      intro w u
      have e := end_le hA h0 u
      induction u using P.cases with | _ x hx u =>
      induction u using P.cases with | _ y hy t =>
      have e2 := end_le hA h0 t
      exact last_apply_ne (fun h => by rw [h] at e2; omega) _ _ _ _
    have z2 : ∀ (w : P B.toData 3 d → ℂ) (u : P B.toData 3 d), gen 2 0 d w u = 0 := by
      intro w u
      have e := end_le hA h0 u
      induction u using P.cases with | _ x hx u =>
      show ext 2 (gen 1 0) d w _ = 0
      rw [ext_apply]
      induction u using P.cases with | _ y hy t =>
      induction t using P.cases with | _ z hz t =>
      have e2 := end_le hA h0 t
      have e3 := (hA _ _).1 hx
      exact last_apply_ne (fun h => by rw [h] at e2; omega) _ _ _ _
    simp only [z1, z2]; ring

end Braid

end QOU.PathTower
