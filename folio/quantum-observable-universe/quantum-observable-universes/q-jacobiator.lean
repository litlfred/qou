import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Module

namespace QOU.QJacobiator

variable {K F M : Type*} [CommRing K] [CommRing F] [Algebra K F]
  [LieRing M] [LieAlgebra K M] [Module F M] [IsScalarTower K F M]

/-- The q-deformed bracket `[V,W]_q = p[V,W] + (1-p)(Θ(V) L_ξ W - Θ(W) L_ξ V)`,
`p = q⁻¹`, for a contact form `Θ` and the Reeb Lie derivative `L_ξ`. -/
def qbr (Θ : M →ₗ[K] F) (L : M →ₗ[K] M) (p : K) (V W : M) : M :=
  p • ⁅V, W⁆ + (1 - p) • (Θ V • L W - Θ W • L V)

/-- The q-Jacobiator, cyclic sum of `[[V,W]_q, U]_q`. -/
def jac (Θ : M →ₗ[K] F) (L : M →ₗ[K] M) (p : K) (U V W : M) : M :=
  qbr Θ L p (qbr Θ L p V W) U + qbr Θ L p (qbr Θ L p W U) V + qbr Θ L p (qbr Θ L p U V) W

theorem qbr_antisymm (Θ : M →ₗ[K] F) (L : M →ₗ[K] M) (p : K) (V W : M) :
    qbr Θ L p W V = -qbr Θ L p V W := by
  simp only [qbr, ← lie_skew V W, smul_neg]
  module

/-- **q-Jacobiator formula.** For horizontal `U, V, W` (`Θ = 0` on them), with Levi
form `dΘ(V,W) = -Θ([V,W])`, `Jac_q(U,V,W) = -p(1-p) Σ_cyc dΘ(V,W) L_ξ U`. -/
theorem q_jacobiator (Θ : M →ₗ[K] F) (L : M →ₗ[K] M) (p : K) (levi : M → M → F) (U V W : M)
    (hU : Θ U = 0) (hV : Θ V = 0) (hW : Θ W = 0)
    (lVW : Θ ⁅V, W⁆ = -levi V W) (lWU : Θ ⁅W, U⁆ = -levi W U) (lUV : Θ ⁅U, V⁆ = -levi U V) :
    jac Θ L p U V W
      = -(p * (1 - p)) • (levi V W • L U + levi W U • L V + levi U V • L W) := by
  have hJ : ⁅⁅V, W⁆, U⁆ + ⁅⁅W, U⁆, V⁆ + ⁅⁅U, V⁆, W⁆ = 0 := by
    rw [← lie_skew ⁅V, W⁆ U, ← lie_skew ⁅W, U⁆ V, ← lie_skew ⁅U, V⁆ W]
    have := lie_jacobi U V W
    rw [← neg_add, ← neg_add, this, neg_zero]
  have e : ∀ (a b c : M), Θ a = 0 → Θ b = 0 → Θ c = 0 → Θ ⁅a, b⁆ = -levi a b →
      qbr Θ L p (qbr Θ L p a b) c = (p * p) • ⁅⁅a, b⁆, c⁆ - (p * (1 - p)) • (levi a b • L c) := by
    intro a b c ha hb hc hl
    simp only [qbr, ha, hb, hc, zero_smul, sub_zero, smul_zero, add_zero, smul_lie, map_smul, hl,
      zero_smul, sub_zero, smul_smul]
    simp only [neg_smul, smul_neg, smul_assoc, smul_smul]
    rw [mul_comm (1 - p) p]
    exact (sub_eq_add_neg _ _).symm
  simp only [jac]
  rw [e V W U hV hW hU lVW, e W U V hW hU hV lWU, e U V W hU hV hW lUV]
  have : (p * p) • ⁅⁅V, W⁆, U⁆ + (p * p) • ⁅⁅W, U⁆, V⁆ + (p * p) • ⁅⁅U, V⁆, W⁆ = 0 := by
    rw [← smul_add, ← smul_add, hJ, smul_zero]
  calc _ = ((p * p) • ⁅⁅V, W⁆, U⁆ + (p * p) • ⁅⁅W, U⁆, V⁆ + (p * p) • ⁅⁅U, V⁆, W⁆)
        - (p * (1 - p)) • (levi V W • L U + levi W U • L V + levi U V • L W) := by module
    _ = _ := by rw [this, zero_sub, neg_smul]

theorem qbr_neg_left (Θ : M →ₗ[K] F) (L : M →ₗ[K] M) (p : K) (X Y : M) :
    qbr Θ L p (-X) Y = -qbr Θ L p X Y := by
  simp only [qbr, neg_lie, map_neg, neg_smul, smul_neg]
  module

/-- For an antisymmetric bracket, the Leibniz identity forces the Jacobiator to vanish. -/
theorem jac_zero_of_leibniz (Θ : M →ₗ[K] F) (L : M →ₗ[K] M) (p : K) (U V W : M)
    (hLeib : ∀ a b c, qbr Θ L p a (qbr Θ L p b c)
      = qbr Θ L p (qbr Θ L p a b) c + qbr Θ L p b (qbr Θ L p a c)) :
    jac Θ L p U V W = 0 := by
  have h := hLeib U V W
  rw [qbr_antisymm Θ L p (qbr Θ L p V W) U, qbr_antisymm Θ L p (qbr Θ L p U W) V,
    qbr_antisymm Θ L p W U, qbr_neg_left] at h
  simp only [jac]
  rw [neg_neg] at h
  rw [← neg_eq_zero, neg_add, neg_add, h]
  abel

/-- **Not a Leibniz algebra.** A nonzero q-Jacobiator rules out the Leibniz identity. -/
theorem not_leibniz (Θ : M →ₗ[K] F) (L : M →ₗ[K] M) (p : K) (U V W : M)
    (hne : jac Θ L p U V W ≠ 0) :
    ¬ ∀ a b c, qbr Θ L p a (qbr Θ L p b c)
      = qbr Θ L p (qbr Θ L p a b) c + qbr Θ L p b (qbr Θ L p a c) :=
  fun h => hne (jac_zero_of_leibniz Θ L p U V W h)

end QOU.QJacobiator
