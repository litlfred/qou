import MathlibExt.HasseDavenportNorm
import MathlibExt.HermiteFract
import MathlibExt.Stickelberger.GaussMonomial
import MathlibExt.HasseDavenportFactorial

/-!
# The Hasse–Davenport product formula up to a root of unity

Over an integral domain `D` of characteristic `0` holding a primitive `(q-1)`-th root of unity,
the two sides of the Hasse–Davenport product formula have equal powers
(`exists_pow_eq_pow_hasseDavenport`). Write every character as a power of one generator `χ₀`
(`exists_mulChar_generator`); then the Stickelberger exponents of `∏_{j<n} g(χ ρ^j)` and of
`g(χ^n) ∏_{0<j<n} g(ρ^j)` agree by Hermite's identity
`Σ_{j<n} {y + jm/n} = {ny} + (n-1)/2` (`HermiteFract.sum_fract_add_mul_div'`), and
`Stickelberger.gauss_monomial_iff` turns equal exponents into equal powers. The factor
`χ(n)^{-n}` is a `(q-1)`-th root of unity.
-/

namespace HasseDavenport

open Finset

variable {F : Type*} [CommRing F] [IsDomain F] [Fintype F] {D : Type*} [CommRing D] [IsDomain D]

/-- A primitive `(q-1)`-th root of unity `ζ` and a generator `g` of `Fˣ` give a character `χ₀`
with `χ₀ g = ζ`; it has order `q - 1`, and every character is a power of it. -/
theorem exists_mulChar_generator {ζ : D} (hζ : IsPrimitiveRoot ζ (Fintype.card F - 1)) {g : Fˣ}
    (hg : ∀ x, x ∈ Subgroup.zpowers g) :
    ∃ χ₀ : MulChar F D, χ₀ g = ζ ∧ orderOf χ₀ = Fintype.card F - 1 ∧
      ∀ χ : MulChar F D, ∃ c, χ = χ₀ ^ c := by
  obtain ⟨_, rfl⟩ := Stickelberger.exists_field F
  have hN : Fintype.card F - 1 ≠ 0 := by have := Fintype.one_lt_card (α := F); omega
  set u : Dˣ := (hζ.isUnit hN).unit
  have hu : (u : D) = ζ := (hζ.isUnit hN).unit_spec
  have h1 : orderOf u ∣ orderOf g := by
    rw [orderOf_eq_card_of_forall_mem_zpowers hg, Nat.card_units, Nat.card_eq_fintype_card]
    exact orderOf_dvd_of_pow_eq_one (Units.ext (by rw [Units.val_pow_eq_pow_val, hu,
      hζ.pow_eq_one, Units.val_one]))
  let φ : Fˣ →* Dˣ := monoidHomOfForallMemZpowers hg h1
  have hφ : φ g = u := monoidHomOfForallMemZpowers_apply_gen hg h1
  set χ₀ := MulChar.ofUnitHom φ
  have hχ₀ : χ₀ g = ζ := by rw [MulChar.ofUnitHom_coe, hφ, hu]
  have hpow : ∀ k : ℕ, χ₀ ^ k = 1 ↔ ζ ^ k = 1 := fun k => by
    constructor
    · intro h
      have := congrArg (fun χ : MulChar F D => χ g) h
      simpa [MulChar.pow_apply_coe, hχ₀] using this
    · intro h
      exact mulChar_eq_of_apply_generator hg (by rw [MulChar.pow_apply_coe, hχ₀, h,
        MulChar.one_apply_coe])
  refine ⟨χ₀, hχ₀, ?_, fun χ => ?_⟩
  · rw [hζ.eq_orderOf]
    exact orderOf_eq_orderOf_iff.2 hpow
  · have hχg : (χ g) ^ (Fintype.card F - 1) = 1 := by
      rw [← MulChar.pow_apply_coe, Stickelberger.mulChar_pow_card_sub_one, MulChar.one_apply_coe]
    haveI : NeZero (Fintype.card F - 1) := ⟨hN⟩
    obtain ⟨i, -, hi⟩ := hζ.eq_pow_of_pow_eq_one hχg
    exact ⟨i, mulChar_eq_of_apply_generator hg (by rw [MulChar.pow_apply_coe, hχ₀, hi])⟩

/-- **The exponents match.** For `k` prime to `n`,
`Σ_{j<n} {y + jk/n} = {ny} + Σ_{0<j<n} {jk/n}`: both sides are `{ny} + (n-1)/2` by Hermite. -/
theorem sum_fract_hasseDavenport {n k : ℕ} (hn : 0 < n) (hk : k.Coprime n) (y : ℚ) :
    ∑ j ∈ range n, Int.fract (y + ((j * k : ℕ) : ℚ) / n) =
      Int.fract ((n : ℚ) * y) + ∑ j ∈ range (n - 1), Int.fract ((((j + 1) * k : ℕ) : ℚ) / n) := by
  have h0 := HermiteFract.sum_fract_add_mul_div' hn hk 0
  rw [mul_zero, Int.fract_zero, zero_add] at h0
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  rw [sum_range_succ', zero_mul, Nat.cast_zero, zero_div, add_zero, Int.fract_zero, add_zero] at h0
  simp only [zero_add] at h0
  rw [HermiteFract.sum_fract_add_mul_div' hn hk, Nat.add_sub_cancel, h0]

/-- **Hasse–Davenport up to a root of unity.** Over a domain of characteristic `0` holding a
primitive `(q-1)`-th root of unity, with `ψ` primitive, `ρ` of order `n` and no `χ ρ^j`
(`j < n`) trivial, the two sides `∏_{j<n} g(χ ρ^j)` and `g(χ^n) ∏_{0<j<n} g(ρ^j)` have a
common positive power. Proof: write `χ = χ₀^c`, `ρ = χ₀^d` for a generator `χ₀`; the
Stickelberger exponents agree by `sum_fract_hasseDavenport`, since `d/(q-1) = d'/n` with
`d'` prime to `n`; conclude by `Stickelberger.gauss_monomial_iff`. -/
theorem exists_pow_eq_pow_hasseDavenport [CharZero D] (p : ℕ) [hp : Fact p.Prime] [CharP F p]
    {f : ℕ} (hf : Fintype.card F = p ^ f) {ζ : D} (hζ : IsPrimitiveRoot ζ (Fintype.card F - 1))
    {ψ : AddChar F D} (hψ : ψ.IsPrimitive) {n : ℕ} (χ : MulChar F D) {ρ : MulChar F D}
    (hρ : orderOf ρ = n) (h : ∀ j < n, χ * ρ ^ j ≠ 1) :
    ∃ m : ℕ, 0 < m ∧ (∏ j ∈ range n, gaussSum (χ * ρ ^ j) ψ) ^ m =
      (gaussSum (χ ^ n) ψ * ∏ j ∈ range (n - 1), gaussSum (ρ ^ (j + 1)) ψ) ^ m := by
  obtain ⟨_, rfl⟩ := Stickelberger.exists_field F
  have hχn := pow_ne_one_of_mul_pow_ne_one χ hρ h
  obtain ⟨g, hg⟩ := IsCyclic.exists_generator (α := Fˣ)
  obtain ⟨χ₀, -, hχ₀, hall⟩ := exists_mulChar_generator hζ hg
  obtain ⟨c, rfl⟩ := hall χ
  obtain ⟨d, rfl⟩ := hall ρ
  set N := Fintype.card F - 1 with hNdef
  have h1q := Fintype.one_lt_card (α := F)
  have hNpos : 0 < N := by omega
  have hfin : IsOfFinOrder χ₀ := isOfFinOrder_iff_pow_eq_one.2
    ⟨N, hNpos, hχ₀ ▸ pow_orderOf_eq_one χ₀⟩
  have hpow1 : ∀ k, χ₀ ^ k = 1 ↔ N ∣ k := fun k => by rw [← hχ₀, orderOf_dvd_iff_pow_eq_one]
  have hnd : n = N / Nat.gcd N d := by rw [← hρ, hfin.orderOf_pow, hχ₀]
  have hn0 : 0 < n := hρ ▸ orderOf_pos_iff.2 hfin.pow
  set G := Nat.gcd N d with hGdef
  have hG : 0 < G := Nat.gcd_pos_of_pos_left _ hNpos
  have hNG : N = n * G := by rw [hnd]; exact (Nat.div_mul_cancel (Nat.gcd_dvd_left N d)).symm
  obtain ⟨d', hd'⟩ : ∃ d', d = d' * G := ⟨d / G, (Nat.div_mul_cancel (Nat.gcd_dvd_right N d)).symm⟩
  have hcop : d'.Coprime n := by
    have hc := Nat.coprime_div_gcd_div_gcd (m := N) (n := d) hG
    rw [← hGdef, ← hnd] at hc
    have : d / G = d' := by rw [hd', Nat.mul_div_cancel _ hG]
    rw [this] at hc
    exact hc.symm
  have hf0 : f ≠ 0 := by rintro rfl; rw [pow_zero] at hf; omega
  have hpN : p.Coprime N := by
    refine (Nat.Prime.coprime_iff_not_dvd hp.out).2 fun hdvd => hp.out.one_lt.ne' ?_
    have h2 : p ∣ Fintype.card F := hf ▸ dvd_pow_self p hf0
    have h3 := Nat.dvd_sub h2 hdvd
    rw [hNdef, Nat.sub_sub_self h1q.le] at h3
    exact Nat.dvd_one.1 h3
  have hpn : p.Coprime n := hpN.coprime_dvd_right ⟨G, hNG⟩
  -- the index set: `inl j` for `χ ρ^j`, `inr none` for `χ^n`, `inr (some j)` for `ρ^(j+1)`
  let S : Finset (ℕ ⊕ Option ℕ) := (range n).disjSum (insertNone (range (n - 1)))
  let r : ℕ ⊕ Option ℕ → ℕ :=
    Sum.elim (fun j => c + d * j) (fun o => Option.elim o (c * n) fun j => d * (j + 1))
  let a : ℕ ⊕ Option ℕ → ℕ := Sum.elim 1 0
  let b : ℕ ⊕ Option ℕ → ℕ := Sum.elim 0 1
  have hr : ∀ x ∈ S, ¬ N ∣ r x := by
    rintro (j | _ | j) hx
    · rw [inl_mem_disjSum, mem_range] at hx
      rw [← hpow1]
      simpa only [r, Sum.elim_inl, pow_add, pow_mul] using h j hx
    · rw [← hpow1]
      simpa only [r, Sum.elim_inr, Option.elim_none, pow_mul] using hχn
    · rw [inr_mem_disjSum, some_mem_insertNone, mem_range] at hx
      rw [← hpow1]
      simpa only [r, Sum.elim_inr, Option.elim_some, pow_mul] using
        pow_ne_one_of_lt_orderOf (Nat.succ_ne_zero j) (by omega)
  refine (fun key => ?_) ((Stickelberger.gauss_monomial_iff p hf hζ hψ hχ₀ S r hr a b 0 0).2 ?_)
  · obtain ⟨m, hm, hm'⟩ := key
    refine ⟨m, hm, ?_⟩
    have eL : (∏ x ∈ S, gaussSum (χ₀ ^ r x) ψ ^ a x) * (Fintype.card F : D) ^ 0 =
        ∏ j ∈ range n, gaussSum (χ₀ ^ c * (χ₀ ^ d) ^ j) ψ := by
      rw [pow_zero, mul_one, prod_disjSum, prod_insertNone]
      simp only [r, a, Sum.elim_inl, Sum.elim_inr, Pi.one_apply, Pi.zero_apply, pow_one,
        pow_zero, prod_const_one, mul_one, pow_add, pow_mul]
    have eR : (∏ x ∈ S, gaussSum (χ₀ ^ r x) ψ ^ b x) * (Fintype.card F : D) ^ 0 =
        gaussSum ((χ₀ ^ c) ^ n) ψ * ∏ j ∈ range (n - 1), gaussSum ((χ₀ ^ d) ^ (j + 1)) ψ := by
      rw [pow_zero, mul_one, prod_disjSum, prod_insertNone]
      simp only [r, b, Sum.elim_inl, Sum.elim_inr, Pi.one_apply, Pi.zero_apply, pow_one,
        pow_zero, prod_const_one, one_mul, Option.elim_none, Option.elim_some, pow_mul]
    rw [← eL, ← eR]
    exact hm'
  · intro t ht
    have htn : t.Coprime n := ht.coprime_dvd_right ⟨G, hNG⟩
    have hGq : (G : ℚ) ≠ 0 := by exact_mod_cast hG.ne'
    have hX : ∀ (i X : ℕ), (p : ℚ) ^ i * (t * ((X : ℚ) / N)) = ((p ^ i * t * X : ℕ) : ℚ) / N :=
      fun i X => by push_cast; ring
    have hdivn : ∀ x : ℕ, (x : ℚ) / n = ((x * G : ℕ) : ℚ) / N := fun x => by
      rw [hNG]; push_cast; rw [mul_div_mul_right _ _ hGq]
    simp only [Nat.cast_zero, mul_zero, add_zero]
    refine sum_congr rfl fun i _ => ?_
    rw [sum_disjSum, sum_disjSum, sum_insertNone, sum_insertNone]
    simp only [r, a, b, Sum.elim_inl, Sum.elim_inr, Pi.one_apply, Pi.zero_apply, Nat.cast_one,
      Nat.cast_zero, one_mul, zero_mul, sum_const_zero, zero_add, add_zero, Option.elim_none,
      Option.elim_some]
    have hk : (p ^ i * t * d').Coprime n := Nat.coprime_mul_iff_left.2 ⟨Nat.coprime_mul_iff_left.2 ⟨Nat.Coprime.pow_left i hpn, htn⟩, hcop⟩
    have H := sum_fract_hasseDavenport hn0 hk (((p ^ i * t * c : ℕ) : ℚ) / N)
    convert H using 2
    · rw [hX, hdivn, ← add_div, ← Nat.cast_add, hd']
      congr 3
      ring
    · rw [hX]
      congr 1
      push_cast
      ring
    · refine sum_congr rfl fun j _ => ?_
      rw [hX, hdivn, hd']
      congr 3
      ring

/-- **The digit sums match.** If `n K + 1 = p^f` and `c < K`, the base-`p` digit sums satisfy
`Σ_{j<n} s(c + jK) = s(nc) + Σ_{0<j<n} s(jK)`: Stickelberger's exponents of the two sides of the
Hasse–Davenport formula agree, by `Stickelberger.digits_sum_eq` and `sum_fract_hasseDavenport`. -/
theorem digitSum_hasseDavenport (p : ℕ) [hp : Fact p.Prime] {n K f : ℕ} (hnK : n * K + 1 = p ^ f)
    (hn : 0 < n) {c : ℕ} (hc : c < K) :
    ∑ j ∈ range n, (Nat.digits p (c + j * K)).sum =
      (Nat.digits p (n * c)).sum + ∑ j ∈ range (n - 1), (Nat.digits p ((j + 1) * K)).sum := by
  have hpn : p.Coprime n := by
    refine (Nat.Prime.coprime_iff_not_dvd hp.out).2 fun h => ?_
    have h1 : p ∣ p ^ f := by
      rcases f with _ | f
      · rw [pow_zero] at hnK
        have : 1 ≤ n * K := Nat.one_le_iff_ne_zero.2 (Nat.mul_ne_zero hn.ne' (by omega))
        omega
      · exact dvd_pow_self p (Nat.succ_ne_zero f)
    rw [← hnK] at h1
    exact hp.out.one_lt.ne' (Nat.dvd_one.1 ((Nat.dvd_add_right (dvd_mul_of_dvd_left h K)).1 h1))
  have hp1 := hp.out.one_lt
  have hn0q : (n : ℚ) ≠ 0 := by exact_mod_cast hn.ne'
  have hK0 : (K : ℚ) ≠ 0 := by exact_mod_cast (show K ≠ 0 by omega)
  have hN : ((p : ℚ) ^ f - 1) = (n : ℚ) * K := by
    have := congrArg (Nat.cast (R := ℚ)) hnK
    push_cast at this
    linarith
  have hKN : (K : ℚ) / ((p : ℚ) ^ f - 1) = 1 / n := by
    rw [hN, div_eq_div_iff (mul_ne_zero hn0q hK0) hn0q]
    ring
  have hlt : ∀ A, A < n * K → A < p ^ f - 1 := fun A hA => by omega
  apply Nat.cast_injective (R := ℚ)
  simp only [Nat.cast_add, Nat.cast_sum]
  rw [sum_congr rfl fun j hj => Stickelberger.digits_sum_eq p hp1 f _
      (hlt _ (by rw [mem_range] at hj; nlinarith)),
    Stickelberger.digits_sum_eq p hp1 f _ (hlt _ (by nlinarith)),
    sum_congr rfl fun j hj => Stickelberger.digits_sum_eq p hp1 f _
      (hlt _ (by rw [mem_range] at hj; have : j + 1 < n := by omega
                 nlinarith))]
  rw [← mul_sum, ← mul_sum, ← mul_add, sum_comm, sum_comm (s := range (n - 1)), ← sum_add_distrib]
  congr 1
  refine sum_congr rfl fun i _ => ?_
  have hk : (p ^ i).Coprime n := Nat.Coprime.pow_left i hpn
  have H := sum_fract_hasseDavenport hn hk ((p : ℚ) ^ i * c / ((p : ℚ) ^ f - 1))
  convert H using 2
  · rename_i j hj
    congr 1
    calc (p : ℚ) ^ i * (((c + j * K : ℕ) : ℚ) / ((p : ℚ) ^ f - 1))
        = (p : ℚ) ^ i * c / ((p : ℚ) ^ f - 1) + j * p ^ i * (K / ((p : ℚ) ^ f - 1)) := by
          push_cast; ring
      _ = _ := by rw [hKN]; push_cast; ring
  · congr 1
    push_cast
    ring
  · refine sum_congr rfl fun j _ => ?_
    congr 1
    calc (p : ℚ) ^ i * ((((j + 1) * K : ℕ) : ℚ) / ((p : ℚ) ^ f - 1))
        = (j + 1) * p ^ i * (K / ((p : ℚ) ^ f - 1)) := by push_cast; ring
      _ = _ := by rw [hKN]; push_cast; ring

open Nat in
/-- **The leading coefficients match.** If `n K + 1 = p^f` and `c < K`, the products of digit
factorials satisfy `D(nc) ∏_{0<j<n} D(jK) = n^{cn} ∏_{j<n} D(c + jK)` in `ZMod p`: Anton's
congruence turns `DigitFactorial.unitFactorial_mul_identity` into digits, the signs agreeing because
`(p-1) v_p(A!) = A - s(A)` and the digit sums match (`digitSum_hasseDavenport`). -/
theorem digitFactorial_hasseDavenport (p : ℕ) [hp : Fact p.Prime] {n K f : ℕ}
    (hnK : n * K + 1 = p ^ f) (hn : 0 < n) {c : ℕ} (hc : c < K) :
    (Stickelberger.digitFactorial p (n * c) : ZMod p) *
        ∏ j ∈ range (n - 1), (Stickelberger.digitFactorial p ((j + 1) * K) : ZMod p) =
      (n : ZMod p) ^ (c * n) * ∏ j ∈ range n, (Stickelberger.digitFactorial p (c + j * K) : ZMod p) := by
  have h := DigitFactorial.unitFactorial_mul_identity hnK hn hc.le
  simp only [DigitFactorial.unitFactorial_eq, prod_mul_distrib, prod_pow_eq_pow_sum] at h
  -- the signs agree
  have hA : ∀ A, (p - 1) * padicValNat p A ! + (Nat.digits p A).sum = A := fun A => by
    rw [sub_one_mul_padicValNat_factorial, Nat.sub_add_cancel (Nat.digit_sum_le p A)]
  have hsum : n * c + ∑ j ∈ range (n - 1), (j + 1) * K = ∑ j ∈ range n, (c + j * K) := by
    obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    rw [sum_add_distrib, sum_const, card_range, smul_eq_mul, sum_range_succ', Nat.add_sub_cancel]
    ring
  have hs := digitSum_hasseDavenport p hnK hn hc
  have e1 : ∑ j ∈ range n, (c + j * K) =
      (p - 1) * ∑ j ∈ range n, padicValNat p (c + j * K) ! +
        ∑ j ∈ range n, (Nat.digits p (c + j * K)).sum := by
    rw [mul_sum, ← sum_add_distrib]; exact sum_congr rfl fun j _ => (hA _).symm
  have e2 : ∑ j ∈ range (n - 1), (j + 1) * K =
      (p - 1) * ∑ j ∈ range (n - 1), padicValNat p ((j + 1) * K) ! +
        ∑ j ∈ range (n - 1), (Nat.digits p ((j + 1) * K)).sum := by
    rw [mul_sum, ← sum_add_distrib]; exact sum_congr rfl fun j _ => (hA _).symm
  have e3 := hA (n * c)
  have hv : padicValNat p (n * c) ! + ∑ j ∈ range (n - 1), padicValNat p ((j + 1) * K) ! =
      ∑ j ∈ range n, padicValNat p (c + j * K) ! := by
    have hp1 : 0 < p - 1 := by have := hp.out.one_lt; omega
    refine Nat.eq_of_mul_eq_mul_left hp1 ?_
    rw [mul_add]
    omega
  rw [← hv, pow_add] at h
  have hu : ((-1 : ZMod p) ^ padicValNat p (n * c) ! *
      (-1) ^ ∑ j ∈ range (n - 1), padicValNat p ((j + 1) * K) !) ≠ 0 :=
    mul_ne_zero (pow_ne_zero _ (neg_ne_zero.2 one_ne_zero)) (pow_ne_zero _ (neg_ne_zero.2 one_ne_zero))
  apply mul_left_cancel₀ hu
  linear_combination h

end HasseDavenport
