import QOU.MathlibExt.Plucker.Places
import QOU.MathlibExt.RiemannHurwitz.CyclicCoverOrders

/-!
# Divisors on the points of a curve

A divisor is a finite combination of points, `D : curvePoints k E →₀ ℤ`.

* `principal k E`: the subgroup of the divisors of functions. Two divisors are linearly equivalent
  when their difference is in it.
* `move σ`: the action of an automorphism on divisors; `move_mem_principal`.
* `IsCanonicalDivisor k g W`: Riemann–Roch holds with `W` as the canonical divisor.
* `pow_mul_equiv`: let `σ` have prime order `p`, with a fixed point `ν₀` and a quotient of genus 0.
  If the class of `D` is invariant under `σ`, then `p D` is equivalent to a multiple of `ν₀`.
* `mem_principal_of_two`: for odd `p`, an invariant class killed by 2 is zero. So `σ` leaves at most
  one theta characteristic invariant.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain MulAction

namespace RiemannRoch

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E]

variable (k E) in
/-- The divisors of functions. -/
def principal : AddSubgroup (curvePoints k E →₀ ℤ) where
  carrier := {D | ∃ f : E, f ≠ 0 ∧ ∀ ν : curvePoints k E, ν.1 f = D ν}
  zero_mem' := ⟨1, one_ne_zero, fun ν => ν.2.1.one⟩
  add_mem' := by
    rintro D D' ⟨f, hf, h⟩ ⟨f', hf', h'⟩
    exact ⟨f * f', mul_ne_zero hf hf', fun ν => by
      rw [ν.2.1.mul _ _ hf hf', h, h', Finsupp.add_apply]⟩
  neg_mem' := by
    rintro D ⟨f, hf, h⟩
    exact ⟨f⁻¹, inv_ne_zero hf, fun ν => by rw [ν.2.1.inv hf, h, Finsupp.neg_apply]⟩

theorem mem_principal {D : curvePoints k E →₀ ℤ} :
    D ∈ principal k E ↔ ∃ f : E, f ≠ 0 ∧ ∀ ν : curvePoints k E, ν.1 f = D ν := Iff.rfl

/-- The action of an automorphism on divisors. -/
noncomputable def move (σ : E ≃ₐ[k] E) : (curvePoints k E →₀ ℤ) →+ (curvePoints k E →₀ ℤ) :=
  Finsupp.mapDomain.addMonoidHom (σ • ·)

theorem move_apply (σ : E ≃ₐ[k] E) (D : curvePoints k E →₀ ℤ) (ν : curvePoints k E) :
    move σ D ν = D (σ⁻¹ • ν) := by
  have h := Finsupp.mapDomain_apply_of_injective (MulAction.injective σ) D (σ⁻¹ • ν)
  rwa [smul_inv_smul] at h

theorem move_single (σ : E ≃ₐ[k] E) (ν : curvePoints k E) (n : ℤ) :
    move σ (Finsupp.single ν n) = Finsupp.single (σ • ν) n := Finsupp.mapDomain_single

theorem move_one (D : curvePoints k E →₀ ℤ) : move (1 : E ≃ₐ[k] E) D = D :=
  Finsupp.ext fun ν => by rw [move_apply, inv_one, one_smul]

theorem move_mul (σ τ : E ≃ₐ[k] E) (D : curvePoints k E →₀ ℤ) :
    move (σ * τ) D = move σ (move τ D) :=
  Finsupp.ext fun ν => by rw [move_apply, move_apply, move_apply, mul_inv_rev, mul_smul]

theorem move_mem_principal (σ : E ≃ₐ[k] E) {D : curvePoints k E →₀ ℤ}
    (h : D ∈ principal k E) : move σ D ∈ principal k E := by
  obtain ⟨f, hf, h⟩ := h
  exact ⟨σ f, (_root_.map_ne_zero σ).2 hf, fun ν => by rw [move_apply, ← h]; rfl⟩

/-- The automorphisms that leave the class of `D` invariant. -/
noncomputable def classStabilizer (D : curvePoints k E →₀ ℤ) : Subgroup (E ≃ₐ[k] E) where
  carrier := {σ | move σ D - D ∈ principal k E}
  one_mem' := by
    change move (1 : E ≃ₐ[k] E) D - D ∈ principal k E
    rw [move_one, sub_self]
    exact zero_mem _
  mul_mem' := by
    intro σ τ h1 h2
    have h3 := add_mem (move_mem_principal σ h2) h1
    rwa [map_sub, ← move_mul, sub_add_sub_cancel] at h3
  inv_mem' := by
    intro σ h
    have h1 := neg_mem (move_mem_principal σ⁻¹ h)
    rwa [map_sub, ← move_mul, inv_mul_cancel, move_one, neg_sub] at h1

theorem mem_classStabilizer {D : curvePoints k E →₀ ℤ} {σ : E ≃ₐ[k] E} :
    σ ∈ classStabilizer D ↔ move σ D - D ∈ principal k E := Iff.rfl

/-! ## Canonical divisors -/

/-- The functions `f` with `div f + D ≥ 0`. -/
def riemannSpace (D : curvePoints k E →₀ ℤ) : Submodule k E where
  carrier := {f | ∀ ν : curvePoints k E, Near ν.1 (-D ν) f}
  zero_mem' := fun _ => .inl rfl
  add_mem' := fun h h' ν => Near.add ν.2.1 (h ν) (h' ν)
  smul_mem' := fun c f h ν => by
    rw [Algebra.smul_def]
    exact Near.mul_left ν.2.1 (Near.const ν.2.1 ν.2.2.2 c) (h ν)

variable (k) in
/-- `W` is a canonical divisor of a curve of genus `g`: for every divisor `D`,
`dim L(D) - dim L(W - D) = deg D + 1 - g`. -/
def IsCanonicalDivisor (g : ℕ) (W : curvePoints k E →₀ ℤ) : Prop :=
  ∀ D : curvePoints k E →₀ ℤ, (Module.finrank k (riemannSpace D) : ℤ) -
    Module.finrank k (riemannSpace (W - D)) = (D.sum fun _ n => n) + 1 - g

section field

variable [IsAlgClosed k] [CharZero k] [Algebra k[X] E]
  [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
  [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]

/-- The divisor on places that belongs to a divisor on points. -/
noncomputable def toPlaces (D : curvePoints k E →₀ ℤ) : Divisor (chart₁ k E) (chart₂ k E) :=
  divEquiv k E (D.equivMapDomain (Equiv.ofBijective _ toPoint_bijective).symm)

theorem dcoeff_toPlaces (D : curvePoints k E →₀ ℤ) (P : Place (chart₁ k E) (chart₂ k E)) :
    dcoeff (toPlaces D) P = D (toPoint P) := by
  rw [toPlaces, dcoeff_divEquiv, Finsupp.equivMapDomain_apply]
  rfl

theorem deg_toPlaces (D : curvePoints k E →₀ ℤ) : deg k (toPlaces D) = D.sum fun _ n => n := by
  induction D using Finsupp.induction_linear with
  | zero =>
    have : toPlaces (0 : curvePoints k E →₀ ℤ) = 0 := by
      rw [toPlaces, Finsupp.equivMapDomain_zero, map_zero]
    rw [this, Finsupp.sum_zero_index]
    simp [deg]
  | add D D' h h' =>
    have : toPlaces (D + D') = toPlaces D + toPlaces D' := by
      rw [toPlaces, toPlaces, toPlaces, ← map_add]
      congr 1
      ext P
      rfl
    rw [this, deg_add, h, h', Finsupp.sum_add_index' (fun _ => rfl) (fun _ _ _ => rfl)]
  | single ν n =>
    rw [toPlaces, Finsupp.equivMapDomain_single, deg_divEquiv_single, placeDeg_eq_one,
      Finsupp.sum_single_index rfl]
    simp

theorem riemannSpace_eq (D : curvePoints k E →₀ ℤ) : riemannSpace D = L k E (toPlaces D) := by
  ext f
  by_cases hf : f = 0
  · rw [hf]; exact iff_of_true (zero_mem _) (zero_mem _)
  · rw [mem_L_iff_pord hf]
    constructor
    · intro h P
      rw [dcoeff_toPlaces]
      exact (h (toPoint P)).resolve_left hf
    · intro h ν
      obtain ⟨P, rfl⟩ := toPoint_bijective.2 ν
      have := h P
      rw [dcoeff_toPlaces] at this
      exact .inr this

/-- Canonical divisors on places give canonical divisors on points. -/
theorem isCanonicalDivisor_of_places {g : ℕ} {W : curvePoints k E →₀ ℤ}
    {W' : Divisor (chart₁ k E) (chart₂ k E)} (hW : ∀ P, dcoeff W' P = W (toPoint P))
    (h : ∀ D : Divisor (chart₁ k E) (chart₂ k E), (Module.finrank k (L k E D) : ℤ) -
      Module.finrank k (L k E (W' - D)) = deg k D + 1 - g) : IsCanonicalDivisor k g W := by
  intro D
  have e : toPlaces (W - D) = W' - toPlaces D := by
    have h1 : ∀ P, dcoeff (toPlaces (W - D)) P = dcoeff (W' - toPlaces D) P := fun P => by
      have : dcoeff (W' - toPlaces D) P = dcoeff W' P - dcoeff (toPlaces D) P := by
        rcases P with v | v <;> rfl
      rw [this, dcoeff_toPlaces, dcoeff_toPlaces, hW]
      rfl
    exact Prod.ext (Finsupp.ext fun v => h1 (Sum.inl v)) (Finsupp.ext fun v => h1 (Sum.inr v))
  rw [riemannSpace_eq, riemannSpace_eq, e, h, deg_toPlaces]

variable (k E) in
/-- A curve has a canonical divisor. -/
theorem exists_isCanonicalDivisor : ∃ W : curvePoints k E →₀ ℤ, IsCanonicalDivisor k (genus k E) W := by
  obtain ⟨W, hRR, -, -⟩ := riemannRoch k E closed_of_isAlgClosed'
  refine ⟨((divEquiv k E).symm W).equivMapDomain (Equiv.ofBijective _ toPoint_bijective),
    isCanonicalDivisor_of_places (fun P => ?_) hRR⟩
  conv_lhs => rw [← (divEquiv k E).apply_symm_apply W]
  rw [dcoeff_divEquiv, Finsupp.equivMapDomain_apply]
  exact congrArg _ ((Equiv.ofBijective _ toPoint_bijective).symm_apply_apply P).symm

/-! ## Classes that are invariant under a cyclic group -/

variable {σ : E ≃ₐ[k] E} {p : ℕ} [hp : Fact p.Prime] (hσ : orderOf σ = p) {g : ℕ}
  (hq : IsQuotientGenus k (Subgroup.zpowers σ) g 0) {ν₀ : curvePoints k E} (hν : σ • ν₀ = ν₀)

omit hq hν in
include hσ in
/-- A power `σⁱ`, `0 < i < p`, fixes the same points as `σ`. -/
theorem fix_of_pow {i : ℕ} (hi : 0 < i) (hip : i < p) {μ : curvePoints k E}
    (h : σ ^ i • μ = μ) : σ • μ = μ := by
  have hc : Nat.Coprime i p := (Nat.coprime_of_lt_prime (by omega) hip hp.out).symm
  obtain ⟨b, -, hb⟩ := Nat.exists_mul_mod_eq_one_of_coprime hc hp.out.one_lt
  have h1 : (σ ^ i) ^ b = σ := by
    rw [← pow_mul, ← pow_mod_orderOf, hσ, hb, pow_one]
  have h2 := (stabilizer (E ≃ₐ[k] E) μ).pow_mem h b
  rwa [h1] at h2

omit hq hν in
include hσ in
theorem exists_pow_of_zpowers {τ : E ≃ₐ[k] E} (h : τ ∈ Subgroup.zpowers σ) :
    ∃ i < p, σ ^ i = τ := by
  obtain ⟨n, rfl⟩ := h
  have hp0 : (0 : ℤ) < p := by exact_mod_cast hp.out.pos
  refine ⟨(n % p).toNat, ?_, ?_⟩
  · have := Int.emod_lt_of_pos n hp0
    have := Int.emod_nonneg n hp0.ne'
    omega
  · change σ ^ (n % p).toNat = σ ^ n
    rw [← zpow_natCast, Int.toNat_of_nonneg (Int.emod_nonneg n hp0.ne'), ← hσ, zpow_mod_orderOf]

omit hq hν in
include hσ in
theorem card_stabilizer_of_not_fix {μ : curvePoints k E} (h : σ • μ ≠ μ) :
    Nat.card (stabilizer (Subgroup.zpowers σ) μ) = 1 := by
  have : stabilizer (Subgroup.zpowers σ) μ = ⊥ := by
    rw [eq_bot_iff]
    rintro ⟨τ, hτ⟩ h1
    obtain ⟨i, hi, rfl⟩ := exists_pow_of_zpowers hσ hτ
    rcases Nat.eq_zero_or_pos i with rfl | h0
    · exact Subtype.ext (pow_zero σ)
    · exact (h (fix_of_pow hσ h0 hi h1)).elim
  rw [this, Subgroup.card_bot]

include hσ hq hν

/-- The orbit of a point is equivalent to `p ν₀`. -/
theorem orbit_equiv (μ : curvePoints k E) :
    ∑ i ∈ Finset.range p, Finsupp.single (σ ^ i • μ) (1 : ℤ) - Finsupp.single ν₀ (p : ℤ) ∈
      principal k E := by
  by_cases hμ : μ = ν₀
  · have h1 : ∀ i : ℕ, σ ^ i • ν₀ = ν₀ := fun i => (stabilizer (E ≃ₐ[k] E) ν₀).pow_mem hν i
    have : ∑ i ∈ Finset.range p, Finsupp.single (σ ^ i • μ) (1 : ℤ) =
        Finsupp.single ν₀ (p : ℤ) := by
      simp only [hμ, h1, Finset.sum_const, Finset.card_range, Finsupp.smul_single, nsmul_eq_mul,
        mul_one]
    rw [this, sub_self]
    exact zero_mem _
  obtain ⟨x, y, P, m⟩ := exists_cyclicModel hσ hq hν (ζ := 1) (one_pow p)
  obtain ⟨c, hc⟩ := m.exists_value hμ
  have hx := m.sub_ne_zero c
  refine ⟨x - algebraMap k E c, hx, fun ν => ?_⟩
  have hsum : (∑ i ∈ Finset.range p, Finsupp.single (σ ^ i • μ) (1 : ℤ) -
      Finsupp.single ν₀ (p : ℤ)) ν =
      ∑ i ∈ Finset.range p, Finsupp.single (σ ^ i • μ) (1 : ℤ) ν - Finsupp.single ν₀ (p : ℤ) ν := by
    rw [Finsupp.sub_apply, Finsupp.finset_sum_apply]
  rw [hsum]
  have hfix : ∀ i : ℕ, (σ ^ i • μ).1 (x - algebraMap k E c) = μ.1 (x - algebraMap k E c) := by
    intro i
    induction i with
    | zero => rw [pow_zero, one_smul]
    | succ i ih =>
      rw [pow_succ', mul_smul, ← ih]
      conv_lhs => rw [← m.fix_sub c]
      exact smul_apply_apply σ _ _
  by_cases h0 : ν = ν₀
  · subst h0
    rw [m.ord_sub_base c, Finsupp.single_eq_same, Finset.sum_eq_zero, zero_sub]
    intro i _
    refine Finsupp.single_eq_of_ne fun h => hμ ?_
    have h1 := (stabilizer (E ≃ₐ[k] E) ν).inv_mem ((stabilizer (E ≃ₐ[k] E) ν).pow_mem hν i)
    have h2 : (σ ^ i)⁻¹ • ν = ν := h1
    exact (eq_inv_smul_iff.2 h.symm).trans h2
  rw [Finsupp.single_eq_of_ne h0, sub_zero]
  have hge : 0 ≤ ν.1 (x - algebraMap k E c) := (Near.sub ν.2.1 (.inr (m.nonneg ν h0))
    (Near.const ν.2.1 ν.2.2.2 c)).resolve_left hx
  by_cases h1 : Near ν.1 1 (x - algebraMap k E c)
  · obtain ⟨h2, h3⟩ := m.orbit_of_value hσ hq h1 hc
    by_cases h4 : σ • ν = ν
    · have h5 : μ = ν := m.eq_of_value hσ hq h4 h1 hc
      have h6 : ∀ i : ℕ, σ ^ i • ν = ν := fun i => (stabilizer (E ≃ₐ[k] E) ν).pow_mem h4 i
      simp only [h5, h6, Finsupp.single_eq_same, Finset.sum_const, Finset.card_range,
        nsmul_eq_mul, mul_one]
      exact m.ord_sub_self hσ hq h4 h1
    · rw [card_stabilizer_of_not_fix hσ h4] at h3
      have h5 : ν.1 (x - algebraMap k E c) = 1 := Int.eq_one_of_dvd_one hge (by exact_mod_cast h3)
      obtain ⟨⟨τ, hτ⟩, h6⟩ := mem_orbit_symm.1 h2
      obtain ⟨i, hi, rfl⟩ := exists_pow_of_zpowers hσ hτ
      have h7 : σ ^ i • μ = ν := h6
      rw [h5, Finset.sum_eq_single i, h7, Finsupp.single_eq_same]
      · intro j hj hji
        refine Finsupp.single_eq_of_ne fun h8 => h4 ?_
        rw [Finset.mem_range] at hj
        have key : ∀ a b : ℕ, a < b → b < p → σ ^ a • μ = ν → σ ^ b • μ = ν → σ • ν = ν := by
          intro a b hab hb ha hb'
          refine fix_of_pow hσ (i := b - a) (by omega) (by omega) ?_
          rw [← ha, ← mul_smul, ← pow_add, Nat.sub_add_cancel hab.le, hb', ha]
        rcases lt_or_gt_of_ne hji with h9 | h9
        · exact key j i h9 hi h8.symm h7
        · exact key i j h9 hj h7 h8.symm
      · intro h; exact (h (Finset.mem_range.2 hi)).elim
  · have h2 : ν.1 (x - algebraMap k E c) = 0 := by
      by_contra h3
      exact h1 (.inr (by omega))
    rw [h2, Finset.sum_eq_zero]
    intro i _
    refine Finsupp.single_eq_of_ne fun h => h1 (.inr ?_)
    rw [h, hfix]
    exact hc.resolve_left hx

/-- **`p` times an invariant class is a multiple of the class of `ν₀`.** -/
theorem pow_mul_equiv {D : curvePoints k E →₀ ℤ} (hD : σ ∈ classStabilizer D) :
    ∃ n : ℤ, (p : ℤ) • D - Finsupp.single ν₀ n ∈ principal k E := by
  have h1 : ∃ n : ℤ, ∑ i ∈ Finset.range p, move (σ ^ i) D - Finsupp.single ν₀ n ∈
      principal k E := by
    clear hD
    induction D using Finsupp.induction_linear with
    | zero => exact ⟨0, by simp [zero_mem]⟩
    | add D D' h h' =>
      obtain ⟨n, h⟩ := h
      obtain ⟨n', h'⟩ := h'
      refine ⟨n + n', ?_⟩
      have := add_mem h h'
      rw [Finsupp.single_add]
      simp only [map_add, Finset.sum_add_distrib]
      convert this using 1
      abel
    | single μ n =>
      refine ⟨n * p, ?_⟩
      have := (principal k E).zsmul_mem (orbit_equiv hσ hq hν μ) n
      rw [smul_sub, Finset.smul_sum, Finsupp.smul_single, smul_eq_mul] at this
      simpa only [move_single, Finsupp.smul_single, smul_eq_mul, mul_one] using this
  obtain ⟨n, h1⟩ := h1
  refine ⟨n, ?_⟩
  have h2 : ∑ i ∈ Finset.range p, (move (σ ^ i) D - D) ∈ principal k E :=
    sum_mem fun i _ => (classStabilizer D).pow_mem hD i
  rw [Finset.sum_sub_distrib, Finset.sum_const, Finset.card_range] at h2
  have h3 := sub_mem h1 h2
  rw [natCast_zsmul]
  convert h3 using 1
  abel

omit hσ hq hν in
/-- A nonzero multiple of one point is not the divisor of a function. -/
theorem single_mem_principal {n : ℤ} (h : Finsupp.single ν₀ n ∈ principal k E) : n = 0 := by
  have key : ∀ n : ℤ, 0 ≤ n → Finsupp.single ν₀ n ∈ principal k E → n = 0 := by
    rintro n hn ⟨f, hf, h⟩
    obtain ⟨c, rfl⟩ := exists_eq_const (k := k) (f := f) fun ν => by
      rw [h]
      by_cases h0 : ν = ν₀
      · rw [h0, Finsupp.single_eq_same]; exact hn
      · rw [Finsupp.single_eq_of_ne h0]
    have h1 := h ν₀
    rw [Finsupp.single_eq_same] at h1
    rw [← h1]
    exact ν₀.2.2.2 c fun h0 => hf (by rw [h0, map_zero])
  rcases le_total 0 n with h0 | h0
  · exact key n h0 h
  · have := key (-n) (by omega) (by rw [Finsupp.single_neg]; exact neg_mem h)
    omega

/-- **An invariant class killed by 2 is zero**, when `p` is odd. -/
theorem mem_principal_of_two (hp2 : p ≠ 2) {D : curvePoints k E →₀ ℤ}
    (hD : σ ∈ classStabilizer D) (h2 : (2 : ℤ) • D ∈ principal k E) : D ∈ principal k E := by
  obtain ⟨n, h1⟩ := pow_mul_equiv hσ hq hν hD
  obtain ⟨j, hj⟩ := hp.out.odd_of_ne_two hp2
  have h3 : D - Finsupp.single ν₀ n ∈ principal k E := by
    have := sub_mem h1 ((principal k E).zsmul_mem h2 j)
    convert this using 1
    rw [hj, smul_smul]
    push_cast
    module
  have h4 : Finsupp.single ν₀ (2 * n) ∈ principal k E := by
    have := sub_mem h2 ((principal k E).zsmul_mem h3 2)
    convert this using 1
    rw [smul_sub, Finsupp.smul_single, smul_eq_mul, sub_sub_cancel]
  have h5 : n = 0 := by
    have := single_mem_principal h4
    omega
  rwa [h5, Finsupp.single_zero, sub_zero] at h3

end field

end RiemannRoch
