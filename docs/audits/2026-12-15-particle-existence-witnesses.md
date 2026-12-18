# The four particle-existence blocks with degenerate witnesses (`qou-m0bv`, 2026-12-15)

The bean, opened 2026-08-08, names four blocks whose Lean proved a degenerate witness under a
headline existence name. The analysis is in `2026-08-08-narrative-lean-equivalence-nonempty-kernels.md`.
This note reads each block on main `088284e8f` and records what is left. The bean was routed to the
owner's vacuous-Lean decision by the milestone-drain manager.

| block | `lean.ref` now | status |
|---|---|---|
| `knots-particles-confinement/hadron-exists` | `QOU.HadronExists.hadron_exists_stable` | **fixed on main (2026-12-08).** The witness is two left trefoils linked by `σ₁⁻²`, with crossing energy proved negative over any ordered commutative ring. The old `Hadron.exists` (two unknots) is kept and no longer referenced |
| `predicted-spectra/categorical-proton-exists` | `QOU.CategoricalProton.exists_in_hecke` | **fixed on main (2026-12-07/11).** The proposition now claims what the Lean proves: the Borromean word `(σ₀σ₁⁻¹)³` has one normal-form coordinate vector in `H₃(q)`. The old zero-mass `CategoricalProton.exists` is kept and no longer referenced |
| `predicted-spectra/categorical-neutron-exists` | `QOU.CategoricalNeutron.exists_in_hecke` | **fixed on main**, as for the proton |
| `lifting-and-descent/quantum-characteristic-classes-exists` | `QOU.QuantumCharClasses.defect_is_band_cocycle` | **completed in this PR.** See below |

## What this PR adds: the obstruction property

Main already proved that the Čech defect `c_{abc} = ξ_{ab} ξ_{bc} ξ_{ac}⁻¹` of local lifts along a
central extension is band-valued and a 2-cocycle, and that it changes by a coboundary when the lifts
change. The proposition also says the class *obstructs the lift*, which was not stated. New in
`lean/QOU/LiftingDescent/QuantumCharClassCocycle.lean`:

- `defect_coboundary_iff_lift`: the defect of lifts `ξ` of `g` is the coboundary of a band-valued
  cochain exactly when some lifts `ξ'` of `g` have trivial defect.

The referenced theorem `defect_is_band_cocycle` gains this as a third conjunct. Its axioms are
`propext` and `Quot.sound`. The block's `.ts` gains a dated status note saying the two older
caveats describe the old target `QuantumCharClasses.exists`, which is kept. The prose is unchanged.

## What stays open

- **Proton and neutron LP stability.** Both statements already say stability is *expected but not
  established*, so the prose and the Lean agree. To state it as a typed conjecture, three things must
  be chosen:
  - the Gram matrix (the corpus has `HeckeH3GramNondegeneracy.gramMatrix z h`);
  - which Markov parameter `z` to use;
  - what "every step of the LP reduction" means, since the reduction is not a defined object.

  Those are modelling choices, so nothing is written.
- **Proton versus neutron.** Both `exists_in_hecke` theorems are the same statement. The prose says
  so: the strand weights label the strands and do not change the word.
- **Gerbes to Čech.** The passage from the gerbe `𝔊_n` to Čech data on a cover is cited, not
  formalised.

No theorem is deleted. The four degenerate `….exists` theorems stay, as the bean asks, and are no
longer the target of any block.

## Checks

- `verify-lean-direct` exits 0 on `QuantumCharClassCocycle.lean` and on its three sibling
  importers: `quantum-characteristic-classes-exists`, `-unique` and `descent-condition`.
- The strangler and KG checks are in the PR.
