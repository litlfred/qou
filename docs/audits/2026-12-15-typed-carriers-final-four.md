# Typed conjecture carriers: the last four carrier beans (2026-12-15)

The owner tapped *"Yes, finish all four"* on the card "Extend your typed-Prop carrier ruling to the
last 4 carrier beans?" at 2026-12-15 11:57:14Z. That card extends the 2026-12-14 ruling, *"Typed
Prop + non-vacuity witness"*, to `qou-hprp`, `qou-ffwk`, `qou-7yj0` and `qou-vkv7`, at the sites
the drain manager measured on main `129211883`. Each site below is now one of three things:

- a typed `def … : Prop` over corpus objects, with a witness;
- already fixed on main;
- blocked on an object the corpus does not have, which is named.

There is no narrative change and no change to any block's kind.

| bean | site | outcome |
|---|---|---|
| `qou-hprp` | `HeckeTemperleyLieb/Mathlib/HeckeAlgebra.lean:1177` (`markov_axiom_holds`) | **already fixed (2026-09-07).** The match is inside a comment recording the removal of that field; no `Prop` field is live. The axiom is `MarkovTraceRecursionWithMul.axiom_witness` |
| `qou-hprp` | `QOU/FluidDynamics/quantum_peter_weyl.lean:22` (`peter_weyl_holds : Prop`, free `dim_V`) | **typed.** `QOU.AlgebraicSubstrate.OqSU2.QuantumPeterWeylStatement` in the new file `CompactQuantumMetrics/OqSU2PeterWeylFiltration.lean`, over the corpus `O_q(SU(2))` and its proved PBW basis. The carrier file gets a pointer comment only |
| `qou-hprp` | `QOU/LiftingDescent/antiparticle_crossing_reversal.lean:50` (`crossing_reversal_holds : Prop`) | **already typed and proved on main.** `antiparticle_crossing_reversal_items_1_3` states items 1–3 over braid words, Hecke families, Markov traces and `crossingEnergy`, and proves them. Item 4 (the mirror's volume) is cited. The context class now has zero consumers; pointing the `lean.ref` at the proved theorem is an owner call |
| `qou-ffwk` | `QOU/Observations/VacuumEpsilon.lean` (`residual = 0`) | **blocked: missing object.** The claim is `Geom(○) = 0` for the Hoefsmit geometric energy `Geom : Link → ℝ`. The corpus has no `Geom` on links: `HeckeTemperleyLieb/Hoefsmit*` has the seminormal matrices only, and the ε-vacuum sibling `VacuumEpsilon'` (`QOU/Observations/Conjectures.lean`) is typed over an `opaque` `QOU_VacuumEnergy`. Any `geom` with `geom unknot = 0` would be one more caller-supplied function, so nothing is written |
| `qou-7yj0` | `QOU/Confinement/neutron_qvalue_symbolic.lean:59` (`BorromeanQuark`: free nets) | **typed and proved.** See below |
| `qou-7yj0` | `QOU/Core/ShellTransitionKnot.lean:70` (`BorromeanQuark`: `crossingNumber = 3`) | **typed and refuted.** See below |
| `qou-vkv7` | `KLRAlgebraBasic`, `KashiwaraCrystalBasic`, `MarkovTraceOnHecke`, `SpectralSequenceBasic` (`: True`) | **already fixed (2026-11-15 to 11-21).** Nothing in these four files, nor in `QDilogarithm`, `QPochhammer` or `DerivedCharacterCatalogue`, still has a `: True` field. The one textual match, `MarkovTraceOnHecke.lean:49`, is the removed class quoted inside a removal comment |

## `qou-hprp`: quantum Peter–Weyl over `O_q(SU(2))`

The new file `CompactQuantumMetrics/OqSU2PeterWeylFiltration.lean` adds:

- `wordFiltration q n`, the span of products of at most `n` generators `α, β, γ, δ`;
- `pbwFiltration q n`, the span of the ordered monomials of degree `|a| + b + c ≤ n`.

`QuantumPeterWeylStatement R q := ∀ n, wordFiltration q n = pbwFiltration q n` is the dimension
half of the quantum Peter–Weyl theorem. It stays a conjecture. Its witnesses:

- `wordFiltration_zero`: it holds at `n = 0`.
- `wordFiltration_one_ne_pbwFiltration_zero`: the filtration grows over any nontrivial ring
  (`α` is not a scalar, by PBW independence), so a constant filtration cannot satisfy it.
- `pbwLevel_card_small`: the degree-`n` monomials number `(n + 1)²` for `n ≤ 3`, which is
  `(dim V_{n/2})²`.

The direct-sum decomposition into matrix-coefficient coalgebras needs the comodules `V_j` of
`O_q(SU(2))`, which the corpus does not define; it is left out.

## `qou-7yj0`: the two `BorromeanQuark` classes

**Neutron Q-value (`QOU.ParticleInteractions`).** The class takes `net_p` and `net_n` as free reals,
with conjectural inputs (i) and (ii) as axioms. The new `BorromeanNetStatement h t` states those
inputs over `H₃(q)` (`QOU.Machinery.H3.mulNF`, `trM` at `z = 1`): the traces of the proton and
neutron single-wrap elements are `1 − h/2` and `1 − 3h/2 + h²/2`, with `1/2 = t`. Results:

- `borromeanNetStatement_holds` proves it for every `h` once `2t = 1`.
- `not_borromeanNetStatement_one_zero` shows it fails without that.
- `borromeanNet_delta` recovers `neutron_delta_net`.

So inputs (i) and (ii) are derived. The class's remaining conjectural content is the energy-scale
ansatz `qvalue_ansatz`, which identifies the measured decay energy with a model quantity. It stays
an input, and its `m_e` stays a caller parameter that no proof fills in.

**Shell transitions (`QOU.Conjectures`).** The class has one free `ℕ` field with the axiom
`crossingNumber = 3`. Stated over the corpus Borromean link
`HeckeTemperleyLieb.BorromeanBrunnianMarkovClosure.borromeanClosedBraid`, the closure of
`(σ₀σ₁⁻¹)³`:

- `BorromeanThreeCrossingStatement` is **refuted**: the diagram has six crossings
  (`borromeanClosedBraid_crossings`). The crossing number of the Borromean rings is also six, by
  the knot tables.
- What equals three is the strand count (`borromeanClosedBraid_strands`), which is the component
  count, since the braid is pure (`borromean_isPureBraid`).

Whether the shell threshold counts components or crossings is an owner decision; nothing is changed
in the conjecture.

## Owner decisions this leaves

1. `conj:shell-transition-knot`: the "three crossings" reading is false for the corpus Borromean
   link. Should it read "three components", or something else?
2. `prop:antiparticle-crossing-reversal`: should its `lean.ref` point at the proved
   `antiparticle_crossing_reversal_items_1_3` and retire the context class to fsh-guts?
3. `conj:vacuum-epsilon`: it needs `Geom : Link → ℝ` defined from the Hoefsmit pipeline before it
   can be stated.

## Checks

- `scripts/verify-lean-direct.sh` exits 0 on the four changed Lean files and on the downstream
  `QOU/MassTheory/DeuteronBindingDressing.lean`.
- `#print axioms` on every new theorem shows only `propext`, `Classical.choice` and `Quot.sound`;
  the Borromean ones use none.
- `scripts/strangler-ratchet-diff.py --base origin/main` is clean on all 14 ratchets.
- `scripts/kg-update-check.sh`: see the PR.
