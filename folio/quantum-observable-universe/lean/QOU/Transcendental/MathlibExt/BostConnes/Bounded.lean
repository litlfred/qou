import QOU.Transcendental.MathlibExt.BostConnes.CStar

/-!
# Representations on a dense subspace

Let every element of `H` be bounded in the states of `H`. A `*`-representation `p` of `H` by linear maps of a
dense subspace `D` of a Hilbert space `K` extends to a `*`-representation on `K` by bounded operators
(`exists_rep_of_dense`): a unit vector `u` of `D` gives the state `a ↦ ⟨u, p(a) u⟩`, so
`‖p(a) u‖² = ⟨u, p(a* a) u⟩` is at most the square of the norm of `a` in the C*-algebra.
-/

set_option autoImplicit false

namespace BostConnes

open Enveloping Env
open scoped ComplexOrder ComplexConjugate

variable {H : Type*} [Ring H] [StarRing H] [Algebra ℚ H] (hb : ∀ a : H, IsBdd a)
  {D K : Type*} [AddCommGroup D] [Module ℂ D] [NormedAddCommGroup K] [InnerProductSpace ℂ K]
  {J : D →ₗ[ℂ] K} {p : H →+* Module.End ℂ D}

theorem norm_eq_of_inner_self {K' : Type*} [NormedAddCommGroup K'] [InnerProductSpace ℂ K'] {x : K'} {y : K}
    (h : inner ℂ x x = inner ℂ y y) : ‖x‖ = ‖y‖ := by
  rw [@norm_eq_sqrt_re_inner ℂ, @norm_eq_sqrt_re_inner ℂ, h]

theorem inner_rep_cyc (s : States H) (a : H) :
    inner ℂ (rep hb a (cyc s : Hil H)) (rep hb a (cyc s : Hil H)) = s.1 (star a * a) := by
  rw [← inner_cyc hb s (star a * a), map_mul, rep_star]
  exact (vec_star_mul (cyc s : Hil H) (rep hb a) (rep hb a)).symm

/-- `a ↦ ⟨u, p(a) u⟩`. -/
noncomputable def preState (J : D →ₗ[ℂ] K) (p : H →+* Module.End ℂ D) (u : D) : H →ₗ[ℚ] ℂ :=
  let f : H →+ ℂ :=
    { toFun := fun a => inner ℂ (J u) (J (p a u))
      map_zero' := by rw [map_zero, LinearMap.zero_apply, map_zero, inner_zero_right]
      map_add' := fun a b => by rw [map_add, LinearMap.add_apply, map_add, inner_add_right] }
  { f with map_smul' := fun q x => map_rat_smul f q x }

theorem preState_apply (u : D) (a : H) : preState J p u a = inner ℂ (J u) (J (p a u)) := rfl

section

variable (hp : ∀ a u v, inner ℂ (J (p a u)) (J v) = inner ℂ (J u) (J (p (star a) v)))
include hp

theorem preState_star_mul (u : D) (a b : H) : preState J p u (star a * b) = inner ℂ (J (p a u)) (J (p b u)) := by
  rw [preState_apply, map_mul, hp]; rfl

theorem isStateOn_preState {u : D} (hu : ‖J u‖ = 1) : IsStateOn (preState J p u) where
  one := by
    rw [preState_apply, map_one, Module.End.one_apply, inner_self_eq_norm_sq_to_K, hu]
    norm_num
  nonneg n c x := by
    have h1 : ∑ i, ∑ j, conj (c i) * c j * preState J p u (star (x i) * x j) =
        inner ℂ (∑ i, c i • J (p (x i) u)) (∑ i, c i • J (p (x i) u)) := by
      rw [sum_inner]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [inner_sum]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [preState_star_mul hp, inner_smul_left, inner_smul_right, mul_assoc]
    rw [h1]
    exact inner_self_nonneg'' _

include hb in
theorem norm_pre_le_of_unit {u : D} (hu : ‖J u‖ = 1) (a : H) : ‖J (p a u)‖ ≤ ‖rep hb a‖ := by
  have h1 := inner_rep_cyc hb ⟨preState J p u, isStateOn_preState hp hu⟩ a
  rw [preState_star_mul hp] at h1
  rw [← norm_eq_of_inner_self h1]
  exact ((rep hb a).le_opNorm _).trans (by rw [norm_cyc hb, mul_one])

include hb in
theorem norm_pre_le (a : H) (u : D) : ‖J (p a u)‖ ≤ ‖rep hb a‖ * ‖J u‖ := by
  rcases eq_or_ne (J u) 0 with h0 | h0
  · have h1 : J (p a u) = 0 := by
      refine inner_self_eq_zero.1 ((hp a u (p a u)).trans ?_)
      rw [h0, inner_zero_left]
    rw [h1, h0, norm_zero, mul_zero]
  · have hn : ‖J u‖ ≠ 0 := norm_ne_zero_iff.2 h0
    have h1 : ‖J (((‖J u‖⁻¹ : ℝ) : ℂ) • u)‖ = 1 := by
      rw [map_smul, norm_smul, Complex.norm_real, norm_inv, norm_norm, inv_mul_cancel₀ hn]
    have h2 := norm_pre_le_of_unit hb hp h1 a
    rw [map_smul, map_smul, norm_smul, Complex.norm_real, norm_inv, norm_norm] at h2
    rwa [inv_mul_le_iff₀ (norm_pos_iff.2 h0), mul_comm] at h2

variable [CompleteSpace K]

include hb in
/-- **A `*`-representation on a dense subspace extends to the Hilbert space.** -/
theorem exists_rep_of_dense (hJ : DenseRange J) :
    ∃ π : H →+* (K →L[ℂ] K), (∀ a, π (star a) = star (π a)) ∧ ∀ a u, π a (J u) = J (p a u) := by
  choose R hR using fun a => exists_factor J (J.comp (p a)) hJ ‖rep hb a‖ (norm_pre_le hb hp a)
  have hR' : ∀ a u, R a (J u) = J (p a u) := hR
  have ext : ∀ {S T : K →L[ℂ] K}, (∀ u, S (J u) = T (J u)) → S = T := fun {S T} h =>
    ContinuousLinearMap.ext fun x => congrFun (hJ.equalizer S.continuous T.continuous (funext h)) x
  refine ⟨{ toFun := R, map_one' := ?_, map_mul' := ?_, map_zero' := ?_, map_add' := ?_ }, fun a => ?_, hR'⟩
  · exact ext fun u => by rw [hR', map_one]; rfl
  · intro a b
    exact ext fun u => by
      show R (a * b) (J u) = R a (R b (J u))
      rw [hR', hR', hR', map_mul]; rfl
  · exact ext fun u => by rw [hR', map_zero, LinearMap.zero_apply, map_zero]; rfl
  · intro a b
    exact ext fun u => by
      show R (a + b) (J u) = R a (J u) + R b (J u)
      rw [hR', hR', hR', map_add, LinearMap.add_apply, map_add]
  · show R (star a) = star (R a)
    rw [ContinuousLinearMap.star_eq_adjoint, ContinuousLinearMap.eq_adjoint_iff]
    intro x y
    refine hJ.induction_on₂ (p := fun x y => inner ℂ (R (star a) x) y = inner ℂ x (R a y))
      (isClosed_eq (by fun_prop) (by fun_prop)) (fun u v => ?_) x y
    show inner ℂ (R (star a) (J u)) (J v) = inner ℂ (J u) (R a (J v))
    rw [hR', hR', hp, star_star]

end

end BostConnes
