import Mathlib.Tactic
import QOU.EightfoldWay.TraceSplitting
import QOU.EightfoldWay.MesonOctetTracelessSplit

/-!
# QOU.Eightfold.MesonOctet — meson-nonet dimension shadow (`3 ⊗ 3̄ = 8 ⊕ 1`)

Backs `prop:meson-octet-decomposition` at the **dimension** level: the
fundamental ⊗ anti-fundamental of `gl_N` (dimension `N²`) splits as the adjoint
(octet, dimension `N² − 1`) ⊕ the singlet (dimension `1`), so at `N = 3` the
meson nonet is `9 = 8 + 1`.

This file proves only the dimension arithmetic — the block's stated
`(9 = 8 + 1)`.  The weight / quantum-number content and the rep-level
Clebsch–Gordan decomposition `𝟑 ⊗ 𝟑̄ = 𝟖 ⊕ 𝟏` are the genuine `SU(3)`
representation-theoretic content argued in the block (a Mathlib gap at the
rep level, like the baryon side in `RowCapObstruction`).
Bean `qou-8fl1` (T1).

Reference: Georgi, *Lie Algebras in Particle Physics*, §7
(`𝟑 ⊗ 𝟑̄ = 𝟖 ⊕ 𝟏`, adjoint ⊕ singlet).
-/

namespace QOU.Eightfold.MesonOctet

/-- Dimension of the fundamental ⊗ anti-fundamental of `gl_N`: `N · N = N²`. -/
def fundAntifundDim (N : ℕ) : ℕ := N * N

/-- Dimension of the adjoint representation of `su_N` (the traceless part of
    `gl_N`), i.e. `N² − 1`. -/
def adjointDim (N : ℕ) : ℕ := N * N - 1

/-- **Meson-nonet dimension shadow** (general `N ≥ 1`): the fundamental ⊗
    anti-fundamental splits as adjoint ⊕ singlet at the dimension level,
    `N² = (N² − 1) + 1`.  This is `dim(V ⊗ V*) = dim(adjoint) + dim(singlet)`. -/
theorem meson_nonet_dim (N : ℕ) (hN : 1 ≤ N) :
    fundAntifundDim N = adjointDim N + 1 := by
  unfold fundAntifundDim adjointDim
  have h : 0 < N * N := Nat.mul_pos hN hN
  omega

/-- At `N = 3`: `𝟑 ⊗ 𝟑̄ = 𝟖 ⊕ 𝟏` — nonet dimension `9`, octet (adjoint)
    dimension `8`, singlet dimension `1`, with `9 = 8 + 1`. -/
theorem meson_octet_at_three :
    fundAntifundDim 3 = 9 ∧ adjointDim 3 = 8
      ∧ fundAntifundDim 3 = adjointDim 3 + 1 := by
  refine ⟨by decide, by decide, by decide⟩

end QOU.Eightfold.MesonOctet

namespace QOU.Eightfold.MesonOctet

open CategoryTheory QOU.Eightfold.TraceSplitting

/-- **`3 ⊗ 3̄ = 8 ⊕ 1` as a canonical splitting.** In any `k`-linear category, a
    coevaluation `c : 𝟙 ⟶ V ⊗ V*` and pivotal evaluation `e` with `c ≫ e = d • 𝟙`,
    `d ≠ 0`, give complementary idempotents `p = d⁻¹ (e ≫ c)` (the singlet, through
    `c`) and `1 − p` (the octet, killed by `e`). For `U_q(sl₃)`, `d = [3]_q =
    q² + 1 + q⁻²` is nonzero for every nonzero real `q`. The dimension count is
    `9 = 8 + 1`. Irreducibility of the octet is not claimed. -/
-- Ref: [leitner2026] eightfold-way/meson-octet-decomposition-proof.md
theorem meson_octet_splitting {k : Type*} [Field k] {C : Type*} [Category C] [Preadditive C]
    [Linear k C] {U W : C} (c : U ⟶ W) (e : W ⟶ U) (d : k) (h : c ≫ e = d • 𝟙 U)
    (hd : d ≠ 0) :
    proj c e d ≫ proj c e d = proj c e d ∧
    coproj c e d ≫ coproj c e d = coproj c e d ∧
    proj c e d + coproj c e d = 𝟙 W ∧
    proj c e d ≫ coproj c e d = 0 ∧
    c ≫ proj c e d = c ∧ c ≫ coproj c e d = 0 ∧ coproj c e d ≫ e = 0 ∧
    (∀ q : ℝ, q ^ 2 + 1 + q⁻¹ ^ 2 ≠ 0) ∧
    fundAntifundDim 3 = adjointDim 3 + 1 :=
  ⟨proj_idem c e d h hd, coproj_idem c e d h hd, proj_add_coproj c e d,
    proj_comp_coproj c e d h hd, coev_comp_proj c e d h hd, coev_comp_coproj c e d h hd,
    coproj_comp_ev c e d h hd, qint_three_ne_zero, meson_octet_at_three.2.2⟩

end QOU.Eightfold.MesonOctet
