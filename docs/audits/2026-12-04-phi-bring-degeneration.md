# Φ (08a2, germ route): a stable-graph model of Bring's degeneration

Date: 2026-12-04. Bean `qou-l4t2`, epic 08a2. Follows
[`2026-12-04-phi-germ-route-step.md`](2026-12-04-phi-germ-route-step.md), sections "The
identification" and "Bring's degeneration". Exploration only: no instance or term of
`GermPeriodShare`, no core definition, axiom or master parameter changed, nothing wired into
compute. Φ stays open.

## Literature

- D. Mumford, *An analytic construction of degenerating curves over complete local rings*,
  Compositio Math. 24 (1972) 129–174. A curve over a complete local field whose stable reduction
  is *totally degenerate* (all components rational, double points ordinary) is a Schottky
  quotient; its dual graph has `b₁ = g`, and each independent cycle gives a vanishing cycle
  (locally `xy = π`, a `G_m` loop).
- L. Gerritzen, M. van der Put, *Schottky Groups and Mumford Curves*, LNM 817 (1980). Mumford
  curves; the dual graph of the stable reduction is the quotient of the Bruhat–Tits tree by the
  Schottky group, `b₁ = g`.
- P. Deligne, D. Mumford, *The irreducibility of the space of curves of given genus*, Publ.
  IHÉS 36 (1969) 75–109. Stable curves; for `g ≥ 2` the automorphism scheme is finite and
  unramified, so `Aut(C_η) → Aut(C_0)` is injective; stable reduction is unique, hence
  equivariant.
- E. Arbarello, M. Cornalba, P. Griffiths, *Geometry of Algebraic Curves II*, Grundlehren 268
  (2011), Ch. X (and Ch. XII). Dual (stable) graphs; arithmetic genus `b₁(Γ) + Σ g_v`; the
  0-dimensional boundary strata of `M̄_g` are the trivalent graphs with all `g_v = 0`
  (`2g − 2` vertices, `3g − 3` edges).
- M. Baker, S. Norine, *Riemann–Roch and Abel–Jacobi theory on a finite graph*, Adv. Math. 215
  (2007) 766–788. Genus of a connected graph `|E| − |V| + 1`.
- SGA 7 I, Exp. IX (Grothendieck); S. Bosch, W. Lütkebohmert, M. Raynaud, *Néron Models*,
  §9.2 Ex. 8. Toric rank of the semistable reduction of `Jac(C)` equals `b₁` of the dual graph
  of the stable reduction of `C`; the toric rank is an isogeny invariant.
- J. Silverman, *The Arithmetic of Elliptic Curves*, GTM 106, Prop. VII.5.5: `E/K` has
  potentially multiplicative reduction iff `v(j) < 0`.
- G. Riera, R. Rodríguez, *The period matrix of Bring's curve*, Pacific J. Math. 154 (1992)
  179–200. Serre's result `Jac(Bring) ~ E⁴`, `E : y² = x³ − 675x − 79650`, `j = −25/2`
  (corpus: `QOU/Nuclear/BringEllipticCurveJInvariant.lean`, `ColourCubicIso50a1.lean`).
- H. W. Braden, T. P. Northover, *Bring's Curve: its Period Matrix and the Vector of Riemann
  Constants*, SIGMA 8 (2012) 065, arXiv:1206.6004 (title corrected 2026-12-04; it does not state Jac ~ E⁴); H. W. Braden, L. Disney-Hogg, *Bring's curve: old and
  new* (arXiv:2208.13692). The elliptic quotients have `j(τ₀) = −5·29³/2⁵`, `j(5τ₀) = −25/2`,
  `j(3τ₀)`, `j(15τ₀)`, all with a power of `2` in the denominator. Disney-Hogg states it does
  not treat positive characteristic. Neither paper gives a stable reduction of Bring's curve.
- M. Weber, *Kepler's small stellated dodecahedron as a Riemann surface*, Pacific J. Math. 220
  (2005) 167–182. Bring as the `{5/2, 5}` surface; no degeneration.
- F. Herrlich, *Die Ordnung der Automorphismengruppe einer p-adischen Schottkykurve*, Math. Ann.
  246 (1980) 125–130: a `p`-adic Mumford curve with `p ≥ 7` has `|Aut| ≤ 12(g − 1)`
  (quoted via Cornelissen–Kato–Kontogeorgis, arXiv:math/9908173). For `g = 4` that is `36 < 120`.

No reference found gives a degeneration or the stable reduction of Bring's curve. Web searches
for "Bring's curve stable reduction / Mumford curve" returned nothing specific.

**Corpus grep** (`folio/`, `docs/`, `lean/QOU`: stable graph, dual graph, maximal / totally
degenerate, Mumford curve, Schottky): no prior degeneration or stable-graph work. The only "dual
graph" is the map-dual `Γ*` of the `{5,4}` tiling in `BringPermutohedron.lean`, which is a graph
*on* the smooth surface, not the dual graph of a special fibre.

## Result (Lean)

Sorry-free; `#print axioms` (scratch copy) gives `propext`, `Classical.choice`, `Quot.sound`
only, for every theorem below. Checked with lean-direct (`lean` 4.24.0, no `lake`).

**Combinatorial**: `folio/quantum-observable-universe/lean/QOU/MassTheory/BringMaximalDegeneration.lean`
(namespace `QOU.MassTheory.BringMaximalDegeneration`).

- `StableGraph V H`: half-edges `H`, vertex map, fixed-point-free involution `ι` (the two
  branches of a node), vertex genera, connectedness, stability `2 g_v + val(v) ≥ 3`.
  `b1 = |E| − |V| + 1`, `arithGenus = b1 + Σ g_v`, `IsTotallyDegenerate` (all `g_v = 0`),
  `IsTrivalent`.
- `bringGenus_eq`: `g(Bring) = (2 − χ)/2 = 4`, from `bringTiling_b1`.
- `b1_eq_bringGenus`, `b1_eq_four`: a totally degenerate stable graph of arithmetic genus
  `g(Bring)` has `b₁ = g(Bring) = 4`.
- `card_le_six`, `numEdges_le_nine`: stability forces `|V| ≤ 6`, `|E| ≤ 9`.
- `trivalent_iff_card_six`, `numEdges_eq_nine_of_trivalent`: trivalent iff `|V| = 6`, then
  `|E| = 9`.
- `k33`, `k33_b1`, `k33_trivalent`, `k33_arithGenus`, `exists_maximal_bring_graph`: `K₃,₃` is a
  trivalent totally degenerate stable graph, `b₁ = 9 − 6 + 1 = 4 = g(Bring)` computed from its
  counts. It is only an existence witness; it is not claimed to be Bring's reduction.
- `aut_trivial_of_pow_five`: on a trivalent stable graph with 6 vertices, an automorphism with
  `σ⁵ = 1` on half-edges and vertices is the identity. (Fixed vertices are `≡ 6 ≡ 1 mod 5`; with
  one fixed vertex, `ι` would be a fixed-point-free involution of its three half-edges.)
- `serreJ_padicVal_two`, `serreJ_padicVal_five`: `v₂(−25/2) = −1`, `v₅(−25/2) = 2`.

**Period**: `folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/BringDegenerationVanishingPeriods.lean`
(namespace `QOU.Archimedean.BringDegenerationVanishingPeriods`).

- `graphPeriodSum Γ = Σ_{Fin b₁(Γ)} ∮ dq/q`; by definition it is
  `vanishingPeriodSum b₁(Γ)`.
- `graphCycleSum_bring (Core; formerly graphPeriodSum_bring)`: for a totally degenerate stable graph of Bring's genus it is
  `vanishingPeriodSum 4`. The `4` is `b₁` of the graph, which equals the tiling genus; it is no
  longer a literal.
- `bettiMeasure_eq_inv_graphPeriod`: `μ₁ = 1/(π · b₁(surface))` equals `1/‖graphPeriodSum Γ‖`
  (two counts: `b₁(surface) = 8` from the tiling, `2 · b₁(graph) = 8` from the graph).
- `phi_equation_iff_arithGenus`: for totally degenerate `Γ` with `b₁ > 0`, the Φ *equation*
  `channelCount · (1/‖graphPeriodSum Γ‖) = a₀` holds iff `arithGenus Γ = g(Bring)`.
  `phi_equation_k33`: it holds on `K₃,₃`. These are equations, not the class.

Both files are imported in `QOU.lean`. `PhiVanishingCyclePeriod.lean` is unchanged.

## Is the germ's degeneration maximal?

**Not derived. It is stated below as an open named hypothesis.** Four findings bear on it.

1. **Over `ℂ` there is no canonical degeneration of Bring's curve.** Bring's curve is rigid
   (one point of `M₄`; quotient signature `(0; 2, 4, 5)`). A one-parameter family whose general
   fibre is Bring's curve is isotrivial and has potentially good reduction, so it has no
   vanishing cycles. A complex degeneration "of Bring" is therefore a path in `M̄₄` from
   `[Bring]` to a boundary stratum. Every stable graph of genus 4 occurs, `K₃,₃` among them.
   Choosing the trivalent one because it gives `g = 4` would be a fit.
2. **No symmetric maximal degeneration.** Stable reduction is unique, so it is equivariant, and
   `Aut(C_η) → Aut(C_0)` is injective (Deligne–Mumford). When every component is a `ℙ¹` with
   three special points, `Aut(C_0) → Aut(Γ)` is injective. By `aut_trivial_of_pow_five`, a
   trivalent genus-4 graph has no automorphism of order 5. So no degeneration of Bring's curve
   that keeps even the `C₅ ⊂ S₅` symmetry is maximal in the trivalent sense. A totally
   degenerate one with higher-valence vertices is not excluded.
3. **The one canonical totally degenerate reduction is 2-adic (cited, not formalised).** With
   `Jac(Bring) ~ E⁴` and `v₂(j(E)) = −1 < 0` (`serreJ_padicVal_two`), `E` has potentially
   multiplicative reduction at 2. The toric rank is an isogeny invariant, so `Jac(Bring)` has
   potential toric rank 4 = g at 2. Since toric rank = `b₁` of the dual graph, the stable
   reduction of Bring's curve over a finite extension of `ℚ₂` is totally degenerate, with
   `b₁ = 4` (Bring is a Mumford curve over a finite extension of `ℚ₂`). By finding 2 its graph is
   not trivalent. At 5, `v₅(j) = 2 ≥ 0`, so the toric rank is 0. At `p ≥ 7` Herrlich's bound
   `36 < 120` also rules out a Mumford curve. This needs the cited theorems (SGA 7 IX, Raynaud,
   Tate) and is not in Lean.
4. **The corpus's germ holonomy does not select a degeneration of Bring's curve.** Germ steps
   G1–G3 (`docs/workplans/2026-11-28-08a2-gauss-manin-period-map.md`) identify the Hecke
   representation at `q² = −1` with the Picard–Lefschetz monodromy of the **Legendre (elliptic)**
   family. Its degeneration is the nodal cubic, with one vanishing cycle, at an archimedean cusp.
   Bring's curve enters only through `Jac(Bring) ~ E⁴`. Moving the modulus of `E` gives a family
   `E_τ⁴` of abelian varieties whose degeneration has toric rank 4. That is maximal for the
   abelian variety, but it is not shown to be a family of Jacobians, so it is not a degeneration
   of a curve. Its "4" is also the number of `E` factors, a different quantity from `b₁` of a
   dual graph. Nothing in the germ route is 2-adic, so it does not reach finding 3 either.

**Open hypothesis `GermDegenerationIsMumford`** (prose only: no Lean class, axiom or instance).
*The degeneration selected by the germ holonomy, namely the Legendre/Tate cusp of the elliptic
factor `E` (G1–G3), extends to a degeneration of Bring's curve whose special fibre is totally
degenerate: arithmetic genus `g(Bring)`, all components rational. Its vanishing cycles are then
the `b₁(Γ) = 4` independent cycles of the dual graph `Γ`, and `graphPeriodSum Γ` is the period
that Φ's `μ₁` inverts.*

Given that hypothesis, `graphCycleSum_bring (Core; formerly graphPeriodSum_bring)` and `phi_equation_iff_arithGenus` give the Φ
equation with `g = b₁(Γ)` from the graph. Without it, the Lean results say only what any
totally degenerate stable model of Bring's genus would contribute. By finding 2, such a model
can carry the `S₅` symmetry only if it is not trivalent.

## What is still open

- `GermDegenerationIsMumford` (above).
- The 2-adic statement of finding 3 in Lean: needs Raynaud's toric-rank theorem and the
  isogeny `Jac(Bring) ~ E⁴` over a number field. Neither is in Mathlib.
- The actual dual graph of Bring's 2-adic stable reduction (vertices, valences, the `S₅` action
  on it) is not computed. It would need a 2-adic model of Bring's curve.

## Owner ruling relayed during this work

2026-12-04 21:15Z (owner card tap, relayed by the coordinator): *Φ's period share reads the Kohno
form `dx/y` (equal in norm to `dq/q`, share `2π`), not `dx/(2y)`.* So each vanishing cycle of
the graph contributes `‖·‖ = 2π`, exactly the `gmPeriod` norm that `graphPeriodSum` sums. The
"Which form" item of the previous audit is settled by this ruling for the norm; nothing in the
Lean above changes.
