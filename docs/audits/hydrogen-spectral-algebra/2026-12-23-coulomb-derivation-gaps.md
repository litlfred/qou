# Derivation gaps in the hydrogen, Lamb, decay and binding work: what closed, what is a choice

Date: 2026-12-23. Asked by the owner: "Can we close any deivation gaps in the
mass/binding/beta/alpha/balmer/lamb shift work?" Beans qou-zf1b, qou-ezhl, qou-rf43, qou-jsjv.
All Lean below is sorry-free, over commutative rings unless marked real. No measured value enters.

## Closed

| Gap before | Now | Lean |
|---|---|---|
| Balmer: the ladder `p n = b` came from an assumed scale balance (`BohrModel`; items 1 and 2 of `conj:bohr-model-closure`) | Proved from the Coulomb equation `Δψ + (2b/r)ψ = p²ψ`, in any dimension, with explicit states | `CoulombRadialLadder.ladder`, `hydrogen_level`; `CoulombLaplacian.coulomb_eigenstate` |
| Relativistic levels: the ladder `Eα = pN` was hypothesis H2 of `DiracCoulombLevelReduction` | Proved from the radial Dirac pair, with explicit states; the sign `κ > 0` is absent at `n = 0` | `DiracCoulombStates.dirac_level`, `diracPair_states`, `ground_kappa_neg` |
| Fine structure: the three terms were not evaluated on the hydrogen states | Evaluated; the shift depends on `N` and `j` only, and equals the `α⁴` part of the Dirac levels | `CoulombFineStructure.shift_upper`, `shift_lower`, `shift_S`; `DiracCoulombExpansion.level4_eq` |
| Lamb: Hellmann–Feynman in `ℓ`, the cusp identity and the dipole relation were hypotheses of `LambPrefactorFromLadder` | Proved. The contact density is also premise U-c of PR 14773 | `LambInputsFromCoulomb` |
| Binding: the sign of the chain term for nucleon vertices, for all pairs of powers | Reduced to one inequality, `f(V²) ≥ f(1)`, when `h² ≥ 1` | `DressedVertexSign.mixed_all_iff` |
| Volume linearity: no single closure for averaged letters | The branch mean is linear in `Z` and `N`, given additivity of the volume over blocks | `BranchMeanAdditive.branch_mean_two_species` |

`Transcendental/Observations/CoulombRadialIntegralReal` shows that `∫₀^∞ r^a e^{−cr} Q dr` satisfies
the integration-by-parts rules that the averages use.

## Still an input, after this

* The Coulomb potential in the Schrödinger and Dirac equations, and its size `κ = αħc` (qou-okca).
  In the vacuum ring this normalisation is not available (`coulomb_vacuum_forces`).
* A bound state means a polynomial times `r^ν e^{−pr}`. That these are all the solutions
  of finite energy is now proved: see `2026-12-23-coulomb-completeness.md`.
* Dipole sum rule: `⟨∇ψ, (H − E)∇ψ⟩ = 2πZα|ψ(0)|²` is proved. That the left side is the sum over
  states is now proved: see `2026-12-23-coulomb-completeness.md`.
* Lamb: the two-polarisation photon, the Bethe logarithm, and the constants of the bracket.
* Binding: the value of `f(V²) − f(1)` for the nucleon functional, and the case `h² < 1`.
* Volume: additivity over connected sums (Gromov, Soma) is cited.

## Modelling choices or open inputs that no short proof closes

| Bean | What is chosen or open |
|---|---|
| qou-78fk | the per-quark scale `3c = ħ_q m_e` in the beta shift |
| qou-tr27 | the beta matrix element taken as a generator-volume ratio |
| qou-pw9z | the barrier radius in alpha decay; the present barrier misses for ²²²Rn, ²²⁶Ra, ²³⁸U |
| qou-nkm8 | the lattice step taken as a nuclear length in the ³H/³He split |
| qou-9i35 | the ruled-trace weight of the deuteron bond |
| qou-rgiz | the per-loop measure in the route to `α` |

## Literature

The results are classical; what is new is the ring-level proof without division or limits.
Bohr 1913 and Schrödinger 1926 (levels); Dirac, Proc. R. Soc. A 117 (1928) 610; Darwin, Proc. R.
Soc. A 118 (1928) 654 and Gordon, Z. Phys. 48 (1928) 11 (exact relativistic levels); Bethe and
Salpeter, *Quantum Mechanics of One- and Two-Electron Atoms* (1957), §3 (averages of `r^{−k}`) and
§§12–14 (fine structure); Thaller, *The Dirac Equation* (1992), ch. 7. These are cited from memory and
were not re-read for this note.

## Paper wording proposed, not applied

1. `conj:bohr-model-closure`, items 1 and 2: with the Coulomb potential given, both follow from the
   radial equation. What stays conjectural is that the potential is the Green function of the aether
   Laplacian (1), and its size (4).
2. `fine-structure-intro`: replace "is not done here" by a proposition with the shift
   `(3(j + ½) − 4N) p⁴ / 8(j + ½)`.
3. Lamb results stay out of the paper (owner ruling 2026-12-14).
