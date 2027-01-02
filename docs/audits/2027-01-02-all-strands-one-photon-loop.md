# One photon emitted and reabsorbed, particle by particle, on the strands V, W and L

**Date:** 2027-01-02. **Work item:** qou-vwl3. **Kind:** research note. No page, definition, label or number changes.

## Rules and test, fixed before any value of a coupling is computed

Charges: `T` (weak, on a component of `V`), `Y` (of the line), `Q = T + Y`. All rules read a photon that is emitted once and
absorbed once, divided by the closed particle.

- **Rule A, inside the universe.** The state emits into the aether by its own coaction and the crossing reabsorbs it. The
  ratio is the full curl of the object.
- **Rule B, additive vertex.** A vertex is a number for each state, additive under `⊗`. The ratio is the square of the vertex
  times one pairing of the photon with itself.
- **Rule C, exchange with the Higgs direction removed.** With `a` for the exchange of `T` and `b` for that of `Y`, the
  exchange form is `a T T' + b Y Y'`, minus its part along the charge of the vacuum `h = (-1/2, 1/2)`.

**Test.** The ratio is `Q²` times one common factor: neutrino 0, electron 1 (left and right), up 4/9, down 1/9, `W` 1, proton 1,
neutron 0. A rule that fails is dropped whatever its value. A rule that passes is evaluated at most once, and only if the
axioms fix its common factor. No measured value enters the choice.

The rules and the test above were committed (c6d8d967fe) before the results below were written. The algebra of the three
rules had been sketched by hand first; no value of a coupling had been computed.

## Answer in short

1. **The line's crossing `u` with itself is free.** For every `q` of the form `s⁶` and every unit `u` of a field that is not a
   root of unity there is a Standard Model with this `q` and this `u`. Roots of unity are excluded, so "every unit" is too
   strong by exactly that. No function of `q` gives `u`.
2. **No rule inside the universe passes the test for left-handed particles.** The left neutrino and the left electron are one
   object, so a rule that uses only morphisms gives them one number. For right-handed particles the curl of the line does pass.
3. **Two rules pass** (B and C). Both need more than the axioms: a choice of the neutral direction. In both the common
   factor is free, for C because `u` is. So nothing was evaluated, and by these rules the axioms do not determine the
   fine-structure constant.

## Step 1: the line

| Statement | Status |
|---|---|
| For units `s`, `u` of a field, no root of unity: W0, W1, the strand axioms for `V` and `W`, and S0 to S2 in the form `Axioms`, with `q = s⁶` and `β_{L,L} = u` | Lean, `exists_standardModel_line` |
| An elementary line has `u^m ≠ 1` for `m > 0`, so the condition is necessary | Lean, `line_infinite_order` |
| For every proposed function `f`, some model over the same field has `u ≠ f(q)` | Lean, `no_function_of_q` |
| The right-handed electron, `Λ²V ⊗ L^(6k)`, crosses itself by `u^(36 k²)` | Lean, in `exists_standardModel_line` |
| Any model can be rescaled: `u` becomes `u v`, nothing of charge 0 changes | on main, `MathlibExt.LineCrossing` |

- **May `L` share `q`?** Yes. `u = s`, `u = s⁶` or any other power is allowed. It is a choice, not a consequence.
- **What "independent" asks:** every process from `L`-strands to `V`- or `W`-strands passes through the vacuum. It then follows
  that `L` goes around `V` and `W` trivially (main). It says nothing about `L` with itself.
- **What "line" asks:** the pair of `L` with its dual is the vacuum. This holds for every `u`.
- **What this excludes:** any coupling read from the line alone. A formula in `q` alone, such as `q [9][10]`, can speak of
  `V` and `W`, but the electric charge contains `Y`, hence `u`. Such a formula needs one more premise that ties `u` to `q`.
  The corpus knows this as the one free ratio of `rem:weak-mixing-angle-what-is-missing`.
- **Not covered:** `q` that is not a sixth power in the field, and a general ring. `Axioms` does not contain the last clause of S0
  (every object with a dual is built from the strands); for `u = s` it is proved (`exists_standardModel_exterior`), and for
  general `u` the same proof should work but was not run.

## Step 2: each particle

**The Koszul direction does not see the charge.** Attaching `L^m` multiplies the crossing and its two eigenvalues by the same
unit `u^(m²)`, so the kernels, and with them the symmetric and exterior powers and the row, are unchanged (by hand; the
exterior powers are in Lean on main, `chargedExterior`). On a row of `n` copies of a
single state a one-photon vertex is the number `n Q`. On a doublet it differs from state to state, but the Koszul maps keep the charge, so it
commutes with them. In both cases the second direction adds no condition and fixes no factor.

With `(x, y) = (-2k, 3k)`, and `θ_V`, `θ_W` the curls of `V` and `W`, which contain `q` and not `u`:

| Particle | Object | States of its exterior row | Rule A: curl | `36 Q²` | B and C |
|---|---|---|---|---|---|
| neutrino, left | `V ⊗ L^(-3k)`, upper | 1, 2, 1 | `θ_V u^(9k²)` | 0 | 0 |
| electron, left | `V ⊗ L^(-3k)`, lower | the same object | `θ_V u^(9k²)` | 36 | 1 |
| electron, right | `L^(-6k)` | 1, 1 | `u^(36k²)` | 36 | 1 |
| up, left | `W ⊗ V ⊗ L^k`, upper | 1, 6, 15, 20, 15, 6, 1 | `θ_W θ_V u^(k²)` | 16 | 4/9 |
| down, left | `W ⊗ V ⊗ L^k`, lower | the same object | `θ_W θ_V u^(k²)` | 4 | 1/9 |
| up, right | `W ⊗ L^(4k)` | 1, 3, 3, 1 | `θ_W u^(16k²)` | 16 | 4/9 |
| down, right | `W ⊗ L^(-2k)` | 1, 3, 3, 1 | `θ_W u^(4k²)` | 4 | 1/9 |
| `W` boson | the carrier of `V`, charged member | no two-eigenvalue row | a number in `q` alone, the same for `W³` | 36 | 1 |
| proton | `V ⊗ L^(3k)`, upper | 1, 2, 1 | `θ_V u^(9k²)` | 36 | 1 |
| neutron | `V ⊗ L^(3k)`, lower | the same object | `θ_V u^(9k²)` | 0 | 0 |

The row 1, 6, 15, … uses that `V` and `W` have one `q` (S0) and, for its length, units `1 - q^m` (skew Howe duality on main).

**Rule A fails.** It gives both members of a doublet one value: neutrino and electron, up and down, proton and neutron. This is not
a fault of the curl. The left doublet has only the scalars as endomorphisms, so every closed diagram drawn from morphisms of the
universe gives one number for both members. An additive vertex of that kind which vanishes on the neutrino vanishes on both
electrons (Lean, `blind_vertex`). On the right-handed particles the factor of the line is `u^(36 k² Q²)`. To first order,
`u = 1 + ε` with `ε² = 0`, it is `1 + 36 k² Q² ε` (Lean, `first_order`), so there the test is met, with the free factor `ε`.

**Rule B passes.** A vertex that is additive over composites and zero on the neutrino is a multiple of `Q` (Lean,
`vertex_of_neutral_neutrino`), and the whole table follows, composites included (Lean, `table`). So the test holds three things:
additivity, a neutral neutrino, and sight of the component of the doublet. The last is not in the universe. The common factor is
the square of the vertex on one unit of charge times the pairing of the photon with itself. Neither is fixed.

**Rule C passes.** With the vacuum's own exchange `a + b` cleared, what is left is `a b (T + Y)²` (Lean, `screened_exchange`). The common
factor `e` obeys `(a + b) e = a b`, the usual `1/e² = 1/g² + 1/g'²`. Here `a` belongs to `V`, and under the exchange reading to
`q`, while `b` belongs to `u`. For a given `a`, every `e` with `a - e` a unit occurs for exactly one `b` (Lean, `factor_free`).
That a crossing is an exchange to first order, and that the vacuum has the charge of a Higgs doublet, are premises.

**No exact version.** One might ask for a universe after the breaking, with one line of charge `Q`. The crossings of `T` and `Y` pass to that
quotient only if the charge of the vacuum goes around everything trivially, and this forces `p = 1`, where `p` is the crossing factor of
`T`, and `c³ = 1` for that of `Y` (Lean, `no_charge_quotient`). Both are excluded by S0. So rule C is first order only.

## Which object is the photon

`γ(φ)` in `H₃` is the wrong object for the line. A Hecke generator acts on copies of a line by `q` or `-q⁻¹` and nothing else (Lean,
`hecke_on_line`), whatever the charge, so `γ(φ)` gives the neutrino and the right-handed electron numbers that do not carry `Q`.
Acting by the crossing itself, not rescaled, it would need `q² = 1` already on the empty strand (Lean, `hecke_on_vacuum`).
In the universe the coaction into the aether is a vertex for every object, and for a line it does carry the charge; but it belongs to `Y` and
to the whole triplet, not to `Q`. No definition is proposed.

## The sum over all particles

- `3 (1 + 4/3 + 1/3) = 8` is right. The corpus has it per generation and per left-handed state: `Σ Q² = 16/3` over the sixteen states
  (`sm-term-lists`, item 7), and `3 · (16/3) / 2 = 8`. It follows from S1 and S2, with three generations put in.
- `2/(3π)` is the one-loop coefficient of one Dirac particle of unit charge in `d(1/α)/d ln μ`, up to sign. All the matter together then gives
  `8 · 2/(3π) = 16/(3π)`, not `2/(3π)`.
- In the corpus `2/(3π) = 8/(12π)` has `8 = b₁`, the number of harmonic forms on Bring's surface, and `12π` its area. That the matter
  sum is also 8 is a coincidence of two numbers so far: no page or Lean file found links them, and no page derives `2/(3π)` from matter.

## Limits

- The rules were chosen here. Another rule could pass, but by `blind_vertex` it must see the component of a doublet.
- "No process inside the universe separates the doublet" rests on the strand being elementary; the extension to `W ⊗ V ⊗ L^m` is by hand.
- Curls are stated for the explicit model; the time of a line is there `u^(m²)`, a choice of the datum.
- The corpus search covered main, the open pull requests by title, and the audits; it is not a proof of absence.

## Literature

Search of 2027-01-02; only the search summaries were read, not the papers, so locators are to be confirmed before anything is cited on a page.

- **Mixing (rule C).** `e = g sin θ_W = g' cos θ_W` is in the electroweak lectures (for example arXiv:1712.07232, arXiv:1608.02382; the
  original is S. Weinberg, Phys. Rev. Lett. 19 (1967) 1264). `1/e² = 1/g² + 1/g'²` follows by squaring. Two couplings are free there as well.
- **One loop.** `d(1/α)/d ln μ = -(2/3π) Σ Q²` over Dirac particles, colours counted (arXiv:hep-ph/0508242, arXiv:hep-ph/9906364).
- **Crossing of lines.** Braidings of a category of lines are given by quadratic forms on the group of charges (Joyal and Street; see
  arXiv:0906.0620 and arXiv:1701.00510). On whole charges such a form is `u^(m²)` up to a character of order two, with `u` any unit, which is the
  classical reason for step 1. The step from lines to the whole model is `MathlibExt.LineCrossing` and the Lean above.
