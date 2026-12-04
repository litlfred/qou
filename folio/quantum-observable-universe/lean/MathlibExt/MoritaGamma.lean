import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.NumberTheory.GaussSum
import Mathlib.RingTheory.PrincipalIdealDomain

/-!
# Morita's `p`-adic Γ-function, built from congruences

For an odd prime `p`, Morita's `p`-adic Γ-function is, on the natural numbers,

  `Γ_p(n) = (−1)^n ∏_{0 ≤ j < n, p ∤ j} j`.

Everything in this file is algebra: finite products in `ℤ` and `ZMod (p^e)`, and the inverse
limit `ℤ_p = lim ZMod (p^e)`.

* `gammaNat_succ` : the recurrence `Γ_p(n+1) = −n Γ_p(n)` for `p ∤ n`, `−Γ_p(n)` for `p ∣ n`.
* `prod_units_zmod_prime_pow` : **Wilson's theorem for `p^e`** — the product of all units of
  `ZMod (p^e)` is `−1` (`p` odd). Proof: pair each unit with its inverse; the only self-inverse
  units are `±1`.
* `gammaNat_add_mul` : **`p`-adic continuity** `Γ_p(n + p^e m) ≡ Γ_p(n) mod p^e`.
* `gammaZp` : the extension `Γ_p : ℤ_p → ℤ_p`, by `PadicInt.lift`; `toZModPow_gammaZp` says it
  is computed level by level from `gammaNat`.
* `gammaNat_half_sq` : `Γ_p((p^e+1)/2)² ≡ (−1)^{(p+1)/2} mod p^e`, and
  `gammaZp_half_sq` : **`Γ_p(1/2)² = (−1)^{(p+1)/2}`** in `ℤ_p`.
* `gaussSum_eq_or_neg` : **the quadratic Gross–Koblitz formula up to sign.** In any domain where
  `π^{p−1} = −p`, the quadratic Gauss sum is `± π^{(p−1)/2} Γ_p(1/2)`; with Mathlib's
  `gaussSum_sq` this applies to `gaussSum χ ψ` for the quadratic character.
* `GrossKoblitz` : the general Gross–Koblitz formula (Gross–Koblitz 1979), as a named cited
  class. Its proof (Dwork's Frobenius / Coleman) is not formalised here; only the quadratic case
  up to sign is proved.

Link to the finite level: `HeckeTemperleyLieb/TLGaussSumModulus.lean` proves the norm identity
`G(ω)G(ω⁻¹) = ±ℓ` for the Temperley–Lieb Gauss sums; Gross–Koblitz expresses the same Gauss sums
through `Γ_p` at the finite place, the `p`-adic twin of Chowla–Selberg.

Sorry-free, axiom-free.
-/

namespace QOU.MathlibExt.MoritaGamma

open Finset PadicInt

/-- The factor `j` if `p ∤ j`, else `1`. -/
def unitPart (p j : ℕ) : ℤ := if p ∣ j then 1 else (j : ℤ)

/-- Morita's `Γ_p` on `ℕ`: `Γ_p(n) = (−1)^n ∏_{j < n, p ∤ j} j`. -/
def gammaNat (p n : ℕ) : ℤ := (-1) ^ n * ∏ j ∈ range n, unitPart p j

@[simp] theorem gammaNat_zero (p : ℕ) : gammaNat p 0 = 1 := by simp [gammaNat]

/-- The functional equation of `Γ_p`: `Γ_p(n+1) = −(unitPart n) Γ_p(n)`. -/
theorem gammaNat_succ (p n : ℕ) : gammaNat p (n + 1) = -unitPart p n * gammaNat p n := by
  simp only [gammaNat, prod_range_succ, pow_succ]; ring

theorem gammaNat_succ_of_not_dvd {p n : ℕ} (h : ¬ p ∣ n) :
    gammaNat p (n + 1) = -(n : ℤ) * gammaNat p n := by
  rw [gammaNat_succ, unitPart, if_neg h]

theorem gammaNat_succ_of_dvd {p n : ℕ} (h : p ∣ n) : gammaNat p (n + 1) = -gammaNat p n := by
  rw [gammaNat_succ, unitPart, if_pos h]; ring

/-! ## Wilson's theorem for `p^e` -/

section Wilson

variable {p : ℕ} [hp : Fact p.Prime]

/-- In `ZMod (p^e)`, `p` odd, the only square roots of `1` are `±1`. -/
theorem sq_eq_one_zmod_prime_pow (hp2 : p ≠ 2) {e : ℕ} (x : ZMod (p ^ e)) (hx : x * x = 1) :
    x = 1 ∨ x = -1 := by
  have hirr : Irreducible (p : ℤ) := (Nat.prime_iff_prime_int.mp hp.out).irreducible
  obtain ⟨a, rfl⟩ : ∃ a : ℤ, (a : ZMod (p ^ e)) = x := ⟨x.valMinAbs, by simp⟩
  have hdvd : ((p ^ e : ℕ) : ℤ) ∣ (a - 1) * (a + 1) := by
    rw [← ZMod.intCast_zmod_eq_zero_iff_dvd]; push_cast
    linear_combination hx
  push_cast at hdvd
  by_cases h1 : (p : ℤ) ∣ a - 1
  · have h2 : ¬ (p : ℤ) ∣ a + 1 := by
      intro h2
      have : (p : ℤ) ∣ 2 := by
        have := dvd_sub h2 h1; ring_nf at this; simpa using this
      have : p ∣ 2 := by exact_mod_cast this
      rcases (Nat.prime_dvd_prime_iff_eq hp.out Nat.prime_two).mp this with rfl
      exact hp2 rfl
    have hc : IsCoprime ((p : ℤ) ^ e) (a + 1) := ((hirr.coprime_iff_not_dvd).mpr h2).pow_left
    have := hc.dvd_of_dvd_mul_right hdvd
    left
    have : ((a - 1 : ℤ) : ZMod (p ^ e)) = 0 := by
      rw [ZMod.intCast_zmod_eq_zero_iff_dvd]; exact_mod_cast this
    push_cast at this; linear_combination this
  · have hc : IsCoprime ((p : ℤ) ^ e) (a - 1) := ((hirr.coprime_iff_not_dvd).mpr h1).pow_left
    have := hc.dvd_of_dvd_mul_left hdvd
    right
    have : ((a + 1 : ℤ) : ZMod (p ^ e)) = 0 := by
      rw [ZMod.intCast_zmod_eq_zero_iff_dvd]; exact_mod_cast this
    push_cast at this; linear_combination this

/-- **Wilson for prime powers.** The product of all units of `ZMod (p^e)` is `−1`, `p` odd,
`e ≥ 1`. -/
theorem prod_units_zmod_prime_pow (hp2 : p ≠ 2) {e : ℕ} (he : 1 ≤ e) :
    ∏ u : (ZMod (p ^ e))ˣ, (u : ZMod (p ^ e)) = -1 := by
  have hN : 2 < p ^ e := by
    have h3 : 3 ≤ p := by
      have := hp.out.two_le; omega
    calc 2 < 3 := by norm_num
      _ ≤ p := h3
      _ = p ^ 1 := (pow_one p).symm
      _ ≤ p ^ e := Nat.pow_le_pow_right hp.out.pos he
  haveI : Fact (1 < p ^ e) := ⟨by omega⟩
  have hne : (1 : (ZMod (p ^ e))ˣ) ≠ -1 := by
    intro h
    have h' : ((1 : (ZMod (p ^ e))ˣ) : ZMod (p ^ e)) = ((-1 : (ZMod (p ^ e))ˣ) : ZMod (p ^ e)) :=
      congrArg _ h
    simp only [Units.val_one, Units.val_neg] at h'
    have : ((2 : ℕ) : ZMod (p ^ e)) = 0 := by push_cast; linear_combination h'
    rw [ZMod.natCast_eq_zero_iff] at this
    exact absurd (Nat.le_of_dvd (by norm_num) this) (by omega)
  set S : Finset (ZMod (p ^ e))ˣ := univ \ {1, -1}
  have hsplit : (univ : Finset (ZMod (p ^ e))ˣ) = insert 1 (insert (-1) S) := by
    ext u; by_cases h1 : u = 1 <;> by_cases h2 : u = -1 <;> simp [S, h1, h2]
  have hS : ∏ u ∈ S, (u : ZMod (p ^ e)) = 1 := by
    refine prod_involution (fun u _ => u⁻¹) ?_ ?_ ?_ ?_
    · intro u _; simp
    · intro u hu _ heq
      simp only at heq
      have hu' : u ≠ 1 ∧ u ≠ -1 := by simpa [S] using hu
      have hsq : (u : ZMod (p ^ e)) * u = 1 := by
        have : u * u = 1 := by
          calc u * u = u * u⁻¹ := by rw [heq]
            _ = 1 := mul_inv_cancel u
        have := congrArg Units.val this; simpa using this
      rcases sq_eq_one_zmod_prime_pow hp2 _ hsq with h | h
      · exact hu'.1 (Units.ext (by simpa using h))
      · exact hu'.2 (Units.ext (by simpa using h))
    · intro u hu
      have hu' : u ≠ 1 ∧ u ≠ -1 := by simpa [S] using hu
      simp only [S, mem_sdiff, mem_univ, mem_insert, mem_singleton, true_and, not_or]
      refine ⟨fun h => hu'.1 ?_, fun h => hu'.2 ?_⟩
      · simpa using congrArg (·⁻¹) h
      · have := congrArg (·⁻¹) h; simpa using this
    · intro u _; simp
  have h1S : (1 : (ZMod (p ^ e))ˣ) ∉ insert (-1) S := by
    simp [S, hne]
  have hm1S : (-1 : (ZMod (p ^ e))ˣ) ∉ S := by simp [S]
  rw [hsplit, prod_insert h1S, prod_insert hm1S, hS]; simp

/-- The product of `unitPart p j` over a full period `j < p^e` is `−1` in `ZMod (p^e)`. -/
theorem prod_unitPart_period (hp2 : p ≠ 2) {e : ℕ} (he : 1 ≤ e) :
    (∏ j ∈ range (p ^ e), (unitPart p j : ZMod (p ^ e))) = -1 := by
  haveI : NeZero (p ^ e) := ⟨pow_ne_zero _ hp.out.ne_zero⟩
  have hcop : ∀ j, ¬ p ∣ j → j.Coprime (p ^ e) := fun j hj =>
    Nat.Coprime.pow_right _ ((Nat.coprime_comm.mp ((Nat.Prime.coprime_iff_not_dvd hp.out).mpr hj)))
  have h1 : (∏ j ∈ range (p ^ e), (unitPart p j : ZMod (p ^ e))) =
      ∏ j ∈ (range (p ^ e)).filter (fun j => ¬ p ∣ j), ((j : ℕ) : ZMod (p ^ e)) := by
    rw [prod_filter]; refine prod_congr rfl fun j _ => ?_
    by_cases h : p ∣ j <;> simp [unitPart, h]
  rw [h1, ← prod_units_zmod_prime_pow hp2 he]
  refine prod_bij (fun j hj => ZMod.unitOfCoprime j (hcop j (mem_filter.mp hj).2))
    (fun _ _ => mem_univ _) ?_ ?_ ?_
  · intro a ha b hb hab
    have := congrArg (fun u : (ZMod (p ^ e))ˣ => (u : ZMod (p ^ e)).val) hab
    simp only [ZMod.coe_unitOfCoprime, ZMod.val_natCast] at this
    rwa [Nat.mod_eq_of_lt (mem_range.mp (mem_filter.mp ha).1),
      Nat.mod_eq_of_lt (mem_range.mp (mem_filter.mp hb).1)] at this
  · intro u _
    refine ⟨(u : ZMod (p ^ e)).val, mem_filter.mpr ⟨mem_range.mpr (ZMod.val_lt _), ?_⟩, ?_⟩
    · intro hd
      have hc := ZMod.val_coe_unit_coprime u
      have : p ∣ Nat.gcd (u : ZMod (p ^ e)).val (p ^ e) :=
        Nat.dvd_gcd hd (dvd_pow_self p (by omega))
      rw [hc] at this; exact hp.out.one_lt.ne' (Nat.dvd_one.mp this)
    · ext; simp
  · intro j _; simp

end Wilson

/-! ## `p`-adic continuity -/

section Continuity

variable {p : ℕ} [hp : Fact p.Prime]

omit hp in
theorem prod_unitPart_add_period {e : ℕ} (he : 1 ≤ e) (n : ℕ) :
    (∏ j ∈ range (n + p ^ e), (unitPart p j : ZMod (p ^ e))) =
      (∏ j ∈ range n, (unitPart p j : ZMod (p ^ e))) *
        ∏ j ∈ range (p ^ e), (unitPart p j : ZMod (p ^ e)) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [show n + 1 + p ^ e = (n + p ^ e) + 1 by ring, prod_range_succ, ih, prod_range_succ]
    have hpN : p ∣ p ^ e := dvd_pow_self p (by omega)
    have : (unitPart p (n + p ^ e) : ZMod (p ^ e)) = unitPart p n := by
      unfold unitPart
      by_cases h : p ∣ n
      · rw [if_pos h, if_pos (dvd_add h hpN)]
      · rw [if_neg h, if_neg (fun h' => h ((Nat.dvd_add_right hpN).mp (by rwa [add_comm] at h')))]
        rw [Nat.cast_add, Int.cast_add, Int.cast_natCast, Int.cast_natCast, ZMod.natCast_self,
          add_zero]
    rw [this]; ring

/-- **Continuity of `Γ_p`.** `Γ_p(n + p^e m) ≡ Γ_p(n) mod p^e` for odd `p`, `e ≥ 1`. -/
theorem gammaNat_add_mul (hp2 : p ≠ 2) {e : ℕ} (he : 1 ≤ e) (n m : ℕ) :
    (gammaNat p (n + p ^ e * m) : ZMod (p ^ e)) = gammaNat p n := by
  induction m with
  | zero => simp
  | succ m ih =>
    have hodd : Odd (p ^ e) := (hp.out.eq_two_or_odd'.resolve_left hp2).pow
    have key : (gammaNat p (n + p ^ e * m + p ^ e) : ZMod (p ^ e)) =
        gammaNat p (n + p ^ e * m) := by
      simp only [gammaNat]; push_cast
      rw [prod_unitPart_add_period he, prod_unitPart_period hp2 he, pow_add, hodd.neg_one_pow]
      ring
    rw [show n + p ^ e * (m + 1) = n + p ^ e * m + p ^ e by ring, key, ih]

end Continuity

/-! ## The value at `1/2` -/

section Half

variable {p : ℕ} [hp : Fact p.Prime]

/-- `Γ_p((p^e+1)/2)² ≡ (−1)^{(p+1)/2} mod p^e`. -/
theorem gammaNat_half_sq (hp2 : p ≠ 2) {e : ℕ} (he : 1 ≤ e) :
    ((gammaNat p ((p ^ e + 1) / 2) : ZMod (p ^ e))) ^ 2 = (-1) ^ ((p + 1) / 2) := by
  obtain ⟨b, hb⟩ : ∃ b, p = 2 * b + 1 := (hp.out.eq_two_or_odd'.resolve_left hp2).exists_bit1
  obtain ⟨a, ha⟩ : ∃ a, p ^ (e - 1) = 2 * a + 1 :=
    ((hp.out.eq_two_or_odd'.resolve_left hp2).pow).exists_bit1
  have hN : p ^ e = p * (2 * a + 1) := by
    rw [← ha, ← pow_succ']; congr 1; omega
  set N := p ^ e with hNdef
  set M := p * a + b with hM
  have hn : (N + 1) / 2 = M + 1 := by
    rw [hN, hM, hb]; ring_nf; omega
  have hNM : N = (M + 1) + M := by
    rw [hN, hM, hb]; ring
  rw [hn]
  set f : ℕ → ZMod N := fun j => (unitPart p j : ZMod N) with hf
  set A := ∏ j ∈ range (M + 1), f j with hA
  have hW : ∏ j ∈ range N, f j = -1 := prod_unitPart_period hp2 he
  have hpN : p ∣ N := hNdef ▸ dvd_pow_self p (by omega)
  -- second half reflected
  have hrefl : ∏ j ∈ range M, f (M + 1 + j) =
      (-1) ^ ((range M).filter (fun j => ¬ p ∣ j + 1)).card * ∏ j ∈ range M, f (j + 1) := by
    rw [← prod_range_reflect (fun j => f (M + 1 + j)) M]
    have hterm : ∀ j ∈ range M, f (M + 1 + (M - 1 - j)) =
        (if ¬ p ∣ j + 1 then (-1 : ZMod N) else 1) * f (j + 1) := by
      intro j hj
      have hjM := mem_range.mp hj
      have heq : M + 1 + (M - 1 - j) = N - (j + 1) := by omega
      rw [heq]
      have hle : j + 1 ≤ N := by omega
      by_cases h : p ∣ j + 1
      · have h' : p ∣ N - (j + 1) := Nat.dvd_sub hpN h
        simp [hf, unitPart, h, h']
      · have h' : ¬ p ∣ N - (j + 1) := by
          intro h'
          have := Nat.dvd_sub hpN h'
          rw [show N - (N - (j + 1)) = j + 1 by omega] at this
          exact h this
        simp only [hf, unitPart, h, h', if_false, not_false_eq_true, if_true]
        rw [Nat.cast_sub hle]; push_cast; simp
    rw [prod_congr rfl hterm, prod_mul_distrib, prod_ite, prod_const_one, mul_one, prod_const]
  have hA' : A = ∏ j ∈ range M, f (j + 1) := by
    rw [hA, prod_range_succ']; simp [hf, unitPart]
  have hsplit : ∏ j ∈ range N, f j = A * ((-1) ^ ((range M).filter (fun j => ¬ p ∣ j + 1)).card * A) := by
    have hr : range N = range ((M + 1) + M) := by rw [← hNM]
    rw [hr, prod_range_add]
    rw [hrefl, ← hA']
  -- count
  have hcount : ((range M).filter (fun j => ¬ p ∣ j + 1)).card = 2 * a * b + b := by
    have hdiv : ((range M).filter (fun j => p ∣ j + 1)).card = a := by
      have : ((range M).filter (fun j => p ∣ j + 1)).map ⟨(· + 1), add_left_injective 1⟩ =
          (Ioc 0 M).filter (fun x => p ∣ x) := by
        ext x; simp only [mem_map, mem_filter, mem_range, mem_Ioc, Function.Embedding.coeFn_mk]
        constructor
        · rintro ⟨j, ⟨hj, hd⟩, rfl⟩; exact ⟨⟨by omega, by omega⟩, hd⟩
        · rintro ⟨⟨h0, hM'⟩, hd⟩; exact ⟨x - 1, ⟨by omega, by rwa [Nat.sub_add_cancel h0]⟩, by omega⟩
      rw [← card_map, this, Nat.Ioc_filter_dvd_card_eq_div, hM]
      rw [show p * a + b = b + p * a by ring, Nat.add_mul_div_left _ _ hp.out.pos,
        Nat.div_eq_of_lt (by omega)]; simp
    have htot := filter_card_add_filter_neg_card_eq_card (s := range M) (fun j => p ∣ j + 1)
    rw [hdiv, card_range] at htot
    have hpa : p * a = 2 * a * b + a := by rw [hb]; ring
    omega
  rw [hW, hcount] at hsplit
  have hsq : ((-1 : ZMod N) ^ (2 * a * b + b)) = (-1) ^ b := by
    rw [pow_add, show 2 * a * b = 2 * (a * b) by ring, pow_mul]; simp
  rw [hsq] at hsplit
  have hgam : (gammaNat p (M + 1) : ZMod N) = (-1) ^ (M + 1) * A := by
    simp [gammaNat, hA, hf]
  rw [hgam, mul_pow, ← pow_mul, show (M + 1) * 2 = 2 * (M + 1) by ring, pow_mul, neg_one_sq,
    one_pow, one_mul, show (p + 1) / 2 = b + 1 by omega]
  have hb2 : ((-1 : ZMod N) ^ b) * (-1) ^ b = 1 := by rw [← mul_pow]; simp
  calc A ^ 2 = ((-1) ^ b * (-1) ^ b) * A ^ 2 := by rw [hb2, one_mul]
    _ = (-1) ^ b * (A * ((-1) ^ b * A)) := by ring
    _ = (-1) ^ b * (-1) := by rw [← hsplit]
    _ = (-1) ^ (b + 1) := by ring

end Half

/-! ## The extension to `ℤ_p` -/

section Padic

variable {p : ℕ} [hp : Fact p.Prime]

/-- The level-`k` approximation, as a ring hom out of `ℤ[X]` sending `X` to `Γ_p(n_k)`,
`n_k = (x mod p^k).val`. -/
noncomputable def levelHom (x : ℤ_[p]) (k : ℕ) : Polynomial ℤ →+* ZMod (p ^ k) :=
  Polynomial.eval₂RingHom (Int.castRingHom _) (gammaNat p (toZModPow k x).val : ZMod (p ^ k))

theorem levelHom_compat (hp2 : p ≠ 2) (x : ℤ_[p]) (k1 k2 : ℕ) (hk : k1 ≤ k2) :
    (ZMod.castHom (pow_dvd_pow p hk) (ZMod (p ^ k1))).comp (levelHom x k2) = levelHom x k1 := by
  apply Polynomial.ringHom_ext
  · intro a; simp [levelHom]
  · simp only [levelHom, RingHom.coe_comp, Function.comp_apply, Polynomial.coe_eval₂RingHom,
      Polynomial.eval₂_X, map_intCast]
    rcases Nat.eq_zero_or_pos k1 with h0 | hpos
    · subst h0
      haveI : Subsingleton (ZMod (p ^ 0)) := by rw [pow_zero]; infer_instance
      exact Subsingleton.elim _ _
    haveI : NeZero (p ^ k2) := ⟨pow_ne_zero _ hp.out.ne_zero⟩
    haveI : NeZero (p ^ k1) := ⟨pow_ne_zero _ hp.out.ne_zero⟩
    have hval : (toZModPow k1 x).val = (toZModPow k2 x).val % p ^ k1 := by
      rw [← zmod_cast_comp_toZModPow k1 k2 hk, RingHom.comp_apply, ZMod.castHom_apply,
        ZMod.cast_eq_val, ZMod.val_natCast]
    rw [hval]
    conv_lhs => rw [← Nat.mod_add_div (toZModPow k2 x).val (p ^ k1)]
    exact gammaNat_add_mul hp2 hpos _ _

/-- **Morita's `Γ_p : ℤ_p → ℤ_p`**, the inverse limit of `n ↦ Γ_p(n) mod p^k`. -/
noncomputable def gammaZp (hp2 : p ≠ 2) (x : ℤ_[p]) : ℤ_[p] :=
  PadicInt.lift (levelHom_compat hp2 x) Polynomial.X

theorem toZModPow_gammaZp (hp2 : p ≠ 2) (x : ℤ_[p]) (k : ℕ) :
    toZModPow k (gammaZp hp2 x) = (gammaNat p (toZModPow k x).val : ZMod (p ^ k)) := by
  have := congrArg (fun φ : Polynomial ℤ →+* ZMod (p ^ k) => φ Polynomial.X)
    (PadicInt.lift_spec (levelHom_compat hp2 x) k)
  simpa [levelHom, gammaZp] using this

/-- `Γ_p` agrees with Morita's product formula on `ℕ`. -/
theorem gammaZp_natCast (hp2 : p ≠ 2) (n : ℕ) : gammaZp hp2 (n : ℤ_[p]) = gammaNat p n := by
  rw [← ext_of_toZModPow]; intro k
  rw [toZModPow_gammaZp, map_natCast, map_intCast]
  rcases Nat.eq_zero_or_pos k with h0 | hpos
  · subst h0
    haveI : Subsingleton (ZMod (p ^ 0)) := by rw [pow_zero]; infer_instance
    exact Subsingleton.elim _ _
  haveI : NeZero (p ^ k) := ⟨pow_ne_zero _ hp.out.ne_zero⟩
  rw [ZMod.val_natCast]
  conv_rhs => rw [← Nat.mod_add_div n (p ^ k)]
  exact (gammaNat_add_mul hp2 hpos _ _).symm

/-- **`Γ_p(1/2)² = (−1)^{(p+1)/2}`** in `ℤ_p`, for any `h` with `2h = 1`. -/
theorem gammaZp_half_sq (hp2 : p ≠ 2) {h : ℤ_[p]} (hh : 2 * h = 1) :
    gammaZp hp2 h ^ 2 = (-1) ^ ((p + 1) / 2) := by
  rw [← ext_of_toZModPow]; intro k
  rcases Nat.eq_zero_or_pos k with h0 | hpos
  · subst h0
    haveI : Subsingleton (ZMod (p ^ 0)) := by rw [pow_zero]; infer_instance
    exact Subsingleton.elim _ _
  haveI : NeZero (p ^ k) := ⟨pow_ne_zero _ hp.out.ne_zero⟩
  have hodd : Odd (p ^ k) := (hp.out.eq_two_or_odd'.resolve_left hp2).pow
  obtain ⟨c, hc⟩ := hodd
  have h3 : 3 ≤ p ^ k := by
    have : 3 ≤ p := by have := hp.out.two_le; omega
    calc 3 ≤ p := this
      _ = p ^ 1 := (pow_one p).symm
      _ ≤ p ^ k := Nat.pow_le_pow_right hp.out.pos hpos
  have hlt : (p ^ k + 1) / 2 < p ^ k := by omega
  set c' : ZMod (p ^ k) := (((p ^ k + 1) / 2 : ℕ) : ZMod (p ^ k)) with hc'
  have hmod : toZModPow k h = c' := by
    have h2 : (2 : ZMod (p ^ k)) * toZModPow k h = 1 := by
      have := congrArg (toZModPow k) hh
      rwa [map_mul, map_one, map_ofNat] at this
    have h2' : (2 : ZMod (p ^ k)) * c' = 1 := by
      have e2 : 2 * ((p ^ k + 1) / 2) = p ^ k + 1 := by omega
      have := congrArg (fun n : ℕ => (n : ZMod (p ^ k))) e2
      simp only [Nat.cast_mul, Nat.cast_add, Nat.cast_one, Nat.cast_ofNat, ZMod.natCast_self,
        zero_add] at this
      rw [hc', this]
    calc toZModPow k h = (2 * c') * toZModPow k h := by rw [h2', one_mul]
      _ = c' * (2 * toZModPow k h) := by ring
      _ = c' := by rw [h2, mul_one]
  rw [map_pow, toZModPow_gammaZp, hmod, ZMod.val_natCast, Nat.mod_eq_of_lt hlt,
    gammaNat_half_sq hp2 hpos]
  simp

end Padic

/-! ## Gauss sums: the quadratic Gross–Koblitz formula up to sign -/

/-- **Quadratic Gross–Koblitz up to sign (algebraic core).** In a domain, if `g² = (−1)^{b} p`,
`π^{2b} = −p` and `γ² = (−1)^{b+1}`, then `g = ± π^b γ`. With `p = 2b + 1`, `γ = Γ_p(1/2)`
(`gammaZp_half_sq`) and `g` the quadratic Gauss sum (`gaussSum_sq`), this is the
Gross–Koblitz formula for the quadratic character, up to its sign. -/
theorem eq_or_neg_of_sq {K : Type*} [CommRing K] [NoZeroDivisors K] (b : ℕ) (P g π γ : K)
    (hg : g ^ 2 = (-1) ^ b * P) (hπ : π ^ (2 * b) = -P) (hγ : γ ^ 2 = (-1) ^ (b + 1)) :
    g = π ^ b * γ ∨ g = -(π ^ b * γ) := by
  rw [← sq_eq_sq_iff_eq_or_eq_neg, hg, mul_pow, ← pow_mul, mul_comm b 2, hπ, hγ, pow_succ]
  ring

/-- **Quadratic Gross–Koblitz up to sign, for Mathlib's Gauss sums.** Let `K` be a domain with an
algebra map from `ℤ_p` (`p` odd), `χ` a nontrivial quadratic character of `ZMod p` with
`χ(−1) = (−1)^{(p−1)/2}`, `ψ` a primitive additive character, and `π ∈ K` with `π^{p−1} = −p`.
Then `gaussSum χ ψ = ± π^{(p−1)/2} Γ_p(1/2)`. -/
theorem gaussSum_eq_or_neg {p : ℕ} [hp : Fact p.Prime] (hp2 : p ≠ 2)
    {K : Type*} [CommRing K] [IsDomain K] [Algebra ℤ_[p] K]
    {χ : MulChar (ZMod p) K} (hχ₁ : χ ≠ 1) (hχ₂ : χ.IsQuadratic)
    (hχm : χ (-1) = (-1) ^ ((p - 1) / 2))
    {ψ : AddChar (ZMod p) K} (hψ : ψ.IsPrimitive)
    {π : K} (hπ : π ^ (p - 1) = -(p : K)) {h : ℤ_[p]} (hh : 2 * h = 1) :
    gaussSum χ ψ = π ^ ((p - 1) / 2) * algebraMap ℤ_[p] K (gammaZp hp2 h) ∨
      gaussSum χ ψ = -(π ^ ((p - 1) / 2) * algebraMap ℤ_[p] K (gammaZp hp2 h)) := by
  have hodd : p % 2 = 1 := Nat.odd_iff.mp (hp.out.eq_two_or_odd'.resolve_left hp2)
  refine eq_or_neg_of_sq ((p - 1) / 2) (p : K) _ π _ ?_ ?_ ?_
  · rw [gaussSum_sq hχ₁ hχ₂ hψ, hχm, ZMod.card]
  · rw [show 2 * ((p - 1) / 2) = p - 1 by omega, hπ]
  · rw [← map_pow, gammaZp_half_sq hp2 hh, show (p - 1) / 2 + 1 = (p + 1) / 2 by omega]
    simp

/-! ## The general Gross–Koblitz formula (named, cited) -/

/-- Data for the Gross–Koblitz formula at an odd prime `p`: a domain `K` over `ℤ_p`, a
primitive additive character `ψ` of `ZMod p`, Dwork's `π` (`π^{p−1} = −p`, `ψ(1) ≡ 1 + π
mod π²` in `ℤ_p[π]`), and the Teichmüller character `ω` (values in `ℤ_p`, reducing to the
identity mod `p`). -/
structure GKDatum (p : ℕ) [Fact p.Prime] where
  K : Type
  [ring : CommRing K]
  [domain : IsDomain K]
  [alg : Algebra ℤ_[p] K]
  ψ : AddChar (ZMod p) K
  primitive : ψ.IsPrimitive
  π : K
  pi_pow : π ^ (p - 1) = -(p : K)
  dwork : ∃ r ∈ Algebra.adjoin ℤ_[p] ({π} : Set K), ψ 1 = 1 + π + π ^ 2 * r
  ω : MulChar (ZMod p) ℤ_[p]
  teichmuller : ∀ a : ZMod p, toZModPow 1 (ω a) = ZMod.cast a

attribute [instance] GKDatum.ring GKDatum.domain GKDatum.alg

/-- **Gross–Koblitz formula** (Gross–Koblitz, Ann. of Math. 109 (1979) 569–581), cited, not
proved: for `0 ≤ a < p − 1` and any `t ∈ ℤ_p` with `(p − 1) t = a`,

  `gaussSum ω^{−a} ψ = −π^a Γ_p(t)`,

with Mathlib's normalisation `gaussSum χ ψ = Σ χ(x) ψ(x)`. Only the quadratic case up to sign is
proved in this file (`gaussSum_eq_or_neg`). -/
class GrossKoblitz (p : ℕ) [Fact p.Prime] (hp2 : p ≠ 2) : Prop where
  formula : ∀ (D : GKDatum p) (a : ℕ), a < p - 1 → ∀ t : ℤ_[p], ((p - 1 : ℕ) : ℤ_[p]) * t = a →
    gaussSum ((D.ω ^ a)⁻¹.ringHomComp (algebraMap ℤ_[p] D.K)) D.ψ =
      -(D.π ^ a * algebraMap ℤ_[p] D.K (gammaZp hp2 t))

end QOU.MathlibExt.MoritaGamma
