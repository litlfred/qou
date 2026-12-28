import MathlibExt.ThreeSymmetricSchur
import MathlibExt.ThreeSymmetricSphere

/-!
# Invariant structures on the six-sphere

The isotropy group of `S⁶ = G₂/SU(3)` acts on the tangent space `ℂ³` as `SU(3)`, which is
irreducible. So the invariant metric is unique up to a scale, and the invariant almost complex
structure is unique up to a sign. Unlike the flag manifold, no nearly Kähler condition is needed.

As in `MathlibExt.ThreeSymmetricSphere`, the tangent space is `S³` for a commutative ring `S` with
an involution and a cube root of unity `ω`. Two kinds of elements of `𝔰𝔲(3)` are enough.

* `sphereTorus k`: the diagonal element with the entries `ω - ω²` and `-(ω - ω²)` outside `k`. The
  three of them separate the three coordinate lines (`torusParts_sphere`).
* `sphereSwap k`: the real rotation `E_{k+1,k} - E_{k,k+1}`. It compares the scales and the signs
  on two lines.

`sphere_unique` is the result. It assumes that `S` is spanned over `R` by `1` and `ω - ω²`, as `ℂ`
is over `ℝ`.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §4 (the sphere `S⁶`).
-/

namespace MathlibExt.ThreeSymmetric

section Sphere

variable (R : Type*) {S : Type*} [CommRing R] [CommRing S] [Algebra R S]

/-- The diagonal matrix with the entry `ω - ω²` at `k + 1` and `-(ω - ω²)` at `k + 2`. -/
def sphereTorus (ω : S) (k : Fin 3) : (Fin 3 → S) →ₗ[R] (Fin 3 → S) where
  toFun X i := (ω - ω * ω) * ((if i = k + 1 then X i else 0) - if i = k + 2 then X i else 0)
  map_add' X Y := funext fun i => by
    simp only [Pi.add_apply]; split_ifs <;> ring
  map_smul' c X := funext fun i => by
    simp only [Pi.smul_apply, RingHom.id_apply, Algebra.smul_def]
    split_ifs <;> ring

theorem sphereTorus_apply (ω : S) (k : Fin 3) (X : Fin 3 → S) (i : Fin 3) :
    sphereTorus R ω k X i =
      (ω - ω * ω) * ((if i = k + 1 then X i else 0) - if i = k + 2 then X i else 0) := rfl

/-- The rotation `E_{k+1,k} - E_{k,k+1}`. -/
def sphereSwap (k : Fin 3) : (Fin 3 → S) →ₗ[R] (Fin 3 → S) where
  toFun X i := (if i = k + 1 then X k else 0) - if i = k then X (k + 1) else 0
  map_add' X Y := funext fun i => by
    simp only [Pi.add_apply]; split_ifs <;> ring
  map_smul' c X := funext fun i => by
    simp only [Pi.smul_apply, RingHom.id_apply, Algebra.smul_def]; split_ifs <;> ring

theorem sphereSwap_apply (k : Fin 3) (X : Fin 3 → S) (i : Fin 3) :
    sphereSwap R k X i = (if i = k + 1 then X k else 0) - if i = k then X (k + 1) else 0 := rfl

/-- The coordinate line `k`. -/
def sphereLine (k : Fin 3) : Submodule R (Fin 3 → S) where
  carrier := {X | ∀ i, i ≠ k → X i = 0}
  add_mem' hX hY i hi := by rw [Pi.add_apply, hX i hi, hY i hi, add_zero]
  zero_mem' _ _ := rfl
  smul_mem' c X hX i hi := by rw [Pi.smul_apply, hX i hi, smul_zero]

variable {R}

theorem mem_sphereLine {k : Fin 3} {X : Fin 3 → S} :
    X ∈ sphereLine R k ↔ ∀ i, i ≠ k → X i = 0 := Iff.rfl

theorem single_mem_sphereLine (k : Fin 3) (x : S) : Pi.single k x ∈ sphereLine R (S := S) k :=
  fun i hi => Pi.single_eq_of_ne (M := fun _ => S) (i := k) (i' := i) hi x

theorem eq_single_of_mem {k : Fin 3} {X : Fin 3 → S} (hX : X ∈ sphereLine R k) :
    X = Pi.single k (X k) := funext fun i => by
  by_cases hi : i = k
  · subst hi; rw [Pi.single_eq_same]
  · rw [hX i hi, Pi.single_eq_of_ne hi]

variable {ω : S}

theorem theta_sq (hω : ω * ω + ω + 1 = 0) : (ω - ω * ω) * (ω - ω * ω) = -3 := by
  linear_combination (ω * ω - 3 * ω + 3) * hω

theorem twice_omegaMul (hω : ω * ω + ω + 1 = 0) (X : Fin 3 → S) (i : Fin 3) :
    twice (omegaMul R ω) X i = (ω - ω * ω) * X i := by
  change (2 : R) • (ω * X i) + X i = _
  rw [Algebra.smul_def, map_ofNat]
  linear_combination X i * hω

/-- **The three diagonal elements separate the three coordinate lines.** -/
theorem torusParts_sphere [Invertible (3 : R)] (hω : ω * ω + ω + 1 = 0) :
    TorusParts (omegaMul R ω) (sphereLine R) (sphereTorus R ω) where
  iSup_eq := by
    refine eq_top_iff.mpr fun X _ => ?_
    rw [show X = ∑ k, Pi.single k (X k) from (Finset.univ_sum_single X).symm]
    exact sum_mem fun k _ => Submodule.mem_iSup_of_mem k (single_mem_sphereLine k _)
  mem_iff k X := by
    have hθ : ∀ x : S, (ω - ω * ω) * x = 0 → x = 0 := fun x hx => by
      refine (isUnit_of_invertible (3 : R)).smul_eq_zero.mp ?_
      rw [Algebra.smul_def, map_ofNat]
      linear_combination (-(ω - ω * ω)) * hx + x * theta_sq hω
    constructor
    · intro hX
      refine funext fun i => ?_
      rw [sphereTorus_apply]
      by_cases hi : i = k
      · subst hi; simp
      · rw [hX i hi]; simp
    · intro hX i hi
      have h1 := hθ _ (congrFun hX i)
      have h2 : i = k + 1 ∧ i ≠ k + 2 ∨ i ≠ k + 1 ∧ i = k + 2 := by
        omega
      rcases h2 with ⟨h3, h4⟩ | ⟨h3, h4⟩
      · rwa [if_pos h3, if_neg h4, sub_zero] at h1
      · rwa [if_neg h3, if_pos h4, zero_sub, neg_eq_zero] at h1
  next k X hX := funext fun i => by
    rw [sphereTorus_apply, Pi.neg_apply, twice_omegaMul hω]
    by_cases hi : i = k
    · have h3 : i ≠ k + 1 + 1 := by omega
      have h4 : i = k + 1 + 2 := by omega
      rw [if_neg h3, if_pos h4]; ring
    · rw [hX i hi]; simp
  sq k l hl X hX := funext fun i => by
    rw [sphereTorus_apply, sphereTorus_apply, Pi.neg_apply, Pi.smul_apply, Algebra.smul_def,
      map_ofNat]
    by_cases hi : i = l
    · have h2 : i = k + 1 ∧ i ≠ k + 2 ∨ i ≠ k + 1 ∧ i = k + 2 := by omega
      rcases h2 with ⟨h3, h4⟩ | ⟨h3, h4⟩
      · simp only [if_pos h3, if_neg h4]; linear_combination X i * theta_sq hω
      · simp only [if_neg h3, if_pos h4]; linear_combination X i * theta_sq hω
    · rw [hX i hi]; simp

variable [StarRing S] [Star R] [TrivialStar R] [StarModule R S] {τ : S →ₗ[R] R}

/-- The metric is invariant under the diagonal elements. -/
theorem sphereForm_torus (hstar : star ω = ω * ω) (k : Fin 3)
    (X Y : Fin 3 → S) :
    sphereForm τ (sphereTorus R ω k X) Y = -sphereForm τ X (sphereTorus R ω k Y) := by
  have h4 : star (ω * ω) = ω := by rw [← hstar, star_star]
  rw [sphereForm_apply, sphereForm_apply, ← map_neg, ← Finset.sum_neg_distrib]
  congr 1
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [sphereTorus_apply, sphereTorus_apply, star_mul, star_sub (ω : S), h4, hstar]
  split_ifs <;> simp only [sub_zero, zero_sub, sub_self, star_neg, star_zero] <;> ring

/-- **Every invariant structure on the six-sphere is standard** (Butruille, §4). Let `g'` be a
symmetric form and `J'` an operator with square `-3` that is skew for `g'`, both invariant under the
diagonal elements and the rotations of `𝔰𝔲(3)`. If `g' ≠ 0`, then `g'` is a multiple of the metric
and `J' = ± (2s + 1)`. -/
theorem sphere_unique [Invertible (2 : R)] [Invertible (3 : R)] [IsDomain R]
    (hω : ω * ω + ω + 1 = 0) (hstar : star ω = ω * ω)
    (hs : ∀ x, τ (star x) = τ x) (hspan : ∀ x : S, ∃ p q : R, x = p • 1 + q • (ω - ω * ω))
    (h1 : IsUnit (τ 1)) {g' : LinearMap.BilinForm R (Fin 3 → S)}
    {J' : (Fin 3 → S) →ₗ[R] (Fin 3 → S)} (hsymm : ∀ X Y, g' X Y = g' Y X) (hne : g' ≠ 0)
    (hgT : ∀ k X Y, g' (sphereTorus R ω k X) Y = -g' X (sphereTorus R ω k Y))
    (hgS : ∀ k X Y, g' (sphereSwap R k X) Y = -g' X (sphereSwap R k Y))
    (hJT : ∀ k X, J' (sphereTorus R ω k X) = sphereTorus R ω k (J' X))
    (hJS : ∀ k X, J' (sphereSwap R k X) = sphereSwap R k (J' X))
    (hJ : ∀ X, J' (J' X) = -((3 : R) • X)) (hskew : ∀ X Y, g' (J' X) Y = -g' X (J' Y)) :
    (∃ c : R, g' = c • sphereForm τ) ∧
      (J' = twice (omegaMul R ω) ∨ J' = -twice (omegaMul R ω)) := by
  have hT := torsion_sphere (R := R) hω hstar
  have hP := torusParts_sphere (R := R) hω
  have h2 : ∀ r : R, 2 * r = 0 → r = 0 := fun r =>
    (isUnit_of_invertible (2 : R)).mul_right_eq_zero.mp
  have h3 : ∀ r : R, 3 * r = 0 → r = 0 := fun r =>
    (isUnit_of_invertible (3 : R)).mul_right_eq_zero.mp
  have hstab : ∀ k, ∀ X ∈ sphereLine R (S := S) k, twice (omegaMul R ω) X ∈ sphereLine R k :=
    fun k X hX i hi => by rw [twice_omegaMul hω, hX i hi, mul_zero]
  let v : Fin 3 → Fin 3 → S := fun k => Pi.single k 1
  have hv : ∀ k, v k ∈ sphereLine R (S := S) k := fun k => single_mem_sphereLine k 1
  have hsp : ∀ k, ∀ X ∈ sphereLine R (S := S) k,
      ∃ p q : R, X = p • v k + q • twice (omegaMul R ω) (v k) := fun k X hX => by
    obtain ⟨p, q, hpq⟩ := hspan (X k)
    refine ⟨p, q, funext fun i => ?_⟩
    rw [Pi.add_apply, Pi.smul_apply, Pi.smul_apply, twice_omegaMul hω]
    by_cases hi : i = k
    · subst hi; simp only [v, Pi.single_eq_same, mul_one]; exact hpq
    · simp only [v, Pi.single_eq_of_ne hi, hX i hi, smul_zero, mul_zero, add_zero]
  have hgv : ∀ k, sphereForm τ (v k) (v k) = τ 1 := fun k => by
    rw [sphereForm_apply, Finset.sum_eq_single k (fun j _ hj => by
      simp only [v, Pi.single_eq_of_ne hj, zero_mul]) (fun h => absurd (Finset.mem_univ k) h)]
    simp only [v, Pi.single_eq_same, star_one, mul_one]
  have hsg : ∀ X Y, sphereForm τ X Y = sphereForm τ Y X := fun X Y => by
    rw [sphereForm_apply, sphereForm_apply, ← hs, star_sum]
    congr 1
    exact Finset.sum_congr rfl fun i _ => by rw [star_mul, star_star]
  have hm := fun k X (hX : X ∈ sphereLine R (S := S) k) Y =>
    hP.metric_eq (g := sphereForm τ) (g' := g') hT h2 h3 hstab hsg
      (sphereForm_torus hstar) hsymm hgT hv hsp k hX Y
  -- the rotations take one basis vector to the next
  have hsw : ∀ k, sphereSwap R k (v k) = v (k + 1) := fun k => funext fun i => by
    have h5 : k + 1 ≠ k := by omega
    rw [sphereSwap_apply]
    simp only [v, Pi.single_eq_same, Pi.single_eq_of_ne h5, ite_self, sub_zero]
    by_cases hi : i = k + 1
    · subst hi; rw [if_pos rfl, Pi.single_eq_same]
    · rw [if_neg hi, Pi.single_eq_of_ne hi]
  have hsw' : ∀ k, sphereSwap R k (v (k + 1)) = -v k := fun k => funext fun i => by
    have h5 : k ≠ k + 1 := by omega
    rw [sphereSwap_apply, Pi.neg_apply]
    simp only [v, Pi.single_eq_same, Pi.single_eq_of_ne h5, ite_self, zero_sub]
    by_cases hi : i = k
    · subst hi; rw [if_pos rfl, Pi.single_eq_same]
    · rw [if_neg hi, Pi.single_eq_of_ne hi]
  have hstep : ∀ k, g' (v (k + 1)) (v (k + 1)) = g' (v k) (v k) := fun k => by
    have h5 := hgS k (v k) (v (k + 1))
    rwa [hsw, hsw', map_neg, neg_neg] at h5
  have hall : ∀ k, g' (v k) (v k) = g' (v 0) (v 0) := fun k => by
    fin_cases k
    · rfl
    · exact hstep 0
    · exact (hstep 1).trans (hstep 0)
  have hgg : τ 1 • g' = g' (v 0) (v 0) • sphereForm τ := by
    refine sub_eq_zero.mp (linearMap_eq_zero_of_iSup hP.iSup_eq _ fun k X hX => ?_)
    refine LinearMap.ext fun Y => ?_
    have h5 := hm k X hX Y
    rw [hgv, hall] at h5
    exact sub_eq_zero.mpr h5
  have h0 : g' (v 0) (v 0) ≠ 0 := fun h0 => hne (by
    rw [h0, zero_smul] at hgg
    exact h1.smul_eq_zero.mp hgg)
  refine ⟨⟨↑h1.unit⁻¹ * g' (v 0) (v 0), ?_⟩, ?_⟩
  · rw [mul_smul, ← hgg, smul_smul, IsUnit.val_inv_mul, one_smul]
  choose ε hε hεJ using fun k => hP.complex_eq hT (isUnit_of_invertible (2 : R)).ne_zero
    (isUnit_of_invertible (3 : R)).ne_zero hstab hsymm hgT hJT hJ hskew hv hsp k
    (by rw [hall]; exact h0)
  -- the rotations commute with multiplication by `ω - ω²`, so the signs agree
  have hεs : ∀ k, ε (k + 1) = ε k := fun k => by
    have h5 := hJS k (v k)
    have h6 : sphereSwap R k (twice (omegaMul R ω) (v k)) = twice (omegaMul R ω) (v (k + 1)) := by
      rw [← hsw k]
      refine funext fun i => ?_
      rw [twice_omegaMul hω, sphereSwap_apply, sphereSwap_apply, twice_omegaMul hω,
        twice_omegaMul hω]
      split_ifs <;> ring
    rw [hsw, hεJ _ _ (hv _), hεJ _ _ (hv _), map_smul, h6, ← sub_eq_zero, ← sub_smul] at h5
    have h7 := (hP.form_values hT h2 hstab hsymm hgT (hv (k + 1))).2
    have h8 := congrArg (fun W => g' W (twice (omegaMul R ω) (v (k + 1)))) h5
    simp only [map_smul, LinearMap.smul_apply, smul_eq_mul, h7, hall, map_zero,
      LinearMap.zero_apply] at h8
    exact sub_eq_zero.mp ((mul_eq_zero.mp h8).resolve_right
      (mul_ne_zero (isUnit_of_invertible (3 : R)).ne_zero h0))
  have hεa : ∀ k, ε k = ε 0 := fun k => by
    fin_cases k
    · rfl
    · exact hεs 0
    · exact (hεs 1).trans (hεs 0)
  have hJe : J' = ε 0 • twice (omegaMul R ω) := by
    refine sub_eq_zero.mp (linearMap_eq_zero_of_iSup hP.iSup_eq _ fun k X hX => ?_)
    rw [LinearMap.sub_apply, hεJ k X hX, hεa, LinearMap.smul_apply, sub_self]
  rcases mul_self_eq_one_iff.mp (hε 0) with h6 | h6
  · left; rw [hJe, h6, one_smul]
  · right; rw [hJe, h6]; module

end Sphere

end MathlibExt.ThreeSymmetric
