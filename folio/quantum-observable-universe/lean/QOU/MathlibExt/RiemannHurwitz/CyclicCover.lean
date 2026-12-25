import QOU.MathlibExt.RiemannHurwitz.PointValues

/-!
# Cyclic covers of the line of prime degree

`E` is the function field of a curve over an algebraically closed field `k` of characteristic zero,
and `σ` an automorphism of prime order `p` whose quotient has genus 0 and that fixes a point `ν₀`.

* `exists_cyclicModel`: there are `x, y ∈ E` and a monic `P ∈ k[X]` with `σ x = x`, `σ y = ζ y`,
  `yᵖ = P(x)`, every root of `P` of multiplicity less than `p`, and the only pole of `x` at `ν₀`.
* `IsCyclicModel.gen`: `E = k(x, y)`.
* `IsCyclicModel.fixed_iff`: a point where `x` has the value `c` is fixed by `σ` exactly when
  `P(c) = 0`.
* `IsCyclicModel.card_roots`: the number of roots of `P` is `|Fix σ| - 1`.
* `IsCyclicModel.not_dvd_natDegree`: `p` does not divide the degree of `P`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain MulAction

namespace RiemannRoch

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E]

/-- A monic polynomial is the product of the powers of its root factors. -/
theorem eq_prod_rootMultiplicity [IsAlgClosed k] {ι : Type*} [Fintype ι] {c : ι → k}
    (hc : Function.Injective c) {P : k[X]} (hP : P.Monic) (h : ∀ a, P.IsRoot a → ∃ i, c i = a) :
    P = ∏ i, (X - C (c i)) ^ P.rootMultiplicity (c i) := by
  obtain ⟨R, hR⟩ : ∏ i, (X - C (c i)) ^ P.rootMultiplicity (c i) ∣ P :=
    Finset.prod_dvd_of_coprime (fun i _ j _ hij => IsCoprime.pow
      (isCoprime_X_sub_C_of_isUnit_sub (sub_ne_zero.2 (hc.ne hij)).isUnit))
      fun i _ => pow_rootMultiplicity_dvd P (c i)
  have hQ : (∏ i, (X - C (c i)) ^ P.rootMultiplicity (c i)).Monic :=
    monic_prod_of_monic _ _ fun i _ => (monic_X_sub_C _).pow _
  have hRm : R.Monic := hQ.of_mul_monic_left (hR ▸ hP)
  have hdeg : R.degree = 0 := by
    by_contra h0
    obtain ⟨a, ha⟩ := IsAlgClosed.exists_root R h0
    obtain ⟨i, rfl⟩ := h a (by rw [IsRoot, hR, eval_mul, ha, mul_zero])
    refine pow_rootMultiplicity_not_dvd hP.ne_zero (c i) ?_
    conv_rhs => rw [hR]
    rw [pow_succ]
    exact mul_dvd_mul (Finset.dvd_prod_of_mem (fun i => (X - C (c i)) ^ P.rootMultiplicity (c i))
      (Finset.mem_univ i)) (dvd_iff_isRoot.2 ha)
  have hR1 : R = 1 := hRm.natDegree_eq_zero.1 (natDegree_eq_of_degree_eq_some hdeg)
  conv_lhs => rw [hR, hR1, mul_one]

/-- The normal form `yᵖ = P(x)` of a cyclic cover of the line. -/
structure IsCyclicModel (σ : E ≃ₐ[k] E) (p : ℕ) (ζ : k) (ν₀ : curvePoints k E) (x y : E)
    (P : k[X]) : Prop where
  trans : Transcendental k x
  fix_x : σ x = x
  ne_zero : y ≠ 0
  eig : σ y = algebraMap k E ζ * y
  monic : P.Monic
  rel : y ^ p = aeval x P
  mult : ∀ c, P.rootMultiplicity c < p
  pole : ν₀.1 x = -p
  nonneg : ∀ μ : curvePoints k E, μ ≠ ν₀ → 0 ≤ μ.1 x
  mem : ∀ f : E, σ f = f → f ∈ IntermediateField.adjoin k {x}

/-- The resolvent `Σ_{i < p} ζ⁻ⁱ σⁱ c`. -/
noncomputable def resolvent (σ : E ≃ₐ[k] E) (p : ℕ) (ζ : k) (c : E) : E :=
  ∑ i ∈ Finset.range p, algebraMap k E (ζ⁻¹ ^ i) * (σ ^ i) c

theorem resolvent_eig {σ : E ≃ₐ[k] E} {p : ℕ} (hp : 0 < p) (hσ : orderOf σ = p) {ζ : k}
    (hζ : ζ ^ p = 1) (c : E) :
    σ (resolvent σ p ζ c) = algebraMap k E ζ * resolvent σ p ζ c := by
  have hζ0 : ζ ≠ 0 := fun h => by rw [h, zero_pow hp.ne'] at hζ; exact zero_ne_one hζ
  rw [resolvent, map_sum]
  have h4 : ∀ i, σ (algebraMap k E (ζ⁻¹ ^ i) * (σ ^ i) c) =
      algebraMap k E ζ * (algebraMap k E (ζ⁻¹ ^ (i + 1)) * (σ ^ (i + 1)) c) := fun i => by
    rw [map_mul, σ.commutes, pow_succ' σ, ← mul_assoc, ← map_mul, pow_succ', mul_inv_cancel_left₀ hζ0]
    rfl
  simp only [h4]
  rw [← Finset.mul_sum]
  congr 1
  have h5 := (Finset.sum_range_succ' (fun i => algebraMap k E (ζ⁻¹ ^ i) * (σ ^ i) c) p).symm.trans
    (Finset.sum_range_succ (fun i => algebraMap k E (ζ⁻¹ ^ i) * (σ ^ i) c) p)
  have h6 : algebraMap k E (ζ⁻¹ ^ p) * (σ ^ p) c = algebraMap k E (ζ⁻¹ ^ 0) * (σ ^ 0) c := by
    rw [inv_pow, hζ, inv_one, ← hσ, pow_orderOf_eq_one, pow_zero, pow_zero]
  rw [h6] at h5
  exact add_right_cancel h5

/-- An automorphism of order `p` has an eigenvector for every `p`-th root of unity. -/
theorem exists_eigenvector {σ : E ≃ₐ[k] E} {p : ℕ} (hp : 0 < p) (hσ : orderOf σ = p) {ζ : k}
    (hζ : ζ ^ p = 1) : ∃ y : E, y ≠ 0 ∧ σ y = algebraMap k E ζ * y := by
  have hli := linearIndependent_monoidHom E E
  let g : Fin p → (E →* E) := fun i => ((σ ^ (i : ℕ) : E ≃ₐ[k] E) : E →* E)
  have hg : Function.Injective g := fun i j hij => by
    have h1 : σ ^ (i : ℕ) = σ ^ (j : ℕ) := AlgEquiv.ext fun x => DFunLike.congr_fun hij x
    exact Fin.ext (pow_injOn_Iio_orderOf (hσ ▸ i.2 : (i : ℕ) < orderOf σ)
      (hσ ▸ j.2 : (j : ℕ) < orderOf σ) h1)
  have h2 := (Fintype.linearIndependent_iff.1 (hli.comp g hg)
    fun i => algebraMap k E (ζ⁻¹ ^ (i : ℕ)))
  obtain ⟨c, hc⟩ : ∃ c : E, ∑ i : Fin p, algebraMap k E (ζ⁻¹ ^ (i : ℕ)) * (σ ^ (i : ℕ)) c ≠ 0 := by
    by_contra h
    push_neg at h
    have h3 := h2 (funext fun c => by
      rw [Finset.sum_apply]; exact h c) ⟨0, hp⟩
    rw [pow_zero, map_one] at h3
    exact one_ne_zero h3
  rw [Fin.sum_univ_eq_sum_range (fun i => algebraMap k E (ζ⁻¹ ^ i) * (σ ^ i) c) p] at hc
  exact ⟨resolvent σ p ζ c, hc, resolvent_eig hp hσ hζ c⟩

/-- `p c` is the sum of the resolvents of `c`. -/
theorem sum_resolvent {σ : E ≃ₐ[k] E} {p : ℕ} (hp : 0 < p) {ζ : k} (hζ : IsPrimitiveRoot ζ p)
    (c : E) : ∑ j ∈ Finset.range p, resolvent σ p (ζ ^ j) c = p * c := by
  simp only [resolvent]
  rw [Finset.sum_comm, Finset.sum_eq_single_of_mem 0 (Finset.mem_range.2 hp)]
  · simp
  · intro i hi h0
    rw [← Finset.sum_mul, ← map_sum]
    have h1 : ∑ j ∈ Finset.range p, (ζ ^ j)⁻¹ ^ i = 0 := by
      have h2 := (hζ.pow_ne_one_of_pos_of_lt h0 (Finset.mem_range.1 hi))
      have h3 : ζ⁻¹ ^ i ≠ 1 := fun h => h2 (by rwa [inv_pow, inv_eq_one] at h)
      have h4 := geom_sum_mul (ζ⁻¹ ^ i) p
      rw [← pow_mul, mul_comm i p, pow_mul, inv_pow ζ p, hζ.pow_eq_one, inv_one, one_pow,
        sub_self] at h4
      have h5 := (mul_eq_zero.1 h4).resolve_right (sub_ne_zero.2 h3)
      rw [← h5]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [← inv_pow, ← pow_mul, ← pow_mul, mul_comm]
    rw [h1, map_zero, zero_mul]

variable [IsAlgClosed k] [CharZero k] [Algebra k[X] E]
  [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
  [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]

theorem mem_zpowers_fix {σ : E ≃ₐ[k] E} {f : E} (hf : σ f = f) :
    ∀ τ ∈ Subgroup.zpowers σ, τ f = f := by
  intro τ hτ
  have h1 : Subgroup.zpowers σ ≤ stabilizer (E ≃ₐ[k] E) f :=
    Subgroup.zpowers_le.2 (show σ • f = f from hf)
  exact h1 hτ

/-- **The normal form of a cyclic cover of the line.** -/
theorem exists_cyclicModel {σ : E ≃ₐ[k] E} {p : ℕ} [hp : Fact p.Prime] (hσ : orderOf σ = p) {g : ℕ}
    (hq : IsQuotientGenus k (Subgroup.zpowers σ) g 0) {ν₀ : curvePoints k E} (hν : σ • ν₀ = ν₀)
    {ζ : k} (hζ : ζ ^ p = 1) : ∃ x y P, IsCyclicModel σ p ζ ν₀ x y P := by
  have hp0 : 0 < p := hp.out.pos
  obtain ⟨x, hx, hxσ, h1, h2, h3⟩ := hq.line rfl ν₀
  have htop : stabilizer (Subgroup.zpowers σ) ν₀ = ⊤ := by
    rw [eq_top_iff]
    rintro ⟨_, i, rfl⟩ _
    exact (stabilizer (E ≃ₐ[k] E) ν₀).zpow_mem hν i
  rw [htop, Subgroup.card_top, Nat.card_zpowers, hσ] at h1
  have hσx : σ x = x := hxσ σ (Subgroup.mem_zpowers σ)
  have hmem : ∀ f : E, σ f = f → f ∈ IntermediateField.adjoin k {x} := fun f hf =>
    h3 f (mem_zpowers_fix hf)
  have hae : ∀ q : k[X], q ≠ 0 → aeval x q ≠ 0 := fun q hq h => hx ⟨q, hq, h⟩
  have hσq : ∀ q : k[X], σ (aeval x q) = aeval x q := fun q => by
    rw [← AlgEquiv.coe_algHom, ← aeval_algHom_apply, AlgEquiv.coe_algHom, hσx]
  -- some eigenvector with `yᵖ` a polynomial in `x`
  let S : Set ℕ := {n | ∃ y : E, ∃ P : k[X], y ≠ 0 ∧ σ y = algebraMap k E ζ * y ∧ P ≠ 0 ∧
    y ^ p = aeval x P ∧ P.natDegree = n}
  have hS : S.Nonempty := by
    obtain ⟨y, hy, hyσ⟩ := exists_eigenvector hp0 hσ hζ
    have hyp : σ (y ^ p) = y ^ p := by
      rw [map_pow, hyσ, mul_pow, ← map_pow, hζ, map_one, one_mul]
    obtain ⟨r, s, hrs⟩ := (IntermediateField.mem_adjoin_simple_iff k _).1 (hmem _ hyp)
    have hs : aeval x s ≠ 0 := fun h => by
      rw [h, div_zero] at hrs
      exact pow_ne_zero _ hy hrs
    have hr : aeval x r ≠ 0 := fun h => by
      rw [h, zero_div] at hrs
      exact pow_ne_zero _ hy hrs
    refine ⟨_, y * aeval x s, r * s ^ (p - 1), mul_ne_zero hy hs, ?_, ?_, ?_, rfl⟩
    · rw [map_mul, hyσ, hσq, mul_assoc]
    · refine mul_ne_zero (fun h => hr (by rw [h, map_zero])) (pow_ne_zero _ fun h => hs ?_)
      rw [h, map_zero]
    · rw [mul_pow, hrs, map_mul, map_pow, div_mul_eq_mul_div, div_eq_iff hs, mul_assoc,
        ← pow_succ, Nat.sub_add_cancel hp0]
  obtain ⟨y, P, hy, hyσ, hP, hrel, hdeg⟩ := Nat.sInf_mem hS
  have hmult : ∀ c, P.rootMultiplicity c < p := by
    intro c
    by_contra hc
    push_neg at hc
    obtain ⟨R, hR⟩ := (le_rootMultiplicity_iff hP).1 hc
    have hR0 : R ≠ 0 := fun h => hP (by rw [hR, h, mul_zero])
    have hxc : aeval x (X - C c : k[X]) ≠ 0 := hae _ (X_sub_C_ne_zero c)
    have h4 : R.natDegree ∈ S := by
      refine ⟨y / aeval x (X - C c), R, div_ne_zero hy hxc, ?_, hR0, ?_, rfl⟩
      · rw [map_div₀, hyσ, hσq, mul_div_assoc]
      · rw [div_pow, hrel, hR, map_mul, map_pow, mul_div_cancel_left₀ _ (pow_ne_zero _ hxc)]
    have h5 := Nat.sInf_le h4
    rw [← hdeg, hR, natDegree_mul (pow_ne_zero _ (X_sub_C_ne_zero c)) hR0, natDegree_pow,
      natDegree_X_sub_C] at h5
    omega
  obtain ⟨a, ha⟩ := IsAlgClosed.exists_pow_nat_eq P.leadingCoeff hp0
  have hlc : P.leadingCoeff ≠ 0 := leadingCoeff_ne_zero.2 hP
  have ha0 : a ≠ 0 := fun h => by rw [h, zero_pow hp0.ne'] at ha; exact hlc ha.symm
  have haE : algebraMap k E a ≠ 0 := (_root_.map_ne_zero _).2 ha0
  refine ⟨x, y / algebraMap k E a, P * C P.leadingCoeff⁻¹, hx, hσx, div_ne_zero hy haE, ?_,
    monic_mul_leadingCoeff_inv hP, ?_, fun c => ?_, h1, fun μ hμ => h2 μ fun h => hμ ?_, hmem⟩
  · rw [map_div₀, hyσ, σ.commutes, mul_div_assoc]
  · rw [div_pow, ← map_pow, ha, hrel, map_mul, aeval_C, map_inv₀, div_eq_mul_inv]
  · rw [rootMultiplicity_mul (mul_ne_zero hP (C_ne_zero.2 (inv_ne_zero hlc))), rootMultiplicity_C,
      add_zero]
    exact hmult c
  · obtain ⟨⟨_, i, rfl⟩, h⟩ := h
    exact h.symm.trans ((stabilizer (E ≃ₐ[k] E) ν₀).zpow_mem hν i)

/-- **`E` is generated by `x` and `y`.** -/
theorem IsCyclicModel.gen {σ : E ≃ₐ[k] E} {p : ℕ} (hp : 0 < p) (hσ : orderOf σ = p) {ζ : k}
    (hζ : IsPrimitiveRoot ζ p) {ν₀ : curvePoints k E} {x y : E} {P : k[X]}
    (m : IsCyclicModel σ p ζ ν₀ x y P) : IntermediateField.adjoin k {x, y} = ⊤ := by
  rw [eq_top_iff]
  intro f _
  have hx : x ∈ IntermediateField.adjoin k {x, y} := IntermediateField.subset_adjoin _ _ (by simp)
  have hy : y ∈ IntermediateField.adjoin k {x, y} := IntermediateField.subset_adjoin _ _ (by simp)
  have hle : IntermediateField.adjoin k {x} ≤ IntermediateField.adjoin k {x, y} :=
    IntermediateField.adjoin_simple_le_iff.2 hx
  have h1 : ∀ j, resolvent σ p (ζ ^ j) f ∈ IntermediateField.adjoin k {x, y} := fun j => by
    have h2 := resolvent_eig hp hσ (show (ζ ^ j) ^ p = 1 by
      rw [← pow_mul, mul_comm, pow_mul, hζ.pow_eq_one, one_pow]) f
    have hζ0 : algebraMap k E ζ ≠ 0 := (_root_.map_ne_zero _).2 (hζ.ne_zero hp.ne')
    have h3 := hle (m.mem (resolvent σ p (ζ ^ j) f / y ^ j) (by
      rw [map_div₀, h2, map_pow σ, m.eig, mul_pow, map_pow,
        mul_div_mul_left _ _ (pow_ne_zero _ hζ0)]))
    have h4 := mul_mem h3 (pow_mem hy j)
    rwa [div_mul_cancel₀ _ (pow_ne_zero _ m.ne_zero)] at h4
  have h2 : (p : E) * f ∈ IntermediateField.adjoin k {x, y} := by
    rw [← sum_resolvent hp hζ f]
    exact sum_mem fun j _ => h1 j
  haveI : CharZero E := charZero_of_injective_algebraMap (algebraMap k E).injective
  have h3 : (p : E) ≠ 0 := Nat.cast_ne_zero.2 hp.ne'
  have h4 := mul_mem (inv_mem (natCast_mem (IntermediateField.adjoin k {x, y}) p)) h2
  rwa [inv_mul_cancel_left₀ h3] at h4

section points

variable {σ : E ≃ₐ[k] E} {p : ℕ} [hp : Fact p.Prime] (hσ : orderOf σ = p) {g : ℕ}
  (hq : IsQuotientGenus k (Subgroup.zpowers σ) g 0) {ν₀ : curvePoints k E} (hν : σ • ν₀ = ν₀)
  {ζ : k} (hζ : IsPrimitiveRoot ζ p) {x y : E} {P : k[X]} (m : IsCyclicModel σ p ζ ν₀ x y P)
include m

theorem IsCyclicModel.exists_value {μ : curvePoints k E} (hμ : μ ≠ ν₀) :
    ∃ c : k, Near μ.1 1 (x - algebraMap k E c) :=
  exists_value_of_nonneg μ x (.inr (m.nonneg μ hμ))

/-- The order of a function in `k(x)` at a point depends only on the value of `x`, up to the order
of `x - c`. -/
theorem IsCyclicModel.ord_mem (c : k) {f : E} (hf : f ∈ IntermediateField.adjoin k {x})
    (hf0 : f ≠ 0) : ∃ n : ℤ, ∀ μ : curvePoints k E, Near μ.1 1 (x - algebraMap k E c) →
      μ.1 f = n * μ.1 (x - algebraMap k E c) := by
  obtain ⟨r, s, rfl⟩ := (IntermediateField.mem_adjoin_simple_iff k _).1 hf
  have hr : r ≠ 0 := fun h => hf0 (by rw [h, map_zero, zero_div])
  have hs : s ≠ 0 := fun h => hf0 (by rw [h, map_zero, div_zero])
  have hs' : aeval x s ≠ 0 := fun h => hf0 (by rw [h, div_zero])
  have hr' : aeval x r ≠ 0 := fun h => hf0 (by rw [h, zero_div])
  refine ⟨r.rootMultiplicity c - s.rootMultiplicity c, fun μ hμ => ?_⟩
  rw [div_eq_mul_inv, μ.2.1.mul _ _ hr' (inv_ne_zero hs'), μ.2.1.inv hs',
    ord_aeval μ.2.1 μ.2.2.2 m.trans hμ hr, ord_aeval μ.2.1 μ.2.2.2 m.trans hμ hs]
  ring

theorem IsCyclicModel.sub_ne_zero (c : k) : x - algebraMap k E c ≠ 0 := fun h =>
  m.trans (by rw [_root_.sub_eq_zero.1 h]; exact isAlgebraic_algebraMap c)

include hσ hq in
/-- Points with the same value of `x` lie in one orbit, and at a point that `σ` does not fix
`x - c` has order 1. -/
theorem IsCyclicModel.orbit_of_value {μ μ' : curvePoints k E} {c : k}
    (h1 : Near μ.1 1 (x - algebraMap k E c)) (h2 : Near μ'.1 1 (x - algebraMap k E c)) :
    μ' ∈ orbit (Subgroup.zpowers σ) μ ∧
      μ.1 (x - algebraMap k E c) ∣ Nat.card (stabilizer (Subgroup.zpowers σ) μ) := by
  obtain ⟨z, hz, hzσ, h3, h4, -⟩ := hq.line rfl μ
  have hz0 : z ≠ 0 := fun h => hz (h ▸ isAlgebraic_zero)
  obtain ⟨n, hn⟩ := m.ord_mem c (m.mem z (hzσ σ (Subgroup.mem_zpowers σ))) hz0
  have h5 := h1.resolve_left (m.sub_ne_zero c)
  have h6 := h2.resolve_left (m.sub_ne_zero c)
  have h7 := hn μ h1
  have h8 := hn μ' h2
  rw [h3] at h7
  refine ⟨?_, ⟨-n, by linarith⟩⟩
  by_contra h9
  have h10 := h4 μ' h9
  haveI : Finite (Subgroup.zpowers σ) :=
    (orderOf_pos_iff.1 (hσ ▸ hp.out.pos : 0 < orderOf σ)).finite_zpowers
  have h11 : 0 < Nat.card (stabilizer (Subgroup.zpowers σ) μ) := Nat.card_pos
  have h12 : n < 0 := by
    by_contra h13
    push_neg at h13
    have := mul_nonneg h13 (by omega : 0 ≤ μ.1 (x - algebraMap k E c))
    omega
  have := mul_neg_of_neg_of_pos h12 (by omega : 0 < μ'.1 (x - algebraMap k E c))
  omega

omit m in
theorem apply_of_fix {τ : E ≃ₐ[k] E} {μ : curvePoints k E} (h : τ • μ = μ) (f : E) :
    μ.1 (τ f) = μ.1 f := by
  have := congrFun (congrArg Subtype.val h) (τ f)
  change μ.1 (τ.symm (τ f)) = _ at this
  rw [τ.symm_apply_apply] at this
  exact this.symm

omit m in
include hζ in
/-- An eigenfunction for `ζ ≠ 1` has order different from 0 at a fixed point. -/
theorem ord_ne_zero_of_eig {μ : curvePoints k E} (h : σ • μ = μ) {z : E} (hz : z ≠ 0)
    (hzσ : σ z = algebraMap k E ζ * z) : μ.1 z ≠ 0 := by
  intro h0
  have hν := μ.2.1
  have hk := μ.2.2.2
  obtain ⟨d, hd⟩ := exists_value_of_nonneg μ z (.inr h0.ge)
  have h1 : Near μ.1 1 (σ (z - algebraMap k E d)) := hd.imp (fun h => by rw [h, map_zero])
    fun h' => by rwa [apply_of_fix h]
  rw [map_sub, σ.commutes, hzσ] at h1
  have h2 := Near.sub hν h1 (Near.mul_left hν (Near.const hν hk ζ) hd)
  have e : algebraMap k E ζ * z - algebraMap k E d - algebraMap k E ζ * (z - algebraMap k E d) =
      algebraMap k E ((ζ - 1) * d) := by
    rw [map_mul, map_sub, map_one]; ring
  rw [e] at h2
  rcases mul_eq_zero.1 (Near.const_eq_zero hν hk h2) with h3 | h3
  · exact hζ.ne_one hp.out.one_lt (_root_.sub_eq_zero.1 h3)
  · rw [h3, map_zero, sub_zero] at hd
    have := hd.resolve_left hz
    omega

include hσ hq hζ in
/-- **The fixed points lie over the roots of `P`.** -/
theorem IsCyclicModel.fixed_iff {μ : curvePoints k E} {c : k}
    (hc : Near μ.1 1 (x - algebraMap k E c)) : σ • μ = μ ↔ P.IsRoot c := by
  have hp0 := hp.out.pos
  have h1 : (p : ℤ) * μ.1 y = P.rootMultiplicity c * μ.1 (x - algebraMap k E c) := by
    rw [← ord_aeval μ.2.1 μ.2.2.2 m.trans hc m.monic.ne_zero, ← m.rel, μ.2.1.pow m.ne_zero]
  constructor
  · intro h
    by_contra h0
    rw [rootMultiplicity_eq_zero h0, Nat.cast_zero, zero_mul] at h1
    refine ord_ne_zero_of_eig hζ h m.ne_zero m.eig ?_
    rcases mul_eq_zero.1 h1 with h2 | h2
    · omega
    · exact h2
  · intro h
    haveI : Finite (Subgroup.zpowers σ) :=
      (orderOf_pos_iff.1 (hσ ▸ hp0 : 0 < orderOf σ)).finite_zpowers
    have h2 := (stabilizer (Subgroup.zpowers σ) μ).card_subgroup_dvd_card
    rw [Nat.card_zpowers, hσ, Nat.dvd_prime hp.out] at h2
    rcases h2 with h2 | h2
    · exfalso
      have h3 := (m.orbit_of_value hσ hq hc hc).2
      rw [h2] at h3
      have h4 := hc.resolve_left (m.sub_ne_zero c)
      have h5 := Int.eq_one_of_dvd_one (by omega) h3
      rw [h5, mul_one] at h1
      have h6 := m.mult c
      have h7 := (rootMultiplicity_pos m.monic.ne_zero).2 h
      have h8 : p ∣ P.rootMultiplicity c := by
        have : (p : ℤ) ∣ P.rootMultiplicity c := ⟨_, h1.symm⟩
        exact_mod_cast this
      have := Nat.le_of_dvd h7 h8
      omega
    · have h3 : stabilizer (Subgroup.zpowers σ) μ = ⊤ := by
        refine Subgroup.eq_top_of_card_eq _ ?_
        rw [h2, Nat.card_zpowers, hσ]
      have h4 : (⟨σ, Subgroup.mem_zpowers σ⟩ : Subgroup.zpowers σ) ∈
          stabilizer (Subgroup.zpowers σ) μ := h3 ▸ Subgroup.mem_top _
      exact h4

include hσ hq in
/-- A fixed point is determined by the value of `x`. -/
theorem IsCyclicModel.eq_of_value {μ μ' : curvePoints k E} {c : k} (h : σ • μ = μ)
    (h1 : Near μ.1 1 (x - algebraMap k E c)) (h2 : Near μ'.1 1 (x - algebraMap k E c)) :
    μ' = μ := by
  obtain ⟨⟨_, i, rfl⟩, h3⟩ := (m.orbit_of_value hσ hq h1 h2).1
  exact h3.symm.trans ((stabilizer (E ≃ₐ[k] E) μ).zpow_mem h i)

include hσ hq hζ hν in
/-- **The number of roots of `P`** is one less than the number of fixed points. -/
theorem IsCyclicModel.card_roots : {c | P.IsRoot c}.ncard + 1 = fixCount σ := by
  haveI : Nonempty (curvePoints k E) := ⟨ν₀⟩
  have hP := m.monic.ne_zero
  have hinf : ∀ c, ¬ Near ν₀.1 1 (x - algebraMap k E c) := fun c hc => by
    have h1 := Near.add ν₀.2.1 (hc.mono (by norm_num)) (Near.const ν₀.2.1 ν₀.2.2.2 c)
    rw [sub_add_cancel] at h1
    have h2 := h1.resolve_left fun h => m.trans (h ▸ isAlgebraic_zero)
    have h3 := m.pole
    have := hp.out.pos
    omega
  have h1 : ∀ c ∈ {c | P.IsRoot c}, ∃ μ : curvePoints k E, μ ∈ fixedBy (curvePoints k E) σ \ {ν₀} ∧
      Near μ.1 1 (x - algebraMap k E c) := fun c hc => by
    obtain ⟨μ, hμ⟩ := exists_point_value m.trans c
    exact ⟨μ, ⟨(m.fixed_iff hσ hq hζ hμ).2 hc, fun h => hinf c (by
      rw [← Set.mem_singleton_iff.1 h]; exact hμ)⟩, hμ⟩
  choose! f hf hfv using h1
  have h2 : (fixedBy (curvePoints k E) σ \ {ν₀}) = f '' {c | P.IsRoot c} := by
    ext μ
    constructor
    · rintro ⟨h3, h4⟩
      obtain ⟨c, hc⟩ := m.exists_value h4
      have h5 : c ∈ {c | P.IsRoot c} := (m.fixed_iff hσ hq hζ hc).1 h3
      exact ⟨c, h5, m.eq_of_value hσ hq h3 hc (hfv c h5)⟩
    · rintro ⟨c, hc, rfl⟩
      exact hf c hc
  have h3 : Set.InjOn f {c | P.IsRoot c} := fun c hc d hd h => by
    have h4 := hfv c hc
    have h5 := hfv d hd
    rw [h] at h4
    exact Near.value_unique (f d).2.1 (f d).2.2.2 h4 h5
  have h4 : (fixedBy (curvePoints k E) σ \ {ν₀}).ncard = {c | P.IsRoot c}.ncard := by
    rw [h2, Set.ncard_image_of_injOn h3]
  have h5 : (fixedBy (curvePoints k E) σ \ {ν₀}).Finite := by
    rw [h2]; exact (finite_setOf_isRoot hP).image _
  rw [← h4, fixCount, Set.ncard_diff_singleton_add_one
    (show ν₀ ∈ fixedBy (curvePoints k E) σ from hν) (h5.of_diff (Set.finite_singleton _))]

include hν hζ in
/-- `p` does not divide the degree of `P`. -/
theorem IsCyclicModel.not_dvd_natDegree : ¬ p ∣ P.natDegree := by
  rintro ⟨e, he⟩
  have hp0 := hp.out.pos
  have hn := ν₀.2.1
  have hk := ν₀.2.2.2
  have hx0 : x ≠ 0 := fun h => m.trans (h ▸ isAlgebraic_zero)
  have hxi : Near ν₀.1 1 x⁻¹ := .inr (by rw [hn.inv hx0, m.pole]; omega)
  set z := y / x ^ e with hz
  have hz0 : z ≠ 0 := div_ne_zero m.ne_zero (pow_ne_zero _ hx0)
  have h1 : z ^ p - 1 = ∑ i ∈ Finset.range P.natDegree,
      algebraMap k E (P.coeff i) * x⁻¹ ^ (P.natDegree - i) := by
    have h0 : aeval x P = x ^ P.natDegree + ∑ i ∈ Finset.range P.natDegree,
        algebraMap k E (P.coeff i) * x ^ i := by
      conv_lhs => rw [m.monic.as_sum]
      simp only [map_add, map_pow, aeval_X, map_sum, map_mul, aeval_C]
    rw [hz, div_pow, m.rel, ← pow_mul, mul_comm e p, ← he, h0, add_div, div_self (pow_ne_zero _ hx0),
      add_sub_cancel_left, Finset.sum_div]
    refine Finset.sum_congr rfl fun i hi => ?_
    have h2 := (Finset.mem_range.1 hi).le
    rw [mul_div_assoc, inv_pow]
    congr 1
    rw [div_eq_iff (pow_ne_zero _ hx0), ← div_eq_inv_mul, eq_div_iff (pow_ne_zero _ hx0),
      ← pow_add, Nat.add_sub_cancel' h2]
  have h2 : Near ν₀.1 1 (z ^ p - algebraMap k E 1) := by
    rw [map_one, h1]
    refine Near.sum hn _ _ fun i hi => Near.mul_left hn (Near.const hn hk _) ?_
    obtain ⟨j, hj⟩ : ∃ j, P.natDegree - i = j + 1 :=
      ⟨P.natDegree - i - 1, by have := Finset.mem_range.1 hi; omega⟩
    rw [hj, pow_succ]
    refine Near.mul_left hn ?_ hxi
    exact .inr (by
      rw [hn.pow (inv_ne_zero hx0), hn.inv hx0, m.pole]
      exact mul_nonneg (Int.natCast_nonneg _) (by omega))
  have h3 := (Near.ord_eq_zero hn hk one_ne_zero h2).2
  rw [hn.pow hz0] at h3
  refine ord_ne_zero_of_eig hζ hν hz0 ?_ ((mul_eq_zero.1 h3).resolve_left (by omega))
  rw [hz, map_div₀, m.eig, map_pow, m.fix_x, mul_div_assoc]

end points

end RiemannRoch
