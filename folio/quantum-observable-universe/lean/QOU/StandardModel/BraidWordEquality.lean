import QOU.BraidsAndKnots.ArtinFaithful
import QOU.StandardModel.PureBraidConjugacyClass

set_option autoImplicit false

/-!
# Deciding equality of braids by the action on free words

`ThreeStrandPureBraidMilnor.act` computes the image of a free generator under a braid word, by
exact free reduction. Here it is shown to compute `artinRep`, for every number of strands
(`mk_act`). Since `artinRep` is injective (`artinRep_injective`, Artin's theorem), two words are
the same element of the braid group exactly when they act equally on the generators
(`act_eq_iff`; `artin_theorem` collects the statement). So the checks of the two files on three strands are equalities in `B₃`:

* `isTrivial_iff`, `sameBraid_iff` : the Boolean tests decide equality in `B₃`;
* `pure_lkZero_trichotomy` : a pure word of length at most six with all linking numbers zero is
  the identity of `B₃`, or its triple linking number is `1` or `-1`;
* `vertexCubes_isConj` : the four cubes of the neutral vertices are conjugate in `B₃`, and none
  of them is the identity;
* `belted_isConj_mirror`, `figureEight_isConj_mirror` : the belted word in `B₄`, and the word of
  the figure-eight knot in `B₃`, are conjugate to their mirror words.

-- Ref: [artin1925] E. Artin, *Theorie der Zöpfe*, Abh. Math. Sem. Hamburg 4 (1925) 47–72.
-/

namespace QOU.StandardModel.BraidWordEquality

open QOU.MathlibExt.Braid QOU.BraidsAndKnots.ArtinRepresentation
open QOU.StandardModel.ThreeStrandPureBraidMilnor QOU.StandardModel.PureBraidConjugacyClass
open QOU.StandardModel.StrandComponentLedger (Letter Word)

/-! ### Free reduction -/

theorem mk_push (s : Word) (x : Letter) :
    FreeGroup.mk (push s x).reverse = FreeGroup.mk (s.reverse ++ [x]) := by
  cases s with
  | nil => rfl
  | cons y s =>
    rw [push]
    split_ifs with h
    · obtain ⟨h1, h2⟩ : y.1 = x.1 ∧ y.2 ≠ x.2 := by simpa using h
      obtain ⟨i, a⟩ := y
      obtain ⟨j, b⟩ := x
      obtain rfl : i = j := h1
      obtain rfl : b = !a := by revert h2; cases a <;> cases b <;> simp
      rw [List.reverse_cons, List.append_assoc]
      have h3 : FreeGroup.Red.Step (s.reverse ++ (i, a) :: (i, !a) :: []) (s.reverse ++ []) :=
        FreeGroup.Red.Step.not
      rw [List.append_nil] at h3
      exact (Quot.sound h3).symm
    · rw [List.reverse_cons]

theorem mk_foldl (w : Word) : ∀ s : Word,
    FreeGroup.mk (w.foldl push s).reverse = FreeGroup.mk (s.reverse ++ w) := by
  induction w with
  | nil => intro s; simp
  | cons x w ih =>
    intro s
    rw [List.foldl_cons, ih, ← FreeGroup.mul_mk, mk_push, FreeGroup.mul_mk, List.append_assoc]; rfl

theorem mk_red (w : Word) : FreeGroup.mk (red w) = FreeGroup.mk w := mk_foldl w []

theorem red_reduced (w : Word) : FreeGroup.IsReduced (red w) := by
  have key : ∀ (w s : Word), List.IsChain (fun a b : Letter => a.1 = b.1 → a.2 = b.2) s →
      List.IsChain (fun a b : Letter => a.1 = b.1 → a.2 = b.2) (w.foldl push s) := by
    intro w
    induction w with
    | nil => intro s h; exact h
    | cons x w ih =>
      intro s h
      refine ih _ ?_
      cases s with
      | nil => exact List.isChain_singleton x
      | cons y s =>
        rw [push]
        split_ifs with h1
        · exact h.tail
        · refine List.isChain_cons_cons.2 ⟨fun e => ?_, h⟩
          by_contra h2
          exact h1 (by simp [e, Ne.symm h2])
  rw [red, FreeGroup.IsReduced, List.isChain_reverse]
  refine (key w [] List.isChain_nil).imp fun a b h e => ?_
  exact (h e.symm).symm

theorem eq_of_mk_eq {u w : Word} (hu : FreeGroup.IsReduced u) (hw : FreeGroup.IsReduced w)
    (h : FreeGroup.mk u = FreeGroup.mk w) : u = w := by
  rw [← hu.reduce_eq, ← hw.reduce_eq]; exact FreeGroup.reduce.sound h

theorem red_eq_red_iff (u w : Word) : red u = red w ↔ FreeGroup.mk u = FreeGroup.mk w := by
  constructor
  · intro h; rw [← mk_red u, h, mk_red]
  · intro h; exact eq_of_mk_eq (red_reduced u) (red_reduced w) (by rw [mk_red, mk_red, h])

/-! ### Words as braids -/

variable {n : ℕ}

/-- The generator `σ_i` or its inverse, for the letter `(i, true)` or `(i, false)`. -/
def letter (n : ℕ) (b : Letter) : BraidGroup n := if b.2 then gen n b.1 else (gen n b.1)⁻¹

/-- The braid on `n + 1` strands that a word spells. -/
def braidOf (n : ℕ) (β : Word) : BraidGroup n := (β.map (letter n)).prod

theorem braidOf_append (β γ : Word) : braidOf n (β ++ γ) = braidOf n β * braidOf n γ := by
  simp [braidOf]

theorem braidOf_finv (β : Word) : braidOf n (finv β) = (braidOf n β)⁻¹ := by
  rw [braidOf, braidOf, List.prod_inv_reverse, finv, List.map_map, List.map_map, List.map_reverse]
  congr 2
  apply List.map_congr_left
  rintro ⟨i, b⟩ -
  cases b <;> simp [letter]

/-- The letters of the free group on `n + 1` letters, among letters indexed by all numbers. -/
def emb (n : ℕ) : F n →* FreeGroup ℕ := FreeGroup.lift fun j => FreeGroup.of (j : ℕ)

theorem emb_y {j : ℕ} (hj : j ≤ n) : emb n (y n j) = FreeGroup.of j := by
  rw [y, dif_pos (by omega), emb, FreeGroup.lift_apply_of]

theorem emb_injective : Function.Injective (emb n) := by
  have : (FreeGroup.lift (y n)).comp (emb n) = MonoidHom.id _ := by
    apply hom_ext_y; intro j hj
    rw [MonoidHom.comp_apply, emb_y hj, FreeGroup.lift_apply_of]; rfl
  exact Function.LeftInverse.injective (g := FreeGroup.lift (y n)) (DFunLike.congr_fun this)

/-- One letter acting on the free group on all letters. -/
def imgHom (b : Letter) : FreeGroup ℕ →* FreeGroup ℕ :=
  FreeGroup.lift fun k => FreeGroup.mk (img b k)

theorem mk_finv (w : Word) : FreeGroup.mk (finv w) = (FreeGroup.mk w)⁻¹ := by
  rw [FreeGroup.inv_mk, FreeGroup.invRev, finv, List.map_reverse]

theorem mk_subst (b : Letter) (w : Word) :
    FreeGroup.mk (subst b w) = imgHom b (FreeGroup.mk w) := by
  rw [subst, mk_red]
  induction w with
  | nil => rw [List.flatMap_nil]; exact (map_one (imgHom b)).symm
  | cons x w ih =>
    have e : (FreeGroup.mk (x :: w) : FreeGroup ℕ) = FreeGroup.mk [x] * FreeGroup.mk w := by
      rw [FreeGroup.mul_mk]; rfl
    rw [List.flatMap_cons, ← FreeGroup.mul_mk, ih, e, map_mul]
    congr 1
    rw [imgHom, FreeGroup.lift_mk]
    obtain ⟨k, c⟩ := x
    cases c <;> simp [mk_finv]

theorem of_eq_mk (k : ℕ) : (FreeGroup.of k : FreeGroup ℕ) = FreeGroup.mk [(k, true)] := rfl

theorem imgHom_emb {b : Letter} (hb : b.1 < n) (w : F n) :
    imgHom b (emb n w) = emb n (artinRep n (letter n b) w) := by
  have : (imgHom b).comp (emb n) = (emb n).comp (artinRep n (letter n b)).toMonoidHom := by
    apply hom_ext_y; intro j hj
    show imgHom b (emb n _) = emb n (artinRep _ _ _)
    rw [emb_y hj, imgHom, FreeGroup.lift_apply_of]
    obtain ⟨i, c⟩ := b
    have hi : i < n := hb
    have i1 : (FreeGroup.of i)⁻¹ = (FreeGroup.mk [(i, false)] : FreeGroup ℕ) := by
      rw [of_eq_mk, FreeGroup.inv_mk]; rfl
    have i2 : (FreeGroup.of (i + 1))⁻¹ = (FreeGroup.mk [(i + 1, false)] : FreeGroup ℕ) := by
      rw [of_eq_mk, FreeGroup.inv_mk]; rfl
    cases c
    · show _ = emb n (artinRep n (gen n i)⁻¹ (y n j))
      by_cases h1 : j = i
      · subst h1
        rw [act_inv (act_b hi), emb_y (by omega)]; simp [img, of_eq_mk]
      by_cases h2 : j = i + 1
      · subst h2
        have h3 : artinRep n (gen n i)⁻¹ (y n (i + 1)) =
            (y n (i + 1))⁻¹ * y n i * y n (i + 1) := by
          apply act_inv
          rw [map_mul, map_mul, map_inv, act_b hi, act_a hi]; group
        rw [h3, map_mul, map_mul, map_inv, emb_y hj, emb_y (by omega), i2, of_eq_mk, of_eq_mk,
          FreeGroup.mul_mk, FreeGroup.mul_mk]
        simp [img]
      · rw [act_inv (act_c h1 h2), emb_y hj]; simp [img, h1, h2, of_eq_mk]
    · show _ = emb n (artinRep n (gen n i) (y n j))
      by_cases h1 : j = i
      · subst h1
        rw [act_a hi, map_mul, map_mul, map_inv, emb_y hj, emb_y (by omega), i1, of_eq_mk, of_eq_mk,
          FreeGroup.mul_mk, FreeGroup.mul_mk]
        simp [img]
      by_cases h2 : j = i + 1
      · subst h2
        rw [act_b hi, emb_y (by omega)]; simp [img, of_eq_mk]
      · rw [act_c h1 h2, emb_y hj]; simp [img, h1, h2, of_eq_mk]
  exact DFunLike.congr_fun this w

/-- **The computed action is the Artin representation.** -/
theorem mk_act {β : Word} (hβ : ∀ b ∈ β, b.1 < n) {j : ℕ} (hj : j ≤ n) :
    FreeGroup.mk (act β j) = emb n (artinRep n (braidOf n β) (y n j)) := by
  induction β with
  | nil => rw [braidOf, List.map_nil, List.prod_nil, map_one]; exact (emb_y hj).symm
  | cons b β ih =>
    have e : braidOf n (b :: β) = letter n b * braidOf n β := by simp [braidOf]
    rw [act, List.foldr_cons, mk_subst, e, act_mul,
      ← imgHom_emb (hβ b List.mem_cons_self), ← ih fun c hc => hβ c (List.mem_cons_of_mem _ hc)]
    rfl

theorem act_reduced (β : Word) (j : ℕ) : FreeGroup.IsReduced (act β j) := by
  cases β with
  | nil => exact List.isChain_singleton _
  | cons b β => exact red_reduced _

/-- **Equality of braids is decided by the action on the generators.** -/
theorem act_eq_iff {β γ : Word} (hβ : ∀ b ∈ β, b.1 < n) (hγ : ∀ b ∈ γ, b.1 < n) :
    (∀ j ≤ n, act β j = act γ j) ↔ braidOf n β = braidOf n γ := by
  constructor
  · intro h
    rw [eq_iff_artinRep_x]
    intro j
    apply emb_injective
    show emb n (artinRep n _ (FreeGroup.of j)) = emb n (artinRep n _ (FreeGroup.of j))
    rw [x_eq_y, ← mk_act hβ (by omega), ← mk_act hγ (by omega), h j (by omega)]
  · intro h j hj
    exact eq_of_mk_eq (act_reduced β j) (act_reduced γ j) (by rw [mk_act hβ hj, mk_act hγ hj, h])

/-- **Artin's theorem**, collected. The generator `σ_i` acts on the free group by
`x_i ↦ x_i x_{i+1} x_i⁻¹`, `x_{i+1} ↦ x_i`, and fixes the other letters; two braids are equal
exactly when they act equally on all letters; and for braids given by words this is decided by
free reduction. -/
theorem artin_theorem (n : ℕ) :
    (∀ i : Fin n,
      artinRep n (σ i) (FreeGroup.of i.castSucc) =
        FreeGroup.of i.castSucc * FreeGroup.of i.succ * (FreeGroup.of i.castSucc)⁻¹ ∧
      artinRep n (σ i) (FreeGroup.of i.succ) = FreeGroup.of i.castSucc ∧
      ∀ j, j ≠ i.castSucc → j ≠ i.succ → artinRep n (σ i) (FreeGroup.of j) = FreeGroup.of j) ∧
    (∀ a b : BraidGroup n,
      a = b ↔ ∀ j, artinRep n a (FreeGroup.of j) = artinRep n b (FreeGroup.of j)) ∧
    ∀ β γ : Word, (∀ b ∈ β, b.1 < n) → (∀ b ∈ γ, b.1 < n) →
      (braidOf n β = braidOf n γ ↔ ∀ j ≤ n, act β j = act γ j) := by
  refine ⟨fun i => ?_, fun a b => eq_iff_artinRep_x, fun β γ hβ hγ => (act_eq_iff hβ hγ).symm⟩
  rw [artinRep_σ]
  exact ⟨fwd_castSucc i, fwd_succ i, fun j h1 h2 => fwd_other i h1 h2⟩

/-! ### Three strands -/

theorem sameBraid_iff {β γ : Word} (hβ : ∀ b ∈ β, b.1 < 2) (hγ : ∀ b ∈ γ, b.1 < 2) :
    sameBraid β γ = true ↔ braidOf 2 β = braidOf 2 γ := by
  rw [← act_eq_iff hβ hγ, sameBraid, List.all_eq_true]
  constructor
  · intro h j hj
    have := h j (List.mem_range.2 (by omega))
    rw [beq_iff_eq, red_eq_red_iff] at this
    exact eq_of_mk_eq (act_reduced β j) (act_reduced γ j) this
  · intro h j hj
    rw [h j (by have := List.mem_range.1 hj; omega)]; exact beq_self_eq_true _

theorem isTrivial_iff {β : Word} (hβ : ∀ b ∈ β, b.1 < 2) :
    isTrivial β = true ↔ braidOf 2 β = 1 := by
  have e : (1 : BraidGroup 2) = braidOf 2 [] := rfl
  rw [e, ← act_eq_iff hβ (by simp), isTrivial, List.all_eq_true]
  constructor
  · intro h j hj; exact beq_iff_eq.1 (h j (List.mem_range.2 (by omega)))
  · intro h j hj
    exact beq_iff_eq.2 (h j (by have := List.mem_range.1 hj; omega))

theorem mem_allWords {k : ℕ} {β : Word} : β ∈ allWords k ↔ β.length = k ∧ ∀ b ∈ β, b.1 < 2 := by
  induction k generalizing β with
  | zero =>
    rw [allWords, List.mem_singleton, List.length_eq_zero_iff]
    exact ⟨fun h => ⟨h, by simp [h]⟩, fun h => h.1⟩
  | succ k ih =>
    rw [allWords, List.mem_flatMap]
    constructor
    · rintro ⟨w, hw, h⟩
      obtain ⟨x, hx, rfl⟩ := List.mem_map.1 h
      obtain ⟨h1, h2⟩ := ih.1 hw
      refine ⟨by rw [List.length_cons, h1], fun b hb => ?_⟩
      rcases List.mem_cons.1 hb with rfl | hb
      · have : ∀ c ∈ letters, c.1 < 2 := by decide
        exact this b hx
      · exact h2 b hb
    · rintro ⟨h1, h2⟩
      cases β with
      | nil => simp at h1
      | cons x w =>
        refine ⟨w, ih.2 ⟨by simpa using h1, fun b hb => h2 b (List.mem_cons_of_mem _ hb)⟩,
          List.mem_map.2 ⟨x, ?_, rfl⟩⟩
        have := h2 x List.mem_cons_self
        obtain ⟨i, c⟩ := x
        have hi : i < 2 := this
        interval_cases i <;> cases c <;> simp [letters]

/-- **Pure words on three strands of length at most six with linking numbers zero.** Such a word
is the identity of `B₃`, or its triple linking number is `1` or `-1`. -/
theorem pure_lkZero_trichotomy {β : Word} (hβ : ∀ b ∈ β, b.1 < 2) (hl : β.length ≤ 6)
    (hp : pureLkZero β = true) : braidOf 2 β = 1 ∨ mu123 β = 1 ∨ mu123 β = -1 := by
  have h := List.all_eq_true.1 (upto_six_dichotomy _ hl) β (mem_allWords.2 ⟨rfl, hβ⟩)
  rw [hp] at h
  simp only [Bool.not_true, Bool.false_or, Bool.or_eq_true, beq_iff_eq, isTrivial_iff hβ] at h
  tauto

/-- **Nothing shorter than six letters, and at six letters the four cubes.** A pure word with
linking numbers zero that is not the identity of `B₃` has at least six letters, and if it has
six, it is the cube of a neutral vertex. -/
theorem pure_lkZero_nontrivial {β : Word} (hβ : ∀ b ∈ β, b.1 < 2)
    (hp : pureLkZero β = true) (h1 : braidOf 2 β ≠ 1) :
    6 ≤ β.length ∧ (β.length = 6 → β ∈ vertexCubes) := by
  have ht : isTrivial β = false := by
    rw [Bool.eq_false_iff]; exact fun h => h1 ((isTrivial_iff hβ).1 h)
  constructor
  · by_contra hl
    have h := List.all_eq_true.1 (short_pure_lkZero_trivial _ (by omega)) β
      (mem_allWords.2 ⟨rfl, hβ⟩)
    simp [hp, ht] at h
  · intro hl
    have h : β ∈ (allWords 6).filter fun β => pureLkZero β && !isTrivial β :=
      List.mem_filter.2 ⟨mem_allWords.2 ⟨hl, hβ⟩, by simp [hp, ht]⟩
    rw [length_six_classification] at h
    exact List.mem_reverse.1 h

theorem isConj_of_sameBraid {g u w : Word} (hg : ∀ b ∈ g, b.1 < 2) (hu : ∀ b ∈ u, b.1 < 2)
    (hw : ∀ b ∈ w, b.1 < 2) (h : sameBraid (conjBy g u) w = true) :
    IsConj (braidOf 2 u) (braidOf 2 w) := by
  have hg' : ∀ b ∈ finv g, b.1 < 2 := by
    intro b hb
    obtain ⟨c, hc, rfl⟩ := List.mem_map.1 hb
    exact hg c (List.mem_reverse.1 hc)
  have := (sameBraid_iff (β := conjBy g u) (by
    intro b hb
    rcases List.mem_append.1 hb with hb | hb
    · rcases List.mem_append.1 hb with hb | hb
      · exact hg b hb
      · exact hu b hb
    · exact hg' b hb) hw).1 h
  rw [conjBy, braidOf_append, braidOf_append, braidOf_finv] at this
  exact isConj_iff.2 ⟨_, this⟩

/-- **The four cubes of the neutral vertices are one conjugacy class of `B₃`**, and it is not
the class of the identity. -/
theorem vertexCubes_isConj : (∀ β ∈ vertexCubes, IsConj (braidOf 2 (cube v1)) (braidOf 2 β)) ∧
    ∀ β ∈ vertexCubes, braidOf 2 β ≠ 1 := by
  have h13 := isConj_of_sameBraid (by decide) (by decide) (by decide) conj_delta_v1_v3
  have h32 := isConj_of_sameBraid (by decide) (by decide) (by decide) conj_v3_v2
  have h14 := isConj_of_sameBraid (by decide) (by decide) (by decide) conj_v1_v4
  constructor
  · intro β hβ
    simp only [vertexCubes, List.mem_cons, List.not_mem_nil, or_false] at hβ
    rcases hβ with rfl | rfl | rfl | rfl
    exacts [IsConj.refl _, h13.trans h32, h13, h14]
  · intro β hβ h
    have h1 := List.all_eq_true.1 vertexCube_nontrivial β hβ
    have h2 : ∀ γ ∈ vertexCubes, ∀ b ∈ γ, b.1 < 2 := by decide
    rw [(isTrivial_iff (h2 β hβ)).2 h] at h1
    simp at h1

/-! ### Words conjugate to their mirrors -/

/-- The mirror word: every crossing changed. -/
def mirrorWord (w : Word) : Word := w.map fun b => (b.1, !b.2)

/-- The belted word `σ₀²σ₁²σ₀σ₂⁻¹σ₁⁻³σ₂⁻¹`. -/
def beltedWord : Word :=
  [(0, true), (0, true), (1, true), (1, true), (0, true), (2, false), (1, false), (1, false),
    (1, false), (2, false)]

/-- The conjugator `σ₀σ₁σ₂σ₁⁻¹σ₀⁻²`. -/
def beltedConjugator : Word :=
  [(0, true), (1, true), (2, true), (1, false), (0, false), (0, false)]

/-- **The belted word is conjugate to its mirror in `B₄`.** -/
theorem belted_isConj_mirror :
    IsConj (braidOf 3 beltedWord) (braidOf 3 (mirrorWord beltedWord)) := by
  have h := (act_eq_iff (n := 3) (β := conjBy beltedConjugator beltedWord)
    (γ := mirrorWord beltedWord) (by decide) (by decide)).1 (by decide +kernel)
  rw [conjBy, braidOf_append, braidOf_append, braidOf_finv] at h
  exact isConj_iff.2 ⟨_, h⟩

/-- **The word `(σ₀σ₁⁻¹)²` of the figure-eight knot is conjugate to its mirror in `B₃`.** -/
theorem figureEight_isConj_mirror :
    IsConj (braidOf 2 (v1 ++ v1)) (braidOf 2 (mirrorWord (v1 ++ v1))) := by
  have h := (act_eq_iff (n := 2) (β := conjBy [(0, true), (1, true)] (v1 ++ v1))
    (γ := mirrorWord (v1 ++ v1)) (by decide) (by decide)).1 (by decide +kernel)
  rw [conjBy, braidOf_append, braidOf_append, braidOf_finv] at h
  exact isConj_iff.2 ⟨_, h⟩

end QOU.StandardModel.BraidWordEquality
