import QOU.MathlibExt.RiemannHurwitz.InvariantTorsion
import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.LinearIndependent.Defs

/-!
# The number of 2-torsion classes on a double cover of a line

This is the count for `InvariantTorsion.lean`: if the branch points form `m + 2` orbits, then at most `2 ^ m` classes killed by 2 are
invariant under the subgroup `C` (`ncard_invariant_torsion_le`).
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain MulAction

namespace RiemannRoch

/-- Combinations of `m + 2` elements of order 2, when the first and the sum are zero. -/
theorem ncard_combinations_le {M : Type*} [AddCommGroup M] {m : ℕ} (t : Fin (m + 2) → M) (h2 : ∀ i, (2 : ℤ) • t i = 0) (h0 : t 0 = 0)
    (hs : ∑ i, t i = 0) {S : Set M} (hS : ∀ x ∈ S, ∃ b : Fin (m + 2) → ℤ, x = ∑ i, b i • t i) :
    S.Finite ∧ S.ncard ≤ 2 ^ m := by
  let e : (Fin m → ZMod 2) → M := fun v => ∑ i, ((v i).val : ℤ) • t i.succ.succ
  have hval : ∀ (c : ℤ) i, (((c : ZMod 2).val : ℕ) : ℤ) • t i = c • t i := fun c i => by
    rw [ZMod.val_intCast]
    conv_rhs => rw [← Int.emod_add_mul_ediv c 2, add_smul, mul_comm, mul_smul, h2, smul_zero, add_zero]
    rfl
  have h1 : S ⊆ Set.range e := fun x hx => by
    obtain ⟨b, rfl⟩ := hS x hx
    refine ⟨fun i => ((b i.succ.succ - b 1 : ℤ) : ZMod 2), ?_⟩
    simp only [e, hval, sub_smul, Finset.sum_sub_distrib]
    rw [← Finset.smul_sum]
    rw [Fin.sum_univ_succ, Fin.sum_univ_succ, h0, zero_add] at hs
    rw [Fin.sum_univ_succ, Fin.sum_univ_succ, h0, smul_zero, zero_add, ← neg_eq_of_add_eq_zero_right hs]
    change _ = b 1 • t 1 + _
    change _ - b 1 • -t 1 = _
    rw [smul_neg, sub_neg_eq_add, add_comm]
  refine ⟨(Set.finite_range e).subset h1, (Set.ncard_le_ncard h1 (Set.finite_range e)).trans ?_⟩
  rw [← Set.image_univ]
  refine (Set.ncard_image_le Set.finite_univ).trans ?_
  rw [Set.ncard_univ, Nat.card_eq_fintype_card, Fintype.card_fun, ZMod.card, Fintype.card_fin]

theorem odd_smul_of_two {M : Type*} [AddCommGroup M] {x : M} (h : (2 : ℤ) • x = 0) (j : ℤ) : (2 * j + 1) • x = x := by
  rw [add_smul, one_smul, mul_comm, mul_smul, h, smul_zero, zero_add]

theorem add_zero_smul' {M : Type*} [AddCommGroup M] (x y : M) {n : ℤ} (h : n = 0) : x + n • y = x := by
  rw [h, zero_smul, add_zero]

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E] {H C : Subgroup (E ≃ₐ[k] E)} [Fintype H] [Fintype C]
  [IsAlgClosed k] [CharZero k] [Algebra k[X] E]
  [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
  [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E] {g : ℕ}

/-- Half the divisor of an invariant function is admissible. -/
theorem admissible_of_two_mul (hC : IsHalf H C) (hq : IsQuotientGenus k H g 0) {fn : E} (hq0 : fn ≠ 0) (hqH : ∀ σ ∈ H, σ fn = fn)
    {A : curvePoints k E →₀ ℤ} (hA : ∀ ν, 2 * A ν = ν.1 fn) : Admissible H C A := by
  refine ⟨fun σ hσ => Finsupp.ext fun ν => ?_, fun ν => ?_⟩
  · have h1 : (σ⁻¹ • ν).1 fn = ν.1 fn := ord_eq_of_mem_orbit hqH ⟨⟨σ⁻¹, H.inv_mem hσ⟩, rfl⟩
    have h2 := hA ν
    have h3 := hA (σ⁻¹ • ν)
    rw [move_apply]
    omega
  · have h1 : (Nat.card (stabilizer C ν) : ℤ) ∣ 2 * A ν := by
      rw [hA]
      exact (Int.natCast_dvd_natCast.2 (card_stabilizer_dvd hC ν)).trans (card_stabilizer_dvd_ord hq hqH hq0 ν)
    refine IsCoprime.dvd_of_dvd_mul_left ?_ h1
    exact Nat.isCoprime_iff_coprime.2 (Nat.coprime_two_right.2 (odd_card_stabilizer hC ν))

/-- **A function that changes its sign has odd order at a branch point.** -/
theorem odd_ord_of_anti (hC : IsHalf H C) (hq : IsQuotientGenus k H g 0) {y : E} (hy0 : y ≠ 0)
    (hyH : ∀ σ ∈ H, σ ∉ C → σ y = -y) {ν : curvePoints k E} (hν : IsBranch H C ν) : ¬ (2 * (Nat.card (stabilizer C ν) : ℤ)) ∣ ν.1 y := by
  rintro ⟨j, hj⟩
  obtain ⟨s, hs, hsC, hsν⟩ := hν
  obtain ⟨x, hx, hxH, hx0, -, -⟩ := hq.line rfl ν
  have hx1 : x ≠ 0 := fun h => hx (h ▸ isAlgebraic_zero)
  -- an invariant function with the order of `y`, up to the sign
  have hg0 : x ^ j ≠ 0 := zpow_ne_zero _ hx1
  have hgH : s (x ^ j) = x ^ j := by rw [map_zpow₀, hxH s hs]
  have h0 : ν.1 (y * x ^ j) = 0 := by
    rw [ν.2.1.mul _ _ hy0 hg0, ν.2.1.zpow hx1, hx0, hC.card_stabilizer_branch ⟨s, hs, hsC, hsν⟩, hj]
    push_cast
    ring
  have hf0 : y * x ^ j ≠ 0 := mul_ne_zero hy0 hg0
  obtain ⟨c, hc⟩ := exists_value_of_nonneg (k := k) ν (y * x ^ j) (.inr h0.ge)
  have h1 : s (y * x ^ j) = -(y * x ^ j) := by rw [map_mul, hyH s hs hsC, hgH, neg_mul]
  have h2 : Near ν.1 1 (-(y * x ^ j) - algebraMap k E c) := by
    have h3 : ν.1 (s (y * x ^ j - algebraMap k E c)) = ν.1 (y * x ^ j - algebraMap k E c) := by
      have h4 : (s • ν).1 (s (y * x ^ j - algebraMap k E c)) = ν.1 (y * x ^ j - algebraMap k E c) :=
        smul_apply_apply s ν _
      rwa [hsν] at h4
    rw [map_sub, s.commutes, h1] at h3
    rcases hc with h | h
    · left
      have h4 := congrArg s h
      rwa [map_sub, s.commutes, h1, map_zero] at h4
    · exact .inr (h3 ▸ h)
  have h3 := Near.add ν.2.1 h2 hc
  have h4 : -(y * x ^ j) - algebraMap k E c + (y * x ^ j - algebraMap k E c) = algebraMap k E (-(2 * c)) := by
    rw [map_neg, map_mul, map_ofNat]; ring
  rw [h4] at h3
  have h5 := Near.const_eq_zero ν.2.1 ν.2.2.2 h3
  have h6 : c = 0 := by simpa using h5
  rw [h6, map_zero, sub_zero] at hc
  have := hc.resolve_left hf0
  omega

omit [IsAlgClosed k] [CharZero k] [Algebra k[X] E] [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
  [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E] [Algebra.IsSeparable (RatFunc k) E] in
theorem IsHalf.sum_mul_left (hC : IsHalf H C) {M : Type*} [AddCommGroup M] {s t : E ≃ₐ[k] E} (hs : s ∈ H) (hsC : s ∉ C) (ht : t ∈ H)
    (htC : t ∉ C) (φ : (E ≃ₐ[k] E) → M) : ∑ c : C, φ (t * c) = ∑ c : C, φ (c * s) := by
  have h1 := hC.sum_left ht htC φ
  rw [hC.sum_right hs hsC φ] at h1
  exact (add_left_cancel h1).symm

omit [IsAlgClosed k] [CharZero k] [Algebra k[X] E] [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
  [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E] [Algebra.IsSeparable (RatFunc k) E] in
/-- There is a function that `C` leaves invariant and the other elements of `H` multiply by `-1`. -/
theorem IsHalf.exists_anti (hC : IsHalf H C) {s : E ≃ₐ[k] E} (hs : s ∈ H) (hsC : s ∉ C) :
    ∃ y : E, y ≠ 0 ∧ (∀ σ ∈ C, σ y = y) ∧ ∀ σ ∈ H, σ ∉ C → σ y = -y := by
  let e : C ⊕ C → (E →* E) := Sum.elim (fun c => ((c.1 : E ≃ₐ[k] E) : E →* E)) fun c => ((c.1 * s : E ≃ₐ[k] E) : E →* E)
  have he : Function.Injective e := by
    have key : ∀ a b : E ≃ₐ[k] E, (a : E →* E) = (b : E →* E) → a = b := fun a b h =>
      AlgEquiv.ext fun x => DFunLike.congr_fun h x
    rintro (a | a) (b | b) h <;> have h := key _ _ h
    · exact congrArg Sum.inl (Subtype.ext h)
    · exact (hsC ((C.mul_mem_cancel_left b.2).1 (h ▸ a.2))).elim
    · exact (hsC ((C.mul_mem_cancel_left a.2).1 (h ▸ b.2))).elim
    · exact congrArg Sum.inr (Subtype.ext (mul_right_cancel h))
  have hli := (linearIndependent_monoidHom E E).comp e he
  let y : E → E := fun f => ∑ c : C, c.1 f - ∑ c : C, (c.1 * s) f
  obtain ⟨f, hf⟩ : ∃ f, y f ≠ 0 := by
    by_contra h
    push_neg at h
    have h1 := Fintype.linearIndependent_iff.1 hli (Sum.elim (fun _ => 1) fun _ => -1) (funext fun f => by
      rw [Finset.sum_apply, Fintype.sum_sum_type]
      have := h f
      simp only [Pi.smul_apply, Function.comp_apply, Sum.elim_inl, Sum.elim_inr, one_smul, neg_smul, Finset.sum_neg_distrib,
        Pi.zero_apply]
      rwa [← sub_eq_add_neg]) (Sum.inl 1)
    exact one_ne_zero h1
  refine ⟨y f, hf, fun σ hσ => ?_, fun σ hσ hσC => ?_⟩
  · have key : ∀ φ : (E ≃ₐ[k] E) → E, ∑ c : C, φ (σ * c) = ∑ c : C, φ c := fun φ =>
      Equiv.sum_comp (Equiv.mulLeft (⟨σ, hσ⟩ : C)) fun c : C => φ c
    have h1 := key fun g => g f
    have h2 := key fun g => (g * s) f
    simp only [y, map_sub, map_sum]
    exact congrArg₂ _ h1 h2
  · have h1 := hC.sum_mul_left hs hsC hσ hσC fun g => g f
    have h2 := hC.sum_mul_left hs hsC hσ hσC fun g => (g * s) f
    have hss : s * s ∈ C := hC.mul_mem _ hs _ hs hsC hsC
    have h3 : ∑ c : C, (c.1 * s * s) f = ∑ c : C, c.1 f :=
      (Finset.sum_congr rfl fun c _ => by rw [mul_assoc]; rfl).trans
        (Equiv.sum_comp (Equiv.mulRight (⟨s * s, hss⟩ : C)) fun c : C => c.1 f)
    simp only [y, map_sub, map_sum, neg_sub]
    exact congrArg₂ _ h1 (h2.trans h3)

/-- **Hilbert's Theorem 90** for a square: if `F` is invariant under `C` and `F * s F = r ^ 2` with `r` invariant under `H`, then `F` is a square times
a function that is invariant under `H`. -/
theorem IsHalf.exists_invariant (hC : IsHalf H C) {s : E ≃ₐ[k] E} (hs : s ∈ H) (hsC : s ∉ C) {F r : E} (hr0 : r ≠ 0)
    (hF : ∀ σ ∈ C, σ F = F) (hr : ∀ σ ∈ H, σ r = r) (h : F * s F = r ^ 2) :
    ∃ fn e : E, fn ≠ 0 ∧ e ≠ 0 ∧ (∀ σ ∈ H, σ fn = fn) ∧ F * e ^ 2 = fn := by
  by_cases h1 : F = -r
  · exact ⟨-r, 1, neg_ne_zero.2 hr0, one_ne_zero, fun σ hσ => by rw [map_neg, hr σ hσ], by rw [h1]; ring⟩
  have h0 : F + r ≠ 0 := fun h => h1 (eq_neg_of_add_eq_zero_left h)
  have hss : ∀ {x : E}, (∀ σ ∈ C, σ x = x) → s (s x) = x := fun {x} hx => hx (s * s) (hC.mul_mem _ hs _ hs hsC hsC)
  have hinv : ∀ {x : E}, (∀ σ ∈ C, σ x = x) → s x = x → ∀ σ ∈ H, σ x = x := fun {x} hx hsx σ hσ => by
    by_cases hc : σ ∈ C
    · exact hx σ hc
    · have h2 := hx _ (hC.mul_mem _ (H.inv_mem hs) _ hσ (fun h => hsC (inv_mem_iff.1 h)) hc)
      have h3 : σ x = s ((s⁻¹ * σ) x) := by rw [← AlgEquiv.mul_apply, mul_inv_cancel_left]
      rw [h3, h2, hsx]
  have hG : ∀ σ ∈ C, σ (F + r) = F + r := fun σ hσ => by rw [map_add, hF σ hσ, hr σ (hC.le hσ)]
  have hsG0 : s (F + r) ≠ 0 := (_root_.map_ne_zero s).2 h0
  have hsG : ∀ σ ∈ C, σ (s (F + r)) = s (F + r) := fun σ hσ => by
    have h2 := hG _ (hC.conj_mem hs hsC hσ)
    have h3 : σ (s (F + r)) = s ((s⁻¹ * (σ * s)) (F + r)) := by
      rw [← AlgEquiv.mul_apply, ← AlgEquiv.mul_apply, mul_inv_cancel_left]
    rw [h3, h2]
  have hsr := hr s hs
  -- `F * s (F + r) = r * (F + r)`
  have h2 : F * s (F + r) = r * (F + r) := by rw [map_add, hsr, mul_add, h]; ring
  refine ⟨r * (F + r) * s (F + r), s (F + r), mul_ne_zero (mul_ne_zero hr0 h0) hsG0, hsG0, hinv (fun σ hσ => ?_) ?_, ?_⟩
  · rw [map_mul, map_mul, hG σ hσ, hsG σ hσ, hr σ (hC.le hσ)]
  · rw [map_mul, map_mul, hsr, hss hG]; ring
  · rw [← h2]; ring

/-- **A class killed by 2 that `C` leaves invariant is half the divisor of an invariant function.** -/
theorem exists_half (hC : IsHalf H C) (hq : IsQuotientGenus k H g 0) {s : E ≃ₐ[k] E} (hs : s ∈ H) (hsC : s ∉ C) {x : DivCl k E}
    (h2 : (2 : ℤ) • x = 0) (hx : ∀ σ ∈ C, σ • x = x) :
    ∃ (A : curvePoints k E →₀ ℤ) (fn : E), divCl A = x ∧ fn ≠ 0 ∧ (∀ σ ∈ H, σ fn = fn) ∧ ∀ ν, 2 * A ν = ν.1 fn := by
  obtain ⟨D, rfl⟩ := QuotientAddGroup.mk_surjective x
  obtain ⟨f, hf0, hf⟩ : (2 : ℤ) • D ∈ principal k E := divCl_eq_zero.1 h2
  have hf : ∀ ν : curvePoints k E, ν.1 f = 2 * D ν := fun ν => by rw [hf, Finsupp.smul_apply, smul_eq_mul]
  let B : curvePoints k E →₀ ℤ := ∑ c : C, move c.1 D
  let F : E := ∏ c : C, c.1 f
  have hc0 : ∀ c : C, c.1 f ≠ 0 := fun c => (_root_.map_ne_zero _).2 hf0
  have hF0 : F ≠ 0 := Finset.prod_ne_zero_iff.2 fun c _ => hc0 c
  have hmove : ∀ (σ : E ≃ₐ[k] E) (ν : curvePoints k E), ν.1 (σ f) = 2 * move σ D ν := fun σ ν => by
    rw [move_apply, ← hf]
    change _ = ν.1 ((σ⁻¹).symm f)
    rfl
  have hF : ∀ ν : curvePoints k E, ν.1 F = 2 * B ν := fun ν => by
    have h3 : ∀ t : Finset C, ν.1 (∏ c ∈ t, c.1 f) = ∑ c ∈ t, 2 * move c.1 D ν := fun t => by
      induction t using Finset.cons_induction with
      | empty => rw [Finset.prod_empty, Finset.sum_empty, ν.2.1.one]
      | cons a t ha ih =>
        rw [Finset.prod_cons, Finset.sum_cons, ν.2.1.mul _ _ (hc0 a) (Finset.prod_ne_zero_iff.2 fun c _ => hc0 c), ih, hmove]
    rw [h3, ← Finset.mul_sum, Finsupp.finset_sum_apply]
  have hFC : ∀ σ ∈ C, σ F = F := fun σ hσ => by
    rw [map_prod]
    exact Equiv.prod_comp (Equiv.mulLeft (⟨σ, hσ⟩ : C)) fun c : C => c.1 f
  -- the class of `B`
  have hB : divCl B = divCl D := by
    have h3 : divCl B = ∑ c : C, c.1 • divCl D := map_sum (QuotientAddGroup.mk' (principal k E)) _ _
    rw [h3, Finset.sum_congr rfl fun c _ => hx c.1 c.2, Finset.sum_const, Finset.card_univ, ← Nat.card_eq_fintype_card]
    obtain ⟨j, hj⟩ := hC.odd
    have h4 : (2 : ℕ) • divCl D = 0 := by rw [← h2]; exact (natCast_zsmul _ 2).symm
    rw [hj, add_smul, one_smul, mul_comm, mul_smul, h4, smul_zero, zero_add]
  -- the square
  obtain ⟨r, hr0, hrH, hr⟩ := sum_move_mem hq (degree_eq_zero two_ne_zero (divCl_eq_zero.1 h2))
  have hsF0 : s F ≠ 0 := (_root_.map_ne_zero s).2 hF0
  have hsF : ∀ ν : curvePoints k E, ν.1 (F * s F) = 2 * ν.1 r := fun ν => by
    have h3 : ν.1 (s F) = 2 * B (s⁻¹ • ν) := by
      rw [← hF]
      change _ = ν.1 ((s⁻¹).symm F)
      rfl
    have h4 : (∑ h : H, move h.1 D) ν = B ν + B (s⁻¹ • ν) := by
      rw [hC.sum_left hs hsC fun σ => move σ D, Finsupp.add_apply, ← move_apply]
      simp only [move_mul]
      rw [← map_sum]
    rw [ν.2.1.mul _ _ hF0 hsF0, hF, h3, hr, h4]
    ring
  obtain ⟨κ, hκ⟩ := exists_eq_const (k := k) (f := F * s F / r ^ 2) fun ν => by
    rw [ord_div ν (mul_ne_zero hF0 hsF0) (pow_ne_zero 2 hr0), hsF, ν.2.1.pow hr0]
    simp
  obtain ⟨l, hl⟩ := IsAlgClosed.exists_pow_nat_eq κ (n := 2) (by norm_num)
  have hκ0 : algebraMap k E κ ≠ 0 := hκ ▸ div_ne_zero (mul_ne_zero hF0 hsF0) (pow_ne_zero 2 hr0)
  have hl0 : algebraMap k E l ≠ 0 := fun h => hκ0 (by rw [← hl, map_pow, h]; ring)
  have h5 : F * s F = (algebraMap k E l * r) ^ 2 := by
    rw [mul_pow, ← map_pow, hl, ← hκ, div_mul_cancel₀ _ (pow_ne_zero 2 hr0)]
  obtain ⟨fn, e, hq0, he0, hqH, hqe⟩ := hC.exists_invariant hs hsC (mul_ne_zero hl0 hr0) hFC
    (fun σ hσ => by rw [map_mul, σ.commutes, hrH σ hσ]) h5
  obtain ⟨L, hL, -⟩ := exists_div (k := k) he0
  refine ⟨B + L, fn, ?_, hq0, hqH, fun ν => ?_⟩
  · refine Eq.trans (divCl_eq_iff.2 ?_) hB
    rw [add_sub_cancel_left]
    exact ⟨e, he0, fun ν => (hL ν).symm⟩
  · rw [← hqe, ν.2.1.mul _ _ hF0 (pow_ne_zero 2 he0), ν.2.1.pow he0, hF, Finsupp.add_apply, hL]
    push_cast; ring

variable {m : ℕ} {P : Fin (m + 2) → curvePoints k E}

/-- **The 2-torsion classes on a double cover of a line.** Let the branch points form `m + 2` orbits of `H`. Then at most `2 ^ m` classes killed by 2
are invariant under `C`. -/
theorem ncard_invariant_torsion_le (hC : IsHalf H C) (hq : IsQuotientGenus k H g 0) (hP : ∀ i, IsBranch H C (P i))
    (hall : ∀ ν, IsBranch H C ν → ∃ i, ν ∈ orbit H (P i)) (hinj : ∀ i j, P i ∈ orbit H (P j) → i = j) :
    {x : DivCl k E | (2 : ℤ) • x = 0 ∧ ∀ σ ∈ C, σ • x = x}.Finite ∧
      {x : DivCl k E | (2 : ℤ) • x = 0 ∧ ∀ σ ∈ C, σ • x = x}.ncard ≤ 2 ^ m := by
  obtain ⟨s, hs, hsC, -⟩ := hP 0
  let t : Fin (m + 2) → DivCl k E := fun i => divCl (orb C (P i) - orb C (P 0))
  -- half the divisor of an invariant function is a combination of the `t i`
  have key : ∀ {fn : E} {A : curvePoints k E →₀ ℤ}, fn ≠ 0 → (∀ σ ∈ H, σ fn = fn) → (∀ ν, 2 * A ν = ν.1 fn) →
      ∃ b : Fin (m + 2) → ℤ, divCl A = ∑ i, b i • t i ∧ ∀ i, A (P i) = b i * Nat.card (stabilizer C (P i)) := by
    intro fn A hq0 hqH hA
    obtain ⟨b, n, h1, h2, h3⟩ := exists_combination hC hq hP hall hinj (admissible_of_two_mul hC hq hq0 hqH hA)
    have h4 : (A.sum fun _ n => n) = 0 := degree_eq_zero (k := k) two_ne_zero
      ⟨fn, hq0, fun ν => by rw [← hA, Finsupp.smul_apply, smul_eq_mul]⟩
    have h5 : n = 0 := by
      rw [h4] at h2
      exact (mul_eq_zero.1 h2.symm).resolve_right (by exact_mod_cast (Nat.card_pos (α := C)).ne')
    refine ⟨b, ?_, h3⟩
    exact h1.trans (add_zero_smul' _ _ h5)
  have ht2 : ∀ i, (2 : ℤ) • t i = 0 := fun i => by
    refine divCl_eq_zero.2 ?_
    change (2 : ℤ) • (orb C (P i) - orb C (P 0)) ∈ _
    rw [smul_sub, ← (hP i).orb_eq hC, ← (hP 0).orb_eq hC]
    exact invariantPrincipal_le (orbit_sub_orbit hq _ _)
  refine ncard_combinations_le t ht2 (by simp [t]) ?_ fun x hx => ?_
  · -- the sum of the `t i` is zero
    obtain ⟨y, hy0, hyC, hyH⟩ := hC.exists_anti hs hsC
    obtain ⟨A, hA, -⟩ := exists_div (k := k) hy0
    have h1 : ∀ σ ∈ H, σ (y ^ 2) = y ^ 2 := fun σ hσ => by
      by_cases hc : σ ∈ C
      · rw [map_pow, hyC σ hc]
      · rw [map_pow, hyH σ hσ hc, neg_sq]
    obtain ⟨b, h2, h3⟩ := key (pow_ne_zero 2 hy0) h1 (A := A) fun ν => by rw [ν.2.1.pow hy0, hA]; rfl
    have h4 : divCl A = 0 := divCl_eq_zero.2 ⟨y, hy0, fun ν => (hA ν).symm⟩
    rw [← h4, h2]
    refine Finset.sum_congr rfl fun i _ => ?_
    have h5 : ¬ (2 : ℤ) ∣ b i := fun ⟨j, hj⟩ => odd_ord_of_anti hC hq hy0 hyH (hP i) ⟨j, by rw [← hA, h3, hj]; ring⟩
    obtain ⟨j, hj⟩ := Int.not_even_iff_odd.1 fun h => h5 h.two_dvd
    rw [hj]
    exact (odd_smul_of_two (ht2 i) j).symm
  · obtain ⟨A, fn, rfl, hq0, hqH, hA⟩ := exists_half hC hq hs hsC hx.1 hx.2
    obtain ⟨b, h1, -⟩ := key hq0 hqH hA
    exact ⟨b, h1⟩

end RiemannRoch
