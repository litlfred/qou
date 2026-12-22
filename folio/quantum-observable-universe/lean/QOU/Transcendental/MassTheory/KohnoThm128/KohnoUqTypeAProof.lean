import QOU.Transcendental.MassTheory.KohnoThm128
import BraidKnotOctonion.KohnoUqTypeAAlgebra

/-!
# `KohnoThm128`: the `U_q` clause in type A, proved for every `d` and `N`

`KohnoUqTypeA d N`: Kohno's `T_{j,j+1}(q)`, `q = s²`, commutes with `Δ^{(n)}(e_i)`,
`Δ^{(n)}(f_i)` and `Δ^{(n)}(q^{h_i/2})` of `U_q(sl_d)` on `(ℂ^d)^{⊗(N+1)}`. The proof is
algebraic and lives over a commutative ring in `BraidKnotOctonion.KohnoUqTypeAAlgebra`
(`kohnoUq_commute`); this module reads it at `R = ℂ`, `t = s⁻¹`, through
`T(q) = q · Ř^{rev}(q⁻¹)` (`kohnoT_eq_rCheckN`).

Cited result proved: kohno1987-aif#theorem:1.2.8 (the `U_q` clause, type A).

Archimedean step: T2 kohnoUqTypeA
-/

namespace QOU.Mass.KohnoThm128

/-- **Kohno, Thm 1.2.8, `U_q` clause, type A, for every `d` and `N`.** -/
theorem kohnoUqTypeA (d N : ℕ) : KohnoUqTypeA d N := by
  intro s hs i hi j
  have h := kohnoUq_commute (R := ℂ) (d := d) N s s⁻¹ (mul_inv_cancel₀ hs) i hi j
  have hT : QOU.IwahoriHecke.TensorEmbedGL.embedPair (n := N + 1) j.castSucc j.succ
      (kohnoT (d := d) (s ^ 2)) = QOU.IwahoriHecke.TensorEmbedGL.embedPair j.castSucc j.succ
      ((s ^ 2) • (QOU.IwahoriHecke.TensorEmbedGL.rCheckN (d := d) (s⁻¹ ^ 2) (s ^ 2)).submatrix
        rev2R rev2R) := by
    rw [kohnoT_eq_rCheckN (pow_ne_zero 2 hs), inv_pow]; rfl
  have hK : cartanK s⁻¹ i hi = cartanKR s⁻¹ s i := by rw [cartanK, inv_inv]; rfl
  simp only [hT, hK]
  exact h

end QOU.Mass.KohnoThm128
