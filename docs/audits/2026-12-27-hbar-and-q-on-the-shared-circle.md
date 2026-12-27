# Matching ħ and q on the circle Bring and the Podleś sphere share (2026-12-27)

litlfred, 04:24 and 04:26 UTC: *"How would we try to tie it to Q?"*, *"Try all of these"*. Bean `qou-geou`, epic `qou-geoc`.

Labels: **Lean** (`QOU/QuantumGroup/BringSharedCircle.lean`, over commutative rings, operators in `Module.End`, no `sorry`), **computed** (script named, in `computations/probes/bring_shared_circle/`, exploratory, not preregistered), **by hand**, **cited**. No measured value is used, and q is never set to q₀. Nothing in the paper has been changed.

Notation: ħ = 1/N is Bring's parameter, for sections of Kᴺ and the hyperbolic metric of area 12π. λ = log q. The Podleś sphere with parameter c has xA = q²Ax, yx = c + A − A², xy = c + q²A − q⁴A². The standard sphere is c = 0, the equatorial one is c = ∞.

## Literature

- Podleś's discrete spheres as q-fuzzy spheres: Grosse–Madore–Steinacker, [hep-th/0005273](https://arxiv.org/abs/hep-th/0005273) (extract read).
- The Poisson structure of the standard sphere and its zero: [arXiv:1004.3163](https://arxiv.org/abs/1004.3163) (extract read).
- Matrix quantization of a compact Kähler surface with ħ = 1/N: Bordemann–Meinrenken–Schlichenmaier, [hep-th/9309134](https://arxiv.org/abs/hep-th/9309134) (cited, not read here).
- In this repository: `computations/probes/quantum_cayley_tower/RESULT.md` (the arctan chart), `computations/probes/bring_podles_parameter/RESULTS.md`, `docs/audits/2026-12-07-podles-bring-galois-connection.md`.

I found no source that ties ħ to q for this pair.

## Verdict

**The route fails: the shared circle does not force a relation between ħ and q.**

1. The five-fold rotation has no spectrum that involves q, and none that varies with ħ apart from multiplicities.
2. At one fixed point, first-order matching gives ħ = (constant)·log q with a free constant. Asking for the match at both poles, or through the degree-3 map, removes q or ħ.
3. The leftover freedom can be named exactly: it is the **Podleś parameter c**. If the sphere is also asked to have the same number of quantum states as one sheet of Bring's surface, then
   **c = −1/(q^(2/ħ) + q^(−2/ħ))²** to leading order in ħ.
   For fixed c with −1/4 < c < 0 this makes ħ proportional to log q. The paper's spheres are c = 0 and c = ∞, and there it has no solution.

Using item 3, or any other constant below, would be a new postulate.

## 1. Operators commuting with the rotation, and their spectra

**On Bring's surface.** A 5-cycle ρ has four fixed points, P_a = (1, ζᵃ, ζ²ᵃ, ζ³ᵃ, ζ⁴ᵃ). It turns the tangent line at P_a by ζᵃ, so all four rotations occur (computed, `five_fold_spectrum.py`). On H⁰(B, Kᴺ), of dimension 6N − 3 for N ≥ 2, its eigenvalues are the fifth roots of unity:

- 1 occurs (6N − 3 + 4χ)/5 times, and each other root (6N − 3 − χ)/5 times;
- χ = −2, −1, 0, 1, 2 for N ≡ 1, 2, 3, 4, 0 mod 5.

(Computed exactly from the canonical ring for 2 ≤ N ≤ 24; the general formula follows from the series (1 − t)(1 − t²)(1 − t³)/(1 − t⁵).) The commuting operators are the block matrices for these five eigenspaces. There is no q.

**On the Podleś sphere.** The height A commutes with the rotation and has eigenvalues s, sq², sq⁴, …

**Is there a natural map?** Not one built from the rotation. If A depends only on a rotation of order m, the relation xA = q²Ax forces (q²ᵐ − 1)·A·xᵐ = 0 (Lean, `forced_root`). For m = 5 and A, x not degenerate, q is a tenth root of unity. To get a real q, one must first choose integer weights that lift the five classes mod 5, that is, a circle action. Bring's surface has a finite symmetry group, so it has no circle action to supply one.

**Near one fixed point there is a circle.** On the weight-2N space of the disc, the rotation generator has spectrum N + k, k = 0, 1, 2, …: evenly spaced. The Podleś height is geometric. The exponential of ħ·t·(generator) has ratio q² exactly when q² = e^{tħ}, and t is free.

## 2. First-order brackets at the fixed points

To first order the Podleś bracket is (a + b·x₃) times the round bracket of the unit sphere, with

  a = 2λ/√(1 + 4c),  b = 2λ  (computed, `leaf_volume.py`; for c = 0 it agrees with [arXiv 1004.3163](https://arxiv.org/abs/1004.3163), where the bracket vanishes to second order at one pole).

For c = ∞, in the usual rescaling, a = 0. Bring's bracket is ħ times the hyperbolic one, and vanishes nowhere.

**One point.** An equivariant map near a fixed point with area factor J gives ħJ = a + b. For the standard sphere at its good pole this is **ħ = 4 log q / J**. The rotation puts no condition on J: any positive number occurs.

**Can Bring fix J?** With the degree-3 map p: B → ℙ¹, the area factor at an unramified fixed point is a definite number, a quotient of Gamma values:

  J = 1.826558118408576608…  (computed, `local_constant.py`, from the triangle groups (2,5,5) and (2,3,5)).

I found no polynomial of degree ≤ 8 with small coefficients that it satisfies. That is not a proof that it is transcendental. But the same map rules itself out:

- Above each pole p has one ramified and one unramified fixed point (weights 3a and a). At the ramified one the image bracket must vanish (Lean, `ramified_kills`), so a + b = 0, and then the unramified one gives ħJ = 0, so **ħ = 0** (Lean, `match_through_ramified`).
- This holds for the round bracket too. It uses only the two poles, so it is a second, shorter route to §1 of `2026-12-27-podles-family-bring-cayley-closed-traces.md` (on branch `claude/project-thread-tghqa0`, not merged when this was written).

**The half-turn.** It exchanges the two poles and keeps Bring's bracket. A match at both poles with the same J gives a + b = a − b, so **b = 0** when 2 is not a zero divisor (Lean, `match_both_poles`). The preferred axis disappears, and with it q. In the same way, a first-order law ħ = k·log q unchanged under q ↔ 1/q has k·log q = 0 (Lean, `even_and_linear`).

*A correction.* The half-turn sends a + b·x₃ to a − b·x₃, while q ↔ 1/q changes both signs. They agree only when a = 0, so on spheres (as opposed to the quantum plane) the half-turn is the swap q ↔ 1/q only for the equatorial one.

## 3. Is the constant already fixed in the paper?

| Normalisation | What it gives | Verdict |
|---|---|---|
| Area 12π | p has degree 3 and 3·4π = 12π, so J averages to 1. Matching total areas gives ħ = a = 2 log q/√(1 + 4c): 2 log q for c = 0, and 0 for c = ∞ | New postulate. It compares with the averaged bracket, which has no axis, and the answer depends on c |
| δ = q + 1/q | Unchanged by q ↔ 1/q, so it can only fix ħ² ∝ δ − 2 = (log q)² + … | New postulate, sign and constant still free |
| Fold z + 1/z | The same function on the circle | Same |
| Number of quantum states | See below | New postulate, but it says exactly what is free |

**Counting states.** When −1/4 < c < 0 the Podleś bracket vanishes nowhere, and the sphere has area (2π/2λ)·log((1 + 2R)/(1 − 2R)) with R² = c + 1/4. It equals 2πn exactly when **c = −1/(qⁿ + q⁻ⁿ)²** (computed). This is also the exact quantum condition: for every n and every unit q such that 1 + q²ⁿ is a unit, there are operators on Rⁿ satisfying the four Podleś relations with this c, and a rotation by any ζ acting as it should (Lean, `podles_xA`, `podles_Ay`, `podles_yx`, `podles_xy`, `rot_*`, `param_eq`). These are Podleś's discrete spheres, also called q-fuzzy spheres ([hep-th/0005273](https://arxiv.org/abs/hep-th/0005273)).

Bring's area in units of 2πħ is 6N, three sheets of 2N = 2/ħ. Putting n = 2/ħ gives the formula in the verdict. For c = 0 it would need 1 = 0 (Lean, `standard_excluded`): no model of this family with finitely many states sits on the standard sphere.

## 4. Why no relation is forced

The models above are the reason. **For each n and each q, the same shared data exist**: a rotation, a height commuting with it, and raising and lowering operators of the right weight. The number of states n, which plays the part of 1/ħ, and q are two independent parameters. So no argument using only the circle or the five-fold axis can produce a function ħ = f(q).

What this does not cover: a relation coming from other structure, such as the loops on Bring's surface or the Reeb charge.

## Not proved in Lean

- The dimension and multiplicity formula, the first-order bracket (a, b), the state count by area, and J: exact or high-precision computation.
- Bring's bracket as the limit of the operators on H⁰(B, Kᴺ): cited, [Bordemann–Meinrenken–Schlichenmaier](https://arxiv.org/abs/hep-th/9309134).
- That a flat match has a Poisson limit: by hand, standard.
- The two sphere papers were read through extracts, not in full.
