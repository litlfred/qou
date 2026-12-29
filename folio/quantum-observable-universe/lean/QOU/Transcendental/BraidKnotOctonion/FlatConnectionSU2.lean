import BraidKnotOctonion.SL2FlatConnection
import QOU.Transcendental.BraidKnotOctonion.TannakaDualSU2
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Star

/-!
# The Maurer–Cartan connection of `SU(2)`: every item

The algebra is in `BraidKnotOctonion/SL2FlatConnection.lean`, over every commutative ring. Here the paths are differentiable paths
`γ = (a, b; c, d) : ℝ → SL₂(ℂ)`; those in `SU(2)` have `d = conj a`, `c = −conj b`.

Archimedean step: T3 `connection_every_item`
-/

set_option autoImplicit false

open TensorProduct

namespace QOU.BraidKnot.SL2Flat

open scoped KaehlerDifferential TensorProduct
open SL2Coordinate MathlibExt.GradedDifferentialForms MathlibExt.AlgebraicDeRham MathlibExt.KaehlerSemilinear
open SU2PeterWeyl MathlibExt.TannakaFamilies

set_option maxHeartbeats 2000000 in
set_option synthInstance.maxHeartbeats 200000 in
/-- **The Maurer–Cartan connection, every item.** -/
theorem connection_every_item :
    -- the entries, the trace, left invariance, `d(g⁻¹) = −θ g⁻¹`, over every commutative ring
    (∀ (R : Type*) [CommRing R],
      ((th 0 : Ω[O R⁄R]) = (x 3 : O R) • dK R (x 0) + (-x 1 : O R) • dK R (x 2) ∧
        (th 1 : Ω[O R⁄R]) = (x 3 : O R) • dK R (x 1) + (-x 1 : O R) • dK R (x 3) ∧
        (th 2 : Ω[O R⁄R]) = (-x 2 : O R) • dK R (x 0) + (x 0 : O R) • dK R (x 2) ∧
        (th 3 : Ω[O R⁄R]) = (-x 2 : O R) • dK R (x 1) + (x 0 : O R) • dK R (x 3)) ∧
      (th 0 : Ω[O R⁄R]) + th 3 = 0 ∧
      (∀ i : Fin 4, Algebra.TensorProduct.map (TangentAlgebra.retr R) (AlgHom.id R _)
        (Coalgebra.comul (R := R) (SymmetricAlgebra.ι (O R) (Ω[O R⁄R]) (th i) : TangentAlgebra R (O R))) =
          1 ⊗ₜ SymmetricAlgebra.ι (O R) (Ω[O R⁄R]) (th i)) ∧
      (dK R (x 3) = -((x 3 : O R) • th 0 + (-x 2 : O R) • th 1) ∧ dK R (-x 1 : O R) = -((-x 1 : O R) • th 0 + (x 0 : O R) • th 1) ∧
        dK R (-x 2 : O R) = -((x 3 : O R) • th 2 + (-x 2 : O R) • th 3) ∧ dK R (x 0) = -((-x 1 : O R) • th 2 + (x 0 : O R) • th 3))) ∧
    -- the Maurer–Cartan equation, over every commutative ring
    (∀ (R : Type*) [CommRing R],
      let T : Fin 4 → Forms R (O R) := fun i => ExteriorAlgebra.ι (O R) (th i)
      dd (T 0) + (T 0 * T 0 + T 1 * T 2) = 0 ∧ dd (T 1) + (T 0 * T 1 + T 1 * T 3) = 0 ∧ dd (T 2) + (T 2 * T 0 + T 3 * T 2) = 0 ∧
        dd (T 3) + (T 2 * T 1 + T 3 * T 3) = 0) ∧
    -- `θ` is skew-Hermitian for `g* = g⁻¹`, over every commutative ring
    (∀ (R : Type*) [CommRing R] [StarRing R],
      ∃ σ : O R →+* O R, (∀ r, σ (algebraMap R _ r) = algebraMap R _ (star r)) ∧
        (σ (x 0) = x 3 ∧ σ (x 1) = -x 2 ∧ σ (x 2) = -x 1 ∧ σ (x 3) = x 0) ∧ (∀ a, σ (σ a) = a) ∧
        ∃ S : Ω[O R⁄R] →+ Ω[O R⁄R], (∀ a b, S (a • dK R b) = σ a • dK R (σ b)) ∧ (∀ z, S (S z) = z) ∧
          S (th 0) = -th 0 ∧ S (th 1) = -th 2 ∧ S (th 2) = -th 1 ∧ S (th 3) = -th 3) ∧
    -- parallel sections and transport for a derivation, over every commutative ring
    (∀ (R : Type*) [CommRing R] {B : Type*} [CommRing B] [Algebra R B] (t : Derivation R B B) (φ : O R →ₐ[R] B),
      ∃ P : Ω[O R⁄R] →+ B, (∀ a b, P (a • dK R b) = φ a * t (φ b)) ∧
        -- the parallel sections
        (∀ s₀ s₁ : B, (t s₀ + (P (th 0) * s₀ + P (th 1) * s₁) = 0 ∧ t s₁ + (P (th 2) * s₀ + P (th 3) * s₁) = 0) ↔
          t (φ (x 0) * s₀ + φ (x 1) * s₁) = 0 ∧ t (φ (x 2) * s₀ + φ (x 3) * s₁) = 0) ∧
        -- `p`, `q` are the ends of the interval
        ∀ p q : B →ₐ[R] R, (∀ b, t b = 0 → p b = q b) →
          -- one parallel section for every start vector
          (∀ v₀ v₁ : R, ∃ s₀ s₁ : B, p s₀ = v₀ ∧ p s₁ = v₁ ∧
            t s₀ + (P (th 0) * s₀ + P (th 1) * s₁) = 0 ∧ t s₁ + (P (th 2) * s₀ + P (th 3) * s₁) = 0) ∧
          ∀ s₀ s₁ : B, t s₀ + (P (th 0) * s₀ + P (th 1) * s₁) = 0 → t s₁ + (P (th 2) * s₀ + P (th 3) * s₁) = 0 →
            -- the transport is `y⁻¹ x`
            (q (φ (x 0)) * q s₀ + q (φ (x 1)) * q s₁ = p (φ (x 0)) * p s₀ + p (φ (x 1)) * p s₁ ∧
              q (φ (x 2)) * q s₀ + q (φ (x 3)) * q s₁ = p (φ (x 2)) * p s₀ + p (φ (x 3)) * p s₁) ∧
            -- a loop has trivial transport
            ((∀ i, q (φ (x i)) = p (φ (x i))) → q s₀ = p s₀ ∧ q s₁ = p s₁)) ∧
    -- differentiable paths in `SL₂(ℂ)`, with `γ⁻¹ γ' = (t₀, t₁; t₂, t₃)`
    (∀ a b c d a' b' c' d' : ℝ → ℂ, (∀ t, HasDerivAt a (a' t) t) → (∀ t, HasDerivAt b (b' t) t) → (∀ t, HasDerivAt c (c' t) t) →
      (∀ t, HasDerivAt d (d' t) t) → (∀ t, a t * d t - b t * c t = 1) →
      ∀ t₀ t₁ t₂ t₃ : ℝ → ℂ, (∀ t, t₀ t = d t * a' t - b t * c' t) → (∀ t, t₁ t = d t * b' t - b t * d' t) →
        (∀ t, t₂ t = a t * c' t - c t * a' t) → (∀ t, t₃ t = a t * d' t - c t * b' t) →
        -- traceless, and skew-Hermitian if the path is in `SU(2)`
        (∀ t, t₀ t + t₃ t = 0) ∧
        ((∀ t, d t = star (a t) ∧ c t = -star (b t)) →
          ∀ t, star (t₀ t) = -t₀ t ∧ star (t₁ t) = -t₂ t ∧ star (t₂ t) = -t₁ t ∧ star (t₃ t) = -t₃ t) ∧
        -- `s` is parallel exactly when `γ s` is constant
        (∀ s₀ s₁ : ℝ → ℂ, (∀ t, HasDerivAt s₀ (-(t₀ t * s₀ t + t₁ t * s₁ t)) t ∧ HasDerivAt s₁ (-(t₂ t * s₀ t + t₃ t * s₁ t)) t) ↔
          ∃ k₀ k₁ : ℂ, ∀ t, a t * s₀ t + b t * s₁ t = k₀ ∧ c t * s₀ t + d t * s₁ t = k₁) ∧
        -- one parallel section for each start vector
        ∀ (p : ℝ) (v₀ v₁ : ℂ), ∃! s : (ℝ → ℂ) × (ℝ → ℂ), (s.1 p = v₀ ∧ s.2 p = v₁) ∧ ∀ t,
          (HasDerivAt s.1 (-(t₀ t * s.1 t + t₁ t * s.2 t)) t ∧ HasDerivAt s.2 (-(t₂ t * s.1 t + t₃ t * s.2 t)) t) ∧
          -- its value is `γ(t)⁻¹ γ(p) v`, so that a loop has trivial transport
          (s.1 t = d t * (a p * v₀ + b p * v₁) - b t * (c p * v₀ + d p * v₁) ∧
            s.2 t = a t * (c p * v₀ + d p * v₁) - c t * (a p * v₀ + b p * v₁)) ∧
          (a t = a p → b t = b p → c t = c p → d t = d p → s.1 t = v₀ ∧ s.2 t = v₁)) ∧
    -- the maps `ρ(y⁻¹ x)` on the continuous representations are natural and monoidal, and determine `y⁻¹ x`
    ∀ x y : S3, ∃ γ : Family SU2Tannaka.ContinuousRep,
      (∀ (W : Type) [AddCommGroup W] [Module ℂ W] (ρ : Representation ℂ S3 W) (h : SU2Tannaka.ContinuousRep W ρ),
        γ.app ρ h = ρ (y⁻¹ * x)) ∧
      ((∀ (W : Type) [AddCommGroup W] [Module ℂ W] (ρ : Representation ℂ S3 W) (h : SU2Tannaka.ContinuousRep W ρ),
        γ.app ρ h = 1) ↔ x = y) := by
  refine ⟨fun R _ => form_items R, fun R _ => flat_items R, fun R _ _ => star_items R, fun R _ _ _ _ => transport_items R, ?_, ?_⟩
  · intro a b c d a' b' c' d' ha hb hc hd det t₀ t₁ t₂ t₃ e₀ e₁ e₂ e₃
    have dd : ∀ t, a' t * d t + a t * d' t - (b' t * c t + b t * c' t) = 0 := fun t => by
      have h := ((ha t).mul (hd t)).sub ((hb t).mul (hc t))
      have g : (a * d - b * c) = fun _ => (1 : ℂ) := funext det
      rw [g] at h
      exact h.unique (hasDerivAt_const t 1)
    have par : ∀ s₀ s₁ : ℝ → ℂ,
        (∀ t, HasDerivAt s₀ (-(t₀ t * s₀ t + t₁ t * s₁ t)) t ∧ HasDerivAt s₁ (-(t₂ t * s₀ t + t₃ t * s₁ t)) t) ↔
          ∃ k₀ k₁ : ℂ, ∀ t, a t * s₀ t + b t * s₁ t = k₀ ∧ c t * s₀ t + d t * s₁ t = k₁ := by
      intro s₀ s₁
      constructor
      · intro h
        have c₀ : ∀ t, HasDerivAt (a * s₀ + b * s₁) 0 t := fun t => by
          refine (((ha t).mul (h t).1).add ((hb t).mul (h t).2)).congr_deriv ?_
          rw [e₀, e₁, e₂, e₃]
          linear_combination -(a' t * s₀ t + b' t * s₁ t) * det t
        have c₁ : ∀ t, HasDerivAt (c * s₀ + d * s₁) 0 t := fun t => by
          refine (((hc t).mul (h t).1).add ((hd t).mul (h t).2)).congr_deriv ?_
          rw [e₀, e₁, e₂, e₃]
          linear_combination -(c' t * s₀ t + d' t * s₁ t) * det t
        exact ⟨(a * s₀ + b * s₁) 0, (c * s₀ + d * s₁) 0, fun t =>
          ⟨is_const_of_deriv_eq_zero (fun t => (c₀ t).differentiableAt) (fun t => (c₀ t).deriv) t 0,
            is_const_of_deriv_eq_zero (fun t => (c₁ t).differentiableAt) (fun t => (c₁ t).deriv) t 0⟩⟩
      · rintro ⟨k₀, k₁, h⟩
        have s0 : s₀ = fun t => d t * k₀ - b t * k₁ := funext fun t => by
          linear_combination -s₀ t * det t + d t * (h t).1 - b t * (h t).2
        have s1 : s₁ = fun t => a t * k₁ - c t * k₀ := funext fun t => by
          linear_combination -s₁ t * det t + a t * (h t).2 - c t * (h t).1
        intro t
        constructor
        · rw [s0]
          refine (((hd t).mul_const k₀).sub ((hb t).mul_const k₁)).congr_deriv ?_
          rw [s1, e₀, e₁]
          linear_combination d t * k₀ * dd t - b t * k₁ * dd t - (d' t * k₀ - b' t * k₁) * det t
        · rw [s1]
          refine (((ha t).mul_const k₁).sub ((hc t).mul_const k₀)).congr_deriv ?_
          rw [s0, e₂, e₃]
          linear_combination a t * k₁ * dd t - c t * k₀ * dd t - (a' t * k₁ - c' t * k₀) * det t
    refine ⟨fun t => ?_, fun u t => ?_, par, fun p v₀ v₁ => ?_⟩
    · rw [e₀, e₃]; linear_combination dd t
    · have da : star (a' t) = d' t := by
        have h : HasDerivAt d (star (a' t)) t := by rw [show d = fun t => star (a t) from funext fun t => (u t).1]; exact (ha t).star
        exact h.unique (hd t)
      have db : star (b' t) = -c' t := by
        have h : HasDerivAt c (-star (b' t)) t := by
          rw [show c = fun t => -star (b t) from funext fun t => (u t).2]; exact (hb t).star.neg
        rw [← h.unique (hc t), neg_neg]
      have dc : star (c' t) = -b' t := by rw [← neg_eq_iff_eq_neg.2 db, star_neg, star_star]
      have dd' : star (d' t) = a' t := by rw [← da, star_star]
      have sa : star (a t) = d t := (u t).1.symm
      have sb : star (b t) = -c t := by rw [(u t).2, neg_neg]
      have sc : star (c t) = -b t := by rw [(u t).2, star_neg, star_star]
      have sd : star (d t) = a t := by rw [(u t).1, star_star]
      rw [e₀, e₁, e₂, e₃]
      simp only [star_sub, star_mul', sa, sb, sc, sd, da, db, dc, dd']
      exact ⟨by linear_combination dd t, by ring, by ring, by linear_combination dd t⟩
    · have kk : ∀ t, a t * (d t * (a p * v₀ + b p * v₁) - b t * (c p * v₀ + d p * v₁)) +
          b t * (a t * (c p * v₀ + d p * v₁) - c t * (a p * v₀ + b p * v₁)) = a p * v₀ + b p * v₁ ∧
          c t * (d t * (a p * v₀ + b p * v₁) - b t * (c p * v₀ + d p * v₁)) +
          d t * (a t * (c p * v₀ + d p * v₁) - c t * (a p * v₀ + b p * v₁)) = c p * v₀ + d p * v₁ := fun t =>
        ⟨by linear_combination (a p * v₀ + b p * v₁) * det t, by linear_combination (c p * v₀ + d p * v₁) * det t⟩
      have st : d p * (a p * v₀ + b p * v₁) - b p * (c p * v₀ + d p * v₁) = v₀ ∧
          a p * (c p * v₀ + d p * v₁) - c p * (a p * v₀ + b p * v₁) = v₁ :=
        ⟨by linear_combination v₀ * det p, by linear_combination v₁ * det p⟩
      refine ⟨(fun t => d t * (a p * v₀ + b p * v₁) - b t * (c p * v₀ + d p * v₁),
        fun t => a t * (c p * v₀ + d p * v₁) - c t * (a p * v₀ + b p * v₁)), ⟨st, fun t => ⟨(par _ _).2 ⟨_, _, kk⟩ t, ⟨rfl, rfl⟩,
          fun h1 h2 h3 h4 => ?_⟩⟩, ?_⟩
      · dsimp only
        rw [h1, h2, h3, h4]; exact st
      · rintro ⟨r₀, r₁⟩ ⟨-, h⟩
        exact Prod.ext (funext fun t => (h t).2.1.1) (funext fun t => (h t).2.1.2)
  · intro x y
    obtain ⟨-, -, hV, -, -, -, -, hx, -⟩ := SU2Tannaka.tannaka_dual_every_item.{0}.1
    obtain ⟨γ, hγ⟩ := hx (y⁻¹ * x)
    refine ⟨γ, hγ, fun h => ?_, fun h => by subst h; intro W _ _ ρ k; rw [hγ, inv_mul_cancel, map_one]⟩
    have e : SU2Tannaka.V quat (y⁻¹ * x) = 1 := (hγ _ _ hV).symm.trans (h _ _ hV)
    have q1 : quat (y⁻¹ * x) = quat 1 := by
      have f1 := congrArg (fun M => M ![1, 0]) e
      have f2 := congrArg (fun M => M ![0, 1]) e
      simp only [SU2Tannaka.V_apply, Matrix.cons_val, mul_one, mul_zero, add_zero, zero_add, Module.End.one_apply] at f1 f2
      rw [map_one]
      exact SL2.ext (congrFun f1 0) (congrFun f2 0) (congrFun f1 1) (congrFun f2 1)
    exact (inv_mul_eq_one.1 (quat_injective q1)).symm

end QOU.BraidKnot.SL2Flat
