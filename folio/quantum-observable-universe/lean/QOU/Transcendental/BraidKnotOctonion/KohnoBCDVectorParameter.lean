import QOU.Transcendental.BraidKnotOctonion.KohnoBCDVectorAnalytic
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic

/-!
# The `R`-matrix representation of `so(N)` and `sp(N)` as a function of the KZ parameter

The KZ parameter `κ` enters through `s = e^{πiκ/2}` (`sPar`), so `q = s² = e^{πiκ}`. The weights of
`so(N)` and `sp(N)` are `±s^k` (`soWeight_eq`, `spWeight_eq`), so the representation is analytic in
`κ` on the whole plane. At `κ = 0`, `s = 1` (`sPar_zero`) and `Ř` is the flip (`rMat_one`).

Archimedean step: T1 `analyticAt_vecRep_sPar`
-/

namespace QOU.KohnoBCD.BMWTensor

open PairExtension RMatrixBraid

/-- `s = e^{πiκ/2}`. -/
noncomputable def sPar (κ : ℂ) : ℂˣ :=
  Units.mk0 (Complex.exp (κ * (Real.pi * Complex.I / 2))) (Complex.exp_ne_zero _)

@[simp] lemma sPar_zero : sPar 0 = 1 := Units.ext (by simp [sPar])

/-- **`ρ_κ` is analytic in `κ`**, for weights `±s^k`; `soWeight_eq` and `spWeight_eq` are the
hypothesis `hd` for `so(N)` and `sp(N)`. -/
theorem analyticAt_vecRep_sPar {N : ℕ} {d : ℂˣ → Fin N → ℂˣ}
    (hd : ∀ i, ∃ (u : ℤˣ) (k : ℤ), ∀ s : ℂˣ,
      d s i = Units.map (Int.castRingHom ℂ).toMonoidHom u * s ^ k) (n : ℕ)
    (x : FreeAlgebra ℂ (Fin (n + 1) ⊕ Fin (n + 1))) (κ₀ : ℂ) :
    AnalyticAt ℂ (fun κ => opE N (n + 2)
      (vecRep (sPar κ ^ 2 : ℂˣ).1 ((sPar κ ^ 2)⁻¹ : ℂˣ).1 (d (sPar κ)) n x)) κ₀ := by
  have h (k : ℤ) : AnalyticAt ℂ (fun κ => ((sPar κ ^ k : ℂˣ) : ℂ)) κ₀ := by
    have e (κ : ℂ) : ((sPar κ ^ k : ℂˣ) : ℂ) =
        Complex.exp (κ * (k * (Real.pi * Complex.I / 2))) := by
      rw [Units.val_zpow_eq_zpow_val, sPar, Units.val_mk0, ← Complex.exp_int_mul]
      congr 1; ring
    simp only [e]
    exact (analyticAt_id.mul analyticAt_const).cexp
  refine analyticAt_vecRep (by simpa using h 2) (by simpa using h (-2)) (fun i a => ?_) n x
  obtain ⟨u, k, hu⟩ := hd i
  obtain ⟨v, l, hv⟩ := hd a
  have e (κ : ℂ) : ((d (sPar κ) i * (d (sPar κ) a)⁻¹ : ℂˣ) : ℂ) =
      ((Units.map (Int.castRingHom ℂ).toMonoidHom u *
        (Units.map (Int.castRingHom ℂ).toMonoidHom v)⁻¹ : ℂˣ) : ℂ) *
        ((sPar κ ^ (k - l) : ℂˣ) : ℂ) := by
    rw [← Units.val_mul, hu, hv, zpow_sub, mul_inv, mul_mul_mul_comm]
  simp only [e]
  exact analyticAt_const.mul (h _)

end QOU.KohnoBCD.BMWTensor
