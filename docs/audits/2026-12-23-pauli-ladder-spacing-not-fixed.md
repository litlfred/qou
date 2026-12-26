# The Pauli-ladder spacing: what is proved, and the one number the premises leave free (2026-12-23)

**Beans:** `qou-v0gn`, `qou-cojh` (both stay open). **Issue:** #18419. **Scope:** (b) for the Lean statements, on the premises listed.
Nothing is wired; no number, scorecard row or paper text changes.
**Lean:** `QOU/Nuclear/PauliLadderSpacingFreedom.lean`, `QOU/Nuclear/LatticeBandFermiLevel.lean`,
`QOU/Transcendental/Nuclear/LatticeBandMoments.lean`. No `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound`.

## Result

The spacing is `d_A = 8ε/(3A)`. The factor `8/(3A)` was already derived (`FermiSpacingFromWeylCount`). The Fermi
energy `ε` is **not** fixed by the premises on main: every value is consistent. The ladder is one unknown number.

| | Statement | Lean |
|---|---|---|
| 1 | The law as it stood in Lean also covered `A = 0`, where it reads `0 = 8ε`. So `ε = 0`, and every theorem under it with `ε ≠ 0` was empty. | `eight_mul_eq_zero_of_all` |
| 2 | Asked for `A > 0` only, the class is satisfied by some spacing and correction for every `ε`. | `fermiSpacing_exists` |
| 3 | The level-count premises (cubic count, quadratic energy, `A/4` levels) hold for every unit `ε`. | `weyl_data_exists` |
| 4 | One spacing at one nucleus fixes `ε`. | `epsF_unique` |
| 5 | If one even-even nucleus with `N ≠ Z` has zero ladder energy, then `ε = 0`. | `epsF_eq_zero_of_no_correction` |
| 6 | On the fold closures the Fermi law and the layer law hold together only for `w = 0`, `c₀ = 4ε`. | `layer_width_eq_zero` |
| 7 | At `Z = 0` the ladder energy differs from the energy of the gas it is read from; the gas costs more. | `ladder_ne_gas`, `ladder_lt_gas` |
| 8 | One nucleon per site, with the free hop on the FCC sites: the Fermi level is at most `14t`, the gas value is above `14t`. | `fermi_le_of_quarter`, `gas_not_fermi_level`, `gas_not_fermi_level_periodic` |

## What each one means

- **1 is a defect in the Lean statement, not in the paper's claim**, which is about nuclei. The class now asks for
  `0 < A`. `asymmetry_coefficient` and `k2_fermiSpacing_even_even_identity` already assumed a non-empty nucleus.
- **5 with the packed network.** PR #18356 proves that nucleons fixed one to a site have no kinetic term. Read as the
  ladder correction, that gives `ε = 0`. A non-zero ladder needs nucleons that move between sites.
- **6 decides between the two conjectures.** The scored instance of `conj:layer-spacing-law` has `c₀ = 0`, `w ≠ 0`, so
  it contradicts `conj:pauli-ladder-fermi-spacing` on the same ladder. They are alternatives, not a family with both true.
- **7.** The ladder keeps the quadratic term `(ε/3)(N−Z)²/A` of the gas and drops the quartic one. With `c³ = 4`,
  equality at `Z = 0` would need `9c = 14`, that is `2916 = 2744`.
- **8.** With `t = ħ²/(4md²)` the gas value is `y³ = 36π⁴t³`, about `15.2t`. The band on the same sites has mean `12t`
  and variance `12t²`, and a quarter of it is filled. So the density and the continuum level count cannot both be
  taken from this lattice. The gas value is recovered only when there are many more sites than nucleons.
  The bound is one-sided: it does not compute the lattice Fermi level.

## What is missing

Exactly one number, `ε`, equivalently the pair (hop constant `ħ²/2m`, nucleon density) in a model where nucleons move.
1. **Which sites a nucleon may use.** That nucleons may spread over several sites is given (owner ruling, 2026-12-23).
   What is not given is a site spacing finer than one site per nucleon; without it 5 or 8 applies.
2. **The density per site.** The spacing `d = (3/2)λ̄_π` is given by the named choice N47. It is a choice of the paper, not
   derived (`SpacingRatioFree.lean`), and N47 does not say how many sites there are per nucleon.
3. **That the missing binding is the ladder energy** (`correction_eq`), which by 7 can hold only to second order in `N − Z`.

Scope: "every `ε` is consistent" is relative to the class fields and the level-count premises. It is not a statement
about every axiom of the paper; a new premise that ties `ε` to `q` or `m_e` is not excluded.

## Literature

- Level density `3N/(2ε_F)` of a Fermi gas: Bohr–Mottelson I, §2-1 (as cited in `2026-12-07-shell-fermi-coulomb-classes.md`).
- Quartic symmetry energy of the free gas: textbook expansion of `(1+x)^{5/3} + (1−x)^{5/3}`; search found
  arXiv 2203.12773 and 1111.4124 on the quartic term (not read, not relied on).
- FCC tight-binding band: search found arXiv 2204.05815 (not read, not relied on). The two moments used are proved in Lean.
- Corpus: `2026-12-06-layer-spacing-and-radius-law.md`, `2026-12-07-shell-fermi-coulomb-classes.md`,
  `2026-12-19-spacing-principles.md`, and the unmerged note on hop size and on-site cost from the asymmetry work.
