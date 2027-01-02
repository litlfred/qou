import MathlibExt.StrandRightWhisker

/-!
# The antisymmetriser, built from the right

The antisymmetriser on main adds the new strand on the left. `candR` adds it on the right, through
`wr`, and crosses it with its left neighbour by `lastCrossing`. `antisymmetriser_right` shows that
the two constructions agree:

  `candR a b (antisymmetriser a b Y n) = qnum a b (n + 1) • antisymmetriser a b Y (n + 1)`.

The proof uses `braid_step` for the last crossing and the uniqueness of the antisymmetriser among
combinations of crossings (`eq_smul_antisymmetriser`).
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ForceOfAStrand

open CategoryTheory MonoidalCategory BraidedCategory MugerCentre

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

omit [BraidedCategory C] in
theorem wr_wr_comm_aux {Z : C} {Y : C} (g : Z ⟶ Z) (b : Y ⊗ Y ⟶ Y ⊗ Y) :
    (g ▷ Y) ▷ Y ≫ (α_ Z Y Y).hom ≫ Z ◁ b ≫ (α_ Z Y Y).inv
      = (α_ Z Y Y).hom ≫ Z ◁ b ≫ (α_ Z Y Y).inv ≫ (g ▷ Y) ▷ Y := by
  rw [associator_naturality_left_assoc, ← whisker_exchange_assoc, associator_inv_naturality_left]

/-- The last crossing through `snoc`. -/
theorem lastCrossing_eq (Y : C) : ∀ n, lastCrossing Y n =
    (snoc Y (n + 1)).inv ≫ (snoc Y n).inv ▷ Y ≫ (α_ _ Y Y).hom ≫ copies Y n ◁ (β_ Y Y).hom ≫
      (α_ _ Y Y).inv ≫ (snoc Y n).hom ▷ Y ≫ (snoc Y (n + 1)).hom
  | 0 => by
    simp only [lastCrossing, firstCrossing, snoc, Iso.trans_inv, Iso.trans_hom, Iso.symm_hom,
      Iso.symm_inv, whiskerLeftIso_inv, whiskerLeftIso_hom, copies]
    monoidal
  | n + 1 => by
    rw [lastCrossing, lastCrossing_eq Y n]
    simp only [snoc, Iso.trans_inv, Iso.trans_hom, whiskerLeftIso_inv, whiskerLeftIso_hom]
    monoidal

theorem lastCrossing_comm (Y : C) (n : ℕ) (g : copies Y n ⟶ copies Y n) :
    wr (wr g) ≫ lastCrossing Y n = lastCrossing Y n ≫ wr (wr g) := by
  rw [lastCrossing_eq]
  simp only [wr, Category.assoc, Iso.hom_inv_id_assoc, comp_whiskerRight]
  rw [hom_inv_whiskerRight_assoc, hom_inv_whiskerRight_assoc,
    reassoc_of% (wr_wr_comm_aux g (β_ Y Y).hom)]

variable [Preadditive C] [MonoidalPreadditive C]
variable {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C]
variable {a b : R} {Y : C}

theorem TwoEigenvalues.last (h : TwoEigenvalues a b Y) : ∀ n,
    lastCrossing Y n ≫ lastCrossing Y n = (a - b) • lastCrossing Y n + (a * b) • 𝟙 _
  | 0 => h.first 0
  | n + 1 => by
    rw [lastCrossing, ← MonoidalCategory.whiskerLeft_comp, h.last n,
      MonoidalPreadditive.whiskerLeft_add, MonoidalLinear.whiskerLeft_smul,
      MonoidalLinear.whiskerLeft_smul, MonoidalCategory.whiskerLeft_id]

theorem lastCrossing_braid (Y : C) : ∀ k,
    lastCrossing Y (k + 1) ≫ wr (lastCrossing Y k) ≫ lastCrossing Y (k + 1)
      = wr (lastCrossing Y k) ≫ lastCrossing Y (k + 1) ≫ wr (lastCrossing Y k)
  | 0 => by
    have e := wr_firstCrossing Y 0
    simp only [lastCrossing] at e ⊢
    rw [e]; exact (firstCrossing_braid Y 0).symm
  | k + 1 => by
    rw [lastCrossing, show lastCrossing Y (k + 1) = Y ◁ lastCrossing Y k from rfl, wr_whiskerLeft,
      ← MonoidalCategory.whiskerLeft_comp, ← MonoidalCategory.whiskerLeft_comp,
      ← MonoidalCategory.whiskerLeft_comp, ← MonoidalCategory.whiskerLeft_comp]
    exact congrArg (Y ◁ ·) (lastCrossing_braid Y k)

/-- The antisymmetriser is the only combination of crossings that is antisymmetric, up to its
scalar. -/
theorem eq_smul_antisymmetriser (h : TwoEigenvalues a b Y) {k : ℕ}
    (hu : ∀ i, 0 < i → i ≤ k → IsUnit (qnum a b i)) {q : copies Y k ⟶ copies Y k} {z : R}
    (hq : Acts (-b) Y k q z) (ha : Antisymm (-b) q) : q = z • antisymmetriser a b Y k := by
  rw [← antisymmetriser_comp hu ha, hq.antisymm_comp (isAntisymmetriser h hu).right]

/-- The next candidate from the right. -/
def candR (a b : R) {Y : C} : ∀ {k : ℕ}, (copies Y k ⟶ copies Y k) →
    (copies Y (k + 1) ⟶ copies Y (k + 1))
  | 0, _ => 𝟙 _
  | n + 1, p => a ^ (n + 1) • wr p - qnum a b (n + 1) • (wr p ≫ lastCrossing Y n ≫ wr p)

theorem candR_acts {k : ℕ} {p : copies Y k ⟶ copies Y k} (hp : Acts (-b) Y k p 1) :
    Acts (-b) Y (k + 1) (candR a b p) (qnum a b (k + 1)) := by
  cases k with
  | zero => simpa [candR, qnum] using Acts.id (c := -b) (Y := Y) 1
  | succ n =>
    have t := Acts.sub (.smul (a ^ (n + 1)) hp.wr)
      (.smul (qnum a b (n + 1)) (.comp (.comp hp.wr (.crossing (lastCrossing_crossing Y n))) hp.wr))
    have e : a ^ (n + 1) * 1 - qnum a b (n + 1) * (1 * -b * 1) = qnum a b (n + 2) := by
      simp only [qnum]; ring
    rw [e] at t
    simpa only [candR, Category.assoc] using t

theorem antisymmetriser_one : antisymmetriser a b Y 1 = 𝟙 _ := by
  simp [antisymmetriser, candidate, qnum]

mutual

theorem candR_antisymm (h : TwoEigenvalues a b Y) : ∀ {n : ℕ},
    (∀ i, 0 < i → i ≤ n → IsUnit (qnum a b i)) → Antisymm (-b) (candR a b (antisymmetriser a b Y n))
  | 0, _ => fun _ hg => (no_crossing_one hg).elim
  | 1, _ => by
    intro g hg
    rcases crossing_cases_right hg with e | ⟨g', hg', _⟩
    · subst e
      have := (braid_step_zero (h.last 0)).1
      rw [candR, antisymmetriser_one, wr_id]
      simpa [qnum] using this
    · exact (no_crossing_one hg').elim
  | k + 2, hu => by
    have hu' : ∀ i, 0 < i → i ≤ k + 1 → IsUnit (qnum a b i) :=
      fun i h0 hi => hu i h0 (hi.trans (Nat.le_succ _))
    have hu'' : ∀ i, 0 < i → i ≤ k → IsUnit (qnum a b i) :=
      fun i h0 hi => hu' i h0 (hi.trans (Nat.le_succ _))
    set p := antisymmetriser a b Y (k + 2) with hp
    set p' := antisymmetriser a b Y (k + 1) with hp'
    have P := isAntisymmetriser h hu
    have Pa := antisymmetriser_acts (a := a) (b := b) Y hu'
    have N0 : candR a b p' = qnum a b (k + 2) • p := candR_eq h hu
    have N : qnum a b (k + 2) • wr p
        = a ^ (k + 1) • wr (wr p') - qnum a b (k + 1) •
          (wr (wr p') ≫ wr (lastCrossing Y k) ≫ wr (wr p')) := by
      rw [← wr_smul, ← N0, candR, wr_sub, wr_smul, wr_smul, wr_comp, wr_comp]
    have F := braid_step (s := lastCrossing Y (k + 1)) (t := wr (lastCrossing Y k))
      (f := wr (wr p')) (E := wr p) k (h.last (k + 1)) (lastCrossing_braid Y k)
      (lastCrossing_comm Y (k + 1) p').symm
      (by rw [← wr_comp, P.left _ (lastCrossing_crossing Y k), wr_smul])
      (by rw [← wr_comp, P.right _ (lastCrossing_crossing Y k), wr_smul])
      (by rw [← wr_comp, Pa.wr.comp_antisymm P.left, one_smul])
      (by rw [← wr_comp, Pa.wr.antisymm_comp P.right, one_smul]) N
    intro g hg
    rcases crossing_cases_right hg with e | ⟨g', hg', e⟩
    · subst e; exact F.1
    · subst e
      have w : wr g' ≫ wr p = (-b) • wr p := by rw [← wr_comp, P.left g' hg', wr_smul]
      simp only [candR, Preadditive.comp_sub, Linear.comp_smul]
      rw [← Category.assoc, w, Linear.smul_comp]; module

theorem candR_eq (h : TwoEigenvalues a b Y) : ∀ {n : ℕ},
    (∀ i, 0 < i → i ≤ n + 1 → IsUnit (qnum a b i)) →
      candR a b (antisymmetriser a b Y n) = qnum a b (n + 1) • antisymmetriser a b Y (n + 1)
  | n, hu => eq_smul_antisymmetriser h hu
      (candR_acts (antisymmetriser_acts Y fun i h0 hi => hu i h0 (hi.trans (Nat.le_succ n))))
      (candR_antisymm h fun i h0 hi => hu i h0 (hi.trans (Nat.le_succ n)))

end

/-- **The antisymmetriser from the right.** -/
theorem antisymmetriser_right (h : TwoEigenvalues a b Y) {n : ℕ}
    (hu : ∀ i, 0 < i → i ≤ n + 1 → IsUnit (qnum a b i)) :
    candR a b (antisymmetriser a b Y n) = qnum a b (n + 1) • antisymmetriser a b Y (n + 1) :=
  candR_eq h hu

end MathlibExt.ForceOfAStrand
