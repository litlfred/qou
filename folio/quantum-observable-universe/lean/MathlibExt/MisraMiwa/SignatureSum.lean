import MathlibExt.MisraMiwa.Signature
import Mathlib.Data.Nat.Factorial.Basic

/-!
# The signature rule and sums over the removable places

A word is a function `u : ℤ → Option Bool` with `none` outside a finite set `W`. The letter
`some false` is an addable node and has the value `1`; the letter `some true` is a removable node
and has the value `-1`. The operator `del W` on functions of words is the sum over all ways to turn
one `some true` into `some false`.

`exists_lead`: every word `u` is the leading term of a combination on which `del W ^ (a + 1)` is `0`
and `del W ^ a` is `a !` times a combination with leading term `u₀`. Here `a` is the number of the
removable letters that the signature rule does not cancel, and `u₀` arises from `u` by turning them
into addable letters, one good letter after the other. The combination is the product, over the
cancelling pairs, of the pair minus the interchanged pair.
-/

set_option autoImplicit false

namespace MisraMiwa

open Finset Function

/-- The value of a letter. -/
def val : Option Bool → ℤ
  | none => 0
  | some false => 1
  | some true => -1

theorem val_eq_one {a : Option Bool} : val a = 1 ↔ a = some false := by
  rcases a with _ | _ | _ <;> simp [val]

theorem val_eq_neg_one {a : Option Bool} : val a = -1 ↔ a = some true := by
  rcases a with _ | _ | _ <;> simp [val]

/-- Words. -/
abbrev Wd := ℤ → Option Bool

/-- The sum over all ways to turn a removable letter into an addable one. -/
def del (W : Finset ℤ) (g : Wd → ℤ) (u : Wd) : ℤ :=
  ∑ x ∈ W, if u x = some true then g (update u x (some false)) else 0

/-- Two words have their letters at the same places. -/
def Same (v u : Wd) : Prop := ∀ x, v x = none ↔ u x = none

/-- `v` is smaller than `u`: at the last place where they differ, `u` is removable. -/
def Lower (v u : Wd) : Prop :=
  Same v u ∧ ∃ y, v y = some false ∧ u y = some true ∧ ∀ x, y < x → v x = u x

/-- The value of a function at `u` plus a combination of further values. -/
def lead (L : List (ℤ × Wd)) (u : Wd) (s : Wd → ℤ) : ℤ := s u + (L.map fun p => p.1 * s p.2).sum

/-- `v` arises from `u` by turning the good addable letter into a removable one. -/
def Good1 (u v : Wd) : Prop := ∃ p, IsLow (val ∘ u) p ∧ v = update u p (some true)

/-- `v` arises from `u` by `a` steps `Good1`. -/
inductive GoodN : ℕ → Wd → Wd → Prop
  | zero (u : Wd) : GoodN 0 u u
  | succ {a : ℕ} {u v v' : Wd} : GoodN a u v → Good1 v v' → GoodN (a + 1) u v'

theorem Same.update {v u : Wd} (h : Same v u) {x : ℤ} (hx : u x ≠ none) (b : Bool) :
    Same (update v x (some b)) u := fun y => by
  by_cases hy : y = x
  · subst hy; simp [hx]
  · rw [update_of_ne hy]; exact h y

theorem Good1.same {u v : Wd} (h : Good1 u v) : Same v u := by
  obtain ⟨p, hp, rfl⟩ := h
  exact Same.update (fun _ => Iff.rfl) (by rw [val_eq_one.1 hp.val]; simp) true

theorem GoodN.same {a : ℕ} {u v : Wd} (h : GoodN a u v) : Same v u := by
  induction h with
  | zero => exact fun _ => Iff.rfl
  | succ _ h1 ih => exact fun x => (h1.same x).trans (ih x)

/-! ### Words without a cancelling pair -/

/-- `u` with all letters addable. -/
def allAdd (u : Wd) : Wd := fun x => (u x).map fun _ => false

theorem allAdd_update {u : Wd} {x : ℤ} (h : u x ≠ none) (b : Bool) :
    allAdd (update u x (some b)) = allAdd u := funext fun y => by
  unfold allAdd
  by_cases hy : y = x
  · subst hy
    rw [update_self]
    rcases h1 : u y with _ | _
    · exact absurd h1 h
    · rfl
  · rw [update_of_ne hy]

theorem allAdd_eq {u : Wd} (h : ∀ x, u x ≠ some true) : allAdd u = u := funext fun x => by
  unfold allAdd
  rcases h1 : u x with _ | _ | _
  · rfl
  · rfl
  · exact absurd h1 (h x)

/-- The places of the removable letters. -/
def rem (W : Finset ℤ) (u : Wd) : Finset ℤ := W.filter fun x => u x = some true

theorem rem_update {W : Finset ℤ} {u : Wd} {x : ℤ} :
    rem W (update u x (some false)) = (rem W u).erase x := by
  ext y
  by_cases hy : y = x
  · subst hy; simp [rem]
  · simp [rem, hy]

theorem del_iterate_card {W : Finset ℤ} (s : Wd → ℤ) : ∀ (a : ℕ) (u : Wd), (rem W u).card = a →
    (∀ x ∉ W, u x = none) →
    (del W)^[a] s u = a.factorial * s (allAdd u) ∧ (del W)^[a + 1] s u = 0
  | 0, u, h, hu => by
    have h1 : ∀ x ∈ W, u x ≠ some true := fun x hx h2 => by
      have : x ∈ rem W u := mem_filter.2 ⟨hx, h2⟩
      rw [card_eq_zero.1 h] at this
      exact absurd this (notMem_empty x)
    refine ⟨?_, ?_⟩
    · rw [allAdd_eq fun x h2 => ?_]
      · simp
      · by_cases hx : x ∈ W
        · exact h1 x hx h2
        · rw [hu x hx] at h2; cases h2
    · exact sum_eq_zero fun x hx => if_neg (h1 x hx)
  | a + 1, u, h, hu => by
    have h1 : ∀ x ∈ rem W u, (del W)^[a] s (update u x (some false)) = a.factorial * s (allAdd u) ∧
        (del W)^[a + 1] s (update u x (some false)) = 0 := fun x hx => by
      have hx' := mem_filter.1 hx
      have h2 := del_iterate_card s a (update u x (some false))
        (by rw [rem_update, card_erase_of_mem hx, h]; rfl) fun y hy => by
          rw [update_of_ne (fun e => hy (by rw [e]; exact hx'.1))]; exact hu y hy
      rwa [allAdd_update (by rw [hx'.2]; simp)] at h2
    have h3 : ∀ g : Wd → ℤ, del W g u = ∑ x ∈ rem W u, g (update u x (some false)) := fun g => by
      rw [del, rem, sum_filter]
    refine ⟨?_, ?_⟩
    · rw [iterate_succ_apply', h3, sum_congr rfl fun x hx => (h1 x hx).1, sum_const, h,
        Nat.factorial_succ]
      push_cast; ring
    · rw [iterate_succ_apply', h3, sum_congr rfl fun x hx => (h1 x hx).2, sum_const_zero]

/-- Without a cancelling pair the removable letters are good, one after the other. -/
theorem goodN_allAdd {W : Finset ℤ} : ∀ (a : ℕ) (u : Wd), (rem W u).card = a →
    (∀ x ∉ W, u x = none) → (∀ x y, x < y → u x = some false → u y ≠ some true) →
    GoodN a (allAdd u) u
  | 0, u, h, hu, _ => by
    rw [allAdd_eq fun x h2 => ?_]
    · exact .zero u
    · have hx : x ∈ W := by by_contra hx; rw [hu x hx] at h2; cases h2
      have : x ∈ rem W u := mem_filter.2 ⟨hx, h2⟩
      rw [card_eq_zero.1 h] at this
      exact absurd this (notMem_empty x)
  | a + 1, u, h, hu, hs => by
    obtain ⟨x, hx, hmax⟩ := (rem W u).exists_max_image id (card_pos.1 (by omega))
    have hx' := mem_filter.1 hx
    have hmax' : ∀ y, x < y → u y ≠ some true := fun y hy h2 => by
      have hyW : y ∈ W := by by_contra hy; rw [hu y hy] at h2; cases h2
      exact absurd (hmax y (mem_filter.2 ⟨hyW, h2⟩)) (not_le.2 hy)
    have h2 := goodN_allAdd a (update u x (some false))
      (by rw [rem_update, card_erase_of_mem hx, h]; rfl)
      (fun y hy => by rw [update_of_ne (fun e => hy (by rw [e]; exact hx'.1))]; exact hu y hy)
      (fun y z hyz h3 h4 => by
        have hz : z ≠ x := fun e => by subst e; simp at h4
        rw [update_of_ne hz] at h4
        by_cases hy : y = x
        · subst hy; exact hmax' z hyz h4
        · rw [update_of_ne hy] at h3; exact hs y z hyz h3 h4)
    rw [allAdd_update (by rw [hx'.2]; simp)] at h2
    refine .succ h2 ⟨x, ⟨by simp [val], fun b hb => ?_, fun b hb => ?_⟩, ?_⟩
    · refine sum_nonpos fun y hy => ?_
      have hy := mem_Ico.1 hy
      show val (update u x (some false) y) ≤ 0
      rw [update_of_ne (by omega)]
      rcases h5 : u y with _ | _ | _
      · exact le_rfl
      · exact absurd hx'.2 (hs y x hy.2 h5)
      · simp [val]
    · rw [← part_add _ (show x ≤ x + 1 by omega) (by omega), part_one]
      have h6 : 0 ≤ part (val ∘ update u x (some false)) (x + 1) b := by
        refine sum_nonneg fun y hy => ?_
        have hy := mem_Ico.1 hy
        show 0 ≤ val (update u x (some false) y)
        rw [update_of_ne (by omega)]
        rcases h5 : u y with _ | _ | _
        · exact le_rfl
        · simp [val]
        · exact absurd h5 (hmax' y (by omega))
      have h7 : (val ∘ update u x (some false)) x = 1 := by simp [val]
      omega
    · rw [update_idem, ← hx'.2, update_eq_self]

/-! ### Inserting a cancelling pair -/

/-- `v` with an addable letter at `p` and a removable one at `p'`. -/
def ins (p p' : ℤ) (v : Wd) : Wd := update (update v p (some false)) p' (some true)

/-- `v` with a removable letter at `p` and an addable one at `p'`. -/
def swp (p p' : ℤ) (v : Wd) : Wd := update (update v p (some true)) p' (some false)

variable {p p' : ℤ}

theorem ins_apply (v : Wd) (x : ℤ) :
    ins p p' v x = if x = p' then some true else if x = p then some false else v x := by
  simp only [ins, update_apply]

theorem swp_apply (v : Wd) (x : ℤ) :
    swp p p' v x = if x = p' then some false else if x = p then some true else v x := by
  simp only [swp, update_apply]

theorem ins_update (v : Wd) {x : ℤ} (h : x ≠ p) (h' : x ≠ p') (b : Option Bool) :
    ins p p' (update v x b) = update (ins p p' v) x b := funext fun y => by
  simp only [ins_apply, update_apply]; split_ifs <;> simp_all

theorem swp_update (v : Wd) {x : ℤ} (h : x ≠ p) (h' : x ≠ p') (b : Option Bool) :
    swp p p' (update v x b) = update (swp p p' v) x b := funext fun y => by
  simp only [swp_apply, update_apply]; split_ifs <;> simp_all

/-- The pair minus the interchanged pair commutes with `del`. -/
theorem del_ins_sub {W : Finset ℤ} (hp : p ∈ W) (hp' : p' ∈ W) (hne : p ≠ p') (s : Wd → ℤ) {v : Wd}
    (h : v p = none) (h' : v p' = none) :
    del W s (ins p p' v) - del W s (swp p p' v)
      = del W (fun u => s (ins p p' u) - s (swp p p' u)) v := by
  have hp1 : p ∈ W.erase p' := mem_erase.2 ⟨hne, hp⟩
  have key : ∀ g : ℤ → ℤ, ∑ x ∈ W, g x = g p' + (g p + ∑ x ∈ (W.erase p').erase p, g x) :=
    fun g => by rw [add_sum_erase _ _ hp1, add_sum_erase _ _ hp']
  have e : update (ins p p' v) p' (some false) = update (swp p p' v) p (some false) :=
    funext fun y => by
      simp only [ins_apply, swp_apply, update_apply]; split_ifs <;> simp_all
  rw [del, del, del, key, key, key]
  have a1 : ins p p' v p' = some true := by simp [ins_apply]
  have a2 : ins p p' v p = some false := by simp [ins_apply, hne]
  have a3 : swp p p' v p' = some false := by simp [swp_apply]
  have a4 : swp p p' v p = some true := by simp [swp_apply, hne]
  rw [a1, a2, a3, a4, h, h', if_pos rfl, if_pos rfl, if_neg (by simp), if_neg (by simp),
    if_neg (by simp), if_neg (by simp), e]
  have : ∀ x ∈ (W.erase p').erase p, (if v x = some true then
      s (ins p p' (update v x (some false))) - s (swp p p' (update v x (some false))) else 0)
      = (if ins p p' v x = some true then s (update (ins p p' v) x (some false)) else 0)
        - (if swp p p' v x = some true then s (update (swp p p' v) x (some false)) else 0) := by
    intro x hx
    have h1 := (mem_erase.1 hx).1
    have h2 := (mem_erase.1 (mem_erase.1 hx).2).1
    rw [ins_update v h1 h2, swp_update v h1 h2, ins_apply, swp_apply, if_neg h2, if_neg h1,
      if_neg h2, if_neg h1]
    split_ifs <;> simp
  rw [sum_congr rfl this, sum_sub_distrib]
  ring

theorem del_iterate_ins_sub {W : Finset ℤ} (hp : p ∈ W) (hp' : p' ∈ W) (hne : p ≠ p') (s : Wd → ℤ)
    (r : ℕ) : ∀ {v : Wd}, v p = none → v p' = none →
    (del W)^[r] s (ins p p' v) - (del W)^[r] s (swp p p' v)
      = (del W)^[r] (fun u => s (ins p p' u) - s (swp p p' u)) v := by
  induction r with
  | zero => intro v _ _; rfl
  | succ r ih =>
    intro v h h'
    simp only [iterate_succ_apply']
    rw [del_ins_sub hp hp' hne _ h h']
    refine sum_congr rfl fun x _ => ?_
    split_ifs with hx
    · refine ih ?_ ?_
      · rw [update_of_ne (fun e => by rw [← e, h] at hx; cases hx)]; exact h
      · rw [update_of_ne (fun e => by rw [← e, h'] at hx; cases hx)]; exact h'
    · rfl

theorem part_ins (v : Wd) (h : v p = none) (h' : v p' = none) (hne : p ≠ p') (a b : ℤ) :
    part (val ∘ ins p p' v) a b = part (val ∘ v) a b + (if a ≤ p ∧ p < b then 1 else 0)
      - if a ≤ p' ∧ p' < b then 1 else 0 := by
  have h1 : ∀ x, (val ∘ ins p p' v) x
      = (val ∘ v) x + (if x = p then 1 else 0) - if x = p' then 1 else 0 := fun x => by
    simp only [comp_apply, ins_apply]
    by_cases h1 : x = p'
    · subst h1; rw [if_pos rfl, if_pos rfl, if_neg (Ne.symm hne), h']; simp [val]
    · by_cases h2 : x = p
      · subst h2; rw [if_neg h1, if_neg h1, if_pos rfl, if_pos rfl, h]; simp [val]
      · simp [h1, h2]
  rw [part, sum_congr rfl fun x _ => h1 x, sum_sub_distrib, sum_add_distrib, sum_ite_eq',
    sum_ite_eq']
  simp only [mem_Ico]
  rfl

section Pair

variable (hlt : p < p') {v : Wd} (h : v p = none) (h' : v p' = none)
  (hb : ∀ x, p < x → x < p' → v x = none)

include hlt h h' hb

theorem isLow_ins {j : ℤ} (hj : IsLow (val ∘ v) j) : IsLow (val ∘ ins p p' v) j := by
  have hj0 : v j = some false := val_eq_one.1 hj.val
  have h1 : j < p ∨ p' < j := by
    by_contra hc
    rcases lt_trichotomy j p with h2 | rfl | h2
    · omega
    · rw [h] at hj0; cases hj0
    · rcases lt_trichotomy j p' with h3 | rfl | h3
      · rw [hb j h2 h3] at hj0; cases hj0
      · rw [h'] at hj0; cases hj0
      · omega
  refine ⟨?_, fun a ha => ?_, fun b hb' => ?_⟩
  · rw [comp_apply, ins_apply, if_neg (by omega), if_neg (by omega)]; exact hj.val
  · have := hj.left a ha
    rw [part_ins v h h' hlt.ne]
    split_ifs <;> omega
  · have := hj.right b hb'
    rw [part_ins v h h' hlt.ne]
    split_ifs <;> omega

theorem isHigh_of_ins {j : ℤ} (hj : IsHigh (val ∘ ins p p' v) j) : IsHigh (val ∘ v) j := by
  have h1 : j < p ∨ p' < j := by
    by_contra hc
    have h0 : ins p p' v j = some true := val_eq_neg_one.1 hj.val
    rw [ins_apply] at h0
    split_ifs at h0 with h2 h3
    · clear h0; subst h2
      have h4 := hj.left p hlt.le
      rw [part_ins v h h' hlt.ne, if_pos ⟨le_rfl, by omega⟩, if_pos ⟨hlt.le, by omega⟩,
        part_eq_zero fun x hx hx' => ?_] at h4
      · omega
      · rcases eq_or_lt_of_le hx with rfl | hx
        · simp [h, val]
        · rcases eq_or_lt_of_le (Int.lt_add_one_iff.1 hx') with rfl | hx'
          · simp [h', val]
          · simp [hb x hx hx', val]
    · cases h0
    · rw [hb j (by omega) (by omega)] at h0; cases h0
  have hz : ∀ a, p ≤ a → a ≤ p' + 1 → ∀ b, a ≤ b → b ≤ p' + 1 → part (val ∘ v) a b = 0 :=
    fun a ha _ b _ hb2 => part_eq_zero fun x hx hx' => by
      rcases eq_or_lt_of_le (ha.trans hx) with rfl | hx1
      · simp [h, val]
      · rcases eq_or_lt_of_le (Int.lt_add_one_iff.1 (hx'.trans_le hb2)) with rfl | hx2
        · simp [h', val]
        · simp [hb x hx1 hx2, val]
  refine ⟨?_, fun a ha => ?_, fun b hb' => ?_⟩
  · have := hj.val
    rwa [comp_apply, ins_apply, if_neg (by omega), if_neg (by omega)] at this
  · by_cases h2 : p < a ∧ a ≤ p' ∧ p < j
    · have h3 := hj.left p (by omega)
      rw [part_ins v h h' hlt.ne, if_pos ⟨le_rfl, by omega⟩, if_pos ⟨hlt.le, by omega⟩,
        ← part_add _ (show p ≤ a by omega) (by omega),
        hz p le_rfl (by omega) a (by omega) (by omega)] at h3
      omega
    · have h3 := hj.left a ha
      rw [part_ins v h h' hlt.ne] at h3
      split_ifs at h3 <;> omega
  · by_cases h2 : p < b ∧ b ≤ p' ∧ j < p
    · have h3 := hj.right p (by omega)
      rw [part_ins v h h' hlt.ne, if_neg (by omega), if_neg (by omega)] at h3
      rw [← part_add _ (show j + 1 ≤ p by omega) (by omega),
        hz p le_rfl (by omega) b (by omega) (by omega)]
      omega
    · have h3 := hj.right b hb'
      rw [part_ins v h h' hlt.ne] at h3
      split_ifs at h3 <;> omega

end Pair

/-! ### The leading combination -/

theorem lead_congr {L : List (ℤ × Wd)} {u : Wd} {s s' : Wd → ℤ} (h : s u = s' u)
    (hL : ∀ a ∈ L, s a.2 = s' a.2) : lead L u s = lead L u s' := by
  rw [lead, lead, h, List.map_congr_left fun a ha => by rw [hL a ha]]

/-- The combination with the pair minus the interchanged pair inserted. -/
def insL (p p' : ℤ) (L : List (ℤ × Wd)) (u : Wd) : List (ℤ × Wd) :=
  (-1, swp p p' u) :: (L.map fun a => (a.1, ins p p' a.2)) ++ L.map fun a => (-a.1, swp p p' a.2)

theorem lead_insL (L : List (ℤ × Wd)) (u : Wd) (s : Wd → ℤ) :
    lead (insL p p' L u) (ins p p' u) s = lead L u fun v => s (ins p p' v) - s (swp p p' v) := by
  have h : ∀ L : List (ℤ × Wd), (L.map fun a => a.1 * (s (ins p p' a.2) - s (swp p p' a.2))).sum
      = (L.map fun a => a.1 * s (ins p p' a.2)).sum + (L.map fun a => -a.1 * s
          (swp p p' a.2)).sum :=
    fun L => by
      induction L with
      | nil => simp
      | cons a L ih => simp only [List.map_cons, List.sum_cons, ih]; ring
  simp only [lead, insL, List.map_append, List.map_cons, List.map_map, List.sum_append,
    List.sum_cons, h, comp_def]
  ring

theorem same_ins {v u : Wd} (h : Same v u) : Same (ins p p' v) (ins p p' u) := fun x => by
  simp only [ins_apply]; split_ifs
  · simp
  · simp
  · exact h x

theorem same_swp {v u : Wd} (h : Same v u) : Same (swp p p' v) (ins p p' u) := fun x => by
  simp only [ins_apply, swp_apply]; split_ifs
  · simp
  · simp
  · exact h x

theorem lower_insL (hlt : p < p') {L : List (ℤ × Wd)} {u : Wd} (h : u p = none) (h' : u p' = none)
    (hL : ∀ a ∈ L, Lower a.2 u) : ∀ a ∈ insL p p' L u, Lower a.2 (ins p p' u) := by
  intro a ha
  simp only [insL, List.cons_append, List.mem_cons, List.mem_append, List.mem_map] at ha
  rcases ha with rfl | ⟨b, hb, rfl⟩ | ⟨b, hb, rfl⟩
  · refine ⟨same_swp fun _ => Iff.rfl, p', by simp [swp_apply], by simp [ins_apply], fun x hx => ?_⟩
    simp only [ins_apply, swp_apply]
    rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega)]
  · obtain ⟨h1, y, h2, h3, h4⟩ := hL b hb
    have n1 : y ≠ p := fun e => by rw [e, h] at h3; cases h3
    have n2 : y ≠ p' := fun e => by rw [e, h'] at h3; cases h3
    refine ⟨same_ins h1, y, ?_, ?_, fun x hx => ?_⟩
    · simpa [ins_apply, n1, n2] using h2
    · simpa [ins_apply, n1, n2] using h3
    · simp only [ins_apply]; rw [h4 x hx]
  · obtain ⟨h1, y, h2, h3, h4⟩ := hL b hb
    have n1 : y ≠ p := fun e => by rw [e, h] at h3; cases h3
    have n2 : y ≠ p' := fun e => by rw [e, h'] at h3; cases h3
    rcases lt_or_gt_of_ne n2 with n3 | n3
    · refine ⟨same_swp h1, p', by simp [swp_apply], by simp [ins_apply], fun x hx => ?_⟩
      simp only [ins_apply, swp_apply]
      rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega),
        h4 x (by omega)]
    · refine ⟨same_swp h1, y, ?_, ?_, fun x hx => ?_⟩
      · simpa [swp_apply, n1, n2] using h2
      · simpa [ins_apply, n1, n2] using h3
      · simp only [ins_apply, swp_apply]
        rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), h4 x hx]

theorem goodN_ins (hlt : p < p') {a : ℕ} {u v : Wd} (h : GoodN a u v)
    (hu : ∀ x, p ≤ x → x ≤ p' → u x = none) : GoodN a (ins p p' u) (ins p p' v) := by
  induction h with
  | zero => exact .zero _
  | succ h1 h2 ih =>
    refine .succ (ih hu) ?_
    obtain ⟨j, h3, rfl⟩ := h2
    have hv : ∀ x, p ≤ x → x ≤ p' → _ = none := fun x hx hx' => (h1.same x).2 (hu x hx hx')
    have h4 := val_eq_one.1 h3.val
    refine ⟨j, isLow_ins hlt (hv p le_rfl hlt.le) (hv p' hlt.le le_rfl)
      (fun x hx hx' => hv x hx.le hx'.le) h3, ins_update _ ?_ ?_ _⟩
    · rintro rfl; rw [hv j le_rfl hlt.le] at h4; cases h4
    · rintro rfl; rw [hv j hlt.le le_rfl] at h4; cases h4

/-- A removable letter after an addable one gives a pair with nothing in between. -/
theorem exists_pair {u : Wd} (h : ∃ x y, x < y ∧ u x = some false ∧ u y = some true) :
    ∃ p p', p < p' ∧ u p = some false ∧ u p' = some true ∧ ∀ x, p < x → x < p' → u x = none := by
  have key : ∀ (d : ℕ) (x y : ℤ), (y - x).toNat = d → x < y → u x = some false → u y = some true →
      ∃ p p', p < p' ∧ u p = some false ∧ u p' = some true ∧ ∀ x, p < x → x < p' → u x = none := by
    intro d
    induction d using Nat.strong_induction_on with
    | _ d ih =>
      intro x y hd hxy hx hy
      by_cases hz : ∃ z, x < z ∧ z < y ∧ u z ≠ none
      · obtain ⟨z, h1, h2, h3⟩ := hz
        rcases h4 : u z with _ | _ | _
        · exact absurd h4 h3
        · exact ih _ (by omega) z y rfl h2 h4 hy
        · exact ih _ (by omega) x z rfl h1 hx h4
      · refine ⟨x, y, hxy, hx, hy, fun z h1 h2 => ?_⟩
        by_contra h3
        exact hz ⟨z, h1, h2, h3⟩
  obtain ⟨x, y, h1, h2, h3⟩ := h
  exact key _ x y rfl h1 h2 h3

/-- **Every word is the leading term of a combination that behaves like a word without cancelling
pairs.** -/
theorem exists_lead (W : Finset ℤ) (u : Wd) (hu : ∀ x ∉ W, u x = none) :
    ∃ (a : ℕ) (u₀ : Wd) (L L₀ : List (ℤ × Wd)), (∀ b ∈ L, Lower b.2 u) ∧ (∀ b ∈ L₀, Lower b.2 u₀) ∧
      (∀ s, lead L u ((del W)^[a] s) = a.factorial * lead L₀ u₀ s) ∧
      (∀ s, lead L u ((del W)^[a + 1] s) = 0) ∧ GoodN a u₀ u ∧ ¬ ∃ p, IsHigh (val ∘ u₀) p := by
  generalize hm : (W.filter fun x => u x ≠ none).card = m
  induction m using Nat.strong_induction_on generalizing u with
  | _ m ih =>
  by_cases hc : ∃ x y, x < y ∧ u x = some false ∧ u y = some true
  · obtain ⟨p, p', hlt, h1, h2, h3⟩ := exists_pair hc
    have hp : p ∈ W := by by_contra h; rw [hu p h] at h1; cases h1
    have hp' : p' ∈ W := by by_contra h; rw [hu p' h] at h2; cases h2
    let v : Wd := update (update u p none) p' none
    have hv : ∀ x, v x = if x = p' then none else if x = p then none else u x := fun x => by
      simp only [v, update_apply]
    have hvp : v p = none := by simp [hv]
    have hvp' : v p' = none := by simp [hv]
    have huv : ins p p' v = u := funext fun x => by
      rw [ins_apply, hv]; split_ifs with h4 h5
      · rw [h4, h2]
      · rw [h5, h1]
      · rfl
    have hb : ∀ x, p ≤ x → x ≤ p' → v x = none := fun x hx hx' => by
      rw [hv]; split_ifs with h4 h5
      · rfl
      · rfl
      · exact h3 x (by omega) (by omega)
    have hlt' : (W.filter fun x => v x ≠ none).card < m := by
      rw [← hm]
      refine card_lt_card ⟨fun x hx => ?_, fun h => ?_⟩
      · obtain ⟨h4, h5⟩ := mem_filter.1 hx
        refine mem_filter.2 ⟨h4, fun h6 => h5 ?_⟩
        rw [hv, h6]; split_ifs <;> rfl
      · exact (mem_filter.1 (h (mem_filter.2 ⟨hp, by rw [h1]; simp⟩))).2 hvp
    obtain ⟨a, v₀, L, L₀, g1, g2, g3, g4, g5, g6⟩ := ih _ hlt' v
      (fun x hx => by rw [hv, hu x hx]; split_ifs <;> rfl) rfl
    have hz : ∀ x, p ≤ x → x ≤ p' → v₀ x = none := fun x hx hx' => (g5.same x).1 (hb x hx hx')
    have hr : ∀ r s, lead (insL p p' L v) u ((del W)^[r] s)
        = lead L v ((del W)^[r] fun u => s (ins p p' u) - s (swp p p' u)) := fun r s => by
      rw [← huv, lead_insL]
      exact lead_congr (del_iterate_ins_sub hp hp' hlt.ne s r hvp hvp') fun b hbL =>
        del_iterate_ins_sub hp hp' hlt.ne s r (((g1 b hbL).1 p).2 hvp) (((g1 b hbL).1 p').2 hvp')
    refine ⟨a, ins p p' v₀, insL p p' L v, insL p p' L₀ v₀, ?_, ?_, fun s => ?_, fun s => ?_, ?_,
        ?_⟩
    · rw [← huv]; exact lower_insL hlt hvp hvp' g1
    · exact lower_insL hlt (hz p le_rfl hlt.le) (hz p' hlt.le le_rfl) g2
    · rw [hr, g3, lead_insL]
    · rw [hr, g4]
    · rw [← huv]; exact goodN_ins hlt g5 hz
    · rintro ⟨j, hj⟩
      exact g6 ⟨j, isHigh_of_ins hlt (hz p le_rfl hlt.le) (hz p' hlt.le le_rfl)
        (fun x hx hx' => hz x hx.le hx'.le) hj⟩
  · refine ⟨(rem W u).card, allAdd u, [], [], by simp, by simp, fun s => ?_, fun s => ?_,
      goodN_allAdd _ u rfl hu fun x y h1 h2 h3 => hc ⟨x, y, h1, h2, h3⟩, ?_⟩
    · simpa [lead] using (del_iterate_card s _ u rfl hu).1
    · simpa [lead] using (del_iterate_card s _ u rfl hu).2
    · rintro ⟨j, hj⟩
      have := val_eq_neg_one.1 hj.val
      simp only [allAdd, Option.map_eq_some_iff] at this
      obtain ⟨_, _, h⟩ := this
      cases h

end MisraMiwa
