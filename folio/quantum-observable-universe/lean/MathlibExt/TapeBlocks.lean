import MathlibExt.BoxIsotopy
import MathlibExt.ReversibleTapeMachine
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Real

/-!
# A reversible local machine as a map between rectangles

A configuration `(c, T)` of a machine with finitely many control symbols and tape symbols is placed at the
point `pt (c, T)` of the plane: the first coordinate is `3 c` plus the number whose digits are the right half
of the tape, the second is the number whose digits are the left half. Each rule becomes an affine map from
one rectangle to another of the same area; the rectangles of the rules are disjoint, and so are their images
when the machine is `Separated`. `connected_of_area_eq` then gives finitely many Hamiltonian flows whose
composition is one step of the machine (`exists_flows`).
-/

set_option autoImplicit false

open Set

noncomputable section

namespace MathlibExt.TapeBlocks

open MathlibExt.BoxIsotopy MathlibExt.ReversibleTape

/-! ### Numbers with digits in a sequence -/

section digits

variable {A : Type*} (d : A → ℕ) (m : ℕ)

/-- The number `0.(2 d(u 0))(2 d(u 1))…` in base `2 m`. -/
def code (u : ℕ → A) : ℝ := ∑' i, 2 * (d (u i) : ℝ) / (2 * m : ℝ) ^ (i + 1)

variable {d m} (hd : ∀ a, d a < m)
include hd

theorem one_le (a : A) : (1 : ℝ) ≤ m := by exact_mod_cast (Nat.zero_le _).trans_lt (hd a)

theorem digit_le (a : A) : (d a : ℝ) + 1 ≤ m := by exact_mod_cast hd a

omit hd in
theorem hasSum_geom (hm : (1 : ℝ) ≤ m) :
    HasSum (fun i : ℕ => (2 * m - 1 : ℝ) / (2 * m : ℝ) ^ (i + 1)) 1 := by
  have h0 : (0 : ℝ) < 2 * m := by linarith
  have h := (hasSum_geometric_of_lt_one (r := (2 * m : ℝ)⁻¹) (by positivity)
    (inv_lt_one_of_one_lt₀ (by linarith))).mul_left ((2 * m - 1 : ℝ) / (2 * m))
  convert h using 1
  · funext i; rw [inv_pow, pow_succ]; field_simp
  · have : (2 * m - 1 : ℝ) ≠ 0 := by linarith
    field_simp

theorem term_le (a : A) (i : ℕ) :
    2 * (d a : ℝ) / (2 * m : ℝ) ^ (i + 1) ≤ (2 * m - 1 : ℝ) / (2 * m : ℝ) ^ (i + 1) := by
  have h0 := one_le hd a
  have h1 := digit_le hd a
  apply div_le_div_of_nonneg_right _ (by positivity); linarith

theorem summable_code (u : ℕ → A) : Summable fun i => 2 * (d (u i) : ℝ) / (2 * m : ℝ) ^ (i + 1) :=
  Summable.of_nonneg_of_le (fun _ => by positivity) (fun i => term_le hd (u i) i)
    (hasSum_geom (one_le hd (u 0))).summable

theorem code_mem (u : ℕ → A) : code d m u ∈ Icc (0 : ℝ) 1 := by
  refine ⟨tsum_nonneg fun _ => by positivity, ?_⟩
  have h := hasSum_geom (one_le hd (u 0))
  rw [← h.tsum_eq]
  exact (summable_code hd u).tsum_le_tsum (fun i => term_le hd (u i) i) h.summable

theorem code_succ (u : ℕ → A) :
    code d m u = (2 * d (u 0) + code d m fun i => u (i + 1)) / (2 * m) := by
  have h0 := one_le hd (u 0)
  have h1 : (2 * m : ℝ) ≠ 0 := by positivity
  unfold code
  rw [(summable_code hd u).tsum_eq_zero_add, add_div, zero_add, pow_one, ← tsum_div_const]
  congr 2
  funext i
  rw [pow_succ _ (i + 1), div_div]

omit hd in
/-- The first digit and the rest are determined by the number. -/
theorem digit_sep (hm : (1 : ℝ) ≤ m) {k k' : ℕ} {t t' : ℝ} (ht : t ∈ Icc (0 : ℝ) 1)
    (ht' : t' ∈ Icc (0 : ℝ) 1) (h : (2 * k + t) / (2 * m) = (2 * k' + t') / (2 * m)) : k = k' ∧ t = t' := by
  have h1 : 2 * (k : ℝ) + t = 2 * k' + t' := by
    have : (2 * m : ℝ) ≠ 0 := by positivity
    linarith [(div_left_inj' this).1 h]
  have h2 : k = k' := by
    rcases lt_trichotomy k k' with h2 | h2 | h2
    · have : (k : ℝ) + 1 ≤ k' := by exact_mod_cast h2
      linarith [ht.2, ht'.1]
    · exact h2
    · have : (k' : ℝ) + 1 ≤ k := by exact_mod_cast h2
      linarith [ht'.2, ht.1]
  subst h2
  exact ⟨rfl, by linarith⟩

omit hd in
variable (d m) in
/-- The lower end of the interval of the numbers with the given first digits. -/
def lo : Option A × Option A → ℝ
  | (some a, none) => 2 * d a / (2 * m)
  | (some a, some b) => (2 * d a + 2 * d b / (2 * m)) / (2 * m)
  | (none, _) => 0

omit hd in
variable (m) in
/-- The length of the interval of the numbers with the given first digits. -/
def len : Option A × Option A → ℝ
  | (some _, none) => 1 / (2 * m)
  | (some _, some _) => 1 / (2 * m) / (2 * m)
  | (none, _) => 1

omit hd in
theorem len_pos (hm : (1 : ℝ) ≤ m) (u : Option A × Option A) : 0 < len m u := by
  rcases u with ⟨_ | a, _ | b⟩ <;> simp only [len] <;> positivity

/-- A number in the interval has the given digits. -/
theorem mem_interval {u : Option A × Option A} {x : ℝ} (hx : x ∈ Icc (lo d m u) (lo d m u + len m u)) :
    x ∈ Icc (0 : ℝ) 1 ∧ ∀ a, u.1 = some a → ∃ t ∈ Icc (0 : ℝ) 1, x = (2 * d a + t) / (2 * m) ∧
      ∀ b, u.2 = some b → ∃ t' ∈ Icc (0 : ℝ) 1, t = (2 * d b + t') / (2 * m) := by
  have unit : ∀ (a : A) (t : ℝ), t ∈ Icc (0 : ℝ) 1 → (2 * d a + t) / (2 * m) ∈ Icc (0 : ℝ) 1 := by
    intro a t ht
    have h0 := one_le hd a
    have h1 := digit_le hd a
    refine ⟨div_nonneg (by linarith [ht.1, (Nat.cast_nonneg (d a) : (0 : ℝ) ≤ _)]) (by positivity), ?_⟩
    rw [div_le_one (by positivity)]; linarith [ht.2]
  rcases u with ⟨_ | a, u⟩
  · refine ⟨by simpa [lo, len] using hx, by simp⟩
  · have h0 : (0 : ℝ) < 2 * m := by linarith [one_le hd a]
    rcases u with _ | b
    · simp only [lo, len, ← add_div, mem_Icc] at hx
      rw [div_le_iff₀ h0, le_div_iff₀ h0] at hx
      have ht : x * (2 * m) - 2 * d a ∈ Icc (0 : ℝ) 1 := ⟨by linarith [hx.1], by linarith [hx.2]⟩
      have e : x = (2 * d a + (x * (2 * m) - 2 * d a)) / (2 * m) := by rw [eq_div_iff h0.ne']; ring
      refine ⟨by rw [e]; exact unit a _ ht, fun a' ha' => ?_⟩
      obtain rfl : a = a' := by simpa using ha'
      exact ⟨_, ht, e, by simp⟩
    · simp only [lo, len, ← add_div, add_assoc, mem_Icc] at hx
      rw [div_le_iff₀ h0, le_div_iff₀ h0] at hx
      set t := x * (2 * m) - 2 * d a with htd
      have h1 : 2 * d b / (2 * m) ≤ t := by linarith [hx.1]
      have h2 : t ≤ (2 * d b + 1) / (2 * m) := by linarith [hx.2]
      rw [div_le_iff₀ h0] at h1
      rw [le_div_iff₀ h0] at h2
      have ht' : t * (2 * m) - 2 * d b ∈ Icc (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
      have e' : t = (2 * d b + (t * (2 * m) - 2 * d b)) / (2 * m) := by rw [eq_div_iff h0.ne']; ring
      have ht : t ∈ Icc (0 : ℝ) 1 := by rw [e']; exact unit b _ ht'
      have e : x = (2 * d a + t) / (2 * m) := by rw [eq_div_iff h0.ne', htd]; ring
      refine ⟨by rw [e]; exact unit a _ ht, fun a' ha' => ?_⟩
      obtain rfl : a = a' := by simpa using ha'
      refine ⟨t, ht, e, fun b' hb' => ?_⟩
      obtain rfl : b = b' := by simpa using hb'
      exact ⟨_, ht', e'⟩

/-- Clashing digits give disjoint intervals. -/
theorem not_clash (hinj : Function.Injective d) {u v : Option A × Option A} {x : ℝ}
    (hu : u.1 = none → u.2 = none) (hv : v.1 = none → v.2 = none)
    (hx : x ∈ Icc (lo d m u) (lo d m u + len m u)) (hx' : x ∈ Icc (lo d m v) (lo d m v + len m v)) :
    ¬ Clash u.1 v.1 ∧ ¬ Clash u.2 v.2 := by
  have h1 := (mem_interval hd hx).2
  have h2 := (mem_interval hd hx').2
  constructor
  · rintro ⟨a, b, ha, hb, hab⟩
    obtain ⟨t, ht, e, -⟩ := h1 a ha
    obtain ⟨t', ht', e', -⟩ := h2 b hb
    exact hab (hinj (digit_sep (one_le hd a) ht ht' (e.symm.trans e')).1)
  · rintro ⟨a, b, ha, hb, hab⟩
    obtain ⟨a₁, ha₁⟩ := Option.ne_none_iff_exists'.1 fun h => by simp [hu h] at ha
    obtain ⟨b₁, hb₁⟩ := Option.ne_none_iff_exists'.1 fun h => by simp [hv h] at hb
    obtain ⟨t, ht, e, h3⟩ := h1 a₁ ha₁
    obtain ⟨t', ht', e', h4⟩ := h2 b₁ hb₁
    obtain ⟨s, hs, e₁⟩ := h3 a ha
    obtain ⟨s', hs', e₁'⟩ := h4 b hb
    have := (digit_sep (one_le hd a) ht ht' (e.symm.trans e')).2
    exact hab (hinj (digit_sep (one_le hd a) hs hs' (e₁.symm.trans (this.trans e₁'))).1)

end digits

/-! ### The rectangles of the rules -/

section rules

variable {C A : Type*} (κ : C → ℕ) (d : A → ℕ) (m : ℕ)

/-- The rectangle of the configurations with a given control symbol and given digits next to the head:
`v.1` to the left, `v.2` to the right. -/
def box (c : C) (v : (Option A × Option A) × (Option A × Option A)) : Box :=
  ⟨3 * κ c + lo d m v.2, lo d m v.1, len m v.2, len m v.1⟩

/-- The point of a configuration. -/
def pt (x : C × (ℤ → A)) : ℝ × ℝ :=
  (3 * κ x.1 + code d m fun i => x.2 i, code d m fun i => x.2 (-1 - i))

/-- The rectangle where a rule applies. -/
def src (c : C) (l s : A) : Box := box κ d m c ((some l, none), (some s, none))

/-- The image of the rectangle where a rule applies. -/
def tgt (l : A) (y : C × A × Move) : Box := box κ d m y.1 (after l y)

variable {κ d m} (hκ : Function.Injective κ) (hdi : Function.Injective d) (hd : ∀ a, d a < m)

include hκ hdi hd in
/-- Two rectangles that meet have the same control symbol and no clashing digits. -/
theorem box_meet {c c' : C} {v v' : (Option A × Option A) × (Option A × Option A)}
    (h1 : v.1.1 = none → v.1.2 = none) (h2 : v.2.1 = none → v.2.2 = none)
    (h1' : v'.1.1 = none → v'.1.2 = none) (h2' : v'.2.1 = none → v'.2.2 = none) {p : ℝ × ℝ}
    (hp : p ∈ (box κ d m c v).set) (hp' : p ∈ (box κ d m c' v').set) :
    c = c' ∧ ¬ Clash v.1.1 v'.1.1 ∧ ¬ Clash v.1.2 v'.1.2 ∧ ¬ Clash v.2.1 v'.2.1 ∧
      ¬ Clash v.2.2 v'.2.2 := by
  simp only [box, Box.set, mem_prod] at hp hp'
  have hx : p.1 - 3 * κ c ∈ Icc (lo d m v.2) (lo d m v.2 + len m v.2) :=
    ⟨by linarith [hp.1.1], by linarith [hp.1.2]⟩
  have hx' : p.1 - 3 * κ c' ∈ Icc (lo d m v'.2) (lo d m v'.2 + len m v'.2) :=
    ⟨by linarith [hp'.1.1], by linarith [hp'.1.2]⟩
  have hc : c = c' := by
    have k1 := (mem_interval hd hx).1
    have k2 := (mem_interval hd hx').1
    apply hκ
    rcases lt_trichotomy (κ c) (κ c') with h | h | h
    · have : (κ c : ℝ) + 1 ≤ κ c' := by exact_mod_cast h
      linarith [k1.1, k1.2, k2.1, k2.2]
    · exact h
    · have : (κ c' : ℝ) + 1 ≤ κ c := by exact_mod_cast h
      linarith [k1.1, k1.2, k2.1, k2.2]
  subst hc
  exact ⟨rfl, (not_clash hd hdi h1 h1' hp.2 hp'.2).1, (not_clash hd hdi h1 h1' hp.2 hp'.2).2,
    (not_clash hd hdi h2 h2' hx hx').1, (not_clash hd hdi h2 h2' hx hx').2⟩

theorem box_pos (hm : (1 : ℝ) ≤ m) (c : C) (v : (Option A × Option A) × (Option A × Option A)) :
    0 < (box κ d m c v).w ∧ 0 < (box κ d m c v).h := ⟨len_pos hm _, len_pos hm _⟩

theorem after_none (l : A) (y : C × A × Move) :
    ((after l y).1.1 = none → (after l y).1.2 = none) ∧
      ((after l y).2.1 = none → (after l y).2.2 = none) := by
  rcases y with ⟨c, a, _ | _ | _⟩ <;> simp [after]

theorem area_eq (c : C) (l s : A) (y : C × A × Move) :
    (src κ d m c l s).w * (src κ d m c l s).h = (tgt κ d m l y).w * (tgt κ d m l y).h := by
  rcases y with ⟨c, a, _ | _ | _⟩ <;> simp only [src, tgt, box, after, len] <;> ring

include hd in
theorem pt_src (c : C) (T : ℤ → A) : pt κ d m (c, T) = (src κ d m c (T (-1)) (T 0)).pt
    (code d m fun i => T (i + 1)) (code d m fun i => T (-2 - i)) := by
  have e1 := code_succ hd fun i : ℕ => T i
  have e2 := code_succ hd fun i : ℕ => T (-1 - i)
  simp only [Nat.cast_add, Nat.cast_one, Nat.cast_zero, sub_zero] at e1 e2
  rw [show (fun i : ℕ => T (-1 - ((i : ℤ) + 1))) = fun i : ℕ => T (-2 - i) by funext i; congr 1; ring] at e2
  simp only [pt, src, box, Box.pt, lo, len, e1, e2]
  ext <;> simp only <;> ring

include hd in
/-- One step of the machine is the affine map between the two rectangles of the rule. -/
theorem pt_tgt {r : C → A → A → Option (C × A × Move)} {c : C} {T : ℤ → A} {y : C × A × Move}
    (h : r c (T (-1)) (T 0) = some y) : ∃ x', stepOf r (c, T) = some x' ∧
      pt κ d m x' = (tgt κ d m (T (-1)) y).pt (code d m fun i => T (i + 1))
        (code d m fun i => T (-2 - i)) := by
  have hm := (one_le hd (T 0))
  have hm0 : (2 * m : ℝ) ≠ 0 := by positivity
  refine ⟨_, by simp only [stepOf, h, Option.map_some]; rfl, ?_⟩
  have n1 : ∀ i : ℕ, ((i : ℤ) + 1 = 0) ↔ False := fun i => iff_false_intro (by omega)
  have n2 : ∀ i : ℕ, ((-2 : ℤ) - i = 0) ↔ False := fun i => iff_false_intro (by omega)
  rcases y with ⟨c', a, _ | _ | _⟩
  · have e1 := code_succ hd fun i : ℕ => Function.update T 0 a i
    have e2 := code_succ hd fun i : ℕ => Function.update T 0 a (-1 - i)
    have e3 : ∀ i : ℕ, (-1 : ℤ) - (i + 1) = -2 - i := fun i => by ring
    simp only [Nat.cast_add, Nat.cast_one, Nat.cast_zero, sub_zero, e3, Function.update_apply, n1, n2,
      if_true, if_false, show ((-1 : ℤ) = 0) = False by simp] at e1 e2
    simp only [pt, tgt, box, Box.pt, lo, len, after, Move.shift, Function.update_apply, e1, e2]
    ext <;> simp only <;> ring
  · have e1 := code_succ hd fun i : ℕ => Function.update T 0 a ((i : ℤ) - 1)
    have e2 := code_succ hd fun i : ℕ => Function.update T 0 a ((i : ℤ) + 1 - 1)
    have e3 : ∀ i : ℕ, (-1 : ℤ) - i - 1 = -2 - i := fun i => by ring
    simp only [Nat.cast_add, Nat.cast_one, Nat.cast_zero, zero_sub, zero_add, sub_self,
      add_sub_cancel_right, Function.update_apply, n1, if_true, if_false,
      show ((-1 : ℤ) = 0) = False by simp] at e1 e2
    simp only [pt, tgt, box, Box.pt, lo, len, after, Move.shift, Function.update_apply, e3, n2,
      if_false, e1, e2]
    ext <;> simp only <;> ring
  · have e1 := code_succ hd fun i : ℕ => Function.update T 0 a (-1 - (i : ℤ) + 1)
    have e2 := code_succ hd fun i : ℕ => Function.update T 0 a (-1 - ((i : ℤ) + 1) + 1)
    have e3 : ∀ i : ℕ, (-1 : ℤ) - (i + 1 + 1) + 1 = -2 - i := fun i => by ring
    have e4 : (-1 : ℤ) - (0 + 1) + 1 = -1 := by norm_num
    have e5 : (-1 : ℤ) - 0 + 1 = 0 := by norm_num
    simp only [Nat.cast_add, Nat.cast_one, Nat.cast_zero, e3, e4, e5, Function.update_apply, n2,
      if_true, if_false, show ((-1 : ℤ) = 0) = False by simp] at e1 e2
    simp only [pt, tgt, box, Box.pt, lo, len, after, Move.shift, Function.update_apply, n1,
      if_false, e1, e2]
    ext <;> simp only <;> ring

include hκ hdi hd in
/-- **One step of a separated machine is a composition of finitely many Hamiltonian flows.** There is a
radius that bounds all configurations and all paths, and an open set that contains the point of a
configuration exactly when no rule applies to it. -/
theorem exists_flows [Finite C] [Finite A] {r : C → A → A → Option (C × A × Move)} (hr : Separated r) :
    ∃ (M : ℝ) (L : List (ℝ × ℝ → ℝ)) (O : Set (ℝ × ℝ)), (∀ h ∈ L, Good h) ∧ IsOpen O ∧
      (∀ x, ‖pt κ d m x‖ ≤ M) ∧ (∀ x, pt κ d m x ∈ O ↔ stepOf r x = none) ∧
      ∀ x x', stepOf r x = some x' → Path M L (pt κ d m x) (pt κ d m x') := by
  rcases isEmpty_or_nonempty A with hA | ⟨⟨a₀⟩⟩
  · exact ⟨0, [], ∅, by simp, isOpen_empty, fun x => hA.elim (x.2 0), fun x => hA.elim (x.2 0),
      fun x => hA.elim (x.2 0)⟩
  have hm := one_le hd a₀
  let ι := {k : (C × A × A) × (C × A × Move) // r k.1.1 k.1.2.1 k.1.2.2 = some k.2}
  haveI : Finite Move := inferInstance
  haveI : Finite ι := inferInstance
  have hs : ∀ (c : C) (l s : A) (c' : C) (l' s' : A) (p : ℝ × ℝ), p ∈ (src κ d m c l s).set →
      p ∈ (src κ d m c' l' s').set → (c, l, s) = (c', l', s') := by
    intro c l s c' l' s' p hp hp'
    obtain ⟨rfl, h1, -, h2, -⟩ := box_meet hκ hdi hd (by simp) (by simp) (by simp) (by simp) hp hp'
    simp only [clash_some, not_not] at h1 h2
    rw [h1, h2]
  obtain ⟨M, L, hL, H⟩ := connected_of_area_eq (ι := ι) (b := fun k => src κ d m k.1.1.1 k.1.1.2.1 k.1.1.2.2)
    (b' := fun k => tgt κ d m k.1.1.2.1 k.1.2) (fun k => box_pos hm _ _)
    (fun k => box_pos hm _ _)
    (fun k k' hk => Set.disjoint_left.2 fun p hp hp' => hk (by
      have h := hs _ _ _ _ _ _ p hp hp'
      have h1 : k.1.1 = k'.1.1 := h
      refine Subtype.ext (Prod.ext h1 ?_)
      have := k.2
      rw [h1, k'.2] at this
      exact (Option.some.inj this).symm))
    (fun k k' hk => Set.disjoint_left.2 fun p hp hp' => by
      have hne : k.1.1 ≠ k'.1.1 := fun h1 => hk (Subtype.ext (Prod.ext h1 (by
        have := k.2
        rw [h1, k'.2] at this
        exact (Option.some.inj this).symm)))
      obtain ⟨h0, h1, h2, h3, h4⟩ := box_meet hκ hdi hd (after_none _ _).1 (after_none _ _).2
        (after_none _ _).1 (after_none _ _).2 hp hp'
      rcases hr k.2 k'.2 hne with h | h | h | h | h
      · exact h h0
      · exact h1 h
      · exact h2 h
      · exact h3 h
      · exact h4 h)
    (fun k => area_eq _ _ _ _)
  obtain ⟨R, hR⟩ := (Set.finite_range fun c => (κ c : ℝ)).bddAbove
  have mem : ∀ c T, pt κ d m (c, T) ∈ (src κ d m c (T (-1)) (T 0)).set := fun c T => by
    rw [pt_src hd]
    exact Box.pt_mem (box_pos hm _ _).1.le (box_pos hm _ _).2.le (code_mem hd _) (code_mem hd _)
  refine ⟨max M (3 * R + 1), L, (⋃ k : ι, (src κ d m k.1.1.1 k.1.1.2.1 k.1.1.2.2).set)ᶜ, hL,
    (isClosed_iUnion_of_finite fun k => isClosed_Icc.prod isClosed_Icc).isOpen_compl, fun x => ?_,
    fun x => ?_, fun x x' h => ?_⟩
  · refine le_trans ?_ (le_max_right _ _)
    have h1 := code_mem hd fun i : ℕ => x.2 i
    have h2 := code_mem hd fun i : ℕ => x.2 (-1 - i)
    have h3 : (κ x.1 : ℝ) ≤ R := hR ⟨x.1, rfl⟩
    have h4 : (0 : ℝ) ≤ κ x.1 := Nat.cast_nonneg _
    rw [Prod.norm_def, max_le_iff, Real.norm_eq_abs, Real.norm_eq_abs, abs_le, abs_le]
    simp only [pt]
    exact ⟨⟨by linarith [h1.1], by linarith [h1.2]⟩, by linarith [h2.1], by linarith [h2.2]⟩
  · obtain ⟨c, T⟩ := x
    rw [mem_compl_iff, mem_iUnion]
    constructor
    · intro h
      by_contra hn
      obtain ⟨y, hy⟩ := Option.ne_none_iff_exists'.1 (show r c (T (-1)) (T 0) ≠ none from fun h0 =>
        hn (by simp [stepOf, h0]))
      exact h ⟨⟨((c, T (-1), T 0), y), hy⟩, mem c T⟩
    · rintro h ⟨⟨⟨⟨c', l', s'⟩, y⟩, hk⟩, hp⟩
      have := hs _ _ _ _ _ _ _ (mem c T) hp
      simp only [Prod.mk.injEq] at this
      obtain ⟨rfl, rfl, rfl⟩ := this
      simp only at hk
      simp [stepOf, hk] at h
  · obtain ⟨c, T⟩ := x
    obtain ⟨y, hy⟩ := Option.ne_none_iff_exists'.1 (show r c (T (-1)) (T 0) ≠ none from fun h0 => by
      simp [stepOf, h0] at h)
    obtain ⟨x'', h1, h2⟩ := pt_tgt (κ := κ) hd hy
    rw [h] at h1
    obtain rfl := Option.some.inj h1
    rw [h2, pt_src hd]
    exact (H ⟨((c, T (-1), T 0), y), hy⟩ _ (code_mem hd _) _ (code_mem hd _)).mono (le_max_left _ _)

end rules

end MathlibExt.TapeBlocks
