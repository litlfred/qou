import QOU.MathlibExt.Plucker.DivDx
import QOU.MathlibExt.RiemannHurwitz.PointValues
import QOU.MathlibExt.RiemannHurwitz.QuarticCanonical

/-!
# The canonical divisor of the differential of a coordinate

`F / k(x)` is a function field over an algebraically closed field of characteristic zero.
`coordinate_divisor`: there is a divisor `δ` with `dim L(δ) = g` whose coefficient at a place `p` is
`ord_p (x - c) - 1` if `x` has the value `c` at `p`, and `ord_p x - 1` if `x` has a pole at `p`.
This is the divisor of the differential `dx`.

`exists_one_pole_of_point`: at every place there is a nonconstant function whose only pole is there.

## Why

A Weil differential of the line has a divisor `W₀` of degree `-2`. On the line, divisors of the same
degree are equivalent, so `W₀` is equivalent to `-2 ∞`. The cotrace to `F` of a differential with
divisor `W₀` has divisor `conorm W₀ + 𝔇`, and the different `𝔇` has the coefficient `e_p - 1` in
characteristic zero.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain Ideal

namespace RiemannRoch

section line

variable {k : Type*} [Field k]

/-- At a point of the line where `x` has the value `c`, the function `x - c` has order 1. -/
theorem ord_line_sub {ν : RatFunc k → ℤ} (h : IsNormVal ν)
    (hk : ∀ c : k, c ≠ 0 → ν (algebraMap k (RatFunc k) c) = 0) {c : k}
    (hc : Near ν 1 (RatFunc.X - algebraMap k (RatFunc k) c)) :
    ν (RatFunc.X - algebraMap k (RatFunc k) c) = 1 := by
  have ht : Transcendental k (RatFunc.X : RatFunc k) := RatFunc.transcendental_X
  have h0 : (RatFunc.X : RatFunc k) - algebraMap k (RatFunc k) c ≠ 0 := fun h0 =>
    ht (sub_eq_zero.1 h0 ▸ isAlgebraic_algebraMap c)
  have hae : ∀ p : k[X], aeval (RatFunc.X : RatFunc k) p = algebraMap k[X] (RatFunc k) p :=
    fun p => by rw [← RatFunc.algebraMap_X, aeval_algebraMap_apply, aeval_X_left_apply]
  have h1 := hc.resolve_left h0
  obtain ⟨y, hy, hy1⟩ := h.surj
  have hn : y.num ≠ 0 := RatFunc.num_ne_zero hy
  have hd := y.denom_ne_zero
  rw [← RatFunc.num_div_denom y, div_eq_mul_inv, h.mul _ _ (by simpa using hn)
    (inv_ne_zero (by simpa using hd)), h.inv (by simpa using hd), ← hae, ← hae,
    ord_aeval h hk ht hc hn, ord_aeval h hk ht hc hd, ← sub_eq_add_neg, ← sub_mul] at hy1
  rcases Int.eq_one_or_neg_one_of_mul_eq_one' hy1 with ⟨-, h⟩ | ⟨-, h⟩ <;> omega

end line

variable {k : Type*} [Field k] [IsAlgClosed k] [CharZero k]
  {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

/-- `L(δ)` has dimension `g` for the divisor `δ` of a cotrace. -/
theorem finrank_L_cotraceDiv {ω₀ : Module.Dual k (RatFunc k)}
    {W₀ : Divisor (chart₁ k (RatFunc k)) (chart₂ k (RatFunc k))} (hω₀ : ω₀ ≠ 0)
    (hW₀ : ∀ D, ω₀ ∈ Ω k (RatFunc k) D ↔ D ≤ W₀) :
    Module.finrank k (L k F (cotraceDiv k F W₀)) = genus k F := by
  have hk := closed_of_isAlgClosed' (k := k) (F := F)
  obtain ⟨P₀⟩ := nonempty_place₁ k F
  obtain ⟨_, hH1, -⟩ := riemann k F (0 : Divisor (chart₁ k F) (chart₂ k F))
  have h := (LinearEquiv.ofBijective _ (toΩ_bijective _ (eulerChar_genus k F hk) (L_zero_eq k F hk)
    P₀ (cotrace_ne_zero (E := F) hω₀) (cotrace_canonical hW₀)
    (0 : Divisor (chart₁ k F) (chart₂ k F)))).finrank_eq
  rw [sub_zero, finrank_Ω] at h
  exact h

/-- The divisor of a cotrace has degree `2 g - 2`. -/
theorem deg_cotraceDiv' {ω₀ : Module.Dual k (RatFunc k)}
    {W₀ : Divisor (chart₁ k (RatFunc k)) (chart₂ k (RatFunc k))} (hω₀ : ω₀ ≠ 0)
    (hW₀ : ∀ D, ω₀ ∈ Ω k (RatFunc k) D ↔ D ≤ W₀) :
    deg k (cotraceDiv k F W₀) = 2 * genus k F - 2 := by
  have hk := closed_of_isAlgClosed' (k := k) (F := F)
  obtain ⟨P₀⟩ := nonempty_place₁ k F
  rw [deg_canonical _ (eulerChar_genus k F hk) (L_zero_eq k F hk) P₀
    (cotrace_ne_zero (E := F) hω₀) (cotrace_canonical hW₀)]
  ring

set_option maxHeartbeats 1000000 in
/-- **The coefficients of the cotrace divisor**: with `Q` the place of the line under `P` and `e`
the ramification index, `δ(P) = e (W(Q) + 1) - 1` for every `W`. -/
theorem exists_coefficients (P : Place (chart₁ k F) (chart₂ k F)) :
    ∃ (e : ℕ) (Q : Place (chart₁ k (RatFunc k)) (chart₂ k (RatFunc k))), 0 < e ∧
      (∀ r : RatFunc k, r ≠ 0 → pord P (algebraMap (RatFunc k) F r) = e * pord Q r) ∧
      ∀ W : Divisor (chart₁ k (RatFunc k)) (chart₂ k (RatFunc k)),
        dcoeff (cotraceDiv k F W) P = e * (dcoeff W Q + 1) - 1 := by
  rcases P with P | P
  · refine ⟨_, Sum.inl (below (chart₁ k (RatFunc k)) P), Nat.pos_of_ne_zero
      (Ideal.IsDedekindDomain.ramificationIdx_ne_zero_of_liesOver P.asIdeal
        (below (chart₁ k (RatFunc k)) P).ne_bot), fun r hr =>
      Plucker.ord_algebraMap (A := chart₁ k (RatFunc k)) (B := chart₁ k F) (RatFunc k) F P hr,
      fun W => ?_⟩
    have h1 : dcoeff (cotraceDiv k F W) (Sum.inl P) = conorm (B := chart₁ k F) W.1 P +
        divOfIdeal (differentIdeal (chart₁ k (RatFunc k)) (chart₁ k F)) P := rfl
    rw [h1, Plucker.conorm_apply, divOfIdeal_differentIdeal_charZero (k := k)
      (A := chart₁ k (RatFunc k)) (B := chart₁ k F) (RatFunc k) F P]
    change _ = _ * (W.1 (below (chart₁ k (RatFunc k)) P) + 1) - 1
    ring
  · refine ⟨_, Sum.inr (below (chart₂ k (RatFunc k)) P), Nat.pos_of_ne_zero
      (Ideal.IsDedekindDomain.ramificationIdx_ne_zero_of_liesOver P.asIdeal
        (below (chart₂ k (RatFunc k)) P).ne_bot), fun r hr =>
      Plucker.ord_algebraMap (A := chart₂ k (RatFunc k)) (B := chart₂ k F) (RatFunc k) F P hr,
      fun W => ?_⟩
    have h1 : dcoeff (cotraceDiv k F W) (Sum.inr P) = conorm (B := chart₂ k F) W.2 P +
        divOfIdeal (differentIdeal (chart₂ k (RatFunc k)) (chart₂ k F)) P := rfl
    rw [h1, Plucker.conorm_apply, divOfIdeal_differentIdeal_charZero (k := k)
      (A := chart₂ k (RatFunc k)) (B := chart₂ k F) (RatFunc k) F P]
    change _ = _ * (W.2 (below (chart₂ k (RatFunc k)) P) + 1) - 1
    ring

set_option maxHeartbeats 1000000 in
/-- **On the line, divisors of the same degree are equivalent.** -/
theorem exists_line_equiv {D D' : Divisor (chart₁ k (RatFunc k)) (chart₂ k (RatFunc k))}
    (h : deg k D = deg k D') :
      ∃ s : RatFunc k, s ≠ 0 ∧ ∀ Q, dcoeff D Q + pord Q s = dcoeff D' Q := by
  have hg0 : genus k (RatFunc k) = 0 :=
    (genus_of_surjective (K := k) (F := RatFunc k) fun y => ⟨y, rfl⟩).1
  obtain ⟨W, hRR, -, -⟩ := riemannRoch k (RatFunc k) (closed_of_isAlgClosed' (k := k))
  have hd : deg k (D - D') = 0 := by
    have := deg_add (k := k) (D - D') D'
    rw [sub_add_cancel] at this; omega
  have h1 := hRR (D - D')
  rw [hg0, hd] at h1
  haveI : FiniteDimensional k (L k (RatFunc k) (D - D')) := (riemann k (RatFunc k) _).1
  obtain ⟨s, hs, hs0⟩ := (Submodule.ne_bot_iff _).1
    (Submodule.one_le_finrank_iff.1 (show 1 ≤ Module.finrank k (L k (RatFunc k) (D - D')) by omega))
  refine ⟨s, hs0, fun Q => ?_⟩
  have h2 := congrArg (dcoeff · Q) (KleinFourQuartic.sub_pdiv_eq hs0 hs hd)
  simp only [Plucker.dcoeff_sub, Plucker.dcoeff_pdiv] at h2
  omega

set_option maxHeartbeats 1000000 in
/-- **The canonical divisor of `dx`**, with its degree. -/
theorem coordinate_divisor_deg : ∃ δ : Divisor (chart₁ k F) (chart₂ k F),
    deg k δ = 2 * genus k F - 2 ∧ Module.finrank k (L k F δ) = genus k F ∧
    (∀ (p : Place (chart₁ k F) (chart₂ k F)) (c : k),
      Near (pord p) 1 (algebraMap k[X] F X - algebraMap k F c) →
        dcoeff δ p = pord p (algebraMap k[X] F X - algebraMap k F c) - 1) ∧
    ∀ p : Place (chart₁ k F) (chart₂ k F), pord p (algebraMap k[X] F X) < 0 →
      dcoeff δ p = pord p (algebraMap k[X] F X) - 1 := by
  obtain ⟨ω₀, W₀, hω₀, hW₀, hd⟩ := exists_canonical_ratFunc (k := k)
  obtain ⟨w₀⟩ := nonempty_inftyPlace (k := k)
  set K := pointDiv k (RatFunc k) (Sum.inr w₀) (-2) with hK
  have hKd : deg k W₀ = deg k K := by rw [hd, hK, deg_pointDiv, placeDeg_eq_one]; norm_num
  have hKr : ∀ w, dcoeff K (Sum.inr w) = -2 := fun w => by
    rw [hK, pointDiv, dcoeff_divEquiv, inftyPlace_unique w w₀, Finsupp.single_eq_same]
  have hKl : ∀ v, dcoeff K (Sum.inl v) = 0 := fun v => by
    rw [hK, pointDiv, dcoeff_divEquiv, Finsupp.single_eq_of_ne (by simp)]
  obtain ⟨s, hs0, hs⟩ := exists_line_equiv hKd
  have hx : algebraMap k[X] F X = algebraMap (RatFunc k) F RatFunc.X := by
    rw [IsScalarTower.algebraMap_apply k[X] (RatFunc k) F, RatFunc.algebraMap_X]
  have hs1 : algebraMap (RatFunc k) F s ≠ 0 := (_root_.map_ne_zero _).2 hs0
  refine ⟨cotraceDiv k F K, and_assoc.1 ⟨?_, fun p c hc => ?_, fun p hp => ?_⟩⟩
  · have e1 : ∀ p, dcoeff (cotraceDiv k F K) p =
        dcoeff (cotraceDiv k F W₀ + pdiv (chart₁ k F) (chart₂ k F)
          (algebraMap (RatFunc k) F s)⁻¹) p := fun p => by
      obtain ⟨e, Q, -, h1, h2⟩ := exists_coefficients p
      rw [dcoeff_add' (cotraceDiv k F W₀) _ p, Plucker.dcoeff_pdiv, (isNormVal_pord p).inv hs1,
        h1 s hs0, h2, h2, ← hs Q]
      ring
    have e2 : cotraceDiv k F K = cotraceDiv k F W₀ + pdiv (chart₁ k F) (chart₂ k F)
          (algebraMap (RatFunc k) F s)⁻¹ :=
      le_antisymm (dcoeff_le.2 fun p => (e1 p).le) (dcoeff_le.2 fun p => (e1 p).ge)
    rw [e2, finrank_L_pdiv _ (inv_ne_zero hs1), finrank_L_cotraceDiv hω₀ hW₀, deg_add,
      deg_pdiv k F (inv_ne_zero hs1), deg_cotraceDiv' hω₀ hW₀, add_zero]
    exact ⟨rfl, rfl⟩
  · obtain ⟨e, Q, he, h1, h2⟩ := exists_coefficients p
    have h3 : algebraMap k[X] F X - algebraMap k F c =
        algebraMap (RatFunc k) F (RatFunc.X - algebraMap k (RatFunc k) c) := by
      rw [map_sub, ← hx, ← IsScalarTower.algebraMap_apply k (RatFunc k) F]
    have h4 : (RatFunc.X : RatFunc k) - algebraMap k (RatFunc k) c ≠ 0 := fun h0 =>
      RatFunc.transcendental_X (sub_eq_zero.1 h0 ▸ isAlgebraic_algebraMap c)
    have h5 := h1 _ h4
    have h6 := hc.resolve_left (by rw [h3]; exact (_root_.map_ne_zero _).2 h4)
    rw [h3] at h6 ⊢
    have h7 : 1 ≤ pord Q (RatFunc.X - algebraMap k (RatFunc k) c) := by
      by_contra h8
      push_neg at h8
      have : (e : ℤ) * pord Q (RatFunc.X - algebraMap k (RatFunc k) c) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos (by positivity) (by omega)
      omega
    have h8 := ord_line_sub (isNormVal_pord Q) (pord_const' Q) (.inr h7)
    rw [h5, h2, h8]
    rcases Q with v | w
    · rw [hKl]; ring
    · have h9 : pord (Sum.inr w : Place (chart₁ k (RatFunc k)) (chart₂ k (RatFunc k)))
          (RatFunc.X : RatFunc k) = -1 := by
        have := ord_inftyPlace_X w
        rwa [RatFunc.algebraMap_X] at this
      have h10 := Near.add (isNormVal_pord (Sum.inr w)) (Near.mono (.inr h7) zero_le_one)
        (Near.const (isNormVal_pord (Sum.inr w)) (pord_const' (Sum.inr w)) c)
      rw [sub_add_cancel] at h10
      have := h10.resolve_left RatFunc.X_ne_zero
      omega
  · obtain ⟨e, Q, he, h1, h2⟩ := exists_coefficients p
    have h5 := h1 _ RatFunc.X_ne_zero
    rw [hx] at hp ⊢
    rcases Q with v | w
    · exfalso
      have h6 : 0 ≤ pord (Sum.inl v : Place (chart₁ k (RatFunc k)) (chart₂ k (RatFunc k)))
          (RatFunc.X : RatFunc k) := by
        have := ord_algebraMap_nonneg (K := RatFunc k) v
          (algebraMap k[X] (chart₁ k (RatFunc k)) X)
        rwa [← IsScalarTower.algebraMap_apply, RatFunc.algebraMap_X] at this
      have : 0 ≤ (e : ℤ) * pord (Sum.inl v : Place (chart₁ k (RatFunc k)) (chart₂ k (RatFunc k)))
          (RatFunc.X : RatFunc k) := mul_nonneg (by positivity) h6
      omega
    · have h9 : pord (Sum.inr w : Place (chart₁ k (RatFunc k)) (chart₂ k (RatFunc k)))
          (RatFunc.X : RatFunc k) = -1 := by
        have := ord_inftyPlace_X w
        rwa [RatFunc.algebraMap_X] at this
      rw [h5, h2, hKr, h9]; ring

/-- **The canonical divisor of `dx`.** -/
theorem coordinate_divisor : ∃ δ : Divisor (chart₁ k F) (chart₂ k F),
    Module.finrank k (L k F δ) = genus k F ∧
    (∀ (p : Place (chart₁ k F) (chart₂ k F)) (c : k),
      Near (pord p) 1 (algebraMap k[X] F X - algebraMap k F c) →
        dcoeff δ p = pord p (algebraMap k[X] F X - algebraMap k F c) - 1) ∧
    ∀ p : Place (chart₁ k F) (chart₂ k F), pord p (algebraMap k[X] F X) < 0 →
      dcoeff δ p = pord p (algebraMap k[X] F X) - 1 :=
  coordinate_divisor_deg.imp fun _ h => h.2

/-- At every point of a function field there is a nonconstant function whose only pole is there. -/
theorem exists_one_pole_of_point {k E : Type*} [Field k] [IsAlgClosed k] [Field E] [Algebra k E]
    [Algebra k[X] E] [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E]
    [IsScalarTower k k[X] E] [IsScalarTower k (RatFunc k) E]
    [FiniteDimensional (RatFunc k) E] [Algebra.IsSeparable (RatFunc k) E] {ν : E → ℤ}
    (hν : ν ∈ curvePoints k E) : ∃ f : E, f ∉ Set.range (algebraMap k E) ∧
      ∀ ν' ∈ curvePoints k E, ν' ≠ ν → 0 ≤ ν' f := by
  obtain ⟨p, rfl⟩ := mem_curvePoints_iff.1 hν
  have hk := closed_of_isAlgClosed' (k := k) (F := E)
  have h1 := finrank_L_pointDiv_large hk (placeDeg_eq_one (k := k) p) (2 * genus k E + 1) (by omega)
  have h2 : ¬ L k E (pointDiv k E p (2 * genus k E + 1)) ≤ Submodule.span k {1} := fun h => by
    have := (Submodule.finrank_mono h).trans (finrank_span_singleton one_ne_zero).le
    omega
  obtain ⟨f, hf, hf1⟩ := Set.not_subset.1 h2
  refine ⟨f, ?_, fun ν' hν' hne => ?_⟩
  · rintro ⟨c, rfl⟩
    refine hf1 (Submodule.mem_span_singleton.2 ⟨c, ?_⟩)
    rw [Algebra.smul_def, mul_one]
  · obtain ⟨q, rfl⟩ := mem_curvePoints_iff.1 hν'
    by_cases h0 : f = 0
    · rw [h0]; exact (pord_zero q).ge
    · exact ((mem_L_pointDiv h0).1 hf).2 q fun h => hne (by rw [h])

/-- The coordinate is transcendental. -/
theorem coordinate_not_const {k E : Type*} [Field k] [Field E] [Algebra k E]
    [Algebra k[X] E] [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E]
    [IsScalarTower k k[X] E] :
    algebraMap k[X] E Polynomial.X ∉ Set.range (algebraMap k E) := by
  rintro ⟨c, hc⟩
  rw [IsScalarTower.algebraMap_apply k k[X] E] at hc
  have h1 : Function.Injective (algebraMap k[X] E) := by
    rw [IsScalarTower.algebraMap_eq k[X] (RatFunc k) E]
    exact (algebraMap (RatFunc k) E).injective.comp (IsFractionRing.injective _ _)
  exact Polynomial.X_ne_C c (h1 hc).symm

end RiemannRoch
