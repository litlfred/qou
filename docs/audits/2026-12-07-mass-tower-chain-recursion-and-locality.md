# Mass tower on chain words: recursion, bounded whole-word binding, and locality

Issue #12594 (part B of the owner's card choice "C. Both, A first", 2026-12-07). Builds on
#12590 / PR #12591 (`TwoTermTowerCounts.lean`). Lean:
[`QOU/MassTheory/MTower/ChainChartRecursion.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/MTower/ChainChartRecursion.lean).
No measured value enters any statement or proof.

## Three ways to grow a chain, three growth laws

| reading | growth of B in A | Lean |
|---|---|---|
| two-term tower, all pairs | κA² + …, κ > 0 for bonds in (0,1) | `binding_closed_form` (#12591), `kappa_pos`, `two_term_binding_not_affine` |
| colour–fidelity tower, whole word, multiplicative chart | bounded: \|B\| ≤ Σ w_k (f(1) − f(0)) | `tower_bounds`, `binding_bounded`, `binding_per_piece_le` |
| tower with adjacent pairs only (locality) | affine in the number of blocks | `adjSum_snoc_append`, `adjTower_affine` |

Saturation (B ∝ A) needs the third. Production's per-bond colour–fidelity binding
B = Σᵢ [M(Yᵢ) − M(bond·Yᵢ)] and the FCC contact budget (edge term conditional on
`BondShareIsContactCount`, see `docs/audits/2026-12-06-binding-term-origins.md`) both assume it.
Neither derives it.

## Results

1. **One-step recursion** (`tower_step`, `tower_step_deficit`). With the chart of a chain equal to
   the product of piece charts (owner ruling 2026-12-05; that the chain closure is the connected sum
   of the pieces is a named hypothesis, since the pn letter is averaged, not a braid):
   `M(l ++ [p]) = M(l) + M(p) + Σ_k w_k D(X_k(l), p_k)`, `D(x, y) = f(xy) − f(x) − f(y) + f(1)`.
2. **Bounded whole-word binding.** For w ≥ 0, f monotone on [0, 1] and charts in [0, 1]
   (`chainChart_mem_Icc`: products stay in [0, 1]), every tower lies in [−Σ w (f 1 − f 0), 0],
   so |M(free) − M(atom)| is bounded for every A, and the binding per nucleon tends to 0.
3. **No-go for deriving the per-bond sum** (`const_of_deficit_zero`, `exists_deficit_ne_zero`).
   If D ≡ 0 on (0, 1]² and f is bounded there, f is constant on (0, 1]. So for the production slot
   function (bounded and increasing) the whole-word tower is not the sum of piece towers for all
   chart values.
4. **Two-term tower never saturates** (`c20_pos`, `c11_pos`, `c02_pos`, `kappa_pos`,
   `two_term_binding_not_affine`). If g is strictly increasing on (0, ∞), w > 0, nucleon slots are
   positive and bond slots lie in (0, 1), each term of κ is g(t·1) − g(t·bond) > 0. κ = 0 only with
   trivial bonds.
5. **Locality** (`adjSum_snoc_append`, `adjTower_affine`). With the pair sum over adjacent slots,
   joining two chains adds exactly one boundary pair, and a chain grown by a fixed block is affine
   in the number of blocks.

## What is not proved

- The connected-sum reading of the chain closure (named hypothesis).
- That g = −Li₂^q(−|x|) and the slot f are strictly increasing is stated as a hypothesis, not
  instantiated here.
- Locality itself: why a bond should couple only to the slots it touches. That is the missing
  principle.

## Literature

The Cauchy equation F(xy) = F(x) + F(y) has only logarithmic solutions among measurable
functions, and only F = 0 among functions bounded near 0 (Aczél, *Lectures on Functional
Equations*, 1966); result 3 is the elementary bounded case. Saturation of nuclear binding from
short-range forces versus A² growth of all-pairs energies is the classical liquid-drop argument
(Weizsäcker 1935, Bethe–Bacher 1936). The corpus Ursell regrouping
(`TowerUrsellConnected.pairSum_regroup`) and the per-piece chart ruling
(`CentreAveragingRing.primeLocalChart_mul`) are the inputs used here.

## Verification

`lean -DautoImplicit=false -s 65536` on the restored v4.24.0 cache: exit 0, no warnings.
`#print axioms`: `propext`, `Classical.choice`, `Quot.sound` at most.
