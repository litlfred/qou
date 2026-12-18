import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.Tactic

/-!
# QOU.Core.UnitSphereInversion — inversion in the unit sphere, algebraically

Algebraic lemmas extracted from `QOU.Transcendental.MassTheory.HyperbolicVolumeInversion`
(per-theorem transcendental strangler, bean `qou-tnz6`, hyperbolic-volume family). There
they were stated over `ℝ`. Here they hold over any commutative ring `R`, with
`Ring.inverse` for `x⁻¹` (over a field `Ring.inverse = Inv.inv`, `Ring.inverse_eq_inv'`).

For `x : Fin 3 → R` put `n(x) = x₀² + x₁² + x₂²` and `σ(x) = n(x)⁻¹ · x`.

* `nsq_inversion`: `n(σ x) = n(x)⁻¹` when `n(x)` is a unit;
* `inversion_inversion`: `σ (σ x) = x` when `n(x)` is a unit;
* `det_householderEnd`, `det_scaledHouseholderEnd`, `det_inversionEnd`: basis-free over
  `Module.End R M` for any finite free `R`-module `M` (via stabilised direct-sum conjugation on
  `M × R`, avoiding any freeness assumption on `ker φ`), the Householder endomorphism
  `id − (2s) φ(·) x` with `s · φ(x) = 1` has determinant `−1`, and the derivative endomorphism
  `n⁻¹ id − 2 n⁻² ⟨x, ·⟩ x` of `σ` on `Fin 3 → R` has determinant `−n⁻³`.
* Over an ordered commutative ring: `n(x) > 0` and `σ(x)₂ > 0` when `x₂ > 0`, so `σ`
  preserves the upper half-space.

The archimedean step of the source file, that `σ` preserves the hyperbolic volume
`dx dy dz / z³` (change of variables for the Lebesgue measure, step T3), stays there.

No `sorry`, no axiom, no empirical input.

-- Ref: [thurston1978] Ch. 1 (the upper half-space model and its isometries)
-/

namespace QOU.Core.UnitSphereInversion

variable {R : Type*} [CommRing R]

/-- Euclidean squared norm on `Fin 3 → R`. -/
def nsq (x : Fin 3 → R) : R := x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2

/-- Inversion in the unit sphere: `σ(x) = n(x)⁻¹ · x`. -/
noncomputable def inversion (x : Fin 3 → R) : Fin 3 → R := Ring.inverse (nsq x) • x

theorem inversion_apply (x : Fin 3 → R) (j : Fin 3) :
    inversion x j = Ring.inverse (nsq x) * x j := by
  simp [inversion]

theorem inversion_apply_two (x : Fin 3 → R) : inversion x 2 = Ring.inverse (nsq x) * x 2 :=
  inversion_apply x 2

/-- `n(s · x) = s² n(x)`. -/
theorem nsq_smul (s : R) (x : Fin 3 → R) : nsq (s • x) = s ^ 2 * nsq x := by
  simp only [nsq, Pi.smul_apply, smul_eq_mul]; ring

/-- `n(σ x) = n(x)⁻¹`. -/
theorem nsq_inversion {x : Fin 3 → R} (hx : IsUnit (nsq x)) :
    nsq (inversion x) = Ring.inverse (nsq x) := by
  have h : Ring.inverse (nsq x) * nsq x = 1 := Ring.inverse_mul_cancel _ hx
  rw [inversion, nsq_smul]
  linear_combination Ring.inverse (nsq x) * h

/-- **`σ ∘ σ = id`** where `n(x)` is a unit. -/
theorem inversion_inversion {x : Fin 3 → R} (hx : IsUnit (nsq x)) :
    inversion (inversion x) = x := by
  have h : Ring.inverse (nsq x) * nsq x = 1 := Ring.inverse_mul_cancel _ hx
  have hinv : Ring.inverse (Ring.inverse (nsq x)) = nsq x :=
    Ring.inverse_unit (⟨Ring.inverse (nsq x), nsq x, h, by rw [mul_comm]; exact h⟩ : Rˣ)
  rw [inversion, nsq_inversion hx, hinv, inversion, smul_smul, mul_comm, h, one_smul]

section HouseholderEnd

variable {M : Type*} [AddCommGroup M] [Module R M]

/-- Basis-free Householder reflection endomorphism `id_M − (2s) φ(·) x` in `Module.End R M`. -/
def householderEnd (φ : M →ₗ[R] R) (x : M) (s : R) : Module.End R M :=
  LinearMap.id - (2 * s) • φ.smulRight x

theorem householderEnd_mul_self (φ : M →ₗ[R] R) (x : M) (s : R) (hs : s * φ x = 1) :
    householderEnd φ x s * householderEnd φ x s = 1 := by
  ext h
  simp only [Module.End.mul_apply, Module.End.one_apply, householderEnd, LinearMap.sub_apply,
    LinearMap.id_apply, LinearMap.smul_apply, LinearMap.smulRight_apply, map_sub, map_smul,
    smul_sub, smul_smul]
  have hcancel : (2 * s * φ h * (2 * s * φ x)) • x = (2 * (2 * s * φ h)) • x := by
    congr 1
    linear_combination (4 * s * φ h) * hs
  rw [hcancel]
  module

/-- Stabilised swap map on `M × R` exchanging the `R · x` component `s · φ(h)` of `h` with the
auxiliary coordinate `t ∈ R`, without assuming `ker φ` is free. -/
def householderStabMap (φ : M →ₗ[R] R) (x : M) (s : R) : (M × R) →ₗ[R] (M × R) where
  toFun p := (p.1 - (s * φ p.1) • x + p.2 • x, s * φ p.1)
  map_add' p q := by
    ext
    · simp only [Prod.fst_add, Prod.snd_add, map_add, mul_add, add_smul]
      abel
    · simp only [Prod.fst_add, Prod.snd_add, map_add, mul_add]
  map_smul' c p := by
    ext
    · simp only [Prod.smul_fst, Prod.smul_snd, map_smul, smul_eq_mul, RingHom.id_apply,
        smul_add, smul_sub, smul_smul]
      congr 2; congr 1; ring
    · simp only [Prod.smul_fst, Prod.smul_snd, map_smul, smul_eq_mul, RingHom.id_apply]
      ring

/-- When `s * φ x = 1`, `householderStabMap φ x s` is an involutive `R`-linear equivalence on
`M × R`. -/
def householderStabEquiv (φ : M →ₗ[R] R) (x : M) (s : R) (hs : s * φ x = 1) :
    (M × R) ≃ₗ[R] (M × R) where
  toLinearMap := householderStabMap φ x s
  invFun p := householderStabMap φ x s p
  left_inv := fun ⟨h, t⟩ => by
    have hφ : s * φ (h - (s * φ h) • x + t • x) = t := by
      simp only [map_add, map_sub, map_smul, smul_eq_mul]
      linear_combination (t - s * φ h) * hs
    refine Prod.ext ?_ hφ
    dsimp [householderStabMap]
    rw [hφ]
    abel
  right_inv := fun ⟨h, t⟩ => by
    have hφ : s * φ (h - (s * φ h) • x + t • x) = t := by
      simp only [map_add, map_sub, map_smul, smul_eq_mul]
      linear_combination (t - s * φ h) * hs
    refine Prod.ext ?_ hφ
    dsimp [householderStabMap]
    rw [hφ]
    abel

/-- Conjugation by `householderStabEquiv` carries `householderEnd φ x s × id_R` to
`id_M × (−id_R)` on `M × R`. -/
theorem householderStabEquiv_conj (φ : M →ₗ[R] R) (x : M) (s : R) (hs : s * φ x = 1) :
    ↑(householderStabEquiv φ x s hs) ∘ₗ
      LinearMap.prodMap (householderEnd φ x s) (LinearMap.id : Module.End R R) ∘ₗ
      ↑(householderStabEquiv φ x s hs).symm =
    LinearMap.prodMap (LinearMap.id : Module.End R M) (-LinearMap.id : Module.End R R) := by
  apply LinearMap.ext
  rintro ⟨h, t⟩
  have h1 : φ (h - (s * φ h) • x + t • x) = t * φ x := by
    simp only [map_add, map_sub, map_smul, smul_eq_mul]
    linear_combination -φ h * hs
  have h2t : (2 * s) • (t * φ x) • x = (2 * t) • x := by
    rw [smul_smul]; congr 1; linear_combination 2 * t * hs
  have h2 : s * φ (h - (s * φ h) • x + t • x - (2 * t) • x) = -t := by
    simp only [map_sub, map_add, map_smul, smul_eq_mul]
    linear_combination (-t - s * φ h) * hs
  refine Prod.ext ?_ ?_
  · change (householderStabMap φ x s
      (householderEnd φ x s (h - (s * φ h) • x + t • x), s * φ h)).1 = h
    simp only [householderEnd, LinearMap.sub_apply, LinearMap.id_apply, LinearMap.smul_apply,
      LinearMap.smulRight_apply, h1, h2t]
    dsimp [householderStabMap]
    rw [h2]
    module
  · change (householderStabMap φ x s
      (householderEnd φ x s (h - (s * φ h) • x + t • x), s * φ h)).2 = -t
    simp only [householderEnd, LinearMap.sub_apply, LinearMap.id_apply, LinearMap.smul_apply,
      LinearMap.smulRight_apply, h1, h2t]
    exact h2

/-- **Basis-free Householder determinant (`det = −1`)** over any commutative ring `R` and any
finite free `R`-module `M`, when `s * φ x = 1`. -/
theorem det_householderEnd [Module.Free R M] [Module.Finite R M]
    (φ : M →ₗ[R] R) (x : M) (s : R) (hs : s * φ x = 1) :
    LinearMap.det (householderEnd φ x s) = -1 := by
  have hconj := LinearMap.det_conj
    (LinearMap.prodMap (householderEnd φ x s) (LinearMap.id : Module.End R R))
    (householderStabEquiv φ x s hs)
  rw [householderStabEquiv_conj φ x s hs, LinearMap.det_prodMap, LinearMap.det_prodMap,
    LinearMap.det_id, LinearMap.det_id, LinearMap.det_ring, LinearMap.neg_apply,
    LinearMap.id_apply, mul_one, one_mul] at hconj
  exact hconj.symm

/-- **Basis-free scaled Householder determinant (`det = −s^{finrank}`)** over any commutative ring
`R` and any finite free `R`-module `M`. -/
theorem det_scaledHouseholderEnd [Module.Free R M] [Module.Finite R M]
    (φ : M →ₗ[R] R) (x : M) (s : R) (hs : s * φ x = 1) :
    LinearMap.det (s • householderEnd φ x s) = -(s ^ Module.finrank R M) := by
  rw [LinearMap.det_smul, det_householderEnd φ x s hs, mul_neg_one]

end HouseholderEnd

/-- Standard dot-product linear form `h ↦ x₀ h₀ + x₁ h₁ + x₂ h₂` on `Fin 3 → R`. -/
def dotForm (x : Fin 3 → R) : (Fin 3 → R) →ₗ[R] R :=
  x 0 • LinearMap.proj 0 + x 1 • LinearMap.proj 1 + x 2 • LinearMap.proj 2

@[simp]
theorem dotForm_self (x : Fin 3 → R) : dotForm x x = nsq x := by
  simp [dotForm, nsq, sq]

/-- Coordinate splitting `(Fin 3 → R) ≃ₗ[R] R × (R × R)` for constructive determinant scaling
without `StrongRankCondition` or classical case splits on `R`. -/
def fin3ProdEquiv : (Fin 3 → R) ≃ₗ[R] R × (R × R) where
  toFun v := (v 0, (v 1, v 2))
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  invFun p := ![p.1, p.2.1, p.2.2]
  left_inv v := by funext i; fin_cases i <;> rfl
  right_inv := fun ⟨_, _, _⟩ => rfl

theorem det_smul_id_fin3 (s : R) :
    LinearMap.det (s • (LinearMap.id : Module.End R (Fin 3 → R))) = s ^ 3 := by
  have hconj := LinearMap.det_conj (s • (LinearMap.id : Module.End R (Fin 3 → R))) fin3ProdEquiv
  have heq : ↑(fin3ProdEquiv (R := R)) ∘ₗ (s • (LinearMap.id : Module.End R (Fin 3 → R))) ∘ₗ
      ↑(fin3ProdEquiv (R := R)).symm =
      LinearMap.prodMap (s • (LinearMap.id : Module.End R R))
        (LinearMap.prodMap (s • (LinearMap.id : Module.End R R))
          (s • (LinearMap.id : Module.End R R))) := by
    apply LinearMap.ext; rintro ⟨a, b, c⟩; rfl
  rw [heq, LinearMap.det_prodMap, LinearMap.det_prodMap, LinearMap.det_ring,
    LinearMap.smul_apply, LinearMap.id_apply, smul_eq_mul, mul_one] at hconj
  simpa [pow_three, mul_assoc] using hconj.symm

/-- The endomorphism `n⁻¹ id − 2 n⁻² ⟨x, ·⟩ x` in `Module.End R (Fin 3 → R)`, the derivative of
unit-sphere inversion `σ` at `x`. -/
noncomputable def inversionEnd (x : Fin 3 → R) : Module.End R (Fin 3 → R) :=
  Ring.inverse (nsq x) • householderEnd (dotForm x) x (Ring.inverse (nsq x))

/-- **The Jacobian determinant of the inversion endomorphism is `−n⁻³`.** -/
theorem det_inversionEnd {x : Fin 3 → R} (hx : IsUnit (nsq x)) :
    LinearMap.det (inversionEnd x) = -(Ring.inverse (nsq x)) ^ 3 := by
  have hs : Ring.inverse (nsq x) * dotForm x x = 1 := by
    rw [dotForm_self]
    exact Ring.inverse_mul_cancel _ hx
  have hmul : inversionEnd x =
      (Ring.inverse (nsq x) • (LinearMap.id : Module.End R (Fin 3 → R))) *
        householderEnd (dotForm x) x (Ring.inverse (nsq x)) := by
    ext v i
    simp [inversionEnd]
  rw [hmul, map_mul, det_smul_id_fin3, det_householderEnd (dotForm x) x _ hs, mul_neg_one]

section Ordered

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- `n(x) > 0` when the height `x₂` is positive. -/
theorem nsq_pos_of_mem {x : Fin 3 → R} (hx : 0 < x 2) : 0 < nsq x := by
  unfold nsq; positivity

/-- **Inversion preserves the upper half-space**: `σ(x)₂ > 0` when `x₂ > 0` and `n(x)` is
a unit. -/
theorem inversion_mem {x : Fin 3 → R} (hx : 0 < x 2) (hu : IsUnit (nsq x)) :
    0 < inversion x 2 := by
  have hn := nsq_pos_of_mem hx
  have h : Ring.inverse (nsq x) * nsq x = 1 := Ring.inverse_mul_cancel _ hu
  have hs : 0 < Ring.inverse (nsq x) := pos_of_mul_pos_left (by rw [h]; exact one_pos) hn.le
  rw [inversion_apply_two]
  exact mul_pos hs hx

end Ordered

end QOU.Core.UnitSphereInversion
