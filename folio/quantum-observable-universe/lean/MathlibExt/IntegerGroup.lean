import Mathlib.Algebra.Group.Submonoid.Units
import Mathlib.LinearAlgebra.Determinant

/-!
# The linear maps that preserve the integral vectors

Let `R → K` be a homomorphism of commutative rings, for example the inclusion of the ring of
integers of a number field.  The units of the monoid of the endomorphisms of `K ^ κ` that map the
vectors with coordinates in `R` to such vectors are the group `GL(R ^ κ)` in `GL(K ^ κ)`.

* `GeneralLinear.integralEnd`: the monoid.
* `GeneralLinear.det_integral`: its elements have determinants in `R`.
* `GeneralLinear.countable_glk`: `GL_N(K)` is countable if `K` is.
-/

namespace MathlibExt.GeneralLinear

/-- The group `GL_n(K)`. -/
abbrev GLK (K : Type) [CommRing K] (κ : Type) : Type := ((κ → K) →ₗ[K] κ → K)ˣ

variable (R K : Type) [CommRing R] [CommRing K] [Algebra R K] (κ : Type)

/-- The linear maps that preserve the vectors with coordinates in `R`. -/
def integralEnd : Submonoid ((κ → K) →ₗ[K] κ → K) where
  carrier := {x | ∀ v : κ → R, ∃ w : κ → R, x (fun i => algebraMap R K (v i)) =
    fun i => algebraMap R K (w i)}
  one_mem' v := ⟨v, rfl⟩
  mul_mem' {x y} hx hy v := by
    obtain ⟨w, hw⟩ := hy v
    obtain ⟨u, hu⟩ := hx w
    exact ⟨u, by rw [Module.End.mul_apply, hw, hu]⟩

variable {R K κ}

/-- The monoid depends only on the image of `R` in `K`. -/
theorem integralEnd_congr {S : Type} [CommRing S] [Algebra S K]
    (h : ∀ x : K, (∃ r : R, algebraMap R K r = x) ↔ ∃ s : S, algebraMap S K s = x) :
    integralEnd R K κ = integralEnd S K κ := by
  have h₁ (v : κ → K) : (∃ w : κ → R, v = fun i => algebraMap R K (w i)) ↔
      ∃ w : κ → S, v = fun i => algebraMap S K (w i) := by
    constructor
    · rintro ⟨w, rfl⟩
      choose u hu using fun i => (h _).1 ⟨w i, rfl⟩
      exact ⟨u, funext fun i => (hu i).symm⟩
    · rintro ⟨w, rfl⟩
      choose u hu using fun i => (h _).2 ⟨w i, rfl⟩
      exact ⟨u, funext fun i => (hu i).symm⟩
  ext x
  constructor
  · intro hx v
    obtain ⟨w, hw⟩ := (h₁ _).2 ⟨v, rfl⟩
    rw [hw]
    exact (h₁ _).1 (hx w)
  · intro hx v
    obtain ⟨w, hw⟩ := (h₁ _).1 ⟨v, rfl⟩
    rw [hw]
    exact (h₁ _).2 (hx w)

theorem det_integral [Fintype κ] [DecidableEq κ] {x : (κ → K) →ₗ[K] κ → K}
    (hx : x ∈ integralEnd R K κ) : ∃ a : R, LinearMap.det x = algebraMap R K a := by
  choose w hw using fun k : κ => hx (Pi.single k 1)
  have h := (Pi.basisFun K κ).det_comp x (Pi.basisFun K κ)
  rw [Module.Basis.det_self, mul_one, Module.Basis.det_apply] at h
  refine ⟨(Pi.basisFun R κ).det w, h.symm.trans ?_⟩
  rw [Module.Basis.det_apply]
  refine Eq.trans ?_ (RingHom.map_det (algebraMap R K) _).symm
  refine congrArg _ (funext fun k => funext fun l => ?_)
  change x (Pi.basisFun K κ l) k = algebraMap R K (w l k)
  rw [← congrFun (hw l) k, Pi.basisFun_apply]
  refine congrArg (fun v => x v k) (funext fun i => ?_)
  rw [Pi.single_apply, Pi.single_apply]
  split_ifs <;> simp

theorem countable_glk (K : Type) [CommRing K] [Countable K] (N : ℕ) :
    Countable (GLK K (Fin N)) := by
  have h : Function.Injective fun (g : GLK K (Fin N)) (k : Fin N) =>
      (g : (Fin N → K) →ₗ[K] Fin N → K) (Pi.single k 1) := fun g g' h =>
    Units.ext ((Pi.basisFun K (Fin N)).ext fun k => by
      rw [Pi.basisFun_apply]
      exact congrFun h k)
  exact h.countable

end MathlibExt.GeneralLinear
