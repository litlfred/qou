/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.BostConnes.Monomials

/-!
# Division in `ℚ/ℤ`

* `card_divs`: `n • δ = γ` has exactly `n` solutions.
* `image_smul_divs`: for `m`, `n` coprime, `δ ↦ m • δ` carries the solutions of `n • δ = β`
  bijectively to those of `n • δ = m • β`.
* `exists_zsmul_of_smul_eq`: for `a`, `b` coprime, two solutions of `a • δ = γ` differ by an
  integral multiple of `b / a`.
-/

namespace BostConnes

/-- A rational is an integer when its denominator is `1`, so equality in `ℚ/ℤ` is decidable. -/
instance : DecidablePred (· ∈ (Int.castAddHom ℚ).range) := fun q =>
  decidable_of_iff (q.den = 1)
    ⟨fun h => ⟨q.num, Rat.den_eq_one_iff q |>.mp h⟩, by rintro ⟨z, rfl⟩; exact Rat.den_intCast z⟩

/-- `n · n⁻¹ = 1` in `ℚ`, for a positive integer. -/
theorem natCast_mul_inv {n : ℕ} (hn : 0 < n) : (n : ℚ) * (n : ℚ)⁻¹ = 1 :=
  mul_inv_cancel₀ (by exact_mod_cast hn.ne')

/-- The solutions of `n • δ = γ`. -/
noncomputable def divs (n : ℕ) (hn : 0 < n) (γ : QmodZ) : Finset QmodZ :=
  (finite_division n hn γ).toFinset

@[simp] theorem mem_divs {n : ℕ} {hn : 0 < n} {γ δ : QmodZ} : δ ∈ divs n hn γ ↔ n • δ = γ := by
  simp [divs]

theorem mk_eq_mk {p q : ℚ} : (p : QmodZ) = q ↔ ∃ z : ℤ, q = p + z := by
  rw [QuotientAddGroup.eq]
  constructor
  · rintro ⟨z, hz⟩
    have hz' : (z : ℚ) = -p + q := hz
    exact ⟨z, by rw [hz']; ring⟩
  · rintro ⟨z, hz⟩
    exact ⟨z, show (z : ℚ) = -p + q by rw [hz]; ring⟩

theorem nsmul_mk (n : ℕ) (q : ℚ) : n • (q : QmodZ) = ((n * q : ℚ) : QmodZ) := by
  rw [← nsmul_eq_mul]; rfl

/-- Two solutions of `n • δ = γ` differ by some `j / n`. -/
theorem exists_div_of_smul_eq {n : ℕ} (hn : 0 < n) {δ δ' : QmodZ} (h : n • δ = n • δ') :
    ∃ j : ℤ, δ' = δ + ((j / n : ℚ) : QmodZ) := by
  have hn' : (n : ℚ) ≠ 0 := by exact_mod_cast hn.ne'
  obtain ⟨p, rfl⟩ := QuotientAddGroup.mk_surjective δ
  obtain ⟨q, rfl⟩ := QuotientAddGroup.mk_surjective δ'
  change n • (p : QmodZ) = n • (q : QmodZ) at h
  rw [nsmul_mk, nsmul_mk, mk_eq_mk] at h
  obtain ⟨z, hz⟩ := h
  refine ⟨z, ?_⟩
  change (q : QmodZ) = (p : QmodZ) + _
  rw [← QuotientAddGroup.mk_add]
  congr 1
  linear_combination (n : ℚ)⁻¹ * hz - (q - p) * natCast_mul_inv hn

theorem card_divs (n : ℕ) (hn : 0 < n) (γ : QmodZ) : (divs n hn γ).card = n := by
  have hn' : (n : ℚ) ≠ 0 := by exact_mod_cast hn.ne'
  obtain ⟨q, rfl⟩ := QuotientAddGroup.mk_surjective γ
  have key : divs n hn (q : QmodZ) =
      (Finset.range n).image fun j : ℕ => (((q + j) / n : ℚ) : QmodZ) := by
    ext δ
    rw [mem_divs, Finset.mem_image]
    constructor
    · intro hδ
      have h0 : n • ((q / n : ℚ) : QmodZ) = n • δ := by
        rw [hδ, nsmul_mk]; congr 1; linear_combination q * natCast_mul_inv hn
      obtain ⟨j, hj⟩ := exists_div_of_smul_eq hn h0
      have hnz : (0 : ℤ) < n := by exact_mod_cast hn
      refine ⟨(j % n).toNat, ?_, ?_⟩
      · have := Int.emod_lt_of_pos j hnz
        have := Int.emod_nonneg j hnz.ne'
        rw [Finset.mem_range]
        omega
      · have h1 : (((j % n).toNat : ℕ) : ℚ) = ((j % n : ℤ) : ℚ) := by
          exact_mod_cast Int.toNat_of_nonneg (Int.emod_nonneg j hnz.ne')
        have h2 : (j : ℚ) = n * ((j / n : ℤ) : ℚ) + ((j % n : ℤ) : ℚ) := by
          exact_mod_cast (Int.mul_ediv_add_emod j n).symm
        rw [hj, ← QuotientAddGroup.mk_add, h1]
        refine mk_eq_mk.mpr ⟨j / n, ?_⟩
        rw [h2]
        linear_combination ((j / n : ℤ) : ℚ) * natCast_mul_inv hn
    · rintro ⟨j, -, rfl⟩
      rw [nsmul_mk]
      refine mk_eq_mk.mpr ⟨-j, ?_⟩
      push_cast
      linear_combination (-(q + j)) * natCast_mul_inv hn
  change (divs n hn (q : QmodZ)).card = n
  rw [key, Finset.card_image_of_injOn, Finset.card_range]
  intro i hi j hj hij
  simp only [Finset.coe_range, Set.mem_Iio] at hi hj
  obtain ⟨z, hz⟩ := mk_eq_mk.mp hij
  have hz' : (j : ℤ) = i + z * n := by
    have : (j : ℚ) = i + z * n := by
      linear_combination (n : ℚ) * hz - ((j : ℚ) - i) * natCast_mul_inv hn
    exact_mod_cast this
  have h1 : (j : ℤ) % n = i % n := by rw [hz', Int.add_mul_emod_self_right]
  rw [Int.emod_eq_of_lt (by omega) (by omega), Int.emod_eq_of_lt (by omega) (by omega)] at h1
  exact_mod_cast h1.symm

theorem smul_injOn_divs {m n : ℕ} (hn : 0 < n) (hmn : Nat.Coprime m n) (β : QmodZ) :
    Set.InjOn (fun δ : QmodZ => m • δ) (divs n hn β) := by
  intro δ hδ δ' hδ' h
  rw [Finset.mem_coe, mem_divs] at hδ hδ'
  have h1 : (m : ℤ) • (δ - δ') = 0 := by
    rw [smul_sub, natCast_zsmul, natCast_zsmul]; exact sub_eq_zero.mpr h
  have h2 : (n : ℤ) • (δ - δ') = 0 := by
    rw [smul_sub, natCast_zsmul, natCast_zsmul, hδ, hδ', sub_self]
  obtain ⟨u, v, huv⟩ := (Nat.isCoprime_iff_coprime.mpr hmn : IsCoprime (m : ℤ) n)
  have : δ - δ' = 0 := by
    calc δ - δ' = (u * m + v * n) • (δ - δ') := by rw [huv, one_smul]
      _ = 0 := by rw [add_smul, mul_smul, mul_smul, h1, h2, smul_zero, smul_zero, add_zero]
  exact sub_eq_zero.mp this

theorem image_smul_divs {m n : ℕ} (hn : 0 < n) (hmn : Nat.Coprime m n) (β : QmodZ) :
    (divs n hn β).image (fun δ => m • δ) = divs n hn (m • β) := by
  refine Finset.eq_of_subset_of_card_le ?_ ?_
  · intro ε hε
    obtain ⟨δ, hδ, rfl⟩ := Finset.mem_image.mp hε
    rw [mem_divs] at hδ ⊢
    rw [← hδ, smul_comm]
  · rw [card_divs, Finset.card_image_of_injOn (smul_injOn_divs hn hmn β), card_divs]

/-- For `a`, `b` coprime, solutions of `a • δ = γ` differ by integral multiples of `b / a`. -/
theorem exists_zsmul_of_smul_eq {a b : ℕ} (ha : 0 < a) (hab : Nat.Coprime b a) {δ δ' : QmodZ}
    (h : a • δ = a • δ') : ∃ z : ℤ, δ' = ((z * (b / a) : ℚ) : QmodZ) + δ := by
  have ha' : (a : ℚ) ≠ 0 := by exact_mod_cast ha.ne'
  obtain ⟨j, hj⟩ := exists_div_of_smul_eq ha h
  obtain ⟨u, v, huv⟩ := (Nat.isCoprime_iff_coprime.mpr hab : IsCoprime (b : ℤ) a)
  refine ⟨j * u, ?_⟩
  rw [hj, add_comm]
  congr 1
  refine mk_eq_mk.mpr ⟨-(j * v), ?_⟩
  have huv' : (u : ℚ) * b + v * a = 1 := by exact_mod_cast huv
  push_cast
  linear_combination (j : ℚ) * (a : ℚ)⁻¹ * huv' - j * v * natCast_mul_inv ha

end BostConnes
