/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import MathlibExt.OreExtensionNoetherian
import Mathlib.Algebra.Group.Subgroup.Pointwise
import Mathlib.Algebra.Ring.Subring.Basic
import Mathlib.Tactic.NoncommRing

/-!
# Filtered skew extensions are Noetherian

Let `A` be a ring, `σ : A →+* A`, `B ≤ C` subrings of `A` and `y ∈ C` such that

* `σ` maps `B` onto `B`;
* `y b − σ(b) y ∈ B` for every `b ∈ B`;
* every element of `C` is a finite sum `∑ bⱼ yʲ` with `bⱼ ∈ B`.

**Theorem** (`isNoetherianRing`). If `B` is left Noetherian, so is `C`.

This is the skew Hilbert basis theorem for `B[y; σ, δ]` with `δ(b) = y b − σ(b) y`, in a form
that needs no model of the Ore extension: `C` is only required to be *spanned* by the `B yʲ`
(no uniqueness of coefficients), exactly as for the G-algebra theorem. Proof by twisted leading
ideals: `lcIdeal I n` is the set of `c ∈ B` with `σⁿ(c) yⁿ ≡ a` modulo lower degree for some
`a ∈ I`. Uniform stabilisation is `OreExtension.stabilizes_of_leading`.
-/

set_option autoImplicit false

namespace FilteredSkew

variable {A : Type*} [Ring A] (B : Subring A) (y : A) (σ : A →+* A)

/-- The iterates `σⁿ` as ring homomorphisms. -/
def tw : ℕ → A →+* A
  | 0 => RingHom.id A
  | n + 1 => σ.comp (tw n)

theorem tw_succ (n : ℕ) (a : A) : tw σ (n + 1) a = σ (tw σ n a) := rfl

/-- The span of `b yʲ`, `b ∈ B`, `j < n`: elements of degree below `n`. -/
def F (n : ℕ) : AddSubgroup A :=
  AddSubgroup.closure {a | ∃ b ∈ B, ∃ j < n, a = b * y ^ j}

variable {B y σ}

theorem gen_mem_F {b : A} (hb : b ∈ B) {j n : ℕ} (h : j < n) : b * y ^ j ∈ F B y n :=
  AddSubgroup.subset_closure ⟨b, hb, j, h, rfl⟩

theorem F_mono {m n : ℕ} (h : m ≤ n) : F B y m ≤ F B y n :=
  AddSubgroup.closure_mono fun _ ⟨b, hb, j, hj, e⟩ => ⟨b, hb, j, lt_of_lt_of_le hj h, e⟩

theorem F_zero : F B y 0 = ⊥ := by
  rw [F, AddSubgroup.closure_eq_bot_iff]
  rintro _ ⟨_, _, j, hj, _⟩
  exact absurd hj (Nat.not_lt_zero j)

/-- `F n` is stable under left multiplication by `B`. -/
theorem mul_mem_F {r : A} (hr : r ∈ B) {n : ℕ} {f : A} (hf : f ∈ F B y n) : r * f ∈ F B y n := by
  induction hf using AddSubgroup.closure_induction with
  | mem a ha =>
    obtain ⟨b, hb, j, hj, rfl⟩ := ha
    rw [← mul_assoc]; exact gen_mem_F (B.mul_mem hr hb) hj
  | zero => rw [mul_zero]; exact zero_mem _
  | add a b _ _ ha hb => rw [mul_add]; exact add_mem ha hb
  | neg a _ ha => rw [mul_neg]; exact neg_mem ha

variable (hσ : ∀ b ∈ B, σ b ∈ B) (hδ : ∀ b ∈ B, y * b - σ b * y ∈ B)
include hσ hδ

/-- `y F n ⊆ F (n + 1)`. -/
theorem y_mul_mem_F {n : ℕ} {f : A} (hf : f ∈ F B y n) : y * f ∈ F B y (n + 1) := by
  induction hf using AddSubgroup.closure_induction with
  | mem a ha =>
    obtain ⟨b, hb, j, hj, rfl⟩ := ha
    have e : y * (b * y ^ j) = σ b * y ^ (j + 1) + (y * b - σ b * y) * y ^ j := by
      rw [pow_succ', sub_mul, ← mul_assoc, ← mul_assoc, mul_assoc (σ b) y]; abel
    rw [e]
    exact add_mem (gen_mem_F (hσ b hb) (by omega)) (gen_mem_F (hδ b hb) (by omega))
  | zero => rw [mul_zero]; exact zero_mem _
  | add a b _ _ ha hb => rw [mul_add]; exact add_mem ha hb
  | neg a _ ha => rw [mul_neg]; exact neg_mem ha

omit hσ hδ in
/-- An element of degree `≤ n` is `b yⁿ` plus lower terms. -/
theorem exists_lead {n : ℕ} {a : A} (ha : a ∈ F B y (n + 1)) :
    ∃ b ∈ B, a - b * y ^ n ∈ F B y n := by
  induction ha using AddSubgroup.closure_induction with
  | mem a ha =>
    obtain ⟨b, hb, j, hj, rfl⟩ := ha
    rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
    · exact ⟨0, B.zero_mem, by rw [zero_mul, sub_zero]; exact gen_mem_F hb hj⟩
    · exact ⟨b, hb, by rw [sub_self]; exact zero_mem _⟩
  | zero => exact ⟨0, B.zero_mem, by rw [zero_mul, sub_zero]; exact zero_mem _⟩
  | add a a' _ _ ha ha' =>
    obtain ⟨b, hb, h⟩ := ha
    obtain ⟨b', hb', h'⟩ := ha'
    refine ⟨b + b', B.add_mem hb hb', ?_⟩
    have e : a + a' - (b + b') * y ^ n = (a - b * y ^ n) + (a' - b' * y ^ n) := by
      rw [add_mul]; abel
    rw [e]; exact add_mem h h'
  | neg a _ ha =>
    obtain ⟨b, hb, h⟩ := ha
    refine ⟨-b, B.neg_mem hb, ?_⟩
    have e : -a - -b * y ^ n = -(a - b * y ^ n) := by rw [neg_mul]; abel
    rw [e]; exact neg_mem h

omit hδ in
theorem tw_mem (n : ℕ) {b : A} (hb : b ∈ B) : tw σ n b ∈ B := by
  induction n with
  | zero => exact hb
  | succ n ih => exact hσ _ ih

omit hσ hδ in
theorem tw_surj (hs : ∀ b ∈ B, ∃ c ∈ B, σ c = b) (n : ℕ) {b : A} (hb : b ∈ B) :
    ∃ c ∈ B, tw σ n c = b := by
  induction n generalizing b with
  | zero => exact ⟨b, hb, rfl⟩
  | succ n ih =>
    obtain ⟨c, hc, rfl⟩ := hs b hb
    obtain ⟨d, hd, rfl⟩ := ih hc
    exact ⟨d, hd, rfl⟩

variable {C : Subring A} (hBC : B ≤ C) (hyC : y ∈ C)

omit hδ in
/-- The twisted leading ideal of a left ideal `I` of `C` in degree `n`. -/
def lcIdeal (y : A) (I : Submodule C C) (n : ℕ) : Submodule B B where
  carrier := {c | ∃ a ∈ I, (a : A) - tw σ n (c : A) * y ^ n ∈ F B y n}
  add_mem' := by
    rintro c c' ⟨a, ha, h⟩ ⟨a', ha', h'⟩
    refine ⟨a + a', I.add_mem ha ha', ?_⟩
    have e : ((a + a' : C) : A) - tw σ n ((c + c' : B) : A) * y ^ n =
        ((a : A) - tw σ n (c : A) * y ^ n) + ((a' : A) - tw σ n (c' : A) * y ^ n) := by
      simp only [Subring.coe_add, map_add, add_mul]; abel
    rw [e]; exact add_mem h h'
  zero_mem' := ⟨0, I.zero_mem, by simp⟩
  smul_mem' := by
    rintro r c ⟨a, ha, h⟩
    refine ⟨(⟨tw σ n r, hBC (tw_mem hσ n r.2)⟩ : C) • a, I.smul_mem _ ha, ?_⟩
    have e : (((⟨tw σ n r, hBC (tw_mem hσ n r.2)⟩ : C) • a : C) : A) - tw σ n ((r • c : B) : A) * y ^ n
        = tw σ n r * ((a : A) - tw σ n (c : A) * y ^ n) := by
      simp only [smul_eq_mul, Subring.coe_mul, map_mul, mul_sub, mul_assoc]
    rw [e]; exact mul_mem_F (tw_mem hσ n r.2) h

include hyC in
theorem lcIdeal_succ (I : Submodule C C) (n : ℕ) :
    lcIdeal hσ hBC y I n ≤ lcIdeal hσ hBC y I (n + 1) := by
  rintro c ⟨a, ha, h⟩
  refine ⟨⟨y, hyC⟩ • a, I.smul_mem _ ha, ?_⟩
  have e : (((⟨y, hyC⟩ : C) • a : C) : A) - tw σ (n + 1) (c : A) * y ^ (n + 1) =
      y * ((a : A) - tw σ n (c : A) * y ^ n) +
        (y * tw σ n (c : A) - σ (tw σ n (c : A)) * y) * y ^ n := by
    rw [smul_eq_mul, Subring.coe_mul, tw_succ, pow_succ', mul_sub, sub_mul]
    simp only [mul_assoc]; abel
  rw [e]
  exact add_mem (y_mul_mem_F hσ hδ h) (gen_mem_F (hδ _ (tw_mem hσ n c.2)) (by omega))

omit hδ in
theorem lcIdeal_mono {I J : Submodule C C} (h : I ≤ J) (n : ℕ) :
    lcIdeal hσ hBC y I n ≤ lcIdeal hσ hBC y J n := by
  rintro c ⟨a, ha, h'⟩
  exact ⟨a, h ha, h'⟩

omit hδ in
theorem le_of_lcIdeal_le (hs : ∀ b ∈ B, ∃ c ∈ B, σ c = b)
    (hspan : ∀ a ∈ C, ∃ n, a ∈ F B y n) {I J : Submodule C C} (hIJ : I ≤ J)
    (h : ∀ n, lcIdeal hσ hBC y J n ≤ lcIdeal hσ hBC y I n) : J ≤ I := by
  suffices H : ∀ n, ∀ a ∈ J, (a : A) ∈ F B y n → a ∈ I by
    intro a ha
    obtain ⟨n, hn⟩ := hspan a a.2
    exact H n a ha hn
  intro n
  induction n with
  | zero =>
    intro a _ hn
    rw [F_zero, AddSubgroup.mem_bot] at hn
    have : a = 0 := Subtype.ext hn
    rw [this]; exact I.zero_mem
  | succ n ih =>
    intro a ha hn
    obtain ⟨b, hb, hlead⟩ := exists_lead hn
    obtain ⟨c, hc, rfl⟩ := tw_surj hs n hb
    have hmem : (⟨_, hc⟩ : B) ∈ lcIdeal hσ hBC y J n := ⟨a, ha, hlead⟩
    obtain ⟨a', ha', h'⟩ := h n hmem
    have hsub : a - a' ∈ I := by
      refine ih _ (J.sub_mem ha (hIJ ha')) ?_
      have e : ((a - a' : C) : A) = ((a : A) - tw σ n c * y ^ n) -
          ((a' : A) - tw σ n c * y ^ n) := by push_cast; abel
      rw [e]; exact sub_mem hlead h'
    have := I.add_mem hsub ha'
    rwa [sub_add_cancel] at this

include hBC hyC in
/-- **Filtered skew Hilbert basis theorem.** If `B` is left Noetherian, `σ` maps `B` onto `B`,
`y b − σ(b) y ∈ B` for `b ∈ B`, and `C ∋ y` is spanned by the `B yʲ`, then `C` is left
Noetherian. -/
theorem isNoetherianRing [IsNoetherianRing B] (hs : ∀ b ∈ B, ∃ c ∈ B, σ c = b)
    (hspan : ∀ a ∈ C, ∃ n, a ∈ F B y n) : IsNoetherianRing C := by
  rw [IsNoetherianRing, ← monotone_stabilizes_iff_noetherian]
  exact OreExtension.stabilizes_of_leading (lcIdeal hσ hBC y) (lcIdeal_succ hσ hδ hBC hyC)
    (fun _ _ h n => lcIdeal_mono hσ hBC h n)
    fun _ _ h h' => le_of_lcIdeal_le hσ hBC hs hspan h h'

/-! ## Spanning comes for free when `C` is generated by `B` and `y` -/

section Closure

omit hσ hδ in
theorem mul_pow_mem_F {n : ℕ} {f : A} (hf : f ∈ F B y n) (k : ℕ) : f * y ^ k ∈ F B y (n + k) := by
  induction hf using AddSubgroup.closure_induction with
  | mem a ha =>
    obtain ⟨b, hb, j, hj, rfl⟩ := ha
    rw [mul_assoc, ← pow_add]; exact gen_mem_F hb (by omega)
  | zero => rw [zero_mul]; exact zero_mem _
  | add a b _ _ ha hb => rw [add_mul]; exact add_mem ha hb
  | neg a _ ha => rw [neg_mul]; exact neg_mem ha

theorem pow_mul_mem_F (j : ℕ) {b : A} (hb : b ∈ B) : y ^ j * b ∈ F B y (j + 1) := by
  induction j with
  | zero => rw [pow_zero, one_mul]; simpa using gen_mem_F (y := y) hb (Nat.zero_lt_one)
  | succ j ih => rw [pow_succ', mul_assoc]; exact y_mul_mem_F hσ hδ ih

theorem mul_mem_F_F {m n : ℕ} {f g : A} (hf : f ∈ F B y m) (hg : g ∈ F B y n) :
    f * g ∈ F B y (m + n) := by
  induction hf using AddSubgroup.closure_induction with
  | mem a ha =>
    obtain ⟨b, hb, j, hj, rfl⟩ := ha
    induction hg using AddSubgroup.closure_induction with
    | mem a' ha' =>
      obtain ⟨b', hb', k, hk, rfl⟩ := ha'
      have h1 := mul_pow_mem_F (pow_mul_mem_F hσ hδ j hb') k
      have h2 := mul_mem_F hb h1
      rw [show b * y ^ j * (b' * y ^ k) = b * ((y ^ j * b') * y ^ k) by simp only [mul_assoc]]
      exact F_mono (by omega) h2
    | zero => rw [mul_zero]; exact zero_mem _
    | add a b _ _ ha hb => rw [mul_add]; exact add_mem ha hb
    | neg a _ ha => rw [mul_neg]; exact neg_mem ha
  | zero => rw [zero_mul]; exact zero_mem _
  | add a b _ _ ha hb => rw [add_mul]; exact add_mem ha hb
  | neg a _ ha => rw [neg_mul]; exact neg_mem ha

/-- Every element of the subring generated by `B` and `y` has finite degree. -/
theorem exists_mem_F_of_mem_closure {a : A} (ha : a ∈ Subring.closure ((B : Set A) ∪ {y})) :
    ∃ n, a ∈ F B y n := by
  induction ha using Subring.closure_induction with
  | mem x hx =>
    rcases hx with hx | hx
    · exact ⟨1, by simpa using gen_mem_F (y := y) hx Nat.zero_lt_one⟩
    · rw [Set.mem_singleton_iff.mp hx]
      exact ⟨2, by simpa using gen_mem_F (y := y) B.one_mem (show 1 < 2 by omega)⟩
  | zero => exact ⟨0, zero_mem _⟩
  | one => exact ⟨1, by simpa using gen_mem_F (y := y) B.one_mem Nat.zero_lt_one⟩
  | add a b _ _ ha hb =>
    obtain ⟨m, hm⟩ := ha
    obtain ⟨n, hn⟩ := hb
    exact ⟨m + n, add_mem (F_mono (by omega) hm) (F_mono (by omega) hn)⟩
  | neg a _ ha =>
    obtain ⟨m, hm⟩ := ha
    exact ⟨m, neg_mem hm⟩
  | mul a b _ _ ha hb =>
    obtain ⟨m, hm⟩ := ha
    obtain ⟨n, hn⟩ := hb
    exact ⟨m + n, mul_mem_F_F hσ hδ hm hn⟩

/-- **Filtered skew Hilbert basis theorem, generated form.** If `B` is left Noetherian, `σ`
maps `B` onto `B` and `y b − σ(b) y ∈ B` for `b ∈ B`, then the subring generated by `B` and
`y` is left Noetherian. -/
theorem isNoetherianRing_closure [IsNoetherianRing B] (hs : ∀ b ∈ B, ∃ c ∈ B, σ c = b) :
    IsNoetherianRing (Subring.closure ((B : Set A) ∪ {y})) :=
  isNoetherianRing hσ hδ (fun _ hb => Subring.subset_closure (Or.inl hb))
    (Subring.subset_closure (Or.inr rfl)) hs fun _ ha => exists_mem_F_of_mem_closure hσ hδ ha

end Closure

end FilteredSkew

namespace FilteredSkew

/-! ## Checking the hypotheses on generators -/

section Generators

variable {A : Type*} [Ring A] (y : A) (σ : A →+* A)

/-- The skew-derivation condition `y b − σ(b) y ∈ D` holds on a generated subring as soon as
it holds on the generators, provided the subring and its image under `σ` lie in `D`. -/
theorem delta_mem_closure {s : Set A} {D : Subring A} (hSD : Subring.closure s ≤ D)
    (hσD : ∀ b ∈ Subring.closure s, σ b ∈ D) (hgen : ∀ g ∈ s, y * g - σ g * y ∈ D) :
    ∀ b ∈ Subring.closure s, y * b - σ b * y ∈ D := by
  intro b hb
  induction hb using Subring.closure_induction with
  | mem x hx => exact hgen x hx
  | zero => simp
  | one => simp
  | add a b _ _ ha hb =>
    have e : y * (a + b) - σ (a + b) * y = (y * a - σ a * y) + (y * b - σ b * y) := by
      rw [map_add, mul_add, add_mul]; abel
    rw [e]; exact D.add_mem ha hb
  | neg a _ ha =>
    have e : y * -a - σ (-a) * y = -(y * a - σ a * y) := by rw [map_neg, mul_neg, neg_mul]; abel
    rw [e]; exact D.neg_mem ha
  | mul a b haS hbS ha hb =>
    have e : y * (a * b) - σ (a * b) * y = (y * a - σ a * y) * b + σ a * (y * b - σ b * y) := by
      rw [map_mul, mul_sub, sub_mul, mul_assoc, mul_assoc, mul_assoc]; noncomm_ring
    rw [e]
    exact D.add_mem (D.mul_mem ha (hSD hbS)) (D.mul_mem (hσD a haS) hb)

/-- `σ` maps a generated subring into `D` when it maps the generators into `D`. -/
theorem map_mem_closure {s : Set A} {D : Subring A} (hgen : ∀ g ∈ s, σ g ∈ D) :
    ∀ b ∈ Subring.closure s, σ b ∈ D := by
  intro b hb
  induction hb using Subring.closure_induction with
  | mem x hx => exact hgen x hx
  | zero => simp
  | one => simp
  | add a b _ _ ha hb => rw [map_add]; exact D.add_mem ha hb
  | neg a _ ha => rw [map_neg]; exact D.neg_mem ha
  | mul a b _ _ ha hb => rw [map_mul]; exact D.mul_mem ha hb

end Generators

end FilteredSkew
