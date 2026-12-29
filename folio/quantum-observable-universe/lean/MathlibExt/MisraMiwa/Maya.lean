import MathlibExt.MisraMiwa.Signature
import Mathlib.Data.ZMod.Basic

/-!
# The crystal of bead diagrams

A partition `λ₁ ≥ λ₂ ≥ …` is encoded by the beads at the places `λ_j - j` of the integer line. A
bead diagram is a function `M : ℤ → Bool` that is `true` far to the left and `false` far to the
right. Adding a node of content `p` moves a bead from `p` to `p + 1`. The residue of the node is the
class of `p` modulo `e`. Here `e = 0` or `e ≥ 2`; `e = 0` stands for infinite quantum
characteristic, where the residue is the content itself.

* `sig M i`: the signature of `M` for the residue `i`;
* `Low M i M'`: `M'` arises from `M` by adding the good node of residue `i`;
* `Low.unique`, `Low.unique_left`: the relation is a partial bijection;
* `Restricted e M`: between two beads there are never `e` consecutive gaps, that is, two consecutive
  parts differ by less than `e`;
* `Low.restricted`, `Low.restricted_symm`: adding and removing good nodes keep `M` restricted;
* `exists_low`: a restricted bead diagram with a gap below a bead has a good node that can be
  removed.

-- Ref: [misra-miwa1990] K. C. Misra, T. Miwa, Crystal base for the basic representation of
--   U_q(sl^(n)), Comm. Math. Phys. 134 (1990)
-- Ref: [kleshchev1995] A. Kleshchev, Branching rules for modular representations of symmetric
--   groups II, J. reine angew. Math. 459 (1995)
-/

set_option autoImplicit false

namespace MisraMiwa

open Finset

/-- A bead diagram. -/
structure Maya where
  /-- whether there is a bead at a place -/
  bead : ℤ → Bool
  /-- all places far to the left have a bead -/
  left : ∃ m, ∀ x < m, bead x = true
  /-- no place far to the right has a bead -/
  right : ∃ n, ∀ x, n ≤ x → bead x = false

namespace Maya

@[ext] theorem ext {M M' : Maya} (h : ∀ x, M.bead x = M'.bead x) : M = M' := by
  cases M; cases M'; congr; exact funext h

/-- The vacuum: beads at all places up to `c`. For a partition, `c = 0`. -/
def vac (c : ℤ) : Maya where
  bead x := decide (x ≤ c)
  left := ⟨c, fun x hx => decide_eq_true (by omega)⟩
  right := ⟨c + 1, fun x hx => decide_eq_false (by omega)⟩

variable {e : ℕ}

/-- The signature of `M` for the residue `i`: `1` at the places where a node can be added, `-1`
at those where a node can be removed. -/
def sig (M : Maya) (i : ZMod e) (x : ℤ) : ℤ :=
  if (x : ZMod e) = i then
    (if M.bead x then 1 else 0) - (if M.bead (x + 1) then 1 else 0) else 0

theorem sig_le (M : Maya) (i : ZMod e) (x : ℤ) : sig M i x ≤ 1 := by
  unfold sig; split_ifs <;> omega

theorem le_sig (M : Maya) (i : ZMod e) (x : ℤ) : -1 ≤ sig M i x := by
  unfold sig; split_ifs <;> omega

theorem sig_eq_one_iff {M : Maya} {i : ZMod e} {x : ℤ} :
    sig M i x = 1 ↔ (x : ZMod e) = i ∧ M.bead x = true ∧ M.bead (x + 1) = false := by
  unfold sig; split_ifs <;> simp_all

theorem sig_eq_neg_one_iff {M : Maya} {i : ZMod e} {x : ℤ} :
    sig M i x = -1 ↔ (x : ZMod e) = i ∧ M.bead x = false ∧ M.bead (x + 1) = true := by
  unfold sig; split_ifs <;> simp_all

theorem sig_of_ne {M : Maya} {i : ZMod e} {x : ℤ} (h : (x : ZMod e) ≠ i) : sig M i x = 0 :=
  if_neg h

theorem sig_of_eq {M : Maya} {i : ZMod e} {x : ℤ} (h : M.bead x = M.bead (x + 1)) :
    sig M i x = 0 := by
  unfold sig; rw [h, sub_self, ite_self]

/-- `M'` arises from `M` by moving the bead at `p` to the free place `p + 1`. -/
structure Moves (M M' : Maya) (p : ℤ) : Prop where
  h1 : M.bead p = true
  h2 : M.bead (p + 1) = false
  h1' : M'.bead p = false
  h2' : M'.bead (p + 1) = true
  other : ∀ x, x ≠ p → x ≠ p + 1 → M.bead x = M'.bead x

theorem Moves.unique {M M' M'' : Maya} {p : ℤ} (h : Moves M M' p) (h' : Moves M M'' p) :
    M' = M'' := ext fun x => by
  by_cases h1 : x = p
  · rw [h1, h.h1', h'.h1']
  by_cases h2 : x = p + 1
  · rw [h2, h.h2', h'.h2']
  rw [← h.other x h1 h2, h'.other x h1 h2]

theorem Moves.unique_left {M M' M'' : Maya} {p : ℤ} (h : Moves M M'' p) (h' : Moves M' M'' p) :
    M = M' := ext fun x => by
  by_cases h1 : x = p
  · rw [h1, h.h1, h'.h1]
  by_cases h2 : x = p + 1
  · rw [h2, h.h2, h'.h2]
  rw [h.other x h1 h2, h'.other x h1 h2]

theorem exists_moves {M : Maya} {p : ℤ} (h1 : M.bead p = true) (h2 : M.bead (p + 1) = false) :
    ∃ M', Moves M M' p := by
  obtain ⟨m, hm⟩ := M.left
  obtain ⟨n, hn⟩ := M.right
  refine ⟨⟨fun x => if x = p then false else if x = p + 1 then true else M.bead x,
    ⟨min m p, fun x hx => ?_⟩, ⟨max n (p + 2), fun x hx => ?_⟩⟩, h1, h2, by simp, by simp,
    fun x h3 h4 => by simp [h3, h4]⟩
  · (try dsimp only)
    rw [if_neg (by omega), if_neg (by omega), hm x (by omega)]
  · (try dsimp only)
    rw [if_neg (by omega), if_neg (by omega), hn x (by omega)]

theorem exists_moves' {M : Maya} {p : ℤ} (h1 : M.bead p = false) (h2 : M.bead (p + 1) = true) :
    ∃ M', Moves M' M p := by
  obtain ⟨m, hm⟩ := M.left
  obtain ⟨n, hn⟩ := M.right
  refine ⟨⟨fun x => if x = p then true else if x = p + 1 then false else M.bead x,
    ⟨min m p, fun x hx => ?_⟩, ⟨max n (p + 2), fun x hx => ?_⟩⟩, by simp, by simp, h1, h2,
    fun x h3 h4 => by simp [h3, h4]⟩
  · (try dsimp only)
    rw [if_neg (by omega), if_neg (by omega), hm x (by omega)]
  · (try dsimp only)
    rw [if_neg (by omega), if_neg (by omega), hn x (by omega)]

/-- `M'` arises from `M` by adding the good node of residue `i`, `M' = f̃_i M`. -/
def Low (M : Maya) (i : ZMod e) (M' : Maya) : Prop :=
  ∃ p, Moves M M' p ∧ IsLow (sig M i) p

/-- Two integers that differ by `1` have different residues. -/
theorem cast_ne (he : e ≠ 1) {x y : ℤ} (h : x = y + 1 ∨ y = x + 1) : (x : ZMod e) ≠ y := by
  have h1 : ((1 : ℤ) : ZMod e) ≠ 0 := fun h0 => by
    rw [ZMod.intCast_zmod_eq_zero_iff_dvd] at h0
    have := Int.eq_one_of_dvd_one (by omega) h0
    omega
  rcases h with rfl | rfl <;> intro h2 <;> refine h1 ?_ <;> push_cast at h2 ⊢ <;>
    [linear_combination h2; linear_combination -h2]

theorem Moves.sig_eq (he : e ≠ 1) {M M' : Maya} {p : ℤ} (h : Moves M M' p) {i : ZMod e}
    (hi : (p : ZMod e) = i) {x : ℤ} (hx : x ≠ p) : sig M i x = sig M' i x := by
  subst hi
  by_cases h1 : (x : ZMod e) = p
  · have h2 : x ≠ p + 1 := fun h' => cast_ne he (.inl h') h1
    have h3 : x + 1 ≠ p := fun h' => cast_ne he (.inr h'.symm) h1
    unfold sig
    rw [h.other x hx h2, h.other (x + 1) h3 (by omega)]
  · rw [sig_of_ne h1, sig_of_ne h1]

/-- **The two operators are inverse to each other**: `M' = f̃_i M` exactly when `M` arises from
`M'` by removing its good node of residue `i`. -/
theorem low_iff (he : e ≠ 1) {M M' : Maya} {i : ZMod e} :
    Low M i M' ↔ ∃ p, Moves M M' p ∧ IsHigh (sig M' i) p := by
  constructor
  · rintro ⟨p, h, hp⟩
    have hi := (sig_eq_one_iff.1 hp.val).1
    exact ⟨p, h, (isHigh_flip_iff hp.val (sig_eq_neg_one_iff.2 ⟨hi, h.h1', h.h2'⟩)
      fun x hx => h.sig_eq he hi hx).1 hp⟩
  · rintro ⟨p, h, hp⟩
    have hi := (sig_eq_neg_one_iff.1 hp.val).1
    exact ⟨p, h, (isHigh_flip_iff (sig_eq_one_iff.2 ⟨hi, h.h1, h.h2⟩) hp.val
      fun x hx => h.sig_eq he hi hx).2 hp⟩

/-- There is at most one way to add a good node of residue `i`. -/
theorem Low.unique {M M' M'' : Maya} {i : ZMod e} (h : Low M i M') (h' : Low M i M'') :
    M' = M'' := by
  obtain ⟨p, h1, h2⟩ := h
  obtain ⟨p', h1', h2'⟩ := h'
  obtain rfl := h2.unique h2'
  exact h1.unique h1'

/-- There is at most one way to remove a good node of residue `i`. -/
theorem Low.unique_left (he : e ≠ 1) {M M' M'' : Maya} {i : ZMod e} (h : Low M i M'')
    (h' : Low M' i M'') : M = M' := by
  obtain ⟨p, h1, h2⟩ := (low_iff he).1 h
  obtain ⟨p', h1', h2'⟩ := (low_iff he).1 h'
  obtain rfl := h2.unique h2'
  exact h1.unique_left h1'

/-- `M` is restricted: there are never `e` consecutive gaps before a bead. -/
def Restricted (e : ℕ) (M : Maya) : Prop :=
  e = 0 ∨ ∀ x : ℤ, (∀ y, x ≤ y → y < x + e → M.bead y = false) → M.bead (x + e) = false

theorem restricted_vac (e : ℕ) (c : ℤ) : Restricted e (vac c) := by
  rcases Nat.eq_zero_or_pos e with h | h
  · exact .inl h
  · refine .inr fun x hx => ?_
    have h1 : ¬ x ≤ c := of_decide_eq_false (hx x le_rfl (by omega))
    exact decide_eq_false (by omega)

theorem cast_add_self (x : ℤ) : ((x + e : ℤ) : ZMod e) = x := by push_cast; simp

/-- **Adding a good node keeps a restricted diagram restricted.** -/
theorem Low.restricted (he : e ≠ 1) {M M' : Maya} {i : ZMod e} (h : Low M i M')
    (hM : Restricted e M) : Restricted e M' := by
  rcases hM with h0 | hM
  · exact .inl h0
  by_cases h0 : e = 0
  · exact .inl h0
  obtain ⟨p, hm, hp⟩ := h
  refine .inr fun x hx => ?_
  by_contra hb
  have hb : M'.bead (x + e) = true := by simpa using hb
  -- the new bead is the one after the gaps
  have hxe : x + e = p + 1 := by
    by_contra h1
    have h2 : M.bead (x + e) = true := by
      rw [hm.other _ (fun h' => ?_) h1, hb]
      rw [h', hm.h1'] at hb
      exact Bool.false_ne_true hb
    have h3 : ¬ ∀ y, x ≤ y → y < x + e → M.bead y = false := fun h' => by
      rw [hM x h'] at h2
      exact Bool.false_ne_true h2
    push Not at h3
    obtain ⟨y, hy1, hy2, hy3⟩ := h3
    by_cases hy : y = p
    · have := hx (p + 1) (by omega) (by omega)
      rw [hm.h2'] at this
      exact Bool.false_ne_true this.symm
    · by_cases hy' : y = p + 1
      · exact hy3 (hy' ▸ hm.h2)
      · exact hy3 ((hm.other y hy hy').trans (hx y hy1 hy2))
  have hgap : ∀ y, x ≤ y → y < p → M.bead y = false := fun y h1 h2 =>
    (hm.other y (by omega) (by omega)).trans (hx y h1 (by omega))
  have hi := (sig_eq_one_iff.1 hp.val).1
  have hq : ((p - e : ℤ) : ZMod e) = i := by
    rw [← hi, ← cast_add_self (p - e), sub_add_cancel]
  -- the place `p - e` has a bead, because `M` is restricted
  have hbead : M.bead (p - e) = true := by
    by_contra h1
    have h1 : M.bead (p - e) = false := by simpa using h1
    have := hM (p - e) fun y hy1 hy2 => by
      rcases hy1.eq_or_lt with rfl | hy1
      · exact h1
      · exact hgap y (by omega) (by omega)
    rw [sub_add_cancel, hm.h1] at this
    exact Bool.false_ne_true this.symm
  have h1 : sig M i (p - e) = 1 := sig_eq_one_iff.2 ⟨hq, hbead, hgap _ (by omega) (by omega)⟩
  have h2 : part (sig M i) (p - e) p = 1 := by
    rw [← part_add _ (by omega : p - e ≤ p - e + 1) (by omega), part_one, h1,
      part_eq_zero fun y hy1 hy2 => ?_, add_zero]
    by_cases hy : y + 1 = p
    · exact sig_of_ne (hi ▸ cast_ne he (.inr hy.symm))
    · exact sig_of_eq (by rw [hgap y (by omega) hy2, hgap (y + 1) (by omega) (by omega)])
  have := hp.left (p - e) (by omega)
  omega

/-- **Removing a good node keeps a restricted diagram restricted.** -/
theorem Low.restricted_symm (he : e ≠ 1) {M M' : Maya} {i : ZMod e} (h : Low M i M')
    (hM : Restricted e M') : Restricted e M := by
  rcases hM with h0 | hM
  · exact .inl h0
  by_cases h0 : e = 0
  · exact .inl h0
  obtain ⟨p, hm, hp⟩ := (low_iff he).1 h
  refine .inr fun x hx => ?_
  by_contra hb
  have hb : M.bead (x + e) = true := by simpa using hb
  have hxp : x = p + 1 := by
    by_contra h1
    by_cases h2 : x + e = p
    · -- then `M'` has the gaps one place further
      have := hM (x + 1) fun y hy1 hy2 => by
        by_cases hy : y = p
        · rw [hy, hm.h1']
        · rw [← hm.other y hy (by omega)]; exact hx y (by omega) (by omega)
      rw [show x + 1 + e = p + 1 by omega, hm.h2'] at this
      exact Bool.false_ne_true this.symm
    · have h3 : M'.bead (x + e) = true := by
        rw [← hm.other _ h2 fun h' => ?_, hb]
        rw [h', hm.h2] at hb
        exact Bool.false_ne_true hb
      have h4 : ¬ ∀ y, x ≤ y → y < x + e → M'.bead y = false := fun h' => by
        rw [hM x h'] at h3
        exact Bool.false_ne_true h3
      push Not at h4
      obtain ⟨y, hy1, hy2, hy3⟩ := h4
      by_cases hy : y = p
      · exact hy3 (hy ▸ hm.h1')
      · by_cases hy' : y = p + 1
        · have := hx p (by omega) (by omega)
          rw [hm.h1] at this
          exact Bool.false_ne_true this.symm
        · exact hy3 ((hm.other y hy hy').symm.trans (hx y hy1 hy2))
  subst hxp
  have hgap : ∀ y, p + 1 < y → y < p + 1 + e → M'.bead y = false := fun y h1 h2 =>
    (hm.other y (by omega) (by omega)).symm.trans (hx y (by omega) h2)
  have hi := (sig_eq_neg_one_iff.1 hp.val).1
  have hb' : M'.bead (p + e + 1) = true := by
    rw [← hm.other _ (by omega) (by omega), ← hb]; congr 1; ring
  have h1 : sig M' i (p + e) = -1 := sig_eq_neg_one_iff.2
    ⟨by rw [cast_add_self, hi], hgap _ (by omega) (by omega), hb'⟩
  have h2 : part (sig M' i) (p + 1) (p + e + 1) = -1 := by
    rw [part_succ _ (by omega : p + 1 ≤ p + e), h1, part_eq_zero fun y hy1 hy2 => ?_, zero_add]
    by_cases hy : y = p + 1
    · exact sig_of_ne (hi ▸ cast_ne he (.inl hy))
    · exact sig_of_eq (by rw [hgap y (by omega) (by omega), hgap (y + 1) (by omega) (by omega)])
  have := hp.right (p + e + 1) (by omega)
  omega

/-- **A restricted diagram with a gap below a bead has a good node that can be removed.** It is a
good node for the residue of the lowest node that can be removed. -/
theorem exists_low {M : Maya} (he : e ≠ 1) (hM : Restricted e M)
    (h : ∃ x y, x < y ∧ M.bead x = false ∧ M.bead y = true) :
    ∃ (i : ZMod e) (M' : Maya), Low M' i M := by
  obtain ⟨m, hm⟩ := M.left
  obtain ⟨n, hn⟩ := M.right
  obtain ⟨x, y, hxy, hx, hy⟩ := h
  -- the first gap `g` and the first bead `c` after it
  obtain ⟨g, hg, hg'⟩ := Int.exists_least_of_bdd (P := fun z => M.bead z = false)
    ⟨m, fun z hz => by
      by_contra h
      exact Bool.false_ne_true (hz.symm.trans (hm z (by omega)))⟩
    ⟨x, hx⟩
  obtain ⟨c, ⟨hgc, hc⟩, hc'⟩ := Int.exists_least_of_bdd (P := fun z => g < z ∧ M.bead z = true)
    ⟨g, fun z hz => hz.1.le⟩ ⟨y, (hg' x hx).trans_lt hxy, hy⟩
  have hfull : ∀ z < g, M.bead z = true := fun z hz => by
    by_contra h
    have := hg' z (by simpa using h)
    omega
  have hgap : ∀ z, g ≤ z → z < c → M.bead z = false := fun z h1 h2 => by
    rcases h1.eq_or_lt with rfl | h1
    · exact hg
    · by_contra h
      have := hc' z ⟨h1, by simpa using h⟩
      omega
  have hres : ((g - 1 : ℤ) : ZMod e) ≠ ((c - 1 : ℤ) : ZMod e) := fun h => by
    rw [ZMod.intCast_eq_intCast_iff_dvd_sub] at h
    obtain ⟨d, hd⟩ := h
    have hcg : c - g = e * d := by rw [← hd]; ring
    rcases hM with h0 | hM
    · rw [h0] at hcg; push_cast at hcg; omega
    have hlt : c - g < e := by
      by_contra h1
      have := hM (c - e) fun z h2 h3 => hgap z (by omega) (by omega)
      rw [sub_add_cancel, hc] at this
      exact Bool.false_ne_true this.symm
    have h2 : 0 < (e : ℤ) := by omega
    have h3 : 0 < d := (mul_pos_iff_of_pos_left h2).1 (by rw [← hcg]; omega)
    nlinarith
  have hs : sig M ((c - 1 : ℤ) : ZMod e) (c - 1) = -1 := sig_eq_neg_one_iff.2
    ⟨rfl, hgap _ (by omega) (by omega), by rw [sub_add_cancel]; exact hc⟩
  have hmg : m ≤ g := by
    by_contra h
    rw [hm g (by omega)] at hg
    exact Bool.false_ne_true hg.symm
  have hzero : ∀ z < c - 1, sig M ((c - 1 : ℤ) : ZMod e) z = 0 := fun z hz => by
    by_cases h1 : z = g - 1
    · exact sig_of_ne (h1 ▸ hres)
    · by_cases h2 : z < g
      · exact sig_of_eq (by rw [hfull z h2, hfull (z + 1) (by omega)])
      · exact sig_of_eq (by rw [hgap z (by omega) (by omega), hgap (z + 1) (by omega) (by omega)])
  obtain ⟨p, hp⟩ := exists_isHigh (w := sig M ((c - 1 : ℤ) : ZMod e)) (le_sig M _) (m := m - 1)
    (n := n) (fun z hz => hzero z (by omega))
    (fun z hz => sig_of_eq (by rw [hn z hz, hn (z + 1) (by omega)])) (c := c) (by omega) (by
      have h1 := part_succ (sig M ((c - 1 : ℤ) : ZMod e)) (by omega : m - 1 ≤ c - 1)
      rw [sub_add_cancel, hs, part_eq_zero fun z _ hz => hzero z hz] at h1
      omega)
  obtain ⟨-, h1, h2⟩ := sig_eq_neg_one_iff.1 hp.val
  obtain ⟨M', hM'⟩ := exists_moves' h1 h2
  exact ⟨_, M', (low_iff he).2 ⟨p, hM', hp⟩⟩

end Maya

end MisraMiwa
