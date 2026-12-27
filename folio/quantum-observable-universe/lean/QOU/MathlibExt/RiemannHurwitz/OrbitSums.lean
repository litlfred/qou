import QOU.MathlibExt.RiemannHurwitz.PointDivisors

/-!
# Sums of a divisor over a group with a quotient of genus 0

Let a finite group `H` act on a curve so that the quotient is a line.

* `orbit_sub_orbit`: the orbits of two points, counted with the orders of the stabilisers, are equivalent.
* `sum_move_mem`: for a divisor `D` of degree 0, the sum of the `h D`, `h ∈ H`, is the divisor of an invariant function.

So the sum over `H` is zero on the classes of degree 0. The function comes from a coordinate `x` of the line: the divisor of
`x - c` is the orbit over `c` minus the orbit over `∞`. The multiplicities are the orders of the stabilisers, because a
coordinate with its pole on the first orbit is a function of `x - c`, and the reverse.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain MulAction

namespace RiemannRoch

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E]

theorem ord_div (ν : curvePoints k E) {f f' : E} (hf : f ≠ 0) (hf' : f' ≠ 0) : ν.1 (f / f') = ν.1 f - ν.1 f' := by
  rw [div_eq_mul_inv, ν.2.1.mul _ _ hf (inv_ne_zero hf'), ν.2.1.inv hf', sub_eq_add_neg]

/-- A rational function of `x` has the same order in `x - c` at every point where `x` has the value `c`. -/
theorem exists_ord_of_mem_adjoin {x f : E} (hx : Transcendental k x) (hf : f ∈ IntermediateField.adjoin k {x}) (hf0 : f ≠ 0)
    (c : k) : ∃ n : ℤ, ∀ ν : curvePoints k E, Near ν.1 1 (x - algebraMap k E c) → ν.1 f = n * ν.1 (x - algebraMap k E c) := by
  obtain ⟨r, s, rfl⟩ := (IntermediateField.mem_adjoin_simple_iff k _).1 hf
  have hr' : aeval x r ≠ 0 := fun h => hf0 (by rw [h, zero_div])
  have hs' : aeval x s ≠ 0 := fun h => hf0 (by rw [h, div_zero])
  have hr : r ≠ 0 := fun h => hr' (by rw [h, map_zero])
  have hs : s ≠ 0 := fun h => hs' (by rw [h, map_zero])
  refine ⟨r.rootMultiplicity c - s.rootMultiplicity c, fun ν h => ?_⟩
  rw [ord_div ν hr' hs', ord_aeval ν.2.1 ν.2.2.2 hx h hr, ord_aeval ν.2.1 ν.2.2.2 hx h hs]
  ring

variable {H : Subgroup (E ≃ₐ[k] E)} [Fintype H]

/-- The sum of the `h μ`, at a point `ν`: the number of `h` with `h μ = ν`. -/
theorem sum_single_apply (μ ν : curvePoints k E) :
    (∑ h : H, Finsupp.single (h • μ) (1 : ℤ)) ν = ({h : H | h • μ = ν}.ncard : ℤ) := by
  have hs := Set.toFinite {h : H | h • μ = ν}
  rw [Finsupp.finset_sum_apply, Set.ncard_eq_toFinset_card _ hs, Finset.card_eq_sum_ones, Nat.cast_sum]
  symm
  refine (Finset.sum_congr rfl fun h hh => ?_).trans (Finset.sum_subset (Finset.subset_univ _) fun h _ hh => ?_)
  · rw [(hs.mem_toFinset.1 hh : h • μ = ν), Finsupp.single_eq_same, Nat.cast_one]
  · exact Finsupp.single_eq_of_ne fun e => hh (hs.mem_toFinset.2 e.symm)

theorem sum_single_of_not_mem {μ ν : curvePoints k E} (h : ν ∉ orbit H μ) :
    (∑ h : H, Finsupp.single (h • μ) (1 : ℤ)) ν = 0 := by
  rw [sum_single_apply, Nat.cast_eq_zero, Set.ncard_eq_zero]
  exact Set.eq_empty_of_forall_notMem fun g hg => h ⟨g, hg⟩

theorem sum_single_of_mem {μ ν : curvePoints k E} (h : ν ∈ orbit H μ) :
    (∑ h : H, Finsupp.single (h • μ) (1 : ℤ)) ν = Nat.card (stabilizer H ν) := by
  obtain ⟨g, rfl⟩ := h
  rw [sum_single_apply, Nat.cast_inj, ← Nat.card_coe_set_eq]
  refine Nat.card_congr ((Equiv.mulRight g⁻¹).subtypeEquiv fun h => ?_)
  change h • μ = g • μ ↔ (h * g⁻¹) • g • μ = g • μ
  rw [smul_smul, inv_mul_cancel_right]

omit [Fintype H] in
/-- An invariant function has the same order at the points of an orbit. -/
theorem ord_eq_of_mem_orbit {f : E} (hf : ∀ σ ∈ H, σ f = f) {μ ν : curvePoints k E} (h : ν ∈ orbit H μ) :
    ν.1 f = μ.1 f := by
  obtain ⟨⟨σ, hσ⟩, rfl⟩ := h
  change μ.1 (σ.symm f) = μ.1 f
  rw [σ.symm_apply_eq.2 (hf σ hσ).symm]

omit [Fintype H] in
variable (H) in
/-- The divisors of the functions that `H` leaves invariant. -/
def invariantPrincipal : AddSubgroup (curvePoints k E →₀ ℤ) where
  carrier := {D | ∃ f : E, f ≠ 0 ∧ (∀ σ ∈ H, σ f = f) ∧ ∀ ν : curvePoints k E, ν.1 f = D ν}
  zero_mem' := ⟨1, one_ne_zero, fun σ _ => map_one σ, fun ν => ν.2.1.one⟩
  add_mem' := by
    rintro D D' ⟨f, hf, hi, h⟩ ⟨f', hf', hi', h'⟩
    exact ⟨f * f', mul_ne_zero hf hf', fun σ hσ => by rw [map_mul, hi σ hσ, hi' σ hσ], fun ν => by
      rw [ν.2.1.mul _ _ hf hf', h, h', Finsupp.add_apply]⟩
  neg_mem' := by
    rintro D ⟨f, hf, hi, h⟩
    exact ⟨f⁻¹, inv_ne_zero hf, fun σ hσ => by rw [map_inv₀, hi σ hσ], fun ν => by
      rw [ν.2.1.inv hf, h, Finsupp.neg_apply]⟩

omit [Fintype H] in
theorem invariantPrincipal_le : invariantPrincipal H ≤ principal k E := fun _ ⟨f, hf, _, h⟩ => ⟨f, hf, h⟩

section field

variable [IsAlgClosed k] [CharZero k] [Algebra k[X] E]
  [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
  [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E] {g : ℕ}

/-- **Two orbits are equivalent**, by an invariant function, when the quotient is a line. -/
theorem orbit_sub_orbit (hq : IsQuotientGenus k H g 0) (μ ν₀ : curvePoints k E) :
    ∑ h : H, Finsupp.single (h • μ) (1 : ℤ) - ∑ h : H, Finsupp.single (h • ν₀) (1 : ℤ) ∈ invariantPrincipal H := by
  by_cases hμ : μ ∈ orbit H ν₀
  · have : ∑ h : H, Finsupp.single (h • μ) (1 : ℤ) = ∑ h : H, Finsupp.single (h • ν₀) (1 : ℤ) := by
      obtain ⟨g, rfl⟩ := hμ
      exact Fintype.sum_equiv (Equiv.mulRight g) _ _ fun h => by
        change Finsupp.single (h • g • ν₀) (1 : ℤ) = Finsupp.single ((h * g) • ν₀) 1
        rw [smul_smul]
    rw [this, sub_self]
    exact zero_mem _
  obtain ⟨x, hx, hxH, hx0, hx1, hxg⟩ := hq.line rfl ν₀
  obtain ⟨y, hy, hyH, hy0, hy1, hyg⟩ := hq.line rfl μ
  obtain ⟨c, hc⟩ := exists_value_of_nonneg (k := k) μ x (.inr (hx1 μ hμ))
  set f := x - algebraMap k E c with hfdef
  have hf0 : f ≠ 0 := fun h => hx (sub_eq_zero.1 h ▸ isAlgebraic_algebraMap c)
  have hfH : ∀ σ ∈ H, σ f = f := fun σ hσ => by rw [hfdef, map_sub, σ.commutes, hxH σ hσ]
  have hpos : ∀ ν : curvePoints k E, 0 < (Nat.card (stabilizer H ν) : ℤ) := fun ν => by exact_mod_cast Nat.card_pos
  -- the pole of `f`
  have h0 : ν₀.1 f = -Nat.card (stabilizer H ν₀) := by
    have h1 := ord_aeval_pole (k := k) ν₀.2.1 ν₀.2.2.2 (x := x) (fun h => hx (h ▸ isAlgebraic_zero))
      (by rw [hx0]; have := hpos ν₀; omega) (X_sub_C_ne_zero c)
    rw [natDegree_X_sub_C, map_sub, aeval_X, aeval_C, hx0] at h1
    rw [hfdef, h1]; push_cast; ring
  -- the zero of `f`
  obtain ⟨n, hn⟩ := exists_ord_of_mem_adjoin hx (hxg y hyH) (fun h => hy (h ▸ isAlgebraic_zero)) c
  rw [← hfdef] at hn
  have hcf : ∀ {ν : curvePoints k E}, Near ν.1 1 f → 0 < ν.1 f := fun h => h.resolve_left hf0
  have hm := hn μ hc
  rw [hy0] at hm
  have hμf := hcf hc
  have hn0 : n < 0 := by
    by_contra h
    push_neg at h
    have := mul_nonneg h hμf.le
    have := hpos μ
    omega
  have h1 : μ.1 f = Nat.card (stabilizer H μ) := by
    obtain ⟨r, s, hrs⟩ := (IntermediateField.mem_adjoin_simple_iff k _).1 (hyg f hfH)
    have hr' : aeval y r ≠ 0 := fun h => hf0 (by rw [hrs, h, zero_div])
    have hs' : aeval y s ≠ 0 := fun h => hf0 (by rw [hrs, h, div_zero])
    have hy2 : y ≠ 0 := fun h => hy (h ▸ isAlgebraic_zero)
    have hy3 : μ.1 y < 0 := by rw [hy0]; have := hpos μ; omega
    have h2 : μ.1 f = -((r.natDegree : ℤ) - s.natDegree) * Nat.card (stabilizer H μ) := by
      rw [hrs, ord_div μ hr' hs', ord_aeval_pole μ.2.1 μ.2.2.2 hy2 hy3 fun h => hr' (by rw [h, map_zero]),
        ord_aeval_pole μ.2.1 μ.2.2.2 hy2 hy3 fun h => hs' (by rw [h, map_zero]), hy0]
      ring
    exact Int.dvd_antisymm hμf.le (hpos μ).le ⟨-n, by linarith⟩ ⟨_, h2.trans (mul_comm _ _)⟩
  refine ⟨f, hf0, hfH, fun ν => ?_⟩
  rw [Finsupp.sub_apply]
  by_cases h2 : ν ∈ orbit H ν₀
  · have h3 : ν ∉ orbit H μ := fun h => hμ (by
      rw [← orbit_eq_iff] at h h2 ⊢
      rw [← h, h2])
    rw [sum_single_of_not_mem h3, sum_single_of_mem h2, ord_eq_of_mem_orbit hfH h2, h0]
    obtain ⟨g, rfl⟩ := h2
    rw [Nat.card_congr (stabilizerEquivStabilizerOfOrbitRel (G := H) ⟨g, rfl⟩).toEquiv]
    ring
  rw [sum_single_of_not_mem h2, sub_zero]
  by_cases h3 : ν ∈ orbit H μ
  · rw [sum_single_of_mem h3, ord_eq_of_mem_orbit hfH h3, h1]
    obtain ⟨g, rfl⟩ := h3
    rw [Nat.card_congr (stabilizerEquivStabilizerOfOrbitRel (G := H) ⟨g, rfl⟩).toEquiv]
  rw [sum_single_of_not_mem h3]
  have h4 : 0 ≤ ν.1 f := (Near.sub ν.2.1 (.inr (hx1 ν h2)) (Near.const ν.2.1 ν.2.2.2 c)).resolve_left hf0
  by_contra h5
  have h6 : 0 < ν.1 f := by omega
  have h7 := hn ν (.inr h6)
  have h8 := hy1 ν h3
  have := mul_neg_of_neg_of_pos hn0 h6
  omega

/-- **The sum over a group with a quotient of genus 0** of a divisor of degree 0 is the divisor of an invariant function. -/
theorem sum_move_mem (hq : IsQuotientGenus k H g 0) {D : curvePoints k E →₀ ℤ} (hD : (D.sum fun _ n => n) = 0) :
    ∑ h : H, move h.1 D ∈ invariantPrincipal H := by
  by_cases h0 : D = 0
  · simp [h0, zero_mem]
  obtain ⟨ν₀, -⟩ := Finsupp.ne_iff.1 h0
  let O : curvePoints k E → curvePoints k E →₀ ℤ := fun μ => ∑ h : H, Finsupp.single (h • μ) (1 : ℤ)
  have h1 : ∀ D : curvePoints k E →₀ ℤ, ∑ h : H, move h.1 D - (D.sum fun _ n => n) • O ν₀ ∈ invariantPrincipal H := fun D => by
    induction D using Finsupp.induction_linear with
    | zero => simp [zero_mem]
    | add D D' h h' =>
      rw [Finsupp.sum_add_index' (fun _ => rfl) fun _ _ _ => rfl]
      convert add_mem h h' using 1
      simp only [map_add, Finset.sum_add_distrib]
      module
    | single μ n =>
      rw [Finsupp.sum_single_index rfl]
      have h2 : ∑ h : H, move h.1 (Finsupp.single μ n) = n • O μ := by
        rw [Finset.smul_sum]
        refine Finset.sum_congr rfl fun h _ => ?_
        rw [move_single, Finsupp.smul_single, smul_eq_mul, mul_one]
        rfl
      rw [h2, ← smul_sub]
      exact (invariantPrincipal H).zsmul_mem (orbit_sub_orbit hq μ ν₀) n
  have := h1 D
  rwa [hD, zero_smul, sub_zero] at this

end field

end RiemannRoch
