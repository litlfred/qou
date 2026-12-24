import QOU.Transcendental.QCalculus.PhiBProdLociDensity.DualPrefactorZerosCountable

/-!
# The periodicity loci are dense (G5 specialization: discharges the loci-density inputs)

Discharges the last carried inputs of
`PhiBProdUniquenessComplete.phiBProd_uniqueUpToScalar` — the density of the two periodicity
loci `S₀, S₁` — for the concrete substrate `phiBProd`, giving a `phiBProd` uniqueness statement
whose **only** remaining hypothesis is the honest regularity `MeromorphicNFOn Φ₁`.

The loci are taken as the explicit membership sets, so `hmem₀`/`hmem₁` are definitional. Their
density is `dense_compl_of_countable` applied to the **total bad set** — a finite union of the
prefactor lattice (`Common.dense_*Pole_compl`'s pattern) and `phiBProd`'s zeros (and one shift),
each **countable**: `phiBProd`'s zeros inject into `{num = 0} ∪ {den = 0}`, and each product's
zeros are a countable union over `k` of the factor `ℤ`-lattices.

Verified `lean`-direct against the merged `phiBProd` chain + `Common.PeriodicDense`. Sorry-free.

-- Ref: [leitner2026] docs/audits/2026-07-26-faddeev-keystone-7xvy-canonical-arc.md

The earlier steps of this file are a chain of modules under `PhiBProdLociDensity/`, one
archimedean step each (issue #12834).

Archimedean step: T3 phiBProd_uniqueUpToScalar_of_normalForm
-/
open Complex Set
open QOU.MathlibExt.PhiBProd
open QOU.MathlibExt.FaddeevQuantumDilogarithm
open QOU.QBeta.PhiBProdProductConvergence
open QOU.QBeta.PhiBProdDivisor

namespace QOU.QBeta.PhiBProdLociDensity

/-- **`phiBProd` uniqueness up to scalar — loci discharged.** Any substrate `FaddeevPhi` +
`FaddeevPhiStripGrowth` solution `Φ₁` in meromorphic normal form is proportional to `phiBProd`.
The dense periodicity loci are constructed explicitly and their density is proved from the
countability of the prefactor and `phiBProd`-zero sets. The **only** remaining hypothesis is the
honest regularity `MeromorphicNFOn Φ₁`. -/
theorem phiBProd_uniqueUpToScalar_of_normalForm {t : ℝ} (ht : 0 < t) {Φ₁ : ℂ → ℂ}
    [FaddeevPhi (substrateB t) Φ₁] [FaddeevPhiStripGrowth (substrateB t) Φ₁]
    (hΦ₁NF : MeromorphicNFOn Φ₁ Set.univ) :
    ∃ c, ∀ z, phiBProd (substrateB t) z ≠ 0 → Φ₁ z = c * phiBProd (substrateB t) z := by
  set b := substrateB t with hbdef
  have hb : b ≠ 0 := by
    intro h; have := substrateB_re_pos ht; rw [← hbdef, h] at this; simp at this
  have hβ : 0 < (b ^ 2).im := substrateB_sq_im_pos ht
  -- S₀
  set S₀ : Set ℂ := {z : ℂ |
    (1 : ℂ) + Complex.exp (I * (Real.pi : ℂ) * b ^ 2) * Complex.exp (2 * (Real.pi : ℂ) * b * z) ≠ 0
      ∧ phiBProd b z ≠ 0 ∧ phiBProd b (z + I * b) ≠ 0} with hS0def
  set S₁ : Set ℂ := {z : ℂ |
    (1 : ℂ) + Complex.exp (2 * (Real.pi : ℂ) * (z + I / (2 * b)) / b) ≠ 0
      ∧ phiBProd b z ≠ 0 ∧ phiBProd b (z + I / b) ≠ 0} with hS1def
  have hdenseS₀ : Dense S₀ := by
    set bad₀ : Set ℂ := {z : ℂ | (1 : ℂ) + Complex.exp (I * (Real.pi : ℂ) * b ^ 2)
          * Complex.exp (2 * (Real.pi : ℂ) * b * z) = 0}
        ∪ {z : ℂ | phiBProd b z = 0} ∪ {z : ℂ | phiBProd b (z + I * b) = 0} with hbad0
    have hcnt : bad₀.Countable :=
      ((primaryPrefactor_zeros_countable b hb).union
        (phiBProd_zeros_countable b hβ hb)).union
        (phiBProd_shift_zeros_countable b (I * b) hβ hb)
    have heq : S₀ = bad₀ᶜ := by
      rw [hS0def, hbad0]; ext z
      simp only [Set.mem_setOf_eq, Set.mem_compl_iff, Set.mem_union, not_or, ne_eq]
      tauto
    rw [heq]; exact PeriodicDense.dense_compl_of_countable hcnt
  have hdenseS₁ : Dense S₁ := by
    set bad₁ : Set ℂ := {z : ℂ | (1 : ℂ) + Complex.exp (2 * (Real.pi : ℂ) * (z + I / (2 * b)) / b) = 0}
        ∪ {z : ℂ | phiBProd b z = 0} ∪ {z : ℂ | phiBProd b (z + I / b) = 0} with hbad1
    have hcnt : bad₁.Countable :=
      ((dualPrefactor_zeros_countable b hb).union
        (phiBProd_zeros_countable b hβ hb)).union
        (phiBProd_shift_zeros_countable b (I / b) hβ hb)
    have heq : S₁ = bad₁ᶜ := by
      rw [hS1def, hbad1]; ext z
      simp only [Set.mem_setOf_eq, Set.mem_compl_iff, Set.mem_union, not_or, ne_eq]
      tauto
    rw [heq]; exact PeriodicDense.dense_compl_of_countable hcnt
  exact PhiBProdUniquenessComplete.phiBProd_uniqueUpToScalar ht hΦ₁NF hdenseS₀ hdenseS₁
    (fun z hz => hz) (fun z hz => hz)

end QOU.QBeta.PhiBProdLociDensity
