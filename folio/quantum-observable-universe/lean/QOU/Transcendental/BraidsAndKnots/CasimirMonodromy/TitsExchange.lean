import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.TitsRows
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ExpEigen
import BraidKnotOctonion.MatrixSites
import MathlibExt.Intertwiner

/-!
# The Tits lift times a sign is the exchange of two columns

`tits_exchange`: on the polynomials in a matrix with fixed row degrees, the Tits lift of the
transposition of `j`, `j+1` times `exp(πi x_jj)` is the exchange of the columns `j`, `j+1`.

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), §3.

Archimedean step: T3 `tits_exchange`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.BraidsAndKnots.CasimirFlatness QOU.KZ.AssociatorLaws QOU.SchurWeyl.MatrixFock
  QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.PolyGl QOU.SchurWeyl.PolyR QOU.SchurWeyl
  QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.SiteRMatrix

variable {n k D m : ℕ}

theorem tits_exchange (mon : Num n (k + 1) D) (ν : Fin (n + 1) → ℕ) (j : Fin m) :
    (colL ℂ m mon ∘ₗ (rows ℂ m ν).subtype) ∘ₗ
        (titsEnd (rE ℂ m ν) j * expEnd ((Real.pi * Complex.I) • rE ℂ m ν j.castSucc j.castSucc)) =
      permE ℂ D (Equiv.swap j.castSucc j.succ) ∘ₗ (colL ℂ m mon ∘ₗ (rows ℂ m ν).subtype) := by
  set L := colL ℂ m mon ∘ₗ (rows ℂ m ν).subtype with hL
  set E := expEnd ((Real.pi * Complex.I) • rE ℂ m ν j.castSucc j.castSucc) with hE
  have h1 : (rows ℂ m ν).subtype ∘ₗ E = mop id (fun M => (-1) ^ ∑ p, M j.castSucc p) ∘ₗ
      (rows ℂ m ν).subtype := by
    refine rows_ext fun M hM => ?_
    have h1 : ((Real.pi * Complex.I) • rE ℂ m ν j.castSucc j.castSucc) ⟨Finsupp.single M 1,
        mon_mem_rows hM⟩ =
        (Real.pi * Complex.I * ((∑ p, M j.castSucc p : ℕ) : ℂ)) • (⟨Finsupp.single M 1,
            mon_mem_rows hM⟩ : rows ℂ m ν) := Subtype.ext (by
      have e : (Real.pi * Complex.I) • mE ℂ m n j.castSucc j.castSucc (Finsupp.single M 1) =
          (Real.pi * Complex.I * ((∑ p, M j.castSucc p : ℕ) : ℂ)) • (Finsupp.single M 1 :
              MFock ℂ m n) := by
        rw [mE_self, smul_smul]
      exact e)
    rw [LinearMap.comp_apply, hE, exp_eigen h1, LinearMap.comp_apply, map_smul]
    change _ • Finsupp.single M 1 = mop id _ (Finsupp.single M 1)
    rw [mop_mon, id, mul_comm, Complex.exp_nat_mul, Complex.exp_pi_mul_I]
  have h2 : L ∘ₗ E = degS mon j.castSucc (fun d => (-1) ^ d) ∘ₗ L := by
    rw [hL, LinearMap.comp_assoc, h1, ← LinearMap.comp_assoc, colL_degS, LinearMap.comp_assoc]
  have h3 : L ∘ₗ titsEnd (rE ℂ m ν) j =
      (permE ℂ D (Equiv.swap j.castSucc j.succ) * degS mon j.castSucc fun d => (-1) ^ d) ∘ₗ L := by
    rw [hL, LinearMap.comp_assoc, tits_rows, ← LinearMap.comp_assoc, colL_titsM,
        LinearMap.comp_assoc]
  have h4 : degS mon j.castSucc (fun d => (-1 : ℂ) ^ d) *
      degS mon j.castSucc (fun d => (-1) ^ d) = 1 := by
    rw [degS, ← map_mul]
    refine (congrArg _ (LinearMap.ext fun ψ => funext fun w => ?_)).trans (map_one _)
    rw [Module.End.mul_apply, dg_apply, dg_apply, ← mul_assoc, ← mul_pow, neg_one_mul, neg_neg,
        one_pow, one_mul]
    rfl
  rw [LinearMap.comp_mul_of h3 h2, mul_assoc, h4, mul_one]

end KZHolonomy
