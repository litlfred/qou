import MathlibExt.ThreeSymmetricEinstein

/-!
# Derivations of a nearly Kähler Lie algebra

Let `J` and `P = ∇J` be the tensors of a nearly Kähler structure of dimension 6 in an adapted basis,
and let `Λ` be the connection of a Lie algebra with this structure. If `∑ Λ(b_s) b_s = 0`, that is,
if the Lie algebra is unimodular, then every derivation has trace zero (`trace_derivation`). The same
is true for a homogeneous space, given by a pair `𝔤 = 𝔥 ⊕ 𝔪` (`trace_derivation_of_pair`).

The proof pairs the derivation with the three-form `g(J P(x, y), z)`. The scalars are a commutative
ring in which 2 and 3 are units.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, Lemma 5.1.
-/

namespace MathlibExt.ThreeSymmetric

open Module

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
  {g : LinearMap.BilinForm R M} {J : Module.End R M} {P : M →ₗ[R] M →ₗ[R] M} {μ : R}
  {b : Basis (Fin 3 ⊕ Fin 3) R M} {Λ : M →ₗ[R] Module.End R M}
  (h : IsAdapted g J P μ b) (hμ : ∀ r : R, r * μ = 0 → r = 0)
  (h2 : IsUnit (2 : R)) (h3 : IsUnit (3 : R)) (hsymm : ∀ x y, g x y = g y x)
  (hΛ : ∀ x y z, g (Λ x y) z = -g y (Λ x z))
  (hJ : ∀ x, J (J x) = -x) (hgJ : ∀ x y, g (J x) y = -g x (J y))
  (hdJ : ∀ x y, Λ x (J y) - J (Λ x y) = P x y) (hP : ∀ x y, P x y = -P y x)

include h hsymm h2 in
/-- A skew map has trace zero. -/
theorem IsAdapted.trace_skew {A : Module.End R M} (hA : ∀ x y, g (A x) y = -g x (A y)) :
    LinearMap.trace R M A = 0 := by
  rw [h.trace_eq]
  refine Finset.sum_eq_zero fun s _ => h2.mul_right_eq_zero.1 ?_
  linear_combination hsymm (b s) (A (b s)) + hA (b s) (b s)

include h hJ hgJ in
/-- The expansion of a vector in the basis `J (b s)`. -/
theorem IsAdapted.sum_J (z : M) : ∑ s, g (J (b s)) z • J (b s) = z := by
  have := congrArg (fun x => -J x) (h.sum_eq (J z))
  simp only [map_sum, hJ, neg_neg] at this
  rw [← Finset.sum_neg_distrib] at this
  refine (Finset.sum_congr rfl fun s _ => ?_).trans this
  rw [map_smul, hgJ, neg_smul]

include h hsymm hJ hgJ hP h2 hdJ in
/-- The sum of the squares of the maps `P (b s)`. -/
theorem IsAdapted.sum_P_P (z : M) : ∑ s, P (b s) (P (b s) z) = -(4 * μ ^ 2) • z := by
  have hPJ := P_J_right hJ hdJ
  have hPself : ∀ x, P x x = 0 := fun x => by
    have : (2 : R) • P x x = 0 := by
      rw [two_smul]; nth_rewrite 1 [hP x x]; exact neg_add_cancel _
    exact (h2.smul_eq_zero).1 this
  have k : ∀ x, g (J x) x = 0 := fun x => h2.mul_right_eq_zero.1 (by
    linear_combination hgJ x x + hsymm (J x) x)
  have e : ∀ s, P (b s) (P (b s) z) =
      μ ^ 2 • (g (b s) z • b s + g (J (b s)) z • J (b s) - z) := fun s => by
    rw [cross_cross h hJ hgJ hP hPself hPJ, k, h.orthonormal, if_pos rfl]
    simp
  rw [Finset.sum_congr rfl fun s _ => e s, ← Finset.smul_sum, Finset.sum_sub_distrib,
    Finset.sum_add_distrib, h.sum_eq, h.sum_J hJ hgJ, Finset.sum_const, Finset.card_univ]
  simp only [Fintype.card_sum, Fintype.card_fin]
  module

include h hμ h2 h3 hsymm hΛ hJ hgJ hdJ hP in
/-- **A derivation of a homogeneous nearly Kähler pair of dimension 6 has trace zero** on `𝔪`, if
the Lie algebra is unimodular (`hu`). The tensor `D` is the part of the curvature that comes from the
isotropy algebra. The derivation need not preserve `𝔪`: `Ξ x` is the action on `𝔪` of the component
in the isotropy algebra of the image of `x`. -/
theorem trace_derivation_of_pair {D : M →ₗ[R] M →ₗ[R] Module.End R M}
    (hjacobi : ∀ x y z, curvature Λ D x y z + curvature Λ D y z x + curvature Λ D z x y = 0)
    (hDanti : ∀ x y, D x y = -D y x) (hD : ∀ x y z t, g (D x y z) t = -g z (D x y t))
    (hDJ : ∀ x y z, D x y (J z) = J (D x y z))
    (hu : ∑ s, Λ (b s) (b s) = 0) (δ : Module.End R M) {Ξ : M →ₗ[R] Module.End R M}
    (hΞ : ∀ x y, Ξ x (J y) = J (Ξ x y))
    (hδ : ∀ x y, δ (Λ x y - Λ y x) = (Λ (δ x) y - Λ y (δ x)) + (Λ x (δ y) - Λ (δ y) x) +
      (Ξ x y - Ξ y x)) :
    LinearMap.trace R M δ = 0 := by
  have hPJ := P_J_right hJ hdJ
  have hPself : ∀ x, P x x = 0 := fun x => by
    have : (2 : R) • P x x = 0 := by
      rw [two_smul]; nth_rewrite 1 [hP x x]; exact neg_add_cancel _
    exact (h2.smul_eq_zero).1 this
  have hcov := covariantP_formula h hμ h2 h3 hsymm hΛ hjacobi hDanti hD hJ hgJ hDJ hdJ hP
  have a : ∀ x y, Λ x (J y) = J (Λ x y) + P x y := fun x y => by rw [← hdJ]; abel
  let T : M →ₗ[R] M →ₗ[R] M := P.compr₂ J
  have hT : ∀ x y, T x y = J (P x y) := fun _ _ => rfl
  have Ta : ∀ x y, T x y = -T y x := fun x y => by rw [hT, hT, hP, map_neg]
  have Tg : ∀ x y z, g (T x y) z = -g y (T x z) := fun x y z => by
    have e := form_P_right hsymm hΛ hgJ hdJ x y (J z)
    rw [hPJ, map_neg, LinearMap.neg_apply, neg_neg] at e
    rw [hT, hT, hgJ, e, hsymm y]
  -- the pairing with `T`
  let F : (M →ₗ[R] Module.End R M) → R := fun Q => ∑ s, ∑ t, g (T (b s) (b t)) (Q (b s) (b t))
  have F1 : ∀ Q, F Q = -∑ s, LinearMap.trace R M (T (b s) * Q (b s)) := fun Q => by
    rw [← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun s _ => ?_
    rw [h.trace_eq, ← Finset.sum_neg_distrib]
    exact Finset.sum_congr rfl fun t _ => Tg _ _ _
  have F2 : ∀ Q : M →ₗ[R] Module.End R M, F Q.flip = -F Q := fun Q => by
    change ∑ s, ∑ t, g (T (b s) (b t)) (Q (b t) (b s)) = -∑ s, ∑ t, _
    rw [Finset.sum_comm, ← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun s _ => ?_
    rw [← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun t _ => ?_
    rw [Ta, map_neg, LinearMap.neg_apply]
  have Fadd : ∀ Q Q', F (Q + Q') = F Q + F Q' := fun Q Q' => by
    simp only [F, LinearMap.add_apply, map_add, Finset.sum_add_distrib]
  have Fneg : ∀ Q, F (-Q) = -F Q := fun Q => by
    simp only [F, LinearMap.neg_apply, map_neg, Finset.sum_neg_distrib]
  let Q1 : M →ₗ[R] Module.End R M := Λ.compr₂ δ
  let Q2 : M →ₗ[R] Module.End R M := Λ.compl₂ δ
  let Q3 : M →ₗ[R] Module.End R M := Λ ∘ₗ δ
  have e0 : F Ξ = 0 := by
    rw [F1, neg_eq_zero]
    refine Finset.sum_eq_zero fun s _ => ?_
    have : J * (T (b s) * Ξ (b s)) * J = T (b s) * Ξ (b s) := LinearMap.ext fun z => by
      change J (J (P (b s) (Ξ (b s) (J z)))) = J (P (b s) (Ξ (b s) z))
      rw [hΞ, hPJ, hJ, neg_neg]
    have t1 := congrArg (LinearMap.trace R M) this
    rw [LinearMap.trace_mul_comm, ← mul_assoc, show J * J = -1 from LinearMap.ext hJ, neg_one_mul,
      map_neg] at t1
    exact h2.mul_right_eq_zero.1 (by linear_combination -t1)
  have e1 : F Q1 = F Q2 + F Q3 := by
    have : Q1 + -Q1.flip = (Q3 + -Q2.flip) + (Q2 + -Q3.flip) + (Ξ + -Ξ.flip) :=
        LinearMap.ext₂ fun x y => by
      have := hδ x y
      change δ (Λ x y) + -δ (Λ y x) = (Λ (δ x) y + -Λ y (δ x)) + (Λ x (δ y) + -Λ (δ y) x) +
        (Ξ x y + -Ξ y x)
      rw [← sub_eq_add_neg, ← map_sub, this]; abel
    have := congrArg F this
    simp only [Fadd, Fneg, F2, e0] at this
    exact h2.mul_left_cancel (by linear_combination this)
  -- the divergence of `T`
  have e2 : F Q1 = F Q2 := by
    have : ∑ s, (Λ (b s) * T (b s) - T (b s) * Λ (b s)) = 0 := by
      have q : ∀ s, Λ (b s) * T (b s) - T (b s) * Λ (b s) = T (Λ (b s) (b s)) := fun s =>
        LinearMap.ext fun z => by
          have c := congrArg J (hcov (b s) (b s) z)
          have k : g (J (b s)) (b s) = 0 := h2.mul_right_eq_zero.1 (by
            linear_combination hgJ (b s) (b s) + hsymm (J (b s)) (b s))
          have c2 := cross_cross h hJ hgJ hP hPself hPJ (b s) (b s) z
          rw [h.orthonormal, if_pos rfl] at c c2
          rw [k] at c2
          simp only [map_sub, map_smul, map_add, hJ] at c
          change Λ (b s) (J (P (b s) z)) - J (P (b s) (Λ (b s) z)) = J (P (Λ (b s) (b s)) z)
          rw [a]
          linear_combination (norm := module) c + c2
      rw [Finset.sum_congr rfl fun s _ => q s, ← map_sum, hu, map_zero]
    have q1 : ∀ s, LinearMap.trace R M (T (b s) * Q1 (b s)) =
        LinearMap.trace R M (δ * (Λ (b s) * T (b s))) := fun s => by
      change LinearMap.trace R M (T (b s) * (δ * Λ (b s))) = _
      rw [LinearMap.trace_mul_comm, mul_assoc]
    have q2 : ∀ s, LinearMap.trace R M (T (b s) * Q2 (b s)) =
        LinearMap.trace R M (δ * (T (b s) * Λ (b s))) := fun s => by
      change LinearMap.trace R M (T (b s) * (Λ (b s) * δ)) = _
      rw [← mul_assoc, LinearMap.trace_mul_comm]
    rw [F1, F1, neg_inj, ← sub_eq_zero, ← Finset.sum_sub_distrib]
    simp only [q1, q2, ← map_sub, ← mul_sub]
    rw [← map_sum, ← Finset.mul_sum, this, mul_zero, map_zero]
  have e3 : F Q3 = 0 := by rw [e2] at e1; exact left_eq_add.1 e1
  -- the trace of `T x ∘ Λ v`
  have e4 : ∀ x v, LinearMap.trace R M (T x * Λ v) = -(2 * μ ^ 2) * g x v := fun x v => by
    let U : Module.End R M := (2 : R) • Λ v - J * P v
    have u1 : LinearMap.trace R M (T x * U) = 0 := by
      have : J * (T x * U) * J = T x * U := LinearMap.ext fun z => by
        change J (J (P x ((2 : R) • Λ v (J z) - J (P v (J z))))) =
          J (P x ((2 : R) • Λ v z - J (P v z)))
        rw [a, hPJ, hJ]
        simp only [map_sub, map_smul, map_add, map_neg, hJ, hPJ]
        module
      have t1 := congrArg (LinearMap.trace R M) this
      rw [LinearMap.trace_mul_comm, ← mul_assoc, show J * J = -1 from LinearMap.ext hJ, neg_one_mul,
        map_neg] at t1
      exact h2.mul_right_eq_zero.1 (by linear_combination -t1)
    have u2 : LinearMap.trace R M (P x * P v) = -(4 * μ ^ 2) * g x v := by
      have c := congrArg (g x) (h.sum_P_P h2 hsymm hJ hgJ hdJ hP v)
      rw [map_smul, smul_eq_mul, map_sum] at c
      rw [← c, h.trace_eq]
      refine Finset.sum_congr rfl fun t _ => ?_
      have f := form_P_right hsymm hΛ hgJ hdJ
      change g (b t) (P x (P v (b t))) = _
      rw [hsymm, f, hP x, map_neg, LinearMap.neg_apply, neg_neg, hP v, map_neg, f, neg_neg, hsymm x]
    have u3 : (2 : R) • (T x * Λ v) = T x * U + P x * P v := LinearMap.ext fun z => by
      change (2 : R) • J (P x (Λ v z)) = J (P x ((2 : R) • Λ v z - J (P v z))) + P x (P v z)
      simp only [map_sub, map_smul, hPJ, map_neg, hJ]
      module
    have := congrArg (LinearMap.trace R M) u3
    rw [map_add, map_smul, smul_eq_mul, u1, u2] at this
    exact h2.mul_left_cancel (by linear_combination this)
  rw [F1, neg_eq_zero] at e3
  have e5 : (2 * μ ^ 2) * LinearMap.trace R M δ = 0 := by
    rw [h.trace_eq, Finset.mul_sum, ← neg_eq_zero, ← Finset.sum_neg_distrib, ← e3]
    refine Finset.sum_congr rfl fun s _ => ?_
    change _ = LinearMap.trace R M (T (b s) * Λ (δ (b s)))
    rw [e4]; ring
  refine hμ _ (hμ _ (h2.mul_right_eq_zero.1 ?_))
  linear_combination e5

include h hμ h2 h3 hsymm hΛ hJ hgJ hdJ hP in
/-- **Every derivation of a nearly Kähler Lie algebra of dimension 6 has trace zero**, if the Lie
algebra is unimodular (`hu`). -/
theorem trace_derivation
    (hjacobi : ∀ x y z, curvature Λ 0 x y z + curvature Λ 0 y z x + curvature Λ 0 z x y = 0)
    (hu : ∑ s, Λ (b s) (b s) = 0) (δ : Module.End R M)
    (hδ : ∀ x y, δ (Λ x y - Λ y x) = (Λ (δ x) y - Λ y (δ x)) + (Λ x (δ y) - Λ (δ y) x)) :
    LinearMap.trace R M δ = 0 :=
  trace_derivation_of_pair h hμ h2 h3 hsymm hΛ hJ hgJ hdJ hP hjacobi (fun _ _ => by simp)
    (fun _ _ _ _ => by simp) (fun _ _ _ => by simp) hu δ (Ξ := 0) (fun _ _ => by simp)
    fun x y => by rw [hδ]; simp

end MathlibExt.ThreeSymmetric
