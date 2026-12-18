# Typed conjecture carriers, wave C5 (2026-12-15)

Owner card 2026-12-14 23:54Z, option *"Typed Prop + non-vacuity witness"* (row in
[`owner-rulings.md`](../coordination/owner-rulings.md)). Bean `qou-cj05`; issue #14529. Earlier
waves: [C1](2026-12-15-typed-carriers-wave-c1.md), [C2](2026-12-15-typed-carriers-wave-c2.md),
[C3](2026-12-15-typed-carriers-wave-c3.md), [C4](2026-12-15-typed-carriers-wave-c4.md).

No `.md`, kind, `lean.ref` or number changes. Where a typed statement is refuted, the kind is
the owner's call.

## Literature

The LR rows use the classical Littlewood–Richardson rule (Littlewood–Richardson 1934; the
corpus's `MathlibExt/LittlewoodRichardson.lean` counts LR tableaux) and the fact that `(2)`
and `(1,1)` are conjugate. Nothing new is claimed.

## Rows

| block | typed statement (file) | on the corpus objects | non-vacuity witness |
|---|---|---|---|
| `conj:double-magic-delta-i-bound` | `IsSelfConjugateLRCompatible Z N`, `DeltaIBoundStatement` (`observations/diagrammatic-double-magic-lr-fusion.lean`, on `Partition`, `SelfConjugate`, `lr` and `magicAt`) | **refuted** at the first shell (`deltaIBoundStatement_refuted`): `He-4` has `iZ = iN = 1`, `|Δi| = 0`, but `Z = N = 2` has no self-conjugate partition. The carrier took `IsLRCompatible` from the caller, so `|iN − iZ| ≤ 1` itself inhabited it. Compatibility here is the weakest reading the block allows (self-conjugate shell partitions with some non-zero LR coefficient, no uniqueness) | fails at `Z = 2`; holds at `Z = N = 0` (`c^∅_{∅∅} = 1`) |
| `conj:diagrammatic-double-magic-lr-fusion` | `DoubleMagicConjecture Z N`: already on the corpus objects | **refuted on main** for every double-magic pair (`not_doubleMagicConjecture`, via `not_lr_rigid`: `λ + μ` and `λ ∪ μ` both occur) | already two-sided on main |
| `conj:reeb-linking-cwf-normalization` | `ReebLinkingCWF K`: already a ring-level predicate | already two-sided on main: holds over `ℝ` (`reebLinkingCWF_real`), fails over `ℚ` (`not_nonempty_reebLinkingCWF_rat`) | (on main) |

The typed delta-i statement sits in the LR block's sibling rather than beside its own carrier
in `lean/QOU/Confinement/DoubleMagicDeltaI.lean`, because the partitions, `lr` and
`SelfConjugate` are defined there and a library module cannot import a sibling.

## Physical identifications

These compare a derived quantity with a measured or calibrated one, which cannot enter a
formal statement. What can be typed is the derived side, once it is defined.

| block | carrier | measured side | derived side, still to be defined |
|---|---|---|---|
| `conj:q-integer-mass-formula` | `QIntegerMassFormula` (caller `f_magic`, tolerance ≤ 1%) | `B_AME` | the seven-term formula's magic-shell profile `f_magic` |
| `conj:wigner-su4-from-spin-isospin` | `WignerSU4FromSpinIsospin E_0 logInvW E_gate B_AME c` | `B_AME`, and `E₀` (calibrated) | `ln(1/W_λ)` for the SU(4) conjugate partition `λ ⊢ 3A` |
| `conj:isospin-from-canonical-bowtie` | caller `ratio` against a closed form in `q` | `Δm / M_N` | nothing: the right-hand side is a closed form. The conjecture is its agreement with the measured ratio |
| `conj:z-eq-n-rho-correction` | `ZeqNRhoCorrection A K` (caller `m_e`, `bindingEnergy`) | `m_e` (CAL-1) and the binding energies | the binding energy as a function of `q` |
| `conj:canonical-knot-id-sdp` | `CanonicalKnotIdSDP n` (knot names as strings, `rho` caller) | the empirical binding-k winners (witness file) | a canonical knot as a function of the nucleus, and `ρ` (see C4, `conj:rho-prefactor-structural`) |

## Missing definitions

| block | carrier | what must exist first |
|---|---|---|
| `conj:confinement-nf-structure-forcing` | `ConfinementNfStructureForcing` (caller `activeSet`, `lambdaStar`, shifts, duality gap) | the active set `{λ : y_λ⋆ > 0}` of the SDP, as a function of the nucleus |
| `conj:atom-braid-exterior-algebra` | `AtomBraidExteriorAlgebraStructure Z N`: every field is a default or a definition, and the dimension counts are proved | the exterior-algebra structure itself: an algebra map from the atom-braid algebra to `Λ(V)`, `dim V = 3(Z+N) − Z` |
| `conj:kashaev-density-equals-sdp-multiplicity` | over caller `Atom`, `rhoF`, `nuSdp`, `bindingPred`, `vol`, `mE` | the Kashaev density and the SDP multiplicity of an atom as definitions; `mE` is CAL-1 |
| `conj:spin-from-so3-fiber` | caller `levelCoeff` with `levelCoeff 1 = 0`, `levelCoeff 2 = −3/4` | the per-level coefficients of the Borromean Markov trace, which go through the graded trace (the C3 gap: the Gröbner–Shirshov filtration) |
| `conj:magic-numbers-bring` | `MagicNumbersBring` (caller `magicLattice`) | the distinguished lattices `L_n` attached to Bring's surface |

## Out of scope in this wave

- `conj:psd-trace-orthogonality`, `conj:magic-numbers-from-q`: the `lean.ref` is a theorem.
- `conj:active-set-trace-concentration`: no `lean.ref`.
