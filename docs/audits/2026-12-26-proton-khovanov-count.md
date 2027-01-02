# F_Bor as a graded Euler characteristic, and the muon under the same rule (2026-12-26)

Beans `qou-ku91`, `qou-w9n2`. Owner, 2026-12-26 12:11Z: *"Keep siblings occupied"*. Follows [the slope audit](2026-12-26-proton-slope-from-gluing.md).
[Preregistration](../../computations/probes/proton_khovanov_count/PREREGISTRATION.md), [probe](../../computations/probes/proton_khovanov_count/probe.py), [output](../../computations/probes/proton_khovanov_count/probe.out.txt).
Nothing is wired, no pin moves, and the constant 12 is not touched.

## Result

1. **F_Bor is exactly a graded Euler characteristic,** of a complex built from the Khovanov complex of the Borromean rings.
2. **The muon passes the same rule for the count.** Its complex collapses to a single term, so its factor is 1, for every q.
3. **The slope is still a no-go.** The rule leaves one whole number, which must be 1 for the muon and 2 for the proton. None of the nine definitions tried gives that. A sum over tetrahedra gives 1 and 3.

So the open part of the proton slope shrinks from `2·F_Bor` to the number 2, given the count rule below. That rule was noticed before it was tested, so it is an observation and not yet a derivation.

## The rule

Let ŵ be the closure of w and c its number of components. The Khovanov complex `C(ŵ)` is a complex of graded modules over `B_c = ℤ[x₁,…,x_c]/(x_i²)`, one variable per component. Put

  `K(w) = H*(Fl_c) ⊗ ( C(ŵ) ⊗ᴸ_{B_c} ℤ )`,

where `Fl_c` is the variety of flags in ℂᶜ. The derived tensor product divides the Euler characteristic by that of `B_c`, which is `[2]^c`. The flag variety contributes `[c]!/q^{c(c−1)/2}`, the count of permutations of c objects by length. Hence

  `G(w) = χ(K(w)) = J(ŵ)/[2]^c · [c]!/q^{c(c−1)/2}`.

| | closure | c | G |
|---|---|---|---|
| muon connector, conjugate to V | unknot | 1 | 1: `C` is `B₁` up to homotopy, so K is one copy of ℤ in degree 0 |
| proton `V³` | Borromean rings | 3 | `J/[2]³ · [3]!/q³ = tr_M(V³)·[3]!/q³ = F_Bor` |

The same rule normalised per strand instead of per component gives the proton and fails the muon. That was the failure in the last audit. The difference is that V joins its three strands into one component.

**The homology.** The Borromean rings are alternating, so by Lee's theorem the homology is thin. The reduced Jones polynomial is `−q⁶ + 3q⁴ − 2q² + 4 − 2q⁻² + 3q⁻⁴ − q⁻⁶`. The homological degree is half the power of q up to sign, and the ranks are 1, 3, 2, 4, 2, 3, 1, in total 16. So the signs of J are parities of homological degrees. The other signs of F_Bor come from the resolution that divides by `[2]`.

**Mass and dressing.** An additive mass extends to a bounded complex of modules as an alternating sum. K(V³) is infinite, because dividing by `[2]` needs an infinite resolution, but it is finite in each power of p. Given that the mass also adds up over such complexes, `K(w) ⊗ A` has mass `G(w)·m(R)/ħ²`.
So the pole and F_Bor come out together, and the muon keeps its derived law.

## All twelve rules

| normalisation of J | no factor | factor for 3 strands | factor for c components |
|---|---|---|---|
| `J/[2]` | muon only | neither | muon only |
| `J` | neither | neither | neither |
| `J/[2]³` | neither | proton only | proton only |
| `J/[2]^c` | muon only | proton only | **both** |

## What fails: the number 2

The slope is `v·G·Vol(4₁)/ħ²`. The muon needs v = 1 and the proton v = 2, from one definition.

| definition of v | muon | proton |
|---|---|---|
| torus bundle of the word | 1 | 3 |
| three-strand bundle of the word | 2 | 6 |
| torus bundle, or three-strand bundle, of the letter V | 1 or 2 | 1 or 2 |
| bundle of the connector | 1 | 0 |
| crossings between two different components | 0 | 2 |
| rotations of the word | 2 | 2 |
| dimension of the (2,1) block | 2 | 2 |
| each pair of components counted twice, per component | 0 | 2 |

The readings of the 2 that are on main are the last four rows and the three-strand bundle of the letter. None of them survives the comparison with the muon. A formula in c or in the number of letters that gives 1 and 2 is easy to write down, and would be a fit.

## How much this is worth

- One of twelve rules passes for the count, and I had seen that it would. The factor `H*(Fl_c)` is natural for c identical parts but is not derived from the axioms.
- The rule needs the muon to enter through its connector and the proton through its own word, as in the two laws.
- **Tau.** The tau connector closes to a trefoil, c = 1, and G = 0.912 at q₀. With its volume the tau would weigh 1.34 muons, against 16.8. So the rule does not extend to the tau, as was already known for every volume rule.
- No other word with a known mass law is available to test the rule, in particular none with c = 2.

## Literature

- Khovanov, *A categorification of the Jones polynomial* (2000) and *Patterns in knot cohomology*, [arXiv:math/0201306](https://arxiv.org/abs/math/0201306): the complex and the module structure, from memory.
- Lee, *The support of the Khovanov's invariants for alternating knots*, [arXiv:math/0201105](https://arxiv.org/abs/math/0201105): Theorem 1.1, read.
- Cooper and Krushkal, [arXiv:1005.5117](https://arxiv.org/abs/1005.5117): infinite complexes whose Euler characteristic is a power series, introduction read.

## Status

`qou-ku91` stays open. What is missing is one reason for a factor 2 that is absent for the muon, and a derivation of the count rule.
