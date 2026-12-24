# Mixed-shape colour cable cuts on the 𝔰𝔩₃ colour tower (2026-12-18)

Thread "Close colour k≥2 in the mass tower". This continues the mixed-shape cuts:
- octet `(2,1)`: `CableOctetCut`, #13580;
- `(2,2)` and `(3,1)`: `CableH4Cut` #13607 and the certificates #13642.

Those cuts were proved on an abstract `BraidedTower` with an Ocneanu conditional
expectation. This note puts them on the 𝔰𝔩₃ colour tower itself. No measured value enters
any statement.

Lean: `QOU/MassTheory/MTower/ColourSl3CableCuts.lean`. It compiles under `lean` direct with
0 warnings, and its import cone is 31 modules (about 6 min). `#print axioms` for
`sl3_octet_cut`, `sl3_cut22` and `sl3_cut31` gives `propext, Classical.choice, Quot.sound`.

## Literature

- Jimbo 1986: the `U_q(gl_d)` R-matrix representation of `H_n(q)`, and its weighted trace.
- Jones 1987 §5: the Markov trace and the conditional expectation `H_{n+1} → H_n`.
- Wenzl 1988: the level-`d` trace has parameter `q^{2d−1}/[d]_{q²}`.

## In the corpus

- `HeckeTemperleyLieb.Sl3JimboTower` (#14338): the unnormalised Jimbo trace `jTrace`, with
  `jTrace(1) = D^{n+1}`, stabilisation by `D`, and Markov factor `q⁵`, where
  `D = 1 + q² + q⁴`.
- `HeckeColimitFamilyTrace`: a Markov trace family gives a colimit `MarkovTrace` with a
  `BraidedTower` instance.
- `OcneanuExpectationHecke`: the Ocneanu expectation, over any ring and at any `z`.
- `BraidKnotOctonion.Sl3JimboFaithful` already has an 𝔰𝔩₃ family, but over a field with
  division. The family here is ring-first.

## What is proved

1. `sl3Family`: `tr_n = D⁻¹^{n+1} · jTrace_n` is a Markov trace family with `z = q⁵ D⁻¹`.
   `D` being a unit is a named hypothesis (`D · Dinv = 1`).
2. `sl3Trace` and `sl3Expectation`: the colimit colour trace and its expectation.
   `sl3_quad`: `g² = (q − qi) g + 1`.
3. `sl3_octet_cut`, `sl3_cut22`, `sl3_cut31`: the three mixed-shape cuts on that trace. The
   only hypotheses are `q · qi = 1` and `D · Dinv = 1`.

## Reading

On the colour tower, a word glued through a mixed-shape cable of three or four strands has a
trace that is a finite sum, one term per row of the block, of products of the traces of its two
sides. The `κ` power must be a non-zero-divisor before the scalar factor can be cancelled:
`κ = [2][3]` for `(2,1)`, `[2]³[3]` for `(2,2)`, and `[2][3][4]` for `(3,1)`.

## Not done

- Shapes on five or more strands are not covered.
- Nothing is wired into compute, and no register row changes.
