/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.TwistKnotGenus

set_option autoImplicit false

/-!
# The genus of closed homogeneous braids

A braid word is *homogeneous* if each generator occurs in it with one sign only. Positive words are homogeneous, and so is
`σ₀ σ₁⁻¹ σ₀ σ₁⁻¹`, whose closure is the figure-eight knot.

* `exists_hasConway_bands`: the closure of a product of `k` bands on `m + 1` strands has a Conway polynomial of degree at most `k - m`. The
  bands need not connect the strands.
* `top_of_homogeneous`: for a homogeneous word with `ℓ` letters in which every generator occurs, the coefficient of degree `ℓ - m` is `1` or
  `-1`.
* `braidSurface_minimal_of_homogeneous`: the surface with a disc for each strand and a band for each letter has the greatest Euler
  characteristic of all connected Seifert surfaces of this link.
* `two_mul_seifertGenus_homogeneous`: **the genus of a closed homogeneous braid** with `μ` components is given by `2 g + m + μ = ℓ + 1`.

The proof removes the letters of the last generator `a` one by one. The skein relation at one of two consecutive letters `a … a` replaces
`a b a` by `a⁻¹ b a` and by `b a`. The braid `a⁻¹ b a` is a product of as many bands as `b` has letters, so the first replacement has two
bands less and its Conway polynomial has no term of degree `ℓ - m`. The second one has one letter less. A single letter `a` is removed by
a Markov move.

-- Ref: [stallings1978] J. R. Stallings, Constructions of fibred knots and links, Proc. Sympos. Pure Math. 32 (1978) 55–60.
-- Ref: [cromwell1989] P. R. Cromwell, Homogeneous links, J. London Math. Soc. (2) 39 (1989) 535–552.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.GeomBraid

open QOU.LinkCarrier hiding conway
open QOU.BraidKnot QOU.Knot.BraidClosure Polynomial

/-! ## Products of bands -/

/-- The braid `b` is a product of `k` bands. -/
def IsBands {m : ℕ} (k : ℕ) (b : Braid m) : Prop := ∃ l : List (Band (m + 1)), l.length = k ∧ Reads l b

lemma IsBands.mul {m k k' : ℕ} {b b' : Braid m} (h : IsBands k b) (h' : IsBands k' b') : IsBands (k + k') (b * b') := by
  obtain ⟨l, rfl, h⟩ := h
  obtain ⟨l', rfl, h'⟩ := h'
  exact ⟨l ++ l', List.length_append, h.append h'⟩

lemma isBands_one (m : ℕ) : IsBands 0 (1 : Braid m) := ⟨[], rfl, [], rfl, rfl⟩

/-- The band of a letter. -/
def letterBand {m : ℕ} (x : Fin m × Bool) : Band (m + 1) := ⟨x.1, 0, by have := x.1.isLt; omega, x.2⟩

lemma reads_letter {m : ℕ} (x : Fin m × Bool) : Reads [letterBand x] (LinkCarrier.letterBraid x) :=
  ⟨[x], rfl, by simp [LinkCarrier.wordBraid]⟩

lemma isBands_letter {m : ℕ} (x : Fin m × Bool) : IsBands 1 (LinkCarrier.letterBraid x) := ⟨_, rfl, reads_letter x⟩

lemma wordBraid_cons {m : ℕ} (x : Fin m × Bool) (w : List (Fin m × Bool)) :
    LinkCarrier.wordBraid (x :: w) = LinkCarrier.letterBraid x * LinkCarrier.wordBraid w := by simp [LinkCarrier.wordBraid]

lemma isBands_word {m : ℕ} (w : List (Fin m × Bool)) : IsBands w.length (LinkCarrier.wordBraid w) := by
  induction w with
  | nil => exact isBands_one m
  | cons x w ih => rw [wordBraid_cons, List.length_cons, add_comm]; exact (isBands_letter x).mul ih

/-- The conjugate of a letter by the last generator is a band. -/
lemma isBands_conj_letter {m : ℕ} (x : Fin (m + 1) × Bool) (hx : x.1 ≠ Fin.last m) :
    IsBands 1 ((σlast m)⁻¹ * LinkCarrier.letterBraid x * σlast m) := by
  obtain ⟨i, e⟩ := x
  have hi : i.val < m := Fin.val_lt_last hx
  by_cases h : i.val + 1 < m
  · have hc : σ i * σlast m = σlast m * σ i := σ_comm _ _ (by simpa using h)
    have h1 : LinkCarrier.letterBraid (i, e) * σlast m = σlast m * LinkCarrier.letterBraid (i, e) := by
      cases e
      · exact (Commute.inv_left (show Commute (σ i) (σlast m) from hc)).eq
      · exact hc
    rw [mul_assoc, h1, inv_mul_cancel_left]; exact isBands_letter _
  · obtain ⟨j, rfl⟩ : ∃ j, m = j + 1 := ⟨m - 1, by omega⟩
    obtain rfl : i = Fin.castSucc (Fin.last j) := Fin.ext (show i.val = j by omega)
    have hr := rel_xz j
    have h2 : stab (j + 1) (σlast j) = σ (Fin.castSucc (Fin.last j)) := by unfold σlast; rw [stab_σ]
    rw [h2] at hr
    refine ⟨[⟨j, 1, by omega, e⟩], rfl,
      [(Fin.castSucc (Fin.last j), true), (Fin.last (j + 1), e), (Fin.castSucc (Fin.last j), false)], rfl, ?_⟩
    cases e
    · have := congrArg (·⁻¹) hr
      simp only [mul_inv_rev, inv_inv, ← mul_assoc] at this
      simpa [LinkCarrier.wordBraid, LinkCarrier.letterBraid, σlast, mul_assoc] using this
    · simpa [LinkCarrier.wordBraid, LinkCarrier.letterBraid, σlast, mul_assoc] using hr

lemma isBands_conj {m : ℕ} (w : List (Fin (m + 1) × Bool)) (hw : ∀ x ∈ w, x.1 ≠ Fin.last m) :
    IsBands w.length ((σlast m)⁻¹ * LinkCarrier.wordBraid w * σlast m) := by
  induction w with
  | nil =>
    have : (σlast m)⁻¹ * LinkCarrier.wordBraid ([] : List (Fin (m + 1) × Bool)) * σlast m = 1 := by simp [LinkCarrier.wordBraid]
    rw [this]; exact isBands_one _
  | cons x w ih =>
    have h := (isBands_conj_letter x (hw x List.mem_cons_self)).mul (ih fun y hy => hw y (List.mem_cons_of_mem _ hy))
    have e : (σlast m)⁻¹ * LinkCarrier.wordBraid (x :: w) * σlast m =
        (σlast m)⁻¹ * LinkCarrier.letterBraid x * σlast m * ((σlast m)⁻¹ * LinkCarrier.wordBraid w * σlast m) := by
      rw [wordBraid_cons]; group
    rw [e, List.length_cons, Nat.add_comm w.length 1]; exact h

/-! ## The Conway polynomial of a product of bands -/

section Skein

variable {m : ℕ} {β γ : Braid m} {i : Fin m} {P Q : ℤ[X]}

lemma hasConway_pos.{u} (h : HasConway.{u} (braidLink m (β * (σ i)⁻¹ * γ)) P) (h' : HasConway.{u} (braidLink m (β * γ)) Q) :
    HasConway.{u} (braidLink m (β * σ i * γ)) (P + X * Q) := fun R _ s F hF => by
  have h1 := h R s F hF
  have h2 := h' R s F hF
  rw [classF_braidLink] at h1 h2 ⊢
  rw [eval₂_add, eval₂_mul, eval₂_X, ← h1, ← h2]
  linear_combination hF.skein m β γ i

lemma hasConway_neg.{u} (h : HasConway.{u} (braidLink m (β * σ i * γ)) P) (h' : HasConway.{u} (braidLink m (β * γ)) Q) :
    HasConway.{u} (braidLink m (β * (σ i)⁻¹ * γ)) (P - X * Q) := fun R _ s F hF => by
  have h1 := h R s F hF
  have h2 := h' R s F hF
  rw [classF_braidLink] at h1 h2 ⊢
  rw [eval₂_sub, eval₂_mul, eval₂_X, ← h1, ← h2]
  linear_combination -hF.skein m β γ i

end Skein

private lemma exists_hasConway_joined {m : ℕ} {l : List (Band (m + 1))} {b : Braid m} (h : Reads l b)
    (hl : ∀ j : Fin m, ∃ β ∈ l, β.lo = j.castSucc ∧ β.hi = j.succ) :
    ∃ P : ℤ[X], HasConway.{0} (braidLink m b) P ∧ ∀ i, P.coeff i ≠ 0 → i + m ≤ l.length := by
  have key : ∀ p : Fin (m + 1), Relation.EqvGen (fun a b => ∃ β ∈ l, a = β.lo ∧ b = β.hi) p 0 := by
    intro p
    induction p using Fin.induction with
    | zero => exact .refl _
    | succ j ih =>
      obtain ⟨β, h1, h2, h3⟩ := hl j
      exact (Relation.EqvGen.symm _ _ (.rel _ _ ⟨β, h1, h2.symm, h3.symm⟩)).trans _ _ _ ih
  have hc := Band.surface_connected l (Nat.succ_pos m) fun p q => (key p).trans _ _ _ ((key q).symm _ _)
  have e : (⟦(Band.tiles l).closure (Band.tiles_apart l)⟧ : LinkClass) = braidLink m b :=
    (Quotient.sound (Band.closureLink_words l)).symm.trans h.class
  have hk : 0 < ((Band.tiles l).closure (Band.tiles_apart l)).k := by
    have h1 := congrArg LinkClass.card e
    rw [LinkClass.card_mk] at h1
    rw [h1]; exact (braidClosureEquiv (close ⟨m, b⟩)).2
  obtain ⟨P, h0, -, hd⟩ := SeifertSurface.exists_conway.{0} hc (dedges_nonempty hk)
  refine ⟨P, e ▸ h0, fun i hi => ?_⟩
  have := hd i hi
  rw [Band.surface_euler] at this
  push_cast at this; omega

private lemma exists_hasConway_from {m : ℕ} (J : ℕ) : ∀ {l : List (Band (m + 1))} {b : Braid m}, Reads l b →
    (∀ j : Fin m, J ≤ j.val → ∃ β ∈ l, β.lo = j.castSucc ∧ β.hi = j.succ) →
    ∃ P : ℤ[X], HasConway.{0} (braidLink m b) P ∧ ∀ i, P.coeff i ≠ 0 → i + m ≤ l.length := by
  induction J with
  | zero => exact fun h hl => exists_hasConway_joined h fun j => hl j (Nat.zero_le _)
  | succ J ih =>
    intro l b h hl
    by_cases hJ : J < m
    swap
    · exact ih h fun j hj => absurd j.isLt (by omega)
    have new : ∀ (l' : List (Band (m + 1))) (e : Bool), letterBand (⟨J, hJ⟩, e) ∈ l' →
        ∀ j : Fin m, J ≤ j.val → ∃ β ∈ l ++ l', β.lo = j.castSucc ∧ β.hi = j.succ := by
      intro l' e hl' j hj
      rcases hj.eq_or_lt with hj | hj
      · obtain rfl : j = ⟨J, hJ⟩ := Fin.ext hj.symm
        exact ⟨_, List.mem_append_right _ hl', rfl, rfl⟩
      · obtain ⟨β, h1, h2⟩ := hl j hj
        exact ⟨β, List.mem_append_left _ h1, h2⟩
    obtain ⟨P₁, a1, a2⟩ := ih (h.append (reads_letter (⟨J, hJ⟩, true))) (new _ true List.mem_cons_self)
    obtain ⟨P₂, b1, b2⟩ := ih (h.append (reads_letter (⟨J, hJ⟩, false))) (new _ false List.mem_cons_self)
    obtain ⟨P, c1, -⟩ := ih ((h.append (reads_letter (⟨J, hJ⟩, true))).append (reads_letter (⟨J, hJ⟩, false)))
      (by rw [List.append_assoc]; exact new _ true List.mem_cons_self)
    have e : b * LinkCarrier.letterBraid (⟨J, hJ⟩, true) * LinkCarrier.letterBraid (⟨J, hJ⟩, false) = b := mul_inv_cancel_right _ _
    rw [e] at c1
    refine ⟨P, c1, fun i hi => ?_⟩
    have h1 : HasConway.{0} (braidLink m (b * σ ⟨J, hJ⟩)) (P₂ + X * P) := by
      have := hasConway_pos (β := b) (γ := 1) (i := ⟨J, hJ⟩) (P := P₂) (Q := P) (by rw [mul_one]; exact b1) (by rw [mul_one]; exact c1)
      rwa [mul_one] at this
    have h2 : P₁ = P₂ + X * P := a1.unique h1
    have h3 : P₁.coeff (i + 1) = P₂.coeff (i + 1) + P.coeff i := by rw [h2, coeff_add, coeff_X_mul]
    rw [List.length_append] at a2 b2
    by_cases h4 : P₂.coeff (i + 1) = 0
    · have := a2 (i + 1) (by rw [h3, h4, zero_add]; exact hi)
      simp only [List.length_cons, List.length_nil] at this; omega
    · have := b2 (i + 1) h4
      simp only [List.length_cons, List.length_nil] at this; omega

/-- **The Conway polynomial of the closure of a product of `k` bands** on `m + 1` strands has degree at most `k - m`. -/
theorem exists_hasConway_bands {m k : ℕ} {b : Braid m} (h : IsBands k b) :
    ∃ P : ℤ[X], HasConway.{0} (braidLink m b) P ∧ ∀ i, P.coeff i ≠ 0 → i + m ≤ k := by
  obtain ⟨l, rfl, h⟩ := h
  exact exists_hasConway_from m h fun j hj => absurd j.isLt (by omega)

/-! ## Homogeneous words -/

/-- **A homogeneous word**: each generator occurs with one sign only. -/
def IsHomogeneous {m : ℕ} (w : List (Fin m × Bool)) : Prop := ∀ x ∈ w, ∀ y ∈ w, x.1 = y.1 → x.2 = y.2

/-- The Conway polynomial has the coefficient `1` or `-1` in degree `k - m`. -/
private def Top (m k : ℕ) (b : Braid m) : Prop :=
  ∃ (P : ℤ[X]) (i : ℕ), HasConway.{0} (braidLink m b) P ∧ i + m = k ∧ (P.coeff i = 1 ∨ P.coeff i = -1)

private lemma Top.comm {m k : ℕ} {a b : Braid m} (h : Top m k (a * b)) : Top m k (b * a) := by
  obtain ⟨P, i, h1, h2⟩ := h
  refine ⟨P, i, fun R _ s F hF => ?_, h2⟩
  rw [← h1 R s F hF, classF_braidLink, classF_braidLink, close_mul_comm]

private lemma Top.stab {m k : ℕ} {b : Braid m} (h : Top m k b) (e : Bool) :
    Top (m + 1) (k + 1) (LinkCarrier.stab m b * LinkCarrier.letterBraid (Fin.last m, e)) := by
  obtain ⟨P, i, h1, h2, h3⟩ := h
  refine ⟨P, i, fun R _ s F hF => ?_, by omega, h3⟩
  rw [← h1 R s F hF, classF_braidLink, classF_braidLink]
  cases e
  · exact congrArg F (Quot.sound (MarkovStep.stabNeg m b))
  · exact congrArg F (Quot.sound (MarkovStep.stabPos m b))

/-- The first of two consecutive letters `a … a` can be left out. -/
private lemma Top.double_pos {m k k' : ℕ} {b c : Braid (m + 1)} (hb : IsBands k ((σlast m)⁻¹ * b * σlast m)) (hc : IsBands k' c)
    (h : Top (m + 1) (k + k' + 1) (b * σlast m * c)) : Top (m + 1) (k + k' + 2) (σlast m * b * σlast m * c) := by
  obtain ⟨P, a1, a2⟩ := exists_hasConway_bands (hb.mul hc)
  obtain ⟨Q, i, b1, b2, b3⟩ := h
  have h0 : P.coeff (i + 1) = 0 := by
    by_contra h; have := a2 _ h; omega
  have := hasConway_pos (β := 1) (γ := b * σlast m * c) (i := Fin.last m) (P := P) (Q := Q)
    (by rw [one_mul, ← mul_assoc, ← mul_assoc]; exact a1) (by rw [one_mul]; exact b1)
  rw [one_mul, ← mul_assoc, ← mul_assoc] at this
  refine ⟨_, i + 1, this, by omega, ?_⟩
  rw [coeff_add, coeff_X_mul, h0]; omega

/-- The second of two consecutive letters `a⁻¹ … a⁻¹` can be left out. -/
private lemma Top.double_neg {m k k' : ℕ} {b c : Braid (m + 1)} (hb : IsBands k ((σlast m)⁻¹ * b * σlast m)) (hc : IsBands k' c)
    (h : Top (m + 1) (k + k' + 1) ((σlast m)⁻¹ * b * c)) : Top (m + 1) (k + k' + 2) ((σlast m)⁻¹ * b * (σlast m)⁻¹ * c) := by
  obtain ⟨P, a1, a2⟩ := exists_hasConway_bands (hb.mul hc)
  obtain ⟨Q, i, b1, b2, b3⟩ := h
  have h0 : P.coeff (i + 1) = 0 := by
    by_contra h; have := a2 _ h; omega
  refine ⟨_, i + 1, hasConway_neg (β := (σlast m)⁻¹ * b) (γ := c) (i := Fin.last m) (P := P) (Q := Q) a1 b1, by omega, ?_⟩
  rw [coeff_sub, coeff_X_mul, h0]; omega

/-- A letter on one more strand. -/
private def up {m : ℕ} (x : Fin m × Bool) : Fin (m + 1) × Bool := (x.1.castSucc, x.2)

private lemma wordBraid_up {m : ℕ} (w : List (Fin m × Bool)) :
    LinkCarrier.wordBraid (w.map up) = LinkCarrier.stab m (LinkCarrier.wordBraid w) := by
  induction w with
  | nil => simp [LinkCarrier.wordBraid]
  | cons x w ih =>
    rw [List.map_cons, wordBraid_cons, wordBraid_cons, ih, _root_.map_mul]
    congr 1
    obtain ⟨i, e⟩ := x
    cases e <;> simp [up, LinkCarrier.letterBraid]

private lemma exists_down {m : ℕ} (w : List (Fin (m + 1) × Bool)) (hw : ∀ x ∈ w, x.1 ≠ Fin.last m) : ∃ w' : List (Fin m × Bool), w = w'.map up := by
  induction w with
  | nil => exact ⟨[], rfl⟩
  | cons x w ih =>
    obtain ⟨w', rfl⟩ := ih fun y hy => hw y (List.mem_cons_of_mem _ hy)
    obtain ⟨i, hi⟩ := Fin.exists_castSucc_eq.2 (hw x List.mem_cons_self)
    exact ⟨(i, x.2) :: w', by rw [List.map_cons, up, hi]⟩

/-- The letters other than the last generator. -/
private def low {m : ℕ} (w : List (Fin (m + 1) × Bool)) : List (Fin (m + 1) × Bool) := w.filter fun x => x.1 ≠ Fin.last m

private lemma low_append {m : ℕ} (u v : List (Fin (m + 1) × Bool)) : low (u ++ v) = low u ++ low v := List.filter_append ..

private lemma low_cons_last {m : ℕ} (e : Bool) (v : List (Fin (m + 1) × Bool)) : low ((Fin.last m, e) :: v) = low v := by
  simp [low]

private lemma low_eq_self {m : ℕ} {w : List (Fin (m + 1) × Bool)} (hw : ∀ x ∈ w, x.1 ≠ Fin.last m) : low w = w :=
  List.filter_eq_self.2 fun x hx => by simpa using hw x hx

private lemma Top.rotate {m : ℕ} {u v : List (Fin m × Bool)} (h : Top m (u ++ v).length (LinkCarrier.wordBraid (u ++ v))) :
    Top m (v ++ u).length (LinkCarrier.wordBraid (v ++ u)) := by
  rw [LinkCarrier.wordBraid_append] at h ⊢
  rw [List.length_append, Nat.add_comm, ← List.length_append]; exact h.comm

/-- **The letters of the last generator can be left out**, if they have the same sign. -/
private lemma top_column {m : ℕ} (e : Bool) : ∀ (n : ℕ) (v : List (Fin (m + 1) × Bool)) (w : List (Fin m × Bool)), v.length = n →
    (∀ x ∈ v, x.1 = Fin.last m → x.2 = e) → low v = w.map up → Top m w.length (LinkCarrier.wordBraid w) →
    Top (m + 1) (v.length + 1) (LinkCarrier.wordBraid ((Fin.last m, e) :: v)) := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  rintro v w rfl hv hl hw
  by_cases h : (Fin.last m, e) ∈ v
  · obtain ⟨b, c, rfl, hb⟩ := List.eq_append_cons_of_mem h
    have hb' : ∀ x ∈ b, x.1 ≠ Fin.last m := fun x hx h1 =>
      hb (by have h2 := hv x (List.mem_append_left _ hx) h1; rwa [← h1, ← h2])
    rw [low_append, low_cons_last] at hl
    have hs : ∀ x ∈ b ++ c, x.1 = Fin.last m → x.2 = e := fun x hx => hv x (by
      simp only [List.mem_append, List.mem_cons] at hx ⊢; tauto)
    have hn : (b ++ (Fin.last m, e) :: c).length + 1 = b.length + c.length + 2 := by
      rw [List.length_append, List.length_cons]; omega
    have hw' : LinkCarrier.wordBraid ((Fin.last m, e) :: (b ++ (Fin.last m, e) :: c)) = LinkCarrier.letterBraid (Fin.last m, e) *
        LinkCarrier.wordBraid b * LinkCarrier.letterBraid (Fin.last m, e) * LinkCarrier.wordBraid c := by
      rw [wordBraid_cons, LinkCarrier.wordBraid_append, wordBraid_cons]; simp only [mul_assoc]
    rw [hn, hw']
    cases e
    · refine Top.double_neg (isBands_conj b hb') (isBands_word c) ?_
      have := ih (b ++ c).length (by simp) (b ++ c) w rfl hs (by rw [low_append]; exact hl) hw
      rw [wordBraid_cons, LinkCarrier.wordBraid_append, ← mul_assoc, List.length_append] at this
      exact this
    · refine Top.double_pos (isBands_conj b hb') (isBands_word c) ?_
      obtain ⟨w₁, w₂, rfl, h1, h2⟩ := List.map_eq_append_iff.1 hl.symm
      have := ih (c ++ b).length (by simp only [List.length_append, List.length_cons]; omega) (c ++ b) (w₂ ++ w₁) rfl
        (fun x hx => hs x (by simp only [List.mem_append] at hx ⊢; tauto)) (by rw [low_append, List.map_append, h1, h2]) hw.rotate
      rw [wordBraid_cons, LinkCarrier.wordBraid_append, ← mul_assoc, List.length_append, Nat.add_comm c.length] at this
      have := this.comm
      rw [← mul_assoc] at this
      exact this
  · have hv' : ∀ x ∈ v, x.1 ≠ Fin.last m := fun x hx h1 => h (by have h2 := hv x hx h1; rwa [← h1, ← h2])
    rw [low_eq_self hv'] at hl
    rw [hl, wordBraid_cons, wordBraid_up, List.length_map]
    exact (hw.stab e).comm

/-- **The top coefficient of the Conway polynomial of a closed homogeneous braid.** The word has `ℓ` letters on `m + 1` strands, and every
generator occurs in it. Then the coefficient of degree `ℓ - m` is `1` or `-1`. -/
theorem top_of_homogeneous : ∀ {m : ℕ} (w : List (Fin m × Bool)), (∀ i, ∃ x ∈ w, x.1 = i) → IsHomogeneous w →
    ∃ (P : ℤ[X]) (i : ℕ), HasConway.{0} (braidLink m (LinkCarrier.wordBraid w)) P ∧ i + m = w.length ∧ (P.coeff i = 1 ∨ P.coeff i = -1)
  | 0, w, _, _ => by
    obtain rfl : w = [] := List.eq_nil_iff_forall_not_mem.2 fun x _ => x.1.elim0
    refine ⟨1, 0, fun R _ s F hF => ?_, rfl, .inl (by simp)⟩
    rw [classF_braidLink, eval₂_one]; exact hF.unknot
  | m + 1, w, hw, hh => by
    obtain ⟨⟨_, e⟩, hx, rfl⟩ := hw (Fin.last m)
    obtain ⟨u, v, rfl⟩ := List.append_of_mem hx
    have hs : ∀ x ∈ v ++ u, x.1 = Fin.last m → x.2 = e := fun x hx' h => hh x (by
      simp only [List.mem_append, List.mem_cons] at hx' ⊢; tauto) _ hx h
    obtain ⟨w', hw'⟩ := exists_down (low (v ++ u)) fun x hx => by simpa using (List.mem_filter.1 hx).2
    have hmem : ∀ x : Fin m × Bool, x ∈ w' ↔ up x ∈ u ++ (Fin.last m, e) :: v := fun x => by
      have hinj : Function.Injective (up (m := m)) := fun a b h =>
        Prod.ext (Fin.castSucc_injective m (Prod.ext_iff.1 h).1) (Prod.ext_iff.1 h).2
      have h1 : x ∈ w' ↔ up x ∈ w'.map up := (List.mem_map_of_injective hinj).symm
      have h2 : up x ≠ (Fin.last m, e) := fun h => (Fin.castSucc_lt_last x.1).ne (congrArg Prod.fst h)
      rw [h1, ← hw', low, List.mem_filter]
      have h3 : (up x).1 ≠ Fin.last m := (Fin.castSucc_lt_last x.1).ne
      simp only [List.mem_append, List.mem_cons, h2, false_or, ne_eq, h3, not_false_eq_true, decide_true, and_true]; tauto
    have ih := top_of_homogeneous w' (fun i => by
      obtain ⟨⟨_, d⟩, h1, rfl⟩ := hw i.castSucc
      exact ⟨(i, d), (hmem _).2 h1, rfl⟩) fun x hx y hy h =>
        hh _ ((hmem x).1 hx) _ ((hmem y).1 hy) (congrArg Fin.castSucc h)
    have := top_column e _ (v ++ u) w' rfl hs hw' ih
    exact Top.rotate (u := (Fin.last m, e) :: v) this

/-- **Every connected Seifert surface of a closed homogeneous braid** with `ℓ` letters on `m + 1` strands, in which every generator occurs, has
`ℓ - m ≤ 1 - χ`. -/
theorem le_of_homogeneous {m : ℕ} (w : List (Fin m × Bool)) (hw : ∀ i, ∃ x ∈ w, x.1 = i) (hh : IsHomogeneous w)
    {L : PolygonalLink ℝ (Fin 3 → ℝ)} (hL : (⟦L⟧ : LinkClass) = braidLink m (LinkCarrier.wordBraid w)) {S : SeifertSurface L}
    (hS : S.Connected) : (w.length : ℤ) - m ≤ 1 - S.euler := by
  have hk : 0 < L.k := by
    have h1 := congrArg LinkClass.card hL
    rw [LinkClass.card_mk] at h1
    rw [h1]; exact (braidClosureEquiv (close ⟨m, LinkCarrier.wordBraid w⟩)).2
  obtain ⟨P, h0, -, hd⟩ := SeifertSurface.exists_conway.{0} hS (dedges_nonempty hk)
  obtain ⟨P', i, h0', h1, h2⟩ := top_of_homogeneous w hw hh
  rw [← hL] at h0'
  obtain rfl := h0.unique h0'
  have := hd i (by omega)
  omega

/-- **The surface of a closed homogeneous braid is minimal**: the surface with a disc for each strand and a band for each letter has the
greatest Euler characteristic of all connected Seifert surfaces. -/
theorem braidSurface_minimal_of_homogeneous {m : ℕ} (w : List (Fin m × Bool)) (hw : ∀ i, ∃ x ∈ w, x.1 = i) (hh : IsHomogeneous w) :
    (braidSurface (toBraidWord w)).Connected ∧ (braidSurface (toBraidWord w)).euler = (m : ℤ) + 1 - w.length ∧
      ∀ (L : PolygonalLink ℝ (Fin 3 → ℝ)) (S : SeifertSurface L), DeltaEquiv (closureLink (toBraidWord w)) L → S.Connected →
        S.euler ≤ (braidSurface (toBraidWord w)).euler := by
  have hl : (toBraidWord w).length = w.length := List.length_map ..
  have he : (braidSurface (toBraidWord w)).euler = (m : ℤ) + 1 - w.length := by rw [braidSurface_euler, hl]; push_cast; ring
  refine ⟨braidSurface_connected _ (Nat.succ_pos m) fun j => ?_, he, fun L S e hS => ?_⟩
  · obtain ⟨x, hx, h⟩ := hw ⟨j.val, by have := j.isLt; omega⟩
    exact ⟨letter x, List.mem_map_of_mem hx, Fin.ext (congrArg Fin.val h)⟩
  · have := le_of_homogeneous w hw hh (L := L) (by rw [braidLink_wordBraid]; exact (Quotient.sound e).symm) hS
    rw [he]; linarith

/-- **The genus of a closed homogeneous braid.** Let `w` be a homogeneous word with `ℓ` letters on `m + 1` strands in which every generator
occurs, and let the closure have `μ` components. Then its genus `g` is given by `2 g + m + μ = ℓ + 1`. -/
theorem two_mul_seifertGenus_homogeneous {m : ℕ} (w : List (Fin m × Bool)) (hw : ∀ i, ∃ x ∈ w, x.1 = i) (hh : IsHomogeneous w) :
    2 * seifertGenus (closureLink (toBraidWord w)) + m + components (toBraidWord w) = w.length + 1 := by
  obtain ⟨P, i, h0, h1, h2⟩ := top_of_homogeneous w hw hh
  rw [braidLink_wordBraid] at h0
  have hl : (toBraidWord w).length = w.length := List.length_map ..
  have hk : (closureLink (toBraidWord w)).k = components (toBraidWord w) := closureLink_k_eq_components _
  have hgen : ∀ j : Fin (m + 1 - 1), ∃ c ∈ toBraidWord w, c.gen = j := fun j => by
    obtain ⟨x, hx, h⟩ := hw ⟨j.val, by have := j.isLt; omega⟩
    exact ⟨letter x, List.mem_map_of_mem hx, Fin.ext (congrArg Fin.val h)⟩
  obtain ⟨c1, c2⟩ := components_add_le (toBraidWord w)
  have hF : ((toBraidWord w).map BraidCrossing.gen).toFinset = Finset.univ := by
    ext j
    simp only [List.mem_toFinset, Finset.mem_univ, iff_true]
    obtain ⟨c, hc, h⟩ := hgen j
    exact List.mem_map.2 ⟨c, hc, h⟩
  rw [hF, Finset.card_univ, Fintype.card_fin, hl] at c1
  rw [hl] at c2
  obtain ⟨g, hg⟩ : ∃ g, 2 * g + m + components (toBraidWord w) = w.length + 1 :=
    ⟨(w.length + 1 - m - components (toBraidWord w)) / 2, by omega⟩
  rw [seifertGenus_eq_of_conway (.refl _) (S := braidSurface (toBraidWord w)) (g := g) (i := i)
    (braidSurface_connected _ (Nat.succ_pos m) hgen) ?_ h0 (by omega) ?_ (by rw [hk]; omega), hg]
  · rw [braidSurface_euler, hl, ← h1]; push_cast; ring
  · rw [← LinkClass.card_mk, ← braidLink_wordBraid]; exact (braidClosureEquiv (close ⟨m, LinkCarrier.wordBraid w⟩)).2

end QOU.MathlibExt.PL.GeomBraid
