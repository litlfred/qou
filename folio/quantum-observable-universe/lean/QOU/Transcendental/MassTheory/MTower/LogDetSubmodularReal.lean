import QOU.MassTheory.MTower.LogDetSubmodular
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# Archimedean `Real.log` Instantiation of `LogDetSubmodular` (`ℝ`)

Archimedean boundary half (§7c / `qou-dk7p`) of `QOU/MassTheory/MTower/LogDetSubmodular.lean`.
-/

set_option linter.unusedSectionVars false

namespace QOU.MassTheory.MTower.LogDetSubmodular

open Matrix

variable {n : Type*} [Fintype n] [DecidableEq n] {E : Type*} [DecidableEq E]

private theorem log_mul_pos (a b : ℝ) (ha : 0 < a) (hb : 0 < b) :
    Real.log (a * b) = Real.log a + Real.log b :=
  Real.log_mul ha.ne' hb.ne'

private theorem log_mono_pos (a b : ℝ) (ha : 0 < a) (hab : a ≤ b) :
    Real.log a ≤ Real.log b :=
  Real.log_le_log ha hab

/-- **4. Diminishing returns for one edge (`Real.log`).** -/
theorem gain_antitone {Y H : Matrix n n ℝ} (hY : Y.PosDef) (hH : H.PosSemidef) (g : n → ℝ) :
    Real.log (det (Y + H + vecMulVec g g)) - Real.log (det (Y + H)) ≤
      Real.log (det (Y + vecMulVec g g)) - Real.log (det Y) :=
  gain_antitone_gen log_mul_pos log_mono_pos hY hH g

/-- `D(S) = ln det(X + Σ_{e∈S} g_e g_eᵀ)`. -/
noncomputable def D (X : Matrix n n ℝ) (g : E → n → ℝ) (S : Finset E) : ℝ :=
  DGen Real.log X g S

/-- **5. Diminishing returns for a group of edges (`Real.log`).** -/
theorem group_diminishing {X : Matrix n n ℝ} (hX : X.PosDef) (g : E → n → ℝ)
    (P Q : Finset E) (hPQ : Disjoint P Q) :
    D X g (P ∪ Q) - D X g Q ≤ D X g P - D X g ∅ :=
  group_diminishing_gen log_mul_pos log_mono_pos hX g P Q hPQ

/-- **6. Sub-pairwise for any positive glue (`Real.log`).** -/
theorem sub_pairwise {ι : Type*} [DecidableEq ι] {X : Matrix n n ℝ} (hX : X.PosDef)
    (g : E → n → ℝ) (G : ι → Finset E) (pairs : Finset ι)
    (hdisj : ∀ p ∈ pairs, ∀ p' ∈ pairs, p ≠ p' → Disjoint (G p) (G p')) :
    D X g (pairs.biUnion G) - D X g ∅ ≤ ∑ p ∈ pairs, (D X g (G p) - D X g ∅) :=
  sub_pairwise_gen log_mul_pos log_mono_pos hX g G pairs hdisj

end QOU.MassTheory.MTower.LogDetSubmodular
