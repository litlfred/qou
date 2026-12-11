# Form C, hypothesis H-fact: is the one-loop normalisation applied once per loop? (2026-12-04)

Bean `qou-l4t2`. Follows [`2026-12-04-formc-c2-structure.md`](2026-12-04-formc-c2-structure.md),
part (i) and the open hypothesis **H-fact**. Also reads
[`2026-12-04-phi-germ-route-step.md`](2026-12-04-phi-germ-route-step.md).

Form C, Φ, every core definition and every master parameter are unchanged. No instance or term
of `GermPeriodShare` or of any other conditional class is added; the Φ equation
`channelCount · μ₁ = a₀` enters only as an explicit hypothesis `hΦ`. Nothing is wired into
compute. No measured value enters, and no alternative below was chosen by its numerical miss.

Lean: [`QOU/Transcendental/MassTheory/FormCTwoLoopNormalisation.lean`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/FormCTwoLoopNormalisation.lean)
(namespace `QOU.Archimedean.FormCTwoLoopNormalisation`). No sorry; all 14 theorems depend only
on `propext`, `Classical.choice`, `Quot.sound` (checked with `#print axioms` in a scratch copy,
lean-direct). Imported from `QOU.lean`.

## Summary

| Part of H-fact | Status | Lean | Missing step |
|---|---|---|---|
| (1) Φ step once per independent loop | **Reduced, not derived.** It follows from *per-loop* channel symmetry; it does **not** follow from the corpus ρ applied diagonally to both loops (counterexample). | `symanzik_basis_invariant`, `thetaFlows_card`, `thetaEdgeLabels_card`, `const_of_perLoop_invariant`, `perLoop_share`, `twoLoop_share_eq_mu1_sq`, `twoLoop_factorizes_of_perLoop`, `theta_selected_channel`; negative: `diagonal_share`, `diagonal_quarter_iff`, `diagonal_not_enough` | **H-fact-1 (per-loop channel symmetry)** |
| (2) Δ_B3 in the graph value | **Derived at the level of the leading coefficient a₀**, given that the thermal factor depends only on the Reeb charge. Exact separation needs the plane coefficient to be charge-independent; this is iff. | `reeb_plane_separate`, `chargeDependent_split`, `separation_iff_charge_independent` | **H-fact-2 (charge-independent plane kernel)**, a theorem for a₀ (Vassilevich), open for the subleading terms |

## Literature

- **Loop-momentum measure per loop.** C. Itzykson, J.-B. Zuber, *Quantum Field Theory*
  (McGraw-Hill 1980), Ch. 6 (Feynman rules in momentum space; loop counting). Each internal line carries
  `d^dk/(2π)^d`, each vertex `(2π)^d δ(Σk)`; solving the deltas leaves `∫ d^dk/(2π)^d` per loop,
  `L = I − V + 1` (Euler). So "one `(2π)^{−d}` per loop" is a **consequence** of local
  per-line and per-vertex rules plus momentum conservation, not an independent rule.
- **Graph polynomials, loop-by-loop.** C. Bogner, S. Weinzierl, "Feynman graph polynomials",
  Int. J. Mod. Phys. A 25 (2010) 2585, [arXiv:1002.3458](https://arxiv.org/abs/1002.3458), §2–3:
  after Schwinger parametrisation, `∫ ∏_{r=1}^L d^dk_r/(iπ^{d/2}) e^{−kᵀMk + …} ∝ U^{−d/2} e^{−F/U}`,
  `U = det M` = sum over spanning trees; the loop-momentum basis may be changed by any
  unimodular map without changing `U`. See also Bogner–Weinzierl,
  [arXiv:1006.4099](https://arxiv.org/abs/1006.4099) (properties), and
  S. Weinzierl, *Feynman Integrals* (2022), [arXiv:2201.03593](https://arxiv.org/abs/2201.03593).
- **Graph theory of Feynman integrals.** N. Nakanishi, *Graph Theory and Feynman Integrals*,
  Gordon and Breach, New York 1971. Kirchhoff (conservation) laws on graphs, the cycle space and
  the parametric forms; circulations on a connected graph form a group of rank `b₁ = I − V + 1`.
- **Graph Jacobian / Kirchhoff polynomial.** M. Kotani, T. Sunada, "Jacobian tori associated with
  a finite graph and its abelian covering graphs", Adv. Appl. Math. 24 (2000) 89–110; and
  [arXiv:1901.09797](https://arxiv.org/abs/1901.09797) (multidimensional Symanzik polynomials).
  `U` is the Gram determinant of `H₁(G, ℤ)` for the edge-length metric: the `b₁` loop angles live on
  a torus `H₁(G,ℝ)/H₁(G,ℤ)`, and integration over it is a product of `b₁` circle integrals
  (Fubini), whatever the basis.
- **Heat kernel.** D. V. Vassilevich, "Heat kernel expansion: user's manual", Phys. Rep. 388
  (2003) 279–360, [arXiv:hep-th/0306138](https://arxiv.org/abs/hep-th/0306138), §4.1: for
  `D = −(g^{μν}∇_μ∇_ν + E)` with any connection, `a₀ = (4π)^{−n/2} ∫ tr(1)`; the connection
  (field strength `Ω`) first enters at `a₄` (`Ω_{μν}Ω^{μν}`). So the **leading** coefficient is
  independent of a U(1) charge coupling; charge dependence starts at higher order (for a constant
  field in the plane, Mehler/Landau: `B/(4π sinh Bt) = (1/(4πt))(1 − (Bt)²/6 + …)`).

What the literature does **not** give: a rule fixing how the corpus channel pair
(`H^{1,0} ⊕ H^{0,1}`, Clause B) propagates through a two-loop graph. Standard QFT fixes such
counts (colour factors `N^{#index loops}`, flavour sums) from vertex rules, which the corpus
does not define for this slot.

## Corpus grep (reuse)

Grepped `folio/`, `docs/`, `lean/QOU` for per-loop measure, loop factorisation, `first Betti`,
`cyclomatic`, `independent loop`. Reused:

- `FormCTwoLoopStructure`: `twoLoopGaussian`, `twoLoop_plane_factor`, `theta_symanzik`, `mu1`
  (used in `theta_selected_channel`, `reeb_plane_separate`).
- `EmTwoLoopMeasureConnected`: `LoopMeasure`, `Factorizes` (used in
  `twoLoop_factorizes_of_perLoop`).
- `EmPerLoopMeasureConditional`: `channelCount`, `channelCount_eq_two` (Φ's channel count;
  the class `GermPeriodShare` is **not** used, only its equation as a hypothesis).
- `PerLoopMeasureShadowAssembly`: the corpus ρ is defined on **one** loop's mode pair
  (`rho_forced_equal_split`, `channel_share_is_half`); no two-loop channel space is defined.
- `PerLoopMeasureBettiRoute`, `PhiVanishingCyclePeriod`, `BringMaximalDegeneration`: μ₁ = 1/(π b₁),
  `b₁` of Bring's curve (not of the Feynman graph). Owner ruling 2026-12-04 21:15Z: the period share
  per loop is 2π (Kohno `dx/y`).
- No existing lemma counts channel configurations on a multi-loop graph or proves a per-loop
  factorisation of the measure. None found for "loop-by-loop" in `lean/QOU`.

## (1) Is the Φ step applied once per loop?

**What is basis-free.** `symanzik_basis_invariant`: `det(Mᵀ A M) = det A` when `(det M)² = 1`.
The loop matrix of a graph is defined only up to a unimodular change of `H₁`-basis, so `U` is
intrinsic, and so is the number `b₁ = rank H₁` of per-loop Gaussian factors. Two pieces of the
per-loop normalisation are therefore **derived** per loop: the `(2π)^{−d}` (Itzykson–Zuber,
Euler's formula) and the period share `2π` per loop (owner ruling): the loop angles live on the
torus `H₁(G,ℝ)/H₁(G,ℤ)`, and integrating over it is a product of `b₁` circle integrals.

**What is not.** Φ has a third piece: the channel share `1/channelCount = 1/2` (Clause B,
the conjugate pair `H^{1,0} ⊕ H^{0,1}` exchanged by ρ). At two loops the channel-summed total is
`a₀² · U⁻¹` (`twoLoop_plane_factor`), and μ₂ is the share of the selected channel. The answer
depends on how channels are assigned on the graph:

| channel rule | channels on θ (`I = 3`, `V = 2`, `b₁ = 2`) | selected share | Lean |
|---|---|---|---|
| one channel per loop, symmetry per loop (equivalently a label conserved at vertices, a `ℤ/2`-circulation) | `2^{b₁} = 4` | `a₀²/4 = μ₁²` | `perLoop_share`, `twoLoop_share_eq_mu1_sq`, `thetaFlows_card` |
| one free label per line | `2^I = 8` | `μ₁²/2` | `thetaEdgeLabels_card` |
| ρ acting on both loops at once (`ρ ⊗ ρ`) | 4, but only two orbits | `T/2 − w(+−)`, anything in `[0, 2μ₁²]` | `diagonal_share`, `diagonal_not_enough` |

`perLoop_share`: if the weight on `C^L` (one channel per loop) does not change when the channel of
one loop changes, every channel carries `total/|C|^L`. With `|C| = channelCount`, `hΦ` and total
`a₀²`, the selected channel is `μ₁²` (`twoLoop_share_eq_mu1_sq`), the measure factorises
(`twoLoop_factorizes_of_perLoop`), and on the θ graph the selected channel of the normalised
integral is `μ₁² / U` (`theta_selected_channel`). The conserved-label rule gives the same count:
`thetaFlows_card` shows the labels conserved at both vertices number `|G|^{b₁}`; adding a cycle
flips the channels along that loop only, which is the per-loop symmetry.

`diagonal_quarter_iff`, `diagonal_not_enough`: the corpus ρ, applied to both loops at once,
forces `w(++) = w(−−)` and `w(+−) = w(−+)` and nothing more. The share `T/4` holds **iff** the
mixed channels `(1,0)⊗(0,1)` weigh as much as the pure ones; a nonnegative ρ⊗ρ-invariant weight
with share `T/2` exists. So the corpus's one-loop ρ does not by itself give `μ₁²`.

**Open, named: H-fact-1 (per-loop channel symmetry).** *On the two-loop graph, the reality
involution acts on each independent loop separately: the two-loop channel weight is invariant
under `ρ ⊗ id` and `id ⊗ ρ` (for some, hence any, basis of `H₁`), not only under `ρ ⊗ ρ`.
Equivalently, the Hodge-type channel is a `ℤ/2` label conserved at the vertices, or the mixed
channels weigh as much as the pure ones.* Under H-fact-1, part (1) is a theorem
(`twoLoop_share_eq_mu1_sq`). It needs a two-loop vertex rule for the channel pair, which the
corpus does not define.

The same dichotomy appears on the Betti route: `μ₁ = 1/(2π · g)`, the `2π` per loop derived,
and the `1/g` a sum over the `g` vanishing cycles. At two loops this gives `1/g²` if each loop
sums its own cycles independently and `1/g` if both loops must sit on the same cycle. Which holds
is H-fact-1 again, with `C` the set of vanishing cycles.

## (2) Does Δ_B3 sit in the graph value?

`reeb_plane_separate`: if the thermal weight `F n` depends only on the Reeb charge `n`, and the
plane Gaussian does not depend on `n`, then
`Σ'_n F n · (normalised two-loop plane integral) = a₀² · (Σ' F) / U`. The measure `a₀²` is a
constant, independent of the charge and of the Schwinger parameters, so it comes out of every
later integral (proper time included). Everything thermal, Δ_B3 included, is in the graph value
by linearity. This is the Fubini step: Reeb charge and plane momenta are different coordinates.

The proviso is the plane kernel's charge dependence. In the corpus geometry the Reeb charge `n`
couples to the plane through the circle-bundle connection, so the charge-`n` plane operator is a
magnetic Laplacian. `separation_iff_charge_independent`: `Σ F n · c n = c₀ Σ F n` for every
finitely supported thermal weight iff `c n = c₀` for all `n`; otherwise the defect
`Σ F n (c n − c₀)` (`chargeDependent_split`) is a connected part. By Vassilevich §4.1 the
**leading** coefficient `a₀ = (4π)^{−1}` does not depend on the connection, so at the level of
a₀ (which is the measure, Clause A) the separation is a theorem. The charge-dependent terms start
at order `(nBt)²`.

**Open, named: H-fact-2 (charge-independent plane kernel beyond a₀).** *The charge-dependent
subleading terms of the plane heat kernel (order `t²` and higher, from the bundle curvature)
do not enter c₂, or are counted in the graph value.* For the measure as defined by the leading
coefficient a₀ this holds (Vassilevich); it is a statement about which terms the slot keeps,
and the corpus does not define that.

## Net

- (1) is **open**: it is equivalent to H-fact-1, per-loop channel symmetry. The `(2π)^{−d}` and
  the period share 2π per loop are derived; the channel share is not, and the corpus ρ applied
  diagonally provably does not give it (`diagonal_not_enough`).
- (2) is **derived for the leading-coefficient measure** (`reeb_plane_separate`, Vassilevich
  a₀), with the exact iff (`separation_iff_charge_independent`). It is open only as H-fact-2,
  for the subleading charge-dependent terms.
- `FormCPinned` stays open. H-rate and H-mellin are untouched. Nothing is wired.
