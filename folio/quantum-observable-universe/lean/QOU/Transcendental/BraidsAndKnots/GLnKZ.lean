import QOU.BraidsAndKnots.GLnKZAlgebra
import QOU.Transcendental.BraidsAndKnots.KZPentagon
import QOU.Transcendental.BraidsAndKnots.KZHexagon
import QOU.Transcendental.BraidsAndKnots.KZShiftPhi
import Mathlib.Analysis.Matrix.Normed

/-!
# The KZ pentagon and hexagon for `𝔤𝔩_n` on `V^{⊗3}`, `V^{⊗4}`, `V = ℂⁿ`

Stage S1 of bean `qou-zoyv` (the Drinfeld category `D_ℏ`).

For `𝔤𝔩_n` with the trace form the split Casimir on legs `i, j` of `V^{⊗m}` is the flip `P_{ij}`
(`FuchsianFormal.casimir_eq_flip` for `m = 2`), so the KZ residues are `t_{ij} = ℏ P_{ij}`.
This file proves, for these concrete residues:

* the infinitesimal pure-braid relations `KZ4.Res.Rel` (`kzRes_rel`);
* non-resonance of every boundary residue `ℏ P_{ij}`, `T₁₂₃ = ℏ(P₁₂ + P₁₃ + P₂₃)`,
  `T₂₃₄`, and of `−ℏ(P₁₂ + P₂₃)`, whenever `ℏ ∉ ℚ` (via `GLnResidues.nonResonant_of_int_roots`:
  `S = P₁₂ + P₁₃ + P₂₃` satisfies `S³ = 9S`, `Q = P₁₂ + P₂₃` satisfies `(Q² − 1)(Q² − 4) = 0`);
* hence the **pentagon** (`pentagon_gln`) and the **hexagon** (`hexagon_gln`) for the concrete
  KZ associator `Φ_KZ` in the Banach algebra of matrices (operator `ℓ^∞` norm), as instances of
  `KZPentagon.pentagon` and `KZHexagon.hexagon`.

Sorry-free.

-- Ref: [leitner2026] beans/defs/qou-zoyv (stage S1)

Archimedean step: T2 pentagon_gln (the KZ associator evaluated on `ℏ P_{ij}`; `hexagon_gln` is the
same evaluation). The residues, their pure-braid relations and non-resonance are algebraic and live
in `QOU/BraidsAndKnots/GLnKZAlgebra.lean` (bean `qou-tnz5`).
-/

namespace QOU.KZ.GLnKZ

open Polynomial QOU.KZ.FuchsianFormal QOU.KZ.GLnResidues QOU.KZ.KZ4

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

/-! ### Pentagon and hexagon in the Banach algebra of matrices -/

section Analytic

variable {n : ℕ} {c : ℂ}

/-- **The KZ pentagon for `𝔤𝔩_n` on `V^{⊗4}`.** For `ℏ ∉ ℚ` and `t_{ij} = ℏ P_{ij}`,
`Φ(T₂₃₄, t₁₂) Φ(t₂₃, t₃₄) Φ(T₁₂₃, T₂₃₄) Φ(t₁₂, t₂₃) Φ(t₃₄, T₁₂₃) = 1`. -/
theorem pentagon_gln (hc : ∀ r : ℚ, (r : ℂ) ≠ c) :
    KZPentagon.Φ (kzRes n c).T234 (kzRes n c).t12 (nonResonant_T234 hc)
        (nonResonant_smul_P 0 1 hc) *
      KZPentagon.Φ (kzRes n c).t23 (kzRes n c).t34 (nonResonant_smul_P 1 2 hc)
        (nonResonant_smul_P 2 3 hc) *
      KZPentagon.Φ (kzRes n c).T123 (kzRes n c).T234 (nonResonant_T123 hc)
        (nonResonant_T234 hc) *
      KZPentagon.Φ (kzRes n c).t12 (kzRes n c).t23 (nonResonant_smul_P 0 1 hc)
        (nonResonant_smul_P 1 2 hc) *
      KZPentagon.Φ (kzRes n c).t34 (kzRes n c).T123 (nonResonant_smul_P 2 3 hc)
        (nonResonant_T123 hc) = 1 :=
  KZPentagon.pentagon _ (kzRes_rel n c) _ _ _ _ _

/-- The three-point residues `A = ℏ P₁₂`, `B = ℏ P₂₃` and `C = −A − B` on `V^{⊗3}`. -/
theorem nonResonant_C (hc : ∀ r : ℚ, (r : ℂ) ≠ c) :
    NonResonant (-(c • P n (0 : Fin 3) 1) - c • P n 1 2) := by
  have : -(c • P n (0 : Fin 3) 1) - c • P n 1 2 = (-c) • (P n 0 1 + P n 1 2) := by
    rw [neg_smul, smul_add]; abel
  rw [this]
  refine nonResonant_smul_sum_two _ _ (P_mul_self _ _) (P_mul_self _ _) ?_ (-c) ?_
  · simp only [P, flipP, permP_mul]; congr 1; decide
  · intro r hr; exact hc (-r) (by push_cast; rw [hr, neg_neg])

/-- **The KZ hexagon for `𝔤𝔩_n` on `V^{⊗3}`.** For `ℏ ∉ ℚ`, `A = ℏ P₁₂`, `B = ℏ P₂₃`,
`C = −A − B`: `e^{−iπA} Φ(C,A) e^{−iπC} Φ(B,C) e^{−iπB} Φ(A,B) = 1`. -/
theorem hexagon_gln (hc : ∀ r : ℚ, (r : ℂ) ≠ c) :
    KZHexagon.eπ (c • P n (0 : Fin 3) 1) *
      KZPentagon.Φ _ _ (nonResonant_C hc) (nonResonant_smul_P 0 1 hc) *
      KZHexagon.eπ (-(c • P n (0 : Fin 3) 1) - c • P n 1 2) *
      KZPentagon.Φ _ _ (nonResonant_smul_P 1 2 hc) (nonResonant_C hc) *
      KZHexagon.eπ (c • P n (1 : Fin 3) 2) *
      KZPentagon.Φ _ _ (nonResonant_smul_P 0 1 hc) (nonResonant_smul_P 1 2 hc) = 1 := by
  have hA := nonResonant_smul_P (n := n) (0 : Fin 3) 1 hc
  have hB := nonResonant_smul_P (n := n) (1 : Fin 3) 2 hc
  have hC := nonResonant_C (n := n) hc
  exact KZHexagon.hexagon _ _ (fun k hk => (hA k hk).1) (fun k hk => (hB k hk).1)
    (fun k hk => (hC k hk).1) _ _ _ _ _ _
    (KZPentagon.H0_zero _ _ hA) (KZPentagon.H0_gauge _ _ hA)
    (KZPentagon.H0_zero _ _ hB) (KZPentagon.H0_gauge _ _ hB)
    (KZPentagon.H0_zero _ _ hB) (KZPentagon.H0_gauge _ _ hB)
    (KZPentagon.H0_zero _ _ hC) (KZPentagon.H0_gauge _ _ hC)
    (KZPentagon.H0_zero _ _ hC) (KZPentagon.H0_gauge _ _ hC)
    (KZPentagon.H0_zero _ _ hA) (KZPentagon.H0_gauge _ _ hA)

/-- Non-resonance of `ℏ (P_{ij} + P_{kl})` for two flips satisfying the braid relation. -/
theorem nonResonant_smul_P_add {m : ℕ} {i j k l : Fin m}
    (hb : Equiv.swap i j * (Equiv.swap k l * Equiv.swap i j) =
      Equiv.swap k l * (Equiv.swap i j * Equiv.swap k l))
    (hc : ∀ r : ℚ, (r : ℂ) ≠ c) : NonResonant (c • P n i j + c • P n k l) := by
  rw [← smul_add]
  refine nonResonant_smul_sum_two _ _ (P_mul_self _ _) (P_mul_self _ _) ?_ c hc
  simp only [P, flipP, permP_mul]; congr 1

/-- **The KZ pentagon for `𝔤𝔩_n` in Drinfeld's coproduct form**, on `V^{⊗4}`, `ℏ ∉ ℚ`:
`Φ^{234} Φ^{1,23,4} Φ^{123} = Φ^{1,2,34} Φ^{12,3,4}`. -/
theorem pentagon_drinfeld_gln (hc : ∀ r : ℚ, (r : ℂ) ≠ c) :
    KZPentagon.Φ (kzRes n c).t23 (kzRes n c).t34 (nonResonant_smul_P 1 2 hc)
        (nonResonant_smul_P 2 3 hc) *
      KZPentagon.Φ ((kzRes n c).t12 + (kzRes n c).t13) ((kzRes n c).t24 + (kzRes n c).t34)
        (nonResonant_smul_P_add (by decide) hc) (nonResonant_smul_P_add (by decide) hc) *
      KZPentagon.Φ (kzRes n c).t12 (kzRes n c).t23 (nonResonant_smul_P 0 1 hc)
        (nonResonant_smul_P 1 2 hc) =
    KZPentagon.Φ (kzRes n c).t12 ((kzRes n c).t23 + (kzRes n c).t24)
        (nonResonant_smul_P 0 1 hc) (nonResonant_smul_P_add (by decide) hc) *
      KZPentagon.Φ ((kzRes n c).t13 + (kzRes n c).t23) (kzRes n c).t34
        (nonResonant_smul_P_add (by decide) hc) (nonResonant_smul_P 2 3 hc) :=
  KZShiftPhi.pentagon_drinfeld _ (kzRes_rel n c) _ _ _ (nonResonant_T123 hc)
    (nonResonant_T234 hc) _ _ _ _

end Analytic

end QOU.KZ.GLnKZ
