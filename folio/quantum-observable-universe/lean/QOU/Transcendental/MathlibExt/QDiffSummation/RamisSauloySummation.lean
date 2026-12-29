import QOU.Transcendental.MathlibExt.QDiffSummation.ExistsSummation
import QOU.Transcendental.MathlibExt.QDiffSummation.SummationUnique
import QOU.Transcendental.MathlibExt.QDiffSummation.SylvesterUnit

/-!
# Proposition 2.5 of Ramis and Sauloy

Let `|q| > 1`. Take a q-difference module with integral slopes `μ 1 < … < μ k`, with the matrix
`A_U` which has the diagonal blocks `z^{μ i} Aᵢ` and the blocks `U i j` above them, and let `A₀` be
the matrix of the graded module, with the same diagonal blocks only. A formal isomorphism
`F(q z) A₀(z) = A_U(z) F(z)`, `F` unipotent, is in general divergent. The proposition replaces it by
a meromorphic one, for every direction `c` outside a finite subset of the elliptic curve
`ℂˣ / q^ℤ`.

**Why.** Let `Θ` be a theta function with `Θ(q z) = (z/c) Θ(z)` and simple zeros on `[-c; q]`. The
blocks `G i j = Θ^{μ j - μ i} F i j` are holomorphic on `ℂ \ {0}` exactly when the condition on the
poles holds, and in their equation the powers of `z` before the first term are gone:
`G i j (q z) = c^{μ i - μ j} Aᵢ G i j(z) Aⱼ⁻¹ + (blocks G l j with l > i)`. In Laurent coefficients
this is `qⁿ Gₙ - M Gₙ = Vₙ`. The condition on `c` says that `qⁿ - M` is invertible for all `n`, so
the coefficients are determined one block after the other. The inverses are bounded in `n`, so the
series converges on all of `ℂ \ {0}`.

The source normalises the blocks `U i j` to Laurent polynomials. Here they may be any functions
holomorphic on `ℂ \ {0}`. The statement is about meromorphic functions, so the field is `ℂ`;
`exists_summation` and `IsSummation.unique` hold for Banach spaces in place of `ℂʳ`.

Archimedean step: T2 ramis_sauloy_proposition_2_5
-/

set_option autoImplicit false

namespace MathlibExt.QDiffSummation

variable {k : ℕ} {V : Fin k → Type*} [∀ i, NormedAddCommGroup (V i)] [∀ i, NormedSpace ℂ (V i)]
  [∀ i, FiniteDimensional ℂ (V i)]

/-- **Proposition 2.5 of Ramis and Sauloy.** Let `|q| > 1`, `μ 1 < … < μ k` integers, `Aᵢ`
invertible, `U i l` holomorphic on `ℂ \ {0}` for `i < l`, and let `c ≠ 0` satisfy
`q^ℤ c^{μ i} Sp(Aᵢ) ∩ q^ℤ c^{μ j} Sp(Aⱼ) = ∅` for `i < j`. Then there is a unipotent `F`,
meromorphic on `ℂ \ {0}`, with `F[A₀] = A_U`, whose blocks `F i j` have poles only on `[-c; q]`, of
order at most `μ j - μ i`. It is unique: two such `F` have the same values outside `[-c; q]`.

Cited result: arxiv-math-0611521v1#proposition:2.5 -/
theorem ramis_sauloy_proposition_2_5 {q c : ℂ} (hq : 1 < ‖q‖) (hc : c ≠ 0) {μ : Fin k → ℤ}
    (hμ : StrictMono μ) (A : ∀ i, (V i →L[ℂ] V i)ˣ)
    (hA : ∀ i j, i < j → ∀ x ∈ spectrum ℂ (A i : V i →L[ℂ] V i),
      ∀ y ∈ spectrum ℂ (A j : V j →L[ℂ] V j), ∀ m n : ℤ,
        q ^ m * c ^ μ i * x ≠ q ^ n * c ^ μ j * y)
    (U : ∀ i l, ℂ → V l →L[ℂ] V i) (hU : ∀ i l, i < l → DifferentiableOn ℂ (U i l) {0}ᶜ) :
    ∃ F : ∀ i j, ℂ → V j →L[ℂ] V i, IsSummation q c μ A U F ∧
      ∀ F' : ∀ i j, ℂ → V j →L[ℂ] V i, IsSummation q c μ A U F' →
        ∀ i j z, z ≠ 0 → OffSpiral q c z → F' i j z = F i j z := by
  have hq0 : q ≠ 0 := norm_pos_iff.1 (one_pos.trans hq)
  haveI : ∀ i, CompleteSpace (V i) := fun i => FiniteDimensional.complete ℂ (V i)
  have hu : ∀ i j, i < j → ∀ n : ℤ,
      IsUnit (q ^ n • (1 : (V j →L[ℂ] V i) →L[ℂ] (V j →L[ℂ] V i)) -
        MathlibExt.QBorelLevel.conjOp (scaled hc μ A i) (scaled hc μ A j)) := fun i j hij n => by
    refine isUnit_sub_conjOp _ _ _ (Set.disjoint_left.2 fun w hw hw' => ?_)
    have hsm : ∀ {l : Fin k} {t : ℂ}, t ≠ 0 → w ∈ spectrum ℂ (t • (A l : V l →L[ℂ] V l)) →
        ∃ x ∈ spectrum ℂ (A l : V l →L[ℂ] V l), t * x = w := fun {l t} ht h => by
      rw [show t • (A l : V l →L[ℂ] V l) = Units.mk0 t ht • (A l : V l →L[ℂ] V l) from rfl,
        spectrum.unit_smul_eq_smul] at h
      obtain ⟨x, hx, rfl⟩ := h
      exact ⟨x, hx, rfl⟩
    obtain ⟨x, hx, hxw⟩ := hsm (zpow_ne_zero (μ i) hc) hw
    change w ∈ spectrum ℂ (q ^ n • c ^ μ j • (A j : V j →L[ℂ] V j)) at hw'
    rw [smul_smul] at hw'
    obtain ⟨y, hy, hyw⟩ := hsm (mul_ne_zero (zpow_ne_zero n hq0) (zpow_ne_zero (μ j) hc)) hw'
    exact hA i j hij x hx y hy 0 n (by rw [zpow_zero, one_mul, hxw, hyw])
  obtain ⟨F, hF⟩ := exists_summation hq hc hμ A hu U hU
  exact ⟨F, hF, fun F' hF' i j z hz ho => hF'.unique hq hc hμ hu hU hF i j hz ho⟩

end MathlibExt.QDiffSummation
