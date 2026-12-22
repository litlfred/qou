import BraidKnotOctonion.HeckeSchurOrthogonality

/-!
# QOU.SchurWeyl.HeckeCasimirScalar — the Frobenius Casimir acts on the block `λ` by `c_λ d_λ`

For the canonical symmetrising form `τ` of `H_{m+1}(q)`, whose dual basis to `T_w` is `T_{w⁻¹}`,
the Frobenius Casimir is `C = Σ_w T_w T_{w⁻¹}`.  Over a field of characteristic `0` with `q ≠ 0`
not a root of unity, `C` acts on the irreducible block `μ` by the scalar `c_μ · f^μ`, where `c_μ`
is the Schur element and `f^μ` is the number of standard tableaux.

## Proof

The `(a, d)` entry of `Σ_w ρ_μ(T_{w⁻¹}) ρ_μ(T_w)` is a sum over the middle index `b` of the sums
of `schur_orthogonality`, each equal to `c_μ` when `a = d` and to `0` otherwise.

## Base ring (§7c)

Generic `[Field K] [CharZero K]`, inherited from `schur_orthogonality`.  No ordering, no `ℝ`.

-- Ref: [geckpfeiffer2000] https://global.oup.com/academic/product/9780198502500 (Thm. 7.2.1 and Cor. 7.2.4: Schur relations for symmetric algebras)
-/

namespace QOU.SchurWeyl

open Finset Hecke HeckeCoset Equiv
open QOU.Mathlib (StandardYoungTableau partitionShape)

variable {K : Type*} [Field K] [CharZero K]

/-- The Frobenius Casimir `Σ_w T_w T_{w⁻¹}` of the canonical symmetrising form. -/
noncomputable def heckeCasimir (q : K) (m : ℕ) : Hecke K q q⁻¹ m :=
  ∑ w : Perm (Fin (m + 1)), stdElt m w * stdElt m w⁻¹

/-- **The Frobenius Casimir acts on the block `μ` by `c_μ f^μ`.** -/
theorem heckeProduct_heckeCasimir (q : K) (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (m : ℕ) (mu : Nat.Partition (m + 1)) :
    heckeProduct q hq0 hq2 m (heckeCasimir q m) mu
      = (schurElt (q ^ 2) (partitionShape mu)
          * (Fintype.card (StandardYoungTableau (partitionShape mu)) : K)) • 1 := by
  ext a d
  have hsum : heckeProduct q hq0 hq2 m (heckeCasimir q m) mu a d
      = ∑ b, ∑ w : Perm (Fin (m + 1)),
          heckeProduct q hq0 hq2 m (stdElt m w⁻¹) mu b d
            * heckeProduct q hq0 hq2 m (stdElt m w) mu a b := by
    rw [heckeCasimir, map_sum, Finset.sum_apply, Finset.sum_comm]
    refine (congrFun (Finset.sum_apply a _ _) d).trans ((Finset.sum_apply d _ _).trans ?_)
    refine Finset.sum_congr rfl fun w _ => ?_
    rw [map_mul]
    exact Finset.sum_congr rfl fun b _ => mul_comm _ _
  rw [hsum]
  simp only [schur_orthogonality q hq0 hq2 m mu mu, Pi.single_eq_same]
  by_cases h : a = d
  · subst h
    simp [mul_comm]
  · simp [h, Ne.symm h]

end QOU.SchurWeyl
