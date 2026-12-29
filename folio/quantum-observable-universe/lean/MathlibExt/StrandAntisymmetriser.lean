import MathlibExt.ExteriorStates

/-!
# The antisymmetriser of a strand whose crossing has two eigenvalues

`C` is a braided monoidal category, linear over a commutative ring `R`, and `Y` an object whose
crossing with itself has the two eigenvalues `a` and `-b`: `β² = (a - b) β + a b`. For a crossing
`r` times a Hecke operator with eigenvalues `q`, `-q⁻¹`, take `a = r q` and `b = r q⁻¹`. Exterior
powers are taken with the scalar `c = -b`.

* `qnum a b k = a^(k-1) + a^(k-2) b + ⋯ + b^(k-1)`. It is `r^(k-1) [k]`.
* `antisymmetriser`: the projection to the antisymmetric part of `k` copies, by recursion. It uses
  the inverses of `qnum a b i` for `i ≤ k`.
* `antisymmetriser_comp`: it fixes every antisymmetric map.
* `candidate_antisymm`: the next candidate is antisymmetric, also when `qnum a b (k + 1)` is zero.
* `slide_value`: if `Y` has degree `k` and trivial determinant, the volume form closes one crossing
  to the scalar `a^k / qnum a b k`.

No basis, rank or fibre functor is used.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ForceOfAStrand

open CategoryTheory MonoidalCategory BraidedCategory MugerCentre

universe v u w

/-- `a^(k-1) + a^(k-2) b + ⋯ + b^(k-1)`. -/
def qnum {R : Type w} [CommRing R] (a b : R) : ℕ → R
  | 0 => 0
  | k + 1 => a ^ k + b * qnum a b k

theorem qnum_succ' {R : Type w} [CommRing R] (a b : R) (k : ℕ) :
    qnum a b (k + 1) = a * qnum a b k + b ^ k := by
  induction k with
  | zero => simp [qnum]
  | succ k ih =>
    change a ^ (k + 1) + b * qnum a b (k + 1) = a * (a ^ k + b * qnum a b k) + b ^ (k + 1)
    rw [ih]; ring

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

/-- The crossing of the first two of `k + 2` copies. -/
def firstCrossing (Y : C) (k : ℕ) : copies Y (k + 2) ⟶ copies Y (k + 2) :=
  (α_ Y Y (copies Y k)).inv ≫ (β_ Y Y).hom ▷ copies Y k ≫ (α_ Y Y (copies Y k)).hom

theorem firstCrossing_comm {Y : C} {k : ℕ} (g : copies Y k ⟶ copies Y k) :
    firstCrossing Y k ≫ Y ◁ (Y ◁ g) = Y ◁ (Y ◁ g) ≫ firstCrossing Y k := by
  simp only [firstCrossing, Category.assoc]
  rw [associator_inv_naturality_right_assoc, whisker_exchange_assoc]
  simp

/-- The braid relation for the first three of `k + 3` copies. -/
theorem firstCrossing_braid (Y : C) (k : ℕ) :
    firstCrossing Y (k + 1) ≫ Y ◁ firstCrossing Y k ≫ firstCrossing Y (k + 1)
      = Y ◁ firstCrossing Y k ≫ firstCrossing Y (k + 1) ≫ Y ◁ firstCrossing Y k := by
  have h := BraidedCategory.yang_baxter Y Y Y
  have l : firstCrossing Y (k + 1) ≫ Y ◁ firstCrossing Y k ≫ firstCrossing Y (k + 1)
      = 𝟙 (Y ⊗ (Y ⊗ (Y ⊗ copies Y k))) ⊗≫ ((α_ Y Y Y).inv ≫ (β_ Y Y).hom ▷ Y ≫ (α_ Y Y Y).hom ≫ Y ◁ (β_ Y Y).hom ≫
        (α_ Y Y Y).inv ≫ (β_ Y Y).hom ▷ Y ≫ (α_ Y Y Y).hom) ▷ copies Y k ⊗≫
        𝟙 (Y ⊗ (Y ⊗ (Y ⊗ copies Y k))) := by
    simp only [firstCrossing, copies]; monoidal
  have r : Y ◁ firstCrossing Y k ≫ firstCrossing Y (k + 1) ≫ Y ◁ firstCrossing Y k
      = 𝟙 (Y ⊗ (Y ⊗ (Y ⊗ copies Y k))) ⊗≫ (Y ◁ (β_ Y Y).hom ≫ (α_ Y Y Y).inv ≫ (β_ Y Y).hom ▷ Y ≫
        (α_ Y Y Y).hom ≫ Y ◁ (β_ Y Y).hom) ▷ copies Y k ⊗≫
        𝟙 (Y ⊗ (Y ⊗ (Y ⊗ copies Y k))) := by
    simp only [firstCrossing, copies]; monoidal
  rw [l, r, h]

/-- A crossing of neighbours is the first one or comes later. -/
theorem crossing_cases {Y : C} {k : ℕ} {P : (copies Y (k + 2) ⟶ copies Y (k + 2)) → Prop}
    {g : copies Y (k + 2) ⟶ copies Y (k + 2)} (hg : Crossing Y (k + 2) g)
    (h1 : P (firstCrossing Y k)) (h2 : ∀ g', Crossing Y (k + 1) g' → P (Y ◁ g')) : P g := by
  cases hg with
  | first => exact h1
  | later h => exact h2 _ h

variable [Preadditive C] [MonoidalPreadditive C]
variable {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C]

omit [BraidedCategory C] in
theorem whiskerLeft_sub' (X : C) {A B : C} (f g : A ⟶ B) : X ◁ (f - g) = X ◁ f - X ◁ g :=
  (tensorLeft X).map_sub

/-- **Two eigenvalues**: the crossing of `Y` with itself is a root of `(x - a)(x + b)`. -/
def TwoEigenvalues (a b : R) (Y : C) : Prop :=
  (β_ Y Y).hom ≫ (β_ Y Y).hom = (a - b) • (β_ Y Y).hom + (a * b) • 𝟙 _

theorem TwoEigenvalues.first {a b : R} {Y : C} (h : TwoEigenvalues a b Y) (k : ℕ) :
    firstCrossing Y k ≫ firstCrossing Y k = (a - b) • firstCrossing Y k + (a * b) • 𝟙 _ := by
  have e : firstCrossing Y k ≫ firstCrossing Y k = (α_ Y Y (copies Y k)).inv ≫
      ((β_ Y Y).hom ≫ (β_ Y Y).hom) ▷ copies Y k ≫ (α_ Y Y (copies Y k)).hom := by
    simp [firstCrossing]
  rw [e, h]
  simp [firstCrossing, MonoidalPreadditive.add_whiskerRight, MonoidalLinear.smul_whiskerRight]

/-- Combinations of products of crossings, with the scalar by which they act on antisymmetric
maps. -/
inductive Acts (c : R) (Y : C) : ∀ k, (copies Y k ⟶ copies Y k) → R → Prop
  | id (k : ℕ) : Acts c Y k (𝟙 _) 1
  | crossing {k : ℕ} {g : copies Y k ⟶ copies Y k} (h : Crossing Y k g) : Acts c Y k g c
  | comp {k : ℕ} {g g' : copies Y k ⟶ copies Y k} {z z' : R} (h : Acts c Y k g z)
      (h' : Acts c Y k g' z') : Acts c Y k (g ≫ g') (z * z')
  | sub {k : ℕ} {g g' : copies Y k ⟶ copies Y k} {z z' : R} (h : Acts c Y k g z)
      (h' : Acts c Y k g' z') : Acts c Y k (g - g') (z - z')
  | smul {k : ℕ} {g : copies Y k ⟶ copies Y k} {z : R} (t : R) (h : Acts c Y k g z) :
      Acts c Y k (t • g) (t * z)

theorem Acts.whisker {c z : R} {Y : C} {k : ℕ} {g : copies Y k ⟶ copies Y k}
    (h : Acts c Y k g z) : Acts c Y (k + 1) (Y ◁ g) z := by
  induction h with
  | id => rw [MonoidalCategory.whiskerLeft_id]; exact .id _
  | crossing h => exact .crossing (.later h)
  | comp _ _ h h' => rw [MonoidalCategory.whiskerLeft_comp]; exact .comp h h'
  | sub _ _ h h' => rw [whiskerLeft_sub']; exact .sub h h'
  | smul t _ h => rw [MonoidalLinear.whiskerLeft_smul]; exact .smul t h

/-- Every crossing of neighbours multiplies `f` by `c`, for a map into `k` copies. -/
def CoAntisymm (c : R) {Y : C} {k : ℕ} {Z : C} (f : Z ⟶ copies Y k) : Prop :=
  ∀ g, Crossing Y k g → f ≫ g = c • f

theorem Acts.comp_antisymm {c z : R} {Y : C} {k : ℕ} {g : copies Y k ⟶ copies Y k}
    (h : Acts c Y k g z) {Z : C} {f : copies Y k ⟶ Z} (hf : Antisymm c f) : g ≫ f = z • f := by
  induction h with
  | id => simp
  | crossing h => exact hf _ h
  | comp _ _ h h' => rw [Category.assoc, h', Linear.comp_smul, h, smul_smul, mul_comm]
  | sub _ _ h h' => rw [Preadditive.sub_comp, h, h', sub_smul]
  | smul t _ h => rw [Linear.smul_comp, h, smul_smul]

theorem Acts.antisymm_comp {c z : R} {Y : C} {k : ℕ} {g : copies Y k ⟶ copies Y k}
    (h : Acts c Y k g z) {Z : C} {f : Z ⟶ copies Y k} (hf : CoAntisymm c f) :
    f ≫ g = z • f := by
  induction h with
  | id => simp
  | crossing h => exact hf _ h
  | comp _ _ h h' => rw [← Category.assoc, h, Linear.smul_comp, h', smul_smul]
  | sub _ _ h h' => rw [Preadditive.comp_sub, h, h', sub_smul]
  | smul t _ h => rw [Linear.comp_smul, h, smul_smul]

/-- `qnum a b (k + 1)` times the next antisymmetriser, made from a projection `p` on `k` copies. -/
def candidate (a b : R) {Y : C} : ∀ {k : ℕ}, (copies Y k ⟶ copies Y k) →
    (copies Y (k + 1) ⟶ copies Y (k + 1))
  | 0, _ => 𝟙 _
  | k + 1, p => a ^ (k + 1) • Y ◁ p - qnum a b (k + 1) • (Y ◁ p ≫ firstCrossing Y k ≫ Y ◁ p)

/-- **The antisymmetriser** on `k` copies of `Y`. -/
noncomputable def antisymmetriser (a b : R) (Y : C) : ∀ k, copies Y k ⟶ copies Y k
  | 0 => 𝟙 _
  | k + 1 => Ring.inverse (qnum a b (k + 1)) • candidate a b (antisymmetriser a b Y k)

theorem candidate_acts {a b : R} {Y : C} {k : ℕ} {p : copies Y k ⟶ copies Y k}
    (h : Acts (-b) Y k p 1) : Acts (-b) Y (k + 1) (candidate a b p) (qnum a b (k + 1)) := by
  cases k with
  | zero => have := Acts.id (c := -b) (Y := Y) 1; simpa [candidate, qnum] using this
  | succ k =>
    have t := Acts.sub (.smul (a ^ (k + 1)) h.whisker)
      (.smul (qnum a b (k + 1)) (.comp h.whisker (.comp (.crossing (.first k)) h.whisker)))
    have e : a ^ (k + 1) * 1 - qnum a b (k + 1) * (1 * (-b * 1)) = qnum a b (k + 2) := by
      rw [qnum.eq_def a b (k + 2)]; ring
    rw [← e]; exact t

theorem antisymmetriser_acts {a b : R} (Y : C) : ∀ {k : ℕ},
    (∀ i, 0 < i → i ≤ k → IsUnit (qnum a b i)) → Acts (-b) Y k (antisymmetriser a b Y k) 1
  | 0, _ => .id 0
  | k + 1, h => by
    have t := Acts.smul (Ring.inverse (qnum a b (k + 1)))
      (candidate_acts (a := a) (antisymmetriser_acts Y fun i h0 hi => h i h0 (hi.trans (Nat.le_succ k))))
    rw [Ring.inverse_mul_cancel _ (h _ k.succ_pos le_rfl)] at t
    exact t

/-- What the recursion needs from the antisymmetriser on `k` copies. -/
structure IsAntisymmetriser (b : R) {Y : C} {k : ℕ} (p : copies Y k ⟶ copies Y k) : Prop where
  left : Antisymm (-b) p
  right : CoAntisymm (-b) p

variable {a b : R} {Y : C}

/-- The step of the recursion that uses the braid relation. -/
theorem candidate_first (h : TwoEigenvalues a b Y) {k : ℕ} {p : copies Y k ⟶ copies Y k}
    (ha : Acts (-b) Y k p 1) {e : copies Y (k + 1) ⟶ copies Y (k + 1)}
    (he : IsAntisymmetriser b e) (hn : qnum a b (k + 1) • e = candidate a b p) :
    firstCrossing Y k ≫ candidate a b e = (-b) • candidate a b e ∧
      candidate a b e ≫ firstCrossing Y k = (-b) • candidate a b e := by
  have H := h.first k
  set s := firstCrossing Y k with hs
  cases k with
  | zero =>
    have e1 : e = 𝟙 _ := by simpa [qnum, candidate] using hn
    subst e1
    simp only [candidate, qnum, MonoidalCategory.whiskerLeft_id, Category.id_comp,
      Category.comp_id, ← hs]
    constructor
    · rw [Preadditive.comp_sub, Linear.comp_smul, Linear.comp_smul, H, Category.comp_id]; module
    · rw [Preadditive.sub_comp, Linear.smul_comp, Linear.smul_comp, H, Category.id_comp]; module
  | succ k =>
    set t := Y ◁ firstCrossing Y k with ht
    set f := Y ◁ (Y ◁ p) with hf
    set E := Y ◁ e with hE
    set n := qnum a b (k + 1) with hn'
    have B : s ≫ t ≫ s = t ≫ s ≫ t := firstCrossing_braid Y k
    have cf : s ≫ f = f ≫ s := firstCrossing_comm p
    have tE : t ≫ E = (-b) • E := by
      rw [ht, hE, ← MonoidalCategory.whiskerLeft_comp, show firstCrossing Y k ≫ e = _ from he.left _ (.first k),
        MonoidalLinear.whiskerLeft_smul]
    have Et : E ≫ t = (-b) • E := by
      rw [ht, hE, ← MonoidalCategory.whiskerLeft_comp, show e ≫ firstCrossing Y k = _ from he.right _ (.first k),
        MonoidalLinear.whiskerLeft_smul]
    have fE : f ≫ E = E := by
      rw [hf, hE, ← MonoidalCategory.whiskerLeft_comp, ha.whisker.comp_antisymm he.left, one_smul]
    have Ef : E ≫ f = E := by
      rw [hf, hE, ← MonoidalCategory.whiskerLeft_comp, ha.whisker.antisymm_comp he.right, one_smul]
    have N : qnum a b (k + 2) • E = a ^ (k + 1) • f - n • (f ≫ t ≫ f) := by
      rw [hE, ← MonoidalLinear.whiskerLeft_smul, hn]
      simp only [candidate, whiskerLeft_sub', MonoidalLinear.whiskerLeft_smul,
        MonoidalCategory.whiskerLeft_comp, hf, ht, hn']
    have L : qnum a b (k + 2) • (E ≫ s ≫ E) = a ^ (k + 1) • (s ≫ E) - n • (f ≫ t ≫ s ≫ E) := by
      rw [← Linear.smul_comp, N, Preadditive.sub_comp, Linear.smul_comp, Linear.smul_comp,
        ← Category.assoc f s E, ← cf, Category.assoc, fE]
      simp only [Category.assoc]
      rw [← Category.assoc f s E, ← cf, Category.assoc, fE]
    have M : qnum a b (k + 2) • (E ≫ s ≫ E) = a ^ (k + 1) • (E ≫ s) - n • (E ≫ s ≫ t ≫ f) := by
      rw [← Linear.comp_smul, ← Linear.comp_smul, N, Preadditive.comp_sub, Preadditive.comp_sub,
        Linear.comp_smul, Linear.comp_smul, Linear.comp_smul, Linear.comp_smul, cf,
        ← Category.assoc E f s, Ef, ← Category.assoc s f _, cf, Category.assoc f s _,
        ← Category.assoc E f _, Ef]
    have c1 : candidate a b e = a ^ (k + 2) • E - (a ^ (k + 1) • (s ≫ E) - n • (f ≫ t ≫ s ≫ E)) := by
      rw [← L]; rfl
    have c2 : candidate a b e = a ^ (k + 2) • E - (a ^ (k + 1) • (E ≫ s) - n • (E ≫ s ≫ t ≫ f)) := by
      rw [← M]; rfl
    have q1 : s ≫ s ≫ E = (a - b) • (s ≫ E) + (a * b) • E := by
      rw [← Category.assoc, H, Preadditive.add_comp, Linear.smul_comp, Linear.smul_comp,
        Category.id_comp]
    have q2 : (E ≫ s) ≫ s = (a - b) • (E ≫ s) + (a * b) • E := by
      rw [Category.assoc, H, Preadditive.comp_add, Linear.comp_smul, Linear.comp_smul,
        Category.comp_id]
    have b1 : s ≫ f ≫ t ≫ s ≫ E = (-b) • (f ≫ t ≫ s ≫ E) := by
      rw [← Category.assoc s f, cf, Category.assoc]
      have : s ≫ t ≫ s ≫ E = (-b) • (t ≫ s ≫ E) := by
        have := B =≫ E
        simp only [Category.assoc] at this
        rw [this, tE, Linear.comp_smul, Linear.comp_smul]
      rw [this, Linear.comp_smul]
    have b2 : (E ≫ s ≫ t ≫ f) ≫ s = (-b) • (E ≫ s ≫ t ≫ f) := by
      simp only [Category.assoc]
      rw [← cf]
      have : E ≫ s ≫ t ≫ s ≫ f = (E ≫ s ≫ t ≫ s) ≫ f := by simp only [Category.assoc]
      rw [this, B, ← Category.assoc E t, Et, Linear.smul_comp, Linear.smul_comp]
      simp only [Category.assoc]
    constructor
    · rw [c1]
      simp only [Preadditive.comp_sub, Linear.comp_smul, q1, b1]
      rw [pow_succ a (k + 1)]; module
    · rw [c2]
      simp only [Preadditive.sub_comp, Linear.smul_comp, q2, b2]
      rw [pow_succ a (k + 1)]; module

/-- The next candidate is antisymmetric on both sides. Its own number `qnum a b (k + 1)` need not
be invertible. -/
theorem candidate_isAntisymmetriser (h : TwoEigenvalues a b Y) : ∀ {k : ℕ},
    (∀ i, 0 < i → i ≤ k → IsUnit (qnum a b i)) →
    IsAntisymmetriser b (candidate a b (antisymmetriser a b Y k))
  | 0, _ => ⟨fun _ hg => (no_crossing_one hg).elim, fun _ hg => (no_crossing_one hg).elim⟩
  | k + 1, hu => by
    have hu' : ∀ i, 0 < i → i ≤ k → IsUnit (qnum a b i) :=
      fun i h0 hi => hu i h0 (hi.trans (Nat.le_succ k))
    have ih := candidate_isAntisymmetriser h hu'
    have he : IsAntisymmetriser b (antisymmetriser a b Y (k + 1)) :=
      ⟨fun g hg => by rw [antisymmetriser, Linear.comp_smul, ih.left g hg, smul_comm],
        fun g hg => by rw [antisymmetriser, Linear.smul_comp, ih.right g hg, smul_comm]⟩
    have hn : qnum a b (k + 1) • antisymmetriser a b Y (k + 1)
        = candidate a b (antisymmetriser a b Y k) := by
      rw [antisymmetriser, smul_smul, Ring.mul_inverse_cancel _ (hu _ k.succ_pos le_rfl), one_smul]
    have F := candidate_first h (antisymmetriser_acts Y hu') he hn
    constructor
    · refine fun g hg => crossing_cases (P := fun g => g ≫ _ = _) hg F.1 fun g hg => ?_
      · have w : Y ◁ g ≫ Y ◁ antisymmetriser a b Y (k + 1)
            = (-b) • Y ◁ antisymmetriser a b Y (k + 1) := by
          rw [← MonoidalCategory.whiskerLeft_comp, he.left g hg, MonoidalLinear.whiskerLeft_smul]
        simp only [candidate, Preadditive.comp_sub, Linear.comp_smul]
        rw [← Category.assoc, w, Linear.smul_comp]; module
    · refine fun g hg => crossing_cases (P := fun g => _ ≫ g = _) hg F.2 fun g hg => ?_
      · have w : Y ◁ antisymmetriser a b Y (k + 1) ≫ Y ◁ g
            = (-b) • Y ◁ antisymmetriser a b Y (k + 1) := by
          rw [← MonoidalCategory.whiskerLeft_comp, he.right g hg, MonoidalLinear.whiskerLeft_smul]
        simp only [candidate, Preadditive.sub_comp, Linear.smul_comp, Category.assoc]
        rw [w, Linear.comp_smul, Linear.comp_smul]; module

theorem candidate_antisymm (h : TwoEigenvalues a b Y) {k : ℕ}
    (hu : ∀ i, 0 < i → i ≤ k → IsUnit (qnum a b i)) :
    Antisymm (-b) (candidate a b (antisymmetriser a b Y k)) :=
  (candidate_isAntisymmetriser h hu).left

theorem isAntisymmetriser (h : TwoEigenvalues a b Y) {k : ℕ}
    (hu : ∀ i, 0 < i → i ≤ k → IsUnit (qnum a b i)) :
    IsAntisymmetriser b (antisymmetriser a b Y k) := by
  cases k with
  | zero => exact ⟨fun _ hg => (by cases hg), fun _ hg => (by cases hg)⟩
  | succ k =>
    have ih := candidate_isAntisymmetriser h fun i h0 hi => hu i h0 (hi.trans (Nat.le_succ k))
    exact ⟨fun g hg => by rw [antisymmetriser, Linear.comp_smul, ih.left g hg, smul_comm],
      fun g hg => by rw [antisymmetriser, Linear.smul_comp, ih.right g hg, smul_comm]⟩

/-- **The antisymmetriser fixes every antisymmetric map.** -/
theorem antisymmetriser_comp {k : ℕ} (hu : ∀ i, 0 < i → i ≤ k → IsUnit (qnum a b i)) {Z : C}
    {f : copies Y k ⟶ Z} (hf : Antisymm (-b) f) : antisymmetriser a b Y k ≫ f = f := by
  rw [(antisymmetriser_acts Y hu).comp_antisymm hf, one_smul]

/-- A volume form `vol` of degree `k` with its coform, both antisymmetric, as the top exterior
power of a two-eigenvalue strand gives them. -/
structure VolumePair (a b : R) (Y : C) (k : ℕ) where
  /-- the volume form -/
  vol : copies Y k ⟶ 𝟙_ C
  /-- the coform -/
  covol : 𝟙_ C ⟶ copies Y k
  covol_vol : covol ≫ vol = 𝟙 _
  vol_covol : vol ≫ covol = antisymmetriser a b Y k
  anti : Antisymm (-b) vol
  coanti : CoAntisymm (-b) covol

/-- **The top exterior power gives the volume form and its coform.** So for a two-eigenvalue strand
the coform is not a separate datum. -/
noncomputable def volumePair (h : TwoEigenvalues a b Y) {k : ℕ}
    (hu : ∀ i, 0 < i → i ≤ k → IsUnit (qnum a b i)) (E : ExteriorPower (-b) Y k)
    (i : E.obj ≅ 𝟙_ C) : VolumePair a b Y k where
  vol := E.π ≫ i.hom
  covol := i.inv ≫ E.desc _ (isAntisymmetriser h hu).left
  covol_vol := by
    have t : E.desc _ (isAntisymmetriser h hu).left ≫ E.π = 𝟙 _ := E.uniq _ _ (by
      rw [← Category.assoc, E.fac, antisymmetriser_comp hu E.anti, Category.comp_id])
    rw [Category.assoc, ← Category.assoc _ E.π, t]; simp
  vol_covol := by simp [E.fac]
  anti g hg := by rw [← Category.assoc, E.anti g hg, Linear.smul_comp]
  coanti g hg := by
    have t : E.desc _ (isAntisymmetriser h hu).left ≫ g
        = (-b) • E.desc _ (isAntisymmetriser h hu).left := E.uniq _ _ (by
      rw [← Category.assoc, E.fac, (isAntisymmetriser h hu).right g hg, Linear.comp_smul, E.fac])
    rw [Category.assoc, t, Linear.comp_smul]

namespace VolumePair

variable {k : ℕ} (S : VolumePair a b Y k)

theorem covol_comp (hu : ∀ i, 0 < i → i ≤ k → IsUnit (qnum a b i)) :
    S.covol ≫ antisymmetriser a b Y k = S.covol := by
  rw [(antisymmetriser_acts Y hu).antisymm_comp S.coanti, one_smul]

/-- **The volume form closes one crossing to a scalar**: this is where `Λᵏ⁺¹ Y = 0` is used. -/
theorem slide_value {a b : R} {k : ℕ} (S : VolumePair a b Y (k + 1)) (h : TwoEigenvalues a b Y)
    (hu : ∀ i, 0 < i → i ≤ k + 1 → IsUnit (qnum a b i))
    (top : ∀ {Z : C} (f : copies Y (k + 2) ⟶ Z), Antisymm (-b) f → f = 0) :
    qnum a b (k + 1) • (Y ◁ S.covol ≫ firstCrossing Y k ≫ Y ◁ S.vol) = a ^ (k + 1) • 𝟙 _ := by
  have z := top _ (candidate_antisymm h hu)
  have z' := congrArg (fun t => Y ◁ S.covol ≫ t ≫ Y ◁ S.vol) z
  have l : Y ◁ S.covol ≫ Y ◁ antisymmetriser a b Y (k + 1) = Y ◁ S.covol := by
    rw [← MonoidalCategory.whiskerLeft_comp, S.covol_comp hu]
  have r : Y ◁ antisymmetriser a b Y (k + 1) ≫ Y ◁ S.vol = Y ◁ S.vol := by
    rw [← MonoidalCategory.whiskerLeft_comp, antisymmetriser_comp hu S.anti]
  have o : Y ◁ S.covol ≫ Y ◁ S.vol = 𝟙 _ := by
    rw [← MonoidalCategory.whiskerLeft_comp, S.covol_vol, MonoidalCategory.whiskerLeft_id]
  simp only [candidate, Preadditive.sub_comp, Preadditive.comp_sub, Linear.smul_comp,
    Linear.comp_smul, Category.assoc, r, o, Limits.zero_comp, Limits.comp_zero] at z'
  rw [← Category.assoc (Y ◁ S.covol) (Y ◁ antisymmetriser a b Y (k + 1)), l] at z'
  exact (sub_eq_zero.1 z').symm

end VolumePair

/-- **The antisymmetriser and the coform of a strand of degree `k + 1`.** The top exterior power
gives a volume form with a coform; the coform is determined by the volume form; and the two close
one crossing to the scalar `a^(k+1) / qnum a b (k + 1)`. -/
theorem exists_unique_coform (h : TwoEigenvalues a b Y) {k : ℕ}
    (hu : ∀ i, 0 < i → i ≤ k + 1 → IsUnit (qnum a b i)) (E : ExteriorPower (-b) Y (k + 1))
    (i : E.obj ≅ 𝟙_ C)
    (top : ∀ {Z : C} (f : copies Y (k + 2) ⟶ Z), Antisymm (-b) f → f = 0) :
    ∃ S : VolumePair a b Y (k + 1), S.vol = E.π ≫ i.hom ∧
      (∀ T : VolumePair a b Y (k + 1), T.vol = S.vol → T.covol = S.covol) ∧
      qnum a b (k + 1) • (Y ◁ S.covol ≫ firstCrossing Y k ≫ Y ◁ S.vol) = a ^ (k + 1) • 𝟙 _ := by
  refine ⟨volumePair h hu E i, rfl, fun T hT => ?_, (volumePair h hu E i).slide_value h hu top⟩
  have t : (volumePair h hu E i).covol ≫ T.vol = 𝟙 _ := by rw [hT, VolumePair.covol_vol]
  rw [← Category.id_comp T.covol, ← t, Category.assoc, T.vol_covol, VolumePair.covol_comp _ hu]

end MathlibExt.ForceOfAStrand
