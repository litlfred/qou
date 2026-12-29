import MathlibExt.MaximalChains.Exchange
import HeckeTemperleyLieb.FunctionOperators
import HeckeTemperleyLieb.PresTwBasis

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Hecke algebra as operators on the maximal chains of a modular lattice

Let `Λ` be a finite modular lattice with maximal chains of length `n+1`, in which every interval of
length two has `q+1` middle elements. On the functions on the maximal chains, with values in any
commutative ring `R`, let `flagOp i` replace the value at `c` by the sum over the chains `d ≠ c` that
agree with `c` except at the place `i+1`, and let `posOp w` replace it by the sum over the chains in
position `w` to `c`.

* `posOp_mul_flagOp` : `posOp w * flagOp i` is `posOp (w sᵢ)` when `w i < w (i+1)`, and
  `(q-1) posOp w + q posOp (w sᵢ)` otherwise. This is the multiplication rule of the basis `T_w` of
  the Hecke algebra.
* `heckeHom` : hence `Tᵢ ↦ flagOp i` is a homomorphism from the Hecke algebra with
  `T² = (q-1) T + q`, and it takes `T_w` to `posOp w` (`heckeHom_Tw`).
* `heckeHom_injective` : it is injective when every position occurs.
* `range_heckeHom` : its image consists of the operators whose coefficients depend only on the
  relative position.
-/

namespace QOU.FlagHecke

open MaximalChains MaximalChains.Chain Equiv QOU.LinkCarrier QOU.SchurWeyl.HeckeCoset

section Kernel

variable {R : Type*} [CommRing R] {X : Type*} [Fintype X]

/-- The operator with given coefficients. -/
def ker (k : X → X → R) : Op R X where
  toFun f := fun x => ∑ y, k x y * f y
  map_add' f g := by ext x; simp [mul_add, Finset.sum_add_distrib]
  map_smul' c f := by ext x; simp [Finset.mul_sum, mul_left_comm]

theorem ent_ker [DecidableEq X] (k : X → X → R) (x y : X) : ent (ker k) x y = k x y := by
  show ∑ z, k x z * (Sp.single y : Sp R X) z = k x y
  simp [Sp.single_apply]

end Kernel

variable {Λ : Type*} [Lattice Λ] [BoundedOrder Λ] {n : ℕ}
  [Fintype (Chain Λ (n + 1))] [DecidableEq (Chain Λ (n + 1))]

section Rule

variable (R : Type*) [CommRing R] [∀ i : Fin n, DecidableRel (Nbr (Λ := Λ) i)]

/-- The sum over the other chains that agree with the given one except at the place `i+1`. -/
def flagOp (i : Fin n) : Op R (Chain Λ (n + 1)) := ker fun c d => if Nbr i c d ∧ c ≠ d then 1 else 0

variable [IsModularLattice Λ]

/-- The sum over the chains in position `w`. -/
noncomputable def posOp (w : Perm (Fin (n + 1))) : Op R (Chain Λ (n + 1)) :=
  ker fun c d => if c.pos d = w then 1 else 0

variable (Λ) in
/-- Every interval of length two has `q+1` middle elements. -/
def HasOrder (q : ℕ) : Prop := ∀ a x b : Λ, a ⋖ x → x ⋖ b → Nat.card {y : Λ // a ⋖ y ∧ y ⋖ b} = q + 1

omit [DecidableEq (Chain Λ (n + 1))] [IsModularLattice Λ] in
theorem card_nbr {q : ℕ} (hq : HasOrder Λ q) (d : Chain Λ (n + 1)) (i : Fin n) :
    (Finset.univ.filter fun e => Nbr i d e).card = q + 1 := by
  rw [← hq _ _ _ (d.covBy_left i) (d.covBy_right i), ← Nat.card_congr (d.nbrEquiv i),
    Nat.card_eq_fintype_card, Fintype.card_subtype]

theorem adjT_ne_asc {w v : Perm (Fin (n + 1))} {i : Fin n} (hw : w i.castSucc < w i.succ)
    (hv : v i.castSucc < v i.succ) : v * adjT i ≠ w := by
  intro h
  rw [← h, Perm.mul_apply, Perm.mul_apply, adjT, swap_apply_left, swap_apply_right] at hw
  exact absurd hw (not_lt.2 hv.le)

theorem mul_adjT_mul (w : Perm (Fin (n + 1))) (i : Fin n) : w * adjT i * adjT i = w := by
  rw [mul_assoc, adjT, swap_mul_self, mul_one]

theorem mul_adjT_eq_iff {v w : Perm (Fin (n + 1))} (i : Fin n) : v * adjT i = w ↔ v = w * adjT i :=
  ⟨fun h => by rw [← h, mul_adjT_mul], fun h => by rw [h, mul_adjT_mul]⟩

/-- **The multiplication rule.** -/
theorem posOp_mul_flagOp {q : ℕ} (hq : HasOrder Λ q) (w : Perm (Fin (n + 1))) (i : Fin n) :
    posOp (Λ := Λ) R w * flagOp R i = if w i.castSucc < w i.succ then posOp R (w * adjT i)
      else ((q : R) - 1) • posOp R w + (q : R) • posOp R (w * adjT i) := by
  refine Op.ext_ent fun c d => ?_
  obtain ⟨m, hm, hv, hrest⟩ := c.exists_pos_gate d i
  set N := Finset.univ.filter fun e => Nbr i d e with hN
  have hcard : N.card = q + 1 := card_nbr hq d i
  have hmN : m ∈ N := by simp [hN, hm]
  have hdN : d ∈ N := by simp [hN, Nbr.refl]
  have hpos : ∀ e ∈ N, c.pos e = w ↔ (e = m ∧ c.pos m = w) ∨ (e ≠ m ∧ c.pos m * adjT i = w) := by
    intro e he
    by_cases h : e = m
    · subst h; simp
    · rw [hrest e (by simpa [hN] using he) h]; simp [h, adjT]
  have hL : ent (posOp (Λ := Λ) R w * flagOp R i) c d
      = ((N.filter fun e => e ≠ d ∧ c.pos e = w).card : R) := by
    rw [ent_mul, Finset.card_filter, Nat.cast_sum, hN, Finset.sum_filter]
    refine Finset.sum_congr rfl fun e _ => ?_
    rw [posOp, flagOp, ent_ker, ent_ker]
    have : Nbr i e d ↔ Nbr i d e := ⟨Nbr.symm, Nbr.symm⟩
    by_cases h1 : Nbr i d e <;> by_cases h2 : e = d <;> by_cases h3 : c.pos e = w <;> simp [this, h1, h2, h3]
  rw [hL]
  split_ifs with hw
  · have h0 : c.pos m * adjT i ≠ w := adjT_ne_asc hw hv
    have h1 : (c.pos d = w * adjT i) ↔ d ≠ m ∧ c.pos m = w := by
      by_cases h : d = m
      · subst h
        simp only [ne_eq, not_true_eq_false, false_and, iff_false]
        exact fun h' => h0 ((mul_adjT_eq_iff i).2 h')
      · rw [hrest d (Nbr.refl i d) h]
        exact ⟨fun h' => ⟨h, mul_right_cancel h'⟩, fun h' => by rw [h'.2]; rfl⟩
    rw [posOp, ent_ker]
    by_cases h2 : d ≠ m ∧ c.pos m = w
    · rw [if_pos (h1.2 h2)]
      have : (N.filter fun e => e ≠ d ∧ c.pos e = w) = {m} := by
        ext e
        rw [Finset.mem_filter, Finset.mem_singleton]
        constructor
        · rintro ⟨he, -, he'⟩
          exact (((hpos e he).1 he').resolve_right fun h => h0 h.2).1
        · rintro rfl; exact ⟨hmN, h2.1.symm, h2.2⟩
      rw [this]; simp
    · rw [if_neg fun h => h2 (h1.1 h)]
      have : (N.filter fun e => e ≠ d ∧ c.pos e = w) = ∅ := by
        refine Finset.filter_eq_empty_iff.2 fun e he h => ?_
        obtain ⟨h3, h4⟩ := ((hpos e he).1 h.2).resolve_right fun h => h0 h.2
        exact h2 ⟨fun h5 => h.1 (h3.trans h5.symm), h4⟩
      rw [this]; simp
  · have h0 : c.pos m ≠ w := fun h => hw (h ▸ hv)
    rw [ent_add, ent_smul, ent_smul, posOp, posOp, ent_ker, ent_ker]
    have hd := hpos d hdN
    have h1 : (c.pos d = w * adjT i) ↔ d = m ∧ c.pos m * adjT i = w := by
      by_cases h : d = m
      · subst h; simp [mul_adjT_eq_iff]
      · rw [hrest d (Nbr.refl i d) h]
        simp only [h, false_and, iff_false]
        exact fun h' => h0 (mul_right_cancel h')
    by_cases h2 : c.pos m * adjT i = w
    · have hF : (N.filter fun e => e ≠ d ∧ c.pos e = w) = (N.erase m).erase d := by
        ext e
        rw [Finset.mem_filter, Finset.mem_erase, Finset.mem_erase]
        constructor
        · rintro ⟨he, h3, h4⟩
          exact ⟨h3, (((hpos e he).1 h4).resolve_left fun h => h0 h.2).1, he⟩
        · rintro ⟨h3, h4, he⟩
          exact ⟨he, h3, (hpos e he).2 (Or.inr ⟨h4, h2⟩)⟩
      rw [hF]
      by_cases h : d = m
      · rw [if_pos (h1.2 ⟨h, h2⟩), if_neg fun h' => (hd.1 h').elim (fun h => h0 h.2) fun h' => h'.1 h, h,
          Finset.erase_eq_of_notMem (Finset.notMem_erase _ _), Finset.card_erase_of_mem hmN, hcard]
        simp
      · rw [if_pos (hd.2 (Or.inr ⟨h, h2⟩)), if_neg fun h' => h (h1.1 h').1,
          Finset.card_erase_of_mem (Finset.mem_erase.2 ⟨h, hdN⟩), Finset.card_erase_of_mem hmN, hcard]
        have hq0 : 1 ≤ q := by
          have : 1 < N.card := Finset.one_lt_card.2 ⟨d, hdN, m, hmN, h⟩
          omega
        simp [Nat.cast_sub hq0]
    · rw [if_neg fun h => h2 (h1.1 h).2, if_neg fun h => (hd.1 h).elim (fun h => h0 h.2) fun h => h2 h.2]
      have : (N.filter fun e => e ≠ d ∧ c.pos e = w) = ∅ := by
        refine Finset.filter_eq_empty_iff.2 fun e he h => ?_
        exact ((hpos e he).1 h.2).elim (fun h => h0 h.2) fun h => h2 h.2
      rw [this]; simp

omit [∀ i : Fin n, DecidableRel (Nbr (Λ := Λ) i)] in
theorem posOp_one : posOp (Λ := Λ) R (1 : Perm (Fin (n + 1))) = 1 := by
  refine Op.ext_ent fun c d => ?_
  rw [posOp, ent_ker, ent_one]
  exact if_congr (c.pos_eq_one_iff d) rfl rfl

end Rule

end QOU.FlagHecke
