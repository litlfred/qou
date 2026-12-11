# Preregistration: deriving `ThreeStrandPortCap` and `LinearSpectralMeasure` (2026-12-07)

Thread "Derive the port cap and spectral measure". Targets: the two classes of
`QOU/Nuclear/ProductionBindingHypotheses.lean` (inventory
`mass-binding-conditionals-2026-12-07` rows A1, A2). Written and committed before any Lean proof
or numeric run below. AME2020 is comparison only; no measured value enters a proof; nothing is
chosen by its miss.

## Literature first

* Fractional b-matchings and vertex budgets: Schrijver, *Combinatorial Optimization* (2003),
  ch. 30–31.
* Marginals of exchangeable (permutation-invariant) random subsets of fixed size: the inclusion
  probability is `m/d` (de Finetti / exchangeability; Aldous, *Exchangeability and related
  topics*, 1985, §1).
* Fréchet–Hoeffding bounds for a joint event: `max(0, a + b − 1) ≤ P(A ∩ B) ≤ min(a, b)`
  (Fréchet 1951; Nelsen, *An Introduction to Copulas*, 2006, §2.5).
* Hilbert series of `k[a,b,c,d]/(ad − bc)` and Peter–Weyl for `O_q(SL₂)`: Stanley,
  *Combinatorics and Commutative Algebra*, ch. I; Klimyk–Schmüdgen (1997), ch. 4; Woronowicz,
  Commun. Math. Phys. 111 (1987) 613 (Haar state, modular automorphism).

## A1. Port cap

Premises (each stated as a hypothesis in Lean, none assumed silently):

* **P1 one strand pair per bond** (corpus: CKM (3,3) density web, 6 ports = 3 strand pairs;
  `prop:ckm-web-port-cap-and-mode-sum`).
* **P2 saturation**: a nucleon of degree `d` places `m = min(3, d)` strand pairs on distinct bonds.
* **P3 symmetry**: the placement weight on bond subsets is invariant under permutations of the
  `d` bonds (any trace / class function on the bond labels is).

Predictions, fixed now:

| Test | Statement | Predicted verdict |
|---|---|---|
| T1 mean share | Under P1+P2 only (no symmetry, any weights), `Σ_i occ_i = m · total`, so the bond-averaged share is `min(3,d)/d = cap3Strand d` | proved |
| T2 per-bond share | Under P1+P2+P3, `d · occ_i = min(3,d) · total` for every bond, so each bond's share is `cap3Strand d` | proved |
| T3 edge rule no-go | A bond is used when both ends hold a pair there. For ANY joint placement, the joint weight is `≤ min(c_u, c_v)` (Fréchet). The production geometric mean `√(c_u c_v)` is strictly above that whenever `c_u ≠ c_v`, so it is not a joint-occupancy weight | proved (no-go for the geometric mean, not for the cap) |
| T4 independent ends | With independent placements at the two ends the joint weight is the product `c_u · c_v` | proved |
| T5 structural count | On the production FCC clusters, the fraction of edges with `c_u ≠ c_v` is > 0 for every A ≥ 13 | predicted true |

Readings scored only after the verdicts (impact, never selection): edge rule
`geometric mean` (production) vs `min` (Fréchet upper, maximal coupling) vs `product`
(independent ends).

## A2. Linear spectral measure

Premises already proved in the corpus: `spectral_current_rerouting_binding` (I² = I₀²·ℳ scales the
Rayleigh binding), `spectralMultiplierM1_strictMono` on `[0, 1)`.

| Test | Statement | Predicted verdict |
|---|---|---|
| T6 reduction | If the pair weight is `m_e·(q·ℳ₁(x))·b₁` for some `0 ≤ x < 1`, the class holds iff `x = q⁻¹`: the whole conjecture is the one scalar premise "one strand step weighs `q⁻¹`" | proved |
| T7 Haar convention | In the corpus `O_q(SU₂)` Haar state, read the weight one generator carries under the modular automorphism. Outcome A: `q⁻¹` per generator (derives T6's premise); B: `q⁻²` (no-go for the linear argument in this convention); C: not uniform per generator (no derivation from Haar alone) | undecided; reported as found |

Owner decides any change to production or to the conjecture blocks (card), per
`ask-owner-before-changing`.
