import Mathlib.RingTheory.IntegralDomain
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.Floor.Ring
import Mathlib.Algebra.Order.Ring.GeomSum
import Mathlib.Data.Nat.Digits.Defs
import Mathlib.Data.Nat.Digits.Lemmas
import Mathlib.Data.Rat.Floor
import Mathlib.FieldTheory.Finite.Basic
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Dimension.StrongRankCondition
import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
import Mathlib.NumberTheory.JacobiSum.Basic
import Mathlib.RingTheory.Algebraic.Integral
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# Stickelberger's theorem in a local ring

Let `F` be a field with `q = p^f` elements and `red : O → κ` a ring homomorphism from a domain to a
field containing `F`, such that every element outside the kernel is a unit. Let `τ` be the inverse
Teichmüller character, `red (τ x) = x⁻¹`. For `n < q - 1` the Gauss sum `g(τ^n)` is a unit times
`g(τ)^s`, where `s` is the sum of the base-`p` digits of `n`
(`InverseTeichmuller.associated_gaussSum_pow`), and
`s = (p - 1) Σ_{i<f} ⟨p^i n / (q - 1)⟩` (`digits_sum_eq`).

The proof is an induction on `n` with two steps. If `p ∣ n`, then `g(τ^n)` and `g(τ^{n/p})` agree up
to a unit, because `x ↦ x^p` permutes `F`. If `p ∤ n + 1`, then
`g(τ^{n+1}) J(τ, τ^n) = g(τ) g(τ^n)`, and the Jacobi sum `J(τ, τ^n)` reduces to
`Σ_x x^{q-2}(1-x)^{q-1-n} = -(n+1) ≠ 0`. No ramification theory of cyclotomic fields enters.

Refs: L. Stickelberger, *Über eine Verallgemeinerung der Kreistheilung*, Math. Ann. 37 (1890)
321–367; L. Washington, *Introduction to Cyclotomic Fields*, §6.2.
-/

set_option autoImplicit false
open Finset

namespace Stickelberger

/-- The ring structure of a finite domain comes from a field structure. -/
theorem exists_field (F : Type*) [inst : CommRing F] [IsDomain F] [Finite F] :
    ∃ f : Field F, f.toCommRing = inst :=
  ⟨(Finite.isField_of_domain F).toField, rfl⟩

section PowerSums
variable {F : Type*} [CommRing F] [IsDomain F] [Fintype F]

/-- `Σ_{x ∈ F} x^{q-2} (1 - x)^c = c` for `c < q - 1`. -/
theorem sum_pow_mul_one_sub_pow (c : ℕ) (hc : c < Fintype.card F - 1) (h1 : 1 ≤ c) :
    ∑ x : F, x ^ (Fintype.card F - 2) * (1 - x) ^ c = (c : F) := by
  obtain ⟨_, rfl⟩ := exists_field F
  set q := Fintype.card F
  have hexp : ∀ x : F, x ^ (q - 2) * (1 - x) ^ c
      = ∑ j ∈ range (c + 1), (-1) ^ j * (c.choose j : F) * x ^ (q - 2 + j) := fun x => by
    rw [sub_eq_add_neg, add_comm, add_pow, mul_sum]
    refine sum_congr rfl fun j _ => ?_
    rw [one_pow, mul_one, neg_pow, pow_add]; ring
  have hpow : ∀ j ∈ range (c + 1), ∑ x : F, x ^ (q - 2 + j) = if j = 1 then -1 else 0 := by
    intro j hj
    have hj' := mem_range.mp hj
    rcases (show j = 0 ∨ j = 1 ∨ 2 ≤ j by omega) with rfl | rfl | h2
    · rw [if_neg (by norm_num)]
      exact FiniteField.sum_pow_lt_card_sub_one F _ (by omega)
    · rw [if_pos rfl, show q - 2 + 1 = q - 1 by omega]
      have h1 : ∑ x : F, (x ^ (q - 1) - 1) = -1 := by
        rw [Fintype.sum_eq_single (0 : F) fun x hx => by
          rw [FiniteField.pow_card_sub_one_eq_one x hx, sub_self], zero_pow (by omega), zero_sub]
      rwa [sum_sub_distrib, sum_const, card_univ, nsmul_eq_mul, FiniteField.cast_card_eq_zero,
        zero_mul, sub_zero] at h1
    · rw [if_neg (by omega), ← FiniteField.sum_pow_lt_card_sub_one F (j - 1) (by omega)]
      refine sum_congr rfl fun x _ => ?_
      by_cases hx : x = 0
      · rw [hx, zero_pow (by omega), zero_pow (by omega)]
      · rw [show q - 2 + j = (q - 1) + (j - 1) by omega, pow_add,
          FiniteField.pow_card_sub_one_eq_one x hx, one_mul]
  simp only [hexp]
  rw [sum_comm]
  simp only [← mul_sum]
  rw [sum_congr rfl fun j hj => by rw [hpow j hj]]
  simp only [mul_ite, mul_zero, sum_ite_eq', mem_range]
  rw [if_pos (by omega), Nat.choose_one_right]; ring

end PowerSums

section Local
variable {F : Type*} [CommRing F] [IsDomain F] [Fintype F] {O : Type*} [CommRing O] [IsDomain O]
  {κ : Type*} [CommRing κ] [IsDomain κ]

/-- Every additive character of `F` is a shift of a given primitive one. -/
theorem exists_mulShift {ψ : AddChar F O} (hψ : ψ.IsPrimitive) (φ : AddChar F O) :
    ∃ c : F, φ = ψ.mulShift c := by
  obtain ⟨_, rfl⟩ := exists_field F
  have hli : LinearIndependent O (fun f : AddChar F O => (f : F → O)) :=
    (linearIndependent_monoidHom (Multiplicative F) O).comp AddChar.toMonoidHom
      AddChar.toMonoidHomEquiv.injective
  haveI : Finite (AddChar F O) := hli.finite
  letI := Fintype.ofFinite (AddChar F O)
  have h1 : Fintype.card (AddChar F O) ≤ Fintype.card F := by
    simpa only [Module.finrank_fintype_fun_eq_card] using hli.fintype_card_le_finrank
  have h2 := (Fintype.bijective_iff_injective_and_card ψ.mulShift).mpr
    ⟨AddChar.to_mulShift_inj_of_isPrimitive hψ, le_antisymm
      (Fintype.card_le_of_injective _ (AddChar.to_mulShift_inj_of_isPrimitive hψ)) h1⟩
  obtain ⟨c, hc⟩ := h2.surjective φ
  exact ⟨c, hc.symm⟩

/-- Gauss sums of one character against two primitive additive characters are associated. -/
theorem associated_gaussSum (χ : MulChar F O) {ψ φ : AddChar F O} (hψ : ψ.IsPrimitive)
    (hφ : φ ≠ 1) : Associated (gaussSum χ φ) (gaussSum χ ψ) := by
  obtain ⟨_, rfl⟩ := exists_field F
  obtain ⟨c, rfl⟩ := exists_mulShift hψ φ
  have hc : c ≠ 0 := by rintro rfl; exact hφ (AddChar.mulShift_zero ψ)
  have h := gaussSum_mulShift χ ψ (Units.mk0 c hc)
  exact ⟨Units.map (χ : F →* O) (Units.mk0 c hc), by rw [← h, mul_comm]; rfl⟩

/-- `g(χ^p)` and `g(χ)` are associated, `p` the characteristic of `F`. -/
theorem associated_gaussSum_pow_char (p : ℕ) [Fact p.Prime] [CharP F p] (χ : MulChar F O)
    {ψ : AddChar F O} (hψ : ψ.IsPrimitive) :
    Associated (gaussSum (χ ^ p) ψ) (gaussSum χ ψ) := by
  obtain ⟨_, rfl⟩ := exists_field F
  have hp0 : p ≠ 0 := (Fact.out : p.Prime).ne_zero
  let e : F ≃+* F := frobeniusEquiv F p
  let φ : AddChar F O := ψ.compAddMonoidHom (e.symm : F ≃+ F).toAddMonoidHom
  have h1 : gaussSum (χ ^ p) ψ = gaussSum χ φ := by
    unfold gaussSum
    refine Fintype.sum_equiv e.toEquiv _ _ fun x => ?_
    have h2 : e.toEquiv x = x ^ p := rfl
    have h3 : φ (e.toEquiv x) = ψ x := congrArg ψ (e.symm_apply_apply x)
    rw [h3, h2, map_pow, MulChar.pow_apply' χ hp0]
  rw [h1]
  refine associated_gaussSum χ hψ fun h => ?_
  refine hψ one_ne_zero ?_
  rw [AddChar.mulShift_one]
  ext x
  have h3 := DFunLike.congr_fun h (e x)
  have h4 : φ (e x) = ψ x := congrArg ψ (e.symm_apply_apply x)
  rwa [h4] at h3

/-- The setting of Stickelberger's theorem: a ring homomorphism `red : O → κ` to a field whose
non-kernel consists of units, an embedding `ι : F → κ`, and a multiplicative character `τ` of `F`
with `red (τ x) = ι(x)⁻¹` (the inverse Teichmüller character). -/
structure InverseTeichmuller (red : O →+* κ) (ι : F →+* κ) (τ : MulChar F O) : Prop where
  isUnit_of_red_ne_zero : ∀ x : O, red x ≠ 0 → IsUnit x
  red_apply : ∀ x : F, x ≠ 0 → red (τ x) * ι x = 1

namespace InverseTeichmuller
variable {red : O →+* κ} {ι : F →+* κ} {τ : MulChar F O} (H : InverseTeichmuller red ι τ)
include H

omit [IsDomain O] in
theorem red_pow (n : ℕ) (hn : n < Fintype.card F - 1) (h0 : n ≠ 0) (x : F) :
    red ((τ ^ n) x) = ι (x ^ (Fintype.card F - 1 - n)) := by
  obtain ⟨_, rfl⟩ := exists_field F
  by_cases hx : x = 0
  · rw [hx, zero_pow (by omega), MulChar.map_zero, map_zero, map_zero]
  · have h1 : red ((τ ^ n) x) * ι x ^ n = 1 := by
      rw [MulChar.pow_apply' τ h0, map_pow, ← mul_pow, H.red_apply x hx, one_pow]
    have h2 : ι (x ^ (Fintype.card F - 1 - n)) * ι x ^ n = 1 := by
      rw [← map_pow, ← map_mul, ← pow_add, Nat.sub_add_cancel hn.le,
        FiniteField.pow_card_sub_one_eq_one x hx, map_one]
    exact mul_right_cancel₀ (pow_ne_zero n ((map_ne_zero ι).mpr hx)) (h1.trans h2.symm)

theorem pow_ne_one (n : ℕ) (hn : n < Fintype.card F - 1) (h0 : n ≠ 0) : τ ^ n ≠ 1 := by
  obtain ⟨_, rfl⟩ := exists_field F
  intro h
  obtain ⟨g, hg⟩ := IsCyclic.exists_generator (α := Fˣ)
  have h1 := H.red_pow n hn h0 (g : F)
  rw [h, MulChar.one_apply g.isUnit, map_one, ← map_one ι] at h1
  have h2 : g ^ (Fintype.card F - 1 - n) = 1 := Units.ext (by
    rw [Units.val_pow_eq_pow_val, Units.val_one]; exact (ι.injective h1).symm)
  have h3 := orderOf_dvd_of_pow_eq_one h2
  rw [orderOf_eq_card_of_forall_mem_zpowers hg, Nat.card_units, Nat.card_eq_fintype_card] at h3
  exact absurd (Nat.le_of_dvd (by omega) h3) (by omega)

/-- The Jacobi sum `J(τ, τ^n)` is a unit when `p ∤ n + 1`. -/
theorem isUnit_jacobiSum (n : ℕ) (hn : n + 1 < Fintype.card F - 1) (h0 : n ≠ 0)
    (hp : ((n + 1 : ℕ) : F) ≠ 0) : IsUnit (jacobiSum τ (τ ^ n)) := by
  obtain ⟨_, rfl⟩ := exists_field F
  refine H.isUnit_of_red_ne_zero _ ?_
  have h1 : red (jacobiSum τ (τ ^ n)) = ι (((Fintype.card F - 1 - n : ℕ) : F)) := by
    rw [← sum_pow_mul_one_sub_pow (F := F) _ (by omega) (by omega), jacobiSum, map_sum, map_sum]
    refine sum_congr rfl fun x _ => ?_
    have h2 := H.red_pow 1 (by omega) one_ne_zero x
    rw [pow_one, Nat.sub_sub] at h2
    rw [map_mul, h2, H.red_pow n (by omega) h0, ← map_mul]
  rw [h1, Nat.cast_sub (by omega), Nat.cast_sub (by omega), FiniteField.cast_card_eq_zero]
  refine (map_ne_zero ι).mpr fun h => hp ?_
  push_cast at h ⊢
  linear_combination -h

/-- **Stickelberger's theorem, in a local ring.** For `n < q - 1`, the Gauss sum `g(τ^n)` is
associated to `g(τ)^s`, where `s` is the sum of the base-`p` digits of `n`. -/
theorem associated_gaussSum_pow (p : ℕ) [hp : Fact p.Prime] [CharP F p] {ψ : AddChar F O}
    (hψ : ψ.IsPrimitive) (n : ℕ) (hn : n < Fintype.card F - 1) :
    Associated (gaussSum (τ ^ n) ψ) (gaussSum τ ψ ^ (Nat.digits p n).sum) := by
  obtain ⟨_, rfl⟩ := exists_field F
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    rcases Nat.eq_zero_or_pos n with rfl | h0
    · rw [pow_zero, Nat.digits_zero, List.sum_nil, pow_zero]
      have h1 : gaussSum (1 : MulChar F O) ψ = -1 := by
        have h2 := AddChar.sum_eq_zero_of_ne_one (ψ := ψ) (by
          intro h; exact hψ one_ne_zero (by rw [AddChar.mulShift_one, h]))
        have h3 : ∑ x : F, ((1 : MulChar F O) x * ψ x - ψ x) = -1 := by
          rw [Fintype.sum_eq_single (0 : F) fun x hx => by
              rw [MulChar.one_apply (Ne.isUnit hx), one_mul, sub_self],
            MulChar.map_nonunit _ not_isUnit_zero, zero_mul, AddChar.map_zero_eq_one, zero_sub]
        rwa [sum_sub_distrib, h2, sub_zero] at h3
      rw [h1]
      exact (Associated.refl (1 : O)).neg_left
    · by_cases hd : p ∣ n
      · obtain ⟨k, rfl⟩ := hd
        have hk : 0 < k := Nat.pos_of_mul_pos_left h0
        have hkn : k < p * k := lt_mul_of_one_lt_left hk hp.out.one_lt
        have h1 : (Nat.digits p (p * k)).sum = (Nat.digits p k).sum := by
          rw [Nat.digits_def' hp.out.one_lt h0, Nat.mul_mod_right, List.sum_cons, zero_add,
            Nat.mul_div_cancel_left _ hp.out.pos]
        rw [h1, mul_comm p k, pow_mul]
        exact (associated_gaussSum_pow_char p (τ ^ k) hψ).trans (ih k hkn (by omega))
      · obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
        have h1 : (Nat.digits p (k + 1)).sum = (Nat.digits p k).sum + 1 := by
          have hlt := Nat.mod_lt (k + 1) hp.out.pos
          have hne : (k + 1) % p ≠ 0 := fun h => hd (Nat.dvd_of_mod_eq_zero h)
          have e1 : p * ((k + 1) / p) + (k + 1) % p = k + 1 := Nat.div_add_mod _ _
          have e2 : k = (k + 1) % p - 1 + p * ((k + 1) / p) := by omega
          have e3 : k % p = (k + 1) % p - 1 := by
            conv_lhs => rw [e2, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (by omega)]
          have e4 : k / p = (k + 1) / p := by
            conv_lhs => rw [e2, Nat.add_mul_div_left _ _ hp.out.pos,
              Nat.div_eq_of_lt (show (k + 1) % p - 1 < p by omega), zero_add]
          rw [Nat.digits_def' hp.out.one_lt (show 0 < k + 1 by omega), List.sum_cons]
          rcases Nat.eq_zero_or_pos k with rfl | hk
          · rw [← e4]; simp [Nat.mod_eq_of_lt hp.out.one_lt]
          · rw [Nat.digits_def' hp.out.one_lt hk, List.sum_cons, e3, e4]; omega
        rw [h1]
        have hk := ih k (Nat.lt_succ_self k) (by omega)
        rcases Nat.eq_zero_or_pos k with rfl | hk0
        · rw [zero_add, pow_one, Nat.digits_zero, List.sum_nil, zero_add, pow_one]
        · have h2 := jacobiSum_mul_nontrivial (χ := τ) (φ := τ ^ k)
            (by rw [← pow_succ']; exact H.pow_ne_one _ hn (Nat.succ_ne_zero k)) ψ
          rw [← pow_succ'] at h2
          have h3 := H.isUnit_jacobiSum k hn hk0.ne' (fun h => hd ((CharP.cast_eq_zero_iff F p _).mp h))
          have h4 : Associated (gaussSum (τ ^ (k + 1)) ψ) (gaussSum τ ψ * gaussSum (τ ^ k) ψ) :=
            h2 ▸ (associated_mul_unit_right _ _ h3)
          rw [pow_succ' (gaussSum τ ψ)]
          exact h4.trans (hk.mul_left _)

end InverseTeichmuller
end Local
end Stickelberger

namespace Stickelberger

/-- The sum of the base-`p` digits of `n < p^f - 1` is `(p - 1) Σ_{i < f} ⟨p^i n / (p^f - 1)⟩`. -/
theorem digits_sum_eq (p : ℕ) (hp : 1 < p) (f n : ℕ) (hn : n < p ^ f - 1) :
    (((Nat.digits p n).sum : ℕ) : ℚ)
      = (p - 1) * ∑ i ∈ range f, Int.fract ((p : ℚ) ^ i * (n / (p ^ f - 1 : ℚ))) := by
  -- the relation of one step: `p (n / p) + n % p = n`
  have hq : (0 : ℚ) < (p : ℚ) ^ f - 1 := by
    have : (1 : ℚ) < (p : ℚ) ^ f := by exact_mod_cast (by omega : 1 < p ^ f)
    linarith
  -- floors
  have h1 : ∀ i ∈ range f, Int.fract ((p : ℚ) ^ i * (n / (p ^ f - 1 : ℚ)))
      = (p : ℚ) ^ i * (n / (p ^ f - 1 : ℚ)) - ((n / p ^ (f - i) : ℕ) : ℚ) := by
    intro i hi
    have hif := mem_range.mp hi
    set h := n / p ^ (f - i)
    set l := n % p ^ (f - i)
    have e1 : p ^ (f - i) * h + l = n := Nat.div_add_mod _ _
    have hl : l + 1 ≤ p ^ (f - i) := Nat.mod_lt _ (pow_pos (by omega) _)
    clear_value h l
    have hpp : p ^ i * p ^ (f - i) = p ^ f := by rw [← pow_add, Nat.add_sub_cancel' hif.le]
    have hpos : 0 < p ^ (f - i) := pow_pos (by omega) _
    have hh : h + 1 ≤ p ^ i := by
      by_contra hcon
      have h2 : p ^ (f - i) * p ^ i ≤ p ^ (f - i) * h := Nat.mul_le_mul_left _ (by omega)
      rw [mul_comm (p ^ (f - i)) (p ^ i), hpp] at h2
      omega
    have hlt : h + p ^ i * l < p ^ f - 1 := by
      have h2 : p ^ i * (l + 1) ≤ p ^ i * p ^ (f - i) := Nat.mul_le_mul_left _ hl
      rw [hpp, mul_add, mul_one] at h2
      by_contra hcon
      have h3 : h + 1 = p ^ i := by omega
      have h4 : p ^ i * (l + 1) = p ^ i * p ^ (f - i) := by rw [hpp, mul_add, mul_one]; omega
      have h5 := Nat.eq_of_mul_eq_mul_left (by omega) h4
      have h6 : p ^ (f - i) * (h + 1) = p ^ f := by rw [h3, mul_comm, hpp]
      rw [mul_add, mul_one] at h6
      omega
    have e2 : (p : ℚ) ^ i * n = h * (p ^ f - 1) + (h + p ^ i * l) := by
      have e3 : ((p : ℚ) ^ (f - i) * h + l) = n := by exact_mod_cast e1
      have e4 : (p : ℚ) ^ i * (p : ℚ) ^ (f - i) = (p : ℚ) ^ f := by exact_mod_cast hpp
      rw [← e3, ← e4]; ring
    have e5 : (p : ℚ) ^ i * (n / (p ^ f - 1 : ℚ)) - (h : ℚ) = (h + p ^ i * l) / (p ^ f - 1) := by
      rw [eq_div_iff hq.ne', sub_mul, mul_assoc, div_mul_cancel₀ _ hq.ne', e2]; ring
    rw [Int.fract_eq_iff]
    refine ⟨?_, ?_, (h : ℤ), by push_cast; ring⟩
    · rw [e5]; positivity
    · rw [e5, div_lt_one hq]
      have : ((h + p ^ i * l : ℕ) : ℚ) < ((p ^ f - 1 : ℕ) : ℚ) := by exact_mod_cast hlt
      rwa [Nat.cast_sub (by omega), Nat.cast_add, Nat.cast_mul, Nat.cast_pow, Nat.cast_pow,
        Nat.cast_one] at this
  rw [sum_congr rfl h1, sum_sub_distrib, ← sum_mul]
  -- Legendre's formula for the digit sum
  have h2 : (p - 1) * ∑ i ∈ range f, n / p ^ (f - i) + (Nat.digits p n).sum = n := by
    have h3 : ∀ f n : ℕ, n < p ^ f →
        (p - 1) * ∑ i ∈ range f, n / p ^ (i + 1) + (Nat.digits p n).sum = n := by
      intro f
      induction f with
      | zero => intro n hn; rw [pow_zero, Nat.lt_one_iff] at hn; subst hn; simp
      | succ f ih =>
        intro n hn
        rcases Nat.eq_zero_or_pos n with rfl | h0
        · simp
        · have h4 := ih (n / p) (Nat.div_lt_of_lt_mul (by rwa [pow_succ'] at hn))
          rw [Nat.digits_def' hp h0, List.sum_cons, sum_range_succ', zero_add, pow_one]
          rw [sum_congr rfl fun i _ => by rw [pow_succ', ← Nat.div_div_eq_div_mul]]
          have h5 := Nat.div_add_mod n p
          obtain ⟨c, rfl⟩ : ∃ c, p = c + 1 := ⟨p - 1, by omega⟩
          rw [Nat.add_sub_cancel] at h4 ⊢
          rw [add_mul, one_mul] at h5
          rw [mul_add]; omega
    have h4 := h3 f n (by omega)
    rwa [← sum_range_reflect, sum_congr rfl fun i hi => by
      rw [show f - 1 - i + 1 = f - i by have := mem_range.mp hi; omega]] at h4
  have h3 : ((p : ℚ) - 1) * ((∑ i ∈ range f, n / p ^ (f - i) : ℕ) : ℚ)
      + (((Nat.digits p n).sum : ℕ) : ℚ) = n := by
    have := congrArg (Nat.cast : ℕ → ℚ) h2
    rwa [Nat.cast_add, Nat.cast_mul, Nat.cast_sub hp.le, Nat.cast_one] at this
  have h4 : (∑ i ∈ range f, (p : ℚ) ^ i) * (p - 1) = p ^ f - 1 := geom_sum_mul _ _
  have h5 : ((p : ℚ) ^ f - 1) * (n / (p ^ f - 1)) = n := mul_div_cancel₀ _ hq.ne'
  rw [Nat.cast_sum] at h3
  linear_combination h3 - (n / ((p : ℚ) ^ f - 1)) * h4 - h5

/-- The digit sums of `n` and `p^f - 1 - n` add up to `(p - 1) f`. -/
theorem digits_sum_add (p : ℕ) (hp : 1 < p) (f n : ℕ) (h0 : 0 < n) (hn : n < p ^ f - 1) :
    (Nat.digits p n).sum + (Nat.digits p (p ^ f - 1 - n)).sum = (p - 1) * f := by
  have hq : (0 : ℚ) < (p : ℚ) ^ f - 1 := by
    have : (1 : ℚ) < (p : ℚ) ^ f := by exact_mod_cast (by omega : 1 < p ^ f)
    linarith
  have h1 : ((((Nat.digits p n).sum + (Nat.digits p (p ^ f - 1 - n)).sum : ℕ)) : ℚ)
      = (((p - 1) * f : ℕ) : ℚ) := by
    rw [Nat.cast_add, digits_sum_eq p hp f n hn, digits_sum_eq p hp f _ (by omega), ← mul_add,
      ← sum_add_distrib, Nat.cast_mul, Nat.cast_sub hp.le, Nat.cast_one]
    congr 1
    rw [sum_congr rfl (g := fun _ => (1 : ℚ)), sum_const, card_range, nsmul_eq_mul, mul_one]
    intro i hi
    have e1 : (p : ℚ) ^ i * (((p ^ f - 1 - n : ℕ) : ℚ) / (p ^ f - 1))
        = ((p ^ i : ℕ) : ℤ) + -((p : ℚ) ^ i * (n / (p ^ f - 1))) := by
      rw [Nat.cast_sub hn.le, Nat.cast_sub (by omega)]; push_cast
      rw [sub_div, div_self hq.ne']; ring
    rw [e1, Int.fract_intCast_add, Int.fract_neg, add_sub_cancel]
    intro h
    obtain ⟨-, -, z, hz⟩ := Int.fract_eq_iff.mp h
    rw [sub_zero, mul_div_assoc', div_eq_iff hq.ne'] at hz
    have h2 : ((p ^ f - 1 : ℕ) : ℤ) ∣ ((p ^ i : ℕ) : ℤ) * n := ⟨z, by
      have : (((p ^ i : ℕ) : ℤ) * n : ℚ) = ((p ^ f - 1 : ℕ) : ℤ) * z := by
        push_cast [Nat.cast_sub (show 1 ≤ p ^ f by omega)]; linarith
      exact_mod_cast this⟩
    have h3 : (p ^ f - 1) ∣ p ^ i * n := by exact_mod_cast h2
    have h4 : Nat.Coprime (p ^ f - 1) (p ^ i) := by
      refine Nat.Coprime.pow_right _ ?_
      have h5 : f ≠ 0 := by rintro rfl; simp at hn
      have h6 := (Nat.coprime_self_sub_left (show 1 ≤ p ^ f by omega)).mpr (Nat.coprime_one_left (p ^ f))
      exact Nat.Coprime.coprime_dvd_right (dvd_pow_self p h5) h6
    exact absurd (Nat.le_of_dvd h0 (h4.dvd_of_dvd_mul_left h3)) (by omega)
  exact_mod_cast h1

end Stickelberger
