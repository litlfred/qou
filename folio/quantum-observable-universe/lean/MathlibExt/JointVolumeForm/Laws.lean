import MathlibExt.JointVolumeForm.Interleaving

/-!
# The laws of the joint form, and its uniqueness

* `P_joint_two`: the laws of the joint form of `-c` are the laws of `ω`, the laws of `η` and the
  crossing law `x ⊗ y - c (x ⊗ y)`.
* `holds_joint_iff`: the points of the joint form.
* `phase_eq_one`: if `c` and `s c` both slide through both forms and the degrees are coprime, `s = 1`.
* `eq_smul_joint`: the crossing law and the sorted words determine the form.
* `slides_flip`: the plain exchange slides through every pair of forms.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.JointVolumeForm
open Finset MathlibExt.VolumeFormAction

variable {R : Type*} [CommRing R] {X Y : Type*} [Fintype X] [Fintype Y]
variable [DecidableEq X] [DecidableEq Y]
variable {c : X → Y → Y → X → R} {r r' : Rˣ} {ω : List X → R} {η : List Y → R} {k l : ℕ}

/-! ## The laws -/

/-- A form in the first kind of letter, read on all words. -/
def onL : (List X → R) → List (X ⊕ Y) → R
  | u, [] => u []
  | u, .inl x :: w => onL (fun a => u (x :: a)) w
  | _, .inr _ :: _ => 0

/-- A form in the second kind of letter, read on all words. -/
def onR : (List Y → R) → List (X ⊕ Y) → R
  | v, [] => v []
  | v, .inr y :: w => onR (fun b => v (y :: b)) w
  | _, .inl _ :: _ => 0

/-- The form that is one on the word `p` and zero on all others. -/
def single {Z : Type*} [DecidableEq Z] (p : List Z) : List Z → R := fun w => if w = p then 1 else 0

/-- The crossing law `x₀ ⊗ y₀ - c (x₀ ⊗ y₀)`, as a form of degree two. -/
def crossLaw (c : X → Y → Y → X → R) (x₀ : X) (y₀ : Y) : List (X ⊕ Y) → R
  | [.inl x, .inr y] => if x = x₀ ∧ y = y₀ then 1 else 0
  | [.inr y, .inl x] => -c x₀ y₀ y x
  | _ => 0

lemma inter_box_one (u : List X → R) :
    inter c (box u (single ([] : List Y))) = onL u := by
  funext w
  induction w generalizing u with
  | nil => simp [inter, box, single, onL]
  | cons z w ih =>
    cases z with
    | inl x => exact ih _
    | inr y =>
      have h : (fun (a : List X) (b : List Y) =>
          pullL c (fun a y₀ => box u (single ([] : List Y)) a (y₀ :: b)) y a) = fun _ _ => 0 := by
        funext a b
        have := pullL_sum c (∅ : Finset Unit) (fun _ => (0 : R)) (fun _ _ _ => 0) y a
        simpa [box, single] using this
      simp only [inter, h, inter_zero, onL]
      rfl

lemma one_inter_box (v : List Y → R) :
    inter c (box (single ([] : List X)) v) = onR v := by
  funext w
  induction w generalizing v with
  | nil => simp [inter, box, single, onR]
  | cons z w ih =>
    cases z with
    | inl x =>
      have h : (fun (a : List X) (b : List Y) => box (single ([] : List X)) v (x :: a) b)
          = fun _ _ => 0 := by funext a b; simp [box, single]
      simp only [inter, h, inter_zero, onR]
      rfl
    | inr y =>
      have h : (fun (a : List X) (b : List Y) =>
          pullL c (fun a y₀ => box (single ([] : List X)) v a (y₀ :: b)) y a)
          = box (single []) fun b => v (y :: b) := by
        funext a b
        cases a with
        | nil => simp [pullL, box, single]
        | cons x a =>
          have := fun y₀ => pullL_sum c (∅ : Finset Unit) (fun _ => (0 : R)) (fun _ _ _ => 0) y₀ a
          simp only [sum_empty] at this
          simp [pullL, box, single, this]
      simp only [inter, h, ih, onR]

lemma pullL_zero_of {g : List X → Y → R} {a : List X}
    (h : ∀ a', a'.length = a.length → ∀ y, g a' y = 0) (y : Y) : pullL c g y a = 0 := by
  induction a generalizing g y with
  | nil => exact h [] rfl y
  | cons x a ih =>
    simp only [pullL]
    refine sum_eq_zero fun x₀ _ => sum_eq_zero fun y₀ _ => ?_
    rw [ih (fun a' ha y => h (x₀ :: a') (by simp [ha]) y), mul_zero]

lemma inter_deg {F : List X → List Y → R} {n : ℕ} (h : ∀ a b, a.length + b.length ≠ n → F a b = 0) :
    Deg n (inter c F) := by
  intro w
  induction w generalizing F n with
  | nil => intro hw; exact h [] [] (by simpa using hw)
  | cons z w ih =>
    intro hw
    cases n with
    | zero =>
      have : (∀ x : X, (fun a b => F (x :: a) b) = fun _ _ => 0) ∧
          ∀ y : Y, (fun a b => pullL c (fun a y₀ => F a (y₀ :: b)) y a) = fun _ _ => 0 :=
        ⟨fun x => funext fun a => funext fun b => h _ _ (by simp), fun y => funext fun a =>
          funext fun b => pullL_zero_of (fun _ _ _ => h _ _ (by simp)) y⟩
      cases z with
      | inl x => simp only [inter, this.1 x, inter_zero]; rfl
      | inr y => simp only [inter, this.2 y, inter_zero]; rfl
    | succ n =>
      have hw' : w.length ≠ n := by simpa using hw
      cases z with
      | inl x => exact ih (fun a b e => h _ _ (by simp; omega)) hw'
      | inr y =>
        exact ih (fun a b e => pullL_zero_of (fun a' ha y => h _ _ (by simp; omega)) y) hw'

lemma single_deg {Z : Type*} [DecidableEq Z] (p : List Z) :
    Deg p.length (single p : List Z → R) := by
  intro w hw
  exact ite_eq_right (fun e => hw (by rw [e]))

lemma inter_single_single (x₀ : X) (y₀ : Y) :
    inter (fun x y y' x' => -c x y y' x') (box (single [x₀]) (single [y₀]))
      = crossLaw c x₀ y₀ := by
  have hd : Deg 2 (inter (fun x y y' x' => -c x y y' x')
      (box (single [x₀] : List X → R) (single [y₀] : List Y → R))) := by
    refine inter_deg fun a b e => ?_
    by_cases ha : a.length = 1
    · rw [box, single_deg [y₀] b (by simp; omega), mul_zero]
    · rw [box, single_deg [x₀] a (by simpa using ha), zero_mul]
  funext w
  match w with
  | [] => exact hd _ (by simp)
  | [z] => rw [hd _ (by simp)]; cases z <;> rfl
  | [.inl x, .inl x'] => simp [inter, box, single, crossLaw]
  | [.inl x, .inr y] => simp [inter, pullL, box, single, crossLaw, ← ite_and, and_comm]
  | [.inr y, .inr y'] => simp [inter, pullL, box, single, crossLaw]
  | [.inr y, .inl x] => simp [inter, pullL, box, single, crossLaw]
  | z :: z' :: z'' :: w => rw [hd _ (by simp)]; cases z <;> cases z' <;> rfl

lemma deg_zero_eq {Z : Type*} [DecidableEq Z] {u : List Z → R} (h : Deg 0 u) :
    u = u [] • single [] := by
  funext w
  cases w with
  | nil => simp [single]
  | cons z w => rw [h _ (by simp)]; simp [single]

lemma deg_one_eq {Z : Type*} [Fintype Z] [DecidableEq Z] {u : List Z → R} (h : Deg 1 u) :
    u = ∑ z, u [z] • single [z] := by
  funext w
  simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, single]
  match w with
  | [] => rw [h _ (by simp)]; simp
  | [z] => simp
  | z :: z' :: w => rw [h _ (by simp)]; simp

lemma inter_box_smul (a b : R) (u : List X → R) (v : List Y → R) :
    inter c (box (a • u) (b • v)) = (a * b) • inter c (box u v) := by
  rw [← inter_smul]; congr 1; funext x y; simp [box]; ring

/-- Interleaving is linear in each factor, so a submodule can be tested on generators. -/
lemma inter_box_mem_of {S : Submodule R (List (X ⊕ Y) → R)} {A : Set (List X → R)}
    {B : Set (List Y → R)} (h : ∀ u ∈ A, ∀ v ∈ B, inter c (box u v) ∈ S) {u : List X → R}
    (hu : u ∈ Submodule.span R A) {v : List Y → R} (hv : v ∈ Submodule.span R B) :
    inter c (box u v) ∈ S := by
  induction hu using Submodule.span_induction with
  | zero => rw [box_zero_left, inter_zero]; exact S.zero_mem
  | add a b _ _ ha hb =>
    have : inter c (box (a + b) v) = inter c (box a v) + inter c (box b v) := by
      rw [← inter_add]; congr 1; funext x y; simp [box, add_mul]
    rw [this]; exact S.add_mem ha hb
  | smul r a _ ha =>
    have := inter_box_smul (c := c) r 1 a v
    rw [one_smul, mul_one] at this
    rw [this]; exact S.smul_mem _ ha
  | mem u hu =>
    induction hv using Submodule.span_induction with
    | zero => rw [box_zero_right, inter_zero]; exact S.zero_mem
    | add a b _ _ ha hb =>
      have : inter c (box u (a + b)) = inter c (box u a) + inter c (box u b) := by
        rw [← inter_add]; congr 1; funext x y; simp [box, mul_add]
      rw [this]; exact S.add_mem ha hb
    | smul r a _ ha =>
      have := inter_box_smul (c := c) 1 r u a
      rw [one_smul, one_mul] at this
      rw [this]; exact S.smul_mem _ ha
    | mem v hv => exact h u hu v hv

/-- If every letter is a partial, the constant one is a combination of values of the form. -/
lemma one_mem {Z : Type*} [DecidableEq Z] [Nonempty Z] {θ : List Z → R} {n : ℕ}
    (h : ∀ z, single [z] ∈ L θ n 1) : single [] ∈ P θ n 0 := by
  obtain ⟨z⟩ := ‹Nonempty Z›
  have := win_mem_P θ [z] [] (by simp) (L_le_P θ n 1 (h z)) (m := 0)
  have e : win (single [z] : List Z → R) [z] [] = single [] := by funext w; simp [win, single]
  rwa [e] at this

variable (c ω η k l) in
/-- The three kinds of law. -/
def laws : Submodule R (List (X ⊕ Y) → R) :=
  Submodule.span R ({t | ∃ u ∈ P ω k 2, t = onL u} ∪ {t | ∃ v ∈ P η l 2, t = onR v} ∪
    {t | ∃ x y, t = crossLaw c x y})

/-- **The laws of the joint form** of the crossing `-c` are the laws of `ω`, the laws of `η` and
the crossing law, and nothing else. -/
theorem P_joint_two [Nonempty X] [Nonempty Y] (hk : 1 ≤ k) (hl : 1 ≤ l)
    (h : Slides (fun x y y' x' => -c x y y' x') r r' ω η) (hω : Deg k ω) (hη : Deg l η)
    (hX : ∀ x, single [x] ∈ L ω k 1) (hY : ∀ y, single [y] ∈ L η l 1) :
    P (joint (fun x y y' x' => -c x y y' x') ω η) (k + l) 2 = laws c ω η k l := by
  apply le_antisymm
  · refine (P_joint_le h hω hη (by omega)).trans (Submodule.span_le.mpr ?_)
    rintro _ ⟨i, j, hi, hj, hij, u, hu, v, hv, rfl⟩
    have du := deg_of_mem hω hu
    have dv := deg_of_mem hη hv
    have : i = 2 ∧ j = 0 ∨ i = 1 ∧ j = 1 ∨ i = 0 ∧ j = 2 := by omega
    rcases this with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · rw [deg_zero_eq dv, ← one_smul R u, inter_box_smul, inter_box_one]
      exact Submodule.smul_mem _ _ (Submodule.subset_span (.inl (.inl ⟨u, hu, rfl⟩)))
    · refine inter_box_mem_of (A := {t | ∃ x, t = single [x]}) (B := {t | ∃ y, t = single [y]})
        ?_ ?_ ?_
      · rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩
        rw [inter_single_single]
        exact Submodule.subset_span (.inr ⟨x, y, rfl⟩)
      · rw [deg_one_eq du]
        exact Submodule.sum_mem _ fun x _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨x, rfl⟩)
      · rw [deg_one_eq dv]
        exact Submodule.sum_mem _ fun x _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨x, rfl⟩)
    · rw [deg_zero_eq du, ← one_smul R v, inter_box_smul, one_inter_box]
      exact Submodule.smul_mem _ _ (Submodule.subset_span (.inl (.inr ⟨v, hv, rfl⟩)))
  · refine Submodule.span_le.mpr ?_
    rintro _ ((⟨u, hu, rfl⟩ | ⟨v, hv, rfl⟩) | ⟨x, y, rfl⟩)
    · rw [← inter_box_one (c := fun x y y' x' => -c x y y' x')]
      refine inter_box_mem_of ?_ hu (one_mem hY)
      rintro _ ⟨p, s, e, rfl⟩ _ ⟨p', s', e', rfl⟩
      have : win η p' s' = win η [] (p' ++ s') := by
        funext w
        cases w with
        | nil => simp [win]
        | cons z w =>
          rw [hη.win p' s' e' _ (by simp), hη.win [] (p' ++ s') (m := 0) (by simp; omega) _ (by simp)]
      rw [this]
      exact right_mem h (by simp; omega)
    · rw [← one_inter_box (c := fun x y y' x' => -c x y y' x')]
      refine inter_box_mem_of ?_ (one_mem hX) hv
      rintro _ ⟨p, s, e, rfl⟩ _ ⟨p', s', e', rfl⟩
      have : win ω p s = win ω (p ++ s) [] := by
        funext w
        cases w with
        | nil => simp [win]
        | cons z w =>
          rw [hω.win p s e _ (by simp), hω.win (p ++ s) [] (m := 0) (by simp; omega) _ (by simp)]
      rw [this]
      exact left_mem h (by simp; omega)
    · rw [← inter_single_single]
      refine inter_box_mem_of ?_ (hX x) (hY y)
      rintro _ ⟨p, e, rfl⟩ _ ⟨p', e', rfl⟩
      exact left_mem h (by simp; omega)

/-! ## Points -/

section Points
variable {B : Type*} [Ring B] [Algebra R B]

lemma ev_two {Z : Type*} [Fintype Z] (z : Z → B) (t : List Z → R) :
    ev z 2 t = ∑ a, ∑ b, t [a, b] • (z a * z b) := by
  simp only [ev, win, mul_sum]
  refine sum_congr rfl fun a _ => sum_congr rfl fun b _ => ?_
  simp [← mul_assoc, ← Algebra.commutes, Algebra.smul_def]

/-- **Points of the joint form.** They are a point of `ω` and a point of `η` whose letters cross
by `c`. -/
theorem holds_joint_iff [Nonempty X] [Nonempty Y] (hk : 1 ≤ k) (hl : 1 ≤ l)
    (h : Slides (fun x y y' x' => -c x y y' x') r r' ω η) (hω : Deg k ω) (hη : Deg l η)
    (hX : ∀ x, single [x] ∈ L ω k 1) (hY : ∀ y, single [y] ∈ L η l 1) (z : X ⊕ Y → B) :
    Holds (joint (fun x y y' x' => -c x y y' x') ω η) (k + l) z 2 ↔
      Holds ω k (fun x => z (.inl x)) 2 ∧ Holds η l (fun y => z (.inr y)) 2 ∧
      ∀ x₀ y₀, z (.inl x₀) * z (.inr y₀)
        = ∑ y, ∑ x, c x₀ y₀ y x • (z (.inr y) * z (.inl x)) := by
  have e1 : ∀ u : List X → R, ev z 2 (onL u) = ev (fun x => z (.inl x)) 2 u := fun u => by
    simp [ev_two, onL]
  have e2 : ∀ v : List Y → R, ev z 2 (onR v) = ev (fun y => z (.inr y)) 2 v := fun v => by
    simp [ev_two, onR]
  have e3 : ∀ x₀ y₀, ev z 2 (crossLaw c x₀ y₀) = z (.inl x₀) * z (.inr y₀)
      - ∑ y, ∑ x, c x₀ y₀ y x • (z (.inr y) * z (.inl x)) := fun x₀ y₀ => by
    simp [ev_two, crossLaw, ite_and, sub_eq_add_neg]
  unfold Holds
  rw [P_joint_two hk hl h hω hη hX hY, laws, holds_iff_gen]
  constructor
  · intro H
    exact ⟨fun u hu => e1 u ▸ H _ (.inl (.inl ⟨u, hu, rfl⟩)),
      fun v hv => e2 v ▸ H _ (.inl (.inr ⟨v, hv, rfl⟩)),
      fun x y => sub_eq_zero.mp (e3 x y ▸ H _ (.inr ⟨x, y, rfl⟩))⟩
  · rintro ⟨H1, H2, H3⟩ _ ((⟨u, hu, rfl⟩ | ⟨v, hv, rfl⟩) | ⟨x, y, rfl⟩)
    · rw [e1]; exact H1 u hu
    · rw [e2]; exact H2 v hv
    · rw [e3, H3, sub_self]

end Points

/-! ## The scale of the crossing, and uniqueness -/

lemma pullL_smul (s : R) (g : List X → Y → R) (y : Y) (a : List X) :
    pullL (fun x y y' x' => s * c x y y' x') g y a = s ^ a.length * pullL c g y a := by
  induction a generalizing g y with
  | nil => simp [pullL]
  | cons x a ih =>
    simp only [pullL, ih, mul_sum, List.length_cons, pow_succ]
    exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring

lemma pullR_smul (s : R) (h : X → List Y → R) (x : X) (b : List Y) :
    pullR (fun x y y' x' => s * c x y y' x') h x b = s ^ b.length * pullR c h x b := by
  induction b generalizing h x with
  | nil => simp [pullR]
  | cons y b ih =>
    simp only [pullR, ih, List.length_cons, pow_succ]
    have e := pullR_sum c (univ : Finset Unit) (fun _ => s)
      (fun _ x₁ b => ∑ x₀, ∑ y₀, c x₀ y₀ y x₁ * h x₀ (y₀ :: b)) x b
    simp only [univ_unique, sum_singleton] at e
    rw [mul_assoc, ← e]
    simp only [mul_sum, mul_assoc]

lemma slideL_scale (s : R) (hω : Deg k ω) (y₀ y : Y) :
    slideL (fun x y y' x' => s * c x y y' x') y₀ y ω = s ^ k • slideL c y₀ y ω := by
  funext a
  simp only [slideL, pullL_smul, Pi.smul_apply, smul_eq_mul]
  by_cases ha : a.length = k
  · rw [ha]
  · rw [pullL_zero_of (fun a' e y => by rw [hω a' (by omega), ite_self]), mul_zero, mul_zero]

lemma pullR_zero_of {h : X → List Y → R} {b : List Y}
    (H : ∀ b', b'.length = b.length → ∀ x, h x b' = 0) (x : X) : pullR c h x b = 0 := by
  induction b generalizing h x with
  | nil => exact H [] rfl x
  | cons y b ih =>
    refine ih (fun b' e x => sum_eq_zero fun x₀ _ => sum_eq_zero fun y₀ _ => ?_) x
    rw [H _ (by simp [e]), mul_zero]

lemma slideR_scale (s : R) (hη : Deg l η) (x₀ x : X) :
    slideR (fun x y y' x' => s * c x y y' x') x₀ x η = s ^ l • slideR c x₀ x η := by
  funext b
  simp only [slideR, pullR_smul, Pi.smul_apply, smul_eq_mul]
  by_cases hb : b.length = l
  · rw [hb]
  · rw [pullR_zero_of (fun b' e x => by rw [hη b' (by omega), ite_self]), mul_zero, mul_zero]

/-- A crossing that slides through both forms still does after a change of sign, up to signs. -/
theorem Slides.neg (h : Slides c 1 1 ω η) (hω : Deg k ω) (hη : Deg l η) :
    Slides (fun x y y' x' => -c x y y' x') ((-1) ^ k) ((-1) ^ l) ω η := by
  have e : (fun x y y' x' => -c x y y' x') = fun x y y' x' => (-1 : R) * c x y y' x' := by
    funext x y y' x'; ring
  refine ⟨fun y₀ y => ?_, fun x₀ x => ?_, ?_, ?_, ?_⟩
  · rw [e, slideL_scale _ hω, h.left]; split_ifs <;> simp
  · rw [e, slideR_scale _ hη, h.right]; split_ifs <;> simp
  · obtain ⟨d, hd⟩ := h.undo; exact ⟨fun x y y' x' => -d x y y' x', by simpa using hd⟩
  · obtain ⟨d, hd⟩ := h.undoL; exact ⟨fun x y y' x' => -d x y y' x', by simpa using hd⟩
  · obtain ⟨d, hd⟩ := h.undoR; exact ⟨fun x y y' x' => -d x y y' x', by simpa using hd⟩

/-- **The crossing has no free phase.** If `c` and `s c` both slide through two nondegenerate forms
of coprime degrees, then `s = 1`. -/
theorem phase_eq_one [Nonempty X] [Nonempty Y] (hkl : k.Coprime l) {s : R}
    (h : Slides c 1 1 ω η) (h' : Slides (fun x y y' x' => s * c x y y' x') 1 1 ω η)
    (hω : Deg k ω) (hη : Deg l η) (h0 : ∀ r : R, r • ω = 0 → r = 0)
    (h0' : ∀ r : R, r • η = 0 → r = 0) : s = 1 := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  have e1 : s ^ k = 1 := by
    have := h'.left y y
    rw [slideL_scale _ hω, h.left] at this
    simp only [ite_true, Units.val_one, one_smul] at this
    exact sub_eq_zero.mp (h0 _ (by rw [sub_smul, this, one_smul, sub_self]))
  have e2 : s ^ l = 1 := by
    have := h'.right x x
    rw [slideR_scale _ hη, h.right] at this
    simp only [ite_true, Units.val_one, one_smul] at this
    exact sub_eq_zero.mp (h0' _ (by rw [sub_smul, this, one_smul, sub_self]))
  have := pow_gcd_eq_one.mpr ⟨e1, e2⟩
  rwa [hkl.gcd_eq_one, pow_one] at this

/-- **Uniqueness.** A form that obeys the crossing law and is a multiple of `ω ⊗ η` on sorted words
is that multiple of the joint form. -/
theorem eq_smul_joint {t : List (X ⊕ Y) → R} (ht : Crosses c t) {m : R}
    (hs : ∀ a b, t (a.map .inl ++ b.map .inr) = m * (ω a * η b)) : t = m • joint c ω η := by
  rw [eq_inter_of_crosses c ht, joint, ← inter_smul]
  congr 1
  funext a b
  exact hs a b

/-! ## The plain exchange -/

/-- The plain exchange of letters. -/
def flip : X → Y → Y → X → R := fun x y y' x' => if y' = y ∧ x' = x then 1 else 0

lemma pullL_flip (g : List X → Y → R) (y : Y) (a : List X) : pullL flip g y a = g a y := by
  induction a generalizing g y with
  | nil => rfl
  | cons x a ih => simp [pullL, flip, ih, ite_and]

lemma pullR_flip (h : X → List Y → R) (x : X) (b : List Y) : pullR flip h x b = h x b := by
  induction b generalizing h x with
  | nil => rfl
  | cons y b ih => simp [pullR, flip, ih, ite_and]

/-- The plain exchange slides through every pair of forms. -/
theorem slides_flip (ω : List X → R) (η : List Y → R) :
    Slides (flip : X → Y → Y → X → R) 1 1 ω η := by
  refine ⟨fun y₀ y => ?_, fun x₀ x => ?_, ⟨flip, ?_⟩, ⟨fun x y y' x' => flip x y y' x', ?_⟩,
    ⟨fun x y y' x' => flip x y y' x', ?_⟩⟩
  · funext a; rw [slideL, pullL_flip]; split_ifs <;> simp
  · funext a; rw [slideR, pullR_flip]; split_ifs <;> simp
  all_goals
    intro x₁ y₁ x₂ y₂
    simp only [flip, ite_and, eq_comm, mul_ite, mul_one, mul_zero]
    split_ifs <;> simp_all

/-- A scalar that kills a form with every letter as a partial is zero. -/
lemma eq_zero_of_smul {Z : Type*} [DecidableEq Z] [Nonempty Z] {θ : List Z → R} {n : ℕ}
    (h : ∀ z, single [z] ∈ L θ n 1) {r : R} (hr : r • θ = 0) : r = 0 := by
  obtain ⟨z⟩ := ‹Nonempty Z›
  have key : ∀ u ∈ L θ n 1, r • u = 0 := fun u hu => by
    induction hu using Submodule.span_induction with
    | zero => simp
    | add a b _ _ ha hb => rw [smul_add, ha, hb, add_zero]
    | smul s a _ ha => rw [smul_comm, ha, smul_zero]
    | mem u hu => obtain ⟨p, _, rfl⟩ := hu; funext w; exact congrFun hr _
  simpa [single] using congrFun (key _ (h z)) [z]

/-- The joint form has degree `k + l`. -/
lemma joint_deg (hω : Deg k ω) (hη : Deg l η) : Deg (k + l) (joint c ω η) :=
  inter_deg fun a b e => by
    by_cases ha : a.length = k
    · rw [box, hη b (by omega), mul_zero]
    · rw [box, hω a ha, zero_mul]

end MathlibExt.JointVolumeForm
