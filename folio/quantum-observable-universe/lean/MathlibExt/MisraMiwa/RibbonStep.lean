import MathlibExt.MisraMiwa.SignString
import Mathlib.Data.ZMod.Basic

/-!
# Moving beads by `e` places, and the lowering of one bead

`M`, `N : ℤ → {0, 1}` are bead configurations. A height function `s` with
`s x - s (x - e) = M x - N x` describes a way from `M` to `N` in which the beads at the places with
`s x = 1` move by `e` places. Its weight is `(-q)^c`, where `c` counts the pairs of a moving bead
at `x` and a resting bead at a place strictly between `x` and `x + e`.

Let `p ≡ i` run over the places. `sum_first = sum_last` (`sum_eq`): the sum over the ways that first
move beads by `e` and then one bead from `p + 1` to `p` is equal to the sum over the ways in the
other order. The second sum has the terms `R p`, the first one the terms `L p`. The proof is a
telescoping sum: `L p - R p = G p - G (p - e)`.

-- Ref: [kashiwara-miwa-stern1995] M. Kashiwara, T. Miwa, E. Stern, Decomposition of q-deformed Fock
--   spaces, Selecta Math. 1 (1995)
-/

set_option autoImplicit false

namespace MisraMiwa.Ribbon

open Finset Flips

/-- `1` at the places `p, p + e, p + 2e, …`. -/
def ray (e : ℕ) (p x : ℤ) : ℤ := if p ≤ x ∧ (e : ℤ) ∣ x - p then 1 else 0

/-- `1` at the places `p + k e` and `-1` at the places `p + 1 + k e`, `k ≥ 0`. -/
def stp (e : ℕ) (p x : ℤ) : ℤ := ray e p x - ray e p (x - 1)

variable {e : ℕ}

theorem ray_add (he : 2 ≤ e) (p x : ℤ) : ray e (p + e) x = ray e p x - if x = p then 1 else 0 := by
  have hd : (e : ℤ) ∣ x - (p + e) ↔ (e : ℤ) ∣ x - p := by
    rw [← sub_sub]; exact dvd_sub_self_right
  unfold ray
  rw [if_congr (and_congr_right' hd) rfl rfl]
  by_cases h1 : x = p
  · subst h1
    rw [if_neg (by omega), if_pos ⟨le_rfl, by simp⟩, if_pos rfl]; rfl
  · rw [if_neg h1, sub_zero]
    refine if_congr ⟨fun h => ⟨by omega, h.2⟩, fun h => ⟨?_, h.2⟩⟩ rfl rfl
    have := Int.le_of_dvd (by omega) h.2
    omega

theorem stp_add (he : 2 ≤ e) (p x : ℤ) :
    stp e (p + e) x = stp e p x - (if x = p then 1 else 0) + if x = p + 1 then 1 else 0 := by
  rw [stp, stp, ray_add he, ray_add he]
  have : (x - 1 = p) ↔ x = p + 1 := by omega
  rw [if_congr this rfl rfl]; ring

theorem not_dvd (he : 2 ≤ e) {k : ℤ} (h : k = 1 ∨ k = -1) : ¬ (e : ℤ) ∣ k := fun h1 => by
  have := Int.le_of_dvd (by omega) ((Int.dvd_natAbs).2 h1)
  omega

theorem stp_self (_ : 2 ≤ e) (p : ℤ) : stp e p p = 1 := by
  rw [stp, ray, ray, if_pos ⟨le_rfl, by simp⟩, if_neg (by omega)]; rfl

theorem stp_succ (he : 2 ≤ e) (p : ℤ) : stp e p (p + 1) = -1 := by
  rw [stp, ray, ray, if_neg, if_pos ⟨by omega, by simp⟩]
  · rfl
  · rintro ⟨-, h⟩; exact not_dvd he (.inl (by ring)) h

theorem stp_lt {p x : ℤ} (h : x < p) : stp e p x = 0 := by
  rw [stp, ray, ray, if_neg (by omega), if_neg (by omega)]; rfl

theorem stp_of_dvd (he : 2 ≤ e) {p x : ℤ} (h : p ≤ x) (hd : (e : ℤ) ∣ x - p) : stp e p x = 1 := by
  rw [stp, ray, ray, if_pos ⟨h, hd⟩, if_neg]
  · rfl
  · rintro ⟨-, h1⟩
    exact not_dvd he (k := (x - p) - (x - 1 - p)) (.inl (by ring)) (dvd_sub hd h1)

theorem stp_of_dvd' (he : 2 ≤ e) {p x : ℤ} (h : p ≤ x) (hd : (e : ℤ) ∣ x - p) :
    stp e p (x + 1) = -1 := by
  rw [stp, ray, ray, if_neg, add_sub_cancel_right, if_pos ⟨h, hd⟩]
  · rfl
  · rintro ⟨-, h1⟩
    exact not_dvd he (k := (x + 1 - p) - (x - p)) (.inl (by ring)) (dvd_sub h1 hd)

/-- A sum over `e` consecutive places has one term in each residue class. -/
theorem sum_residue (he : 2 ≤ e) {p : ℤ} {i : ZMod e} (hp : (p : ZMod e) = i) (g : ℤ → ℤ) :
    ∑ x ∈ Ico (p + 1 - e) (p + 1), (if (x : ZMod e) = i then g x else 0) = g p := by
  rw [sum_eq_single p]
  · rw [if_pos hp]
  · intro x hx hxp
    rw [mem_Ico] at hx
    refine if_neg fun h => hxp ?_
    obtain ⟨k, hk⟩ := (ZMod.intCast_eq_intCast_iff_dvd_sub x p e).1 (h.trans hp.symm)
    have h1 : 0 ≤ (e : ℤ) * k := by omega
    have h2 : (e : ℤ) * k < e * 1 := by omega
    have h3 : k < 1 := lt_of_mul_lt_mul_left h2 (by omega)
    have h4 : 0 ≤ k := by
      by_contra h4
      have : (e : ℤ) * k ≤ e * (-1) := mul_le_mul_of_nonneg_left (by omega) (by omega)
      omega
    obtain rfl : k = 0 := by omega
    omega
  · intro h; exact absurd (mem_Ico.2 ⟨by omega, by omega⟩) h

/-- Two bead configurations and a height function. -/
structure Heights (e : ℕ) (M N s : ℤ → ℤ) (m n : ℤ) : Prop where
  he : 2 ≤ e
  hM : ∀ x, 0 ≤ M x ∧ M x ≤ 1
  hN : ∀ x, 0 ≤ N x ∧ N x ≤ 1
  hs : ∀ x, s x - s (x - e) = M x - N x
  left : ∀ x < m, s x = 0
  right : ∀ x, n ≤ x → M x = 0 ∧ N x = 0
  le : m + 3 * e < n

/-- The heights and the resting beads are `0` or `1`. -/
def Ok (M σ : ℤ → ℤ) : Prop := ∀ x, (0 ≤ σ x ∧ σ x ≤ 1) ∧ 0 ≤ M x - σ x ∧ M x - σ x ≤ 1

/-- The configuration of the way `s`, with one bead lowered: the moving beads from `p` on, and the
resting beads from `p'` on. -/
def Val (e : ℕ) (M s : ℤ → ℤ) (p p' : ℤ) : Prop :=
  ∀ x, (0 ≤ s x + stp e p x ∧ s x + stp e p x ≤ 1) ∧
    0 ≤ M x - s x - stp e p' x ∧ M x - s x - stp e p' x ≤ 1

/-- The number of pairs of a moving and a resting bead that change their order. -/
def cr (e : ℕ) (σ y : ℤ → ℤ) (m n : ℤ) : ℤ := ∑ x ∈ Ico m n, σ x * ∑ d ∈ Ico 1 e, y (x + d)

/-- The number for the configuration `(p, p')`. -/
def cx (e : ℕ) (M s : ℤ → ℤ) (m n p p' : ℤ) : ℤ :=
  cr e (fun x => s x + stp e p x) (fun x => M x - s x - stp e p' x) m n

/-- The signs at the residue `i`. -/
def sg (i : ZMod e) (M : ℤ → ℤ) (x : ℤ) : ℤ := if (x : ZMod e) = i then M x - M (x + 1) else 0

theorem sum_shift_window (he : 1 ≤ e) (y : ℤ → ℤ) (x : ℤ) :
    ∑ d ∈ Ico 1 e, y (x + 1 + d) = ∑ d ∈ Ico 1 e, y (x + d) - y (x + 1) + y (x + e) := by
  induction e, he using Nat.le_induction with
  | base => simp
  | succ k hk ih =>
    rw [sum_Ico_succ_top hk, sum_Ico_succ_top hk, ih]
    push_cast
    rw [show x + 1 + (k : ℤ) = x + (k + 1) by ring]; ring

theorem sum_shift_window' (he : 1 ≤ e) (y : ℤ → ℤ) (x : ℤ) :
    ∑ d ∈ Ico 1 e, y (x + 1 - d) = ∑ d ∈ Ico 1 e, y (x - d) + y x - y (x + 1 - e) := by
  induction e, he using Nat.le_induction with
  | base => simp
  | succ k hk ih =>
    rw [sum_Ico_succ_top hk, sum_Ico_succ_top hk, ih]
    push_cast
    rw [show x + 1 - ((k : ℤ) + 1) = x - k by ring]; ring

namespace Heights

variable {M N s : ℤ → ℤ} {m n : ℤ} (H : Heights e M N s m n) {i : ZMod e} {p : ℤ}
include H

/-- The effect of the moving bead at `p`. -/
theorem cx_left (h1 : m ≤ p) (h2 : p + 1 < n) (p' : ℤ) : cx e M s m n p p' =
    cx e M s m n (p + e) p' + (M (p + 1) - s (p + 1) - stp e p' (p + 1)) -
      (M (p + e) - s (p + e) - stp e p' (p + e)) := by
  set y : ℤ → ℤ := fun x => M x - s x - stp e p' x with hy
  have h3 : ∀ x, (s x + stp e p x) * ∑ d ∈ Ico 1 e, y (x + d) =
      (s x + stp e (p + e) x) * ∑ d ∈ Ico 1 e, y (x + d) +
        ((if x = p then ∑ d ∈ Ico 1 e, y (x + d) else 0) -
          if x = p + 1 then ∑ d ∈ Ico 1 e, y (x + d) else 0) := fun x => by
    rw [stp_add H.he]; split_ifs <;> ring
  have h4 := sum_shift_window (e := e) (by have := H.he; omega) y p
  rw [cx, cx, cr, cr, sum_congr rfl fun x _ => h3 x, sum_add_distrib, sum_sub_distrib, sum_ite_eq',
    sum_ite_eq', if_pos (mem_Ico.2 ⟨h1, by omega⟩), if_pos (mem_Ico.2 ⟨by omega, h2⟩), h4]
  ring

/-- The effect of the resting bead at `p`. -/
theorem cx_right (h1 : m + e ≤ p) (h2 : p + 1 < n) (p' : ℤ) : cx e M s m n p' p =
    cx e M s m n p' (p + e) + (s p + stp e p' p) - (s (p + 1 - e) + stp e p' (p + 1 - e)) := by
  set y : ℤ → ℤ := fun x => s x + stp e p' x with hy
  have h3 : ∀ x : ℤ, ∀ d : ℕ, M (x + d) - s (x + d) - stp e p (x + d) =
      M (x + d) - s (x + d) - stp e (p + e) (x + d) -
        (if x + d = p then 1 else 0) + if x + d = p + 1 then 1 else 0 := fun x d => by
    rw [stp_add H.he]; ring
  have he := H.he
  have h5 : ∀ p : ℤ, m + e ≤ p + 1 → p ≤ n →
      ∑ x ∈ Ico m n, y x * ∑ d ∈ Ico 1 e, (if x + (d : ℤ) = p then (1 : ℤ) else 0) =
        ∑ d ∈ Ico 1 e, y (p - d) := fun p h1 h2 => by
    simp_rw [mul_sum]
    rw [sum_comm]
    refine sum_congr rfl fun d hd => ?_
    rw [mem_Ico] at hd
    rw [sum_eq_single (p - d)]
    · rw [if_pos (by ring), mul_one]
    · intro x _ hx; rw [if_neg (by omega), mul_zero]
    · intro h; exact absurd (mem_Ico.2 ⟨by omega, by omega⟩) h
  have h4 := sum_shift_window' (e := e) (by have := H.he; omega) y p
  have h6 := h5 p (by omega) (by omega)
  have h7 := h5 (p + 1) (by omega) (by omega)
  rw [cx, cx, cr, cr]
  simp_rw [h3, sum_add_distrib, sum_sub_distrib, mul_add, mul_sub, sum_add_distrib, sum_sub_distrib]
  rw [h6, h7, h4]; ring

/-- For a valid configuration, the heights vanish at the right end. -/
theorem right_zero {p' : ℤ} (hV : Val e M s p p') {x : ℤ} (hx : n ≤ x)
    (hp' : stp e p' x = stp e p x) : s x = -stp e p x := by
  have h1 := hV x
  have h2 := (H.right x hx).1
  omega

theorem part_step (hp : (p : ZMod e) = i) {n' : ℤ} (h2 : p < n') (M : ℤ → ℤ) :
    part (sg i M) (p - e + 1) n' = part (sg i M) (p + 1) n' + M p - M (p + 1) := by
  rw [← part_add _ (show p - e + 1 ≤ p + 1 by omega) (by omega : p + 1 ≤ n')]
  have h3 := sum_residue H.he hp fun x => M x - M (x + 1)
  rw [part, show p - (e : ℤ) + 1 = p + 1 - e by ring]
  rw [show ∑ x ∈ Ico (p + 1 - (e : ℤ)) (p + 1), sg i M x = M p - M (p + 1) from h3]; ring

/-- The two sums of signs to the right of `p`. -/
theorem part_sub (hp : (p : ZMod e) = i) (h1 : p < n) (hV : ∃ p', (p' = p ∨ p' = p + e) ∧
    Val e M s p p') : part (sg i N) (p + 1) (n + e) - part (sg i M) (p + 1) (n + e) =
      s p - s (p + 1) + 2 := by
  set f : ℤ → ℤ := fun x => if (x : ZMod e) = i then s x - s (x + 1) else 0 with hf
  have he := H.he
  have h2 : ∀ x, sg i N x - sg i M x = f (x - e) - f x := fun x => by
    have h3 : ((x - e : ℤ) : ZMod e) = x := by push_cast; simp
    have h4 := H.hs x
    have h5 := H.hs (x + 1)
    rw [show x + 1 - (e : ℤ) = x - e + 1 by ring] at h5
    simp only [sg, hf, h3]
    split_ifs
    · linarith
    · ring
  have h3 : ∑ x ∈ Ico (p + 1) (n + e), f (x - e) = ∑ x ∈ Ico (p + 1 - (e : ℤ)) n, f x :=
    sum_nbij' (· - (e : ℤ)) (· + (e : ℤ)) (fun x hx => by
        rw [mem_Ico] at hx; exact mem_Ico.2 (by (try dsimp only); omega))
      (fun x hx => by rw [mem_Ico] at hx; exact mem_Ico.2 (by (try dsimp only); omega))
      (fun x _ => by ring) (fun x _ => by ring) (fun x _ => rfl)
  have h4 : ∑ x ∈ Ico (p + 1 - (e : ℤ)) n, f x =
      s p - s (p + 1) + ∑ x ∈ Ico (p + 1) n, f x := by
    rw [← sum_residue he hp fun x => s x - s (x + 1)]
    exact (part_add f (show p + 1 - (e : ℤ) ≤ p + 1 by omega) (show p + 1 ≤ n by omega)).symm
  have h5 : ∑ x ∈ Ico n (n + e), f x = -2 := by
    obtain ⟨k, hk1, hk2⟩ : ∃ k : ℤ, n ≤ p + e * k ∧ p + e * k < n + e := by
      refine ⟨-((p - n) / e), ?_, ?_⟩
      · have := Int.ediv_mul_le (p - n) (show (e : ℤ) ≠ 0 by omega)
        linarith
      · have := Int.lt_ediv_add_one_mul_self (p - n) (show (0 : ℤ) < e by omega)
        linarith
    have hk : ((p + e * k : ℤ) : ZMod e) = i := by push_cast; simp [hp]
    have hd : (e : ℤ) ∣ p + e * k - p := ⟨k, by ring⟩
    have h6 : ∀ x ∈ Ico n (n + (e : ℤ)), x ≠ p + e * k → f x = 0 := fun x hx hne => by
      rw [mem_Ico] at hx
      refine if_neg fun h => hne ?_
      obtain ⟨j, hj⟩ := (ZMod.intCast_eq_intCast_iff_dvd_sub x (p + e * k) e).1 (h.trans hk.symm)
      have h7 : (e : ℤ) * j < e * 1 := by omega
      have h8 : (e : ℤ) * (-1) < e * j := by omega
      have h9 := lt_of_mul_lt_mul_left h7 (by omega)
      have h10 := lt_of_mul_lt_mul_left h8 (by omega)
      obtain rfl : j = 0 := by omega
      omega
    rw [sum_eq_single _ h6 fun h => absurd (mem_Ico.2 ⟨hk1, hk2⟩) h]
    obtain ⟨p', hp', hV⟩ := hV
    have h7 : 0 < k := by
      by_contra h7
      have : (e : ℤ) * k ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by omega) (by omega)
      omega
    have h8 : (e : ℤ) ≤ e * k := by nlinarith
    have hs1 : stp e p' (p + e * k) = 1 ∧ stp e p' (p + e * k + 1) = -1 := by
      rcases hp' with rfl | rfl
      · exact ⟨stp_of_dvd he (by omega) hd, stp_of_dvd' he (by omega) hd⟩
      · have : (e : ℤ) ∣ p + e * k - (p + e) := ⟨k - 1, by ring⟩
        exact ⟨stp_of_dvd he (by omega) this, stp_of_dvd' he (by omega) this⟩
    have h9 := H.right_zero hV hk1 (by rw [hs1.1, stp_of_dvd he (by omega) hd])
    have h10 := H.right_zero hV (x := p + e * k + 1) (by omega)
      (by rw [hs1.2, stp_of_dvd' he (by omega) hd])
    rw [stp_of_dvd he (by omega) hd] at h9
    rw [stp_of_dvd' he (by omega) hd] at h10
    simp only [hf]
    rw [if_pos hk, h9, h10]; rfl
  have h6 := part_add f (show p + 1 ≤ n by omega) (show n ≤ n + (e : ℤ) by omega)
  rw [part, part, part] at h6
  rw [part, part, ← sum_sub_distrib, sum_congr rfl fun x _ => h2 x, sum_sub_distrib, h3, h4,
    ← h6, h5]
  ring

/-! ### The telescoping sum -/

theorem val_right_iff : Val e M s p (p + e) ∧ 0 ≤ M p - s p - 1 ∧ M (p + 1) - s (p + 1) + 1 ≤ 1 ↔
    Val e M s p p ∧ M p - s p ≤ 1 ∧ 0 ≤ M (p + 1) - s (p + 1) := by
  have he := H.he
  have h1 := stp_self he p
  have h2 := stp_succ he p
  have h3 := stp_lt (e := e) (show p < p + e by omega)
  have h4 := stp_lt (e := e) (show p + 1 < p + e by omega)
  constructor
  · rintro ⟨hV, h5, h6⟩
    have h7 := hV p
    have h8 := hV (p + 1)
    refine ⟨fun x => ⟨(hV x).1, ?_⟩, by omega, by omega⟩
    have h9 := (hV x).2
    rw [stp_add he] at h9
    by_cases e1 : x = p
    · subst e1; omega
    · by_cases e2 : x = p + 1
      · subst e2; omega
      · rw [if_neg e1, if_neg e2] at h9; omega
  · rintro ⟨hV, h5, h6⟩
    have h7 := hV p
    have h8 := hV (p + 1)
    refine ⟨fun x => ⟨(hV x).1, ?_⟩, by omega, by omega⟩
    have h9 := (hV x).2
    rw [stp_add he]
    by_cases e1 : x = p
    · subst e1; rw [if_pos rfl, if_neg (by omega)]; omega
    · by_cases e2 : x = p + 1
      · subst e2; rw [if_neg (by omega), if_pos rfl]; omega
      · rw [if_neg e1, if_neg e2]; omega

theorem val_left_iff {p' : ℤ} : Val e M s (p + e) p' ∧ s p + 1 ≤ 1 ∧ 0 ≤ s (p + 1) - 1 ↔
    Val e M s p p' ∧ 0 ≤ s p ∧ s (p + 1) ≤ 1 := by
  have he := H.he
  have h1 := stp_self he p
  have h2 := stp_succ he p
  have h3 := stp_lt (e := e) (show p < p + e by omega)
  have h4 := stp_lt (e := e) (show p + 1 < p + e by omega)
  constructor
  · rintro ⟨hV, h5, h6⟩
    have h7 := hV p
    have h8 := hV (p + 1)
    refine ⟨fun x => ⟨?_, (hV x).2⟩, by omega, by omega⟩
    have h9 := (hV x).1
    rw [stp_add he] at h9
    by_cases e1 : x = p
    · subst e1; omega
    · by_cases e2 : x = p + 1
      · subst e2; omega
      · rw [if_neg e1, if_neg e2] at h9; omega
  · rintro ⟨hV, h5, h6⟩
    have h7 := hV p
    have h8 := hV (p + 1)
    refine ⟨fun x => ⟨?_, (hV x).2⟩, by omega, by omega⟩
    have h9 := (hV x).1
    rw [stp_add he]
    by_cases e1 : x = p
    · subst e1; rw [if_pos rfl, if_neg (by omega)]; omega
    · by_cases e2 : x = p + 1
      · subst e2; rw [if_neg (by omega), if_pos rfl]; omega
      · rw [if_neg e1, if_neg e2]; omega

end Heights

noncomputable section

variable {R : Type*} [CommRing R] (q : Rˣ) (M N s : ℤ → ℤ) (m n : ℤ) (i : ZMod e)

/-- First beads move by `e`, then the bead at `p + 1` moves to `p`. -/
def tL : ℤ → R := Set.indicator {p | (p : ZMod e) = i ∧ N p = 1 ∧ N (p + 1) = 0 ∧ Val e M s p p}
  fun p => pw (-q) (cx e M s m n p p) * pw q (-part (sg i N) (p + 1) (n + e))

/-- First the bead at `p + 1` moves to `p`, then beads move by `e`. -/
def tR : ℤ → R :=
  Set.indicator {p | (p : ZMod e) = i ∧ M p = 0 ∧ M (p + 1) = 1 ∧ Val e M s p (p + e)}
    fun p => pw (-q) (cx e M s m n p (p + e)) * pw q (-part (sg i M) (p + 1) (n + e))

/-- The term of the telescoping sum. -/
def tG : ℤ → R :=
  Set.indicator {p | (p : ZMod e) = i ∧ Val e M s p (p + e) ∧ Val e M s (p + e) (p + e)}
    fun p => -(pw (-q) (cx e M s m n p (p + e) - (M (p + 1) - s (p + 1))) *
      pw q (-part (sg i M) (p + 1) (n + e)))

/-- The intermediate term. -/
def tY : ℤ → R := Set.indicator {p | (p : ZMod e) = i ∧ Val e M s p p ∧ Val e M s p (p + e)}
  fun p => pw (-q) (cx e M s m n p p + s (p + 1 - e)) * pw q (-part (sg i N) (p + 1) (n + e))

theorem pw_neg_step (a b : ℤ) : pw (-q) (a + 1) * pw q (b - 1) = -(pw (-q) a * pw q b : R) := by
  have h : ((q : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  rw [sub_eq_add_neg, pw_add, pw_add, pw_one, pw_neg_one, Units.val_neg]
  linear_combination (-(pw (-q) a * pw q b : R)) * h

variable {q M N s m n i}

theorem tL_pos {p : ℤ} (h : (p : ZMod e) = i ∧ N p = 1 ∧ N (p + 1) = 0 ∧ Val e M s p p) :
    tL q M N s m n i p =
      (pw (-q) (cx e M s m n p p) * pw q (-part (sg i N) (p + 1) (n + e)) : R) :=
  Set.indicator_of_mem (s := {p : ℤ | (p : ZMod e) = i ∧ N p = 1 ∧ N (p + 1) =
      0 ∧ Val e M s p p}) h _

theorem tL_neg {p : ℤ} (h : ¬ ((p : ZMod e) = i ∧ N p = 1 ∧ N (p + 1) = 0 ∧ Val e M s p p)) :
    tL q M N s m n i p = (0 : R) :=
  Set.indicator_of_notMem (s := {p : ℤ | (p : ZMod e) = i ∧ N p = 1 ∧ N (p + 1) =
      0 ∧ Val e M s p p}) h _

theorem tR_pos {p : ℤ} (h : (p : ZMod e) = i ∧ M p = 0 ∧ M (p + 1) = 1 ∧ Val e M s p (p + e)) :
    tR q M s m n i p =
      (pw (-q) (cx e M s m n p (p + e)) * pw q (-part (sg i M) (p + 1) (n + e)) : R) :=
  Set.indicator_of_mem (s := {p : ℤ | (p : ZMod e) = i ∧ M p = 0 ∧ M (p + 1) = 1 ∧ Val e M s p
      (p + e)}) h _

theorem tR_neg {p : ℤ} (h : ¬ ((p : ZMod e) = i ∧ M p = 0 ∧ M (p + 1) = 1 ∧ Val e M s p (p + e))) :
    tR q M s m n i p = (0 : R) :=
  Set.indicator_of_notMem (s := {p : ℤ | (p : ZMod e) = i ∧ M p = 0 ∧ M (p + 1) = 1 ∧ Val e M s p
      (p + e)}) h _

theorem tG_pos {p : ℤ} (h : (p : ZMod e) = i ∧ Val e M s p (p + e) ∧ Val e M s (p + e) (p + e)) :
    tG q M s m n i p =
      (-(pw (-q) (cx e M s m n p (p + e) - (M (p + 1) - s (p + 1))) *
      pw q (-part (sg i M) (p + 1) (n + e))) : R) :=
  Set.indicator_of_mem (s := {p : ℤ | (p : ZMod e) = i ∧ Val e M s p (p + e) ∧ Val e M s (p + e)
      (p + e)}) h _

theorem tG_neg {p : ℤ} (h : ¬ ((p : ZMod e) = i ∧ Val e M s p (p + e) ∧ Val e M s (p + e)
    (p + e))) :
    tG q M s m n i p = (0 : R) :=
  Set.indicator_of_notMem (s := {p : ℤ | (p : ZMod e) = i ∧ Val e M s p (p + e) ∧ Val e M s
      (p + e) (p + e)}) h _

theorem tY_pos {p : ℤ} (h : (p : ZMod e) = i ∧ Val e M s p p ∧ Val e M s p (p + e)) :
    tY q M N s m n i p =
      (pw (-q) (cx e M s m n p p + s (p + 1 - e)) * pw q (-part (sg i N) (p + 1) (n + e)) : R) :=
  Set.indicator_of_mem (s := {p : ℤ | (p : ZMod e) = i ∧ Val e M s p p ∧ Val e M s p (p + e)}) h _

theorem tY_neg {p : ℤ} (h : ¬ ((p : ZMod e) = i ∧ Val e M s p p ∧ Val e M s p (p + e))) :
    tY q M N s m n i p = (0 : R) :=
  Set.indicator_of_notMem (s := {p : ℤ | (p : ZMod e) = i ∧ Val e M s p p ∧ Val e M s p
      (p + e)}) h _

theorem Heights.step_R (H : Heights e M N s m n) {p : ℤ} (h1 : m + e ≤ p) (h2 : p + 1 < n) :
    tR q M s m n i p = (tY q M N s m n i p - tG q M s m n i p : R) := by
  have he := H.he
  by_cases hp : (p : ZMod e) = i
  swap
  · rw [tR_neg (fun h => hp h.1),
      tY_neg (fun h => hp h.1), tG_neg (fun h => hp h.1), sub_zero]
  by_cases hV : Val e M s p (p + e)
  swap
  · rw [tR_neg (fun h => hV h.2.2.2),
      tY_neg (fun h => hV h.2.2), tG_neg (fun h => hV h.2.1),
      sub_zero]
  have e1 := stp_self he p
  have e2 := stp_succ he p
  have e3 := stp_lt (e := e) (show p < p + e by omega)
  have e4 := stp_lt (e := e) (show p + 1 < p + e by omega)
  have e5 := stp_lt (e := e) (show p + 1 - e < p by omega)
  have a1 := hV p
  have a2 := hV (p + 1)
  have a3 := H.hM p
  have a4 := H.hM (p + 1)
  have hT := H.part_sub hp (by omega) ⟨_, .inr rfl, hV⟩
  have hc := H.cx_right h1 h2 p
  have b1 : M (p + 1) = 1 := by omega
  have b2 : s (p + 1) = 1 := by omega
  have hY : Val e M s p p ↔ M p - s p = 1 :=
    ⟨fun h => by have := (H.val_right_iff.2 ⟨h, by omega, by omega⟩).2; omega,
      fun h => (H.val_right_iff.1 ⟨hV, by omega, by omega⟩).1⟩
  have hG : Val e M s (p + e) (p + e) ↔ s p = 0 :=
    ⟨fun h => by have := (h p).1; omega,
      fun h => (H.val_left_iff.2 ⟨hV, by omega, by omega⟩).1⟩
  by_cases c1 : M p - s p = 1
  · by_cases c2 : s p = 0
    · rw [tR_neg (fun h => by have := h.2.1; omega),
        tY_pos ⟨hp, hY.2 c1, hV⟩, tG_pos ⟨hp, hV, hG.2 c2⟩, hc]
      rw [show -part (sg i N) (p + 1) (n + e) = -part (sg i M) (p + 1) (n + e) - 1 by omega,
        show cx e M s m n p (p + e) + (s p + stp e p p) - (s (p + 1 - e) + stp e p (p + 1 - e)) +
          s (p + 1 - e) = cx e M s m n p (p + e) + 1 by omega, pw_neg_step,
        show cx e M s m n p (p + e) - (M (p + 1) - s (p + 1)) = cx e M s m n p (p + e) by omega,
        sub_self]
    · rw [tR_pos ⟨hp, by omega, b1, hV⟩,
        tY_pos ⟨hp, hY.2 c1, hV⟩, tG_neg fun h => c2 (hG.1 h.2.2), hc,
        sub_zero]
      rw [show -part (sg i N) (p + 1) (n + e) = -part (sg i M) (p + 1) (n + e) by omega,
        show cx e M s m n p (p + e) + (s p + stp e p p) - (s (p + 1 - e) + stp e p (p + 1 - e)) +
          s (p + 1 - e) = cx e M s m n p (p + e) by omega]
  · rw [tR_pos ⟨hp, by omega, b1, hV⟩,
      tY_neg (fun h => c1 (hY.1 h.2.1)),
      tG_pos ⟨hp, hV, hG.2 (by omega)⟩, zero_sub, neg_neg,
      show cx e M s m n p (p + e) - (M (p + 1) - s (p + 1)) = cx e M s m n p (p + e) by omega]

theorem Heights.step_L (H : Heights e M N s m n) {p : ℤ} (h1 : m + e ≤ p) (h2 : p + 1 < n) :
    tL q M N s m n i p = (tY q M N s m n i p - tG q M s m n i (p - e) : R) := by
  have he := H.he
  have hp' : ((p - e : ℤ) : ZMod e) = p := by push_cast; simp
  have h0 : p - (e : ℤ) + e = p := by ring
  have h0' : p - (e : ℤ) + 1 = p + 1 - e := by ring
  by_cases hp : (p : ZMod e) = i
  swap
  · rw [tL_neg (fun h => hp h.1),
      tY_neg (fun h => hp h.1),
      tG_neg (fun h => hp (hp'.symm.trans h.1)), sub_zero]
  by_cases hV : Val e M s p p
  swap
  · rw [tL_neg (fun h => hV h.2.2.2),
      tY_neg (fun h => hV h.2.1),
      tG_neg (fun h => hV (by have := h.2.2; rwa [h0] at this)), sub_zero]
  have e1 := stp_self he p
  have e2 := stp_succ he p
  have e3 := stp_lt (e := e) (show p - e < p by omega)
  have e5 := stp_lt (e := e) (show p + 1 - e < p by omega)
  have a1 := hV p
  have a2 := hV (p + 1)
  have a1' := hV (p - e)
  have a2' := hV (p + 1 - e)
  have a3 := H.hN p
  have a4 := H.hN (p + 1)
  have a5 := H.hs p
  have a6 := H.hs (p + 1)
  have hT := H.part_sub hp (by omega) ⟨_, .inl rfl, hV⟩
  have hS := H.part_step (n' := n + e) hp (by omega) M
  have hc := H.cx_left (p := p - e) (by omega) (by omega) p
  rw [h0, h0'] at hc
  have b1 : N p = 1 := by omega
  have b2 : s (p - e) = 0 := by omega
  have b3 : M p - s p = 1 := by omega
  have hY : Val e M s p (p + e) ↔ M (p + 1) - s (p + 1) = 0 :=
    ⟨fun h => by have := (H.val_right_iff.1 ⟨h, by omega, by omega⟩).2; omega,
      fun h => (H.val_right_iff.2 ⟨hV, by omega, by omega⟩).1⟩
  have hG : Val e M s (p - e) (p - e + e) ↔ s (p + 1 - e) = 1 := by
    have h3 := H.val_left_iff (p := p - e) (p' := p)
    rw [h0, h0'] at h3
    rw [h0]
    exact ⟨fun h => by have := (h3.2 ⟨h, by omega, by omega⟩).2; omega,
      fun h => (h3.1 ⟨hV, by omega, by omega⟩).1⟩
  have hV' : Val e M s (p - e + e) (p - e + e) := by rwa [h0]
  by_cases c1 : M (p + 1) - s (p + 1) = 0
  · by_cases c2 : s (p + 1 - e) = 1
    · rw [tL_neg (fun h => by have := h.2.2.1; omega),
        tY_pos ⟨hp, hV, hY.2 c1⟩, tG_pos ⟨hp'.trans hp, hG.2 c2, hV'⟩, h0,
        h0', hc, c2]
      rw [show -part (sg i M) (p + 1 - e) (n + e) = -part (sg i N) (p + 1) (n + e) + 1 by
          rw [← h0']; omega,
        show cx e M s m n p p + (M (p + 1 - e) - 1 - stp e p (p + 1 - e)) -
          (M p - s p - stp e p p) - (M (p + 1 - e) - 1) = cx e M s m n p p by omega]
      have h5 := pw_neg_step (R := R) q (cx e M s m n p p) (-part (sg i N) (p + 1) (n + e) + 1)
      rw [add_sub_cancel_right] at h5
      rw [h5]; ring
    · rw [tL_pos ⟨hp, b1, by omega, hV⟩,
        tY_pos ⟨hp, hV, hY.2 c1⟩, tG_neg fun h => c2 (hG.1 h.2.1),
        sub_zero, show s (p + 1 - e) = 0 by omega, add_zero]
  · rw [tL_pos ⟨hp, b1, by omega, hV⟩,
      tY_neg (fun h => c1 (hY.1 h.2.2)),
      tG_pos ⟨hp'.trans hp, hG.2 (by omega), hV'⟩, h0, h0', hc, zero_sub, neg_neg]
    rw [show -part (sg i M) (p + 1 - e) (n + e) = -part (sg i N) (p + 1) (n + e) by
        rw [← h0']; omega,
      show cx e M s m n p p + (M (p + 1 - e) - s (p + 1 - e) - stp e p (p + 1 - e)) -
          (M p - s p - stp e p p) - (M (p + 1 - e) - s (p + 1 - e)) = cx e M s m n p p by omega]

/-- **The two sums are equal.** -/
theorem Heights.sum_eq (H : Heights e M N s m n) (hl : ∀ x < m + 2 * e, s x = 0)
    (hr : ∀ x, n - 2 * e ≤ x → M x = 0) :
    ∑ p ∈ Ico (m + e) (n - 1), (tL q M N s m n i p : R) =
      ∑ p ∈ Ico (m + e) (n - 1), tR q M s m n i p := by
  have he := H.he
  have hle := H.le
  have h1 : ∑ p ∈ Ico (m + e) (n - 1), (tG q M s m n i (p - e) : R) =
      ∑ p ∈ Ico m (n - 1 - e), tG q M s m n i p :=
    sum_nbij' (· - (e : ℤ)) (· + (e : ℤ)) (fun x hx => by
        rw [mem_Ico] at hx; exact mem_Ico.2 (by (try dsimp only); omega))
      (fun x hx => by rw [mem_Ico] at hx; exact mem_Ico.2 (by (try dsimp only); omega))
      (fun x _ => by ring) (fun x _ => by ring) (fun x _ => rfl)
  have h2 : ∑ p ∈ Ico m (m + e), (tG q M s m n i p : R) = 0 := sum_eq_zero fun p hp => by
    rw [mem_Ico] at hp
    refine tG_neg fun h => ?_
    have h3 := (h.2.1 (p + 1)).1
    rw [stp_succ he, hl _ (by omega)] at h3
    omega
  have h3 : ∑ p ∈ Ico (n - 1 - (e : ℤ)) (n - 1), (tG q M s m n i p : R) = 0 :=
    sum_eq_zero fun p hp => by
      rw [mem_Ico] at hp
      refine tG_neg fun h => ?_
      have h3 := h.2.1 (p + 1)
      rw [stp_succ he, stp_lt (by omega), hr _ (by omega)] at h3
      omega
  have h4 : ∑ p ∈ Ico (m + e) (n - 1), (tG q M s m n i (p - e) : R) =
      ∑ p ∈ Ico (m + e) (n - 1), tG q M s m n i p := by
    have h7 : ∀ a b c : ℤ, a ≤ b → b ≤ c → ∑ p ∈ Ico a b, (tG q M s m n i p : R) +
        ∑ p ∈ Ico b c, tG q M s m n i p = ∑ p ∈ Ico a c, tG q M s m n i p := fun a b c h h' => by
      rw [← Ico_union_Ico_eq_Ico h h', sum_union (Ico_disjoint_Ico_consecutive a b c)]
    have h5 := h7 m (m + e) (n - 1) (by omega) (by omega)
    have h6 := h7 m (n - 1 - e) (n - 1) (by omega) (by omega)
    rw [h2, zero_add] at h5
    rw [h3, add_zero] at h6
    rw [h1, h5, h6]
  rw [sum_congr rfl fun p hp => H.step_L (mem_Ico.1 hp).1 (by have := (mem_Ico.1 hp).2; omega),
    sum_congr rfl fun p hp => H.step_R (mem_Ico.1 hp).1 (by have := (mem_Ico.1 hp).2; omega),
    sum_sub_distrib, sum_sub_distrib, h4]

end

end MisraMiwa.Ribbon
