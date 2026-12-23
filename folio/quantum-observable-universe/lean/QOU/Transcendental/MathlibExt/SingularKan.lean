import MathlibExt.KanComplex.Fibration
import MathlibExt.KanComplex.FibrationLow
import QOU.Transcendental.MathlibExt.TopologicalHorn

/-!
# The singular simplicial set fills horns

* `TopCat.hornFilling_toSSet`: the singular simplicial set of a space fills horns.
* `TopCat.mk_eq_of_homotopy`: maps of the simplex that are homotopic relative to the boundary have
  the same class in `SSet.KanPi`.
-/

open CategoryTheory Opposite Simplicial Topology unitInterval NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ}

/-- A singular simplex, from a continuous map. -/
def mkSing {Y : TopCat.{u}} (f : C(simplex.{u} n, Y)) : (toSSet.obj Y) _⦋n⦌ := ⟨ofHom f⟩

theorem ofSing_mkSing {Y : TopCat.{u}} (f : C(simplex.{u} n, Y)) (t : simplex.{u} n) :
    ofSing (mkSing f) t = f t := rfl

theorem sing_ext {Y : TopCat.{u}} {s s' : (toSSet.obj Y) _⦋n⦌} (h : ∀ t, ofSing s t = ofSing s' t) :
    s = s' := ULift.ext _ _ (TopCat.hom_ext (ContinuousMap.ext h))

theorem ofSing_δ {Y : TopCat.{u}} (s : (toSSet.obj Y) _⦋n + 1⦌) (i : Fin (n + 2)) (t : simplex.{u} n) :
    ofSing ((toSSet.obj Y).δ i s) t = ofSing s (push (SimplexCategory.δ i) t) := rfl

theorem ofSing_map {Y Z : TopCat.{u}} (f : Y ⟶ Z) (s : (toSSet.obj Y) _⦋n⦌) (t : simplex.{u} n) :
    ofSing ((toSSet.map f).app _ s) t = f (ofSing s t) := rfl

instance : Subsingleton (simplex.{u} 0) :=
  ⟨fun s t => (eq_bary s fun i j => by rw [Fin.subsingleton_one.elim i j]).trans
    (eq_bary t fun i j => by rw [Fin.subsingleton_one.elim i j]).symm⟩

/-- The vertex of the singular simplicial set given by a point. -/
def singVertex {Y : TopCat.{u}} (y : Y) : (toSSet.obj Y) _⦋0⦌ := mkSing (.const _ y)

theorem ofSing_pt {Y : TopCat.{u}} (y : Y) (n : ℕ) (t : simplex.{u} n) :
    ofSing (pt (singVertex y) n) t = y := rfl

theorem ofSing_eq_of_push {Y : TopCat.{u}} (k : Fin (n + 3))
    (y : Fin (n + 3) → (toSSet.obj Y) _⦋n + 1⦌)
    (h : ∀ i j : Fin (n + 2), i ≤ j → i.castSucc ≠ k → j.succ ≠ k →
      (toSSet.obj Y).δ i (y j.succ) = (toSSet.obj Y).δ j (y i.castSucc))
    (i j : Fin (n + 3)) (hi : i ≠ k) (hj : j ≠ k) (s t : simplex.{u} (n + 1))
    (e : push (SimplexCategory.δ i) s = push (SimplexCategory.δ j) t) :
    ofSing (y i) s = ofSing (y j) t := by
  have main (i j : Fin (n + 3)) (hij : i < j) (hi : i ≠ k) (hj : j ≠ k) (s t : simplex.{u} (n + 1))
      (e : push (SimplexCategory.δ i) s = push (SimplexCategory.δ j) t) :
      ofSing (y i) s = ofSing (y j) t := by
    obtain ⟨j, rfl⟩ := Fin.eq_succ_of_ne_zero (Fin.ne_zero_of_lt hij)
    obtain ⟨i, rfl⟩ := Fin.exists_castSucc_eq.mpr (Fin.ne_last_of_lt hij)
    have hij := Fin.castSucc_lt_succ_iff.mp hij
    have ht : t.down.1 i = 0 := by
      rw [← push_δ_succAbove j.succ t i, ← e,
        Fin.succAbove_of_castSucc_lt _ _ (Fin.castSucc_lt_succ_iff.mpr hij), push_δ_self]
    let w := dropCoord i ⟨t, ht⟩
    have hw : push (SimplexCategory.δ i) w = t := push_dropCoord i ⟨t, ht⟩
    have hw' : push (SimplexCategory.δ j) w = s := by
      refine push_δ_injective i.castSucc ?_
      rw [e, ← hw, ← push_comp, ← push_comp, SimplexCategory.δ_comp_δ hij]
    have := congrArg (fun a => ofSing a w) (h i j hij hi hj)
    rw [← hw, ← hw']
    exact this.symm
  rcases lt_trichotomy i j with hij | rfl | hij
  · exact main i j hij hi hj s t e
  · rw [push_δ_injective i e]
  · exact (main j i hij hj hi t s e.symm).symm

/-- **The singular simplicial set fills horns.** -/
instance hornFilling_toSSet (Y : TopCat.{u}) : HornFilling (toSSet.obj Y) where
  fill_zero k y := by
    obtain ⟨g, hg⟩ := exists_horn_filler k (fun _ => (ofSing y).hom)
      fun _ _ _ _ s t _ => congrArg (ofSing y) (Subsingleton.elim s t)
    exact ⟨mkSing g, fun i hi => sing_ext fun t => hg i hi t⟩
  fill n k y h := by
    obtain ⟨g, hg⟩ := exists_horn_filler k (fun i => (ofSing (y i)).hom) (ofSing_eq_of_push k y h)
    exact ⟨mkSing g, fun i hi => sing_ext fun t => hg i hi t⟩

/-- A homotopy, evaluated at a time that may be discontinuous where the homotopy is constant. -/
theorem continuous_homotopy_time {A B Y : Type*} [TopologicalSpace A] [TopologicalSpace B]
    [TopologicalSpace Y] (F : C(I × B, Y)) {q : A → B} (hq : Continuous q) (φ : A → I)
    (h : ∀ a, ContinuousAt φ a ∨ ∀ t, F (t, q a) = F (φ a, q a)) :
    Continuous fun a => F (φ a, q a) := by
  refine continuous_iff_continuousAt.mpr fun a => ?_
  rcases h a with h | h
  · exact F.continuous.continuousAt.comp (h.prodMk hq.continuousAt)
  · let G : C(B, C(I, Y)) := (F.comp ⟨Prod.swap, continuous_swap⟩).curry
    refine tendsto_nhds.mpr fun U hU hUa => ?_
    have hO : IsOpen {g : C(I, Y) | Set.MapsTo g Set.univ U} :=
      ContinuousMap.isOpen_setOf_mapsTo isCompact_univ hU
    refine Filter.mem_of_superset ((hO.preimage (G.continuous.comp hq)).mem_nhds ?_)
      fun b hb => hb (Set.mem_univ (φ b))
    intro t _
    change F (t, q a) ∈ U
    rw [h t]; exact hUa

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
