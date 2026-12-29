/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.CuspHolonomy
import QOU.Transcendental.MassTheory.IdealPoincarePolyhedron

/-!
# The holonomy round a cusp of a placed ideal gluing is parabolic

For a placed ideal gluing satisfying `PlacedIdealGluing.Conditions`, walk round an ideal
vertex: cross the faces `(i s, k s)` that contain the vertex `m s` (`m s ≠ k s`), so that
`i (s+1)` is the partner tetrahedron and `m (s+1) = perm (i s) (k s) (m s)`, and multiply
the inverse pairings, `h (s+1) = h s · (pair (i s) (k s))⁻¹`. If the walk comes back to the
vertex it started from, its holonomy fixes that vertex up to a sign `ε = ±1` and has trace
`2ε`: it is parabolic (or `±1`), a translation once the vertex is put at `∞`. The input is
the cusp condition `Conditions.cusp`, through `QOU.Core.CuspHolonomy.cusp_holonomy_parabolic`.

This is the first part of the cusp step (milestone P3) of
`docs/audits/2026-12-14-hyperbolic-3-space-library-plan.md`. No archimedean input is used;
the file sits here because `PlacedIdealGluing` does.

-- Ref: [thurston1978] Ch. 4 (completeness at a cusp); [ratcliffe] §11.2
-/

namespace QOU.Archimedean.IdealPoincare

open QOU.Core.QuaternionPoincare QOU.Core.MobiusDivisionRing QOU.Core.PlacedTetSides
open QOU.Core.IdealGluingCombinatorics QOU.Core.CuspHolonomy

namespace PlacedIdealGluing

/-- **The cusp step, holonomy part.** A closed walk round an ideal vertex of a placed ideal
gluing satisfying the Poincaré conditions has parabolic holonomy fixing that vertex. -/
theorem cuspHolonomy_parabolic_of_conditions {n : ℕ} [NeZero n] (D : PlacedIdealGluing n)
    (hC : D.Conditions) (i : ℕ → Fin n) (k m : ℕ → Fin 4) (hmk : ∀ s, m s ≠ k s)
    (hi : ∀ s, i (s + 1) = (D.partner (i s) (k s)).1)
    (hm : ∀ s, m (s + 1) = D.perm (i s) (k s) (m s))
    (hol : ℕ → SL2C) (hhol0 : hol 0 = 1)
    (hhol : ∀ s, hol (s + 1) = hol s * (D.pair (i s) (k s))⁻¹) {N : ℕ}
    (hiN : i N = i 0) (hmN : m N = m 0) :
    ∃ ε : ℂ, ε ^ 2 = 1 ∧
      linSL (hol N) (D.V (i 0) (m 0) 0, D.V (i 0) (m 0) 1) =
        ε • ((D.V (i 0) (m 0) 0, D.V (i 0) (m 0) 1) : ℂ × ℂ) ∧
      (hol N) 0 0 + (hol N) 1 1 = 2 * ε := by
  obtain ⟨ψ, hψ0, hψ⟩ := hC.cusp
  set W : ℕ → ℂ × ℂ := fun s => (D.V (i s) (m s) 0, D.V (i s) (m s) 1) with hWdef
  have hpair : ∀ s, ∃ c : ℂ, linSL (D.pair (i s) (k s)) (W s) = c • W (s + 1) ∧
      c ^ 2 * ψ (i (s + 1)) (m (s + 1)) = ψ (i s) (m s) := by
    intro s
    obtain ⟨c, hc⟩ := hC.pair_vertex (i s) (k s) (m s) (hmk s)
    refine ⟨c, ?_, ?_⟩
    · have h0 := congrFun hc 0
      have h1 := congrFun hc 1
      rw [sl_mulVec_zero] at h0
      rw [sl_mulVec_one] at h1
      simp only [Pi.smul_apply, smul_eq_mul] at h0 h1
      simp only [hWdef, hi, hm, linSL, QOU.Core.IdealFaceForm.lin, Prod.smul_mk, smul_eq_mul,
        h0, h1]
    · rw [hi, hm]
      exact hψ (i s) (k s) (m s) c (hmk s) hc
  choose c hcW hcψ using hpair
  have hW0 : W 0 ≠ 0 := by
    obtain ⟨κ, hκ, hV⟩ := hC.vertex_spec (i 0) (m 0)
    -- the vertex vector is `κ · g (stdV m)`, and `g` is invertible
    have hVp : W 0 = κ • linSL (D.g (i 0)) (QOU.Core.IdealTetSideForms.stdV
        (Complex.exp (D.t (i 0) * Complex.I))
        (Complex.exp ((D.t (i 0) + 2 * D.γ (i 0) : ℝ) * Complex.I))
        (Complex.exp ((D.t (i 0) + 2 * D.γ (i 0) + 2 * D.α (i 0) : ℝ) * Complex.I)) (m 0)) := by
      simp only [hWdef]
      rw [hV]
      have hm0 : m 0 = 0 ∨ m 0 = 1 ∨ m 0 = 2 ∨ m 0 = 3 := by
        generalize m 0 = r; fin_cases r <;> simp
      rcases hm0 with h | h | h | h <;> rw [h] <;>
        simp [stdVertex, stdVertexOf, sl_mulVec_zero, sl_mulVec_one, linSL,
          QOU.Core.IdealFaceForm.lin, QOU.Core.IdealTetSideForms.stdV, mul_comm]
    rw [hVp]
    intro h
    rcases eq_zero_or_eq_zero_of_smul_eq_zero h with h | h
    · exact hκ h
    · exact stdV_ne_zero _ _ _ _ (linSL_eq_zero _ h)
  exact cusp_holonomy_parabolic W (fun s => ψ (i s) (m s)) (fun s => D.pair (i s) (k s)) hol c
    (fun s => hψ0 _ _) hcW hcψ hhol0 hhol hW0 (by simp only [hWdef, hiN, hmN])
    (by simp only [hiN, hmN])

end PlacedIdealGluing

end QOU.Archimedean.IdealPoincare
