import Mathlib.RingTheory.HahnSeries.Lex
import Mathlib.RingTheory.HahnSeries.PowerSeries
import Mathlib.Algebra.Order.Archimedean.Basic

/-!
# A coefficient beyond every finite order is independent of the finite orders

In a ring of Hahn series whose exponent group contains an exponent `ω` above every multiple of `1`, the monomial `ε^ω` is positive
and smaller than every `εⁿ`. It is not the only such monomial, and the coefficient at `ω` of a series says nothing about its
coefficients at the finite orders.
-/

namespace MathlibExt.HahnOmega

open HahnSeries

variable {Γ R : Type*} [AddCommGroup Γ] [LinearOrder Γ] [IsOrderedAddMonoid Γ] [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

omit [AddCommGroup Γ] [IsOrderedAddMonoid Γ] in
/-- Monomials are ordered against their exponents, and they are positive. -/
theorem single_order (a b : Γ) : ((0 : Lex (HahnSeries Γ R)) < toLex (single a 1)) ∧
    ((toLex (single a (1 : R)) : Lex (HahnSeries Γ R)) < toLex (single b 1) ↔ b < a) := by
  have pos : ∀ c : Γ, (0 : Lex (HahnSeries Γ R)) < toLex (single c 1) := fun c => by
    rw [← leadingCoeff_pos_iff, ofLex_toLex, leadingCoeff_of_single]; exact zero_lt_one
  have lt : ∀ {a b : Γ}, b < a → (toLex (single a (1 : R)) : Lex (HahnSeries Γ R)) < toLex (single b 1) := fun {a b} h => by
    rw [lt_iff]
    refine ⟨b, fun j hj => ?_, ?_⟩
    · simp [coeff_single_of_ne hj.ne, coeff_single_of_ne (hj.trans h).ne]
    · simp [coeff_single_of_ne h.ne]
  refine ⟨pos a, fun h => ?_, lt⟩
  rcases lt_trichotomy a b with k | rfl | k
  · exact absurd (h.trans (lt k)) (lt_irrefl _)
  · exact absurd h (lt_irrefl _)
  · exact k

/-- **Every item of the page.** `ω` is an exponent above every multiple of the positive exponent `e`. Write `ε = single e 1`.

1. `0 < ε^ω < εⁿ` for every natural number `n`.
2. `ε^ω` is not the only monomial with this property: `ε^(ω+c)` has it for every exponent `c ≥ 0`, and so does `ε^(ω - ne)` for every
   `n`, which is larger than `ε^ω` for `n ≥ 1`. So there is neither a unique nor a largest one.
3. In an archimedean exponent group no exponent lies above every multiple of `e`.
4. For every choice of finite-order coefficients `κ` and every value `c` there is a series with these coefficients at the
   finite orders and the coefficient `c` at `ω`. So neither implication between "`κₙ ≠ 0` for every `n`" and "the coefficient at
   `ω` is non-zero" holds, also when "every `n`" is replaced by "every `n` that does not divide `χ`". -/
theorem depth_omega_every_item {e ω : Γ} (he : 0 < e) (hω : ∀ n : ℕ, n • e < ω) :
    (∀ n : ℕ, (0 : Lex (HahnSeries Γ R)) < toLex (single ω 1) ∧
      (toLex (single ω (1 : R)) : Lex (HahnSeries Γ R)) < toLex (single e 1 ^ n)) ∧
    ((∀ c : Γ, 0 ≤ c → ∀ n : ℕ, (toLex (single (ω + c) (1 : R)) : Lex (HahnSeries Γ R)) < toLex (single e 1 ^ n)) ∧
      ∀ m : ℕ, (∀ n : ℕ, (toLex (single (ω - m • e) (1 : R)) : Lex (HahnSeries Γ R)) < toLex (single e 1 ^ n)) ∧
        (1 ≤ m → (toLex (single ω (1 : R)) : Lex (HahnSeries Γ R)) < toLex (single (ω - m • e) 1))) ∧
    (∀ {Δ : Type*} [AddCommGroup Δ] [LinearOrder Δ] [IsOrderedAddMonoid Δ] [Archimedean Δ] {d : Δ}, 0 < d →
      ¬ ∃ w : Δ, ∀ n : ℕ, n • d < w) ∧
    ((∀ (κ : ℕ → R) (c : R), ∃ x : HahnSeries Γ R, (∀ n : ℕ, x.coeff (n • e) = κ n) ∧ x.coeff ω = c) ∧
      ∀ χ : ℕ, (∃ x : HahnSeries Γ R, (∀ n : ℕ, x.coeff (n • e) ≠ 0) ∧ x.coeff ω = 0) ∧
        (∃ x : HahnSeries Γ R, (∀ n : ℕ, x.coeff (n • e) = 0) ∧ x.coeff ω ≠ 0) ∧
        ∃ x : HahnSeries Γ R, (∀ n : ℕ, x.coeff (n • e) ≠ 0 ↔ ¬ n ∣ χ) ∧ x.coeff ω = 0) := by
  have P : ∀ n : ℕ, (single e (1 : R)) ^ n = single (n • e) 1 := fun n => by rw [single_pow, one_pow]
  have S : ∀ (κ : ℕ → R) (c : R), ∃ x : HahnSeries Γ R, (∀ n : ℕ, x.coeff (n • e) = κ n) ∧ x.coeff ω = c := fun κ c => by
    have inj : StrictMono fun n : ℕ => n • e := fun a b h => nsmul_lt_nsmul_left he h
    let f : ℕ ↪o Γ := OrderEmbedding.ofStrictMono _ inj
    let y : HahnSeries Γ R := embDomain f (toPowerSeries.symm (PowerSeries.mk κ))
    refine ⟨y + single ω c, fun n => ?_, ?_⟩
    · rw [coeff_add, coeff_single_of_ne (hω n).ne, add_zero]
      exact (embDomain_coeff (f := f) (a := n)).trans (by rw [coeff_toPowerSeries_symm, PowerSeries.coeff_mk])
    · rw [coeff_add, coeff_single_same, embDomain_notin_range, zero_add]
      rintro ⟨m, hm⟩
      exact (hω m).ne hm
  refine ⟨fun n => ⟨(single_order ω ω).1, ?_⟩, ⟨fun c hc n => ?_, fun m => ⟨fun n => ?_, fun hm => ?_⟩⟩, fun {Δ} _ _ _ _ d hd => ?_, S,
    fun χ => ⟨?_, ?_, ?_⟩⟩
  · rw [P, (single_order _ _).2]; exact hω n
  · rw [P, (single_order _ _).2]; exact lt_add_of_lt_of_nonneg (hω n) hc
  · rw [P, (single_order _ _).2, lt_sub_iff_add_lt, ← add_nsmul]; exact hω _
  · rw [(single_order _ _).2]; exact sub_lt_self _ (nsmul_pos he (by omega))
  · rintro ⟨w, hw⟩
    obtain ⟨n, hn⟩ := Archimedean.arch w hd
    exact absurd (hw n) (not_lt.2 hn)
  · obtain ⟨x, h1, h2⟩ := S (fun _ => 1) 0
    exact ⟨x, fun n => by rw [h1]; exact one_ne_zero, h2⟩
  · obtain ⟨x, h1, h2⟩ := S (fun _ => 0) 1
    exact ⟨x, h1, by rw [h2]; exact one_ne_zero⟩
  · obtain ⟨x, h1, h2⟩ := S (fun n => if n ∣ χ then 0 else 1) 0
    exact ⟨x, fun n => by rw [h1]; split_ifs with h <;> simp [h], h2⟩

end MathlibExt.HahnOmega
