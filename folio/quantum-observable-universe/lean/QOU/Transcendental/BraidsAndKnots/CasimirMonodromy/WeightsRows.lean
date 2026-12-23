import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ExpEigen
import BraidKnotOctonion.MatrixRows

/-!
# The exponential of the weights on polynomials in a matrix

`exp_weights_rows`: on the polynomials with row degrees `ν`, `exp(c (x_aa + x_bb))` is multiplication by `t^{d_a} t^{d_b}`, `t = e^c`, with
`d_a` the degree of the column `a`.

Archimedean step: T3 `exp_weights_rows`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.SchurWeyl.MatrixFock

theorem exp_weights_rows {m n : ℕ} (ν : Fin (n + 1) → ℕ) (a b : Fin (m + 1)) (c : ℂ) :
    (rows ℂ m ν).subtype ∘ₗ expEnd (c • (rE ℂ m ν a a + rE ℂ m ν b b)) =
      (mop id (fun M => Complex.exp c ^ ∑ p, M a p) * mop id fun M => Complex.exp c ^ ∑ p, M b p) ∘ₗ (rows ℂ m ν).subtype := by
  refine rows_ext fun M hM => ?_
  have h1 : (c • (rE ℂ m ν a a + rE ℂ m ν b b)) ⟨Finsupp.single M 1, mon_mem_rows hM⟩ =
      (c * (((∑ p, M a p : ℕ) : ℂ) + ((∑ p, M b p : ℕ) : ℂ))) • (⟨Finsupp.single M 1, mon_mem_rows hM⟩ : rows ℂ m ν) := Subtype.ext (by
    have e : c • (mE ℂ m n a a (Finsupp.single M 1) + mE ℂ m n b b (Finsupp.single M 1)) =
        (c * (((∑ p, M a p : ℕ) : ℂ) + ((∑ p, M b p : ℕ) : ℂ))) • (Finsupp.single M 1 : MFock ℂ m n) := by
      rw [mE_self, mE_self, ← add_smul, smul_smul]
    exact e)
  rw [LinearMap.comp_apply, exp_eigen h1, LinearMap.comp_apply, map_smul, Module.End.mul_apply]
  change _ • Finsupp.single M 1 = mop id _ (mop id _ (Finsupp.single M 1))
  rw [mop_mon, map_smul, mop_mon, smul_smul, id, id, ← pow_add, ← Complex.exp_nat_mul]
  refine congrArg (fun c => Complex.exp c • _) ?_
  push_cast; ring

end KZHolonomy
