import QOU.Transcendental.MathlibExt.SingularKan.ContinuousHomotopyTime

/-!
# The singular simplicial set fills horns

* `TopCat.hornFilling_toSSet`: the singular simplicial set of a space fills horns.
* `TopCat.mk_eq_of_homotopy`: maps of the simplex that are homotopic relative to the boundary have
  the same class in `SSet.KanPi`.

Archimedean step: T3 `mk_eq_of_homotopy`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ}

/-- The position of a point of the simplex between its last two vertices. -/
noncomputable def lastRatio (z : simplex.{u} (n + 1)) : I :=
  ⟨z.down.1 (Fin.last n).succ / (z.down.1 (Fin.last n).castSucc + z.down.1 (Fin.last n).succ),
    by positivity, div_le_one_of_le₀ (by simp) (by positivity)⟩

/-- **Maps of the simplex that are homotopic relative to the boundary have the same class.** -/
theorem mk_eq_of_homotopy {Y : TopCat.{u}} {y : Y} {a b : Sphere (singVertex y) n}
    (F : C(I × simplex.{u} (n + 1), Y)) (h₀ : ∀ t, F (0, t) = ofSing a.1 t)
    (h₁ : ∀ t, F (1, t) = ofSing b.1 t)
    (hF : ∀ s (t : simplex.{u} (n + 1)) i, t.down.1 i = 0 → F (s, t) = y) :
    KanPi.mk a = KanPi.mk b := by
  let q : simplex.{u} (n + 2) → simplex.{u} (n + 1) := push (SimplexCategory.σ (Fin.last (n + 1)))
  have hq : Continuous q := (SimplexCategory.toTop.map _).hom.continuous
  have c := continuous_homotopy_time F hq lastRatio fun z => by
    by_cases hz : z.down.1 (Fin.last (n + 1)).castSucc + z.down.1 (Fin.last (n + 1)).succ = 0
    · right
      have : (q z).down.1 (Fin.last (n + 1)) = 0 := by
        by_contra H
        obtain ⟨j, hj, hj'⟩ := (push_ne_zero_iff _ z _).mp H
        have hz' := add_eq_zero.mp hz
        rcases Fin.eq_castSucc_or_eq_last j with ⟨j, rfl⟩ | rfl
        · have : (SimplexCategory.σ (Fin.last (n + 1))).toOrderHom j.castSucc = j :=
            Fin.predAbove_last_castSucc
          rw [this] at hj; subst hj; exact hj' hz'.1
        · exact hj' hz'.2
      exact fun t => (hF _ _ _ this).trans (hF _ _ _ this).symm
    · left
      refine Topology.IsInducing.subtypeVal.continuousAt_iff.mpr ?_
      refine ContinuousAt.div (NNReal.continuous_coe.comp (continuous_coord _)).continuousAt
        ((NNReal.continuous_coe.comp (continuous_coord _)).add
          (NNReal.continuous_coe.comp (continuous_coord _))).continuousAt ?_
      exact_mod_cast hz
  refine Sphere.bounds_last_two.mp ⟨mkSing ⟨_, c⟩, fun j => sing_ext fun t => ?_⟩
  change F (lastRatio (push (SimplexCategory.δ j) t), q (push (SimplexCategory.δ j) t)) = _
  let l : Fin (n + 2) := Fin.last (n + 1)
  have h₂ : q (push (SimplexCategory.δ l.castSucc) t) = t := by
    change push _ _ = _
    rw [← push_comp, SimplexCategory.δ_comp_σ_self]
    exact ConcreteCategory.congr_hom (SimplexCategory.toTop.map_id _) t
  have h₃ : q (push (SimplexCategory.δ l.succ) t) = t := by
    change push _ _ = _
    rw [← push_comp, SimplexCategory.δ_comp_σ_succ]
    exact ConcreteCategory.congr_hom (SimplexCategory.toTop.map_id _) t
  by_cases hj : j = l.succ
  · subst hj
    have e : lastRatio (push (SimplexCategory.δ l.succ) t) = 0 := by
      refine Subtype.ext ?_
      change ((push (SimplexCategory.δ l.succ) t).down.1 l.succ : ℝ) / _ = 0
      rw [push_δ_self, NNReal.coe_zero, zero_div]
    rw [h₃, e, h₀]
    dsimp only
    rw [if_neg (show ¬(l.succ : ℕ) = n + 1 by change ¬n + 1 + 1 = n + 1; omega),
      if_pos (show (l.succ : ℕ) = n + 2 from rfl)]
  by_cases hj' : j = l.castSucc
  · subst hj'
    dsimp only
    rw [h₂, if_pos (show (l.castSucc : ℕ) = n + 1 from rfl), ← h₁]
    by_cases ht : t.down.1 l = 0
    · rw [hF _ _ l ht, hF _ _ l ht]
    · refine congrArg (fun s => F (s, t)) (Subtype.ext ?_)
      have e : (push (SimplexCategory.δ l.castSucc) t).down.1 l.succ = t.down.1 l := by
        rw [← Fin.succAbove_castSucc_self, push_δ_succAbove]
      change ((push (SimplexCategory.δ l.castSucc) t).down.1 l.succ : ℝ) /
        ((push (SimplexCategory.δ l.castSucc) t).down.1 l.castSucc +
          (push (SimplexCategory.δ l.castSucc) t).down.1 l.succ) = 1
      rw [push_δ_self, e, NNReal.coe_zero, zero_add]
      exact div_self (NNReal.coe_ne_zero.mpr ht)
  · have hj₁ : (j : ℕ) ≠ n + 2 := fun h => hj (Fin.ext h)
    have hj₂ : (j : ℕ) ≠ n + 1 := fun h => hj' (Fin.ext h)
    dsimp only
    rw [if_neg hj₂, if_neg hj₁]
    refine hF _ _ (⟨j, by omega⟩ : Fin (n + 2)) ?_
    by_contra H
    obtain ⟨i, hi, hi'⟩ := (push_ne_zero_iff _ _ _).mp H
    refine hi' ?_
    have : i = j := by
      rcases Fin.eq_castSucc_or_eq_last i with ⟨i, rfl⟩ | rfl
      · have : (SimplexCategory.σ (Fin.last (n + 1))).toOrderHom i.castSucc = i :=
          Fin.predAbove_last_castSucc
        exact Fin.ext (congrArg Fin.val (this.symm.trans hi) :)
      · have : (SimplexCategory.σ (Fin.last (n + 1))).toOrderHom (Fin.last (n + 2)) =
          Fin.last (n + 1) := Fin.predAbove_right_last
        exact absurd (congrArg Fin.val (this.symm.trans hi)).symm hj₂
    rw [this]; exact push_δ_self j t

end TopCat
