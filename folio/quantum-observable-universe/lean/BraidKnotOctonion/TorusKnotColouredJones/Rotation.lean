import BraidKnotOctonion.EnhancedClosureValue
import BraidKnotOctonion.TorusKnotColouredJones.BraidFullTwist

/-!
# The torus braid when the crossing is the flip

If the crossing is `x ⊗ y ↦ y ⊗ x`, the braid `(σ_0 ⋯ σ_{n-1})^t` moves the letters of a word of length `n + 1` by `t` places,
cyclically (`rep_torus`). When `t` and `n + 1` are coprime, the words that it fixes are the constant ones, so its trace on the words of
a given sum of weights is a count of letters (**`sum_fixed`**).
-/

set_option autoImplicit false

namespace QOU.Mass.QuantumSl2.Alg

open Finset QOU.MathlibExt.Braid MathlibExt.KashaevJones
open Finsupp (single)

variable {R : Type*} [CommRing R] {ι : Type*}

/-- Words can be compared letter by letter. -/
@[reducible] def decStrand [DecidableEq ι] (n : ℕ) : DecidableEq (Strand ι n) := fun _ _ => decidable_of_iff _ (stE n).apply_eq_iff_eq

section Flip

variable (B : (Op R (ι × ι))ˣ) (hf : ∀ x y, B.1 (single (x, y) 1) = single (y, x) 1)

include hf in
theorem gen_flip [DecidableEq ι] (m : ℕ) (i : Fin m) (v : Strand ι (m + 1)) :
    (gen B (m + 1) i).1 (single v 1) = single ((stE (m + 1)).symm (stE (m + 1) v ∘ Equiv.swap i.castSucc i.succ)) 1 := by
  letI := decStrand (ι := ι) (m + 1)
  refine Finsupp.ext fun u => ?_
  rw [gen_entry, hf, Finsupp.single_apply, Finsupp.single_apply, ← ite_and]
  refine if_congr ?_ rfl rfl
  rw [Equiv.symm_apply_eq]
  constructor
  · rintro ⟨h1, h2⟩
    funext p
    by_cases hp : p = i.castSucc
    · subst hp; rw [Function.comp_apply, Equiv.swap_apply_left]; exact (Prod.mk.inj h2).1
    by_cases hq : p = i.succ
    · subst hq; rw [Function.comp_apply, Equiv.swap_apply_right]; exact (Prod.mk.inj h2).2
    rw [Function.comp_apply, Equiv.swap_apply_of_ne_of_ne hp hq]; exact (h1 p hp hq).symm
  · intro h
    refine ⟨fun p hp hq => ?_, Prod.ext ?_ ?_⟩
    · rw [← h, Function.comp_apply, Equiv.swap_apply_of_ne_of_ne hp hq]
    · change _ = stE (m + 1) u i.castSucc
      rw [← h, Function.comp_apply, Equiv.swap_apply_left]
    · change _ = stE (m + 1) u i.succ
      rw [← h, Function.comp_apply, Equiv.swap_apply_right]

/-- The rotation of the places `0, …, k`. -/
def rho (n k : ℕ) (hk : k ≤ n) (j : Fin (n + 1)) : Fin (n + 1) :=
  if (j : ℕ) = 0 then ⟨k, by omega⟩ else if (j : ℕ) ≤ k then ⟨j - 1, by omega⟩ else j

theorem swap_rho (n k : ℕ) (hk : k + 1 ≤ n) (j : Fin (n + 1)) :
    Equiv.swap (Fin.castSucc ⟨k, hk⟩ : Fin (n + 1)) (Fin.succ ⟨k, hk⟩) (rho n k (by omega) j) = rho n (k + 1) hk j := by
  by_cases h0 : (j : ℕ) = 0
  · have e1 : rho n k (by omega) j = Fin.castSucc ⟨k, hk⟩ := (if_pos h0).trans (Fin.ext rfl)
    rw [e1, Equiv.swap_apply_left]; exact ((if_pos h0).trans (Fin.ext rfl)).symm
  by_cases h1 : (j : ℕ) ≤ k
  · have e1 : rho n k (by omega) j = ⟨j - 1, by omega⟩ := (if_neg h0).trans (if_pos h1)
    have e2 : rho n (k + 1) hk j = ⟨j - 1, by omega⟩ := (if_neg h0).trans (if_pos (by omega))
    rw [e1, e2, Equiv.swap_apply_of_ne_of_ne]
    · intro h; have := congrArg Fin.val h; simp at this; omega
    · intro h; have := congrArg Fin.val h; simp at this; omega
  · have e1 : rho n k (by omega) j = j := (if_neg h0).trans (if_neg h1)
    rw [e1]
    by_cases h2 : (j : ℕ) = k + 1
    · have e2 : rho n (k + 1) hk j = ⟨j - 1, by omega⟩ := (if_neg h0).trans (if_pos (by omega))
      have e3 : j = Fin.succ ⟨k, hk⟩ := Fin.ext h2
      refine Eq.trans ?_ e2.symm
      refine (congrArg _ e3).trans ((Equiv.swap_apply_right _ _).trans (Fin.ext ?_))
      change k = (j : ℕ) - 1
      omega
    · have e2 : rho n (k + 1) hk j = j := (if_neg h0).trans (if_neg (by omega))
      rw [e2, Equiv.swap_apply_of_ne_of_ne]
      · intro h; have := congrArg Fin.val h; simp at this; omega
      · intro h; exact h2 (congrArg Fin.val h)

variable (hB : (ampL B.1 * last2 B.1 * ampL B.1 : Op R ((ι × ι) × ι)) = last2 B.1 * ampL B.1 * last2 B.1)

include hf in
theorem rep_cox [DecidableEq ι] (n k : ℕ) (hk : k ≤ n) (v : Strand ι (n + 1)) :
    (braidRep B hB n (cox n k)).1 (single v 1) = single ((stE (n + 1)).symm (stE (n + 1) v ∘ rho n k hk)) 1 := by
  induction k generalizing v with
  | zero =>
    have h : rho n 0 hk = id := funext fun j => by
      rw [rho]; split_ifs with h1 h2
      · exact Fin.ext h1.symm
      · omega
      · rfl
    rw [cox, map_one, h, Function.comp_id, Equiv.symm_apply_apply]; rfl
  | succ k ih =>
    rw [cox, map_mul, Units.val_mul, Module.End.mul_apply, sg, dif_pos (show k < n from hk), braidRep_σ, gen_flip B hf, ih (by omega),
      Equiv.apply_symm_apply, Function.comp_assoc]
    congr 3
    funext j
    exact swap_rho n k hk j

theorem rho_last (n : ℕ) (j : Fin (n + 1)) : rho n n le_rfl j = j - 1 := by
  refine Fin.ext ?_
  rw [Fin.coe_sub_one, rho]
  by_cases h : j = 0
  · subst h; rfl
  · have h0 : (j : ℕ) ≠ 0 := fun e => h (Fin.ext e)
    rw [if_neg h0, if_pos (by omega), if_neg h]

include hf in
/-- **The torus braid moves the letters by `t` places.** -/
theorem rep_torus [DecidableEq ι] (n t : ℕ) (v : Strand ι (n + 1)) :
    (braidRep B hB n (torusBraid n t)).1 (single v 1) = single ((stE (n + 1)).symm (stE (n + 1) v ∘ fun j => j - t • (1 : Fin (n + 1)))) 1
        := by
  induction t generalizing v with
  | zero =>
    have h : (fun j : Fin (n + 1) => j - 0 • (1 : Fin (n + 1))) = id := funext fun j => by rw [zero_smul, sub_zero]; rfl
    rw [torusBraid, pow_zero, map_one, h, Function.comp_id, Equiv.symm_apply_apply]; rfl
  | succ t ih =>
    rw [torusBraid, pow_succ, map_mul, Units.val_mul, Module.End.mul_apply, rep_cox B hf hB n n le_rfl, ← torusBraid, ih,
      Equiv.apply_symm_apply, Function.comp_assoc]
    congr 3
    funext j
    rw [Function.comp_apply, rho_last, succ_nsmul, sub_sub]

end Flip

/-- A labelling of the places that is unchanged by a shift coprime to the length is constant. -/
theorem const_of_shift {n t : ℕ} (hc : t.Coprime (n + 1)) {f : Fin (n + 1) → ι} (h : (f ∘ fun j => j - t • (1 : Fin (n + 1))) = f) :
    ∀ j, f j = f 0 := by
  obtain _ | n := n
  · exact fun j => congrArg f (Fin.ext (by omega))
  have h1 : ∀ m : ℕ, ∀ j, f (j - (m * t) • (1 : Fin (n + 1 + 1))) = f j := by
    intro m
    induction m with
    | zero => intro j; rw [zero_mul, zero_smul, sub_zero]
    | succ m ih => intro j; rw [Nat.succ_mul, add_smul, ← sub_sub, ← ih j]; exact congrFun h _
  obtain ⟨m, hm⟩ : ∃ m : ℕ, m * t ≡ 1 [MOD n + 1 + 1] := by
    obtain ⟨m, -, hm⟩ := Nat.exists_mul_mod_eq_one_of_coprime hc (by omega)
    exact ⟨m, by rw [mul_comm, Nat.ModEq, hm, Nat.mod_eq_of_lt (by omega)]⟩
  have h2 : (m * t) • (1 : Fin (n + 1 + 1)) = 1 := by
    have e : ∀ x : ℕ, x • (1 : Fin (n + 1 + 1)) = (x % (n + 1 + 1)) • 1 := fun x => by
      conv_lhs => rw [← Nat.mod_add_div x (n + 1 + 1), add_smul, mul_comm, mul_smul,
        show (n + 1 + 1) • (1 : Fin (n + 1 + 1)) = 0 by simpa using card_nsmul_eq_zero (G := Fin (n + 1 + 1)) (x := 1), smul_zero, add_zero]
    rw [e, hm, ← e, one_smul]
  have h3 : ∀ j, f (j - 1) = f j := fun j => by have := h1 m j; rwa [h2] at this
  intro j
  induction j using Fin.induction with
  | zero => rfl
  | succ j ih =>
    rw [← ih, ← h3 j.succ]; congr 1
    rw [sub_eq_iff_eq_add]; exact Fin.coeSucc_eq_succ.symm

/-- The sum of the weights of the letters. -/
def wts (g : ι → ℤ) : (n : ℕ) → Strand ι n → ℤ
  | 0, _ => 0
  | n + 1, w => wts g n w.1 + g w.2

theorem wts_eq (g : ι → ℤ) : ∀ (n : ℕ) (w : Strand ι n), wts g n w = ∑ j, g (stE n w j)
  | 0, _ => rfl
  | n + 1, (w, x) => by
    rw [Fin.sum_univ_castSucc, stE_last]
    change wts g n w + g x = _
    rw [wts_eq g n]
    congr 1
    exact sum_congr rfl fun j _ => by rw [stE_castSucc]

/-- **The trace of the torus braid on the words of weight `c`**, when the crossing is the flip: the number of letters `x` with
`(n + 1) g(x) = c`. -/
theorem sum_fixed [Fintype ι] [DecidableEq ι] (B : (Op R (ι × ι))ˣ) (hf : ∀ x y, B.1 (single (x, y) 1) = single (y, x) 1)
    (hB : (ampL B.1 * last2 B.1 * ampL B.1 : Op R ((ι × ι) × ι)) = last2 B.1 * ampL B.1 * last2 B.1) {n t : ℕ}
    (hc : t.Coprime (n + 1)) (g : ι → ℤ) (c : ℤ) :
    (∑ w : Strand ι (n + 1), if wts g (n + 1) w = c then (braidRep B hB n (torusBraid n t)).1 (single w 1) w else 0) =
      ∑ x : ι, if (n + 1 : ℤ) * g x = c then 1 else 0 := by
  letI := decStrand (ι := ι) (n + 1)
  have h0 : ∀ w : Strand ι (n + 1), (braidRep B hB n (torusBraid n t)).1 (single w 1) w =
      if (stE (n + 1) w ∘ fun j => j - t • (1 : Fin (n + 1))) = stE (n + 1) w then 1 else 0 := fun w => by
    rw [rep_torus B hf hB, Finsupp.single_apply]
    exact if_congr (Equiv.symm_apply_eq _) rfl rfl
  simp only [h0]
  rw [← (stE (n + 1)).symm.sum_comp]
  simp only [wts_eq, Equiv.apply_symm_apply]
  refine Eq.symm (sum_of_injOn (fun x _ => x) (fun x _ y _ h => congrFun h 0) (fun _ _ => mem_univ _) ?_ ?_)
  · intro f _ hf'
    by_cases h : (f ∘ fun j => j - t • (1 : Fin (n + 1))) = f
    · exact absurd ⟨f 0, by simp, funext fun j => (const_of_shift hc h j).symm⟩ hf'
    · rw [if_neg h, ite_self]
  · intro x _
    have h : ((fun _ : Fin (n + 1) => x) ∘ fun j => j - t • (1 : Fin (n + 1))) = fun _ => x := rfl
    rw [if_pos h]
    refine if_congr ?_ rfl rfl
    rw [sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul]; push_cast; rfl

end QOU.Mass.QuantumSl2.Alg
