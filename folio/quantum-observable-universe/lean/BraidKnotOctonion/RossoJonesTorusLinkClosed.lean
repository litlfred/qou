import BraidKnotOctonion.SchurWeylTrace

/-!
# The Rosso–Jones formula for torus links as one sum over the common divisor

`RossoJonesTorusLink` gives the value of the Markov trace on `(s₀ ⋯ s_{n−1})^p` as a double sum
over weight spaces. Here we sum it. Let `r = n + 1 = d e` and `p = d a`. Then

  `(q² + 1)^r t(γ^p) = q^r Σ_{k=0}^{d} C(d, k) [r + 1 − 2 k e] q^{A_k}`,

  `A_k = a ((d − k)(r − 1 − k e) + k (k e − 3))`

(`markov_torusLink_closed`). If `d = 1` only `k = 0, 1` occur and this is the formula for torus
knots.

The two weighted rotations in the double sum have the same traces up to the exchange of the letters,
`k ↦ d − k` (`rhoTr_mul`, `rho'Tr_mul`). So each trace occurs with the coefficient
`Σ_{m ≥ j} q^{2m} − Σ_{m > r − j} q^{2m} = q^r [r + 1 − 2j]` (`geo_sub`).

All statements hold over any commutative ring with a unit `q`; the last one also needs the unit
`q² + 1`.

The formula is (3.32) of Isidro, Labastida and Ramallo.

-- Ref: [rosso-jones1993] Rosso–Jones, *J. Knot Theory Ramifications* 2 (1993)
-- Ref: [isidro-labastida-ramallo1993] Isidro–Labastida–Ramallo, *Nucl. Phys. B* 398 (1993), (3.32)
-/

namespace QOU.Archimedean.RossoJonesClosed

open QOU.Archimedean.RossoJonesGeneral QOU.Archimedean.SchurWeylTrace
open QOU.IwahoriHecke.TensorMarkovModel QOU.IwahoriHecke.JonesNormalForm
open QOU.IwahoriHecke.MarkovPeel

variable {R : Type*} [CommRing R] {q : R}

/-- The integer powers of the unit `q`. -/
noncomputable def zp (hq : IsUnit q) (N : ℤ) : R := ((hq.unit ^ N : Rˣ) : R)

theorem zp_add (hq : IsUnit q) (M N : ℤ) : zp hq (M + N) = zp hq M * zp hq N := by
  simp [zp, zpow_add]

theorem zp_nat (hq : IsUnit q) (k : ℕ) : zp hq k = q ^ k := by simp [zp]

theorem zp_neg_nat (hq : IsUnit q) (k : ℕ) : zp hq (-(k : ℤ)) = Ring.inverse q ^ k := by
  have h : q ^ k * zp hq (-(k : ℤ)) = 1 := by
    rw [← zp_nat hq, ← zp_add, add_neg_cancel]; simp [zp]
  have h' : q ^ k * Ring.inverse q ^ k = 1 := by
    rw [← mul_pow, Ring.mul_inverse_cancel _ hq, one_pow]
  exact (hq.pow k).mul_left_cancel (h.trans h'.symm)

theorem zp_pow (hq : IsUnit q) (N : ℤ) (k : ℕ) : zp hq N ^ k = zp hq (N * k) := by
  simp [zp, zpow_mul]

/-- The exponent `a ((d − k)(d e − 1 − k e) + k (k e − 3))`. -/
def expo (d e a k : ℤ) : ℤ := a * ((d - k) * (d * e - 1 - k * e) + k * (k * e - 3))

/-! ### The traces of the two weighted rotations -/

theorem fixCount_mul {n p d e a k : ℕ} (hn : n + 1 = d * e) (hp : p = d * a)
    (hd : Nat.gcd (n + 1) p = d) : fixCount n p (k * e) = d.choose k := by
  have hd0 : 0 < d := Nat.pos_of_ne_zero fun h => by simp [h] at hn
  have he0 : 0 < e := Nat.pos_of_ne_zero fun h => by simp [h] at hn
  have he : (n + 1) / d = e := by rw [hn, Nat.mul_div_cancel_left _ hd0]
  simp only [fixCount, hd, he, Dvd.intro_left k rfl, if_true, Nat.mul_div_cancel _ he0]

theorem fixCount_of_not_dvd {n p d e j : ℕ} (hn : n + 1 = d * e)
    (hd : Nat.gcd (n + 1) p = d) (hj : ¬ e ∣ j) : fixCount n p j = 0 := by
  have hd0 : 0 < d := Nat.pos_of_ne_zero fun h => by simp [h] at hn
  have he : (n + 1) / d = e := by rw [hn, Nat.mul_div_cancel_left _ hd0]
  simp only [fixCount, hd, he, hj, if_false]

theorem div_aux {n p d e a k : ℕ} (hn : n + 1 = d * e) (hp : p = d * a) :
    p * (k * e) / (n + 1) = a * k := by
  rw [hp, hn, show d * a * (k * e) = d * e * (a * k) by ring]
  exact Nat.mul_div_cancel_left _ (by omega)

/-- The trace of `ρ^p` on the words with `k e` ones. -/
theorem rhoTr_mul (hq : IsUnit q) {n p d e a k : ℕ} (hn : n + 1 = d * e) (hp : p = d * a)
    (hd : Nat.gcd (n + 1) p = d) (hk : k ≤ d) :
    rhoTr q n p (k * e) = (d.choose k : R) * zp hq (expo d e a k) := by
  have he0 : 0 < e := Nat.pos_of_ne_zero fun h => by simp [h] at hn
  rw [rhoTr, fixCount_mul hn hp hd, div_aux hn hp]
  congr 1
  have hak : p - a * k = a * (d - k) := by rw [hp, Nat.mul_sub, Nat.mul_comm d a]
  have hnz : (n : ℤ) = d * e - 1 := by
    have := congrArg (Nat.cast (R := ℤ)) hn
    push_cast at this; linarith
  rw [hak, ← zp_nat hq, zp_pow, ← zp_neg_nat hq, ← zp_nat hq, ← zp_add, zp_pow, ← zp_add]
  congr 1
  have h1 : ((n - k * e : ℕ) : ℤ) * ((a * (d - k) : ℕ) : ℤ)
      = (d * e - 1 - k * e) * (a * (d - k)) := by
    rcases hk.eq_or_lt with rfl | hlt
    · simp
    · have : k * e ≤ n := by nlinarith [Nat.mul_le_mul_right e (Nat.succ_le_of_lt hlt)]
      push_cast [Nat.cast_sub this, Nat.cast_sub hk]; rw [hnz]
  have h2 : (((k * e - 1 : ℕ) : ℤ) + -((2 : ℕ) : ℤ)) * ((a * k : ℕ) : ℤ)
      = (k * e - 3) * (a * k) := by
    rcases Nat.eq_zero_or_pos k with rfl | hk0
    · simp
    · push_cast [Nat.cast_sub (Nat.mul_pos hk0 he0)]; ring
  rw [h1, h2, expo]; ring

/-- The trace of `ρ'^p` on the words with `k e` ones is the one of `ρ^p` with `(d − k) e` ones. -/
theorem rho'Tr_mul (hq : IsUnit q) {n p d e a k : ℕ} (hn : n + 1 = d * e) (hp : p = d * a)
    (hd : Nat.gcd (n + 1) p = d) (hk : k ≤ d) :
    rho'Tr q n p (k * e) = rhoTr q n p ((d - k) * e) := by
  have he0 : 0 < e := Nat.pos_of_ne_zero fun h => by simp [h] at hn
  rw [rhoTr_mul hq hn hp hd (Nat.sub_le d k), Nat.choose_symm hk, rho'Tr, fixCount_mul hn hp hd,
    div_aux hn hp]
  congr 1
  have hak : p - a * k = a * (d - k) := by rw [hp, Nat.mul_sub, Nat.mul_comm d a]
  have hnz : (n : ℤ) = d * e - 1 := by
    have := congrArg (Nat.cast (R := ℤ)) hn
    push_cast at this; linarith
  rw [hak, ← zp_nat hq, ← zp_neg_nat hq, ← zp_add, zp_pow, ← zp_nat hq, zp_pow, ← zp_add]
  congr 1
  have h1 : (((n - k * e : ℕ) : ℤ) + -((2 : ℕ) : ℤ)) * ((a * (d - k) : ℕ) : ℤ)
      = (d * e - 1 - k * e - 2) * (a * (d - k)) := by
    rcases hk.eq_or_lt with rfl | hlt
    · simp
    · have : k * e ≤ n := by nlinarith [Nat.mul_le_mul_right e (Nat.succ_le_of_lt hlt)]
      push_cast [Nat.cast_sub this, Nat.cast_sub hk]; rw [hnz]; ring
  have h2 : ((k * e - 1 : ℕ) : ℤ) * ((a * k : ℕ) : ℤ) = (k * e - 1) * (a * k) := by
    rcases Nat.eq_zero_or_pos k with rfl | hk0
    · simp
    · push_cast [Nat.cast_sub (Nat.mul_pos hk0 he0)]; ring
  rw [h1, h2, expo, Nat.cast_sub hk]; ring

/-! ### The geometric sums -/

/-- `1 + q² + ⋯ + q^{2(N−1)}`. -/
def geo (q : R) (N : ℕ) : R := ∑ m ∈ Finset.range N, (q ^ 2) ^ m

theorem geo_add (q : R) (b c : ℕ) : geo q (b + c) = geo q b + q ^ (2 * b) * geo q c := by
  simp only [geo, Finset.sum_range_add, Finset.mul_sum]
  congr 1
  exact Finset.sum_congr rfl fun m _ => by ring

theorem mul_geo (hq : IsUnit q) (c : ℕ) : q * geo q c = q ^ c * qn q c := by
  induction c with
  | zero => simp [geo]
  | succ c ih =>
    rw [geo, Finset.sum_range_succ, ← geo, mul_add, ih, qn_succ]
    linear_combination (-(q ^ c * qn q c)) * Ring.mul_inverse_cancel _ hq

/-- `q (Σ_{m<a} q^{2m} − Σ_{m<b} q^{2m}) = q^{a+b} [a − b]`. -/
theorem geo_sub (hq : IsUnit q) (a b : ℕ) :
    q * (geo q a - geo q b) = q ^ (a + b) * qZ q ((a : ℤ) - b) := by
  rcases le_total b a with h | h
  · obtain ⟨c, rfl⟩ := Nat.exists_eq_add_of_le h
    rw [geo_add, show ((b + c : ℕ) : ℤ) - b = (c : ℤ) by push_cast; ring, qZ_nat]
    linear_combination q ^ (2 * b) * mul_geo hq c
  · obtain ⟨c, rfl⟩ := Nat.exists_eq_add_of_le h
    rw [geo_add, show (a : ℤ) - (a + c : ℕ) = -(c : ℤ) by push_cast; ring, qZ_neg_nat]
    linear_combination (-q ^ (2 * a)) * mul_geo hq c

theorem sum_geo (q : R) (f : ℕ → R) (N : ℕ) :
    ∑ m ∈ Finset.range N, (q ^ 2) ^ m * ∑ j ∈ Finset.range (m + 1), f j
      = ∑ j ∈ Finset.range N, f j * (geo q N - geo q j) := by
  induction N with
  | zero => simp
  | succ N ih =>
    have h : geo q (N + 1) = geo q N + (q ^ 2) ^ N := Finset.sum_range_succ _ _
    have h2 : ∀ j, f j * (geo q (N + 1) - geo q j)
        = f j * (geo q N - geo q j) + (q ^ 2) ^ N * f j := fun j => by rw [h]; ring
    rw [Finset.sum_range_succ, ih, Finset.sum_congr rfl fun j _ => h2 j, Finset.sum_add_distrib,
      ← Finset.mul_sum, Finset.sum_range_succ (fun j => f j * (geo q N - geo q j))]
    ring

theorem sum_geo' (q : R) (g : ℕ → R) (N : ℕ) :
    ∑ m ∈ Finset.range N, (q ^ 2) ^ m * ∑ j ∈ Finset.range m, g j
      = ∑ j ∈ Finset.range N, g j * (geo q N - geo q (j + 1)) := by
  have h : ∀ m, ∑ j ∈ Finset.range m, g j = ∑ j ∈ Finset.range (m + 1), g j - g m := fun m => by
    rw [Finset.sum_range_succ]; ring
  have h2 : ∀ j, g j * (geo q N - geo q (j + 1))
      = g j * (geo q N - geo q j) - (q ^ 2) ^ j * g j := fun j => by
    rw [show geo q (j + 1) = geo q j + (q ^ 2) ^ j from Finset.sum_range_succ _ _]; ring
  rw [Finset.sum_congr rfl fun j _ => h2 j, Finset.sum_sub_distrib, ← sum_geo,
    ← Finset.sum_sub_distrib]
  exact Finset.sum_congr rfl fun m _ => by rw [h]; ring

/-- A double sum over weight spaces, with `g j = f (r − j)`, is one sum with the coefficients
`q^r [r + 1 − 2j]`. -/
theorem double_sum (hq : IsUnit q) (r : ℕ) (f g : ℕ → R) (hg : ∀ j ≤ r, g j = f (r - j)) :
    ∑ m ∈ Finset.range (r + 1), (q ^ 2) ^ m *
        (∑ j ∈ Finset.range (m + 1), f j - ∑ j ∈ Finset.range m, g j)
      = q ^ r * ∑ j ∈ Finset.range (r + 1), f j * qZ q ((r : ℤ) + 1 - 2 * j) := by
  simp only [mul_sub, Finset.sum_sub_distrib]
  rw [sum_geo, sum_geo', ← Finset.sum_range_reflect (fun j => g j * _), ← Finset.sum_sub_distrib,
    Finset.mul_sum]
  refine Finset.sum_congr rfl fun j hj => ?_
  have hj' : j ≤ r := Nat.lt_succ_iff.mp (Finset.mem_range.mp hj)
  rw [show r + 1 - 1 - j = r - j by omega, hg _ (Nat.sub_le r j), Nat.sub_sub_self hj']
  apply hq.mul_left_cancel
  have h := geo_sub hq (r - j + 1) j
  rw [show r - j + 1 + j = r + 1 by omega,
    show ((r - j + 1 : ℕ) : ℤ) - j = (r : ℤ) + 1 - 2 * j by push_cast [Nat.cast_sub hj']; ring] at h
  linear_combination f j * h

/-! ### The closed formula -/

theorem sum_multiples (f : ℕ → R) (d e : ℕ) (he : 0 < e) (hf : ∀ j, ¬ e ∣ j → f j = 0) :
    ∑ j ∈ Finset.range (d * e + 1), f j = ∑ k ∈ Finset.range (d + 1), f (k * e) := by
  rw [← Finset.sum_image (s := Finset.range (d + 1)) (g := fun k => k * e) (f := f)
    fun x _ y _ h => Nat.eq_of_mul_eq_mul_right he h]
  refine (Finset.sum_subset ?_ ?_).symm
  · intro j hj
    obtain ⟨k, hk, rfl⟩ := Finset.mem_image.mp hj
    exact Finset.mem_range.mpr
      (Nat.lt_succ_of_le (Nat.mul_le_mul_right e (Nat.lt_succ_iff.mp (Finset.mem_range.mp hk))))
  · intro j hj hn
    refine hf j fun ⟨k, hk⟩ => hn (Finset.mem_image.mpr ⟨k, ?_, by rw [hk, mul_comm]⟩)
    have := Finset.mem_range.mp hj
    exact Finset.mem_range.mpr (by nlinarith)

/-- The double sum of `RossoJonesTorusLink` for `n + 1 = d e` strands and the power `p = d a`. -/
theorem sum_closed (hq : IsUnit q) {n p d e a : ℕ} (hn : n + 1 = d * e) (hp : p = d * a)
    (hd : Nat.gcd (n + 1) p = d) :
    ∑ m ∈ Finset.range (n + 2), (q ^ 2) ^ m *
        (∑ j ∈ Finset.range (m + 1), rhoTr q n p j - ∑ j ∈ Finset.range m, rho'Tr q n p j)
      = q ^ (n + 1) * ∑ k ∈ Finset.range (d + 1),
          (d.choose k : R) * qZ q ((n : ℤ) + 2 - 2 * (k * e)) * zp hq (expo d e a k) := by
  have he0 : 0 < e := Nat.pos_of_ne_zero fun h => by simp [h] at hn
  have h0 : ∀ j, ¬ e ∣ j → rhoTr q n p j = 0 := fun j hj => by
    rw [rhoTr, fixCount_of_not_dvd hn hd hj]; simp
  have h0' : ∀ j, ¬ e ∣ j → rho'Tr q n p j = 0 := fun j hj => by
    rw [rho'Tr, fixCount_of_not_dvd hn hd hj]; simp
  rw [double_sum hq (n + 1) _ _ fun j hj => ?_]
  · congr 1
    conv_lhs => rw [hn]
    rw [sum_multiples _ d e he0 fun j hj => by rw [h0 j hj, zero_mul]]
    refine Finset.sum_congr rfl fun k hk => ?_
    rw [rhoTr_mul hq hn hp hd (Nat.lt_succ_iff.mp (Finset.mem_range.mp hk)),
      show ((d * e : ℕ) : ℤ) + 1 - 2 * ((k * e : ℕ) : ℤ) = (n : ℤ) + 2 - 2 * (k * e) by
        rw [← hn]; push_cast; ring]
    ring
  · by_cases hej : e ∣ j
    · obtain ⟨k, rfl⟩ := hej
      have hk : k ≤ d := by
        rw [hn, mul_comm d e] at hj
        exact Nat.le_of_mul_le_mul_left hj he0
      rw [mul_comm e k, rho'Tr_mul hq hn hp hd hk, hn, Nat.sub_mul]
    · rw [h0' j hej, h0 _ fun h => hej ?_]
      have := (Nat.dvd_sub_iff_right hj (hn ▸ Dvd.intro_left d rfl)).mp h
      exact this

/-- **The Rosso–Jones formula for every torus link.** Let `t` be a normalised Markov trace with the
parameter `z_D` on a Hecke family, `n + 1 = d e` strands, `p = d a` and `d = gcd (n + 1) p`. Then
`(q² + 1)^{n+1} t((s₀ ⋯ s_{n−1})^p) = q^{n+1} Σ_k C(d, k) [n + 2 − 2 k e] q^{expo d e a k}`. -/
theorem markov_torusLink_closed (hq : IsUnit q) (hq1 : IsUnit (q ^ 2 + 1))
    {B : Type*} [Ring B] [Algebra R B] {N : ℕ} {s : ℕ → B}
    (hs : HeckeFamily N (q - Ring.inverse q) 1 s)
    (t : B →ₗ[R] R) (ht1 : t 1 = 1) (hcyc : ∀ x y : B, t (x * y) = t (y * x))
    (hmark : ∀ k, k < N → ∀ x ∈ Algebra.adjoin R (s '' Set.Iio k),
      t (x * s k) = zD q * t x)
    {n p d e a : ℕ} (hnN : n ≤ N) (hn : n + 1 = d * e) (hp : p = d * a)
    (hd : Nat.gcd (n + 1) p = d) :
    (q ^ 2 + 1) ^ (n + 1) * t (cox s n ^ p)
      = q ^ (n + 1) * ∑ k ∈ Finset.range (d + 1),
          (d.choose k : R) * qZ q ((n : ℤ) + 2 - 2 * (k * e)) * zp hq (expo d e a k) := by
  rw [markov_rossoJones_torusLink hq hq1 hs t ht1 hcyc hmark hnN p, sum_closed hq hn hp hd]

end QOU.Archimedean.RossoJonesClosed
