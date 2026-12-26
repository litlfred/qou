import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel
import Mathlib.Tactic.LinearCombination

/-!
# `QOU.PreTranscription.T2FureyMonomialOperators` — signed-monomial operators on `R^(2^n)`

Engine for the Furey uploads (arXiv 2210.10126, 2409.17948, 2607.18450).  `ℂ`, `ℍ`, `𝕆` are
`ℤ₂ⁿ`-graded twisted group algebras (Albuquerque–Majid, cited in 2607.18450): `e_a e_b = ± e_{a⊕b}`.
Hence every product of left/right multiplications by basis units is a *signed monomial operator*
`e_b ↦ (−1)^{s(b)} e_{b ⊕ m}` on `R^(2^n)`.  This file gives

* `Mono n` (mask `m`, sign function `s`), its action `Mono.act` on `Fin (2^n) → R` for any
  commutative ring `R`, composition `Mono.comp` with `act_comp`;
* integer combinations `Combo n := List (ℤ × Mono n)` with `Combo.act`, `Combo.comp`, `act_comp`;
* a decidable zero test `Combo.IsZero` (checked by `decide`) with `act_eq_zero_of_isZero`;
* the Frobenius pairing `Combo.pair` (decidable, in `ℤ`) and the extraction lemma
  `pair_extract`: if `Σ_k r_k · act(G_k) = 0` then `Σ_k r_k · pair(H, G_k) = 0`.

Ring-first: every statement is over an arbitrary `CommRing R`; the finite data are checked over
`ℤ`/`Bool` by `decide`.  No `Matrix`, no field.
-/

namespace QOU.PreTranscription.T2FureyMonomialOperators

open Finset

variable {n : ℕ}

/-- xor on `Fin (2^n)`. -/
def fx (a b : Fin (2 ^ n)) : Fin (2 ^ n) := ⟨a.val ^^^ b.val, Nat.xor_lt_two_pow a.isLt b.isLt⟩

theorem fx_assoc (a b c : Fin (2 ^ n)) : fx (fx a b) c = fx a (fx b c) :=
  Fin.ext (Nat.xor_assoc _ _ _)

theorem fx_comm (a b : Fin (2 ^ n)) : fx a b = fx b a := Fin.ext (Nat.xor_comm _ _)

theorem fx_cancel (a b : Fin (2 ^ n)) : fx (fx a b) b = a :=
  Fin.ext (by simp [fx, Nat.xor_assoc, Nat.xor_self])

theorem fx_cancel_left (a b : Fin (2 ^ n)) : fx a (fx a b) = b := by
  rw [fx_comm a (fx a b), fx_comm a b, fx_cancel]

theorem fx_inj {a b c : Fin (2 ^ n)} : fx a b = fx a c ↔ b = c := by
  constructor
  · intro h; have := congrArg (fx a) h; rwa [fx_cancel_left, fx_cancel_left] at this
  · rintro rfl; rfl

/-- `±1` in a ring from a sign bit. -/
def sg {R : Type*} [Ring R] (s : Bool) : R := if s then -1 else 1

theorem sg_xor {R : Type*} [CommRing R] (a b : Bool) : (sg (xor a b) : R) = sg a * sg b := by
  cases a <;> cases b <;> simp [sg]

theorem sg_mul_self {R : Type*} [CommRing R] (a : Bool) : (sg a : R) * sg a = 1 := by
  cases a <;> simp [sg]

theorem sg_int_cast {R : Type*} [CommRing R] (a : Bool) : ((sg a : ℤ) : R) = sg a := by
  cases a <;> simp [sg]

/-- A signed monomial operator `e_b ↦ (−1)^{sgn b} e_{b ⊕ mask}`. -/
structure Mono (n : ℕ) where
  mask : Fin (2 ^ n)
  sgn : Fin (2 ^ n) → Bool

namespace Mono

instance : DecidableEq (Mono n) := fun M N =>
  decidable_of_iff (M.mask = N.mask ∧ ∀ b, M.sgn b = N.sgn b)
    (by
      cases M; cases N
      constructor
      · rintro ⟨h1, h2⟩; simp only at h1 h2; subst h1; congr; funext b; exact h2 b
      · intro h; cases h; exact ⟨rfl, fun _ => rfl⟩)

/-- Action on coordinate vectors: `(M v)_c = (−1)^{s(c⊕m)} v_{c⊕m}`. -/
def act {R : Type*} [CommRing R] (M : Mono n) (v : Fin (2 ^ n) → R) : Fin (2 ^ n) → R :=
  fun c => sg (M.sgn (fx c M.mask)) * v (fx c M.mask)

/-- Composition `M₁ ∘ M₂`. -/
def comp (M₁ M₂ : Mono n) : Mono n :=
  ⟨fx M₁.mask M₂.mask, fun b => xor (M₂.sgn b) (M₁.sgn (fx b M₂.mask))⟩

/-- Overall sign flip. -/
def neg (M : Mono n) : Mono n := ⟨M.mask, fun b => !M.sgn b⟩

/-- Identity. -/
def one : Mono n := ⟨⟨0, Nat.two_pow_pos n⟩, fun _ => false⟩

theorem act_comp {R : Type*} [CommRing R] (M₁ M₂ : Mono n) (v : Fin (2 ^ n) → R) :
    act (comp M₁ M₂) v = act M₁ (act M₂ v) := by
  funext c
  simp only [act, comp]
  have h1 : fx c (fx M₁.mask M₂.mask) = fx (fx c M₁.mask) M₂.mask := (fx_assoc _ _ _).symm
  have h2 : fx (fx (fx c M₁.mask) M₂.mask) M₂.mask = fx c M₁.mask := fx_cancel _ _
  rw [h1, sg_xor, h2]; ring

theorem act_neg {R : Type*} [CommRing R] (M : Mono n) (v : Fin (2 ^ n) → R) :
    act (neg M) v = - act M v := by
  funext c; simp only [act, neg, Pi.neg_apply]; cases M.sgn (fx c M.mask) <;> simp [sg]

theorem act_one {R : Type*} [CommRing R] (v : Fin (2 ^ n) → R) : act (one : Mono n) v = v := by
  funext c
  have : fx c (one : Mono n).mask = c := Fin.ext (by simp [fx, one])
  simp only [act]; rw [this]; simp [sg, one]

/-- Frobenius pairing of two monomials, in `ℤ`: `Σ_b [m = m'] (−1)^{s b + s' b}`. -/
def pair (M M' : Mono n) : ℤ :=
  if M.mask = M'.mask then ∑ b : Fin (2 ^ n), sg (xor (M.sgn b) (M'.sgn b)) else 0

/-- Trace in `ℤ`. -/
def tr (M : Mono n) : ℤ :=
  if M.mask.val = 0 then ∑ b : Fin (2 ^ n), sg (M.sgn b) else 0

end Mono

/-- Integer combinations of monomials. -/
abbrev Combo (n : ℕ) := List (ℤ × Mono n)

namespace Combo

def act {R : Type*} [CommRing R] (l : Combo n) (v : Fin (2 ^ n) → R) : Fin (2 ^ n) → R :=
  fun c => (l.map fun p => ((p.1 : ℤ) : R) * Mono.act p.2 v c).sum

theorem act_nil {R : Type*} [CommRing R] (v : Fin (2 ^ n) → R) (c : Fin (2 ^ n)) :
    act ([] : Combo n) v c = 0 := rfl

theorem act_cons {R : Type*} [CommRing R] (p : ℤ × Mono n) (l : Combo n)
    (v : Fin (2 ^ n) → R) (c : Fin (2 ^ n)) :
    act (p :: l) v c = ((p.1 : ℤ) : R) * Mono.act p.2 v c + act l v c := by
  simp [act]

theorem act_lin {R : Type*} [CommRing R] (l : Combo n) (r s : R) (v w : Fin (2 ^ n) → R)
    (c : Fin (2 ^ n)) :
    act l (fun d => r * v d + s * w d) c = r * act l v c + s * act l w c := by
  induction l with
  | nil => simp [act_nil]
  | cons p l ih =>
    rw [act_cons, act_cons, act_cons, ih]; simp only [Mono.act]; ring

theorem act_finsum {R : Type*} [CommRing R] {ι : Type*} [DecidableEq ι] (s : Finset ι) (l : Combo n)
    (r : ι → R) (f : ι → Fin (2 ^ n) → R) (c : Fin (2 ^ n)) :
    act l (fun d => ∑ i ∈ s, r i * f i d) c = ∑ i ∈ s, r i * act l (f i) c := by
  induction s using Finset.induction_on with
  | empty =>
    simp only [Finset.sum_empty]
    have := act_lin l 0 0 (fun _ => (0 : R)) (fun _ => 0) c
    simpa using this
  | insert a s ha ih =>
    simp only [Finset.sum_insert ha]
    have := act_lin l (r a) 1 (f a) (fun d => ∑ i ∈ s, r i * f i d) c
    simp only [one_mul] at this
    rw [this, ih]

theorem act_append {R : Type*} [CommRing R] (l₁ l₂ : Combo n) (v : Fin (2 ^ n) → R)
    (c : Fin (2 ^ n)) : act (l₁ ++ l₂) v c = act l₁ v c + act l₂ v c := by
  simp [act, List.map_append, List.sum_append]

/-- Scalar multiple. -/
def smul (z : ℤ) (l : Combo n) : Combo n := l.map fun p => (z * p.1, p.2)

theorem act_smul {R : Type*} [CommRing R] (z : ℤ) (l : Combo n) (v : Fin (2 ^ n) → R)
    (c : Fin (2 ^ n)) : act (smul z l) v c = ((z : ℤ) : R) * act l v c := by
  induction l with
  | nil => simp [smul, act_nil]
  | cons p l ih =>
    simp only [smul, List.map_cons] at ih ⊢
    rw [act_cons, act_cons, ih]; push_cast; ring

/-- Difference. -/
def sub (l₁ l₂ : Combo n) : Combo n := l₁ ++ smul (-1) l₂

theorem act_sub {R : Type*} [CommRing R] (l₁ l₂ : Combo n) (v : Fin (2 ^ n) → R)
    (c : Fin (2 ^ n)) : act (sub l₁ l₂) v c = act l₁ v c - act l₂ v c := by
  rw [sub, act_append, act_smul]; push_cast; ring

/-- Composition of combinations. -/
def comp (l₁ l₂ : Combo n) : Combo n :=
  l₁.flatMap fun p => l₂.map fun q => (p.1 * q.1, Mono.comp p.2 q.2)

theorem act_map_comp {R : Type*} [CommRing R] (p : ℤ × Mono n) (l₂ : Combo n)
    (v : Fin (2 ^ n) → R) : ∀ c, act (l₂.map fun q => (p.1 * q.1, Mono.comp p.2 q.2)) v c =
      ((p.1 : ℤ) : R) * Mono.act p.2 (act l₂ v) c := by
  induction l₂ with
  | nil => intro c; simp [act_nil, Mono.act]
  | cons q l₂ ih2 =>
    intro c
    simp only [List.map_cons]
    rw [act_cons, ih2, Mono.act_comp]
    simp only [Mono.act, act_cons]
    push_cast; ring

theorem act_comp {R : Type*} [CommRing R] (l₁ l₂ : Combo n) (v : Fin (2 ^ n) → R)
    (c : Fin (2 ^ n)) : act (comp l₁ l₂) v c = act l₁ (act l₂ v) c := by
  induction l₁ with
  | nil => simp [comp, act_nil]
  | cons p l₁ ih =>
    simp only [comp, List.flatMap_cons] at ih ⊢
    rw [act_append, ih, act_cons, act_map_comp]

/-- Commutator `l₁ l₂ − l₂ l₁`. -/
def bracket (l₁ l₂ : Combo n) : Combo n := sub (comp l₁ l₂) (comp l₂ l₁)

/-- Integer matrix entry `⟨e_c, l e_b⟩`. -/
def entry (l : Combo n) (c b : Fin (2 ^ n)) : ℤ :=
  (l.map fun p => if fx b p.2.mask = c then p.1 * sg (p.2.sgn b) else 0).sum

/-- Decidable zero test: for every source `b` and every term `k`, the terms of `l` sharing
`k`'s mask cancel on `e_b`. -/
def IsZero (l : Combo n) : Prop :=
  ∀ b : Fin (2 ^ n), ∀ p ∈ l,
    (l.map fun q => if q.2.mask = p.2.mask then q.1 * sg (q.2.sgn b) else 0).sum = 0

instance (l : Combo n) : Decidable (IsZero l) := by unfold IsZero; infer_instance

theorem entry_eq_zero_of_isZero {l : Combo n} (h : IsZero l) (c b : Fin (2 ^ n)) :
    entry l c b = 0 := by
  by_cases hex : ∃ p ∈ l, fx b p.2.mask = c
  · obtain ⟨p, hp, hpc⟩ := hex
    have := h b p hp
    rw [← this, entry]
    congr 1
    apply List.map_congr_left
    intro q _
    have : (fx b q.2.mask = c) ↔ q.2.mask = p.2.mask := by rw [← hpc]; exact fx_inj
    by_cases hq : q.2.mask = p.2.mask
    · rw [if_pos (this.2 hq), if_pos hq]
    · rw [if_neg (fun h' => hq (this.1 h')), if_neg hq]
  · push_neg at hex
    rw [entry]
    apply List.sum_eq_zero
    intro x hx
    obtain ⟨q, hq, rfl⟩ := List.mem_map.1 hx
    rw [if_neg (hex q hq)]

/-- The action is the integer matrix `entry`. -/
theorem act_eq_sum_entry {R : Type*} [CommRing R] (l : Combo n) (v : Fin (2 ^ n) → R)
    (c : Fin (2 ^ n)) : act l v c = ∑ b, ((entry l c b : ℤ) : R) * v b := by
  induction l with
  | nil => simp [act_nil, entry]
  | cons p l ih =>
    rw [act_cons, ih]
    simp only [entry, List.map_cons, List.sum_cons, Int.cast_add, add_mul, sum_add_distrib]
    congr 1
    simp only [Mono.act]
    rw [Finset.sum_eq_single (fx c p.2.mask)]
    · rw [if_pos (fx_cancel c p.2.mask)]; push_cast; rw [sg_int_cast]; ring
    · intro b _ hb
      rw [if_neg]; · simp
      intro h; apply hb; rw [← h, fx_cancel]
    · simp

theorem act_eq_zero_of_isZero {R : Type*} [CommRing R] {l : Combo n} (h : IsZero l)
    (v : Fin (2 ^ n) → R) (c : Fin (2 ^ n)) : act l v c = 0 := by
  rw [act_eq_sum_entry]; simp [entry_eq_zero_of_isZero h]

/-- Two combinations act equally when their difference passes the zero test. -/
theorem act_eq_of_isZero_sub {R : Type*} [CommRing R] {l₁ l₂ : Combo n} (h : IsZero (sub l₁ l₂))
    (v : Fin (2 ^ n) → R) (c : Fin (2 ^ n)) : act l₁ v c = act l₂ v c := by
  have := act_eq_zero_of_isZero h v c
  rw [act_sub] at this; exact sub_eq_zero.1 this

/-- Pairing of combinations (bilinear extension of `Mono.pair`). -/
def pair (l l' : Combo n) : ℤ :=
  (l.map fun p => (l'.map fun q => p.1 * q.1 * Mono.pair p.2 q.2).sum).sum

/-- Trace. -/
def tr (l : Combo n) : ℤ := (l.map fun p => p.1 * Mono.tr p.2).sum

/-- Basis vector. -/
def δ {R : Type*} [CommRing R] (b : Fin (2 ^ n)) : Fin (2 ^ n) → R :=
  fun c => if c = b then 1 else 0

theorem entry_eq_act {R : Type*} [CommRing R] (l : Combo n) (c b : Fin (2 ^ n)) :
    ((entry l c b : ℤ) : R) = act l (δ b) c := by
  rw [act_eq_sum_entry, Finset.sum_eq_single b]
  · simp [δ]
  · intro b' _ hb'; simp [δ, hb']
  · simp

theorem mono_entry (M : Mono n) (c b : Fin (2 ^ n)) :
    entry [(1, M)] c b = if fx b M.mask = c then sg (M.sgn b) else 0 := by
  simp [entry]

theorem mono_pair_eq (M M' : Mono n) :
    Mono.pair M M' = ∑ c, ∑ b, entry [(1, M)] c b * entry [(1, M')] c b := by
  rw [Finset.sum_comm]
  simp only [mono_entry]
  unfold Mono.pair
  split_ifs with hm
  · apply Finset.sum_congr rfl; intro b _
    rw [Finset.sum_eq_single (fx b M.mask)]
    · rw [if_pos rfl, hm, if_pos rfl, ← sg_xor]
    · intro c _ hc; rw [if_neg (Ne.symm hc)]; simp
    · simp
  · symm; apply Finset.sum_eq_zero; intro b _
    apply Finset.sum_eq_zero; intro c _
    by_cases h1 : fx b M.mask = c
    · rw [if_pos h1, if_neg]; · simp
      intro h2; apply hm; rw [← h2] at h1; exact fx_inj.1 h1
    · rw [if_neg h1]; simp

theorem entry_cons (p : ℤ × Mono n) (l : Combo n) (c b : Fin (2 ^ n)) :
    entry (p :: l) c b = p.1 * entry [(1, p.2)] c b + entry l c b := by
  simp only [entry, List.map_cons, List.sum_cons, List.map_nil, List.sum_nil, add_zero]
  split_ifs <;> ring

theorem pair_eq_sum (l l' : Combo n) :
    pair l l' = ∑ c, ∑ b, entry l c b * entry l' c b := by
  induction l with
  | nil => simp [pair, entry]
  | cons p l ih =>
    simp only [pair, List.map_cons, List.sum_cons] at ih ⊢
    rw [ih]
    have e1 : ∀ c b, entry (p :: l) c b = p.1 * entry [(1, p.2)] c b + entry l c b :=
      fun c b => entry_cons p l c b
    simp only [e1, add_mul, Finset.sum_add_distrib]
    congr 1
    have key : ∀ l' : Combo n, (l'.map fun q => p.1 * q.1 * Mono.pair p.2 q.2).sum =
        ∑ c, ∑ b, p.1 * entry [(1, p.2)] c b * entry l' c b := by
      intro l'
      induction l' with
      | nil => simp [entry]
      | cons q l' ih2 =>
        rw [List.map_cons, List.sum_cons, ih2, mono_pair_eq]
        have e2 : ∀ c b, entry (q :: l') c b = q.1 * entry [(1, q.2)] c b + entry l' c b :=
          fun c b => entry_cons q l' c b
        simp only [e2, mul_add, Finset.sum_add_distrib, Finset.mul_sum]
        congr 1
        apply Finset.sum_congr rfl; intro c _
        apply Finset.sum_congr rfl; intro b _; ring
    exact key l'

/-- **Extraction.**  If `Σ_k r_k · act(G_k) = 0` as an operator, then the pairing with any
test combination `H` gives the linear relation `Σ_k r_k · pair(H, G_k) = 0` in `R`. -/
theorem pair_extract {R : Type*} [CommRing R] {K : ℕ} (G : Fin K → Combo n) (r : Fin K → R)
    (h : ∀ (v : Fin (2 ^ n) → R) (c : Fin (2 ^ n)), ∑ k, r k * act (G k) v c = 0) (H : Combo n) :
    ∑ k, r k * ((pair H (G k) : ℤ) : R) = 0 := by
  have key : ∀ k, ((pair H (G k) : ℤ) : R) =
      ∑ c, ∑ b, ((entry H c b : ℤ) : R) * act (G k) (δ b) c := by
    intro k; rw [pair_eq_sum]; push_cast; simp only [entry_eq_act]
  simp only [key, Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_eq_zero; intro c _
  rw [Finset.sum_comm]
  apply Finset.sum_eq_zero; intro b _
  have hb := h (δ b) c
  calc ∑ k, r k * (((entry H c b : ℤ) : R) * act (G k) (δ b) c)
      = ((entry H c b : ℤ) : R) * ∑ k, r k * act (G k) (δ b) c := by
        rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intro k _; ring
    _ = 0 := by rw [hb, mul_zero]

/-! ## Linear combinations, operators `Σ c_k G_k`, sandwiches and the stage criterion -/

/-- `Σ_j w_j F_j` as a combination. -/
def lin {J : ℕ} (w : Fin J → ℤ) (F : Fin J → Combo n) : Combo n :=
  (List.finRange J).flatMap fun j => smul (w j) (F j)

theorem act_flatMap {R : Type*} [CommRing R] {α : Type*} (l : List α) (f : α → Combo n)
    (v : Fin (2 ^ n) → R) (c : Fin (2 ^ n)) :
    act (l.flatMap f) v c = (l.map fun a => act (f a) v c).sum := by
  induction l with
  | nil => simp [act_nil]
  | cons a l ih => rw [List.flatMap_cons, act_append, ih]; simp

theorem act_linComb {R : Type*} [CommRing R] {J : ℕ} (w : Fin J → ℤ) (F : Fin J → Combo n)
    (v : Fin (2 ^ n) → R) (c : Fin (2 ^ n)) :
    act (lin w F) v c = ∑ j, ((w j : ℤ) : R) * act (F j) v c := by
  rw [lin, act_flatMap, Fin.sum_univ_def]
  congr 1; apply List.map_congr_left; intro j _; rw [act_smul]

/-- The operator `X = Σ_k c_k · G_k` for `c : Fin K → R`. -/
def opOf {R : Type*} [CommRing R] {K : ℕ} (F : Fin K → Combo n) (c : Fin K → R)
    (v : Fin (2 ^ n) → R) : Fin (2 ^ n) → R :=
  fun d => ∑ k, c k * act (F k) v d

/-- `A F B − C F D`. -/
def sandwich (A B C D F : Combo n) : Combo n := sub (comp A (comp F B)) (comp C (comp F D))

theorem act_sandwich {R : Type*} [CommRing R] (A B C D F : Combo n) (v : Fin (2 ^ n) → R)
    (d : Fin (2 ^ n)) :
    act (sandwich A B C D F) v d = act A (act F (act B v)) d - act C (act F (act D v)) d := by
  rw [sandwich, act_sub]
  have e1 : act (comp A (comp F B)) v d = act A (act F (act B v)) d := by
    rw [act_comp]; congr 1; funext e; rw [act_comp]
  have e2 : act (comp C (comp F D)) v d = act C (act F (act D v)) d := by
    rw [act_comp]; congr 1; funext e; rw [act_comp]
  rw [e1, e2]

theorem sandwich_opOf {R : Type*} [CommRing R] {K : ℕ} (A B C D : Combo n) (F : Fin K → Combo n)
    (c : Fin K → R) (v : Fin (2 ^ n) → R) (d : Fin (2 ^ n)) :
    act A (opOf F c (act B v)) d - act C (opOf F c (act D v)) d =
      ∑ k, c k * act (sandwich A B C D (F k)) v d := by
  have e : ∀ (Z : Combo n) (u : Fin (2 ^ n) → R),
      act Z (opOf F c u) d = ∑ k, c k * act Z (act (F k) u) d :=
    fun Z u => act_finsum Finset.univ Z c (fun k => act (F k) u) d
  rw [e, e, ← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl; intro k _; rw [act_sandwich]; ring

/-- **Diagonal criterion.**  If the `E_k` are pairwise orthogonal with square-norm `N` and `N` is
regular in `R`, then `Σ_k c_k E_k = 0` iff all `c_k = 0`. -/
theorem diag_criterion {R : Type*} [CommRing R] {J : ℕ} (E : Fin J → Combo n) (N : Fin J → ℤ)
    (horth : ∀ j j', pair (E j) (E j') = if j = j' then N j else 0)
    (hN : ∀ j, ∀ x : R, (N j : R) * x = 0 → x = 0) (b : Fin J → R) :
    (∀ v d, ∑ j, b j * act (E j) v d = 0) ↔ ∀ j, b j = 0 := by
  constructor
  · intro h j
    have := pair_extract E b h (E j)
    simp only [horth] at this
    rw [Finset.sum_eq_single j] at this
    · apply hN j; simpa [mul_comm] using this
    · intro k _ hk; rw [if_neg (Ne.symm hk)]; simp
    · simp
  · intro h v d; simp [h]

theorem act_congr_of_isZero {R : Type*} [CommRing R] {l₁ l₂ : Combo n} (h : IsZero (sub l₁ l₂)) :
    act l₁ = (act l₂ : (Fin (2 ^ n) → R) → Fin (2 ^ n) → R) := by
  funext v d; exact act_eq_of_isZero_sub h v d

/-- **Stage criterion** (one step of a symmetry-breaking cascade).  Let `X = Σ_k c_k F_k` and let the
condition be `A X B − C X D = 0`.  Suppose `2F_k = Σ_i Mn_{ki} N_i + Σ_j Mc_{kj} C_j` (adapted basis),
every `N_i` satisfies the condition, and the images of the `C_j` are orthogonal with norm `N`.
If `2` and `N` are regular, the condition holds iff `Σ_k c_k Mc_{kj} = 0` for all `j`. -/
theorem stage_iff {R : Type*} [CommRing R] {K I J : ℕ} (A B C D : Combo n) (F : Fin K → Combo n)
    (Nf : Fin I → Combo n) (Cf : Fin J → Combo n) (Mn : Fin K → Fin I → ℤ)
    (Mc : Fin K → Fin J → ℤ) (N : Fin J → ℤ)
    (hchange : ∀ k, IsZero (sub (smul 2 (F k)) (lin (Mn k) Nf ++ lin (Mc k) Cf)))
    (hker : ∀ i, IsZero (sandwich A B C D (Nf i)))
    (horth : ∀ j j', pair (sandwich A B C D (Cf j)) (sandwich A B C D (Cf j')) =
      if j = j' then N j else 0)
    (h2 : ∀ x : R, 2 * x = 0 → x = 0) (hN : ∀ j, ∀ x : R, (N j : R) * x = 0 → x = 0)
    (c : Fin K → R) :
    (∀ v d, act A (opOf F c (act B v)) d - act C (opOf F c (act D v)) d = 0) ↔
      ∀ j, ∑ k, c k * ((Mc k j : ℤ) : R) = 0 := by
  have key : ∀ v d, 2 * (act A (opOf F c (act B v)) d - act C (opOf F c (act D v)) d) =
      ∑ j, (∑ k, c k * ((Mc k j : ℤ) : R)) * act (sandwich A B C D (Cf j)) v d := by
    intro v d
    rw [sandwich_opOf, Finset.mul_sum]
    have hk : ∀ k, 2 * (c k * act (sandwich A B C D (F k)) v d) =
        c k * (∑ j, ((Mc k j : ℤ) : R) * act (sandwich A B C D (Cf j)) v d) := by
      intro k
      have e := act_sandwich A B C D (F k) v d
      have e2 := act_sandwich A B C D (smul 2 (F k)) v d
      rw [act_congr_of_isZero (hchange k)] at e2
      have hs : ∀ w : Fin (2 ^ n) → R, ∀ x,
          act (smul 2 (F k)) w x = 2 * act (F k) w x := by
        intro w x; rw [act_smul]; norm_num
      have hl : ∀ w : Fin (2 ^ n) → R, ∀ x, act (lin (Mn k) Nf ++ lin (Mc k) Cf) w x =
          (∑ i, ((Mn k i : ℤ) : R) * act (Nf i) w x) + ∑ j, ((Mc k j : ℤ) : R) * act (Cf j) w x := by
        intro w x; rw [act_append, act_linComb, act_linComb]
      -- evaluate the sandwich of the adapted expansion
      have hsand : act (sandwich A B C D (smul 2 (F k))) v d =
          ∑ j, ((Mc k j : ℤ) : R) * act (sandwich A B C D (Cf j)) v d := by
        rw [act_sandwich]
        have eB : (fun x => act (smul 2 (F k)) (act B v) x) =
            fun x => (∑ i, ((Mn k i : ℤ) : R) * act (Nf i) (act B v) x) +
              ∑ j, ((Mc k j : ℤ) : R) * act (Cf j) (act B v) x := by
          funext x; rw [act_congr_of_isZero (hchange k), hl]
        have eD : (fun x => act (smul 2 (F k)) (act D v) x) =
            fun x => (∑ i, ((Mn k i : ℤ) : R) * act (Nf i) (act D v) x) +
              ∑ j, ((Mc k j : ℤ) : R) * act (Cf j) (act D v) x := by
          funext x; rw [act_congr_of_isZero (hchange k), hl]
        have eB' : act (smul 2 (F k)) (act B v) = _ := eB
        have eD' : act (smul 2 (F k)) (act D v) = _ := eD
        rw [eB', eD']
        have split : ∀ (Z : Combo n) (f g : Fin (2 ^ n) → R),
            act Z (fun x => f x + g x) d = act Z f d + act Z g d := by
          intro Z f g; have := act_lin Z 1 1 f g d; simpa using this
        rw [split, split]
        have fs : ∀ (Z : Combo n) {L : ℕ} (w : Fin L → ℤ) (G : Fin L → Combo n) (u : Fin (2 ^ n) → R),
            act Z (fun x => ∑ i, ((w i : ℤ) : R) * act (G i) u x) d =
              ∑ i, ((w i : ℤ) : R) * act Z (act (G i) u) d := by
          intro Z L w G u; exact act_finsum Finset.univ Z _ _ d
        rw [fs, fs, fs, fs]
        have hk0 : ∀ i, act A (act (Nf i) (act B v)) d - act C (act (Nf i) (act D v)) d = 0 := by
          intro i; rw [← act_sandwich]; exact act_eq_zero_of_isZero (hker i) v d
        have : ∀ j, act A (act (Cf j) (act B v)) d - act C (act (Cf j) (act D v)) d =
            act (sandwich A B C D (Cf j)) v d := fun j => (act_sandwich A B C D (Cf j) v d).symm
        calc (∑ i, ((Mn k i : ℤ) : R) * act A (act (Nf i) (act B v)) d +
                ∑ j, ((Mc k j : ℤ) : R) * act A (act (Cf j) (act B v)) d) -
              (∑ i, ((Mn k i : ℤ) : R) * act C (act (Nf i) (act D v)) d +
                ∑ j, ((Mc k j : ℤ) : R) * act C (act (Cf j) (act D v)) d)
            = (∑ i, ((Mn k i : ℤ) : R) * (act A (act (Nf i) (act B v)) d -
                  act C (act (Nf i) (act D v)) d)) +
              ∑ j, ((Mc k j : ℤ) : R) * (act A (act (Cf j) (act B v)) d -
                  act C (act (Cf j) (act D v)) d) := by
              simp only [mul_sub, Finset.sum_sub_distrib]; ring
          _ = ∑ j, ((Mc k j : ℤ) : R) * act (sandwich A B C D (Cf j)) v d := by
              simp only [hk0, mul_zero, Finset.sum_const_zero, zero_add, this]
      have h2s : act (sandwich A B C D (smul 2 (F k))) v d =
          2 * act (sandwich A B C D (F k)) v d := by
        rw [act_sandwich, act_sandwich]
        have : act (smul 2 (F k)) (act B v) = fun x => 2 * act (F k) (act B v) x := by
          funext x; exact hs _ x
        have h' : act (smul 2 (F k)) (act D v) = fun x => 2 * act (F k) (act D v) x := by
          funext x; exact hs _ x
        rw [this, h']
        have m1 := act_lin A 2 0 (act (F k) (act B v)) (fun _ => 0) d
        have m2 := act_lin C 2 0 (act (F k) (act D v)) (fun _ => 0) d
        simp only [zero_mul, add_zero] at m1 m2
        rw [m1, m2]; ring
      rw [mul_left_comm, ← h2s, hsand]
    simp only [hk, Finset.mul_sum]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl; intro j _
    rw [Finset.sum_mul]
    apply Finset.sum_congr rfl; intro k _; ring
  have hdiag := diag_criterion (fun j => sandwich A B C D (Cf j)) N horth hN
    (fun j => ∑ k, c k * ((Mc k j : ℤ) : R))
  constructor
  · intro h
    apply hdiag.1
    intro v d; rw [← key, h v d, mul_zero]
  · intro h v d
    apply h2
    rw [key]; simp [h]

/-! ## Boolean checkers (evaluated by `decide +kernel`) and their soundness -/

/-- `±1 : ℤ`. -/
def sgZ (s : Bool) : ℤ := if s then -1 else 1

theorem sgZ_eq (s : Bool) : sgZ s = sg s := by cases s <;> rfl

/-- Boolean zero test. -/
def isZeroB (l : Combo n) : Bool :=
  (List.finRange (2 ^ n)).all fun b => l.all fun p =>
    (l.map fun q => if q.2.mask == p.2.mask then q.1 * sgZ (q.2.sgn b) else 0).sum == 0

theorem isZero_of_B {l : Combo n} (h : isZeroB l = true) : IsZero l := by
  intro b p hp
  simp only [isZeroB, List.all_eq_true, List.mem_finRange, true_implies, beq_iff_eq] at h
  have := h b p hp
  calc _ = (l.map fun q => if q.2.mask = p.2.mask then q.1 * sgZ (q.2.sgn b) else 0).sum := by
        simp only [sgZ_eq]
    _ = 0 := this

/-- Boolean pairing of monomials (list sum). -/
def pairB (M M' : Mono n) : ℤ :=
  if M.mask == M'.mask then ((List.finRange (2 ^ n)).map fun b => sgZ (xor (M.sgn b) (M'.sgn b))).sum
  else 0

theorem pairB_eq (M M' : Mono n) : pairB M M' = Mono.pair M M' := by
  unfold pairB Mono.pair
  by_cases h : M.mask = M'.mask
  · rw [if_pos (beq_iff_eq.2 h), if_pos h, Fin.sum_univ_def]
    simp only [sgZ_eq]
  · rw [if_neg (fun h' => h (beq_iff_eq.1 h')), if_neg h]

/-- Boolean pairing of combinations. -/
def pairCB (l l' : Combo n) : ℤ :=
  (l.map fun p => (l'.map fun q => p.1 * q.1 * pairB p.2 q.2).sum).sum

theorem pairCB_eq (l l' : Combo n) : pairCB l l' = pair l l' := by
  unfold pairCB pair
  congr 1; apply List.map_congr_left; intro p _
  congr 1; apply List.map_congr_left; intro q _
  rw [pairB_eq]

/-- Boolean orthogonality of a finite family with common norm `N`. -/
def orthB {J : ℕ} (E : Fin J → Combo n) (N : Fin J → ℤ) : Bool :=
  (List.finRange J).all fun j => (List.finRange J).all fun j' =>
    pairCB (E j) (E j') == if j == j' then N j else 0

theorem orth_of_B {J : ℕ} {E : Fin J → Combo n} {N : Fin J → ℤ} (h : orthB E N = true) :
    ∀ j j', pair (E j) (E j') = if j = j' then N j else 0 := by
  intro j j'
  simp only [orthB, List.all_eq_true, List.mem_finRange, true_implies, beq_iff_eq] at h
  have := h j j'
  rw [← pairCB_eq, this]

/-- **Stage criterion, adapted form.**  `X = Σ_i a_i N_i + Σ_j b_j C_j`; condition
`A X B − C X D = 0`.  If every `N_i` satisfies it and the images of the `C_j` are orthogonal of
norm `N` (regular), the condition holds iff all `b_j = 0`. -/
theorem stage_adapted {R : Type*} [CommRing R] {I J : ℕ} (A B C D : Combo n)
    (Nf : Fin I → Combo n) (Cf : Fin J → Combo n) (N : Fin J → ℤ)
    (hker : ∀ i, IsZero (sandwich A B C D (Nf i)))
    (horth : ∀ j j', pair (sandwich A B C D (Cf j)) (sandwich A B C D (Cf j')) =
      if j = j' then N j else 0)
    (hN : ∀ j, ∀ x : R, (N j : R) * x = 0 → x = 0) (a : Fin I → R) (b : Fin J → R) :
    (∀ v d, act A (fun e => opOf Nf a (act B v) e + opOf Cf b (act B v) e) d -
        act C (fun e => opOf Nf a (act D v) e + opOf Cf b (act D v) e) d = 0) ↔ ∀ j, b j = 0 := by
  have split : ∀ (Z : Combo n) (f g : Fin (2 ^ n) → R) d,
      act Z (fun x => f x + g x) d = act Z f d + act Z g d := by
    intro Z f g d; have := act_lin Z 1 1 f g d; simpa using this
  have key : ∀ v d, act A (fun e => opOf Nf a (act B v) e + opOf Cf b (act B v) e) d -
      act C (fun e => opOf Nf a (act D v) e + opOf Cf b (act D v) e) d =
      ∑ j, b j * act (sandwich A B C D (Cf j)) v d := by
    intro v d
    rw [split, split]
    have h1 := sandwich_opOf A B C D Nf a v d
    have h2 := sandwich_opOf A B C D Cf b v d
    have h0 : ∑ i, a i * act (sandwich A B C D (Nf i)) v d = 0 := by
      apply Finset.sum_eq_zero; intro i _; rw [act_eq_zero_of_isZero (hker i), mul_zero]
    calc act A (opOf Nf a (act B v)) d + act A (opOf Cf b (act B v)) d -
          (act C (opOf Nf a (act D v)) d + act C (opOf Cf b (act D v)) d)
        = (act A (opOf Nf a (act B v)) d - act C (opOf Nf a (act D v)) d) +
          (act A (opOf Cf b (act B v)) d - act C (opOf Cf b (act D v)) d) := by ring
      _ = _ := by rw [h1, h2, h0, zero_add]
  simp only [key]
  exact diag_criterion (fun j => sandwich A B C D (Cf j)) N horth hN b

/-- Powers of two are regular when `2` is. -/
theorem pow_two_regular {R : Type*} [CommRing R] (h2 : ∀ x : R, 2 * x = 0 → x = 0) (k : ℕ) :
    ∀ x : R, ((2 ^ k : ℤ) : R) * x = 0 → x = 0 := by
  induction k with
  | zero => intro x hx; simpa using hx
  | succ k ih =>
    intro x hx
    apply ih; apply h2
    push_cast at hx ⊢; linear_combination hx

/-! ## Joint eigenprojectors of commuting involutions -/

/-- `Π_{(σ,ε) ∈ S} (1 + ε σ)`, as a combination. -/
def proj : List (Mono n × ℤ) → Combo n
  | [] => [(1, Mono.one)]
  | (σ, e) :: S => comp [(1, Mono.one), (e, σ)] (proj S)

theorem act_proj_cons {R : Type*} [CommRing R] (σ : Mono n) (e : ℤ) (S : List (Mono n × ℤ))
    (v : Fin (2 ^ n) → R) (d : Fin (2 ^ n)) :
    act (proj ((σ, e) :: S)) v d = act (proj S) v d + (e : R) * Mono.act σ (act (proj S) v) d := by
  rw [proj, act_comp, act_cons, act_cons, act_nil, Mono.act_one]; push_cast; ring

theorem Mono.act_scale {R : Type*} [CommRing R] (M : Mono n) (r : R) (w : Fin (2 ^ n) → R)
    (d : Fin (2 ^ n)) : Mono.act M (fun x => r * w x) d = r * Mono.act M w d := by
  simp only [Mono.act]; ring

theorem Mono.act_addf {R : Type*} [CommRing R] (M : Mono n) (w w' : Fin (2 ^ n) → R)
    (d : Fin (2 ^ n)) : Mono.act M (fun x => w x + w' x) d = Mono.act M w d + Mono.act M w' d := by
  simp only [Mono.act]; ring

theorem Mono.act_comm_of {R : Type*} [CommRing R] {σ τ : Mono n} (h : Mono.comp σ τ = Mono.comp τ σ)
    (w : Fin (2 ^ n) → R) : Mono.act σ (Mono.act τ w) = Mono.act τ (Mono.act σ w) := by
  rw [← Mono.act_comp, h, Mono.act_comp]

/-- **Eigen-lemma.**  If `σ` is an involution commuting with every member of `S`, and `(σ, e) ∈ S`
with `e² = 1`, then `σ Π_S = e Π_S`. -/
theorem act_proj_eigen {R : Type*} [CommRing R] (σ : Mono n) (e : ℤ) (he : e * e = 1)
    (hσ : Mono.comp σ σ = Mono.one) :
    ∀ (S : List (Mono n × ℤ)), (σ, e) ∈ S → (∀ p ∈ S, Mono.comp σ p.1 = Mono.comp p.1 σ) →
      ∀ (v : Fin (2 ^ n) → R) d, Mono.act σ (act (proj S) v) d = (e : R) * act (proj S) v d := by
  intro S
  induction S with
  | nil => intro h; simp at h
  | cons p S ih =>
    intro hmem hcomm v d
    obtain ⟨τ, f⟩ := p
    have hP : act (proj ((τ, f) :: S)) v = fun x => act (proj S) v x + (f : R) * Mono.act τ (act (proj S) v) x := by
      funext x; exact act_proj_cons τ f S v x
    rw [hP, Mono.act_addf, Mono.act_scale]
    have hστ : Mono.comp σ τ = Mono.comp τ σ := hcomm (τ, f) (List.mem_cons_self ..)
    rw [show Mono.act σ (Mono.act τ (act (proj S) v)) d = Mono.act τ (Mono.act σ (act (proj S) v)) d
      from congrFun (Mono.act_comm_of hστ _) d]
    rcases List.mem_cons.1 hmem with h | h
    · -- head
      simp only [Prod.mk.injEq] at h
      obtain ⟨rfl, rfl⟩ := h
      rw [← Mono.act_comp, hσ, Mono.act_one]
      have he' : (e : R) * e = 1 := by
        have := congrArg (Int.cast : ℤ → R) he; push_cast at this; exact this
      linear_combination (-(Mono.act σ (act (proj S) v) d)) * he'
    · have ih' := ih h (fun p hp => hcomm p (List.mem_cons_of_mem _ hp)) v
      have : Mono.act σ (act (proj S) v) = fun x => (e : R) * act (proj S) v x := funext ih'
      rw [ih' d, this, Mono.act_scale]; ring

/-- `Π_S` maps any joint eigenvector to `2^{|S|}` times itself. -/
theorem act_proj_on_eigen {R : Type*} [CommRing R] :
    ∀ (S : List (Mono n × ℤ)) (P : Fin (2 ^ n) → R),
      (∀ p ∈ S, ∀ d, Mono.act p.1 P d = (p.2 : R) * P d) → (∀ p ∈ S, p.2 * p.2 = 1) →
      ∀ d, act (proj S) P d = 2 ^ S.length * P d := by
  intro S
  induction S with
  | nil => intro P _ _ d; simp [proj, act_cons, act_nil, Mono.act_one]
  | cons p S ih =>
    intro P hP he d
    obtain ⟨τ, f⟩ := p
    rw [act_proj_cons]
    have ih' := ih P (fun q hq => hP q (List.mem_cons_of_mem _ hq)) (fun q hq => he q (List.mem_cons_of_mem _ hq))
    have this' : act (proj S) P = fun x => 2 ^ S.length * P x := funext ih'
    have hτ : Mono.act τ (act (proj S) P) d = 2 ^ S.length * ((f : R) * P d) := by
      rw [this', Mono.act_scale, hP (τ, f) (List.mem_cons_self ..) d]
    rw [hτ, ih' d]
    have hf : (f : R) * f = 1 := by
      have := congrArg (Int.cast : ℤ → R) (he (τ, f) (List.mem_cons_self ..)); push_cast at this
      exact this
    simp only [List.length_cons, pow_succ]
    linear_combination (2 ^ S.length * P d) * hf

/-- Trace via lists, and its meaning `Σ_b ⟨e_b, l e_b⟩`. -/
def trB (l : Combo n) : ℤ :=
  (l.map fun p => if p.2.mask.val == 0 then
    p.1 * ((List.finRange (2 ^ n)).map fun b => sgZ (p.2.sgn b)).sum else 0).sum

theorem trB_eq_sum_entry (l : Combo n) : trB l = ∑ b, entry l b b := by
  induction l with
  | nil => simp [trB, entry]
  | cons p l ih =>
    simp only [trB, List.map_cons, List.sum_cons] at ih ⊢
    rw [ih]
    have e : ∀ b, entry (p :: l) b b = (if fx b p.2.mask = b then p.1 * sg (p.2.sgn b) else 0) +
        entry l b b := by intro b; simp [entry]
    simp only [e, Finset.sum_add_distrib]
    congr 1
    by_cases hm : p.2.mask.val = 0
    · have hfx : ∀ b, fx b p.2.mask = b := fun b => Fin.ext (by simp [fx, hm])
      rw [if_pos (beq_iff_eq.2 hm)]
      simp only [hfx, if_true, ← Finset.mul_sum, Fin.sum_univ_def, sgZ_eq]
    · rw [if_neg (fun h => hm (beq_iff_eq.1 h))]
      symm; apply Finset.sum_eq_zero; intro b _
      rw [if_neg]; intro h; apply hm
      have h1 := congrArg Fin.val h; simp only [fx] at h1
      have h2 : b.val ^^^ (b.val ^^^ p.2.mask.val) = b.val ^^^ b.val := by rw [h1]
      simpa [← Nat.xor_assoc] using h2

end Combo

end QOU.PreTranscription.T2FureyMonomialOperators
