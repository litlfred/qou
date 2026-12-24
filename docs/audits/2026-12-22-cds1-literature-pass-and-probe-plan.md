# qou-cds1: literature pass and a proposed probe plan (2026-12-22)

Owner card 2026-12-22, option *"Literature pass, then preregister"*. This file
is the literature pass and a **proposed** plan. Nothing here is computed, wired or
adopted. The plan becomes a preregistration only once the owner approves it,
and it is committed before any probe exists.

## 1. Where the question stands (corpus first)

Q_β is the weight the decay functional puts on the isospin-3/2 block:
τ(Δ_S) = −(h[2]/2)(y₃ − y₁₁₁), and χ₍₂,₁₎(Δ_S) = 0
(`QBetaChiralityReduction.chi21_deltaS`;
[2026-11-20 audit §10](2026-11-20-qbeta-epsilon-is-ruled-not-derived.md)). The
CODATA value needs y₃ − y₁₁₁ ≈ 0.889 with order-zero E₀. That is about
[2]²[2]_{q²}/[3]², which is 8/9 at q = 1.

The routes the corpus has already closed, each as a scope-(a) negative unless marked otherwise:

| Route | Verdict | Where |
|---|---|---|
| z-substitution in the C ladder (z_C → z_D) | pruned; not a z-swap (Lean `decayLadder_zC_threeRow_ne_zero`) | bean, 2026-08-16 |
| bar-odd projection of the eigenphase | necessary, derived, not sufficient (−3.17 % in F) | [2026-08-18](2026-08-18-convention-d-two-row-cap-and-ck-magnifier.md) |
| two-row cap (Wenzl level 2) | an order too big, and it leaves no residue | same |
| any analytic phase ansatz | pruned (square-root branch point 0.062 % above q₀) | bean, 2026-08-16 |
| full Hecke tower | needs the free scale L_q, so it is a choice | bean, 2026-11-15 |
| rank-3 colour trace | wrong direction (z(r) decreasing in r) | bean, 2026-11-15 |
| derived D rungs | recover −0.013 % to −0.046 % of the gap | PR 8098 |
| cosh and GPMT levers | no closure on V³ | [2026-11-21](2026-11-21-cosh-gpmt-levers-audit.md) |
| γγ climbing family | excluded by writhe (scope b, Lean) | PR 9530 |
| six-strand descent H₆ → H₃ | no order-2 factor | [2026-11-27](2026-11-27-cds1-six-strand-h3-residue.md) |
| ladder on the live bases | F ∈ [0.998325, 0.999927]; cannot reach the 8G base's needed 1.0012 (scope b for the form) | [2026-12-03](2026-12-03-cds1-ladder-on-live-bases.md) |
| exact D-frame ladder | the ladder is the closed form; Q_β does not move | [2026-12-04](2026-12-04-qbeta-d-frame-ck-ladder-exact.md) |
| q-analogues of dim W and of the cubic | none within ladder size (3q misses by 0.57 %) | [2026-12-05](2026-12-05-qbeta-missing-structure-q-analogues.md) |
| restrictions of the Jimbo quantum trace (label C) | z_D, 1/3, 0 and 1; none reaches 0.889 | 2026-11-20 §10 |
| single-x Bessel tower on the current word | both readings fail the 1 % gate | [2026-12-20](2026-12-20-qbeta-21-current-word-retest-result.md) |

The bean's older target, 1 − F(q₀) = 1.6748 × 10⁻³, is measured against the
convention-C closed form Q_A. Under D there is no ladder to correct, so the
live target is the block weight above, not F.

## 2. Outside literature

| Work | Bears on | In the library? | Used on Q_β so far? |
|---|---|---|---|
| Jones, *Hecke algebra representations of braid groups and link polynomials*, Ann. Math. 126 (1987); Ocneanu trace | the Markov trace family tr_z | yes | yes (every route above) |
| Geck and Pfeiffer, *Characters of finite Coxeter groups and Iwahori–Hecke algebras* (2000), ch. 7–8: the symmetrising trace τ₀(T_w) = δ_{w,1} = Σ_λ χ_λ / s_λ, with s_λ the Schur elements | a **second** canonical functional on H_n, with weights 1/s_λ fixed by the algebra | yes (Geck) | **no**: no Q_β audit evaluates τ₀ or the Schur elements |
| Ram, *Weights of Markov traces on Hecke algebras*, arXiv:math/9806163 | closed forms of the Markov weights y_λ(z) | yes | yes (2026-08-16) |
| Kirillov and Reshetikhin (1989), Clebsch–Gordan and 6j coefficients of U_q(sl₂) | the "E/F round trip through isospin 3/2" that the 2026-11-20 audit names as the next target | no | **no**: named, never evaluated |
| Garoufalidis, Gu and Mariño, arXiv:2007.10190 and arXiv:2111.04763 (resurgence, Stokes constants of 4₁) | Borel resummation of a divergent ladder | yes | yes (Stokes audits); does not apply, since the D ladder converges (radius set by q* = 1.5733) |
| Garoufalidis and Zagier, *Knots, perturbative series and quantum modularity*, arXiv:2111.06645 | asymptotic factor of Kashaev-type series | yes | in one Q_β audit; no route to a block weight |
| Borsanyi et al., Science 347, 1452 (2015); Cottingham-formula literature | Δm_np = strong + electromagnetic split (about +2.52 and −1.00 MeV) | yes | comparison only, never a proof input (owner rule: no measured values in proofs) |

Two literature-fixed objects meet the open question and have never been
evaluated on it. Both are single objects, not families, so evaluating each
once is a test and not a search.

## 3. Proposed probe plan (for the owner to approve; not yet a preregistration)

**P1: the symmetrising trace on the Q_β element.** Evaluate
τ₀(Δ_S) = Σ_λ χ_λ(Δ_S)/s_λ exactly over ℚ(q). Use the Schur elements of H₃
from Geck and Pfeiffer, cross-checked by τ₀(1) = Σ_λ d_λ/s_λ = 1
and by τ₀(T_w) = 0 for w ≠ 1. Report y₃ − y₁₁₁ under τ₀ and Q_β with the
production E₀. P1 tests one fixed functional, so one number comes out.

**P2: the q-Clebsch–Gordan round trip through isospin 3/2.** Weight the (3)
block by the product of squared U_q(sl₂) Clebsch–Gordan coefficients for the
path n (T³ = −½) → isospin-3/2 → p (T³ = +½), taken from the
Kirillov–Reshetikhin closed forms. All intermediate paths are listed and
reported. Only the path fixed by the weak current, one T₊ step through the
(3) block, is scored. The other paths are reported, not chosen among.

**Pass bars, fixed now.** Primary: |Q_β^pred/Q_β^CODATA − 1| ≤ u² =
7.3 × 10⁻⁵, the ladder rung size used by the 2026-12-05 audits. If both probes
miss it, the result is a scope-(a) negative for that object. Reported but not
a pass: within 1 %. q₀ is the proton pin, and the E₀ form is the production
one; the order-zero E₀ is a second column, not a choice.

**What would not count.** No combination of P1, P2 or other functionals is
formed after the numbers are seen. No power of q, rescaling or cut is added. A
hit is a conjecture with a tracking bean, never a proved result, until the
Lean statement is written and checked.

**Cost.** Both probes are exact rational computations on H₃, a few minutes of
compute. The Lean step comes only after a hit.

Prepared in https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg (bean `qou-cds1`).
