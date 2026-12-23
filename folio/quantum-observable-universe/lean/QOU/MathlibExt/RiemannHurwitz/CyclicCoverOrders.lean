import QOU.MathlibExt.RiemannHurwitz.KleinCurve

/-!
# Orders at the branch points of a cyclic cover, and their symmetry

Let `yᵖ = P(x)` be the normal form of the cyclic cover given by an automorphism `σ` of prime order
`p` with quotient of genus 0 (`IsCyclicModel`), with its pole of `x` at the fixed point `ν₀`.

* `dvd_ord_of_fix`: a function fixed by `σ` has order divisible by `p` at each fixed point.
* `IsCyclicModel.ord_sub_self`, `ord_sub_base`, `ord_sub_other`: the divisor of `x - c`, for a root
  `c` of `P`, is `p μ - p ν₀`.
* `IsCyclicModel.ord_y`, `ord_y_base`: the orders of `y` at the fixed points.
* `IsCyclicModel.ord_symm`: an automorphism `τ` with `σ τ = τ σᶜ` multiplies the orders of `y` at
  the fixed points by `c⁻¹` modulo `p`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain MulAction IntermediateField

namespace RiemannRoch

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E]

/-- The order of a polynomial in a function, at a pole of the function. -/
theorem ord_aeval_pole {ν : E → ℤ} (h : IsNormVal ν) (hk : ∀ a : k, a ≠ 0 → ν (algebraMap k E a) = 0)
    {x : E} (hx0 : x ≠ 0) (hx : ν x < 0) {q : k[X]} (hq : q ≠ 0) : ν (aeval x q) = q.natDegree * ν x := by
  letI : Invertible x := invertibleOfNonzero hx0
  have h1 : aeval x⁻¹ q.reverse * x ^ q.natDegree = aeval x q := by
    have := eval₂_reverse_mul_pow (algebraMap k E) x q
    rwa [invOf_eq_inv] at this
  have hc : Near ν 1 (x⁻¹ - algebraMap k E 0) := by
    rw [map_zero, sub_zero]
    exact .inr (by rw [h.inv hx0]; omega)
  have h2 : q.reverse.eval 0 ≠ 0 := by
    rw [← coeff_zero_eq_eval_zero, coeff_zero_reverse]
    exact leadingCoeff_ne_zero.2 hq
  obtain ⟨h3, h4⟩ := Near.ord_eq_zero h hk h2 (near_aeval_sub h hk hc q.reverse)
  rw [← h1, h.mul _ _ h3 (pow_ne_zero _ hx0), h4, h.pow hx0, zero_add]

variable [IsAlgClosed k] [CharZero k] [Algebra k[X] E]
  [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
  [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]

/-- A function without poles is constant. -/
theorem exists_eq_const {f : E} (hf : ∀ ν : curvePoints k E, 0 ≤ ν.1 f) :
    ∃ c : k, f = algebraMap k E c := by
  have h1 : ¬ Transcendental k f := fun h => by
    obtain ⟨ν, hν⟩ := exists_pole h
    exact absurd (hf ν) (not_le.2 hν)
  rw [Transcendental, not_not] at h1
  obtain ⟨c, hc⟩ := minpoly.mem_range_of_degree_eq_one k f
    (IsAlgClosed.degree_eq_one_of_irreducible k (minpoly.irreducible h1.isIntegral))
  exact ⟨c, hc.symm⟩

variable {σ : E ≃ₐ[k] E} {p : ℕ} [hp : Fact p.Prime] (hσ : orderOf σ = p) {g : ℕ}
  (hq : IsQuotientGenus k (Subgroup.zpowers σ) g 0)

include hσ in
theorem card_stabilizer_of_fix {μ : curvePoints k E} (h : σ • μ = μ) :
    Nat.card (stabilizer (Subgroup.zpowers σ) μ) = p := by
  have htop : stabilizer (Subgroup.zpowers σ) μ = ⊤ := by
    rw [eq_top_iff]
    rintro ⟨_, i, rfl⟩ _
    exact (stabilizer (E ≃ₐ[k] E) μ).zpow_mem h i
  rw [htop, Subgroup.card_top, Nat.card_zpowers, hσ]

include hσ hq in
/-- A function fixed by `σ` has order divisible by `p` at a fixed point. -/
theorem dvd_ord_of_fix {μ : curvePoints k E} (h : σ • μ = μ) {f : E} (hf : σ f = f) (hf0 : f ≠ 0) :
    (p : ℤ) ∣ μ.1 f := by
  obtain ⟨z, hz, -, h1, -, h2⟩ := hq.line rfl μ
  rw [card_stabilizer_of_fix hσ h] at h1
  obtain ⟨r, s, rfl⟩ := (mem_adjoin_simple_iff k _).1 (h2 f (mem_zpowers_fix hf))
  have hr' : aeval z r ≠ 0 := fun h => hf0 (by rw [h, zero_div])
  have hs' : aeval z s ≠ 0 := fun h => hf0 (by rw [h, div_zero])
  have hr : r ≠ 0 := fun h => hr' (by rw [h, map_zero])
  have hs : s ≠ 0 := fun h => hs' (by rw [h, map_zero])
  have hzn : z ≠ 0 := fun h => hz (h ▸ isAlgebraic_zero)
  have hz0 : μ.1 z < 0 := by rw [h1]; have := hp.out.pos; omega
  rw [div_eq_mul_inv, μ.2.1.mul _ _ hr' (inv_ne_zero hs'), μ.2.1.inv hs',
    ord_aeval_pole μ.2.1 μ.2.2.2 hzn hz0 hr, ord_aeval_pole μ.2.1 μ.2.2.2 hzn hz0 hs, h1]
  exact ⟨s.natDegree - r.natDegree, by ring⟩

variable {ζ : k} {ν₀ : curvePoints k E} (hν : σ • ν₀ = ν₀) {x y : E} {P : k[X]}
  (m : IsCyclicModel σ p ζ ν₀ x y P)
include m

theorem IsCyclicModel.x_ne_zero : x ≠ 0 := fun h => m.trans (h ▸ isAlgebraic_zero)

theorem IsCyclicModel.fix_sub (c : k) : σ (x - algebraMap k E c) = x - algebraMap k E c := by
  rw [map_sub, σ.commutes, m.fix_x]

/-- The order of `x - c` at the pole of `x`. -/
theorem IsCyclicModel.ord_sub_base (c : k) : ν₀.1 (x - algebraMap k E c) = -p := by
  have h1 := ord_aeval_pole (k := k) ν₀.2.1 ν₀.2.2.2 (x := x) m.x_ne_zero
    (by rw [m.pole]; have := hp.out.pos; omega) (X_sub_C_ne_zero c)
  rw [natDegree_X_sub_C, m.pole, map_sub, aeval_X, aeval_C] at h1
  rw [h1]; push_cast; ring

theorem IsCyclicModel.ne_base {μ : curvePoints k E} {c : k}
    (h : Near μ.1 1 (x - algebraMap k E c)) : μ ≠ ν₀ := by
  rintro rfl
  have h1 := h.resolve_left (m.sub_ne_zero c)
  have h2 := m.ord_sub_base c
  have := hp.out.pos
  omega

include hσ hq in
/-- The order of `x - c` at a fixed point where `x = c`. -/
theorem IsCyclicModel.ord_sub_self {μ : curvePoints k E} {c : k} (h : σ • μ = μ)
    (h1 : Near μ.1 1 (x - algebraMap k E c)) : μ.1 (x - algebraMap k E c) = p := by
  have h2 := dvd_ord_of_fix hσ hq h (m.fix_sub c) (m.sub_ne_zero c)
  have h3 := (m.orbit_of_value hσ hq h1 h1).2
  rw [card_stabilizer_of_fix hσ h] at h3
  have h4 := h1.resolve_left (m.sub_ne_zero c)
  exact Int.dvd_antisymm (by omega) (by omega) h3 h2

include hσ hq in
/-- The order of `x - c` at the other points. -/
theorem IsCyclicModel.ord_sub_other {μ μ' : curvePoints k E} {c : k} (h : σ • μ = μ)
    (h1 : Near μ.1 1 (x - algebraMap k E c)) (h2 : μ' ≠ μ) (h3 : μ' ≠ ν₀) :
    μ'.1 (x - algebraMap k E c) = 0 := by
  have h4 : Near μ'.1 0 (x - algebraMap k E c) :=
    Near.sub μ'.2.1 (.inr (m.nonneg μ' h3)) (Near.const μ'.2.1 μ'.2.2.2 c)
  have h5 := h4.resolve_left (m.sub_ne_zero c)
  by_contra h6
  exact h2 (m.eq_of_value hσ hq h h1 (.inr (by omega)))

include hσ hq in
/-- The order of `y` at a fixed point where `x = c`. -/
theorem IsCyclicModel.ord_y {μ : curvePoints k E} {c : k} (h : σ • μ = μ)
    (h1 : Near μ.1 1 (x - algebraMap k E c)) : μ.1 y = P.rootMultiplicity c := by
  have h2 : (p : ℤ) * μ.1 y = P.rootMultiplicity c * μ.1 (x - algebraMap k E c) := by
    rw [← ord_aeval μ.2.1 μ.2.2.2 m.trans h1 m.monic.ne_zero, ← m.rel, μ.2.1.pow m.ne_zero]
  rw [m.ord_sub_self hσ hq h h1, mul_comm (p : ℤ)] at h2
  exact mul_right_cancel₀ (by exact_mod_cast hp.out.ne_zero) h2

/-- The order of `y` at the pole of `x`. -/
theorem IsCyclicModel.ord_y_base : ν₀.1 y = -P.natDegree := by
  have h2 : (p : ℤ) * ν₀.1 y = P.natDegree * ν₀.1 x := by
    rw [← ord_aeval_pole ν₀.2.1 ν₀.2.2.2 m.x_ne_zero (by rw [m.pole]; have := hp.out.pos; omega)
      m.monic.ne_zero, ← m.rel, ν₀.2.1.pow m.ne_zero]
  rw [m.pole] at h2
  refine mul_left_cancel₀ (a := (p : ℤ)) (by exact_mod_cast hp.out.ne_zero) ?_
  rw [h2]; ring

omit m in
theorem smul_apply_apply (τ : E ≃ₐ[k] E) (μ : curvePoints k E) (f : E) : (τ • μ).1 (τ f) = μ.1 f := by
  change μ.1 (τ.symm (τ f)) = _
  rw [τ.symm_apply_apply]

include hσ hq in
/-- **Symmetry of the exponents.** If `σ τ = τ σᶜ` and `σ` fixes `μ` and `τ μ`, then
`ord_μ(y) ≡ c ord_{τ μ}(y)` modulo `p`. -/
theorem IsCyclicModel.ord_symm {τ : E ≃ₐ[k] E} {c : ℕ} (hτ : σ * τ = τ * σ ^ c)
    {μ : curvePoints k E} (h : σ • τ • μ = τ • μ) : (p : ℤ) ∣ μ.1 y - c * (τ • μ).1 y := by
  have h1 : ∀ i : ℕ, (σ ^ i) y = algebraMap k E (ζ ^ i) * y := fun i => by
    induction i with
    | zero => simp
    | succ i ih =>
      rw [pow_succ', AlgEquiv.mul_apply, ih, map_mul, σ.commutes, m.eig, ← mul_assoc, ← map_mul,
        ← pow_succ]
  have h2 : σ (τ y) = algebraMap k E (ζ ^ c) * τ y := by
    have := DFunLike.congr_fun hτ y
    rw [AlgEquiv.mul_apply, AlgEquiv.mul_apply, h1, map_mul, τ.commutes] at this
    exact this
  have hy := m.ne_zero
  have hτy : τ y ≠ 0 := (_root_.map_ne_zero τ).2 hy
  have hζ : algebraMap k E (ζ ^ c) ≠ 0 := fun h0 => by
    rw [h0, zero_mul] at h2
    exact hτy ((_root_.map_eq_zero σ).1 h2)
  have h3 : σ (τ y / y ^ c) = τ y / y ^ c := by
    rw [map_div₀, h2, map_pow σ, m.eig, mul_pow, ← map_pow, mul_div_mul_left _ _ hζ]
  have h4 := dvd_ord_of_fix hσ hq h h3 (div_ne_zero hτy (pow_ne_zero _ hy))
  rwa [div_eq_mul_inv, (τ • μ).2.1.mul _ _ hτy (inv_ne_zero (pow_ne_zero _ hy)),
    (τ • μ).2.1.inv (pow_ne_zero _ hy), (τ • μ).2.1.pow hy, smul_apply_apply, ← sub_eq_add_neg] at h4

end RiemannRoch
