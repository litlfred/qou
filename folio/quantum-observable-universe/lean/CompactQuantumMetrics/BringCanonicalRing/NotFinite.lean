import CompactQuantumMetrics.BringCanonicalRing.Grading
import Mathlib.RingTheory.Polynomial.Basic

/-!
# The canonical ring of Bring's curve is not a finite module over the base

`topForm` maps the canonical ring onto `k[u, v]`, which is not finite over `k` unless `k = 0`. So
the canonical ring is not isomorphic, as a `k`-module, to any finitely generated one. In
particular it is not the module of a self-dual object, whose fibre is finite over `k`.
-/

namespace QOU.BringCanonicalRing

open MvPolynomial

variable (k : Type*) [CommRing k]

/-- `topForm` as a `k`-linear map. -/
noncomputable def topFormLinear : BringRing k →ₗ[k] Param k where
  toFun := topForm k
  map_add' := map_add _
  map_smul' c r := by
    rw [RingHom.id_apply, Algebra.smul_def c r, ← (param k).commutes, topForm_param_mul,
      Algebra.smul_def]

theorem topFormLinear_surjective : Function.Surjective (topFormLinear k) := fun a => by
  refine ⟨param k a * (coord k 0 ^ ((2 : Fin 3) : ℕ) * coord k 1 ^ ((1 : Fin 2) : ℕ)), ?_⟩
  change topForm k _ = a
  rw [topForm_param_mul, topForm_monomial, if_pos ⟨rfl, rfl⟩, mul_one]

/-- **The canonical ring of Bring's curve is not finite over a non-trivial base ring.** -/
theorem not_finite [Nontrivial k] : ¬ Module.Finite k (BringRing k) := by
  intro _
  let g : Param k →ₐ[k] Polynomial k := aeval ![Polynomial.X, 0]
  have hg : Function.Surjective g := fun p => by
    refine ⟨Polynomial.aeval (X 0) p, ?_⟩
    rw [← Polynomial.aeval_algHom_apply]
    simp [g, Polynomial.aeval_X_left]
  exact Polynomial.not_finite (R := k) (Module.Finite.of_surjective
    (g.toLinearMap.comp (topFormLinear k)) (hg.comp (topFormLinear_surjective k)))

end QOU.BringCanonicalRing
