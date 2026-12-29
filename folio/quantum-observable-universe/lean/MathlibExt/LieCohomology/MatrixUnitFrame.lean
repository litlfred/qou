import Mathlib.Algebra.Star.Pi
import Mathlib.Algebra.Star.StarAlgHom
import MathlibExt.LieCohomology.TraceFrame

/-!
# Trace frames from matrix units, and in products

Let `A` be a star algebra over `R` with matrix units `E i j`, and let `s t` be central elements, so
that the products `s t * E i j` are an orthonormal family for the trace form. Then they are a trace
frame with unit `1` (`isTraceFrame_of_matrixUnits`). The hypotheses on the elements `s t` hold for
`{1}`, with `ε = 1`, and for `{1, i}` in a quadratic extension, with `ε = 0`.

A trace frame of a factor of a product of star algebras is a trace frame in the product
(`IsTraceFrame.single`).
-/

set_option autoImplicit false

namespace LieCohomology

open Finset

variable {R A : Type*} [CommRing R] [Ring A] [StarRing A] [Algebra R A]
variable {κ σ : Type*} [Fintype κ] [DecidableEq κ] [Fintype σ] [DecidableEq σ]

/-- The products of matrix units and scalars are a trace frame. -/
theorem isTraceFrame_of_matrixUnits [Invertible (2 : R)] {τ : A →ₗ[R] R} {E : κ → κ → A} {s : σ → A}
    {i₀ : σ} {ε : R} (hs : ∀ (r : R) (x : A), star (r • x) = r • star x)
    (hτ : ∀ x y, τ (x * y) = τ (y * x)) (hτs : ∀ x, τ (star x) = τ x)
    (hE : ∀ i j k l, E i j * E k l = if j = k then E i l else 0) (hE1 : ∑ i, E i i = 1)
    (hEs : ∀ i j, star (E i j) = E j i) (hc : ∀ t x, s t * x = x * s t) (h1 : s i₀ = 1)
    (hu : ∀ t, s t * star (s t) = 1)
    (hsk : ∀ t t', t ≠ t' → star (s t * star (s t')) = -(s t * star (s t')))
    (hsq : ∀ t, (∑ t', s t' * s t') * s t = ε • star (s t))
    (hf : ∀ x, ∑ k : σ × κ × κ, τ (x * star (s k.1 * E k.2.1 k.2.2)) • (s k.1 * E k.2.1 k.2.2) = x) :
    IsTraceFrame τ 1 (fun k : σ × κ × κ => s k.1 * E k.2.1 k.2.2) s i₀ ε := by
  have hext : ∀ F G : A →ₗ[R] A, (∀ t i j, F (s t * E i j) = G (s t * E i j)) → ∀ x, F x = G x :=
    fun F G hFG x => by
      rw [← hf x, map_sum, map_sum]
      exact sum_congr rfl fun k _ => by rw [map_smul, map_smul, hFG]
  have hcs : ∀ t x, star (s t) * x = x * star (s t) := fun t x => by
    rw [← star_star x, ← star_mul, ← star_mul, hc]
  -- compressing with matrix units gives the trace
  have hS : ∀ j x, ∑ i, E i j * x * E j i = ∑ t, τ (x * E j j * star (s t)) • s t := fun j x => by
    have h2 : ∀ t k l, ∑ i, E i j * (s t * E k l) * E j i =
        if k = j then if l = j then s t else 0 else 0 := fun t k l => by
      have h3 : ∀ i, E i j * (s t * E k l) * E j i =
          s t * if k = j then if l = j then E i i else 0 else 0 := fun i => by
        rw [← mul_assoc, ← hc, mul_assoc, mul_assoc, ← mul_assoc (E i j), hE]
        rcases eq_or_ne k j with rfl | hk
        · rw [if_pos rfl, if_pos rfl, hE]
        · rw [if_neg hk.symm, if_neg hk, zero_mul]
      rw [sum_congr rfl fun i _ => h3 i, ← mul_sum]
      split_ifs
      · rw [hE1, mul_one]
      · rw [sum_const_zero, mul_zero]
      · rw [sum_const_zero, mul_zero]
    conv_lhs => rw [← hf x]
    simp only [mul_sum, sum_mul, mul_smul_comm, smul_mul_assoc]
    rw [sum_comm]
    simp only [← smul_sum, h2, Fintype.sum_prod_type, smul_ite, smul_zero]
    refine sum_congr rfl fun t _ => ?_
    rw [Fintype.sum_eq_single j fun k hk => by simp only [if_neg hk, sum_const_zero],
      Fintype.sum_eq_single j fun l hl => by rw [if_pos rfl, if_neg hl], if_pos rfl, if_pos rfl,
      star_mul, hEs, mul_assoc]
  refine
    { trace_mul_comm := hτ
      trace_star := hτs
      unit_comm := fun x => by rw [one_mul, mul_one]
      unit_mul := fun k => one_mul _
      frame := fun x => (hf x).trans (one_mul x).symm
      scalar_comm := hc
      unit_mul_scalar := fun t => one_mul _
      scalar_zero := h1
      scalar_mul_star := hu
      orthonormal := fun t t' a b ha hb => ?_
      sum_conj := ?_
      sum_sq := ?_ }
  · split_ifs with h
    · rw [h, hu, mul_one, one_mul]
    · have h2 : τ (a * b * (s t * star (s t'))) = -τ (a * b * (s t * star (s t'))) := by
        have hcc : ∀ x, s t * star (s t') * x = x * (s t * star (s t')) := fun x => by
          rw [mul_assoc, hcs, ← mul_assoc, hc, mul_assoc]
        conv_lhs => rw [← hτs, star_mul, hsk t t' h, star_mul, ha, hb, neg_mul, map_neg, hτ, mul_assoc,
          hτ, mul_assoc, hcc, ← mul_assoc]
      have h4 := eq_neg_iff_add_eq_zero.mp h2
      rw [← two_mul] at h4
      rw [← invOf_mul_cancel_left (2 : R) (τ _), h4, mul_zero]
  · intro x
    have h2 : ∀ k : σ × κ × κ, s k.1 * E k.2.1 k.2.2 * x * star (s k.1 * E k.2.1 k.2.2) =
        E k.2.1 k.2.2 * x * E k.2.2 k.2.1 := fun k => by
      rw [star_mul, hEs, ← mul_assoc, ← hcs, ← mul_assoc, ← mul_assoc, ← mul_assoc, hcs, hu, one_mul]
    simp only [h2, Fintype.sum_prod_type]
    rw [sum_const, card_univ, Nat.cast_smul_eq_nsmul, sum_comm]
    simp only [hS]
    rw [sum_comm]
    refine congrArg _ (sum_congr rfl fun t _ => ?_)
    rw [← sum_smul, ← map_sum, ← sum_mul, ← mul_sum, hE1, mul_one]
  · intro x
    have h2 := hext (∑ k : σ × κ × κ, LinearMap.mulLeft R (s k.1 * E k.2.1 k.2.2) ∘ₗ
      LinearMap.mulRight R (s k.1 * E k.2.1 k.2.2))
      { toFun := fun x => ε • star x
        map_add' := fun x y => by rw [star_add, smul_add]
        map_smul' := fun r x => by rw [hs, smul_comm]; rfl } ?_ x
    · simpa only [LinearMap.sum_apply, LinearMap.comp_apply, LinearMap.mulLeft_apply,
        LinearMap.mulRight_apply, ← mul_assoc, one_mul, LinearMap.coe_mk, AddHom.coe_mk] using h2
    · intro r i j
      change _ = ε • star (s r * E i j)
      have h3 : ∀ t p q, s t * E p q * (s r * E i j) * (s t * E p q) =
          s t * s t * s r * if q = i then if p = j then E j i else 0 else 0 := fun t p q => by
        have h4 : E p q * E i j * E p q = if q = i then if p = j then E j i else 0 else 0 := by
          rw [hE]
          split_ifs with h5 h6
          · rw [hE, if_pos h6.symm, h6, h5]
          · rw [hE, if_neg fun h7 => h6 h7.symm]
          · rw [zero_mul]
        rw [← h4, mul_assoc (s t), ← mul_assoc (E p q), ← hc r (E p q), mul_assoc (s r), mul_assoc (s t),
          mul_assoc (s r), ← mul_assoc _ (s t), ← hc t (E p q * E i j), mul_assoc (s t),
          ← mul_assoc (s r), ← hc t (s r), ← mul_assoc (s t), ← mul_assoc (s t)]
      rw [star_mul, hEs, ← hcs, ← smul_mul_assoc, ← hsq, sum_mul, sum_mul]
      simp only [LinearMap.sum_apply, LinearMap.comp_apply, LinearMap.mulLeft_apply,
        LinearMap.mulRight_apply, ← mul_assoc _ (s r * E i j)]
      rw [Fintype.sum_prod_type]
      refine sum_congr rfl fun t _ => ?_
      simp only [h3, ← mul_sum, Fintype.sum_prod_type, sum_ite_eq', mem_univ, if_true]

/-- A trace frame of a factor, in the product. -/
theorem IsTraceFrame.single {ι : Type*} [Fintype ι] [DecidableEq ι] {A : ι → Type*}
    [∀ v, Ring (A v)] [∀ v, StarRing (A v)] [∀ v, Algebra R (A v)] {τ : ∀ v, A v →ₗ[R] R} {μ : Type*}
    [Fintype μ] {v : ι} {m : μ → A v} {s : σ → A v} {i₀ : σ} {ε : R}
    (hτ : ∀ v x y, τ v (x * y) = τ v (y * x)) (hτs : ∀ v x, τ v (star x) = τ v x)
    (h : IsTraceFrame (τ v) 1 m s i₀ ε) :
    IsTraceFrame (∑ v, τ v ∘ₗ LinearMap.proj v) (Pi.single v 1) (fun k => Pi.single v (m k))
      (fun t => Pi.single v (s t)) i₀ ε := by
  let T : (∀ v, A v) →ₗ[R] R := ∑ v, τ v ∘ₗ LinearMap.proj v
  have hT : ∀ x, T x = ∑ v, τ v (x v) := fun x => by
    simp only [T, LinearMap.sum_apply, LinearMap.comp_apply, LinearMap.proj_apply]
  have hT1 : ∀ x, T (Pi.single v x) = τ v x := fun x => by
    rw [hT, sum_eq_single v (fun w _ hw => by rw [Pi.single_eq_of_ne hw, map_zero]) fun h =>
      absurd (mem_univ v) h, Pi.single_eq_same]
  have hl : ∀ (x : ∀ v, A v) y, x * Pi.single v y = Pi.single v (x v * y) := fun x y => by
    funext w
    rcases eq_or_ne w v with rfl | hw
    · rw [Pi.mul_apply, Pi.single_eq_same, Pi.single_eq_same]
    · rw [Pi.mul_apply, Pi.single_eq_of_ne hw, Pi.single_eq_of_ne hw, mul_zero]
  have hr : ∀ (x : ∀ v, A v) y, Pi.single v y * x = Pi.single v (y * x v) := fun x y => by
    funext w
    rcases eq_or_ne w v with rfl | hw
    · rw [Pi.mul_apply, Pi.single_eq_same, Pi.single_eq_same]
    · rw [Pi.mul_apply, Pi.single_eq_of_ne hw, Pi.single_eq_of_ne hw, zero_mul]
  have hst : ∀ y : A v, star (Pi.single v y : ∀ v, A v) = Pi.single v (star y) := fun y =>
    (Pi.single_star v y).symm
  have hm1 : ∀ (r : R) y, r • (Pi.single v y : ∀ v, A v) = Pi.single v (r • y) := fun r y =>
    ((LinearMap.single R A v).map_smul r y).symm
  have hs1 : ∀ y : μ → A v, ∑ k, (Pi.single v (y k) : ∀ v, A v) = Pi.single v (∑ k, y k) := fun y =>
    (map_sum (LinearMap.single R A v) y univ).symm
  have hs2 : ∀ y : σ → A v, ∑ k, (Pi.single v (y k) : ∀ v, A v) = Pi.single v (∑ k, y k) := fun y =>
    (map_sum (LinearMap.single R A v) y univ).symm
  exact
    { trace_mul_comm := fun x y => by
        change T _ = T _
        rw [hT, hT]
        exact sum_congr rfl fun w _ => hτ w _ _
      trace_star := fun x => by
        change T _ = T _
        rw [hT, hT]
        exact sum_congr rfl fun w _ => hτs w _
      unit_comm := fun x => by rw [hl, hr, one_mul, mul_one]
      unit_mul := fun k => by rw [hr, Pi.single_eq_same, one_mul]
      frame := fun x => by
        change ∑ k, T _ • _ = _
        simp only [hst, hl, hT1, hm1]
        rw [hs1, h.frame, hr]
      scalar_comm := fun t x => by rw [hl, hr, h.scalar_comm]
      unit_mul_scalar := fun t => by rw [hr, Pi.single_eq_same, one_mul]
      scalar_zero := by rw [h.scalar_zero]
      scalar_mul_star := fun t => by rw [hst, hr, Pi.single_eq_same, h.scalar_mul_star]
      orthonormal := fun t t' a b ha hb => by
        change T _ = if _ then T _ else 0
        rw [hst, hl, hl, Pi.single_eq_same, hT1, hr, hT1]
        exact h.orthonormal t t' _ _ (congrFun ha v) (congrFun hb v)
      sum_conj := fun x => by
        change _ = _ • ∑ t, T _ • _
        simp only [hst, hl, hr, hT1, Pi.single_eq_same, hm1]
        rw [hs1, hs2, hm1, h.sum_conj]
      sum_sq := fun x => by
        simp only [hl, hr, Pi.single_eq_same]
        rw [hs1, hm1, h.sum_sq]
        rfl }

/-- A trace frame, transported by an isomorphism of star algebras. -/
theorem IsTraceFrame.of_equiv {A' μ : Type*} [Ring A'] [StarRing A'] [Algebra R A'] [Fintype μ]
    (e : A' ≃⋆ₐ[R] A) {τ : A →ₗ[R] R} {τ' : A' →ₗ[R] R} (hτ : ∀ x, τ' x = τ (e x)) {u : A} {m : μ → A}
    {s : σ → A} {i₀ : σ} {ε : R} (h : IsTraceFrame τ u m s i₀ ε) :
    IsTraceFrame τ' (e.symm u) (fun k => e.symm (m k)) (fun t => e.symm (s t)) i₀ ε := by
  have hi : ∀ {x y : A'}, e x = e y → x = y := fun hxy => EquivLike.injective e hxy
  have he : ∀ x, e (e.symm x) = x := e.apply_symm_apply
  have h1 : ∀ (x : A') (k : μ), τ' (x * star (e.symm (m k))) = τ (e x * star (m k)) := fun x k => by
    rw [hτ, map_mul e, map_star e, he]
  have h2 : ∀ (x : A') (t : σ), τ' (x * star (e.symm (s t))) = τ (e x * star (s t)) := fun x t => by
    rw [hτ, map_mul e, map_star e, he]
  exact
    { trace_mul_comm := fun x y => by rw [hτ, hτ, map_mul e, map_mul e, h.trace_mul_comm]
      trace_star := fun x => by rw [hτ, hτ, map_star e, h.trace_star]
      unit_comm := fun x => hi (by rw [map_mul e, map_mul e, he, h.unit_comm])
      unit_mul := fun k => hi (by rw [map_mul e, he, he, h.unit_mul])
      frame := fun x => hi (by
        simp only [h1, map_sum, map_smul, map_mul e, he]
        exact h.frame _)
      scalar_comm := fun t x => hi (by rw [map_mul e, map_mul e, he, h.scalar_comm])
      unit_mul_scalar := fun t => hi (by rw [map_mul e, he, he, h.unit_mul_scalar])
      scalar_zero := by rw [h.scalar_zero]
      scalar_mul_star := fun t => hi (by
        rw [map_mul e, map_star e, he, he, h.scalar_mul_star])
      orthonormal := fun t t' a b ha hb => by
        rw [hτ, hτ, map_mul e, map_mul e, map_mul e, map_mul e, map_mul e, map_star e, he, he, he]
        exact h.orthonormal t t' _ _ (by rw [← map_star e, ha]) (by rw [← map_star e, hb])
      sum_conj := fun x => hi (by
        simp only [h2, map_sum, map_smul, map_mul e, map_star e, he]
        exact h.sum_conj _)
      sum_sq := fun x => hi (by
        simp only [map_sum, map_smul, map_mul e, map_star e, he]
        exact h.sum_sq _) }

end LieCohomology
