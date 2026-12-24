import QOU.Transcendental.Nuclear.FiveTwoRootLabelling.CurveYpair

/-!
# The real root as a differentiable function of `c` — bean `qou-glbl`

Gap A's last piece. `hasDerivAt_envelopeS` takes the root labelling
`Y₁ Y₂ Y₃ : ℝ → ℂ` as given, differentiable functions; this file builds the one
that carries the real root.

## Why this labelling and no other — Route 36 G9

    Y₁ φ = ((realRoot (cos φ) : ℝ) : ℂ)
    (Y₂ φ, Y₃ φ) = otherRoots (t − 2c) (t² − 2ct + 2c + 1)

is forced, not chosen. Every fact it needs was already proved:

| need | supplied by |
|---|---|
| the root exists | `exists_root_mem_Ioo` |
| it is **unique** in `(0,1)` | `real_root_neg_of_ne` — every other real root is negative |
| the IFT applies | `unitCubic_deriv_ne_zero`, and `∂p/∂y ≥ 7/4` is *tight* |
| the other two are continuous through the collision | `continuous_otherRoots` |

and `Y₁` comes out **real-valued by construction**, which is exactly the shape
`hasDerivAt_log_neg_ofReal` needs. That was the one residue `log_neg_route` left
open: route 2's lemma wants `Y` real-valued *near* `φ`, not merely real *at* `φ`,
and no pointwise fact about roots can supply it. The construction does.

## What uniqueness is for

`exists_hasDerivAt_implicit` is **local**: it produces *some* `g` solving the
equation near `c`, with no claim that `g` is the root anyone else means.
Uniqueness in `(0,1)` is what turns that into a statement about `realRoot` —
`g` is continuous and lands in the open interval `(0,1)`, so it *is* `realRoot`
near `c`, and the derivative transfers.

The bound has to be *strict* because uniqueness is quoted at **nearby**
parameters, not merely at `c` itself.

## The bound is `c < 3/2`, and getting past `c = 1` was the point

A first version carried `hc : c < 1`. That excludes `c = 1`, which is `φ = 0`, an
endpoint of the transport — so it would have cost an **exceptional point**, and
`envelopeS_total` tolerates exactly one, already spent on the collision
`φ₀ = 137.9206708879635°`. Two exceptions would have meant Gap A does *not* close
by assembling what is already proved.

It costs nothing, because uniqueness has a **second and independent proof** near
`c = 1`. `∂p/∂t = 3t² − 4ct + (2c+1)` has discriminant-in-`t` equal to
`16c² − 24c − 12`, negative on `c ∈ (−0.3956…, 1.8956…)`; so on `[1/2, 3/2]` the
cubic is strictly *increasing*, hence injective, hence has at most one real root
anywhere (`strictMono_unitCubic`). No root structure enters.

The two regimes overlap on `[1/2, 1]`: `real_root_neg_of_ne` covers `c ≤ 1`,
monotonicity covers `[1/2, 3/2]`. Together (`eq_realRoot'`) they give uniqueness
for every `c < 3/2` — which contains the entire arc range `[−1,1]` *plus* a
two-sided neighbourhood of the endpoint. So `c = 1` is interior, and `φ = 0`
needs no exception.

`VSide` separately is false at `φ = π` (Route 36 G7) and needs `x.im ≠ 0`, so it
lives on the open arc; this file covers all of `[0,π]`.

## The derivative

    dt/dc = −2t(1−t) / (3t² − 4ct + 2c + 1)

Checked against a numerical derivative at seven values of `c` spanning the arc,
agreeing to `5.7e-42` (Route 36). At `c = 3/4` it is exactly `−2/7`, the point
where `unitCubic_deriv_ge`'s bound `7/4` is attained.

**The 5₂ sum rule is PROVED**: `QOU.QBeta.FiveTwoComplexPentagon.fiveTwo_saddle_sum_rule`
and `fiveTwoSaddleSumRule_holds`, sorry-free, standard axioms.

The earlier steps of this file are a chain of modules under `FiveTwoRootLabelling/`, one
archimedean step each (issue #12834).

Archimedean step: T3 hasDerivAt_Ypair_snd
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Set Filter Topology _root_.MathlibExt

/-- `Yreal` never vanishes — it is a root in `(0,1)`. -/
theorem Yreal_ne_zero (φ : ℝ) : Yreal φ ≠ 0 := by
  simp only [Yreal, ne_eq, Complex.ofReal_eq_zero]
  exact (realRootPath_pos φ).ne'

/-- **`Y₃`, the conjugate branch.** Same hypothesis, opposite sign on the
imaginary part. -/
theorem hasDerivAt_Ypair_snd {φ : ℝ} (h : pairDisc φ < 0) :
    HasDerivAt (fun u => (Ypair u).2)
      (((-(realRootPath' φ + 2 * Real.sin φ) / 2 : ℝ) : ℂ)
        - ((pairNegDisc' φ / (2 * Real.sqrt (pairNegDisc φ)) / 2 : ℝ) : ℂ) * Complex.I) φ := by
  have hneg : 0 < pairNegDisc φ := by rw [pairNegDisc_eq_neg]; linarith
  have hb : HasDerivAt (fun u : ℝ => ((-pairBeta u / 2 : ℝ) : ℂ))
      (((-(realRootPath' φ + 2 * Real.sin φ) / 2 : ℝ) : ℂ)) φ :=
    Complex.ofRealCLM.hasFDerivAt.comp_hasDerivAt φ
      ((hasDerivAt_pairBeta φ).neg.div_const 2)
  have hi : HasDerivAt (fun u : ℝ => ((pairIm u : ℝ) : ℂ) * Complex.I)
      (((pairNegDisc' φ / (2 * Real.sqrt (pairNegDisc φ)) / 2 : ℝ) : ℂ) * Complex.I) φ :=
    (Complex.ofRealCLM.hasFDerivAt.comp_hasDerivAt φ (hasDerivAt_pairIm hneg)).mul_const _
  have heq : (fun u : ℝ => (Ypair u).2) =ᶠ[𝓝 φ]
      fun u : ℝ => ((-pairBeta u / 2 : ℝ) : ℂ) - ((pairIm u : ℝ) : ℂ) * Complex.I := by
    filter_upwards [eventually_disc_neg h] with u hu
    rw [Ypair_of_disc_neg hu]
  exact (hb.sub hi).congr_of_eventuallyEq heq

end QOU.QBeta.FiveTwoDeformedSaddle
