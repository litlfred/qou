import QOU.Transcendental.MassTheory.StokesSingularCountAffineAnalytic.NotStokesSurfaceTermOfBounds

/-!
# QOU.Mass.StokesSingularCountAffine — a Stokes singular count `≥ 9A + 1` is not a surface term

`QOU.Mass.HyperbolicSurfaceLaw` bridged Yekutieli's non-abelian Stokes estimate to the bulk
criterion: the estimate splits into a **good** term counted by the `4^k` kites of the tessellation
(an area count) and a **bad** term bounded by the number of **singular points** of the surface map
(`|bad| ≤ m`; `bad = ∅` if the map is linear), one dimension down. The 2026-08-30 audit reads the
surface coefficient `a_S` as proportional to that singular count for the spanning surface of the
nuclear braid closure, and bean `qou-yc1m` asks the question nobody had answered: **how does that
count scale with `A`?**

This file gives a conditional answer: a count of at least `9A + 1` is not a surface term. That the
count is this large is hypothesis (H1) below.

## 🛑 First, a correction to the reading this file inherited — including from my own #6929

The 2026-08-30 audit, and `HyperbolicSurfaceLaw`'s header repeating it, said the bad set is
"counted by the singular points of the map defining the surface". **That is the 1-dimensional
string case** (held text, `sec-000-0-introduction.md:2280`: *"Let m be the number of singular
points of the map σ. Then |bad(k)| ≤ m."*). In the **2-dimensional** case the kite map
`τ : I² → X` is *linear by definition* (Def 4.1.1, `:3278`) and has no singular points at all;
there, Def 4.4.12 (`:3964`) makes an index **good iff the forms `α|Zᵢ` and `β|Zᵢ` are smooth**,
and Lemma 4.4.13's proof (`:3969-3976`) covers *"the singular locus of α and the singular locus of
β"* by `m` line segments `Zⱼ` and sets `a₀ := 2m`, `a₁ := 2·Σ len(Zⱼ)`. These constants fail for
small kites (`docs/audits/2026-11-29-cited-results-errata.md`); **`a₀ = 0`, `a₁ = 3l` hold**, with
`l` the number of segments. So:

* the bad set is the singular locus of the **connection**, not of the surface parametrization;
* the number of segments enters through `a₁`, and only in an **upper** bound for the bad set;
* **if `(α, β)` are smooth, `a₀ = a₁ = 0` on every surface at every `A`** — the Stokes route
  then supplies **no surface term of any size**. A Stokes surface term *requires a singular
  connection*, and the corpus has no `(α, β)` as forms at all (bean `qou-20bk`: *"Step 2's
  curvature is stipulated, not a form"*).

The Euler argument below is correct as mathematics; what it says about the Stokes surface term is
therefore **conditional on a hypothesis about the connection**, stated as `hsing` in the theorem
and named here so it is not mistaken for a derived fact.

## The argument, with its hypothesis in the open

Take any **cell decomposition** of the surface, with `V` vertices, `E` edges and `F` faces.
Euler's formula gives, for **any** decomposition with at least one
vertex and one face,

    E = V + F − χ  ≥  2 − χ                                   (`edges_ge_two_sub_chi`)

and the canonical closure's Seifert surface has **`χ = −9A + 1`** — not measured but *computed*
from `n = 3A` disks and `12A − 1` bands, both of which the corpus derives for all `A`
(`qou-hu1f`: *"`11A + (A−1) = 12A − 1`; the fit was right and is now derived"*), so

    E  ≥  9A + 1                                              (`edges_ge_of_chi_canonical`)

**The 1-skeleton of any cell decomposition of the spanning surface grows at least linearly in
`A`.** That bound is sharp (the one-vertex polygon presentation attains it) and it generalises two
exact counts the corpus already holds — `AffineCountIsNotASurfaceTerm.crossingCount = 12A − 1` and
`TransverseSurfaceCurvature.seifertBettiOne_extensive`, which is `1 − χ` affine for all `A` — from
one decomposition to all of them. It is not a new number.

**(H1) The hypothesis:** that the number of bad kites is at least `9A + 1` for all large `A`. This
is an assumption about the count itself. Lemma 4.4.13 only bounds that count from above (`a₀ = 0`,
`a₁ = 3l`, with `l` the number of segments), and a singular locus that runs along the edges of the
kites gives no bad kite. Under (H1), against the Seifert surface's own cells
`3A + (12A − 1) = 15A − 1`, the boundary/bulk ratio is bounded below by something tending to
`3/5`, never to `0`, and **the Stokes singular count is not a surface term**
(`stokes_canonical_not_surfaceTerm`): like the hyperbolic ball, it renormalises the volume
coefficient and supplies no `A^(−1/3)`.

## Scope — three tiers, kept apart

* **Proved (scope-(b), the invariant is Euler's formula):** the edge lower bound for every cell
  decomposition; that a boundary count bounded below by an affine function with positive slope,
  over a bulk count bounded above by an affine function, has a ratio that does not vanish and so
  fails `StokesSurfaceTerm`; and the instantiation at the canonical closure's counts.
* **Derived inputs, cited not measured:** `n = 3A`, `c = 12A − 1`, hence `χ = −9A + 1`, `2g = 8A`
  with `μ = A + 1`. **One trap in the corpus, recorded here:** `μ = A + 1` is carried as a
  *hypothesis* `(hmu : mu = A + 1)` in `SLq2LabelParity.lean:77` and `TorusKnotPages.lean:82`, yet
  `total_curvature_is_the_computable_half_probe.py:43` and its witness cite it as *"(exact,
  Lean-proved)"* — conditional-proved ≠ premise-established. The probe-level derivation is
  `the_canonical_closure_is_a_chain_of_torus_links_probe.py:40-55`; no Lean proves it.
* **(H1), NOT discharged and not currently dischargeable (scope-(a)):** the corpus has no
  connection forms, so nothing can be said about where they are singular. This file gives the
  criterion and the bound; it cannot supply the premise. **Two ways out, both named:** a connection
  smooth on every kite, which gives `a₀ = a₁ = 0` and *no* Stokes surface term at all; or a
  singular locus that meets the interiors of only sublinearly many kites. Euler's formula excludes
  neither, so (H1) is genuinely where the content is.
* **The only escape from the Euler bound itself** is a spanning surface with `χ` sublinear in `A`,
  i.e. genus growing slower than `A`; none is proposed anywhere in the corpus, and for the
  canonical closure `g = 4A` is derived.
* **Not a fit.** No coefficient appears.

So the two routes the owner asked to be connected — the hyperbolic ball and the surface of kites —
end in the same place for the same structural reason, **to the extent the Stokes one is a surface
term at all**: each has a boundary that is a fixed fraction of its bulk, the ball because
`S/V ≥ 2` in `H³` (proved, unconditional), the Stokes surface because (H1) assumes a bad count that
grows at least as fast as Euler's lower bound for the edges (proved, conditional on (H1)).

Ground ring: `ℤ` for the counting, `ℝ` for the limit.

-- Ref: [leitner2026] folio/quantum-observable-universe/lean/QOU/Mass/HyperbolicSurfaceLaw.lean
-- Ref: [leitner2026] docs/audits/2026-08-30-nonabelian-stokes-and-the-surface-term.md
-- Ref: [leitner2026] computations/probes/every_seifert_invariant_is_affine_probe.py (χ = −9A+1, six nuclei)
-- Ref: [yekutieli2015] A. Yekutieli, Nonabelian multiplicative integration on surfaces (Def 4.4.12, Lemma 4.4.13)

The earlier steps of this file are a chain of modules under `StokesSingularCountAffineAnalytic/`, one
archimedean step each (issue #12834).

Archimedean step: T3 stokes_canonical_not_surfaceTerm
-/

namespace QOU.Mass.StokesSingularCountAffine

open Filter QOU.Mass.HyperbolicSurfaceLaw

/-- The Seifert surface's cell count for the canonical closure: `3A` disks and `12A − 1` bands. -/
noncomputable def seifertCells (A : ℝ) : ℝ := 15 * A - 1

/-- **Under (H1), the Stokes singular count of the canonical closure is not a surface term.** The
hypothesis `hsing` IS (H1): a singular count that is at least `9A + 1` eventually. Euler's formula
gives this bound for the edges of a cell decomposition, not for the singular count.
Over the Seifert cell count `15A − 1` its ratio is bounded below by something tending to `3/5`,
so it fails `StokesSurfaceTerm`. Like the hyperbolic ball, the Stokes route then renormalises the
volume coefficient and supplies no `A^(−1/3)`. Nothing here discharges `hsing`; see the header. -/
theorem stokes_canonical_not_surfaceTerm (sing : ℝ → ℝ)
    (hsing : ∀ᶠ A in atTop, 9 * A + 1 ≤ sing A) :
    ¬ StokesSurfaceTerm seifertCells sing := by
  apply not_stokesSurfaceTerm_of_bounds seifertCells sing 15 (-1) 9 1 (by norm_num) (by norm_num) hsing
  filter_upwards [eventually_gt_atTop (1 : ℝ)] with A hA
  unfold seifertCells
  constructor <;> linarith

end QOU.Mass.StokesSingularCountAffine
