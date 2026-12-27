import QOU.Transcendental.MassTheory.BlochWignerPositive.RegulatorMuClassPos

/-!
# The Bloch–Wigner function is positive on the upper half plane

**Theorem** (`blochD_pos`). If `0 < Im z` then `0 < D(z)`.

This is the analytic fact that makes a regulator nonzero. The proof is elementary
once the pieces in the corpus are put together:

* on the upper half plane `D(z) = Λ(α) + Λ(β) + Λ(γ)`, the Lobachevsky function at
  the three dihedral angles of the ideal tetrahedron of shape `z`
  (`FiveTermProof.blochD_eq_lob`); the angles lie in `(0, π)` and sum to `π`
  (`arg_mem_Ioo_of_im_pos`, `tet_im_pos`, `tetAngles_sum_eq_pi`);
* `Λ(t) = Cl₂(2t)/2` has derivative `−log(2 sin t)` on `(0, π)`
  (`QOU.Knot.hasDerivAt_Cl_2_series`), is continuous, odd, and `π`-periodic.

With `γ = π − α − β` and `Λ(π − x) = −Λ(x)`, the sum is
`φ(α) = Λ(α) + Λ(β) − Λ(α + β)` on `[0, π − β]`. It vanishes at both ends, and
`φ'(α) = log(sin(α + β)/sin α)`, whose sign is that of
`sin(α + β) − sin α = 2 sin(β/2) cos(α + β/2)`: positive before the midpoint
`(π − β)/2` and negative after. So `φ > 0` in the interior (`lob_add_sub_pos`).

Consequences:
* `regulator_nahmClass_pos`: a Nahm class with every shape in the upper half plane
  has positive regulator, so it is a nonzero element of `B(ℂ) ⊗ ℚ`.
* `regulator_r2lClass_pos`, `regulator_muClass_pos`: the `R²L` (control) and `μ`
  (`R⁴L`) classes at their upper-half-plane roots have positive regulator.

A single evaluation of `D`, no limit, no `[Coev E]` instance, no numerical value.

Archimedean step: T3 regulator_nahmClass_pos. Steps 1 to 8 (from `continuous_Lob` to
`regulator_muClass_pos`) are one per module in the `BlochWignerPositive/` chain, ending at
`RegulatorMuClassPos`, which this file imports; the polynomial bound `tau_root_re_lt_one`
is in `QOU.Core.MuCubicRootComplex` (bean `qou-tnz8`). The two other regulator statements
stay here with it because they quantify over integer matrices.

-- Ref: [zagier1986] DOI 10.1007/BFb0084581
-- Ref: [thurston1978] The geometry and topology of three-manifolds
-/

namespace QOU.Archimedean.BlochWignerPositive

open Real QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Archimedean.FiveTermProof
open QOU.Archimedean.NahmBlochBridge QOU.Archimedean.LeptonBundleNahm QOU.Archimedean.NeumannZagierBloch
open QOU.Archimedean.NahmRegulator QOU.Archimedean.LeptonBundleRegulator

noncomputable section

/-- **A Nahm class with every shape in the upper half plane has positive regulator.** -/
theorem regulator_nahmClass_pos {ι : Type*} [Fintype ι] [Nonempty ι] {A : Matrix ι ι ℤ}
    (s : NahmSolution ℂ ι A) (h : ∀ i, 0 < (s.w i : ℂ).im) : 0 < regulator (nahmClass s) := by
  rw [regulator_nahmClass]
  exact Finset.sum_pos (fun i _ => blochD_pos (h i)) Finset.univ_nonempty

/-- **A Neumann–Zagier class with every shape in the upper half plane has positive
regulator.** -/
theorem regulator_nzClass_pos {ι : Type*} [Fintype ι] [Nonempty ι] {A B : Matrix ι ι ℤ}
    (s : NZSolution ℂ ι A B) (h : ∀ i, 0 < (s.w i : ℂ).im) : 0 < regulator (nzClass s) := by
  rw [regulator_nzClass]
  exact Finset.sum_pos (fun i _ => blochD_pos (h i)) Finset.univ_nonempty

/-- **The `RᵃL` Bloch class is nonzero** at any solution of the gluing rows whose shapes
all lie in the upper half plane, for every `a ≥ 3`: its regulator
`det B · ∑ D(zᵢ)` is nonzero. The hypothesis is a property of the given solution;
that the geometric solution has it for every `a` is not proved here. -/
theorem regulator_raClass_ne_zero {a : ℕ} (h3 : 3 ≤ a)
    (s : NZSolution ℂ (Fin (a + 1)) (NeumannZagierBloch.raA a) (NeumannZagierBloch.raB a))
    (h : ∀ i, 0 < (s.w i : ℂ).im) :
    regulator ((NeumannZagierBloch.raB a).det • nzClass s) ≠ 0 := by
  obtain ⟨hreg, hdet⟩ := regulator_raClass h3 s
  rw [hreg]
  have hsum : 0 < ∑ i, blochD (s.w i : ℂ) :=
    Finset.sum_pos (fun i _ => blochD_pos (h i)) Finset.univ_nonempty
  exact mul_ne_zero (by exact_mod_cast hdet) hsum.ne'

end

end QOU.Archimedean.BlochWignerPositive
