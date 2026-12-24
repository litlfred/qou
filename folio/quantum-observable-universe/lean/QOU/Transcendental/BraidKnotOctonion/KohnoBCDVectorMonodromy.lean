import BraidKnotOctonion.BMWVectorStrands
import QOU.Transcendental.BraidKnotOctonion.KohnoBCDVectorAnalytic
import QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep
import Mathlib.Topology.Algebra.Module.FiniteDimension

/-!
# The KZ monodromy of the vector representations

`kzVec h n κ` is the KZ monodromy on `(ℂ^N)^{⊗(n+2)}` with residues `½(P_ab - K_ab)` of a vector
family, `so(N)` or `sp(N)`. Operators are continuous operators on a Euclidean space (`Op`), and
operators on the first tensor factors are included in those on more factors (`exists_incl_op`).

Archimedean step: T1 `exists_incl_op`
-/

set_option autoImplicit false

namespace QOU.KohnoBCD.BMWTensor

open KZHolonomy KZHolonomy.General QOU.MathlibExt.Braid Equiv
open TensorProduct PairExtension RMatrixBraid HeckeTemperleyLieb.YangBaxterBraidAction

/-- Operators on `(ℂ^N)^{⊗(n+2)}`. -/
abbrev Op (N n : ℕ) : Type :=
  EuclideanSpace ℂ (Idx N (n + 2)) →L[ℂ] EuclideanSpace ℂ (Idx N (n + 2))

/-- Operators on tensors as continuous operators. -/
noncomputable abbrev opA (N n : ℕ) :
    Module.End ℂ (TPow ℂ (Fin N → ℂ) (n + 2)) →ₐ[ℂ] Op N n := (opE N (n + 2)).toAlgHom

/-- **The KZ monodromy of a vector family** on `n + 2` strands. -/
noncomputable def kzVec {N : ℕ} {ε : ℤˣ} {d : ℂˣ → Fin N → ℂˣ} (h : IsVectorFamily ε d) (n : ℕ)
    (κ : ℂ) : BraidGroup (n + 1) →* (Op N n)ˣ :=
  kzBraidRepOf ((h.isBrauer (opA N n)).brauerRes_fourT (2 : ℂ)⁻¹) κ
    ((h.isBrauer (opA N n)).brauerRes_equivariant _)

/-- **Operators on the first factors**, as continuous operators. -/
theorem exists_incl_op (N : ℕ) {a b : ℕ} (hab : a ≤ b) :
    ∃ f : Op (N + 1) a →A[ℂ] Op (N + 1) b, Function.Injective f ∧
      (∀ (c : Module.End ℂ ((Fin (N + 1) → ℂ) ⊗[ℂ] (Fin (N + 1) → ℂ))) (i : ℕ), i ≤ a →
        f (opA (N + 1) a (strand c a i)) = opA (N + 1) b (strand c b i)) ∧
      ∀ π, f (permIn (opA (N + 1) a) π) = permIn (opA (N + 1) b)
        (extPerm (Nat.succ_le_succ (Nat.succ_le_succ hab)) π) := by
  obtain ⟨f, hf, hs, hp⟩ := exists_incl_perm (K := ℂ) (N := N) hab
  let g : Op (N + 1) a →ₐ[ℂ] Op (N + 1) b :=
    (opA (N + 1) b).comp (f.comp (opE (N + 1) (a + 2)).symm.toAlgHom)
  have hg (u) : g (opA (N + 1) a u) = opA (N + 1) b (f u) :=
    congrArg (fun v => opA (N + 1) b (f v)) ((opE (N + 1) (a + 2)).symm_apply_apply u)
  refine ⟨⟨g, LinearMap.continuous_of_finiteDimensional g.toLinearMap⟩, ?_, ?_, ?_⟩
  · exact (opE (N + 1) (b + 2)).injective.comp (hf.comp (opE (N + 1) (a + 2)).symm.injective)
  · exact fun c i hi => (hg _).trans (congrArg _ (hs c i hi))
  · exact fun π => (hg _).trans (congrArg _ (hp π))

end QOU.KohnoBCD.BMWTensor
