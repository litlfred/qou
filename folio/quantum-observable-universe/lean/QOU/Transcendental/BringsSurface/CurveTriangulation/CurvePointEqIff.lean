import QOU.Transcendental.BringsSurface.CurveTriangulation.ShapeCurvePoint

/-!
# Points of the curve with the same chamber coordinates

Archimedean step: T3 `IsModel.curvePoint_eq_iff`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold QOU.Brings.TriangleSides QOU.Brings.ChamberTable
open CentralExtension.Cech.Bring

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- **Points of the curve with the same chamber coordinates.** -/
theorem IsModel.curvePoint_eq_iff (h : IsModel E) (S : Symmetries E) {s : (Fin 3 → ℝ) → X}
    (hsT : ∀ t ∈ Tri, shape (E (s t)) = t ∧ 0 ≤ orient (E (s t)))
    (hstd : ∀ e, ∀ t ∈ Tri, t e = 0 → S.kappa (s t) = S.act (std e) (s t)) {i j : Fin 240} {t u : Fin 3 → ℝ} (ht : t ∈ Tri) (hu : u ∈ Tri) :
    S.curvePoint s i t = S.curvePoint s j u ↔ t = u ∧ ∀ k, 0 < t k → wt k i = wt k j := by
  constructor
  swap
  · rintro ⟨rfl, hw⟩
    exact eq_of_wt (fun i => S.curvePoint s i t) ht (fun e h0 i => h.curvePoint_nb S hstd ht h0 i) hw
  intro he
  have htu : t = u := by rw [← (h.shape_curvePoint S hsT ht i).1, he, (h.shape_curvePoint S hsT hu j).1]
  subst htu
  refine ⟨rfl, ?_⟩
  -- the case of equal orientation
  have main : ∀ j, sg i = sg j → S.curvePoint s i t = S.curvePoint s j t → ∀ k, 0 < t k → wt k i = wt k j := by
    intro j hsg he k hk
    have hfix : S.act ((pm j)⁻¹ * pm i) (s t) = s t := by
      have h1 : S.act ((pm j)⁻¹ * pm i) (if sg i then S.kappa (s t) else s t) =
          if sg i then S.kappa (s t) else s t := by
        rw [(h.act_laws S).2.1]
        have h2 : S.act (pm i) (if sg i then S.kappa (s t) else s t) =
            S.act (pm j) (if sg j then S.kappa (s t) else s t) := he
        rw [h2, (h.act_laws S).2.2.1, hsg]
      split_ifs at h1
      · rw [← (h.kappa_laws S).2] at h1
        rw [← (h.kappa_laws S).1 (S.act _ (s t)), h1, (h.kappa_laws S).1]
      · exact h1
    set g := (pm j)⁻¹ * pm i with hg
    have hpi : pm i = pm j * g := by rw [hg]; group
    -- when `g` is a power of the rotation at the corner
    have fin : ∀ e f : Fin 3, k ≠ e → k ≠ f → ∀ m : ℕ, g = (std e * std f) ^ m → wt k i = wt k j := by
      intro e f h1 h2 m hm
      obtain ⟨a, b, c⟩ := pm_iterate e f m j
      have : (nb f ∘ nb e)^[m] j = i := label_injective (by rw [a, hpi, hm]) (by rw [b, hsg])
      rw [← this]; exact c k h1 h2
    rcases mem_triC_or ht with hc | ⟨c, htc⟩
    · have : g = 1 := h.free S (by rw [(hsT t ht).1]; exact hc) hfix
      exact fin (k + 1) (k + 2) ((by decide : ∀ k : Fin 3, k ≠ k + 1) k)
        ((by decide : ∀ k : Fin 3, k ≠ k + 2) k) 0 (by rw [this, pow_zero])
    -- a corner
    have hkc : k = c := by
      by_contra hn; rw [htc, corner_ne hn] at hk; exact lt_irrefl _ hk
    subst hkc
    have hsh : shape (E (s t)) = corner ℝ k := by rw [(hsT t ht).1, htc]
    have hrot : ∀ e f, e ≠ k → f ≠ k → S.act (std e * std f) (s t) = s t := by
      intro e f h1 h2
      have hq := std_sq e
      rw [(h.act_laws S).2.1, ← hstd f t ht (by rw [htc, corner_ne h2]), hstd e t ht (by rw [htc, corner_ne h1]),
        ← (h.act_laws S).2.1, hq, (h.act_laws S).1]
    obtain ⟨z1, z2, z3⟩ := forms_zero (h.isB (s t)) (h.ne (s t))
    rw [hsh] at z3
    fin_cases k
    · have hPQ : formP (E (s t)) ≠ formQ (E (s t)) := fun k => by have := z3.1 k; simp [corner] at this
      obtain ⟨m, hm⟩ := cent0 g (h.commute_of_fix S hPQ hfix (hrot 1 2 (by decide) (by decide)))
      exact fin 1 2 (by decide) (by decide) m hm
    · have hPQ : formP (E (s t)) ≠ formQ (E (s t)) := fun k => by have := z3.1 k; simp [corner] at this
      obtain ⟨m, hm⟩ := cent1 g (h.commute_of_fix S hPQ hfix (hrot 0 2 (by decide) (by decide)))
      exact fin 0 2 (by decide) (by decide) m hm
    · obtain ⟨τ, hτ⟩ := h.fix_two S hsh
      have hr : std 0 * std 1 = τ := (hτ _ (hrot 0 1 (by decide) (by decide))).resolve_left (by decide)
      rcases hτ g hfix with h1 | h1
      · exact fin 0 1 (by decide) (by decide) 0 (by rw [h1, pow_zero])
      · exact fin 0 1 (by decide) (by decide) 1 (by rw [h1, pow_one, hr])
  by_cases hsg : sg i = sg j
  · exact main j hsg he
  -- opposite orientations: the point lies on a side
  have hside : ∃ e, t e = 0 := by
    by_contra hn
    push_neg at hn
    have hpos : ∀ k, 0 < t k := fun k => lt_of_le_of_ne (ht.1 k) (hn k).symm
    have a := (h.shape_curvePoint S hsT ht i).2
    have b := (h.shape_curvePoint S hsT ht j).2
    rw [← he] at b
    have hz : orient (E (S.curvePoint s i t)) = 0 := by
      cases hi : sg i <;> cases hj : sg j <;> rw [hi, hj] at hsg <;> rw [hi] at a <;> rw [hj] at b <;>
        simp at a b hsg <;> linarith
    have := heron_shape (h.isB (S.curvePoint s i t)) (h.ne _)
    rw [hz, (h.shape_curvePoint S hsT ht _).1] at this
    have := mul_pos (mul_pos (hpos 0) (hpos 1)) (hpos 2)
    linarith
  obtain ⟨e, h0⟩ := hside
  intro k hk
  have hke : k ≠ e := fun h1 => by rw [h1, h0] at hk; exact lt_irrefl _ hk
  rw [main (nb e j) (by rw [sg_nb]; exact Bool.eq_not.2 hsg) (by rw [h.curvePoint_nb S hstd ht h0]; exact he) k hk,
    wt_nb e k hke]

end QOU.Brings.CurveChambers
