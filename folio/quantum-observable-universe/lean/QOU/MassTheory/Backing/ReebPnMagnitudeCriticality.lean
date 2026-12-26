import QOU.MassTheory.ReebPnMagnitude

/-!
# `prop:reeb-pn-magnitude-criticality` — all four items and the closing clause

Bundles the identities of `QOU.MassTheory.ReebPnMagnitude` into the full statement:
the deformation identity, the Cayley–Hamilton square (with the classical value `5` at `b = 2`),
the determinant formula with its exact vanishing locus at `b = [2]_v`, the pn-sign blindness
(conjugation, determinant, mixed traces), and the closing clause on `g = z / √(1 + z²)`,
stated square-root-free: `s` is any square root of `1 + z²` and `s g = z`.

-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/reeb-pn-magnitude-criticality.md
-/

namespace QOU.MassTheory.Backing.ReebPnMagnitudeCriticality

open Matrix QOU.MassTheory.ReebPnMagnitude

variable {R : Type*} [CommRing R]

/-- Closing clause of `prop:reeb-pn-magnitude-criticality`: if `z [2]_v = 1`, `s² = 1 + z²` and
`s g = z` (that is, `g = z / √(1 + z²)`), then `g² (1 + [2]_v²) = 1` and
`g² (5 + (v - v⁻¹)²) = 1`. -/
theorem closing_clause (v : Rˣ) {g z s : R}
    (hz : z * ((v : R) + (↑v⁻¹ : R)) = 1) (hs : s ^ 2 = 1 + z ^ 2) (hg : s * g = z) :
    g ^ 2 * (1 + ((v : R) + (↑v⁻¹ : R)) ^ 2) = 1 ∧
      g ^ 2 * (5 + ((v : R) - (↑v⁻¹ : R)) ^ 2) = 1 := by
  set b : R := (v : R) + (↑v⁻¹ : R) with hb
  have h1 : g ^ 2 * (1 + b ^ 2) = 1 := by
    -- g² (1 + z²) = g² s² = z², then multiply by b² and use z b = 1.
    have hgz : g ^ 2 * (1 + z ^ 2) = z ^ 2 := by
      rw [← hs]; linear_combination (s * g + z) * hg
    linear_combination (b ^ 2) * hgz + (-(g ^ 2) * (z * b + 1) + (z * b + 1)) * hz
  refine ⟨h1, ?_⟩
  rw [deformation_eq_ceiling v]; exact h1

/-- **`prop:reeb-pn-magnitude-criticality`**, items 1–4 and the closing clause. -/
theorem reeb_pn_magnitude_criticality (v : Rˣ) :
    -- (1) deformation identity
    (5 + ((v : R) - (↑v⁻¹ : R)) ^ 2 = 1 + ((v : R) + (↑v⁻¹ : R)) ^ 2) ∧
    -- (2) Cayley–Hamilton form, and the classical scalar 5 at b = 2
    (∀ b : R, ssMatrix b * ssMatrix b = (1 + b ^ 2) • 1) ∧
      ssMatrix (2 : R) * ssMatrix 2 = (5 : R) • 1 ∧
    -- (3) marginal stability, and the exact vanishing locus at b = [2]_v
    (∀ g b : R, (1 + g • ssMatrix b).det = 1 - g ^ 2 * (1 + b ^ 2)) ∧
      (∀ g : R, (1 + g • ssMatrix ((v : R) + (↑v⁻¹ : R))).det = 0 ↔
        g ^ 2 * (1 + ((v : R) + (↑v⁻¹ : R)) ^ 2) = 1) ∧
    -- (4) pn-sign blindness
    (∀ a w : R, parityD * exchangeMatrix a w * parityD = exchangeMatrix a (-w) ∧
      (1 + exchangeMatrix a w).det = (1 + exchangeMatrix a (-w)).det ∧
      ∀ (k : ℕ) (T : Matrix (Fin 4) (Fin 4) R), T * parityD = parityD * T →
        (T * exchangeMatrix a w ^ k).trace = (T * exchangeMatrix a (-w) ^ k).trace) ∧
    -- closing clause
    (∀ g z s : R, z * ((v : R) + (↑v⁻¹ : R)) = 1 → s ^ 2 = 1 + z ^ 2 → s * g = z →
      g ^ 2 * (1 + ((v : R) + (↑v⁻¹ : R)) ^ 2) = 1 ∧
        g ^ 2 * (5 + ((v : R) - (↑v⁻¹ : R)) ^ 2) = 1) := by
  refine ⟨deformation_eq_ceiling v, ss_matrix_sq, ?_, ss_det_marginal, ?_, ?_, ?_⟩
  · rw [ss_matrix_sq]; norm_num
  · intro g
    rw [ss_det_marginal, sub_eq_zero, eq_comm]
  · intro a w
    exact ⟨pn_sign_conjugation a w, pn_sign_det_invariant a w,
      fun k T hT => pn_sign_trace_blind a w k T hT⟩
  · intro g z s hz hs hg
    exact closing_clause v hz hs hg

end QOU.MassTheory.Backing.ReebPnMagnitudeCriticality
