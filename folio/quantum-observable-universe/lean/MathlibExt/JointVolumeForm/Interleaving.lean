import MathlibExt.VolumeFormAction

/-!
# Interleavings of two forms, and the partials of the joint form

A form is a function on words, as in `MathlibExt.VolumeFormAction`. Let `ω` be a form on the letters
`X`, `η` a form on the letters `Y`, and `c` a crossing of `X` past `Y`, given by its coefficients.

* `inter c F`: all interleavings of a tensor `F`, with one `c` for each crossing of strands.
* `inter_crosses`, `inter_sorted`, `eq_inter_of_crosses`: it is the one form that obeys the crossing
  rule of `c` and agrees with `F` on sorted words.
* `Slides`: the crossing slides through both forms and can be undone.
* `slideL_mem`, `slideR_mem`: then it slides through every partial of both forms.
* `P_joint_le`: every partial of the joint form is an interleaving of partials of `ω` and `η`.
* `left_mem`, `right_mem`: which interleavings are partials.

Everything holds over any commutative ring. No division is used.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.JointVolumeForm
open Finset MathlibExt.VolumeFormAction

variable {R : Type*} [CommRing R] {X Y : Type*} [Fintype X] [Fintype Y]

/-- Move the last strand, of the second kind, to the left through a word of the first kind.
`c x y y' x'` is the coefficient of `y' ⊗ x'` in the crossing of `x ⊗ y`. -/
def pullL (c : X → Y → Y → X → R) : (List X → Y → R) → Y → List X → R
  | g, y, [] => g [] y
  | g, y, x :: a => ∑ x₀, ∑ y₀, c x₀ y₀ y x * pullL c (fun a y => g (x₀ :: a) y) y₀ a

/-- Move the first strand, of the first kind, to the right through a word of the second kind. -/
def pullR (c : X → Y → Y → X → R) : (X → List Y → R) → X → List Y → R
  | h, x, [] => h x []
  | h, x, y :: b => pullR c (fun x₁ b => ∑ x₀, ∑ y₀, c x₀ y₀ y x₁ * h x₀ (y₀ :: b)) x b

/-- All interleavings of a tensor `F` in `X ⊗ … ⊗ X ⊗ Y ⊗ … ⊗ Y`, one crossing `c` for each time
a strand of the second kind passes one of the first kind. -/
def inter (c : X → Y → Y → X → R) : (List X → List Y → R) → List (X ⊕ Y) → R
  | F, [] => F [] []
  | F, .inl x :: w => inter c (fun a b => F (x :: a) b) w
  | F, .inr y :: w => inter c (fun a b => pullL c (fun a y₀ => F a (y₀ :: b)) y a) w

variable (c : X → Y → Y → X → R)

/-! ## Linearity -/

lemma pullL_sum {ι : Type*} (S : Finset ι) (r : ι → R) (g : ι → List X → Y → R) (y : Y)
    (a : List X) : pullL c (fun a y => ∑ i ∈ S, r i * g i a y) y a
      = ∑ i ∈ S, r i * pullL c (g i) y a := by
  induction a generalizing g y with
  | nil => rfl
  | cons x a ih =>
    simp only [pullL, ih, mul_sum]
    simp_rw [sum_comm (t := S)]
    exact sum_congr rfl fun i _ => sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring

lemma pullR_sum {ι : Type*} (S : Finset ι) (r : ι → R) (h : ι → X → List Y → R) (x : X)
    (b : List Y) : pullR c (fun x b => ∑ i ∈ S, r i * h i x b) x b
      = ∑ i ∈ S, r i * pullR c (h i) x b := by
  induction b generalizing h x with
  | nil => rfl
  | cons y b ih =>
    simp only [pullR, ← ih]
    congr 1
    funext x₁ b
    simp only [mul_sum]
    simp_rw [sum_comm (t := S)]
    exact sum_congr rfl fun i _ => sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring

lemma inter_sum {ι : Type*} (S : Finset ι) (r : ι → R) (F : ι → List X → List Y → R)
    (w : List (X ⊕ Y)) : inter c (fun a b => ∑ i ∈ S, r i * F i a b) w
      = ∑ i ∈ S, r i * inter c (F i) w := by
  induction w generalizing F with
  | nil => rfl
  | cons z w ih =>
    cases z with
    | inl x => exact ih fun i a b => F i (x :: a) b
    | inr y => simp only [inter, pullL_sum, ih]

/-! ## The crossing rule -/

/-- `t` obeys the crossing rule of `c` in every two neighbouring slots. -/
def Crosses (t : List (X ⊕ Y) → R) : Prop := ∀ p s x y,
  t (p ++ .inr y :: .inl x :: s) = ∑ x₀, ∑ y₀, c x₀ y₀ y x * t (p ++ .inl x₀ :: .inr y₀ :: s)

theorem inter_crosses (F : List X → List Y → R) : Crosses c (inter c F) := by
  intro p
  induction p generalizing F with
  | nil =>
    intro s x y
    simp only [List.nil_append, inter, pullL]
    have h := inter_sum c (univ ×ˢ univ) (fun q : X × Y => c q.1 q.2 y x)
      (fun q a b => pullL c (fun a y₁ => F (q.1 :: a) (y₁ :: b)) q.2 a) s
    simpa only [sum_product] using h
  | cons z p ih =>
    intro s x y
    cases z <;> exact ih _ s x y

theorem inter_sorted (F : List X → List Y → R) (a : List X) (b : List Y) :
    inter c F (a.map .inl ++ b.map .inr) = F a b := by
  induction a generalizing F with
  | cons x a ih => exact ih _
  | nil =>
    induction b generalizing F with
    | nil => rfl
    | cons y b ih => exact ih _

/-- A form that obeys the crossing rule is known from its values on sorted words. -/
theorem eq_inter_of_crosses {t : List (X ⊕ Y) → R} (h : Crosses c t) :
    t = inter c fun a b => t (a.map .inl ++ b.map .inr) := by
  funext w
  induction w generalizing t with
  | nil => rfl
  | cons z w ih =>
    have h' : Crosses c (win t [z] []) := fun p s x y => by
      simpa [win] using h (z :: p) s x y
    have e := ih h'
    simp only [win, List.append_nil, List.singleton_append] at e
    rw [e]
    cases z with
    | inl x => rfl
    | inr y =>
      simp only [inter]
      congr 1
      funext a b
      clear e h' ih
      induction a generalizing t y with
      | nil => rfl
      | cons x a iha =>
        have := h [] (a.map .inl ++ b.map .inr) x y
        simp only [List.nil_append] at this
        simp only [List.map_cons, List.cons_append, pullL, this]
        refine sum_congr rfl fun x₀ _ => sum_congr rfl fun y₀ _ => ?_
        have h₂ : Crosses c (win t [.inl x₀] []) := fun p s x y => by
          simpa [win] using h (.inl x₀ :: p) s x y
        have := iha (t := win t [.inl x₀] []) h₂ y₀
        simp only [win, List.append_nil, List.singleton_append] at this
        rw [this]
        rfl

/-! ## The last letter -/

lemma pullL_last (g : List X → Y → R) (y : Y) (a : List X) (x : X) :
    pullL c g y (a ++ [x])
      = pullL c (fun a y₁ => ∑ x₂, ∑ y₀, c x₂ y₀ y₁ x * g (a ++ [x₂]) y₀) y a := by
  induction a generalizing g y with
  | nil => rfl
  | cons z a ih => simp only [List.cons_append, pullL, ih]

lemma pullL_pullR (H : List X → Y → X → List Y → R) (y : Y) (x : X) (a : List X) (b : List Y) :
    pullL c (fun a y => pullR c (H a y) x b) y a
      = pullR c (fun x b => pullL c (fun a y => H a y x b) y a) x b := by
  induction a generalizing H y with
  | nil => rfl
  | cons z a ih =>
    simp only [pullL]
    have h := pullR_sum c (univ ×ˢ univ) (fun q : X × Y => c q.1 q.2 y z)
      (fun q x b => pullL c (fun a y => H (q.1 :: a) y x b) q.2 a) x b
    simp only [sum_product] at h
    rw [h]
    exact sum_congr rfl fun x₀ _ => sum_congr rfl fun y₀ _ => by rw [← ih]

lemma inter_last_inr (F : List X → List Y → R) (w : List (X ⊕ Y)) (y : Y) :
    inter c F (w ++ [.inr y]) = inter c (fun a b => F a (b ++ [y])) w := by
  induction w generalizing F with
  | nil => rfl
  | cons z w ih => cases z <;> exact ih _

lemma inter_last_inl (F : List X → List Y → R) (w : List (X ⊕ Y)) (x : X) :
    inter c F (w ++ [.inl x])
      = inter c (fun a b => pullR c (fun x₁ b => F (a ++ [x₁]) b) x b) w := by
  induction w generalizing F with
  | nil => rfl
  | cons z w ih =>
    cases z with
    | inl x => exact ih _
    | inr y =>
      simp only [List.cons_append, inter, ih, pullL_last]
      congr 1
      funext a b
      exact (pullL_pullR c (fun a y₁ x₁ b => ∑ x₂, ∑ y₀, c x₂ y₀ y₁ x₁ * F (a ++ [x₂]) (y₀ :: b))
        y x a b).symm

/-! ## Sliding through a form -/

/-- `u` in the first kind, times `v` in the second. -/
def box (u : List X → R) (v : List Y → R) : List X → List Y → R := fun a b => u a * v b

variable [DecidableEq X] [DecidableEq Y]

/-- The letter `y₀` starts on the right of `u` and ends on its left as `y`. -/
def slideL (y₀ y : Y) (u : List X → R) : List X → R :=
  pullL c (fun a y₁ => if y₁ = y₀ then u a else 0) y

/-- The letter `x₀` starts on the left of `v` and ends on its right as `x`. -/
def slideR (x₀ x : X) (v : List Y → R) : List Y → R :=
  pullR c (fun x₁ b => if x₁ = x₀ then v b else 0) x

/-- The crossing `c` slides through the two forms, up to the units `r` and `r'`, and can be undone
in each of the three ways that strands with duals allow. -/
structure Slides (r r' : Rˣ) (ω : List X → R) (η : List Y → R) : Prop where
  left : ∀ y₀ y, slideL c y₀ y ω = if y = y₀ then (r : R) • ω else 0
  right : ∀ x₀ x, slideR c x₀ x η = if x = x₀ then (r' : R) • η else 0
  undo : ∃ d : X → Y → Y → X → R, ∀ x₁ y₁ x y₂,
    ∑ y, ∑ x', d x₁ y₁ y x' * c x y₂ y x' = if x = x₁ ∧ y₂ = y₁ then 1 else 0
  undoL : ∃ d : X → Y → Y → X → R, ∀ x₁ y₁ x₂ y₂,
    ∑ y₀, ∑ x', d x₁ y₁ y₀ x' * c x₂ y₀ y₂ x' = if x₂ = x₁ ∧ y₂ = y₁ then 1 else 0
  undoR : ∃ d : X → Y → Y → X → R, ∀ x₁ y₁ x₂ y₂,
    ∑ y', ∑ x₀, d x₁ y₁ y' x₀ * c x₀ y₂ y' x₂ = if x₂ = x₁ ∧ y₂ = y₁ then 1 else 0

lemma pullL_eq_sum (g : List X → Y → R) (y : Y) (a : List X) :
    pullL c g y a = ∑ y₀, slideL c y₀ y (fun a => g a y₀) a := by
  have h := pullL_sum c univ (fun _ : Y => (1 : R)) (fun y₀ a y₁ => if y₁ = y₀ then g a y₀ else 0) y a
  simpa [slideL] using h

lemma pullR_eq_sum (h : X → List Y → R) (x : X) (b : List Y) :
    pullR c h x b = ∑ x₀, slideR c x₀ x (fun b => h x₀ b) b := by
  have e := pullR_sum c univ (fun _ : X => (1 : R)) (fun x₀ x₁ b => if x₁ = x₀ then h x₀ b else 0) x b
  simpa [slideR] using e

lemma slideL_add (y₀ y : Y) (u v : List X → R) :
    slideL c y₀ y (u + v) = slideL c y₀ y u + slideL c y₀ y v := by
  funext a
  have h := pullL_sum c univ (fun _ : Bool => (1 : R))
    (fun i a y₁ => if y₁ = y₀ then (bif i then u a else v a) else 0) y a
  simp only [Fintype.sum_bool, one_mul, Bool.cond_true, Bool.cond_false] at h
  simp only [slideL, Pi.add_apply]
  rw [← h]
  congr 1
  funext a y₁
  split_ifs <;> simp

lemma slideL_smul (y₀ y : Y) (r : R) (u : List X → R) :
    slideL c y₀ y (r • u) = r • slideL c y₀ y u := by
  funext a
  have h := pullL_sum c univ (fun _ : Unit => r) (fun _ a y₁ => if y₁ = y₀ then u a else 0) y a
  simp only [univ_unique, sum_singleton, mul_ite, mul_zero] at h
  exact h

lemma slideR_add (x₀ x : X) (u v : List Y → R) :
    slideR c x₀ x (u + v) = slideR c x₀ x u + slideR c x₀ x v := by
  funext a
  have h := pullR_sum c univ (fun _ : Bool => (1 : R))
    (fun i x₁ b => if x₁ = x₀ then (bif i then u b else v b) else 0) x a
  simp only [Fintype.sum_bool, one_mul, Bool.cond_true, Bool.cond_false] at h
  simp only [slideR, Pi.add_apply]
  rw [← h]
  congr 1
  funext x₁ b
  split_ifs <;> simp

lemma slideR_smul (x₀ x : X) (r : R) (u : List Y → R) :
    slideR c x₀ x (r • u) = r • slideR c x₀ x u := by
  funext a
  have h := pullR_sum c univ (fun _ : Unit => r) (fun _ x₁ b => if x₁ = x₀ then u b else 0) x a
  simp only [univ_unique, sum_singleton, mul_ite, mul_zero] at h
  exact h

lemma slideL_first (y₀ y : Y) (u : List X → R) (x : X) (a : List X) :
    slideL c y₀ y u (x :: a) = ∑ x₁, ∑ y₁, c x₁ y₁ y x * slideL c y₀ y₁ (win u [x₁] []) a := by
  simp [slideL, pullL, win]

lemma slideL_last (y₀ y : Y) (u : List X → R) (x : X) (a : List X) :
    slideL c y₀ y u (a ++ [x]) = ∑ x₁, ∑ y₁, c x₁ y₀ y₁ x * slideL c y₁ y (win u [] [x₁]) a := by
  have h := pullL_sum c (univ ×ˢ univ) (fun q : X × Y => c q.1 y₀ q.2 x)
    (fun q a y₁ => if y₁ = q.2 then win u [] [q.1] a else 0) y a
  simp only [sum_product] at h
  simp only [slideL, pullL_last]
  rw [← h]
  congr 1
  funext a y₁
  simp [win]

lemma slideR_first (x₀ x : X) (v : List Y → R) (y : Y) (b : List Y) :
    slideR c x₀ x v (y :: b) = ∑ y₁, ∑ x₁, c x₀ y₁ y x₁ * slideR c x₁ x (win v [y₁] []) b := by
  have h := pullR_sum c (univ ×ˢ univ) (fun q : Y × X => c x₀ q.1 y q.2)
    (fun q x₁ b => if x₁ = q.2 then win v [q.1] [] b else 0) x b
  simp only [sum_product] at h
  simp only [slideR, pullR]
  rw [← h]
  congr 1
  funext x₁ b
  simp [win]

lemma pullR_last (h : X → List Y → R) (x : X) (b : List Y) (y : Y) :
    pullR c h x (b ++ [y]) = ∑ x₁, ∑ y₁, c x₁ y₁ y x * pullR c (fun x b => h x (b ++ [y₁])) x₁ b := by
  induction b generalizing h x with
  | nil => rfl
  | cons z b ih => simp only [List.cons_append, pullR, ih]

lemma slideR_last (x₀ x : X) (v : List Y → R) (y : Y) (b : List Y) :
    slideR c x₀ x v (b ++ [y]) = ∑ x₁, ∑ y₁, c x₁ y₁ y x * slideR c x₀ x₁ (win v [] [y₁]) b := by
  simp [slideR, pullR_last, win]

/-- Solve a double sum with an inverse. -/
lemma solve {A B A' B' M : Type*} [Fintype A] [Fintype B] [Fintype A'] [Fintype B']
    [DecidableEq A'] [DecidableEq B'] [AddCommGroup M] [Module R M] {S : Submodule R M}
    (d : A → B → R) (e : A → B → A' → B' → R) (f : A' → B' → M) (a₁ : A') (b₁ : B')
    (h : ∀ a' b', ∑ a, ∑ b, d a b * e a b a' b' = if a' = a₁ ∧ b' = b₁ then 1 else 0)
    (hm : ∀ a b, ∑ a', ∑ b', e a b a' b' • f a' b' ∈ S) : f a₁ b₁ ∈ S := by
  have : f a₁ b₁ = ∑ a, ∑ b, d a b • ∑ a', ∑ b', e a b a' b' • f a' b' := by
    have e1 : ∀ a b, d a b • ∑ a', ∑ b', e a b a' b' • f a' b'
        = ∑ q : A' × B', (d a b * e a b q.1 q.2) • f q.1 q.2 := fun a b => by
      simp [Fintype.sum_prod_type, smul_sum, mul_smul]
    simp_rw [e1]
    rw [← Fintype.sum_prod_type' (f := fun a b => ∑ q : A' × B', (d a b * e a b q.1 q.2) • f q.1 q.2),
      sum_comm]
    simp_rw [← sum_smul, Fintype.sum_prod_type, h]
    simp [ite_and]
  rw [this]
  exact S.sum_mem fun a _ => S.sum_mem fun b _ => S.smul_mem _ (hm a b)

variable {c} {r r' : Rˣ} {ω : List X → R} {η : List Y → R} {k l : ℕ}

/-- The crossing slides through every partial of the first form. -/
theorem slideL_mem (h : Slides c r r' ω η) {i : ℕ} (hi : i ≤ k) {u : List X → R} (hu : u ∈ P ω k i)
    (y₀ y : Y) : slideL c y₀ y u ∈ P ω k i := by
  induction hi using Nat.decreasingInduction generalizing u y₀ y with
  | self =>
    rw [P_top, Submodule.mem_span_singleton] at hu ⊢
    obtain ⟨s, rfl⟩ := hu
    have hr := h.left
    rw [slideL_smul, hr]
    split_ifs
    exacts [⟨_, mul_smul _ _ _⟩, ⟨0, by simp⟩]
  | of_succ i hi ih =>
    rw [P_rec ω hi] at hu
    have zero : slideL c y₀ y (0 : List X → R) = 0 := by
      simpa using slideL_smul c y₀ y 0 (0 : List X → R)
    induction hu using Submodule.span_induction with
    | zero => rw [zero]; exact Submodule.zero_mem _
    | add a b _ _ ha hb => rw [slideL_add]; exact Submodule.add_mem _ ha hb
    | smul _ a _ ha => rw [slideL_smul]; exact Submodule.smul_mem _ _ ha
    | mem u hu =>
      obtain ⟨t, ht, a, rfl | rfl⟩ := hu
      · obtain ⟨d, hd⟩ := h.undo
        refine solve (fun y₁ x' => d a y y₁ x') (fun y₁ x' x y₂ => c x y₂ y₁ x')
          (fun x y₂ => slideL c y₀ y₂ (win t [x] [])) a y (hd a y) fun y₁ x' => ?_
        have : ∑ x, ∑ y₂, c x y₂ y₁ x' • slideL c y₀ y₂ (win t [x] [])
            = win (slideL c y₀ y₁ t) [x'] [] := by
          funext w; simp [win, slideL_first]
        rw [this]
        exact win_mem_P ω _ _ (by simp; omega) (ih ht y₀ y₁)
      · obtain ⟨d, hd⟩ := h.undoL
        refine solve (fun y x' => d a y₀ y x') (fun y x' x y₂ => c x y y₂ x')
          (fun x y₂ => slideL c y₂ y (win t [] [x])) a y₀ (hd a y₀) fun y₁ x' => ?_
        have : ∑ x, ∑ y₂, c x y₁ y₂ x' • slideL c y₂ y (win t [] [x])
            = win (slideL c y₁ y t) [] [x'] := by
          funext w; simp [win, slideL_last]
        rw [this]
        exact win_mem_P ω _ _ (by simp) (ih ht y₁ y)

/-- The crossing slides through every partial of the second form. -/
theorem slideR_mem (h : Slides c r r' ω η) {j : ℕ} (hj : j ≤ l) {v : List Y → R} (hv : v ∈ P η l j)
    (x₀ x : X) : slideR c x₀ x v ∈ P η l j := by
  induction hj using Nat.decreasingInduction generalizing v x₀ x with
  | self =>
    rw [P_top, Submodule.mem_span_singleton] at hv ⊢
    obtain ⟨s, rfl⟩ := hv
    have hr := h.right
    rw [slideR_smul, hr]
    split_ifs
    exacts [⟨_, mul_smul _ _ _⟩, ⟨0, by simp⟩]
  | of_succ j hj ih =>
    rw [P_rec η hj] at hv
    have zero : slideR c x₀ x (0 : List Y → R) = 0 := by
      simpa using slideR_smul c x₀ x 0 (0 : List Y → R)
    induction hv using Submodule.span_induction with
    | zero => rw [zero]; exact Submodule.zero_mem _
    | add a b _ _ ha hb => rw [slideR_add]; exact Submodule.add_mem _ ha hb
    | smul _ a _ ha => rw [slideR_smul]; exact Submodule.smul_mem _ _ ha
    | mem v hv =>
      obtain ⟨t, ht, a, rfl | rfl⟩ := hv
      · obtain ⟨d, hd⟩ := h.undoR
        refine solve (fun y' x₁ => d x₀ a y' x₁) (fun y' x₁ x₂ y₂ => c x₁ y₂ y' x₂)
          (fun x₂ y₂ => slideR c x₂ x (win t [y₂] [])) x₀ a (hd x₀ a) fun y' x₁ => ?_
        have : ∑ x₂, ∑ y₂, c x₁ y₂ y' x₂ • slideR c x₂ x (win t [y₂] [])
            = win (slideR c x₁ x t) [y'] [] := by
          rw [sum_comm]; funext w; simp [win, slideR_first]
        rw [this]
        exact win_mem_P η _ _ (by simp; omega) (ih ht x₁ x)
      · obtain ⟨d, hd⟩ := h.undo
        refine solve (fun y x' => d x a y x') (fun y x' x₁ y₂ => c x₁ y₂ y x')
          (fun x₁ y₂ => slideR c x₀ x₁ (win t [] [y₂])) x a (hd x a) fun y' x' => ?_
        have : ∑ x₁, ∑ y₂, c x₁ y₂ y' x' • slideR c x₀ x₁ (win t [] [y₂])
            = win (slideR c x₀ x' t) [] [y'] := by
          funext w; simp [win, slideR_last]
        rw [this]
        exact win_mem_P η _ _ (by simp) (ih ht x₀ x')

/-! ## The joint form and its partials -/

variable (c ω η) in
/-- The joint form: all interleavings of `ω` and `η`. -/
def joint : List (X ⊕ Y) → R := inter c (box ω η)

lemma inter_add (F G : List X → List Y → R) :
    inter c (fun a b => F a b + G a b) = inter c F + inter c G := by
  funext w
  have h := inter_sum c univ (fun _ : Bool => (1 : R)) (fun i => bif i then F else G) w
  simpa using h

lemma inter_smul (r : R) (F : List X → List Y → R) :
    inter c (fun a b => r * F a b) = r • inter c F := by
  funext w
  simpa using inter_sum c univ (fun _ : Unit => r) (fun _ => F) w

lemma inter_zero : inter c (fun (_ : List X) (_ : List Y) => (0 : R)) = 0 := by
  simpa using inter_smul (c := c) 0 (fun (_ : List X) (_ : List Y) => (0 : R))

lemma box_zero_left (v : List Y → R) : box (0 : List X → R) v = fun _ _ => 0 := by
  funext a b; simp [box]

lemma box_zero_right (u : List X → R) : box u (0 : List Y → R) = fun _ _ => 0 := by
  funext a b; simp [box]

variable (c ω η k l) in
/-- Interleavings of a partial of `ω` and a partial of `η`, with total length `m`. -/
def Mixed (m : ℕ) : Submodule R (List (X ⊕ Y) → R) :=
  Submodule.span R {t | ∃ i j, i ≤ k ∧ j ≤ l ∧ i + j = m ∧ ∃ u ∈ P ω k i, ∃ v ∈ P η l j,
    t = inter c (box u v)}

lemma inter_box_mem {i j m : ℕ} (hi : i ≤ k) (hj : j ≤ l) (hm : i + j = m) {u : List X → R}
    (hu : u ∈ P ω k i) {v : List Y → R} (hv : v ∈ P η l j) :
    inter c (box u v) ∈ Mixed c ω η k l m :=
  Submodule.subset_span ⟨i, j, hi, hj, hm, u, hu, v, hv, rfl⟩

lemma deg_of_mem {Z : Type*} {θ : List Z → R} {n i : ℕ} (hd : Deg n θ) {u : List Z → R}
    (hu : u ∈ P θ n i) : Deg i u := by
  induction hu using Submodule.span_induction with
  | zero => exact fun _ _ => rfl
  | add a b _ _ ha hb => exact fun w hw => by simp [ha w hw, hb w hw]
  | smul r a _ ha => exact fun w hw => by simp [ha w hw]
  | mem u hu => obtain ⟨p, s, e, rfl⟩ := hu; exact hd.win p s e

lemma win_inl (u : List X → R) (v : List Y → R) (x : X) :
    win (inter c (box u v)) [.inl x] [] = inter c (box (win u [x] []) v) := by
  funext w
  simp only [win, List.append_nil, List.singleton_append, inter]
  congr 1
  funext a b
  simp [box, win]

lemma win_inr (u : List X → R) (v : List Y → R) (y : Y) :
    win (inter c (box u v)) [.inr y] []
      = ∑ y₀, inter c (box (slideL c y₀ y u) (win v [y₀] [])) := by
  funext w
  simp only [win, List.append_nil, List.singleton_append, inter, box, Finset.sum_apply]
  have h := inter_sum c univ (fun _ : Y => (1 : R))
    (fun y₀ => box (slideL c y₀ y u) (win v [y₀] [])) w
  simp only [one_mul] at h
  refine Eq.trans ?_ h
  congr 1
  funext a b
  rw [pullL_eq_sum]
  refine sum_congr rfl fun y₀ _ => ?_
  have : (fun a => u a * v (y₀ :: b)) = v (y₀ :: b) • u := by funext a; simp [mul_comm]
  rw [this, slideL_smul]
  simp [box, win, mul_comm]

lemma win_last_inr (u : List X → R) (v : List Y → R) (y : Y) :
    win (inter c (box u v)) [] [.inr y] = inter c (box u (win v [] [y])) := by
  funext w; simp only [win, List.nil_append, inter_last_inr]; rfl

lemma win_last_inl (u : List X → R) (v : List Y → R) (x : X) :
    win (inter c (box u v)) [] [.inl x]
      = ∑ x₀, inter c (box (win u [] [x₀]) (slideR c x₀ x v)) := by
  funext w
  simp only [win, List.nil_append, inter_last_inl, box, Finset.sum_apply]
  have h := inter_sum c univ (fun _ : X => (1 : R))
    (fun x₀ => box (win u [] [x₀]) (slideR c x₀ x v)) w
  simp only [one_mul] at h
  refine Eq.trans ?_ h
  congr 1
  funext a b
  rw [pullR_eq_sum]
  refine sum_congr rfl fun x₀ _ => ?_
  have : (fun b => u (a ++ [x₀]) * v b) = u (a ++ [x₀]) • v := rfl
  rw [this, slideR_smul]
  simp [box, win]

/-- **Every partial of the joint form is an interleaving of partials.** -/
theorem P_joint_le (h : Slides c r r' ω η) (hω : Deg k ω) (hη : Deg l η) {m : ℕ} (hm : m ≤ k + l) :
    P (joint c ω η) (k + l) m ≤ Mixed c ω η k l m := by
  have z1 : ∀ v : List Y → R, inter c (box (0 : List X → R) v) = 0 := fun v => by
    rw [box_zero_left, inter_zero]
  have z2 : ∀ u : List X → R, inter c (box u (0 : List Y → R)) = 0 := fun u => by
    rw [box_zero_right, inter_zero]
  induction hm using Nat.decreasingInduction with
  | self =>
    rw [P_top, Submodule.span_singleton_le_iff_mem]
    exact inter_box_mem le_rfl le_rfl rfl (by rw [P_top]; exact Submodule.mem_span_singleton_self _)
      (by rw [P_top]; exact Submodule.mem_span_singleton_self _)
  | of_succ m hm ih =>
    rw [P_rec _ hm]
    refine Submodule.span_le.mpr ?_
    rintro _ ⟨t, ht, z, hz⟩
    have step : ∀ q r : List (X ⊕ Y), (∃ z, q = [z] ∧ r = [] ∨ q = [] ∧ r = [z]) →
        Mixed c ω η k l (m + 1) ≤ (Mixed c ω η k l m).comap (winL q r) := by
      intro q r hqr
      refine Submodule.span_le.mpr ?_
      rintro _ ⟨i, j, hi, hj, hij, u, hu, v, hv, rfl⟩
      change win _ q r ∈ Mixed c ω η k l m
      have du := deg_of_mem hω hu
      have dv := deg_of_mem hη hv
      have u0 : i = 0 → ∀ x, win u [x] [] = 0 ∧ win u [] [x] = 0 := fun h0 x =>
        ⟨funext fun w => du _ (by simp [h0]), funext fun w => du _ (by simp [h0])⟩
      have v0 : j = 0 → ∀ y, win v [y] [] = 0 ∧ win v [] [y] = 0 := fun h0 x =>
        ⟨funext fun w => dv _ (by simp [h0]), funext fun w => dv _ (by simp [h0])⟩
      obtain ⟨z, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩ := hqr <;> rcases z with x | y
      · rw [win_inl]
        rcases Nat.eq_zero_or_pos i with h0 | h0
        · rw [(u0 h0 x).1, z1]; exact Submodule.zero_mem _
        · exact inter_box_mem (i := i - 1) (by omega) hj (by omega)
            (win_mem_P ω _ _ (by simp; omega) hu) hv
      · rw [win_inr]
        refine Submodule.sum_mem _ fun y₀ _ => ?_
        rcases Nat.eq_zero_or_pos j with h0 | h0
        · rw [(v0 h0 y₀).1, z2]; exact Submodule.zero_mem _
        · exact inter_box_mem (j := j - 1) hi (by omega) (by omega) (slideL_mem h hi hu _ _)
            (win_mem_P η _ _ (by simp; omega) hv)
      · rw [win_last_inl]
        refine Submodule.sum_mem _ fun x₀ _ => ?_
        rcases Nat.eq_zero_or_pos i with h0 | h0
        · rw [(u0 h0 x₀).2, z1]; exact Submodule.zero_mem _
        · exact inter_box_mem (i := i - 1) (by omega) hj (by omega)
            (win_mem_P ω _ _ (by simp; omega) hu) (slideR_mem h hj hv _ _)
      · rw [win_last_inr]
        rcases Nat.eq_zero_or_pos j with h0 | h0
        · rw [(v0 h0 y).2, z2]; exact Submodule.zero_mem _
        · exact inter_box_mem (j := j - 1) hi (by omega) (by omega) hu
            (win_mem_P η _ _ (by simp; omega) hv)
    rcases hz with rfl | rfl
    · exact step _ _ ⟨z, .inl ⟨rfl, rfl⟩⟩ (ih ht)
    · exact step _ _ ⟨z, .inr ⟨rfl, rfl⟩⟩ (ih ht)

/-! ## Enough partials -/

lemma unit_mem {S : Submodule R (List (X ⊕ Y) → R)} {t : List (X ⊕ Y) → R} (r : Rˣ)
    (h : (r : R) • t ∈ S) : t ∈ S := by
  have := S.smul_mem (↑r⁻¹ : R) h
  rwa [smul_smul, Units.inv_mul, one_smul] at this

/-- Take a whole left piece of the second form off the joint form. -/
lemma win_prefix (h : Slides c r r' ω η) (q : List Y) (v : List Y → R) :
    ∃ r : Rˣ, win (inter c (box ω v)) (q.map .inr) [] = (r : R) • inter c (box ω (win v q [])) := by
  have hr := h.left
  induction q generalizing v with
  | nil => exact ⟨1, by simp⟩
  | cons y q ih =>
    obtain ⟨s, hs⟩ := ih (win v [y] [])
    refine ⟨r * s, ?_⟩
    have e : win (inter c (box ω v)) ((y :: q).map .inr) []
        = win (win (inter c (box ω v)) [.inr y] []) (q.map .inr) [] := by
      rw [win_win]; simp
    have e2 : win (inter c (box ω v)) [.inr y] [] = (r : R) • inter c (box ω (win v [y] [])) := by
      rw [win_inr, sum_eq_single y]
      · rw [hr, ite_eq_left rfl, ← inter_smul]; congr 1; funext a b; simp [box, mul_assoc]
      · intro y₀ _ hne
        rw [hr, ite_eq_right (Ne.symm hne)]
        rw [box_zero_left, inter_zero]
      · simp
    rw [e, e2]
    change (r : R) • win (inter c (box ω (win v [y] []))) (q.map .inr) [] = _
    rw [hs, win_win, smul_smul, Units.val_mul]
    simp

/-- Take a whole right piece of the first form off the joint form. -/
lemma win_suffix (h : Slides c r r' ω η) (q : List X) (u : List X → R) :
    ∃ r : Rˣ, win (inter c (box u η)) [] (q.map .inl) = (r : R) • inter c (box (win u [] q) η) := by
  have hr := h.right
  induction q using List.reverseRecOn generalizing u with
  | nil => exact ⟨1, by simp⟩
  | append_singleton q x ih =>
    obtain ⟨s, hs⟩ := ih (win u [] [x])
    refine ⟨r' * s, ?_⟩
    have e : win (inter c (box u η)) [] ((q ++ [x]).map .inl)
        = win (win (inter c (box u η)) [] [.inl x]) [] (q.map .inl) := by
      rw [win_win]; simp
    have e2 : win (inter c (box u η)) [] [.inl x] = (r' : R) • inter c (box (win u [] [x]) η) := by
      rw [win_last_inl, sum_eq_single x]
      · rw [hr, ite_eq_left rfl, ← inter_smul]; congr 1; funext a b; simp [box, mul_left_comm]
      · intro x₀ _ hne
        rw [hr, ite_eq_right (Ne.symm hne)]
        rw [box_zero_right, inter_zero]
      · simp
    rw [e, e2]
    change (r' : R) • win (inter c (box (win u [] [x]) η)) [] (q.map .inl) = _
    rw [hs, win_win, smul_smul, Units.val_mul]
    simp

lemma win_prefix_inl (p : List X) (u : List X → R) (v : List Y → R) :
    win (inter c (box u v)) (p.map .inl) [] = inter c (box (win u p []) v) := by
  induction p generalizing u with
  | nil => simp
  | cons x p ih =>
    have : win (inter c (box u v)) ((x :: p).map .inl) []
        = win (win (inter c (box u v)) [.inl x] []) (p.map .inl) [] := by rw [win_win]; simp
    rw [this, win_inl, ih, win_win]; simp

lemma win_suffix_inr (s : List Y) (u : List X → R) (v : List Y → R) :
    win (inter c (box u v)) [] (s.map .inr) = inter c (box u (win v [] s)) := by
  induction s using List.reverseRecOn generalizing v with
  | nil => simp
  | append_singleton s y ih =>
    have : win (inter c (box u v)) [] ((s ++ [y]).map .inr)
        = win (win (inter c (box u v)) [] [.inr y]) [] (s.map .inr) := by rw [win_win]; simp
    rw [this, win_last_inr, ih, win_win]; simp

/-- A left partial of `ω` with any partial of `η`. -/
theorem left_mem (h : Slides c r r' ω η) {p : List X} {q s : List Y} {m : ℕ}
    (hm : p.length + q.length + s.length + m = k + l) :
    inter c (box (win ω p []) (win η q s)) ∈ P (joint c ω η) (k + l) m := by
  obtain ⟨r, hr⟩ := win_prefix h q η
  refine unit_mem r ?_
  have : win (joint c ω η) (q.map .inr ++ p.map .inl) (s.map .inr)
      = (r : R) • inter c (box (win ω p []) (win η q s)) := by
    have e := win_win (win (win (joint c ω η) (q.map .inr) []) (p.map .inl) []) [] [] [] (s.map .inr)
    have : win (joint c ω η) (q.map .inr ++ p.map .inl) (s.map .inr)
        = win (win (win (joint c ω η) (q.map .inr) []) (p.map .inl) []) [] (s.map .inr) := by
      rw [win_win, win_win]; simp
    rw [this, joint, hr]
    change (r : R) • win (win (inter c (box ω (win η q []))) (p.map .inl) []) [] (s.map .inr) = _
    rw [win_prefix_inl, win_suffix_inr, win_win]; simp
  rw [← this]
  exact Submodule.subset_span ⟨_, _, by simp; omega, rfl⟩

/-- Any partial of `ω` with a right partial of `η`. -/
theorem right_mem (h : Slides c r r' ω η) {p s : List X} {q : List Y} {m : ℕ}
    (hm : p.length + s.length + q.length + m = k + l) :
    inter c (box (win ω p s) (win η [] q)) ∈ P (joint c ω η) (k + l) m := by
  obtain ⟨r, hr⟩ := win_suffix h s ω
  refine unit_mem r ?_
  have : win (joint c ω η) (p.map .inl) (q.map .inr ++ s.map .inl)
      = (r : R) • inter c (box (win ω p s) (win η [] q)) := by
    have : win (joint c ω η) (p.map .inl) (q.map .inr ++ s.map .inl)
        = win (win (win (joint c ω η) [] (s.map .inl)) (p.map .inl) []) [] (q.map .inr) := by
      rw [win_win, win_win]; simp
    rw [this, joint, hr]
    change (r : R) • win (win (inter c (box (win ω [] s) η)) (p.map .inl) []) [] (q.map .inr) = _
    rw [win_prefix_inl, win_suffix_inr, win_win]; simp
  rw [← this]
  exact Submodule.subset_span ⟨_, _, by simp; omega, rfl⟩

end MathlibExt.JointVolumeForm
