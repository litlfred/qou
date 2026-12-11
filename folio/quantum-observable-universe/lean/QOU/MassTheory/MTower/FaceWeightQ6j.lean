import QOU.MassTheory.MTower.FaceTerms

/-!
# F15f: the weighted Hodge spectrum on the nucleon simplex (projector identities)

Bean `qou-mx0b`, front F15f (owner: "q-6j tetrahedral (Rec.)"). Pre-registration
`computations/probes/mtower/mx0b/f15f_q6j_face_preregistration.md`.

For the complete 2-skeleton on `A = 3, 4` vertices, with `P = B₁ᵀB₁` (down) and `Q = B₂B₂ᵀ` (up):
`B₁B₂ = 0` (`bd_bd_K3`, `bd_bd_K4`), `P² = A·P` and `Q² = A·Q` (`down_sq_*`, `up_sq_*`),
`P + Q = A·I` (`FaceTerms.hodge_K3`, `hodge_K4`), and `tr P = A(A − 1)`, `tr Q = A·C(A−1, 2)`
(`trace_*`). So `P/A`, `Q/A` are complementary orthogonal projectors of ranks `A − 1` and
`C(A−1, 2)`, and the weighted Laplacian `w_e P + w_f Q` has spectrum `A w_e` (multiplicity `A − 1`)
and `A w_f` (multiplicity `C(A−1, 2)`): `B(3) = 2g(3c) + g(3cρ)`, `B(4) = 3g(4c) + 3g(4cρ)`.

No `sorry`, no axiom.
-/

namespace QOU.MassTheory.MTower.FaceTerms

open Matrix

theorem bd_bd_K3 : B1K3 * B2K3 = 0 := by decide
theorem bd_bd_K4 : B1K4 * B2K4 = 0 := by decide

theorem down_sq_K3 : (B1K3ᵀ * B1K3) * (B1K3ᵀ * B1K3) = 3 • (B1K3ᵀ * B1K3) := by decide
theorem up_sq_K3 : (B2K3 * B2K3ᵀ) * (B2K3 * B2K3ᵀ) = 3 • (B2K3 * B2K3ᵀ) := by decide
theorem down_sq_K4 : (B1K4ᵀ * B1K4) * (B1K4ᵀ * B1K4) = 4 • (B1K4ᵀ * B1K4) := by decide
theorem up_sq_K4 : (B2K4 * B2K4ᵀ) * (B2K4 * B2K4ᵀ) = 4 • (B2K4 * B2K4ᵀ) := by decide

/-- Ranks via traces: `tr P = A(A−1)` and `tr Q = A·C(A−1,2)`. -/
theorem trace_K3 : (B1K3ᵀ * B1K3).trace = 6 ∧ (B2K3 * B2K3ᵀ).trace = 3 := by decide
theorem trace_K4 : (B1K4ᵀ * B1K4).trace = 12 ∧ (B2K4 * B2K4ᵀ).trace = 12 := by decide

end QOU.MassTheory.MTower.FaceTerms
