import QOU.MathlibExt.BringGenus.Automorphisms

/-! # The places of Bring's function field over a point of the model

`exists_value`: at a place of degree 1 every function without a pole has a value in `k`.

`place_of_point`: for a point `(c, b)` of the model `t⁵ x² (x - 1) = -(x + 1)` with
`c ≠ 0, ±1` there is exactly one place at which `x` has the value `c` and `t` the value `b`; its
degree is 1 and `x - c` is a uniformiser there. The five places over `x = c` are exchanged by
`t ↦ ζ t`, and their degrees add up to 5. -/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial IsDedekindDomain nonZeroDivisors

namespace RiemannRoch

/-- `f` vanishes to order at least `n`. -/
def Near {F : Type*} [CommRing F] (ν : F → ℤ) (n : ℤ) (f : F) : Prop := f = 0 ∨ n ≤ ν f

namespace Near

variable {F : Type*} [Field F] {ν : F → ℤ} (h : IsNormVal ν) {n m : ℤ} {f g : F}

theorem mono (hf : Near ν n f) (hm : m ≤ n) : Near ν m f := hf.imp id fun h => hm.trans h

include h

theorem neg (hf : Near ν n f) : Near ν n (-f) := by
  by_cases h0 : f = 0
  · exact .inl (by rw [h0, neg_zero])
  · exact .inr (by rw [h.neg h0]; exact hf.resolve_left h0)

theorem add (hf : Near ν n f) (hg : Near ν n g) : Near ν n (f + g) := by
  by_cases h1 : f = 0
  · rwa [h1, zero_add]
  by_cases h2 : g = 0
  · rwa [h2, add_zero]
  by_cases h3 : f + g = 0
  · exact .inl h3
  · exact .inr ((le_min (hf.resolve_left h1) (hg.resolve_left h2)).trans (h.add _ _ h1 h2 h3))

theorem sub (hf : Near ν n f) (hg : Near ν n g) : Near ν n (f - g) := by
  rw [sub_eq_add_neg]; exact add h hf (neg h hg)

theorem mul (hf : Near ν n f) (hg : Near ν m g) : Near ν (n + m) (f * g) := by
  by_cases h1 : f = 0
  · exact .inl (by rw [h1, zero_mul])
  by_cases h2 : g = 0
  · exact .inl (by rw [h2, mul_zero])
  · refine .inr ?_
    rw [h.mul _ _ h1 h2]
    exact add_le_add (hf.resolve_left h1) (hg.resolve_left h2)

theorem mul_left (hf : Near ν 0 f) (hg : Near ν n g) : Near ν n (f * g) := by
  simpa using mul h hf hg

/-- A factor of order 0 can be cancelled. -/
theorem of_mul (hf : f ≠ 0) (h0 : ν f = 0) (hg : Near ν n (f * g)) : Near ν n g := by
  by_cases h2 : g = 0
  · exact .inl h2
  · have := hg.resolve_left (mul_ne_zero hf h2)
    rw [h.mul _ _ hf h2, h0, zero_add] at this
    exact .inr this

variable {k : Type*} [Field k] [Algebra k F] (hk : ∀ c : k, c ≠ 0 → ν (algebraMap k F c) = 0)
include hk

theorem const (c : k) : Near ν 0 (algebraMap k F c) := by
  by_cases h0 : c = 0
  · exact .inl (by rw [h0, map_zero])
  · exact .inr (hk c h0).ge

theorem const_eq_zero {c : k} (hc : Near ν 1 (algebraMap k F c)) : c = 0 := by
  by_contra h0
  have := hc.resolve_left ((_root_.map_ne_zero _).2 h0)
  rw [hk c h0] at this
  omega

/-- Two values agree. -/
theorem value_unique {c d : k} (hc : Near ν 1 (f - algebraMap k F c))
    (hd : Near ν 1 (f - algebraMap k F d)) : c = d := by
  have h1 := sub h hd hc
  rw [sub_sub_sub_cancel_left, ← map_sub] at h1
  exact sub_eq_zero.1 (const_eq_zero h hk h1)

/-- A function with a value different from 0 has order 0. -/
theorem ord_eq_zero {c : k} (hc : c ≠ 0) (hf : Near ν 1 (f - algebraMap k F c)) :
    f ≠ 0 ∧ ν f = 0 := by
  have hc' : algebraMap k F c ≠ 0 := (_root_.map_ne_zero _).2 hc
  have hf0 : f ≠ 0 := by
    rintro rfl
    rw [zero_sub] at hf
    exact hc (const_eq_zero h hk (by simpa using neg h hf))
  refine ⟨hf0, ?_⟩
  by_cases h0 : f - algebraMap k F c = 0
  · rw [sub_eq_zero.1 h0, hk c hc]
  · have h1 := (h.add_eq hc' h0 (by rw [hk c hc]; have := hf.resolve_left h0; omega)).2
    rwa [add_sub_cancel, hk c hc] at h1

end Near

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F]

section value

variable {R : Type*} [CommRing R] [IsDedekindDomain R] [Algebra R F] [IsFractionRing R F]
  [Algebra k R] [IsScalarTower k R F]

theorem near_of_mem (v : HeightOneSpectrum R) {r : R} (h : r ∈ v.asIdeal) :
    Near (ord F v) 1 (algebraMap R F r) := by
  by_cases h0 : r = 0
  · exact .inl (by rw [h0, map_zero])
  · exact .inr (one_le_ord_of_mem v h0 h)

/-- At a prime of degree 1 a function without a pole has a value. -/
theorem exists_value_prime (v : HeightOneSpectrum R) (hv : primeDeg k v = 1) {f : F}
    (hf : Near (ord F v) 0 f) : ∃ c : k, Near (ord F v) 1 (f - algebraMap k F c) := by
  by_cases h0 : f = 0
  · exact ⟨0, .inl (by rw [h0, map_zero, sub_zero])⟩
  haveI : Nontrivial (R ⧸ v.asIdeal) := Ideal.Quotient.nontrivial_iff.2 v.isPrime.ne_top
  have hsurj := (finrank_eq_one_iff_of_nonzero' (1 : R ⧸ v.asIdeal) one_ne_zero).1 hv
  have hres : ∀ r : R, ∃ c : k, r - algebraMap k R c ∈ v.asIdeal := fun r => by
    obtain ⟨c, hc⟩ := hsurj (Ideal.Quotient.mk _ r)
    refine ⟨c, Ideal.Quotient.eq.1 ?_⟩
    rw [← hc, Algebra.smul_def, mul_one]
    rfl
  obtain ⟨r, a, hr, e⟩ := exists_frac v h0 (hf.resolve_left h0)
  obtain ⟨c₁, h1⟩ := hres r
  obtain ⟨c₂, h2⟩ := hres a
  have hc₁ : c₁ ≠ 0 := by
    rintro rfl
    rw [map_zero, sub_zero] at h1
    exact hr h1
  have hr0 : r ≠ 0 := by rintro rfl; exact hr v.asIdeal.zero_mem
  refine ⟨c₂ / c₁, Near.of_mul (isNormVal_ord v) (f := algebraMap R F r)
    (by simpa using hr0) (ord_eq_zero_of_not_mem v hr) ?_⟩
  have h3 : a - r * algebraMap k R (c₂ / c₁) ∈ v.asIdeal := by
    have e1 : a - r * algebraMap k R (c₂ / c₁) = (a - algebraMap k R c₂) -
        algebraMap k R (c₂ / c₁) * (r - algebraMap k R c₁) := by
      have : algebraMap k R c₂ = algebraMap k R (c₂ / c₁) * algebraMap k R c₁ := by
        rw [← map_mul, div_mul_cancel₀ _ hc₁]
      rw [this]; ring
    rw [e1]
    exact sub_mem h2 (Ideal.mul_mem_left _ _ h1)
  have h4 := near_of_mem (F := F) v h3
  rw [map_sub, map_mul, ← e, ← IsScalarTower.algebraMap_apply] at h4
  rwa [mul_sub]

end value

variable [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

/-- **Values at a place of degree 1.** -/
theorem exists_value (p : Place (chart₁ k F) (chart₂ k F))
    (hp : placeDeg k (chart₁ k F) (chart₂ k F) p = 1) {f : F} (hf : Near (pord p) 0 f) :
    ∃ c : k, Near (pord p) 1 (f - algebraMap k F c) := by
  rcases p with v | v
  · exact exists_value_prime v hp hf
  · exact exists_value_prime v hp hf

/-- The zeros of a function with the poles of `x` have total degree 5. -/
theorem model_sum {t : F} (hm : IsBringModel k (algebraMap k[X] F X) t) {ζ : k}
    (hζ : IsPrimitiveRoot ζ 5) (h2 : (2 : k) ≠ 0) (h5 : (5 : k) ≠ 0) {f : F} (hf : f ≠ 0)
    (hinf : ∀ v : HeightOneSpectrum (chart₂ k F),
      pord (Sum.inr v : Place (chart₁ k F) (chart₂ k F)) f = pord (Sum.inr v)
          (algebraMap k[X] F X)) :
    ((-(pdiv (chart₁ k F) (chart₂ k F) f).1).sum fun v n => n * (primeDeg k v : ℤ)) = 5 := by
  obtain ⟨u, hu1, -, hu⟩ := model_infinity hm hζ h2 h5
  set D := pdiv (chart₁ k F) (chart₂ k F) f with hD
  have h2' : D.2 = Finsupp.single u 5 := by
    rw [← hu]
    ext v
    have e1 := dcoeff_pdiv (k := k) f (Sum.inr v)
    have e2 := dcoeff_pdiv (k := k) (algebraMap k[X] F X) (Sum.inr v)
    rw [hinf] at e1
    exact e1.trans e2.symm
  have e : (D.1.sum fun v n => n * (primeDeg k v : ℤ)) +
      D.2.sum (fun v n => n * (primeDeg k v : ℤ)) = 0 := deg_pdiv k F hf
  rw [h2', Finsupp.sum_single_index (by simp), hu1] at e
  rw [Finsupp.sum_neg_index (by simp)]
  simp only [neg_mul, Finsupp.sum_neg]
  push_cast at e
  linarith

/-- In a weighted sum equal to 5 of non-negative terms, `n + 1` different terms are bounded. -/
theorem card_bound {ι : Type*} (g : ι →₀ ℤ) (d : ι → ℕ) (hd : ∀ v, 1 ≤ d v)
    (hg : ∀ v, 0 ≤ g v) (hs : (g.sum fun v n => n * (d v : ℤ)) = 5) {n : ℕ} (w : Fin (n + 1) → ι)
    (hw : Function.Injective w) (hS : ∀ i, 1 ≤ g (w i)) :
    g (w 0) * (d (w 0) : ℤ) + n ≤ 5 := by
  have h1 : ∑ i, g (w i) * (d (w i) : ℤ) ≤ 5 := by
    refine (Finset.sum_map Finset.univ ⟨w, hw⟩ fun v => g v * (d v : ℤ)).symm.le.trans ?_
    rw [← hs]
    refine Finset.sum_le_sum_of_subset_of_nonneg (fun v hv => ?_) fun w _ _ =>
      mul_nonneg (hg w) (Int.natCast_nonneg _)
    obtain ⟨i, -, rfl⟩ := Finset.mem_map.1 hv
    have : 1 ≤ g (w i) := hS i
    exact Finsupp.mem_support_iff.2 (by change g (w i) ≠ 0; omega)
  rw [Fin.sum_univ_succ] at h1
  have h3 : (n : ℤ) ≤ ∑ i : Fin n, g (w i.succ) * (d (w i.succ) : ℤ) := by
    have : ∑ _i : Fin n, (1 : ℤ) ≤ ∑ i : Fin n, g (w i.succ) * (d (w i.succ) : ℤ) := by
      refine Finset.sum_le_sum fun i _ => ?_
      have h4 := hS i.succ
      have h5 : (1 : ℤ) ≤ d (w i.succ) := by exact_mod_cast hd _
      nlinarith
    simpa using this
  linarith

section overSec

variable {t : F} (hm : IsBringModel k (algebraMap k[X] F X) t) {ζ : k}
  (hζ : IsPrimitiveRoot ζ 5) (h2 : (2 : k) ≠ 0) (h5 : (5 : k) ≠ 0)
  {c b : k} (hc0 : c ≠ 0) (hc1 : c ≠ 1) (hc2 : c ≠ -1)
  (hb : b ^ 5 * (c ^ 2 * (c - 1)) = -(c + 1))

include hm hc0 hc1 hc2 hb hζ in
/-- Over `x = c` the function `t` takes one of the values `ζⁱ b`. -/
theorem exists_root_value (p : Place (chart₁ k F) (chart₂ k F))
    (hp : Near (pord p) 1 (algebraMap k[X] F X - algebraMap k F c)) :
    ∃ i : ℕ, Near (pord p) 1 (t - algebraMap k F (ζ ^ i * b)) := by
  set x := algebraMap k[X] F X
  have hν := isNormVal_pord p
  have hk := pord_const' (k := k) (F := F) p
  obtain ⟨hx0, hx⟩ := Near.ord_eq_zero hν hk hc0 hp
  obtain ⟨hy0, hy⟩ := Near.ord_eq_zero (f := x - 1) (c := c - 1) hν hk (sub_ne_zero.2 hc1) (by
    rw [map_sub, map_one]; convert hp using 1; ring)
  have hx' : Near (pord p) 0 x := .inr hx.ge
  have hbF := congrArg (algebraMap k F) hb
  simp only [map_mul, map_pow, map_sub, map_neg, map_add, map_one] at hbF
  have hC := Near.const hν hk
  have h1 : Near (pord p) 1 ((x ^ 2 * (x - 1)) * (t ^ 5 - algebraMap k F b ^ 5)) := by
    have e : (x ^ 2 * (x - 1)) * (t ^ 5 - algebraMap k F b ^ 5) =
        (-1 - algebraMap k F b ^ 5 * (x * x + x * algebraMap k F c + algebraMap k F c *
          algebraMap k F c - (x + algebraMap k F c))) * (x - algebraMap k F c) := by
      linear_combination hm.rel - hbF
    rw [e]
    refine Near.mul_left hν ?_ hp
    have hxx := Near.mul_left hν hx' hx'
    have hxc := Near.mul_left hν hx' (hC c)
    have hcc := Near.mul_left hν (hC c) (hC c)
    have h11 : Near (pord p) 0 (-1 : F) := by simpa using hC (-1)
    have hbb : Near (pord p) 0 (algebraMap k F b ^ 5) := by rw [← map_pow]; exact hC _
    exact Near.sub hν h11 (Near.mul_left hν hbb (Near.sub hν (Near.add hν (Near.add hν hxx hxc) hcc)
      (Near.add hν hx' (hC c))))
  have h3 := Near.of_mul hν (mul_ne_zero (pow_ne_zero _ hx0) hy0) (by
    rw [hν.mul _ _ (pow_ne_zero _ hx0) hy0, hν.pow hx0, hx, hy]; norm_num) h1
  have hs := cyclo_five hζ
  have hsF := congrArg (algebraMap k F) hs
  simp only [map_add, map_pow, map_one, map_zero] at hsF
  set s := algebraMap k F ζ
  set B := algebraMap k F b
  have hfac : t ^ 5 - B ^ 5 = (t - B) * ((t - s * B) * ((t - s ^ 2 * B) *
      ((t - s ^ 3 * B) * (t - s ^ 4 * B)))) := by
    linear_combination (B * (B - t) * (B ^ 3 * s ^ 6 - B ^ 3 * s ^ 5 + B ^ 3 * s - B ^ 3
      - B ^ 2 * t * s ^ 5 + B ^ 2 * t * s - B ^ 2 * t + B * t ^ 2 * s ^ 3 + B * t ^ 2 * s
      - B * t ^ 2 - t ^ 3)) * hsF
  by_contra hno
  push_neg at hno
  have hval : ∀ i : ℕ, t - s ^ i * B ≠ 0 ∧ pord p (t - s ^ i * B) < 1 := fun i => by
    have := hno i
    rw [map_mul, map_pow] at this
    exact ⟨fun h => this (.inl h), not_le.1 fun h => this (.inr h)⟩
  have h30 := hval 0
  have h31 := hval 1
  have h32 := hval 2
  have h33 := hval 3
  have h34 := hval 4
  rw [pow_zero, one_mul] at h30
  rw [pow_one] at h31
  have hne := mul_ne_zero h30.1 (mul_ne_zero h31.1 (mul_ne_zero h32.1 (mul_ne_zero h33.1 h34.1)))
  rw [hfac] at h3
  have h6 := h3.resolve_left hne
  rw [hν.mul _ _ h30.1 (mul_ne_zero h31.1 (mul_ne_zero h32.1 (mul_ne_zero h33.1 h34.1))),
    hν.mul _ _ h31.1 (mul_ne_zero h32.1 (mul_ne_zero h33.1 h34.1)),
    hν.mul _ _ h32.1 (mul_ne_zero h33.1 h34.1), hν.mul _ _ h33.1 h34.1] at h6
  omega

include hm hζ in
/-- The automorphism `t ↦ ζ t` moves the value of `t`. -/
theorem shift_value {p : Place (chart₁ k F) (chart₂ k F)} {i : ℕ}
    (hp : Near (pord p) 1 (algebraMap k[X] F X - algebraMap k F c))
    (ht : Near (pord p) 1 (t - algebraMap k F (ζ ^ i * b))) :
    ∃ q : Place (chart₁ k F) (chart₂ k F),
      Near (pord q) 1 (algebraMap k[X] F X - algebraMap k F c) ∧
        Near (pord q) 1 (t - algebraMap k F (ζ ^ (i + 4) * b)) := by
  have hz : ζ ^ 5 = 1 := hζ.pow_eq_one
  have hz0 : ζ ≠ 0 := hζ.ne_zero (by norm_num)
  have hzF : algebraMap k F ζ ≠ 0 := (_root_.map_ne_zero _).2 hz0
  have hm' : IsBringModel k (algebraMap k[X] F X) (algebraMap k F ζ * t) := by
    refine ⟨hm.trans, ?_, ?_⟩
    · rw [mul_pow, ← map_pow, hz, map_one, one_mul]; exact hm.rel
    · rw [eq_top_iff, ← hm.gen, IntermediateField.adjoin_le_iff]
      rintro y (rfl | rfl)
      · exact IntermediateField.subset_adjoin _ _ (Set.mem_insert _ _)
      · have h1 : algebraMap k F ζ * y ∈ IntermediateField.adjoin k
            {algebraMap k[X] F X, algebraMap k F ζ * y} :=
          IntermediateField.subset_adjoin _ _ (Set.mem_insert_of_mem _ rfl)
        have h3 := mul_mem (IntermediateField.algebraMap_mem _ ζ⁻¹) h1
        rwa [← mul_assoc, ← map_mul, inv_mul_cancel₀ hz0, map_one, one_mul] at h3
  obtain ⟨ψ, hx, hψ⟩ := hm.exists_equiv hm'
  obtain ⟨q, hq⟩ := exists_image_place ψ p
  have key : ∀ f, Near (pord p) 1 f → Near (pord q) 1 (ψ f) := fun f hf => by
    by_cases h0 : f = 0
    · exact .inl (by rw [h0, map_zero])
    · exact .inr (by rw [hq f h0]; exact hf.resolve_left h0)
  refine ⟨q, ?_, ?_⟩
  · have := key _ hp
    rwa [map_sub, hx, ψ.commutes] at this
  · have h1 := key _ ht
    rw [map_sub, hψ, ψ.commutes] at h1
    have h3 := Near.mul_left (isNormVal_pord q)
      (Near.const (isNormVal_pord q) (pord_const' q) (ζ ^ 4)) h1
    have e : algebraMap k F (ζ ^ 4) * (algebraMap k F ζ * t - algebraMap k F (ζ ^ i * b)) =
        t - algebraMap k F (ζ ^ (i + 4) * b) := by
      have h4 : algebraMap k F (ζ ^ 4) * algebraMap k F ζ = 1 := by
        rw [← map_mul, ← pow_succ, hz, map_one]
      rw [mul_sub, ← mul_assoc, h4, one_mul, ← map_mul, pow_add]
      congr 2; ring
    rwa [e] at h3

include hm hζ h2 h5 hc0 hc1 hc2 hb in
/-- **The place over a point of the model.** -/
theorem place_of_point : ∃ v : HeightOneSpectrum (chart₁ k F), primeDeg k v = 1 ∧
    pord (Sum.inl v : Place (chart₁ k F) (chart₂ k F)) (algebraMap k[X] F X - algebraMap k F c)
        = 1 ∧
    Near (pord (Sum.inl v : Place (chart₁ k F) (chart₂ k F))) 1 (t - algebraMap k F b) ∧
    ∀ p : Place (chart₁ k F) (chart₂ k F),
      Near (pord p) 1 (algebraMap k[X] F X - algebraMap k F c) →
        Near (pord p) 1 (t - algebraMap k F b) → p = Sum.inl v := by
  have hz : ζ ^ 5 = 1 := hζ.pow_eq_one
  have hy0 : algebraMap k[X] F X - algebraMap k F c ≠ 0 := fun h =>
    hm.trans (sub_eq_zero.1 h ▸ isAlgebraic_algebraMap c)
  have hx0 := (hm.ne_zero h2).1
  have hb0 : b ≠ 0 := by
    rintro rfl
    refine hc2 ?_
    linear_combination hb
  have hinf : ∀ v : HeightOneSpectrum (chart₂ k F),
      pord (Sum.inr v : Place (chart₁ k F) (chart₂ k F)) (algebraMap k[X] F X - algebraMap k F c) =
        pord (Sum.inr v) (algebraMap k[X] F X) := fun v => by
    have hν := isNormVal_pord (Sum.inr v : Place (chart₁ k F) (chart₂ k F))
    have h1 : algebraMap k F (-c) ≠ 0 := (_root_.map_ne_zero _).2 (neg_ne_zero.2 hc0)
    have h3 := (hν.add_eq hx0 h1 (by
      rw [pord_const' _ _ (neg_ne_zero.2 hc0)]; exact pord_x_neg v)).2
    rwa [map_neg, ← sub_eq_add_neg] at h3
  have hsum := model_sum hm hζ h2 h5 hy0 hinf
  set g := -(pdiv (chart₁ k F) (chart₂ k F) (algebraMap k[X] F X - algebraMap k F c)).1 with hg
  have hgv : ∀ v, g v = pord (Sum.inl v : Place (chart₁ k F) (chart₂ k F))
      (algebraMap k[X] F X - algebraMap k F c) := fun v => by
    have := dcoeff_pdiv (k := k) (algebraMap k[X] F X - algebraMap k F c) (Sum.inl v)
    rw [hg, Finsupp.neg_apply]
    change (pdiv (chart₁ k F) (chart₂ k F) _).1 v = _ at this
    rw [this, neg_neg]
  have hg0 : ∀ v, 0 ≤ g v := fun v => by
    rw [hgv]
    have := ord_algebraMap_nonneg (K := F) v (algebraMap k[X] (chart₁ k F) (X - C c))
    rw [← IsScalarTower.algebraMap_apply, map_sub, ← const_eq] at this
    exact this
  -- a place over `c` is on the first chart
  have hinl : ∀ p : Place (chart₁ k F) (chart₂ k F),
      Near (pord p) 1 (algebraMap k[X] F X - algebraMap k F c) → ∃ v, p = Sum.inl v ∧ 1 ≤ g v := by
    intro p hp
    have h1 := hp.resolve_left hy0
    rcases p with v | v
    · exact ⟨v, rfl, by rwa [hgv]⟩
    · rw [hinf] at h1
      have := pord_x_neg v
      omega
  -- there is one
  obtain ⟨v₀, hv₀⟩ : ∃ v, g v ≠ 0 := by
    by_contra hno
    push_neg at hno
    rw [Finsupp.ext (g := 0) hno, Finsupp.sum_zero_index] at hsum
    omega
  have hn₀ : Near (pord (Sum.inl v₀ : Place (chart₁ k F) (chart₂ k F))) 1
      (algebraMap k[X] F X - algebraMap k F c) := .inr (by
    rw [← hgv]; have := hg0 v₀; omega)
  obtain ⟨i, hi⟩ := exists_root_value hm hζ hc0 hc1 hc2 hb _ hn₀
  -- so there is one for every value of `t`
  have hall : ∀ j : ℕ, ∃ v : HeightOneSpectrum (chart₁ k F), 1 ≤ g v ∧
      Near (pord (Sum.inl v : Place (chart₁ k F) (chart₂ k F))) 1
        (t - algebraMap k F (ζ ^ j * b)) := by
    have hstep : ∀ m : ℕ, ∃ p : Place (chart₁ k F) (chart₂ k F),
        Near (pord p) 1 (algebraMap k[X] F X - algebraMap k F c) ∧
          Near (pord p) 1 (t - algebraMap k F (ζ ^ (i + 4 * m) * b)) := by
      intro m
      induction m with
      | zero => exact ⟨_, hn₀, hi⟩
      | succ m ih =>
        obtain ⟨p, h1, h3⟩ := ih
        exact shift_value hm hζ h1 h3
    intro j
    obtain ⟨p, h1, h3⟩ := hstep (4 * j + i)
    obtain ⟨v, rfl, hv⟩ := hinl p h1
    refine ⟨v, hv, ?_⟩
    have e : ζ ^ (i + 4 * (4 * j + i)) = ζ ^ j := by
      rw [show i + 4 * (4 * j + i) = 5 * (i + 3 * j) + j by ring, pow_add, pow_mul, hz, one_pow,
        one_mul]
    rwa [e] at h3
  obtain ⟨w, hw⟩ := fin_choice fun j : Fin 5 => hall j
  -- places with different values are different
  have hdiff : ∀ {i j : ℕ}, i < 5 → j < 5 → i ≠ j → ∀ {v w : HeightOneSpectrum (chart₁ k F)},
      Near (pord (Sum.inl v : Place (chart₁ k F) (chart₂ k F))) 1
        (t - algebraMap k F (ζ ^ i * b)) →
      Near (pord (Sum.inl w : Place (chart₁ k F) (chart₂ k F))) 1
        (t - algebraMap k F (ζ ^ j * b)) → v ≠ w := by
    rintro i j hi hj hij v w h1 h3 rfl
    have := Near.value_unique (isNormVal_pord _) (pord_const' _) h1 h3
    exact hij (hζ.pow_inj hi hj (mul_right_cancel₀ hb0 this))
  have hinj : Function.Injective w := fun i j e => by
    by_contra hij
    exact hdiff i.2 j.2 (fun h => hij (Fin.ext h)) (hw i).2 (hw j).2 e
  have hd : ∀ v : HeightOneSpectrum (chart₁ k F), 1 ≤ primeDeg k v := fun v => one_le_primeDeg k v
  have hb1 := card_bound g (primeDeg k) hd hg0 hsum w hinj fun i => (hw i).1
  have hv1 := (hw 0).1
  have hvn := (hw 0).2
  rw [Fin.val_zero, pow_zero, one_mul] at hvn
  have hd1 : (1 : ℤ) ≤ primeDeg k (w 0) := by exact_mod_cast hd (w 0)
  have hdeg : (primeDeg k (w 0) : ℤ) = 1 := by push_cast at hb1; nlinarith
  have hord : g (w 0) = 1 := by rw [hdeg, mul_one] at hb1; push_cast at hb1; omega
  refine ⟨w 0, by exact_mod_cast hdeg, by rw [← hgv, hord], hvn, fun p hp hpt => ?_⟩
  obtain ⟨u, rfl, hu⟩ := hinl p hp
  by_contra hne
  have hnot : u ∉ Set.range w := by
    rintro ⟨i, rfl⟩
    by_cases hi : i = 0
    · exact hne (by rw [hi])
    · exact hdiff i.2 (by norm_num : 0 < 5) (fun h => hi (Fin.ext h)) (hw i).2
        (by rwa [pow_zero, one_mul]) rfl
  have hb3 := card_bound g (primeDeg k) hd hg0 hsum (Fin.cons u w)
    (Fin.cons_injective_iff.2 ⟨hnot, hinj⟩) (Fin.cases hu fun i => (hw i).1)
  rw [Fin.cons_zero] at hb3
  have hd2 : (1 : ℤ) ≤ primeDeg k u := by exact_mod_cast hd u
  push_cast at hb3
  nlinarith

end overSec

end RiemannRoch
