/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.RSCover.ExistsSmallRadius

/-!
# A good cover of a compact Riemann surface by chart discs: `exists_generic_radii`

One step of `QOU.Transcendental.MathlibExt.Rado.RSCover`.

Archimedean step: T3 `exists_generic_radii`
-/

namespace MathlibExt.Rado

open Set Metric Topology Manifold

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- **Generic radii, chosen one at a time.** For finitely many chart centres with room `2 rₖ`,
there are radii `ρₖ ∈ (rₖ, 2 rₖ)` whose chart circles pairwise meet in finitely many points. -/
theorem exists_generic_radii [T2Space X] [IsManifold 𝓘(ℂ) 1 X] :
    ∀ (n : ℕ) (x : Fin n → X) (c : Fin n → ℂ) (r : Fin n → ℝ), (∀ k, 0 < r k) →
      (∀ k, closedBall (c k) (2 * r k) ⊆ (chartAt ℂ (x k)).target) →
      ∃ ρ : Fin n → ℝ, (∀ k, ρ k ∈ Ioo (r k) (2 * r k)) ∧
        ∀ k l, k ≠ l → (chartCircle (x k) (c k) (ρ k) ∩ chartCircle (x l) (c l) (ρ l)).Finite
  | 0, _, _, _, _, _ => ⟨fun k => k.elim0, fun k => k.elim0, fun k => k.elim0⟩
  | n + 1, x, c, r, hr, hb => by
    obtain ⟨ρ, hρ, hfin⟩ := exists_generic_radii n (fun k => x k.castSucc) (fun k => c k.castSucc)
      (fun k => r k.castSucc) (fun k => hr _) (fun k => hb _)
    have hρ0 : ∀ k, 0 ≤ ρ k := fun k => (hr _).le.trans (hρ k).1.le
    have hsph : ∀ k, sphere (c k.castSucc) (ρ k) ⊆ (chartAt ℂ (x k.castSucc)).target :=
      fun k => sphere_subset_closedBall.trans
        ((closedBall_subset_closedBall (hρ k).2.le).trans (hb _))
    obtain ⟨ρn, hρn, hfinn⟩ := exists_generic_chartCircle (fun k : Fin n => x k.castSucc)
      (fun k => c k.castSucc) ρ hρ0 hsph (x (Fin.last n)) (c (Fin.last n)) (hr _).le
      (by linarith [hr (Fin.last n)]) (hb _)
    refine ⟨Fin.snoc ρ ρn, fun k => ?_, fun k l hkl => ?_⟩
    · induction k using Fin.lastCases with
      | last => simpa using hρn
      | cast k => simpa using hρ k
    · induction k using Fin.lastCases with
      | last =>
        induction l using Fin.lastCases with
        | last => exact absurd rfl hkl
        | cast l => simpa using hfinn l
      | cast k =>
        induction l using Fin.lastCases with
        | last => simpa [inter_comm] using hfinn k
        | cast l =>
          simpa using hfin k l (fun h => hkl (by rw [h]))

end MathlibExt.Rado
