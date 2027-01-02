/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import MathlibExt.QDifferenceModule.ConvLaurent

/-!
# Operators on the convergent Laurent series

* `sigma v q`: the substitution `f(x) ↦ f(q x)`, for a unit `q`;
* `iota v n`: the substitution `f(z) ↦ f(x^n)`, which makes the series in `x = z^{1/n}` an extension
  of the series in `z`;
* `mono v t`: the monomial `x^t`, for an integer `t`;
* `mem_iff`: a Laurent series is convergent if and only if its coefficients are bounded by a
  geometric sequence.

-- Ref: [vanderput2006] §§1–3.
-/

set_option autoImplicit false

namespace MathlibExt.QDifferenceModule

variable {k : Type*} [CommRing k] [IsDomain k] {v : AbsoluteValue k ℝ}

omit [IsDomain k] in
theorem coeff_ofPowerSeries_neg (p : PowerSeries k) {i : ℤ} (hi : i < 0) :
    (HahnSeries.ofPowerSeries ℤ k p).coeff i = 0 := by
  rw [HahnSeries.ofPowerSeries_apply]
  refine HahnSeries.embDomain_notin_range ?_
  rintro ⟨n, hn⟩
  have : ((n : ℕ) : ℤ) = i := hn
  omega

/-- A Laurent series is convergent if and only if its coefficients are bounded by a geometric
sequence. -/
theorem mem_iff {f : HahnSeries ℤ k} : f ∈ ConvLaurent v ↔ ∃ m : ℕ,
    (∀ i : ℤ, i < -m → f.coeff i = 0) ∧
    IsConv v (PowerSeries.mk fun n => f.coeff (n - m)) := by
  have key : ∀ (m : ℕ) (i : ℤ), (HahnSeries.ofPowerSeries ℤ k (PowerSeries.X ^ m) * f).coeff i =
      f.coeff (i - m) := fun m i => by
    rw [HahnSeries.ofPowerSeries_X_pow]
    have := HahnSeries.coeff_single_mul_add (r := (1 : k)) (x := f) (a := i - m) (b := (m : ℤ))
    rwa [sub_add_cancel, one_mul] at this
  constructor
  · rintro ⟨m, p, hp, h⟩
    refine ⟨m, fun i hi => ?_, ?_⟩
    · have := key m (i + m)
      rw [add_sub_cancel_right] at this
      rw [← this, h, coeff_ofPowerSeries_neg _ (by omega)]
    · convert hp
      ext n
      rw [PowerSeries.coeff_mk, ← key, h, HahnSeries.ofPowerSeries_apply_coeff]
  · rintro ⟨m, h0, hp⟩
    refine ⟨m, _, hp, ?_⟩
    ext i
    rw [key]
    rcases lt_or_ge i 0 with hi | hi
    · rw [coeff_ofPowerSeries_neg _ hi, h0 _ (by omega)]
    · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hi
      rw [HahnSeries.ofPowerSeries_apply_coeff, PowerSeries.coeff_mk]

/-! ## The substitution `x ↦ q x` -/

/-- The substitution `f(x) ↦ f(q x)` on formal Laurent series. -/
def scale (q : kˣ) : HahnSeries ℤ k →+* HahnSeries ℤ k where
  toFun f := ⟨fun i => ((q ^ i : kˣ) : k) * f.coeff i,
    f.isPWO_support.mono fun i hi => right_ne_zero_of_mul hi⟩
  map_zero' := by ext i; simp
  map_one' := by
    ext i
    show _ * HahnSeries.coeff 1 i = HahnSeries.coeff 1 i
    rw [HahnSeries.coeff_one]
    split_ifs with h
    · rw [h]; simp
    · simp
  map_add' f g := by ext i; simp [mul_add]
  map_mul' f g := by
    ext i
    show _ * (f * g).coeff i = _
    rw [HahnSeries.coeff_mul, HahnSeries.coeff_mul, Finset.mul_sum]
    refine Finset.sum_congr ?_ fun p hp => ?_
    · ext p
      simp [Finset.mem_addAntidiagonal]
    · rw [Finset.mem_addAntidiagonal] at hp
      show _ = _ * f.coeff p.1 * (_ * g.coeff p.2)
      rw [← hp.2.2, zpow_add, Units.val_mul]; ring

theorem coeff_scale (q : kˣ) (f : HahnSeries ℤ k) (i : ℤ) :
    (scale q f).coeff i = ((q ^ i : kˣ) : k) * f.coeff i := rfl

theorem scale_mem (q : kˣ) {f : HahnSeries ℤ k} (hf : f ∈ ConvLaurent v) : scale q f ∈ ConvLaurent
    v := by
  rw [mem_iff] at hf ⊢
  obtain ⟨m, h0, C, R, hC, hR, h⟩ := hf
  refine ⟨m, fun i hi => by rw [coeff_scale, h0 i hi, mul_zero],
    v ((q ^ (-(m : ℤ)) : kˣ) : k) * C, R * max 1 (v q), mul_nonneg (v.nonneg _) hC,
    one_le_mul_of_one_le_of_one_le hR (le_max_left _ _), fun n => ?_⟩
  have := h n
  rw [PowerSeries.coeff_mk] at this ⊢
  rw [coeff_scale, sub_eq_add_neg, add_comm (n : ℤ), zpow_add, Units.val_mul, v.map_mul, v.map_mul,
    zpow_natCast, Units.val_pow_eq_pow_val, map_pow, mul_pow, add_comm _ (n : ℤ), ← sub_eq_add_neg]
  calc _ = v ((q ^ (-(m : ℤ)) : kˣ) : k) * (v (f.coeff (n - m)) * v q ^ n) := by ring
    _ ≤ v ((q ^ (-(m : ℤ)) : kˣ) : k) * (C * R ^ n * max 1 (v q) ^ n) := by
        refine mul_le_mul_of_nonneg_left (mul_le_mul this
          (pow_le_pow_left₀ (v.nonneg _) (le_max_right _ _) n) (pow_nonneg (v.nonneg _) n)
          (by positivity)) (v.nonneg _)
    _ = _ := by ring

variable (v)

/-- The substitution `f(x) ↦ f(q x)` on convergent Laurent series. -/
noncomputable def sigma (q : kˣ) : ConvLaurent v →+* ConvLaurent v :=
  ((scale q).comp (ConvLaurent v).subtype).codRestrict _ fun f => scale_mem q f.2

variable {v}

/-- The coefficient of `x^i`. -/
def cf (f : ConvLaurent v) (i : ℤ) : k := f.1.coeff i

theorem ext_cf {f g : ConvLaurent v} (h : ∀ i, cf f i = cf g i) : f = g :=
  Subtype.ext (HahnSeries.ext (funext h))

@[simp] theorem cf_sigma (q : kˣ) (f : ConvLaurent v) (i : ℤ) :
    cf (sigma v q f) i = ((q ^ i : kˣ) : k) * cf f i := rfl

@[simp] theorem cf_add (f g : ConvLaurent v) (i : ℤ) : cf (f + g) i = cf f i + cf g i := rfl

/-- The coefficient of `x^i` as an additive map. -/
def cfHom (i : ℤ) : ConvLaurent v →+ k :=
  { toFun := fun f => cf f i, map_zero' := rfl, map_add' := fun f g => cf_add f g i }

theorem cf_sum {ι : Type*} (s : Finset ι) (f : ι → ConvLaurent v) (i : ℤ) :
    cf (∑ j ∈ s, f j) i = ∑ j ∈ s, cf (f j) i := map_sum (cfHom i) f s

theorem sigma_sigma (q q' : kˣ) (f : ConvLaurent v) : sigma v q (sigma v q' f) =
    sigma v (q * q') f :=
  ext_cf fun i => by simp [mul_zpow, mul_assoc]

theorem sigma_one (f : ConvLaurent v) : sigma v 1 f = f := ext_cf fun i => by simp

theorem sigma_bijective (q : kˣ) : Function.Bijective (sigma v q) :=
  Function.bijective_iff_has_inverse.2
      ⟨sigma v q⁻¹, fun f => by rw [sigma_sigma, inv_mul_cancel, sigma_one],
    fun f => by rw [sigma_sigma, mul_inv_cancel, sigma_one]⟩

/-! ## The substitution `z ↦ x^n` -/

/-- Multiplication by `n` on the exponents. -/
def mulEmb (n : ℕ) [NeZero n] : ℤ ↪o ℤ :=
  OrderEmbedding.ofStrictMono (fun i => (n : ℤ) * i) fun _ _ h =>
    mul_lt_mul_of_pos_left h (by exact_mod_cast Nat.pos_of_neZero n)

/-- The substitution `f(z) ↦ f(x^n)` on formal Laurent series. -/
noncomputable def stretch (n : ℕ) [NeZero n] : HahnSeries ℤ k →+* HahnSeries ℤ k :=
  HahnSeries.embDomainRingHom (AddMonoidHom.mulLeft (n : ℤ))
    (fun _ _ h => (mulEmb n).injective h) fun _ _ => (mulEmb n).le_iff_le

omit [IsDomain k] in
theorem coeff_stretch (n : ℕ) [NeZero n] (f : HahnSeries ℤ k) (i : ℤ) :
    (stretch n f).coeff (n * i) = f.coeff i :=
  HahnSeries.embDomain_coeff (f := mulEmb n)

omit [IsDomain k] in
theorem coeff_stretch_of_not_dvd (n : ℕ) [NeZero n] (f : HahnSeries ℤ k) {i : ℤ}
    (hi : ¬ (n : ℤ) ∣ i) :
    (stretch n f).coeff i = 0 :=
  HahnSeries.embDomain_notin_range (f := mulEmb n) fun ⟨j, hj⟩ => hi ⟨j, hj.symm⟩

theorem stretch_mem (n : ℕ) [NeZero n] {f : HahnSeries ℤ k} (hf : f ∈ ConvLaurent v) :
    stretch n f ∈ ConvLaurent v := by
  rw [mem_iff] at hf ⊢
  obtain ⟨m, h0, C, R, hC, hR, h⟩ := hf
  have hn : 0 < n := Nat.pos_of_neZero n
  refine ⟨n * m, fun i hi => ?_, C, R, hC, hR, fun j => ?_⟩
  · by_cases hd : (n : ℤ) ∣ i
    · obtain ⟨i, rfl⟩ := hd
      rw [coeff_stretch]
      refine h0 _ ?_
      push_cast at hi
      nlinarith [(by exact_mod_cast hn : (0 : ℤ) < n)]
    · exact coeff_stretch_of_not_dvd n f hd
  · rw [PowerSeries.coeff_mk]
    by_cases hd : (n : ℤ) ∣ (j - (n * m : ℕ))
    · have hd' : (n : ℤ) ∣ j := by
        have := dvd_add hd (Dvd.intro (m : ℤ) rfl : (n : ℤ) ∣ n * m)
        rwa [Nat.cast_mul, sub_add_cancel] at this
      obtain ⟨j, rfl⟩ := Int.natCast_dvd_natCast.1 hd'
      rw [show ((n * j : ℕ) : ℤ) - (n * m : ℕ) = n * (j - m) by push_cast; ring, coeff_stretch]
      have := h j
      rw [PowerSeries.coeff_mk] at this
      refine this.trans (mul_le_mul_of_nonneg_left (pow_le_pow_right₀ hR ?_) hC)
      exact Nat.le_mul_of_pos_left j hn
    · rw [coeff_stretch_of_not_dvd n f hd, map_zero]
      positivity

variable (v)

/-- The substitution `f(z) ↦ f(x^n)` on convergent Laurent series. -/
noncomputable def iota (n : ℕ) [NeZero n] : ConvLaurent v →+* ConvLaurent v :=
  ((stretch n).comp (ConvLaurent v).subtype).codRestrict _ fun f => stretch_mem n f.2

variable {v}

@[simp] theorem cf_iota (n : ℕ) [NeZero n] (f : ConvLaurent v) (i : ℤ) : cf (iota v n f) (n * i) =
    cf f i :=
  coeff_stretch n f.1 i

theorem cf_iota_of_not_dvd (n : ℕ) [NeZero n] (f : ConvLaurent v) {i : ℤ} (hi : ¬ (n : ℤ) ∣ i) :
    cf (iota v n f) i = 0 := coeff_stretch_of_not_dvd n f.1 hi

/-- `f(q x^n)`, `q = r^n`, is `f(x^n)` at `r x`. -/
theorem iota_sigma (n : ℕ) [NeZero n] {q r : kˣ} (h : r ^ n = q) (f : ConvLaurent v) :
    iota v n (sigma v q f) = sigma v r (iota v n f) := ext_cf fun i => by
  by_cases hd : (n : ℤ) ∣ i
  · obtain ⟨i, rfl⟩ := hd
    rw [cf_iota, cf_sigma, cf_sigma, cf_iota, zpow_mul, zpow_natCast, h]
  · rw [cf_iota_of_not_dvd n _ hd, cf_sigma, cf_iota_of_not_dvd n _ hd, mul_zero]

/-! ## Monomials -/

theorem single_mem (t : ℤ) (a : k) : HahnSeries.single t a ∈ ConvLaurent v := by
  refine mem_iff.2 ⟨t.natAbs, fun i hi => HahnSeries.coeff_single_of_ne (by omega),
    v a, 1, v.nonneg a, le_rfl, fun n => ?_⟩
  rw [PowerSeries.coeff_mk, one_pow, mul_one]
  by_cases h : (n : ℤ) - t.natAbs = t
  · rw [h, HahnSeries.coeff_single_same]
  · rw [HahnSeries.coeff_single_of_ne h, map_zero]; exact v.nonneg a

variable (v)

/-- The monomial `a x^t`. -/
noncomputable def mono (t : ℤ) (a : k) : ConvLaurent v := ⟨HahnSeries.single t a, single_mem t a⟩

variable {v}

theorem cf_mono (t : ℤ) (a : k) (i : ℤ) : cf (mono v t a) i = if i = t then a else 0 := by
  split_ifs with h
  · rw [h]; exact HahnSeries.coeff_single_same t a
  · exact HahnSeries.coeff_single_of_ne h

theorem mono_mul_mono (t s : ℤ) (a b : k) : mono v t a * mono v s b = mono v (t + s) (a * b) :=
  Subtype.ext (HahnSeries.single_mul_single)

theorem mono_zero_one : mono v 0 1 = 1 := rfl

@[simp] theorem cf_mono_mul (t : ℤ) (a : k) (f : ConvLaurent v) (i : ℤ) :
    cf (mono v t a * f) i = a * cf f (i - t) := by
  have := HahnSeries.coeff_single_mul_add (r := a) (x := f.1) (a := i - t) (b := t)
  rwa [sub_add_cancel] at this

theorem sigma_mono (q : kˣ) (t : ℤ) (a : k) :
    sigma v q (mono v t a) = mono v t (((q ^ t : kˣ) : k) * a) := ext_cf fun i => by
  rw [cf_sigma, cf_mono, cf_mono]
  split_ifs with h
  · rw [h]
  · rw [mul_zero]

theorem iota_mono (n : ℕ) [NeZero n] (t : ℤ) (a : k) : iota v n (mono v t a) = mono v (n * t) a :=
  ext_cf fun i => by
  have hn : (n : ℤ) ≠ 0 := by exact_mod_cast NeZero.ne n
  by_cases hd : (n : ℤ) ∣ i
  · obtain ⟨i, rfl⟩ := hd
    rw [cf_iota, cf_mono, cf_mono]
    simp only [mul_right_inj' hn]
  · rw [cf_iota_of_not_dvd n _ hd, cf_mono, if_neg (fun h => hd ⟨t, h⟩)]

/-! ## Orders and inverses -/

/-- The order of a series at `x = 0` (and `0` for the zero series). -/
noncomputable def ord (f : ConvLaurent v) : ℤ := f.1.order

theorem cf_ord_ne {f : ConvLaurent v} (hf : f ≠ 0) : cf f (ord f) ≠ 0 :=
  HahnSeries.coeff_order_eq_zero.not.2 fun h => hf (Subtype.ext h)

theorem cf_of_lt_ord {f : ConvLaurent v} {i : ℤ} (hi : i < ord f) : cf f i = 0 :=
  HahnSeries.coeff_eq_zero_of_lt_order hi

theorem ord_le {f : ConvLaurent v} {i : ℤ} (h : cf f i ≠ 0) : ord f ≤ i :=
  HahnSeries.order_le_of_coeff_ne_zero h

theorem ord_eq {f : ConvLaurent v} {i : ℤ} (h : cf f i ≠ 0) (h' : ∀ j < i, cf f j = 0) : ord f =
    i :=
  le_antisymm (ord_le h) (not_lt.1 fun hlt => cf_ord_ne (by rintro rfl; exact h rfl) (h' _ hlt))

theorem ord_mul {f g : ConvLaurent v} (hf : f ≠ 0) (hg : g ≠ 0) : ord (f * g) = ord f + ord g :=
  HahnSeries.order_mul (fun h => hf (Subtype.ext h)) fun h => hg (Subtype.ext h)

theorem ord_mono (t : ℤ) {a : k} (ha : a ≠ 0) : ord (mono v t a) = t := HahnSeries.order_single ha

theorem mono_ne_zero (t : ℤ) {a : k} (ha : a ≠ 0) : mono v t a ≠ 0 := fun h => by
  have := congrArg (cf · t) h
  simp only [cf_mono, if_true] at this
  exact ha this

theorem sigma_ne_zero (q : kˣ) {f : ConvLaurent v} (hf : f ≠ 0) : sigma v q f ≠ 0 := fun h =>
  hf ((sigma_bijective q).1 (h.trans (map_zero _).symm))

theorem ord_sigma (q : kˣ) (f : ConvLaurent v) : ord (sigma v q f) = ord f := by
  by_cases hf : f = 0
  · rw [hf, map_zero]
  · refine ord_eq ?_ fun j hj => ?_
    · rw [cf_sigma]; exact mul_ne_zero (Units.ne_zero _) (cf_ord_ne hf)
    · rw [cf_sigma, cf_of_lt_ord hj, mul_zero]

theorem iota_ne_zero (n : ℕ) [NeZero n] {f : ConvLaurent v} (hf : f ≠ 0) : iota v n f ≠ 0 :=
    fun h => by
  refine cf_ord_ne hf ?_
  rw [← cf_iota n, h]; rfl

theorem ord_iota (n : ℕ) [NeZero n] (f : ConvLaurent v) : ord (iota v n f) = n * ord f := by
  by_cases hf : f = 0
  · rw [hf, map_zero, show ord (0 : ConvLaurent v) = 0 from HahnSeries.order_zero, mul_zero]
  · refine ord_eq ?_ fun j hj => ?_
    · rw [cf_iota]; exact cf_ord_ne hf
    · by_cases hd : (n : ℤ) ∣ j
      · obtain ⟨j, rfl⟩ := hd
        rw [cf_iota]
        exact cf_of_lt_ord (lt_of_mul_lt_mul_left hj (Int.natCast_nonneg n))
      · exact cf_iota_of_not_dvd n f hd

/-- Over a field `k` the convergent Laurent series form a field. -/
theorem isField (hk : IsField k) : IsField (ConvLaurent v) := by
  refine ⟨⟨0, 1, fun h => ?_⟩, mul_comm, fun {f} hf => ?_⟩
  · exact mono_ne_zero (v := v) 0 (one_ne_zero (α := k)) (mono_zero_one.trans h.symm)
  · set g : ConvLaurent v := mono v (-ord f) 1 * f with hg
    have hg0 : ∀ i < 0, cf g i = 0 := fun i hi => by
      rw [hg, cf_mono_mul, cf_of_lt_ord (by omega), mul_zero]
    have hg1 : cf g 0 ≠ 0 := by rw [hg, cf_mono_mul, zero_sub, neg_neg, one_mul]; exact cf_ord_ne hf
    obtain ⟨m, -, C, R, hC, hR, h⟩ := mem_iff.1 g.2
    have hp : IsConv v (PowerSeries.mk fun n => cf g n) := by
      refine ⟨C * R ^ m, R, by positivity, hR, fun n => ?_⟩
      have := h (n + m)
      rw [PowerSeries.coeff_mk] at this ⊢
      rw [Nat.cast_add, add_sub_cancel_right] at this
      refine this.trans_eq (by rw [pow_add]; ring)
    obtain ⟨u, hu⟩ := hk.mul_inv_cancel hg1
    obtain ⟨w, hw, hgw⟩ := hp.exists_mul_eq_one u (by
      rw [← PowerSeries.coeff_zero_eq_constantCoeff_apply, PowerSeries.coeff_mk, mul_comm]; exact
          hu)
    have hgp : g.1 = HahnSeries.ofPowerSeries ℤ k (PowerSeries.mk fun n => cf g n) := by
      ext i
      rcases lt_or_ge i 0 with hi | hi
      · rw [coeff_ofPowerSeries_neg _ hi]; exact hg0 i hi
      · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hi
        rw [HahnSeries.ofPowerSeries_apply_coeff, PowerSeries.coeff_mk]; rfl
    let w' : ConvLaurent v := ⟨HahnSeries.ofPowerSeries ℤ k w, 0, w, hw, by simp⟩
    have h1 : g * w' = 1 := Subtype.ext (by
      show g.1 * HahnSeries.ofPowerSeries ℤ k w = 1
      rw [hgp, ← map_mul, hgw, map_one])
    exact ⟨mono v (-ord f) 1 * w', by rw [← h1, hg]; ring⟩

end MathlibExt.QDifferenceModule
