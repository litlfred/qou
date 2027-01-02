/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Fan.PsiZero

/-!
# `MathlibExt.Rado.Fan` — the fan triangulation of the closed disc

Bean `qou-0nr6`, issue #16026, step S3 of the Radó plan.

For `m ≥ 3` the closed unit disc in `ℂ` is triangulated as a fan: one centre vertex and `m`
boundary vertices `0, …, m − 1` on the unit circle, with triangles `{centre, k, k + 1}` (indices
mod `m`). The homeomorphism goes from the disc to the realization. In polar form
`z = ρ e^{iθ}` with `θ = (k + s)·2π/m` and `s ∈ [0, 1)`, it sends `z` to the point with
barycentric coordinates `1 − ρ` at the centre, `ρ(1 − s)` at `k` and `ρ s` at `k + 1`.
The boundary weights are tent functions of the angle, so the map is continuous on the whole disc.

No axiom, no `sorry`.

The earlier results, one per module, are in `Fan/`.

Archimedean step: T3 `ψ_vertex`
-/

namespace MathlibExt.Rado

open Set Finset

namespace Fan

variable (m : ℕ)

variable {m}

variable (m)

variable {m}

/-- The boundary point at angle `k` sectors goes to the boundary vertex `k`. -/
theorem ψ_vertex (hm : 3 ≤ m) (k : Fin m) :
    ψ m (Complex.exp ((((k : ℕ) : ℝ) * α m : ℝ) * Complex.I)) = vertexVec (some k) := by
  have harg : (Complex.arg (Complex.exp ((((k : ℕ) : ℝ) * α m : ℝ) * Complex.I)) :
      Real.Angle) = ((((k : ℕ) + 0) * α m : ℝ) : Real.Angle) := by
    rw [Complex.arg_exp_mul_I, Real.Angle.coe_toIocMod, add_zero]
  funext o
  cases o with
  | none => rw [ψ_none, Complex.norm_exp_ofReal_mul_I]; simp [vertexVec]
  | some v =>
    rw [ψ_some hm le_rfl zero_le_one harg, Complex.norm_exp_ofReal_mul_I, one_mul]
    by_cases hv : v = k
    · subst hv
      rw [if_pos rfl, if_neg (succ_ne_self (m := m) (by omega) v).symm]
      simp [vertexVec]
    · rw [if_neg hv]
      simp [vertexVec, hv]

/-- The fan triangulation of the closed unit disc, with `m ≥ 3` boundary vertices. -/
noncomputable def discTriangulation (hm : 3 ≤ m) :
    FiniteTriangulation (Metric.closedBall (0 : ℂ) 1) where
  V := Option (Fin m)
  faces := faces m (by omega)
  card_face t ht := by
    obtain ⟨k, -, rfl⟩ := Finset.mem_image.1 ht
    have hsk := succ_ne_self (m := m) (by omega) k
    rw [face, Finset.card_insert_of_notMem (by simp), Finset.card_pair (by simpa using hsk.symm)]
  vertex_mem v := by
    have hm0 : 0 < m := by omega
    cases v with
    | none => exact ⟨face m hm0 ⟨0, hm0⟩, Finset.mem_image_of_mem _ (Finset.mem_univ _),
        by simp [face]⟩
    | some k => exact ⟨face m hm0 k, Finset.mem_image_of_mem _ (Finset.mem_univ _),
        by simp [face]⟩
  homeo := (discHomeo hm).symm

end Fan

end MathlibExt.Rado
