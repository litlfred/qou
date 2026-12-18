# Typed conjecture carriers: the residual beans (2026-12-15)

Owner card 2026-12-14 23:54Z, option *"Typed Prop + non-vacuity witness"*. This note closes the
residual part of that card's scope: the leftovers of `qou-hprp` and the beans `qou-k7ra`,
`qou-k7rb`, `qou-27ys`, `qou-ewc4`, `qou-n2un`, `qou-fpjy`. The seven waves are in
`2026-12-15-typed-carriers-wave-c1.md` … `-c7.md`.

The note reads each bean against main at `origin/main` on 2026-12-15 and records three
things. **No Lean changes in this PR.** Each item is one of:

- done on main already, though the bean still lists it;
- newly statable, because an object the bean says is missing now exists;
- still blocked, together with what blocks it.

## `qou-hprp`: what the overclaim audit still finds

`scripts/lean-overclaim-audit.py` reports 1 contentless carrier and 9 empty carriers. Read one
by one, they are not all carriers.

| finding | file | what it is | action |
|---|---|---|---|
| `HigherStrandCharacterBifurcation` (contentless: one field `exists_witness : Prop`) | `lean/QOU/BraidsAndKnots/MetallicPiecewise.lean:70` | a genuine contentless carrier for (M1) | blocked: (M1) needs the irreducible `q`-characters `χ^λ(β)` of `H_n(q)` for some `n ≥ 4` as real functions of `q`. `H₄` has an instance (`InstanceOnH4A`), but its characters are not defined |
| `QuantumDilogarithm`, `DerivedAtom` (empty structures) | `QCalculus/BraidKnot/QuantumDilogarithm.lean:419`, `QOU/Confinement/DerivedAtom.lean:175` | disambiguation markers for `lean.ref` resolution, so not carriers | none; the audit should skip `@marker` structures |
| `Unknot`, `FigureEight`, `Knot5_2` (empty structures) | `QOU/Confinement/MostowRigidity.lean:67–73` | type markers that index `MostowRigidity` instances, not carriers | none |
| `GenuineBirthday` (no fields of its own) | `QOU/Observations/GenuineDyadicBirthday.lean:208` | `extends NaturalBirthdayFaithful R, DyadicBirthdayLowerBound R`, both content-bearing | none; this is an **audit false positive**, because the class has inherited fields |
| `Saturated` (empty `Prop` on a Young diagram) | `BraidKnotOctonion/ShellNeutrality.lean:260` | an empty hypothesis tag, by its own docstring "awaits the `H_n(q)` Hecke-algebra import" | blocked: the Young-lattice saturation condition is not written down. `QOU/Nuclear/SelectorPrune.lean` has a different `Saturated` on `ℕ` (`n ∈ magicSet`); the two are not linked |
| `LinkComplement` (empty class) | `observations/color-superconductivity-borromean.lean:10` | an abstract tag for a link-complement type | blocked: a link-complement type (the same object as `qou-k7rb` item 1) |
| `GBCategory` (empty class) | `observations/n-v-tower-depth-ninety.lean:12` | an abstract tag for the brane-tower category | blocked: the Gröbner–Shirshov category as a concrete object |

So the live count is **one contentless carrier and three empty tags**. The other six findings
are markers or a false positive. The tooling fix would be for `lean-overclaim-audit.py` to skip
classes that `extends` a parent and structures documented as `@marker`. That is a separate
tooling change and is not made here.

## Items done on main that the beans still list

| bean, item | status on main |
|---|---|
| `qou-k7ra` 6, `DoubleMagicConjecture`: "define LR coefficients" | done. `MathlibExt/LittlewoodRichardson.lean` counts LR tableaux, and the conjecture is refuted (`not_doubleMagicConjecture`). Wave C5 adds the delta-i statement on the same objects, also refuted |
| `qou-k7rb` 7, `DiscreteVortexSpectrumContext`: "replace `qInt` with `qIntBalCl`" | done 2026-12-07 (`lean/QOU/FluidDynamics/discrete_vortex_spectrum.lean`, header section "The `q`-integer is the corpus's") |
| `qou-ewc4`: "replace the `Prop`+witness pairs" | done in #7116, as the bean records. What stays open is below |

## Newly statable

| bean, item | what changed |
|---|---|
| `qou-n2un`, `QPochhammerHabiroEvaluation` ("no Habiro ring in Mathlib") | the corpus now has the Habiro ring, `QHabiro.Habiro ⊆ ∏_N ℤ[q]/((q;q)_N)` (`BraidKnotOctonion/QHabiroCompletion.lean`), with `ofPoly` and the cyclotomic projections. The removed statement can be written against it once its exact claim is fixed. The bean's wording ("evaluation of q-Pochhammer products") does not say which element. **Ask the owner before stating it** |
| the C3 rows that wait on a Markov trace | a concrete Ocneanu trace exists (`heckeMarkovTrace`, `mass-endomorphism/markov-trace-hecke-functional.lean`). What they wait on is the Gröbner–Shirshov filtration (wave C3 note) |

## Still blocked

| bean | open item | what it needs |
|---|---|---|
| `qou-ewc4` | `LieValuedStokes`, `NonAbelianStokes` | the integrals are **still free fields**. So a non-zero model is as cheap as the zero one (`lineIntegral = surfaceIntegral = const c` satisfies the identity for any `c`), and finding one would not show that the class constrains anything. The bean's stated target ("a model with a non-zero integral") is therefore not the right test. The fix is to *define* `lineIntegral` and `surfaceIntegral` as integrals (Mathlib's `intervalIntegral` along `σ`, iterated for the 2-cell), behind `QOU/Transcendental/`, and only then look for a model |
| `qou-27ys` | the equality `m = ‖Hol‖ + Σ Φ_q(z_i)` (split 2026-11-20 into a conjecture plus the proved upper bound; reduced to ray alignment in #8581) | trace norms on `End(A_{n+1})`, i.e. the aether as a concrete algebra (the same gap as `qou-k7rb` item 3) |
| `qou-k7ra` 1–5, 7, 8 | as listed in the bean | unchanged: the LP dual program, `Φ_n` in a concrete `H_n(q)`, the cosimplicial tower, Hochschild cohomology of `U_q(su₂)`, `QCollatz` positivity, the local `HasFiniteLPDuality` copy, the UGB placeholders |
| `qou-k7rb` 1–6 | as listed in the bean | unchanged: the knot-complement type with triangulations, the Kashaev invariant from the R-matrix state sum, trace norms with the vortex, Webster–Hodge Yang–Mills, `σ₀³` in `OcneanuTrace`, and the three smaller items |
| `qou-n2un` (other rows) | KLR algebras, the f-map paths, `IsColourReeb`, crystals, `UniversalHabiroStructure`, Wigner SU(4) fields, `HasBlochGroupQuotient` | unchanged: no KLR algebras, crystals, contact geometry or Bloch group in Mathlib or the corpus |
| `qou-fpjy` | an external-input marker for class-carried cited theorems | a tooling change (a docstring convention plus an audit extension), not a carrier rewrite. It is out of this card's scope and unchanged |
