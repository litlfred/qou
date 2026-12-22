import QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule.ReLogNegSqOfBranchRelation
import QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule
import QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule.SumReflectionOfBranch
import QOU.Core.FiveTwoSaddleSumRule

/-!
# `FiveTwoSaddleSumRule`, step 11 of 11: `re_V_real_root_eq_rogers`

Split from `QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 re_V_real_root_eq_rogers
-/


namespace FiveTwo

open Complex


/-- **`Re V₃ = 3·L(y₃) − π²`**, with `L` the Rogers dilogarithm.

`L₂` stands for `Li₂(y)`; the identity is about the logarithmic terms only, so
no dilogarithm theory is needed and this file stays Mathlib-only. -/
theorem re_V_real_root_eq_rogers {y L₂ : ℝ} (hy : 0 < y)
    (hrel : 2 * Real.log y = 3 * Real.log (1 - y)) :
    (3 * (L₂ : ℂ) + Complex.log (-(y : ℂ)) ^ 2).re
      = 3 * (L₂ + Real.log y * Real.log (1 - y) / 2) - Real.pi ^ 2 := by
  rw [Complex.add_re, re_log_neg_sq_of_branch_relation hy hrel]
  simp only [Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im]
  norm_num
  ring

/-! ### §7d — the distribution (Kubert) route: the algebraic skeleton

The header records the identified route to the missing second equation as the
Kubert/distribution relation applied to `Li₂(y²) = Li₂((1−y)³)`, and says it is
"not formalized here". The **algebraic** half is formalized below, sorry-free;
the analytic half — a complex `Li₂` carrying the distribution identity —
remains open, and nothing here closes the sum rule.

The route runs through the **cube root**. If `u³ + u² = 1` then `y := u³`
solves the saddle cubic and `1 − y = u²`, so the single parameter `u` presents
`y` and its reflection *simultaneously*; the branch equation `y² = (1−y)³`
becomes `u⁶ = u⁶` (`branch_trivial_in_cubeRoot`). That is the reason to prefer
`u`, and it is why the distribution relation is the natural next input.

**A correction, recorded because the wrong version was drafted first.** An
earlier draft of this section claimed the distribution family is *vacuous* on
the Galois sum — that summing the relation over the orbit degenerates to
`A = A`, making the whole family a no-go. That claim is **false**. The reason
it is false is exactly `saddle_comp_cube_factor` and `reflected_comp_sq_factor`
below: `X⁹ − 2X⁶ + 3X³ − 1` and `X⁶ − X⁴ + 2X² − 1` are both **reducible**, so
the `Li`-sum over the nine (resp. six) numbers splits into sums over *smaller*
orbits instead of being one irreducibly new unknown. Both cubic factors
`X³ + X² − 1` and `X³ − X² + 1` have discriminant `−23` — the same field as
`y`. So the distribution relation is genuinely informative; what it is not is
*sufficient*, which is a different and much weaker statement.

Numerics for the split, to 60 dps, are in
`computations/probes/qbeta_5two_route40_distribution_factors_probe.py`.
Bean `qou-0yqu`.

**The 5₂ sum rule is PROVED**: `QOU.QBeta.FiveTwoComplexPentagon.fiveTwo_saddle_sum_rule` and `fiveTwoSaddleSumRule_holds`, sorry-free, standard axioms. -/

/-! The two factorizations again in **generating-polynomial** form. For a monic
`R` of degree `d` with roots `Xᵢ`, `∏ᵢ (1 − Xᵢ z) = z^d · R(1/z)`, which is the
coefficient list of `R` read low-to-high; this is the form in which the
identity `Σᵢ Li₂(Xᵢ) = −∫₀¹ log ∏ᵢ(1 − Xᵢ z) / z dz` transports a
factorization into a relation between `Li₂` sums. (Note the direction: the
highest-first coefficient list *is already* the generating polynomial
low-to-high — reversing it is the natural-looking error, and it is wrong.) -/

/-! ### §7e — the sum rule **is** a flattened-Rogers statement

Probes Routes 42–45 (`qou-xblo`) measured that the sum rule sits naturally in
the *extended* Bloch group rather than the ordinary one: `Σ_σ D(σ y) = 0`
identically, so the Bloch–Wigner regulator — the ordinary group's — is blind to
it, while the flattened Rogers dilogarithm

    R̂(z; p, q) = Li₂ z + ½·log z·log(1−z) − (πi/2)·(p·log(1−z) + q·log z)

gives `Σ_σ R̂(y_σ; ε_σ, 0) = −π²/6` at 60 dps, with `ε` the branch data that
`branch_data_of_cubic` above already proves integral.

⚠ **That numerical identity is NOT proved here and nothing below claims it.**
What *is* proved is the bridge: the corpus's `V`-form and the flattened form
differ by an **elementary** term, over an abstract `Li`, using only the branch
relation. So the two statements are equivalent, and a proof of either is a proof
of the other. That turns "they differ by an elementary term, verified to 50 dps"
into a theorem, and it is the whole of what knowing the new target buys in Lean
— the analytic content (a complex `Li₂`, the pentagon identity, `ℬ̂(ℂ)`) is
still absent from Mathlib and from this corpus.

The theorems of this section live in `QOU.Core.FiveTwoSaddleSumRule` under the same names,
stated over a commutative ring with the logarithm an abstract function `lg`, `w` for `πi`
(`w² = −π²`) and `h` a half; the complex reading is `lg = Complex.log`, `w = π·i`, `h = 1/2`. -/

/-! ### §7f — the pentagon collapses on the diagonal

Route 46 measured that the Rogers pentagon, summed over the three embeddings of
the 5₂ saddle orbit at `x = y = z`, equals `3π²/2` **exactly with principal
branches and no flattening** (residual 2.5e-60) — where the sibling `c`-orbit
needs a branch correction. That measurement is analytic and is not proved here.

What *is* proved is the algebra underneath it: on the diagonal `x = y = z` two
pairs of the five arguments coincide, so the five-term relation is really a
three-term one. That is what makes the relation concrete enough to use, and it
needs no dilogarithm theory at all.

The theorems of this section live in `QOU.Core.FiveTwoSaddleSumRule` under the same names,
stated over a commutative ring with the logarithm an abstract function `lg`, `w` for `πi`
(`w² = −π²`) and `h` a half; the complex reading is `lg = Complex.log`, `w = π·i`, `h = 1/2`. -/

/-! ### §7g — Neumann's kernel condition, and why `R` does not see the flattening

Route 49 read the definitions from Neumann, *Extended Bloch group and the
Cheeger–Chern–Simons class*, Geom. Topol. 8 (2004) (`library/0307092v2/0307092v2.pdf`):

* `R(z;p,q) = R(z) + (πi/2)·(p·log(1−z) + q·log z) − π²/6`, valued in `ℂ/π²ℤ`;
* `ℬ̂(ℂ) = ker ν` with `ν([z;p,q]) = (log z + pπi) ∧ (−log(1−z) + qπi)`.

Expanding `ν`, membership forces `3q + 2p = 0` at each root. The two theorems
`admissible_correction` and `nu_pi_part_eq_zero_iff` (in `QOU.Core.FiveTwoSaddleSumRule`) are the algebraic content of that, and they need no dilogarithm at all —
only the branch relation, which `branch_data_of_cubic` already supplies.

⚠ The *numerical* statements of Routes 42–49 — `Σ_σ R(y_σ) = −(2π/3)·arg(y₁)`,
`Vol(5₂) = 3·D(y₁)`, the irrationality of `arg(y₁)/π` — are **not** proved here
and are not stated as theorems anywhere in this corpus. They need a complex
`Li₂` carrying the five-term identity, which Mathlib does not have. -/

/-! ### §7h — the five-term (pentagon) identity: its derivative vanishes

The analytic input this whole lane is missing is the five-term identity for a
complex `Li₂`. Its standard proof is two steps: differentiate in one variable
and show the derivative vanishes identically, then pin the constant. **Step one
is algebra**, and it is proved here.

Writing `L(z) = Li₂(z) + ½·log z·log(1−z)` for the Rogers dilogarithm,
`L′(z) = −½·( log(1−z)/z + log z/(1−z) )`. Differentiating the pentagon sum in
`x` and expanding every `log` of a composite argument into the five basic ones —

    log a₃ = log(1−x) − log(1−xy),      log(1−a₃) = log x + log(1−y) − log(1−xy)
    log a₄ = log(1−xy),                 log(1−a₄) = log x + log y
    log a₅ = log(1−y) − log(1−xy),      log(1−a₅) = log y + log(1−x) − log(1−xy)

— the coefficient of each of `log x`, `log(1−x)`, `log y`, `log(1−y)`,
`log(1−xy)` vanishes separately as a rational function. That is the content
below, with the five logs left as free variables so no branch choice is made.

⚠ **This is not the five-term identity.** Two things are still owed: the
`HasDerivAt` statements assembling `L′` from `hasDerivAt_cLiTwoExt'` through the
chain rule, and — the genuinely delicate part — the branch conditions under
which the three `log` expansions above actually hold. Those expansions are
exactly where flattening enters, so the branch bookkeeping of Routes 45–46 and
Neumann's `ker ν` are the same difficulty showing up again. Nothing here
discharges them.

**The 5₂ sum rule is PROVED**: `QOU.QBeta.FiveTwoComplexPentagon.fiveTwo_saddle_sum_rule` and `fiveTwoSaddleSumRule_holds`, sorry-free, standard axioms. -/


end FiveTwo
