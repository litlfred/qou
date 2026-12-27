import MathlibExt.ThreeSymmetricClosedForm
import Mathlib.LinearAlgebra.Dual.Lemmas

/-!
# The Ricci tensor of a homogeneous nearly Kähler space of dimension 6

Butruille's Lemma 5.1 uses that a nearly Kähler metric in dimension 6 is Einstein with positive
scalar curvature (Gray). This file proves it in algebraic form for a reductive pair `𝔤 = 𝔥 ⊕ 𝔪`, over a
commutative ring in which `2` is invertible.

The data are the Levi-Civita connection `Λ : 𝔪 → End 𝔪`, the action `D x y` of `[x, y]_𝔥` on `𝔪`,
the complex structure `J`, and the tensor `P x y = (∇_x J) y`, which is skew (the nearly Kähler identity).

* `ricci_eq_zero`: a curvature tensor with values in `𝔰𝔲(n)` has Ricci tensor zero.
* `ricci_nearlyKahler`: if `∇ P` is given by the metric and `J` with a constant `κ`, then the Ricci
  tensor is `(dim 𝔪 - 1) κ g`. The curvature acts on `J` and `P` in the same way as `κ` times that of
  the round sphere. So the difference of the two has values in `𝔰𝔲(3)`, and its Ricci tensor is zero.
* `no_closed_oneForm`: such a pair has no invariant closed one-form except zero. This replaces the
  use of Myers' theorem for one-forms.

The formula for `∇ P` (hypothesis `hdP`) and the fact that the symmetries of `J` and `P` have
complex trace zero (hypothesis `hsu`) are hypotheses here. In dimension 6 they are known consequences of the
nearly Kähler identity. This file does not prove them.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, Section 2 and Lemma 5.1.
-/

namespace MathlibExt.ThreeSymmetric

open Module

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- Maps that are adjoint for a non-degenerate form have the same trace. -/
theorem trace_eq_of_adjoint [Module.Free R M] [Module.Finite R M] {g : LinearMap.BilinForm R M}
    (hg : Function.Bijective g) {A B : Module.End R M} (h : ∀ x y, g (A x) y = g x (B y)) :
    LinearMap.trace R M A = LinearMap.trace R M B := by
  let e : M ≃ₗ[R] Dual R M := LinearEquiv.ofBijective g hg
  rw [← LinearMap.trace_transpose' B, ← LinearMap.trace_conj' A e]
  congr 1
  refine LinearMap.ext fun f => LinearMap.ext fun y => ?_
  obtain ⟨x, rfl⟩ := e.surjective f
  rw [LinearEquiv.conj_apply_apply, e.symm_apply_apply]
  exact h x y

/-- The map `x ↦ W(x, y) z`, whose trace is the Ricci tensor. -/
def ricciMap (W : M →ₗ[R] M →ₗ[R] Module.End R M) (y z : M) : Module.End R M := (W.flip y).flip z

/-- The Ricci tensor of `W`. -/
noncomputable def ricci (W : M →ₗ[R] M →ₗ[R] Module.End R M) (y z : M) : R :=
  LinearMap.trace R M (ricciMap W y z)

section flat

variable {g : LinearMap.BilinForm R M} {W : M →ₗ[R] M →ₗ[R] Module.End R M} {J : Module.End R M}
  (h2 : IsUnit (2 : R)) (hsymm : ∀ x y, g x y = g y x)
  (hanti : ∀ x y z, W x y z = -W y x z) (hskew : ∀ x y z t, g (W x y z) t = -g z (W x y t))
  (hbianchi : ∀ x y z, W x y z + W y z x + W z x y = 0)
include h2 hsymm hanti hskew hbianchi

/-- The pair symmetry of a curvature tensor. -/
theorem pair_symm (x y z t : M) : g (W x y z) t = g (W z t x) y := by
  have a : ∀ x y z t, g (W x y z) t = -g (W y x z) t := fun x y z t => by
    rw [hanti, map_neg, LinearMap.neg_apply]
  have s : ∀ x y z t, g (W x y z) t = -g (W x y t) z := fun x y z t => by rw [hskew, hsymm]
  have b : ∀ x y z t, g (W x y z) t + g (W y z x) t + g (W z x y) t = 0 := fun x y z t => by
    rw [← LinearMap.add_apply, ← LinearMap.add_apply, ← map_add, ← map_add, hbianchi, map_zero,
      LinearMap.zero_apply]
  refine h2.mul_left_cancel ?_
  linear_combination b x y z t - b t x y z + b y z t x - b z t x y - s y z x t - a z x y t +
    s x z y t + a y t x z - s t y x z + s t x y z - s x y t z - s z t y x +
    2 * s x y z t

variable [Module.Free R M] [Module.Finite R M] (hg : Function.Bijective g)
include hg

theorem ricci_symm (y z : M) : ricci W y z = ricci W z y :=
  trace_eq_of_adjoint hg fun x t => by
    change g (W x y z) t = g x (W t z y)
    rw [pair_symm h2 hsymm hanti hskew hbianchi, hanti, map_neg, LinearMap.neg_apply, hskew,
      neg_neg]

/-- **A curvature tensor with values in `𝔰𝔲(n)` has Ricci tensor zero.** -/
theorem ricci_eq_zero (hJ : ∀ x, J (J x) = -x) (hgJ : ∀ x y, g (J x) y = -g x (J y))
    (hWJ : ∀ x y z, W x y (J z) = J (W x y z))
    (htr : ∀ x y, LinearMap.trace R M (J * W x y) = 0) (y z : M) : ricci W y z = 0 := by
  have hsep : ∀ x, (∀ t, g x t = 0) → x = 0 := fun x hx =>
    hg.1 (by rw [map_zero]; exact LinearMap.ext hx)
  -- `W` is also `J`-invariant in the first pair
  have hJJ : ∀ x y z, W (J x) y z = -W x (J y) z := fun x y z => by
    refine eq_neg_of_add_eq_zero_left (hsep _ fun t => ?_)
    have p := pair_symm h2 hsymm hanti hskew hbianchi
    rw [map_add, LinearMap.add_apply, p (J x) y, p x (J y), hWJ, hgJ, neg_add_cancel]
  -- the trace of `J W(y, w)` by the Bianchi identity
  have h1 : ∀ y w, ricci W w (J y) - ricci W y (J w) = 0 := fun y w => by
    rw [← htr y w, ricci, ricci, ← map_sub]
    congr 1
    refine LinearMap.ext fun x => ?_
    change W x w (J y) - W x y (J w) = J (W y w x)
    rw [hWJ, hWJ, ← map_sub]
    congr 1
    have h := hbianchi x y w
    rw [hanti w x y] at h
    rw [← sub_eq_zero, ← neg_eq_zero, ← h]
    abel
  have h3 : ∀ y w, ricci W y (J w) = -ricci W (J y) w := fun y w => by
    have e1 : ricciMap W y (J w) = J * ricciMap W y w := LinearMap.ext fun x => hWJ x y w
    have e2 : ricciMap W y w * J = -ricciMap W (J y) w := LinearMap.ext fun x => hJJ x y w
    rw [ricci, e1, LinearMap.trace_mul_comm, e2, map_neg, ricci]
  have h4 : ∀ y w, ricci W (J y) w = 0 := fun y w => by
    refine h2.mul_right_eq_zero.1 ?_
    linear_combination h1 y w + h3 y w - ricci_symm h2 hsymm hanti hskew hbianchi hg w (J y)
  have h5 := h4 (-J y) z
  rwa [map_neg, hJ, neg_neg] at h5

end flat

/-! ### The curvature of a reductive pair -/

/-- The curvature tensor `R(x, y) = [Λ x, Λ y] - Λ [x, y]_𝔪 - ad [x, y]_𝔥` of the connection `Λ`,
where `[x, y]_𝔪 = Λ x y - Λ y x` and `D x y` is the action of `[x, y]_𝔥` on `𝔪`. -/
def curvature (Λ : M →ₗ[R] Module.End R M) (D : M →ₗ[R] M →ₗ[R] Module.End R M) :
    M →ₗ[R] M →ₗ[R] Module.End R M :=
  LinearMap.mk₂ R (fun x y => Λ x * Λ y - Λ y * Λ x - Λ (Λ x y - Λ y x) - D x y)
    (fun x x' y => by simp only [map_add, map_sub, LinearMap.add_apply, add_mul, mul_add]; abel)
    (fun c x y => by
      simp only [map_smul, map_sub, LinearMap.smul_apply, smul_mul_assoc, mul_smul_comm, smul_sub])
    (fun x y y' => by simp only [map_add, map_sub, LinearMap.add_apply, add_mul, mul_add]; abel)
    (fun c x y => by
      simp only [map_smul, map_sub, LinearMap.smul_apply, smul_mul_assoc, mul_smul_comm, smul_sub])

theorem curvature_apply (Λ : M →ₗ[R] Module.End R M) (D : M →ₗ[R] M →ₗ[R] Module.End R M)
    (x y z : M) : curvature Λ D x y z =
      Λ x (Λ y z) - Λ y (Λ x z) - Λ (Λ x y - Λ y x) z - D x y z := rfl

/-- The curvature tensor `g(y, z) x - g(x, z) y` of the round sphere. -/
def roundCurvature (g : LinearMap.BilinForm R M) : M →ₗ[R] M →ₗ[R] Module.End R M :=
  LinearMap.mk₂ R (fun x y => (g y).smulRight x - (g x).smulRight y)
    (fun x x' y => LinearMap.ext fun z => by
      simp only [LinearMap.sub_apply, LinearMap.add_apply, LinearMap.smulRight_apply, map_add]
      module)
    (fun c x y => LinearMap.ext fun z => by
      simp only [LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.smulRight_apply, map_smul,
        smul_eq_mul]
      module)
    (fun x y y' => LinearMap.ext fun z => by
      simp only [LinearMap.sub_apply, LinearMap.add_apply, LinearMap.smulRight_apply, map_add]
      module)
    (fun c x y => LinearMap.ext fun z => by
      simp only [LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.smulRight_apply, map_smul,
        smul_eq_mul]
      module)

theorem roundCurvature_apply (g : LinearMap.BilinForm R M) (x y z : M) :
    roundCurvature g x y z = g y z • x - g x z • y := rfl

theorem ricci_round [Module.Free R M] [Module.Finite R M] (g : LinearMap.BilinForm R M)
    (hsymm : ∀ x y, g x y = g y x) (y z : M) :
    ricci (roundCurvature g) y z = ((finrank R M : R) - 1) * g y z := by
  have h : ricciMap (roundCurvature g) y z = g y z • 1 - (g z).smulRight y :=
    LinearMap.ext fun x => by
      change g y z • x - g x z • y = g y z • x - g z x • y
      rw [hsymm x z]
  rw [ricci, h, map_sub, map_smul, LinearMap.trace_one, LinearMap.trace_smulRight, smul_eq_mul,
    hsymm z y]
  ring

section nearlyKahler

variable {g : LinearMap.BilinForm R M} {Λ : M →ₗ[R] Module.End R M}
  {D : M →ₗ[R] M →ₗ[R] Module.End R M} {J : Module.End R M} {P : M →ₗ[R] M →ₗ[R] M} {κ : R}

/-- **The Ricci tensor of a nearly Kähler structure is `5 κ g`.** -/
theorem ricci_nearlyKahler [Module.Free R M] [Module.Finite R M] (hg : Function.Bijective g)
    (h2 : IsUnit (2 : R)) (hsymm : ∀ x y, g x y = g y x)
    -- the connection
    (hΛ : ∀ x y z, g (Λ x y) z = -g y (Λ x z))
    (hjacobi : ∀ x y z, curvature Λ D x y z + curvature Λ D y z x + curvature Λ D z x y = 0)
    (hDanti : ∀ x y, D x y = -D y x) (hD : ∀ x y z t, g (D x y z) t = -g z (D x y t))
    -- the structure
    (hJ : ∀ x, J (J x) = -x) (hgJ : ∀ x y, g (J x) y = -g x (J y))
    (hDJ : ∀ x y z, D x y (J z) = J (D x y z))
    (hDP : ∀ x y z w, D x y (P z w) = P (D x y z) w + P z (D x y w))
    (hdJ : ∀ x y, Λ x (J y) - J (Λ x y) = P x y) (hP : ∀ x y, P x y = -P y x)
    (hdP : ∀ x y z, Λ x (P y z) - P (Λ x y) z - P y (Λ x z) =
      -κ • (g x y • J z - g x z • J y + g (J y) z • x))
    (hsu : ∀ A : Module.End R M, (∀ x y, g (A x) y = -g x (A y)) → (∀ x, A (J x) = J (A x)) →
      (∀ x y, A (P x y) = P (A x) y + P x (A y)) → LinearMap.trace R M (J * A) = 0) (y z : M) :
    ricci (curvature Λ D) y z = ((finrank R M : R) - 1) * κ * g y z := by
  let W := curvature Λ D - κ • roundCurvature g
  have hWa : ∀ x y z, W x y z = Λ x (Λ y z) - Λ y (Λ x z) - Λ (Λ x y - Λ y x) z - D x y z -
      κ • (g y z • x - g x z • y) := fun x y z => rfl
  have hsub : ricci W y z = ricci (curvature Λ D) y z - κ * ricci (roundCurvature g) y z := by
    rw [ricci, ricci, ricci, ← smul_eq_mul, ← map_smul, ← map_sub]
    rfl
  have hskew : ∀ x y z t, g (W x y z) t = -g z (W x y t) := fun x y z t => by
    simp only [hWa, map_sub, map_smul, LinearMap.sub_apply, LinearMap.smul_apply, smul_eq_mul]
    rw [hΛ, hΛ, hΛ, hΛ, hΛ, hΛ, hD, hsymm z x, hsymm z y]
    ring
  have hWJ : ∀ x y z, W x y (J z) = J (W x y z) := fun x y z => by
    have a : ∀ x y, Λ x (J y) = J (Λ x y) + P x y := fun x y => by rw [← hdJ]; abel
    have b : ∀ x y z, Λ x (P y z) = P (Λ x y) z + P y (Λ x z) -
        κ • (g x y • J z - g x z • J y + g (J y) z • x) := fun x y z => by
      have := hdP x y z
      rw [neg_smul] at this
      rw [sub_eq_add_neg _ (κ • _), ← this]; abel
    simp only [hWa, a, b, hDJ, map_add, map_sub, map_smul, LinearMap.sub_apply]
    rw [hsymm y x, hgJ x, hgJ y]
    module
  have hPg : ∀ x y z, g (P x y) z = -g (P x z) y := fun x y z => by
    rw [← hdJ, ← hdJ, map_sub, map_sub, LinearMap.sub_apply, LinearMap.sub_apply]
    linear_combination hΛ x (J y) z - hgJ (Λ x y) z + hΛ x (J z) y - hgJ (Λ x z) y +
      hsymm (Λ x y) (J z) + hsymm (Λ x z) (J y)
  have hx : ∀ y z w, g (J (Λ y z)) w = -g (J z) (Λ y w) - g y (P z w) := fun y z w => by
    have e1 : g (P y w) z = g (Λ y (J w)) z - g (J (Λ y w)) z := by
      rw [← hdJ, map_sub, LinearMap.sub_apply]
    have e2 : g (P z y) w = -g (P y z) w := by rw [hP, map_neg, LinearMap.neg_apply]
    linear_combination hgJ (Λ y z) w - hΛ y z (J w) + hsymm z (Λ y (J w)) - e1 + hPg y w z -
      hPg z y w + e2 - hgJ (Λ y w) z - hsymm (Λ y w) (J z) + hsymm y (P z w) +
      2 * hgJ (Λ y w) z + 2 * hPg z w y - 2 * e2
  have hWP : ∀ x y z w, W x y (P z w) = P (W x y z) w + P z (W x y w) := fun x y z w => by
    have a : ∀ x y, Λ x (J y) = J (Λ x y) + P x y := fun x y => by rw [← hdJ]; abel
    have b : ∀ x y z, Λ x (P y z) = P (Λ x y) z + P y (Λ x z) -
        κ • (g x y • J z - g x z • J y + g (J y) z • x) := fun x y z => by
      have := hdP x y z
      rw [neg_smul] at this
      rw [sub_eq_add_neg _ (κ • _), ← this]; abel
    simp only [hWa, a, b, hDP, map_add, map_sub, map_smul, LinearMap.sub_apply,
      LinearMap.smul_apply]
    rw [hx y z w, hx x z w, hP z x, hP z y, hΛ x y z, hΛ x y w, hΛ y x z, hΛ y x w]
    module
  have hW0 : ricci W y z = 0 := by
    refine ricci_eq_zero h2 hsymm (fun x y z => ?_) hskew (fun x y z => ?_) hg hJ hgJ hWJ
      (fun x y => hsu _ (hskew x y) (hWJ x y) (hWP x y)) y z
    · rw [hWa, hWa, hDanti, ← neg_sub (Λ y x), map_neg, LinearMap.neg_apply, LinearMap.neg_apply]
      module
    · have e : ∀ x y z, W x y z = curvature Λ D x y z - κ • (g y z • x - g x z • y) :=
        fun x y z => rfl
      rw [e, e, e, ← sub_eq_zero.2 (hjacobi x y z), hsymm z y, hsymm z x, hsymm y x]
      module
  rw [hsub, ricci_round g hsymm] at hW0
  linear_combination hW0

/-- **A homogeneous nearly Kähler structure has no invariant closed one-form.** The hypothesis
`hpos` holds over `ℝ` for `κ > 0`: `A` is symmetric, so the trace of `A ∘ A` is a sum of squares. -/
theorem no_closed_oneForm [Module.Free R M] [Module.Finite R M] (hg : Function.Bijective g)
    (h2 : IsUnit (2 : R)) (hsymm : ∀ x y, g x y = g y x)
    -- the connection
    (hΛ : ∀ x y z, g (Λ x y) z = -g y (Λ x z))
    (hjacobi : ∀ x y z, curvature Λ D x y z + curvature Λ D y z x + curvature Λ D z x y = 0)
    (hDanti : ∀ x y, D x y = -D y x) (hD : ∀ x y z t, g (D x y z) t = -g z (D x y t))
    -- the structure
    (hJ : ∀ x, J (J x) = -x) (hgJ : ∀ x y, g (J x) y = -g x (J y))
    (hDJ : ∀ x y z, D x y (J z) = J (D x y z))
    (hDP : ∀ x y z w, D x y (P z w) = P (D x y z) w + P z (D x y w))
    (hdJ : ∀ x y, Λ x (J y) - J (Λ x y) = P x y) (hP : ∀ x y, P x y = -P y x)
    (hdP : ∀ x y z, Λ x (P y z) - P (Λ x y) z - P y (Λ x z) =
      -κ • (g x y • J z - g x z • J y + g (J y) z • x))
    (hsu : ∀ A : Module.End R M, (∀ x y, g (A x) y = -g x (A y)) → (∀ x, A (J x) = J (A x)) →
      (∀ x y, A (P x y) = P (A x) y + P x (A y)) → LinearMap.trace R M (J * A) = 0)
    -- the closed form `g(v, ·)`
    {v : M} (hDv : ∀ x y, D x y v = 0) (hclosed : ∀ x y, g (Λ x v) y = g (Λ y v) x)
    (hpos : ∀ (A : Module.End R M) (w : M), (∀ x y, g (A x) y = g (A y) x) →
      ((finrank R M : R) - 1) * κ * g w w + LinearMap.trace R M (A * A) = 0 → w = 0) : v = 0 := by
  refine eq_zero_of_ricci (fun x hx => hg.1 (by rw [map_zero]; exact LinearMap.ext hx)) hΛ h2 hsymm
    hclosed ?_ hpos
  rw [← ricci_nearlyKahler hg h2 hsymm hΛ hjacobi hDanti hD hJ hgJ hDJ hDP hdJ hP hdP hsu v v,
    ricci]
  congr 1
  refine LinearMap.ext fun x => ?_
  change _ = curvature Λ D x v v
  rw [jacobi_apply, curvature_apply, hDv, LinearMap.zero_apply]

end nearlyKahler

end MathlibExt.ThreeSymmetric
