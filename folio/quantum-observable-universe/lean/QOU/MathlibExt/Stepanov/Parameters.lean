import QOU.MathlibExt.Stepanov.LevelSet

/-!
# Stepanov's bound for one level set, with the parameters chosen

With `L = ⌊√q⌋`, `J = ⌊(L + E) / d⌋ + 1`, `K = c - m` and `E = 2 d (m + 1)`, the level set
`{x | g(x) ^ c = 1}` has `d * #S ≤ q + A * ⌊√q⌋` as soon as `q ≥ q₀(d, m)`
(`card_level_le_sqrt`).
-/

set_option autoImplicit false

open Polynomial

namespace Polynomial.Stepanov

/-- The slack `E` in the number of blocks. -/
def slack (d m : ℕ) : ℕ := 2 * d * (m + 1)

/-- The constant `A` of the level-set bound. -/
def levelConst (d m : ℕ) : ℕ := 4 * (1 + slack d m + d * m)

/-- From `q₀` on, the parameters leave room for the auxiliary polynomial. -/
def threshold (d m : ℕ) : ℕ := (d * (m + 1) + 1) ^ 2 + 2 * (m + 1) * (1 + d * m) + 1

theorem dim_ineq {d m q c L J K : ℕ} (hd : 2 ≤ d) (hm : 1 ≤ m) (hqc : q = d * c + 1)
    (hK : d * K + d * m = d * c) (hLq : L * L ≤ q) (hLB : d * (m + 1) + 1 ≤ L)
    (hq : 2 * (m + 1) * (1 + d * m) < q)
    (hJ₁ : L + slack d m + 1 ≤ d * J) (hJ₂ : d * J ≤ L + slack d m + d) :
    L * (J + K + L * m) < d * (J * K) := by
  unfold slack at *
  -- multiply through by `d`
  have hd0 : 0 < d := by omega
  refine lt_of_mul_lt_mul_left (a := d) ?_ (Nat.zero_le _)
  -- `d * (d * J * K) ≥ (L + E + 1) * (d * K)`
  have h1 : (L + 2 * d * (m + 1) + 1) * (d * K) ≤ d * (d * (J * K)) := by
    calc (L + 2 * d * (m + 1) + 1) * (d * K) ≤ (d * J) * (d * K) := Nat.mul_le_mul_right _ hJ₁
      _ = d * (d * (J * K)) := by ring
  have h2 : d * (L * (J + K + L * m)) ≤ L * (L + 2 * d * (m + 1) + d) + L * (d * K)
      + d * m * (L * L) := by
    have : d * (L * J) ≤ L * (L + 2 * d * (m + 1) + d) := by
      calc d * (L * J) = L * (d * J) := by ring
        _ ≤ _ := Nat.mul_le_mul_left _ hJ₂
    nlinarith
  have h3 : L * (L + 2 * d * (m + 1) + d) ≤ 4 * q := by
    have hX : d ≤ d * (m + 1) := Nat.le_mul_of_pos_right d (by omega)
    have h4 : 2 * d * (m + 1) + d ≤ 3 * L := by nlinarith
    have : L * (2 * d * (m + 1) + d) ≤ L * (3 * L) := Nat.mul_le_mul_left L h4
    nlinarith
  have hP : d * K + d * m + 1 = q := by omega
  have key1 : 2 * d * (m + 1) * (d * K) + d * (2 * (m + 1) * (1 + d * m))
      = 2 * d * (m + 1) * q := by rw [← hP]; ring
  have key2 : d * (2 * (m + 1) * (1 + d * m)) < d * q := Nat.mul_lt_mul_of_pos_left hq hd0
  have key3 : (4 + d * m) * q + d * q ≤ 2 * d * (m + 1) * q := by
    have : 4 + d * m + d ≤ 2 * d * (m + 1) := by nlinarith
    calc (4 + d * m) * q + d * q = (4 + d * m + d) * q := by ring
      _ ≤ _ := Nat.mul_le_mul_right q this
  have key4 : d * m * (L * L) ≤ d * m * q := Nat.mul_le_mul_left _ hLq
  have key5 : (4 + d * m) * q < 2 * d * (m + 1) * (d * K) := by omega
  have key6 : (L + 2 * d * (m + 1) + 1) * (d * K)
      = L * (d * K) + 2 * d * (m + 1) * (d * K) + d * K := by ring
  have key7 : (4 + d * m) * q = 4 * q + d * m * q := by ring
  omega

variable {F : Type*} [Field F] [Fintype F] [DecidableEq F]

theorem one_le_of_coprime {m d : ℕ} (hd : 2 ≤ d) (hcop : Nat.Coprime m d) : 1 ≤ m := by
  rcases Nat.eq_zero_or_pos m with rfl | h
  · rw [Nat.coprime_zero_left] at hcop; omega
  · exact h

theorem level_arith {q d m c K J L S E : ℕ} (hqc : q = d * c + 1) (hK : K ≤ c)
    (hJ : d * (J - 1) ≤ L + E) (hlev : L * S ≤ (K - 1) + (J - 1) * q + (d - 1) * c * m)
    (hL1 : 1 ≤ L) (hqL : q < (L + 1) * (L + 1)) :
    d * S ≤ q + 4 * (1 + E + d * m) * L := by
  have h1 : d * (K - 1) ≤ q := by
    have : d * (K - 1) ≤ d * c := Nat.mul_le_mul_left d (by omega)
    omega
  have h3 : d * ((d - 1) * c * m) ≤ d * q * m := by
    have e : d * ((d - 1) * c * m) = (d - 1) * (d * c) * m := by ring
    rw [e]
    exact Nat.mul_le_mul_right m (Nat.mul_le_mul (Nat.sub_le d 1) (by omega))
  have h2 : d * (J - 1) * q ≤ (L + E) * q := Nat.mul_le_mul_right q hJ
  have h4 : d * (L * S) ≤ q + (L + E) * q + d * q * m := by
    have := Nat.mul_le_mul_left d hlev
    have e : d * ((K - 1) + (J - 1) * q + (d - 1) * c * m)
        = d * (K - 1) + d * (J - 1) * q + d * ((d - 1) * c * m) := by ring
    rw [e] at this
    linarith
  have h5 : q ≤ 4 * (L * L) := by nlinarith
  have h6 : (1 + E + d * m) * q ≤ (1 + E + d * m) * (4 * (L * L)) := Nat.mul_le_mul_left _ h5
  have h7 : L * (d * S) ≤ L * (q + 4 * (1 + E + d * m) * L) := by
    have e1 : L * (d * S) = d * (L * S) := by ring
    have e2 : q + (L + E) * q + d * q * m = L * q + (1 + E + d * m) * q := by ring
    have e3 : L * (q + 4 * (1 + E + d * m) * L) = L * q + (1 + E + d * m) * (4 * (L * L)) := by
      ring
    rw [e1, e3]; rw [e2] at h4; linarith
  exact Nat.le_of_mul_le_mul_left h7 (by omega)

/-- **Stepanov's bound** for one level set: `d * #{x | g(x) ^ c = 1} ≤ q + A ⌊√q⌋`. -/
theorem card_level_le_sqrt {g : F[X]} {d m c : ℕ} (hd : 2 ≤ d) (hcop : Nat.Coprime m d)
    (hg : g.natDegree = m) (hqc : Fintype.card F = d * c + 1)
    (hq0 : threshold d m ≤ Fintype.card F) :
    d * (Finset.univ.filter fun x => g.eval x ^ c = 1).card
      ≤ Fintype.card F + levelConst d m * Nat.sqrt (Fintype.card F) := by
  have hm := one_le_of_coprime hd hcop
  have hg0 : g ≠ 0 := by rintro rfl; rw [natDegree_zero] at hg; omega
  generalize hq : Fintype.card F = q at hqc hq0 ⊢
  have hLq : Nat.sqrt q * Nat.sqrt q ≤ q := Nat.sqrt_le q
  have hqL : q < (Nat.sqrt q + 1) * (Nat.sqrt q + 1) := Nat.lt_succ_sqrt q
  generalize hL : Nat.sqrt q = L at hLq hqL ⊢
  unfold threshold at hq0
  have hB2 : (d * (m + 1) + 1) * (d * (m + 1) + 1) ≤ q := by rw [← sq]; omega
  have hLB : d * (m + 1) + 1 ≤ L := hL ▸ Nat.le_sqrt.2 hB2
  have hB1 : 2 * (m + 1) * (1 + d * m) < q := by omega
  have hcm : m + 1 ≤ c := by
    have : d * (m + 1) < d * c := by nlinarith
    exact (Nat.lt_of_mul_lt_mul_left this).le
  have hdm := Nat.div_add_mod (L + slack d m) d
  have hmd := Nat.mod_lt (L + slack d m) (by omega : 0 < d)
  generalize hQ : (L + slack d m) / d = Q at hdm
  generalize hR : (L + slack d m) % d = R at hdm hmd
  have hJ₁ : L + slack d m + 1 ≤ d * (Q + 1) := by rw [mul_add, mul_one]; omega
  have hJ₂ : d * (Q + 1) ≤ L + slack d m + d := by rw [mul_add, mul_one]; omega
  have hKd : d * (c - m) + d * m = d * c := by rw [← mul_add, Nat.sub_add_cancel (by omega)]
  have hdim := dim_ineq hd hm hqc hKd hLq hLB hB1 hJ₁ hJ₂
  have hLle : L ≤ q := le_trans (Nat.le_mul_self L) hLq
  have hlev := card_level_le (g := g) (hq ▸ hqc) (by omega : 0 < c - m)
    (by omega : c - m + m ≤ c) hcop hg hg0 (hq ▸ hLle) hdim
  rw [hq] at hlev
  have := level_arith hqc (Nat.sub_le c m) (J := Q + 1) (E := slack d m)
    (by rw [Nat.add_sub_cancel]; omega) hlev (by omega) hqL
  simpa [levelConst] using this

end Polynomial.Stepanov