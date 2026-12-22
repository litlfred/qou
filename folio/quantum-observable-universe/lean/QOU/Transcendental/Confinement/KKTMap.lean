import Mathlib.Analysis.Analytic.Constructions
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Tactic.Module
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Algebra.Star.Module
import Mathlib.Data.Real.Star
import Mathlib.Topology.Algebra.Module.FiniteDimension

/-!
# The optimality system and its derivative

The optimality system of the semidefinite program of `QOU.Confinement.SemidefiniteKKT`, as a map in the
parameter `q` and the unknowns `(a, y, b)`: complementarity `a b + b a`, primal feasibility
`τ (A i a²) = m i` and dual feasibility `∑ y i A i + b² = C`. The first and last components are
projected to the self-adjoint part by `P`. `fderiv_kktMap` computes the derivative in the unknowns.
It is used in `QOU.Transcendental.Confinement.StabilityIndexAnalytic`.

Archimedean step: T3 `fderiv_kktMap`
-/

namespace QOU.Confinement

variable {E ι : Type*} [NormedRing E] [NormedAlgebra ℝ E] [StarRing E]
  [StarModule ℝ E] [Fintype ι]

/-- The optimality system. -/
noncomputable def kktMap (τ : E →L[ℝ] ℝ) (A : ι → ℝ → E) (m : ι → ℝ → ℝ) (C : ℝ → E)
    (P : E →L[ℝ] selfAdjoint.submodule ℝ E)
    (p : ℝ × (selfAdjoint.submodule ℝ E × (ι → ℝ) × selfAdjoint.submodule ℝ E)) :
    selfAdjoint.submodule ℝ E × (ι → ℝ) × selfAdjoint.submodule ℝ E :=
  (P (p.2.1.1 * p.2.2.2.1 + p.2.2.2.1 * p.2.1.1),
    fun i => τ (A i p.1 * (p.2.1.1 * p.2.1.1)) - m i p.1,
    P (∑ i, p.2.2.1 i • A i p.1 + p.2.2.2.1 * p.2.2.2.1 - C p.1))

/-- The derivative of the optimality system in the unknowns, at `(a, y, b)`. -/
noncomputable def kktLin (τ : E →L[ℝ] ℝ) (A₀ : ι → E) (P : E →L[ℝ] selfAdjoint.submodule ℝ E) (a b : E) :
    (selfAdjoint.submodule ℝ E × (ι → ℝ) × selfAdjoint.submodule ℝ E) →ₗ[ℝ]
      (selfAdjoint.submodule ℝ E × (ι → ℝ) × selfAdjoint.submodule ℝ E) where
  toFun e := (P (a * e.2.2.1 + e.1.1 * b + e.2.2.1 * a + b * e.1.1),
    fun i => τ (A₀ i * (a * e.1.1 + e.1.1 * a)),
    P (∑ i, e.2.1 i • A₀ i + (b * e.2.2.1 + e.2.2.1 * b)))
  map_add' e e' := by
    refine Prod.ext ?_ (Prod.ext ?_ ?_)
    · simp only [Prod.fst_add, Prod.snd_add, Submodule.coe_add, ← map_add]
      congr 1; noncomm_ring
    · funext i
      simp only [Prod.fst_add, Prod.snd_add, Submodule.coe_add, ← map_add, Pi.add_apply]
      congr 1; noncomm_ring
    · simp only [Prod.fst_add, Prod.snd_add, Submodule.coe_add, ← map_add, Pi.add_apply, add_smul,
        Finset.sum_add_distrib]
      congr 1; noncomm_ring
  map_smul' c e := by
    refine Prod.ext ?_ (Prod.ext ?_ ?_)
    · simp only [Prod.smul_fst, Prod.smul_snd, Submodule.coe_smul, RingHom.id_apply, ← map_smul,
        smul_add, mul_smul_comm, smul_mul_assoc]
    · funext i
      simp only [Prod.smul_fst, Prod.smul_snd, Submodule.coe_smul, RingHom.id_apply, map_smul,
        ← smul_add, mul_smul_comm, smul_mul_assoc, Pi.smul_apply]
    · simp only [Prod.smul_fst, Prod.smul_snd, Submodule.coe_smul, RingHom.id_apply, ← map_smul,
        smul_add, Finset.smul_sum, Pi.smul_apply, smul_smul, smul_eq_mul, mul_smul_comm,
        smul_mul_assoc]

/-- `kktLin` is the partial derivative of the optimality system in the unknowns. -/
theorem fderiv_kktMap (τ : E →L[ℝ] ℝ) (A : ι → ℝ → E) (m : ι → ℝ → ℝ) (C : ℝ → E)
    (P : E →L[ℝ] selfAdjoint.submodule ℝ E) (q₀ : ℝ)
    (e₀ e : selfAdjoint.submodule ℝ E × (ι → ℝ) × selfAdjoint.submodule ℝ E)
    (hd : DifferentiableAt ℝ (kktMap τ A m C P) (q₀, e₀)) :
    fderiv ℝ (kktMap τ A m C P) (q₀, e₀) (0, e) = kktLin τ (A · q₀) P e₀.1 e₀.2.2 e := by
  let 𝒮 := selfAdjoint.submodule ℝ E
  have h1 : HasDerivAt (fun t : ℝ => ((q₀, e₀) : ℝ × (𝒮 × (ι → ℝ) × 𝒮)) + t • (0, e)) (0, e) 0 := by
    simpa using ((hasDerivAt_id (0 : ℝ)).smul_const ((0, e) : ℝ × (𝒮 × (ι → ℝ) × 𝒮))).const_add
      (q₀, e₀)
  have h2 : HasDerivAt (fun t : ℝ => kktMap τ A m C P ((q₀, e₀) + t • (0, e)))
      (fderiv ℝ (kktMap τ A m C P) (q₀, e₀) (0, e)) 0 := by
    have hf : HasFDerivAt (kktMap τ A m C P) (fderiv ℝ (kktMap τ A m C P) (q₀, e₀))
        ((q₀, e₀) + (0 : ℝ) • ((0, e) : ℝ × (𝒮 × (ι → ℝ) × 𝒮))) := by
      simpa using hd.hasFDerivAt
    exact hf.comp_hasDerivAt 0 h1
  let Q : 𝒮 × (ι → ℝ) × 𝒮 := (P (e.1.1 * e.2.2.1 + e.2.2.1 * e.1.1),
    fun i => τ (A i q₀ * (e.1.1 * e.1.1)), P (e.2.2.1 * e.2.2.1))
  have h3 : (fun t : ℝ => kktMap τ A m C P ((q₀, e₀) + t • (0, e))) = fun t =>
      kktMap τ A m C P (q₀, e₀) + (t • kktLin τ (A · q₀) P e₀.1 e₀.2.2 e + (t * t) • Q) := by
    funext t
    refine Prod.ext ?_ (Prod.ext ?_ ?_)
    · simp only [kktMap, kktLin, Q, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd,
        LinearMap.coe_mk, AddHom.coe_mk, Submodule.coe_add, Submodule.coe_smul, add_mul, mul_add,
        smul_mul_assoc, mul_smul_comm, map_add, map_smul]
      module
    · funext i
      simp only [kktMap, kktLin, Q, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd,
        LinearMap.coe_mk, AddHom.coe_mk, Submodule.coe_add, Submodule.coe_smul, Pi.add_apply,
        Pi.smul_apply, add_mul, mul_add, smul_mul_assoc, mul_smul_comm,
        map_add, map_smul, smul_eq_mul]
      ring_nf
    · simp only [kktMap, kktLin, Q, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd,
        LinearMap.coe_mk, AddHom.coe_mk, Submodule.coe_add, Submodule.coe_smul, smul_zero,
        add_zero, Pi.add_apply, Pi.smul_apply, add_smul, Finset.sum_add_distrib, smul_assoc,
        ← Finset.smul_sum, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, map_add, map_sub,
        map_smul]
      module
  rw [h3] at h2
  have h4 : HasDerivAt (fun t : ℝ => kktMap τ A m C P (q₀, e₀) +
      (t • kktLin τ (A · q₀) P e₀.1 e₀.2.2 e + (t * t) • Q)) (kktLin τ (A · q₀) P e₀.1 e₀.2.2 e) 0 := by
    have u := (hasDerivAt_id (0 : ℝ)).smul_const (kktLin τ (A · q₀) P e₀.1 e₀.2.2 e)
    have w := ((hasDerivAt_id (0 : ℝ)).mul (hasDerivAt_id (0 : ℝ))).smul_const Q
    simpa using (u.add w).const_add (kktMap τ A m C P (q₀, e₀))
  exact h2.unique h4

end QOU.Confinement
