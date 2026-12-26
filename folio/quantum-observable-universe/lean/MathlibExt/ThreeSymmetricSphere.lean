import MathlibExt.ThreeSymmetric
import Mathlib.Algebra.Star.Module
import Mathlib.Algebra.BigOperators.Fin

/-!
# The nearly Kähler tensors of the six-sphere

The tangent space of `S⁶ = G₂/SU(3)` is `ℂ³`. The automorphism of order 3 is multiplication by a
cube root of unity `ω`, and the component of the bracket in the complement is a multiple of the conjugate
cross product `[X, Y]_𝔪 = conj (X × Y)`.

Here this is done for `S³` in place of `ℂ³`, where `S` is a commutative algebra with an involution
over a commutative ring `R`, with `ω² + ω + 1 = 0` and `ω* = ω²`. The metric is
`g (X, Y) = τ (∑ Xᵢ Yᵢ*)` for a form `τ : S → R`; for the complex numbers `τ` is the real part.

* `torsion_sphere`, `isNaturallyReductive_sphere`: the tensors of a 3-symmetric space with a
  naturally reductive metric.
* `nearlyKahler_sphere`: the structure is nearly Kähler and strict.
* `crossStar_equivariant`: a surjective map that preserves the metric and the form
  `τ (det (X, Y, Z))` preserves the bracket. For `ℂ³` these maps include `SU(3)`.

The Lie algebra of `G₂` itself does not occur here: the file starts from the tensors on the
tangent space.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §4 (the sphere `S⁶`).
-/

namespace MathlibExt.ThreeSymmetric

section Sphere

variable (R : Type*) {S : Type*} [CommRing R] [CommRing S] [Algebra R S] [StarRing S] [Star R]
  [TrivialStar R] [StarModule R S]

/-- The conjugate of the cross product. -/
def crossStar : (Fin 3 → S) →ₗ[R] (Fin 3 → S) →ₗ[R] (Fin 3 → S) :=
  LinearMap.mk₂ R (fun X Y i => star (X (i + 1) * Y (i + 2) - X (i + 2) * Y (i + 1)))
    (fun X X' Y => funext fun i => by
      simp only [Pi.add_apply, ← star_add]; congr 1; ring)
    (fun c X Y => funext fun i => by
      simp only [Pi.smul_apply, smul_mul_assoc, ← smul_sub, star_smul, star_trivial])
    (fun X Y Y' => funext fun i => by
      simp only [Pi.add_apply, ← star_add]; congr 1; ring)
    (fun c X Y => funext fun i => by
      simp only [Pi.smul_apply, mul_smul_comm, ← smul_sub, star_smul, star_trivial])

theorem crossStar_apply (X Y : Fin 3 → S) (i : Fin 3) :
    crossStar R X Y i = star (X (i + 1) * Y (i + 2) - X (i + 2) * Y (i + 1)) := rfl

/-- Multiplication by `ω`. -/
def omegaMul (ω : S) : (Fin 3 → S) →ₗ[R] (Fin 3 → S) :=
  (LinearMap.lsmul S (Fin 3 → S) ω).restrictScalars R

omit [StarRing S] [Star R] [TrivialStar R] [StarModule R S] in
theorem omegaMul_apply (ω : S) (X : Fin 3 → S) (i : Fin 3) : omegaMul R ω X i = ω * X i := rfl

variable {R}

/-- The metric `τ (∑ Xᵢ Yᵢ*)`. -/
def sphereForm (τ : S →ₗ[R] R) : LinearMap.BilinForm R (Fin 3 → S) :=
  LinearMap.mk₂ R (fun X Y => τ (∑ i, X i * star (Y i)))
    (fun X X' Y => by simp only [Pi.add_apply, add_mul, Finset.sum_add_distrib, map_add])
    (fun c X Y => by
      simp only [Pi.smul_apply, smul_mul_assoc, ← Finset.smul_sum, map_smul])
    (fun X Y Y' => by
      simp only [Pi.add_apply, star_add, mul_add, Finset.sum_add_distrib, map_add])
    (fun c X Y => by
      simp only [Pi.smul_apply, star_smul, star_trivial, mul_smul_comm, ← Finset.smul_sum,
        map_smul])

theorem sphereForm_apply (τ : S →ₗ[R] R) (X Y : Fin 3 → S) :
    sphereForm τ X Y = τ (∑ i, X i * star (Y i)) := rfl

variable {ω : S}

/-- **The tensors of the six-sphere** are those of a 3-symmetric space. -/
theorem torsion_sphere (hω : ω * ω + ω + 1 = 0) (hstar : star ω = ω * ω) :
    Torsion (omegaMul R ω) (crossStar R (S := S)) where
  cube X := funext fun i => by
    change ω * (ω * X i) + ω * X i + X i = 0
    linear_combination X i * hω
  self X := funext fun i => by
    rw [crossStar_apply, mul_comm, sub_self, star_zero]; rfl
  equivariant X Y := funext fun i => by
    have h4 : star (ω * ω) = ω := by rw [← hstar, star_star]
    simp only [crossStar_apply, omegaMul_apply]
    rw [show ω * X (i + 1) * (ω * Y (i + 2)) - ω * X (i + 2) * (ω * Y (i + 1)) =
      ω * ω * (X (i + 1) * Y (i + 2) - X (i + 2) * Y (i + 1)) by ring, star_mul, h4, mul_comm]

variable {τ : S →ₗ[R] R}

/-- `g ([X, Y], Z)` is the form `τ` of the determinant of `X, Y, Z`. -/
theorem sphereForm_crossStar (hs : ∀ x, τ (star x) = τ x) (X Y Z : Fin 3 → S) :
    sphereForm τ (crossStar R X Y) Z =
      τ (∑ i, (X (i + 1) * Y (i + 2) - X (i + 2) * Y (i + 1)) * Z i) := by
  rw [sphereForm_apply, ← hs, star_sum]
  congr 1
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [crossStar_apply, star_mul, star_star, star_star, mul_comm]

theorem isNaturallyReductive_sphere (hs : ∀ x, τ (star x) = τ x) :
    IsNaturallyReductive (sphereForm τ) (crossStar R (S := S)) := fun X Y Z => by
  rw [sphereForm_crossStar hs, sphereForm_crossStar hs, ← map_neg]
  congr 1
  simp only [Fin.sum_univ_three, Fin.isValue, zero_add, Fin.reduceAdd]
  ring

theorem isMetric_sphere (hω : ω * ω + ω + 1 = 0) (hstar : star ω = ω * ω)
    (hs : ∀ x, τ (star x) = τ x) (hn : ∀ x, (∀ y, τ (x * y) = 0) → x = 0) :
    IsMetric (omegaMul R ω) (sphereForm τ) where
  symm X Y := by
    rw [sphereForm_apply, sphereForm_apply, ← hs, star_sum]
    congr 1
    exact Finset.sum_congr rfl fun i _ => by rw [star_mul, star_star]
  invariant X Y := by
    rw [sphereForm_apply, sphereForm_apply]
    congr 1
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [omegaMul_apply, omegaMul_apply, star_mul, hstar]
    linear_combination (X i * star (Y i)) * (ω - 1) * hω
  nondegenerate X hX := funext fun i => hn _ fun y => by
    have h1 := hX (Pi.single i (star y))
    rw [sphereForm_apply, Finset.sum_eq_single i (fun j _ hj => by
      rw [Pi.single_eq_of_ne hj, star_zero, mul_zero]) (fun h => absurd (Finset.mem_univ i) h),
      Pi.single_eq_same, star_star] at h1
    exact h1

/-- **The six-sphere is strictly nearly Kähler** (Butruille, §4), on the level of the tangent space:
`∇_X Y = ½ conj (X × Y)` is the connection without torsion that preserves the metric,
`(∇_X J) X = 0`, and `∇ J ≠ 0`. -/
theorem nearlyKahler_sphere [Invertible (2 : R)] [Invertible (3 : R)] [Nontrivial S]
    (hω : ω * ω + ω + 1 = 0) (hstar : star ω = ω * ω)
    (hs : ∀ x, τ (star x) = τ x) (hn : ∀ x, (∀ y, τ (x * y) = 0) → x = 0) :
    IsLeviCivita (sphereForm τ) (crossStar R (S := S)) (⅟(2 : R) • crossStar R) ∧
      (∀ X, nabla (⅟(2 : R) • crossStar R) (omegaMul R ω) X X = 0) ∧
      ∃ X Y, nabla (⅟(2 : R) • crossStar R) (omegaMul R ω) X Y ≠ 0 := by
  have hc : ∀ c : R, IsUnit c → ∀ r, c * r = 0 → r = 0 := fun c hc r => hc.mul_right_eq_zero.mp
  have hT := torsion_sphere (R := R) hω hstar
  have hg := isMetric_sphere (R := R) hω hstar hs hn
  have hr := isNaturallyReductive_sphere (R := R) hs
  have hΛ := isLeviCivita_half hg.symm hT.self hr
  refine ⟨hΛ, (hT.nearlyKahler_iff (hc 2 (isUnit_of_invertible _)) (hc 3 (isUnit_of_invertible _))
    hg hΛ).mpr hr, (hT.strict_iff (hc 2 (isUnit_of_invertible _)) (hc 3 (isUnit_of_invertible _))
    hg hΛ hr).mpr ⟨Pi.single 0 1, Pi.single 1 1, fun h => ?_⟩⟩
  have := congrFun h 2
  simp [crossStar_apply] at this

/-- **The isotropy group preserves the bracket.** A surjective map that preserves the metric and the
form `τ (det (X, Y, Z))` preserves the conjugate cross product. -/
theorem crossStar_equivariant (hs : ∀ x, τ (star x) = τ x)
    (hn : ∀ x, (∀ y, τ (x * y) = 0) → x = 0) (hω : ω * ω + ω + 1 = 0) (hstar : star ω = ω * ω)
    {f : (Fin 3 → S) →ₗ[R] (Fin 3 → S)} (hf : Function.Surjective f)
    (hg : ∀ X Y, sphereForm τ (f X) (f Y) = sphereForm τ X Y)
    (hdet : ∀ X Y Z, τ (∑ i, (f X (i + 1) * f Y (i + 2) - f X (i + 2) * f Y (i + 1)) * f Z i) =
      τ (∑ i, (X (i + 1) * Y (i + 2) - X (i + 2) * Y (i + 1)) * Z i)) (X Y : Fin 3 → S) :
    crossStar R (f X) (f Y) = f (crossStar R X Y) := by
  refine sub_eq_zero.mp ((isMetric_sphere (R := R) hω hstar hs hn).nondegenerate _ fun Z => ?_)
  obtain ⟨Z, rfl⟩ := hf Z
  rw [map_sub, LinearMap.sub_apply, hg, sphereForm_crossStar hs, sphereForm_crossStar hs, hdet,
    sub_self]

end Sphere

end MathlibExt.ThreeSymmetric
