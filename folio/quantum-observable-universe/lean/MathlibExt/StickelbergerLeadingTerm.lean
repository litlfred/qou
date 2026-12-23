import MathlibExt.Stickelberger.DigitSum

/-!
# Stickelberger's congruence over a field with `q` elements: the leading term

In the setting of `Stickelberger.InverseTeichmuller` (`red : O → κ`, `red (τ x) = ι(x)⁻¹`), take an
additive character `ψ` invariant under Frobenius, `ψ(x^p) = ψ(x)`. For `n < q - 1` with base-`p`
digits `n_i`, `g(τ^n) = g(τ)^{s(n)} w` with `w` a unit and
`red(w) · ∏_i n_i! = (-1)^{s(n)+1}`, `s(n) = Σ_i n_i` (`gaussSum_pow_eq_mul`). This is the
leading term `g(ω^{-n}) ≡ -π^{s(n)} / ∏_i n_i!` of Stickelberger's congruence, in a form free of
any uniformizer.

The proof is the induction of `InverseTeichmuller.associated_gaussSum_pow` with the units tracked:
`g(τ^{pk}) = g(τ^k)` because Frobenius fixes `ψ`, and `g(τ^{k+1}) J(τ, τ^k) = g(τ) g(τ^k)` with
`red J(τ, τ^k) = -(k+1)` when `p ∤ k+1`.

Refs: L. Stickelberger, *Über eine Verallgemeinerung der Kreistheilung*, Math. Ann. 37 (1890)
321–367; L. Washington, *Introduction to Cyclotomic Fields*, §6.2.
-/

set_option autoImplicit false
open Finset

namespace Stickelberger

/-- The product of the factorials of the base-`p` digits of `n`. -/
def digitFactorial (p n : ℕ) : ℕ := ((Nat.digits p n).map Nat.factorial).prod

section Local
variable {F : Type*} [CommRing F] [IsDomain F] [Fintype F] {O : Type*} [CommRing O] [IsDomain O]
  {κ : Type*} [CommRing κ] [IsDomain κ]

/-- `g(χ^p, ψ) = g(χ, ψ)` when `ψ` is invariant under Frobenius. -/
theorem gaussSum_pow_char_of_frob (p : ℕ) [Fact p.Prime] [CharP F p] (χ : MulChar F O)
    {ψ : AddChar F O} (hfrob : ∀ x, ψ (x ^ p) = ψ x) :
    gaussSum (χ ^ p) ψ = gaussSum χ ψ := by
  obtain ⟨_, rfl⟩ := exists_field F
  have hp0 : p ≠ 0 := (Fact.out : p.Prime).ne_zero
  let e : F ≃+* F := frobeniusEquiv F p
  unfold gaussSum
  refine Fintype.sum_equiv e.toEquiv _ _ fun x => ?_
  have h2 : e.toEquiv x = x ^ p := rfl
  rw [h2, hfrob, MulChar.pow_apply' χ hp0, map_pow]

namespace InverseTeichmuller
variable {red : O →+* κ} {ι : F →+* κ} {τ : MulChar F O} (H : InverseTeichmuller red ι τ)
include H

/-- `red J(τ, τ^n) = -(n+1)`. -/
theorem red_jacobiSum (n : ℕ) (hn : n + 1 < Fintype.card F - 1) (h0 : n ≠ 0) :
    red (jacobiSum τ (τ ^ n)) = -((n + 1 : ℕ) : κ) := by
  obtain ⟨_, rfl⟩ := exists_field F
  have h1 : red (jacobiSum τ (τ ^ n)) = ι (((Fintype.card F - 1 - n : ℕ) : F)) := by
    rw [← sum_pow_mul_one_sub_pow (F := F) _ (by omega) (by omega), jacobiSum, map_sum, map_sum]
    refine sum_congr rfl fun x _ => ?_
    have h2 := H.red_pow 1 (by omega) one_ne_zero x
    rw [pow_one, Nat.sub_sub] at h2
    rw [map_mul, h2, H.red_pow n (by omega) h0, ← map_mul]
  rw [h1, Nat.cast_sub (by omega), Nat.cast_sub (by omega), FiniteField.cast_card_eq_zero]
  simp only [map_sub, map_zero, map_natCast, map_one]
  push_cast
  ring

/-- **The leading term of Stickelberger's congruence.** For `ψ` primitive and invariant under
Frobenius and `n < q - 1`, `g(τ^n) = g(τ)^{s(n)} w` with `w` a unit and
`red(w) · ∏_i n_i! = (-1)^{s(n)+1}`. -/
theorem gaussSum_pow_eq_mul (p : ℕ) [hp : Fact p.Prime] [CharP F p] {ψ : AddChar F O}
    (hψ : ψ.IsPrimitive) (hfrob : ∀ x, ψ (x ^ p) = ψ x) (n : ℕ) (hn : n < Fintype.card F - 1) :
    ∃ w : O, IsUnit w ∧ gaussSum (τ ^ n) ψ = gaussSum τ ψ ^ (Nat.digits p n).sum * w ∧
      red w * (digitFactorial p n : κ) = (-1) ^ ((Nat.digits p n).sum + 1) := by
  obtain ⟨_, rfl⟩ := exists_field F
  haveI : CharP κ p := (RingHom.charP_iff_charP ι p).1 inferInstance
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    rcases Nat.eq_zero_or_pos n with rfl | h0
    · refine ⟨-1, isUnit_one.neg, ?_, ?_⟩
      · rw [pow_zero, Nat.digits_zero, List.sum_nil, pow_zero, one_mul]
        have h2 := AddChar.sum_eq_zero_of_ne_one (ψ := ψ) (by
          intro h; exact hψ one_ne_zero (by rw [AddChar.mulShift_one, h]))
        have h3 : ∑ x : F, ((1 : MulChar F O) x * ψ x - ψ x) = -1 := by
          rw [Fintype.sum_eq_single (0 : F) fun x hx => by
              rw [MulChar.one_apply (Ne.isUnit hx), one_mul, sub_self],
            MulChar.map_nonunit _ not_isUnit_zero, zero_mul, AddChar.map_zero_eq_one, zero_sub]
        rwa [sum_sub_distrib, h2, sub_zero] at h3
      · simp [digitFactorial]
    · by_cases hd : p ∣ n
      · obtain ⟨k, rfl⟩ := hd
        have hk : 0 < k := Nat.pos_of_mul_pos_left h0
        have hkn : k < p * k := lt_mul_of_one_lt_left hk hp.out.one_lt
        have hdig : Nat.digits p (p * k) = 0 :: Nat.digits p k := by
          rw [Nat.digits_def' hp.out.one_lt h0, Nat.mul_mod_right,
            Nat.mul_div_cancel_left _ hp.out.pos]
        obtain ⟨w, hw, h1, h2⟩ := ih k hkn (by omega)
        refine ⟨w, hw, ?_, ?_⟩
        · rw [hdig, List.sum_cons, zero_add, mul_comm p k, pow_mul,
            gaussSum_pow_char_of_frob p (τ ^ k) hfrob, h1]
        · rw [digitFactorial, hdig, List.map_cons, List.prod_cons, Nat.factorial_zero, one_mul,
            List.sum_cons, zero_add]
          exact h2
      · obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
        have hlt := Nat.mod_lt (k + 1) hp.out.pos
        have hne : (k + 1) % p ≠ 0 := fun h => hd (Nat.dvd_of_mod_eq_zero h)
        have e1 : p * ((k + 1) / p) + (k + 1) % p = k + 1 := Nat.div_add_mod _ _
        have e2 : k = (k + 1) % p - 1 + p * ((k + 1) / p) := by omega
        have e3 : k % p = (k + 1) % p - 1 := by
          conv_lhs => rw [e2, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (by omega)]
        have e4 : k / p = (k + 1) / p := by
          conv_lhs => rw [e2, Nat.add_mul_div_left _ _ hp.out.pos,
            Nat.div_eq_of_lt (show (k + 1) % p - 1 < p by omega), zero_add]
        rcases Nat.eq_zero_or_pos k with rfl | hk0
        · refine ⟨1, isUnit_one, ?_, ?_⟩
          · rw [Nat.digits_of_lt p 1 one_ne_zero hp.out.one_lt]; simp
          · rw [digitFactorial, Nat.digits_of_lt p 1 one_ne_zero hp.out.one_lt]; simp
        -- digits of `k` and `k+1` differ only in the last place
        have hdk : Nat.digits p k = k % p :: Nat.digits p (k / p) :=
          Nat.digits_def' hp.out.one_lt hk0
        have hdk1 : Nat.digits p (k + 1) = (k % p + 1) :: Nat.digits p (k / p) := by
          rw [Nat.digits_def' hp.out.one_lt (by omega), e4, e3, Nat.sub_add_cancel (by omega)]
        obtain ⟨w, hw, h1, h2⟩ := ih k (Nat.lt_succ_self k) (by omega)
        have hJ := H.isUnit_jacobiSum k hn hk0.ne'
          (fun h => hd ((CharP.cast_eq_zero_iff F p _).mp h))
        have hgs := jacobiSum_mul_nontrivial (χ := τ) (φ := τ ^ k)
          (by rw [← pow_succ']; exact H.pow_ne_one _ hn (Nat.succ_ne_zero k)) ψ
        rw [← pow_succ'] at hgs
        refine ⟨w * ↑hJ.unit⁻¹, hw.mul (Units.isUnit _), ?_, ?_⟩
        · -- `g(τ^{k+1}) = g(τ) g(τ^k) J⁻¹`
          have : gaussSum (τ ^ (k + 1)) ψ = gaussSum τ ψ * gaussSum (τ ^ k) ψ * ↑hJ.unit⁻¹ := by
            rw [← hgs, mul_assoc, IsUnit.mul_val_inv, mul_one]
          rw [this, h1, hdk1, hdk, List.sum_cons, List.sum_cons,
            show k % p + 1 + (Nat.digits p (k / p)).sum = k % p + (Nat.digits p (k / p)).sum + 1
              by omega, pow_succ]
          ring
        · have hred : red (jacobiSum τ (τ ^ k)) = -((k + 1 : ℕ) : κ) :=
            H.red_jacobiSum k hn hk0.ne'
          have hJ0 : red (jacobiSum τ (τ ^ k)) * red ↑hJ.unit⁻¹ = 1 := by
            rw [← map_mul, IsUnit.mul_val_inv, map_one]
          have hcast : ((k + 1 : ℕ) : κ) = ((k % p + 1 : ℕ) : κ) := by
            rw [CharP.cast_eq_mod κ p (k + 1), CharP.cast_eq_mod κ p (k % p + 1),
              Nat.add_mod k 1 p, Nat.add_mod (k % p) 1 p, Nat.mod_mod]
          rw [hred, hcast] at hJ0
          rw [digitFactorial, hdk1, List.map_cons, List.prod_cons, Nat.factorial_succ,
            List.sum_cons, Nat.cast_mul, Nat.cast_mul]
          rw [digitFactorial, hdk, List.map_cons, List.prod_cons, Nat.cast_mul,
            List.sum_cons] at h2
          rw [map_mul, pow_succ]
          linear_combination (-(red w * ((k % p).factorial : κ) *
            (((Nat.digits p (k / p)).map Nat.factorial).prod : κ))) * hJ0 + (-1 : κ) * h2
end InverseTeichmuller
end Local
end Stickelberger
