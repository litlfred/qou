import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.SideLength
import QOU.Core.AngledGluingSymplectic

/-!
# The logarithms of a surgery around the edges

Archimedean step: T1 LabelData.isTangent
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.GluingFlags Equiv ExtendedBloch
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {Γ : Subgroup SL2C} {z : Fin n → ℂ}

/-- **The logarithms from the labels** add up to `0` in every tetrahedron and around every edge. -/
theorem LabelData.isTangent (E : LabelData h Γ z) : IsTangent G E.L.edgeLog where
  tet i := by
    rw [Fin.sum_univ_three]
    show (_ + _ - _ - _) + (_ + _ - _ - _) + (_ + _ - _ - _) = (0 : ℂ)
    ring
  edge φ hφ := by
    have hr3 : ∀ a k : Fin 4, a ≠ k → rotFace a (rotFace a (rotFace a k)) = k := by decide
    have hσ : ∀ a k : Fin 4, a ≠ k → ∃ σ : Perm (Fin 4), σ 0 = a ∧ σ 1 = k ∧ σ 2 = rotFace a (rotFace a k) ∧ σ 3 = rotFace a k := by decide
    have hσ1 : ∀ σ τ : Perm (Fin 4), σ 0 = τ 0 → σ 1 = τ 1 → σ 2 = τ 2 → σ = τ := by decide
    choose σ s0 s1 s2 s3 using hσ
    -- the element of an edge, at a corner
    let g : ProperSide n → Γ := fun e => E.g (e.1.1, σ e.1.2.1 e.1.2.2 e.2)
    let u : ProperSide n → ℂ := fun e => E.L.logLength (rot (rot e.1)) + 2 * E.m (g e) ((g e)⁻¹ • E.v e.1.1 e.1.2.1)
    have hu : ∀ e, u ((linkSides h).around e) = u e - E.L.edgeLog (sideKey e.1) := fun e => by
      obtain ⟨⟨i, a, k⟩, hak⟩ := e
      obtain ⟨h1, h2, h3, h4, h5⟩ := rotFace_facts a k hak
      have hrc : ((linkSides h).rot ⟨(i, a, k), hak⟩).2 = h1.symm := rfl
      have e1 : ((linkSides h).around ⟨(i, a, k), hak⟩).1 = ((G.partner i (rotFace a k)).1, G.perm i (rotFace a k) a, G.perm i (rotFace a k) k) :=
        around_eq h _
      have e2 : rot (rot ((linkSides h).around ⟨(i, a, k), hak⟩).1) = cross G (i, a, rotFace a k) :=
        rot_rot_rot (cross G (rot (i, a, k)))
      have e3 : g ((linkSides h).around ⟨(i, a, k), hak⟩) = E.γ i (rotFace a k) * g ⟨(i, a, k), hak⟩ := by
        have q := E.g_two (step h 3 (i, σ a k hak))
        rw [E.g_three] at q
        dsimp only at q
        rw [s3] at q
        rw [show E.γ i (rotFace a k) * g ⟨(i, a, k), hak⟩ = E.γ i (rotFace a k) * E.g (i, σ a k hak) from rfl, ← q]
        generalize hw : (linkSides h).around ⟨(i, a, k), hak⟩ = w at e1 ⊢
        obtain ⟨⟨i', a', k'⟩, hw'⟩ := w
        simp only [Prod.mk.injEq] at e1
        obtain ⟨rfl, rfl, rfl⟩ := e1
        show E.g ((G.partner i (rotFace a k)).1, σ _ _ hw') = E.g ((G.partner i (σ a k hak 3)).1, permEquiv h i (σ a k hak 3) * σ a k hak * swap 2 3)
        rw [s3]
        congr 2
        refine hσ1 _ _ ?_ ?_ ?_
        · rw [s0]
          exact congrArg (G.perm i (rotFace a k)) (s0 a k hak).symm
        · rw [s1]
          exact congrArg (G.perm i (rotFace a k)) (s1 a k hak).symm
        · rw [s2]
          have : ∀ a k : Fin 4, a ≠ k → a ≠ rotFace a (rotFace a k) := by decide
          rw [rotFace_perm h _ _ _ _ hak, rotFace_perm h _ _ _ _ (this _ _ hak), hr3 _ _ hak]
          exact congrArg (G.perm i (rotFace a k)) (s3 a k hak).symm
      have e4 : E.v ((linkSides h).around ⟨(i, a, k), hak⟩).1.1 ((linkSides h).around ⟨(i, a, k), hak⟩).1.2.1 = E.γ i (rotFace a k) • E.v i a := by
        rw [e1]; exact E.v_cross _ _ _ h1.symm
      show E.L.logLength (rot (rot ((linkSides h).around ⟨(i, a, k), hak⟩).1)) + 2 * E.m (g _) ((g _)⁻¹ • E.v _ _) =
        E.L.logLength (rot (rot (i, a, k))) + 2 * E.m (g ⟨(i, a, k), hak⟩) ((g ⟨(i, a, k), hak⟩)⁻¹ • E.v i a) - E.L.edgeLog (sideKey (i, a, k))
      rw [e2, e3, e4, E.logLength_cross (d := (i, a, rotFace a k)) h1.symm, E.L.edgeLog_eq (d := (i, a, k)) hak, mul_inv_rev, mul_smul, inv_smul_smul,
        E.m_mul, smul_inv_smul]
      show E.L.logLength (rot (i, a, k)) - _ + _ = _
      ring
    -- every edge is the edge of a corner
    have hc : ∃ e : ProperSide n, cornerFlag e.1 = φ := by
      obtain ⟨i, a, k⟩ := φ
      have : ∀ a k : Fin 4, a ≠ k → ∃ c d : Fin 4, c ≠ d ∧ rotFace c d = a ∧ rotFace c (rotFace c d) = k := by decide
      obtain ⟨c, d, h1, h2, h3⟩ := this a k hφ
      exact ⟨⟨(i, c, d), h1⟩, by unfold cornerFlag; dsimp only; rw [h3, h2]⟩
    obtain ⟨e, rfl⟩ := hc
    rw [edgeSum_cornerFlag h]
    have key : ∀ N, ∑ j ∈ Finset.range N, E.L.edgeLog (sideKey ((aroundSide h)^[j] e).1) = u e - u ((aroundSide h)^[N] e) := fun N => by
      induction N with
      | zero => simp
      | succ N ih =>
        rw [Finset.sum_range_succ, ih, Function.iterate_succ_apply']
        have := hu ((aroundSide h)^[N] e)
        change u (aroundSide h _) = _ at this
        rw [this]; ring
    rw [key, Function.iterate_minimalPeriod, sub_self]

end QOU.HyperbolicVolume.Neumann
