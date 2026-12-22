import QOU.MathlibExt.Stepanov.Roots
import QOU.MathlibExt.Stepanov.Parameters

/-!
# Stepanov's bound for the curve `y ^ d = g(x)`

Let `F` be a finite field with `q` elements, `d ≥ 2` a divisor of `q - 1`, and `g` a polynomial
whose degree `m` is prime to `d`. The number `N` of solutions of `y ^ d = g(x)` in `F × F`
satisfies `(N - q) ^ 2 ≤ C ^ 2 * q`, with `C = stepanovConst d m` depending only on `d` and `m`
(`card_points_sq_le`). This is Stepanov's elementary method; see W. M. Schmidt, *Equations over
finite fields*, Chapter I, and Iwaniec–Kowalski, *Analytic number theory*, §11.
-/

set_option autoImplicit false

open Polynomial

namespace Polynomial.Stepanov

/-- The constant of Stepanov's bound. -/
def stepanovConst (d m : ℕ) : ℕ := d * (m + levelConst d m) + m + d * threshold d m

variable {F : Type*} [Field F] [Fintype F] [DecidableEq F]

theorem card_points_eq_sum (d : ℕ) (g : F[X]) :
    (Finset.univ.filter fun p : F × F => p.2 ^ d = g.eval p.1).card
      = ∑ x : F, (Finset.univ.filter fun y : F => y ^ d = g.eval x).card := by
  rw [Finset.card_filter, ← Finset.univ_product_univ, Finset.sum_product]
  simp only [Finset.card_filter]

theorem card_points_eq {c d : ℕ} (hcd : c * d = Fintype.card F - 1) (g : F[X]) :
    (Finset.univ.filter fun p : F × F => p.2 ^ d = g.eval p.1).card
      = (Finset.univ.filter fun x => g.eval x = 0).card
        + d * (Finset.univ.filter fun x => g.eval x ^ c = 1).card := by
  have hq := Fintype.one_lt_card (α := F)
  have hc : 0 < c := Nat.pos_of_ne_zero fun h => by rw [h, zero_mul] at hcd; omega
  have hd : 0 < d := Nat.pos_of_ne_zero fun h => by rw [h, mul_zero] at hcd; omega
  rw [card_points_eq_sum, Finset.card_filter, Finset.card_filter, Finset.mul_sum,
    ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun x _ => ?_
  by_cases h0 : g.eval x = 0
  · rw [h0, FiniteField.card_pow_eq_zero hd, zero_pow hc.ne']; simp
  · by_cases h1 : g.eval x ^ c = 1
    · rw [FiniteField.card_pow_eq_of_pow_eq_one hcd h1]; simp [h0, h1]
    · rw [FiniteField.card_pow_eq_zero_of_pow_ne_one hcd h0 h1]; simp [h0, h1]

theorem card_roots_le (g : F[X]) (hg0 : g ≠ 0) :
    (Finset.univ.filter fun x => g.eval x = 0).card ≤ g.natDegree := by
  refine (Finset.card_le_card fun x hx => ?_).trans ((Multiset.toFinset_card_le _).trans
    (card_roots' g))
  rw [Multiset.mem_toFinset, mem_roots hg0]
  exact (Finset.mem_filter.1 hx).2

/-- Every level set `g ^ c = ζ`, for `ζ ^ d = 1`, obeys the bound of `card_level_le_sqrt`. -/
theorem card_level_le_sqrt' {g : F[X]} {d m c : ℕ} (hd : 2 ≤ d) (hcop : Nat.Coprime m d)
    (hg : g.natDegree = m) (hqc : Fintype.card F = d * c + 1)
    (hq0 : threshold d m ≤ Fintype.card F) {ζ : F} (hζ : ζ ^ d = 1) :
    d * (Finset.univ.filter fun x => g.eval x ^ c = ζ).card
      ≤ Fintype.card F + levelConst d m * Nat.sqrt (Fintype.card F) := by
  have hdc : d * c = Fintype.card F - 1 := by omega
  have hη : (Finset.univ.filter fun η : F => η ^ c = ζ).card = c :=
    FiniteField.card_pow_eq_of_pow_eq_one hdc hζ
  have hc : 0 < c := by
    have := one_le_of_coprime hd hcop
    by_contra h; push_neg at h
    have h0 : c = 0 := by omega
    subst h0
    have : threshold d m ≤ 1 := by omega
    unfold threshold at this
    have h2 : 0 < 2 * (m + 1) * (1 + d * m) := by positivity
    omega
  obtain ⟨η, hη'⟩ := Finset.card_pos.1 (hη ▸ hc)
  have hηc : η ^ c = ζ := (Finset.mem_filter.1 hη').2
  have hη0 : η ≠ 0 := by
    rintro rfl
    rw [zero_pow hc.ne'] at hηc
    rw [← hηc, zero_pow (by omega)] at hζ
    exact zero_ne_one hζ
  have hg' : (C η⁻¹ * g).natDegree = m := by
    rw [natDegree_C_mul (inv_ne_zero hη0), hg]
  have := card_level_le_sqrt hd hcop hg' hqc hq0
  convert this using 3
  ext x
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, eval_mul, eval_C, mul_pow, inv_pow,
    hηc]
  constructor
  · intro h; rw [h, inv_mul_cancel₀]; rw [← hηc]; exact pow_ne_zero _ hη0
  · intro h
    have hζ0 : ζ ≠ 0 := by rw [← hηc]; exact pow_ne_zero _ hη0
    calc g.eval x ^ c = ζ * (ζ⁻¹ * g.eval x ^ c) := by rw [← mul_assoc, mul_inv_cancel₀ hζ0, one_mul]
      _ = ζ := by rw [h, mul_one]

theorem final_arith {q d m Z S₁ T s A C : ℕ} (hd : 2 ≤ d) (hZ : Z ≤ m)
    (hsum : S₁ + T + Z = q)
    (hup : d * S₁ ≤ q + A * s) (hT : d * T ≤ (d - 1) * (q + A * s)) (hs1 : 1 ≤ s)
    (hss : s * s ≤ q) (hC : d * (m + A) ≤ C) :
    (((Z + d * S₁ : ℕ) : ℤ) - q) ^ 2 ≤ (C : ℤ) ^ 2 * q := by
  have hd1 : (((d - 1 : ℕ) : ℤ)) = d - 1 := by
    push_cast [Nat.cast_sub (by omega : 1 ≤ d)]; ring
  have hsumZ : (S₁ : ℤ) + T + Z = q := by exact_mod_cast hsum
  have hupZ : (d : ℤ) * S₁ ≤ q + A * s := by exact_mod_cast hup
  have hTZ : (d : ℤ) * T ≤ (d - 1) * (q + A * s) := by rw [← hd1]; exact_mod_cast hT
  have hZm : (Z : ℤ) ≤ m := by exact_mod_cast hZ
  have hs1' : (1 : ℤ) ≤ s := by exact_mod_cast hs1
  have hms : (m : ℤ) ≤ m * s := by
    have := mul_le_mul_of_nonneg_left hs1' (Nat.cast_nonneg m : (0 : ℤ) ≤ m)
    rwa [mul_one] at this
  have hCge : (d : ℤ) * (m + A) ≤ C := by exact_mod_cast hC
  have hd2 : (2 : ℤ) ≤ d := by exact_mod_cast hd
  have hZ0 : (0 : ℤ) ≤ Z := Nat.cast_nonneg _
  have hA0 : (0 : ℤ) ≤ A := Nat.cast_nonneg _
  have hs0 : (0 : ℤ) ≤ s := Nat.cast_nonneg _
  have hm0 : (0 : ℤ) ≤ m := Nat.cast_nonneg _
  have hAs : (0 : ℤ) ≤ A * s := mul_nonneg hA0 hs0
  have k1 : ((m : ℤ) + A) * s = m * s + A * s := by ring
  have k2 : ((m : ℤ) + A) * s ≤ d * (m + A) * s := by
    have : (0 : ℤ) ≤ (d - 1) * ((m + A) * s) := mul_nonneg (by linarith) (by positivity)
    linarith [show (d : ℤ) * (m + A) * s = (m + A) * s + (d - 1) * ((m + A) * s) by ring]
  have k3 : (d : ℤ) * (m + A) * s ≤ C * s := mul_le_mul_of_nonneg_right hCge hs0
  rw [Nat.cast_add, Nat.cast_mul]
  have hupper : (Z : ℤ) + d * S₁ - q ≤ C * s := by linarith
  have k5 : (d : ℤ) * S₁ = d * q - d * Z - d * T := by
    rw [show (S₁ : ℤ) = q - Z - T by linarith]; ring
  have k6 : ((d : ℤ) - 1) * (q + A * s) = d * q + d * (A * s) - q - A * s := by ring
  have k7 : ((d : ℤ) - 1) * Z ≤ (d - 1) * m := mul_le_mul_of_nonneg_left hZm (by linarith)
  have k8 : (Z : ℤ) + d * S₁ - q ≥ -(((d : ℤ) - 1) * m + ((d : ℤ) - 1) * (A * s)) := by
    have : (Z : ℤ) + d * S₁ - q = (d - 1) * q - (d - 1) * Z - d * T := by rw [k5]; ring
    have : ((d : ℤ) - 1) * (q + A * s) = (d - 1) * q + (d - 1) * (A * s) := by ring
    linarith
  have k9 : ((d : ℤ) - 1) * m + ((d : ℤ) - 1) * (A * s) ≤ d * (m + A) * s := by
    have e : (d : ℤ) * (m + A) * s = d * (m * s) + d * (A * s) := by ring
    have : ((d : ℤ) - 1) * m ≤ d * (m * s) := by
      have : ((d : ℤ) - 1) * m ≤ d * m := by
        linarith [show (d : ℤ) * m = (d - 1) * m + m by ring]
      have : (d : ℤ) * m ≤ d * (m * s) := mul_le_mul_of_nonneg_left hms (by linarith)
      linarith
    have : ((d : ℤ) - 1) * (A * s) ≤ d * (A * s) := by
      linarith [show (d : ℤ) * (A * s) = (d - 1) * (A * s) + A * s by ring]
    linarith
  have hlower : -((C : ℤ) * s) ≤ (Z : ℤ) + d * S₁ - q := by linarith
  have h3 := sq_le_sq' hlower hupper
  have hss' : ((s : ℤ)) * s ≤ q := by exact_mod_cast hss
  calc _ ≤ ((C : ℤ) * s) ^ 2 := h3
    _ = (C : ℤ) ^ 2 * (s * s) := by ring
    _ ≤ (C : ℤ) ^ 2 * q := mul_le_mul_of_nonneg_left hss' (by positivity)

theorem small_arith {q d m Z S₁ C : ℕ} (hd : 1 ≤ d) (hq1 : 1 ≤ q) (hZ : Z ≤ m)
    (hS : S₁ ≤ q)
    (hC : m + d * q ≤ C) : (((Z + d * S₁ : ℕ) : ℤ) - q) ^ 2 ≤ (C : ℤ) ^ 2 * q := by
  have h0 : Z + d * S₁ ≤ C := le_trans (add_le_add hZ (Nat.mul_le_mul_left d hS)) hC
  have hqC : q ≤ C := le_trans (Nat.le_mul_of_pos_left q hd) (by omega)
  have h1 : ((Z + d * S₁ : ℕ) : ℤ) - q ≤ C := by
    have : ((Z + d * S₁ : ℕ) : ℤ) ≤ C := by exact_mod_cast h0
    have : (0 : ℤ) ≤ q := Nat.cast_nonneg _
    linarith
  have h2 : -(C : ℤ) ≤ ((Z + d * S₁ : ℕ) : ℤ) - q := by
    have : (q : ℤ) ≤ C := by exact_mod_cast hqC
    have : (0 : ℤ) ≤ ((Z + d * S₁ : ℕ) : ℤ) := Nat.cast_nonneg _
    linarith
  have h3 := sq_le_sq' h2 h1
  have h4 : (1 : ℤ) ≤ q := by exact_mod_cast hq1
  have h5 : (0 : ℤ) ≤ (C : ℤ) ^ 2 := sq_nonneg _
  nlinarith

/-- **Stepanov's bound.** For a finite field `F` with `q` elements, `d ≥ 2` dividing `q - 1`, and
`g` of degree `m` prime to `d`, the number `N` of points of `y ^ d = g(x)` over `F` satisfies
`(N - q) ^ 2 ≤ C ^ 2 * q` with `C = stepanovConst d m`, that is `|N - q| ≤ C √q`. -/
theorem card_points_sq_le {d m : ℕ} (hd : 2 ≤ d) (hcop : Nat.Coprime m d)
    (hdq : d ∣ Fintype.card F - 1) (g : F[X]) (hg : g.natDegree = m) :
    (((Finset.univ.filter fun p : F × F => p.2 ^ d = g.eval p.1).card : ℤ)
      - Fintype.card F) ^ 2 ≤ (stepanovConst d m : ℤ) ^ 2 * Fintype.card F := by
  have hq1 := Fintype.one_lt_card (α := F)
  obtain ⟨c, hc⟩ := hdq
  have hqc : Fintype.card F = d * c + 1 := by omega
  have hcd : c * d = Fintype.card F - 1 := by rw [hc, mul_comm]
  have hm := one_le_of_coprime hd hcop
  have hg0 : g ≠ 0 := by rintro rfl; rw [natDegree_zero] at hg; omega
  have hc0 : 0 < c := Nat.pos_of_ne_zero fun h => by rw [h, zero_mul] at hcd; omega
  rw [card_points_eq hcd g]
  have hZ := card_roots_le g hg0
  rw [hg] at hZ
  have hS₁q : (Finset.univ.filter fun x => g.eval x ^ c = 1).card ≤ Fintype.card F :=
    Finset.card_le_univ _
  rcases lt_or_ge (Fintype.card F) (threshold d m) with hsmall | hlarge
  · refine small_arith (by omega) hq1.le hZ hS₁q ?_
    have : d * Fintype.card F ≤ d * threshold d m := Nat.mul_le_mul_left d hsmall.le
    unfold stepanovConst; omega
  · have hup : d * (Finset.univ.filter fun x => g.eval x ^ c = 1).card
        ≤ Fintype.card F + levelConst d m * Nat.sqrt (Fintype.card F) :=
      card_level_le_sqrt' hd hcop hg hqc hlarge (one_pow d)
    let μ := Finset.univ.filter fun ζ : F => ζ ^ d = 1
    have hμ : μ.card = d := FiniteField.card_pow_eq_of_pow_eq_one (c := c) hcd (one_pow c)
    have h1μ : (1 : F) ∈ μ := by simp [μ]
    have hsum : ∑ ζ ∈ μ, (Finset.univ.filter fun x => g.eval x ^ c = ζ).card
        = (Finset.univ.filter fun x => ¬ g.eval x = 0).card := by
      rw [Finset.card_eq_sum_card_fiberwise (f := fun x => g.eval x ^ c) (t := μ)]
      · refine Finset.sum_congr rfl fun ζ hζ => congrArg Finset.card ?_
        have hζ0 : ζ ≠ 0 := by
          rintro rfl; simp [μ, zero_pow (by omega : d ≠ 0)] at hζ
        ext x
        simp only [Finset.mem_filter, Finset.mem_univ, true_and]
        have : g.eval x ^ c = ζ → ¬ g.eval x = 0 := by
          rintro h h0; rw [h0, zero_pow hc0.ne'] at h; exact hζ0 h.symm
        tauto
      · intro x hx
        simp only [Finset.coe_filter, Set.mem_setOf_eq, Finset.mem_univ, true_and, μ] at hx ⊢
        rw [← pow_mul, hcd]
        exact FiniteField.pow_card_sub_one_eq_one _ hx
    have hT : d * ∑ ζ ∈ μ.erase 1, (Finset.univ.filter fun x => g.eval x ^ c = ζ).card
        ≤ (d - 1) * (Fintype.card F + levelConst d m * Nat.sqrt (Fintype.card F)) := by
      rw [Finset.mul_sum]
      refine (Finset.sum_le_sum fun ζ hζ => card_level_le_sqrt' hd hcop hg hqc hlarge
        (Finset.mem_filter.1 (Finset.mem_of_mem_erase hζ)).2).trans ?_
      rw [Finset.sum_const, Finset.card_erase_of_mem h1μ, hμ, smul_eq_mul]
    rw [← Finset.add_sum_erase _ _ h1μ] at hsum
    have hcard := Finset.filter_card_add_filter_neg_card_eq_card (s := Finset.univ)
      (fun x : F => g.eval x = 0)
    rw [Finset.card_univ] at hcard
    have hCge : d * (m + levelConst d m) ≤ stepanovConst d m := by unfold stepanovConst; omega
    refine final_arith hd hZ (T := ∑ ζ ∈ μ.erase 1,
      (Finset.univ.filter fun x => g.eval x ^ c = ζ).card) (by omega) hup hT
      (Nat.le_sqrt.2 (by omega)) (Nat.sqrt_le _) hCge

end Polynomial.Stepanov