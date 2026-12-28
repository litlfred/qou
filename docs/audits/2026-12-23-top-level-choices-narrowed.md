# The ten top-level named choices: what is proved and what stays chosen (2026-12-23)

Owner card tap 13:52:22Z 2026-12-23, option "Proofs, wording and N70". No row is fully derived. Seven are narrowed (N20, N26, N28, N43, N47, N64, N69); N18, N34 and N70 are independent of the other axioms, and N70 becomes a definition. The Lean files are in `QOU/PreTranscription/`; they hold over commutative rings, mostly the vacuum ring `k` with its loop value and the quadratic extension `k_q`, except where a row below says otherwise.

| Row | Lean file | Main theorems | Still chosen |
|---|---|---|---|
| N18 | `T2SlotLevelExtensivity` | `level_weight`, `whole_slot_is_level_sum`, `sqCost_not_additive` | the cost is one power series in the joint factor, additive on two levels |
| N20 | `T2SlotQuadraticLevel`, `T2SlotLevelExclusionIndependence` | `Level.dichotomy`, `independence`, `verma_exclusion_collapse` | each level is quadratic, free in each degree, with a value at every fugacity |
| N26 | `T2BraidStrandExcess`, `T2LadderBlockCharacter`, `T2PhotonVertexInversion` | `wordExcess_stabilise`, `chiPlus_eq`, `inverts_iff`, `electron_or_positron`, `not_inverts_of_pure`, `muon_not_inverts` | a charged lepton word is one stabilisation, with a chosen sign, of a pure word, on a strand count that is data |
| N28 | `T2CoframeSoldering` | `contraction_iff`, `torsionFree_ricci`, `supertrace_kills_holst`, `trace_kills_palatini` | the compatibility condition, the soldering and its scale; with torsion also the ratio of two contractions |
| N34 | `T2ColourDeterminantCharacter` | `rel3_iff`, `act3_vol`, `twist_volume_iff`, `labelled_volume_iff`, `charge_not_neutral` | the determinant of `W` is trivial |
| N43 | `T2SpinOrbitNormalisation` | `raw_and_kinetic`, `lift_independent`, `thomas_solvable_iff` | clauses (c) and (d); clause (b) is an overall unit |
| N47 | `T2NuclearLengthStrandPair` | `strand_pair_green`, `half_range_iff_two_strands`, `mean_separation`, `ratio_independent` | the unit, two strands of one pion range each, and `d = 3a` |
| N64 | `T2WallElimination`, `T2A4StarSteps`, `T2LoopFiltrationError` | `eliminate_odd_iff`, `eliminate_block`, `a4_no_elimination`, `steps_moments`, `loop_error` | the interacting actions |
| N69 | `T2ChargePartAverage` | `isChargePart_avg`, `exists_average`, `loop_pauli_zero`, `requirements_independent` | the charge part is an average over the electron's own three strands |
| N70 | `T2BringResolventResidue` | `denA_unit_nzd`, `any_value_is_residue`, `no_finite_pole_set`, `resolvent_swap_iff` | nothing: a definition |

## Hypotheses worth knowing

- `error_bounds`, `quadratic_law`, `block_mass_ge`, `ladder_sign`, `strands_iff_range`: an ordered commutative ring, not assumed archimedean.
- `contraction_iff`, `torsionFree_ricci`: no `qⁿ − 1` with `n > 0` is a zero divisor; `[2]` is a unit where the projections are used.
- `exists_average`: `[2][3]` is a unit of the vacuum ring.
- N34 is independent relative to one existing flavoured universe. The degree model is checked in Lean for the antisymmetrisation, the volume form and the coforms; additivity and the braiding of the graded category are not.
- N20: the reading of the exclusion principle as the `-q⁻¹` channel is assumed in `Exclusion`.

## Corrections made in the text

- N18: the converse needs the clause that the cost is one function of the joint factor (row, two remarks of the mass tower, the audit of 2026-12-19).
- N26: the muon and tau words are not pure either, so the electron is not the only exception. The strand count of a confined particle is part of its data, not the least number of strands. Only the electron has block character zero at every `q`.
- N28: Holst is excluded given the supertrace; the linear curvature term is the scalar curvature only after soldering.
- N37: the charge preserves the product of the two volume forms, not each of them.
- N47: `r_in/R_circ = 1/3` holds for every regular tetrahedron and is not `a/d`.
- N64: the condition is a wavelength long against the lattice spacing. For a massive field the old condition, long against `ξ`, selects the range where the action is only its mass term.
- N70 and the pages that use the resolvent: no residue claim; the colour-tube weight `F₁₀` is chosen.
- Dictionary table 3: the photon is the four-term element of `H₃(q)`, not the trivial braid.

## Not settled here

- The neutrino is the trivial braid in dictionary table 1 and in the confined-particle examples, and one crossing in N5 and in its definition.
- N50 and N51 read the `l·s` coefficient as kinetic and the orbit–orbit coefficient as raw.
- N64: the leading long-distance term of the four-dimensional lattice Green function is not used here.

## Literature

- N26: Petersen and Tenner, *The depth of a permutation*, arXiv:1202.4765 (reflection length is size minus number of cycles; read through a page summary).
- N47: Kaiser, Brockmann and Weise, arXiv:nucl-th/9706045, Eq. (36), read in part: two-pion exchange decays as `e^{−2m_π r}`.
- N64: Kozma and Schreiber, arXiv:math/0212156, Theorem 1.
- N69: Broué, *Higman's criterion revisited* (Casimir element and trace map; read through an extract).
- N70: Braden and Northover, arXiv:1206.6004 (Bring's curve; no torus-knot residues found there).
- N18, N20, N28, N34, N43: no source was found that states the results in this form.

## Placement on 2026-12-26

The table of named choices was rewritten between 24 and 26 December. The sentences of this audit were added to the current rows and nothing written since was removed. N20, N43 and N69 stay reopened, the counts are those of main, and N70 is left as it stands there: its row was rewritten after the tap that made it a definition.

## N18 for energies read from the trace (added 2026-12-24)

Scope: the independence concerns the definitions of a quantum universe, a quantum observable universe and a flavoured one. The named choices, calibrations and rulings count as given. N18 is one of them, and it supplies additivity and the logarithm.

Owner card tap 08:08:15Z 2026-12-24, option "Add theorem and narrow N18". Lean: `QOU/PreTranscription/T2TraceEnergyRule.lean`, block `thm:trace-energy-rule`, over any commutative ring; the clause on copies of one particle is stated in the paper over a domain, and `no_additive_rule` has it with regular elements instead.

| Condition on the energy | What it leaves | Lean |
|---|---|---|
| none beyond the three definitions | every polynomial in the mass | `rule_is_polynomial`, `two_rules` |
| additive on copies of one particle | zero | `no_additive_rule`, `no_additive_rule_electron` |
| additive, using the logarithmic derivative | `c v`, one free `c` | `first_order_additive_rule` |
| logarithm against logarithmic derivative | never proportional for a mass other than 1 | `log_ne_logDeriv` |

Consequence, not changed in this pull request: `def:q-energy` sets the energy at rest equal to the trace, and that energy is not additive (`trace_not_additive`). `def:mass-identity` uses the derivative as its energy reading and the logarithm for binding; these are two different additive functions.

Literature: Cassidy and Singer, *Galois theory of parameterized differential equations and linear differential algebraic groups* ([arXiv:math/0502396](https://arxiv.org/abs/math/0502396)), state over differential fields that the logarithmic derivative is a homomorphism from the multiplicative to the additive group and that there is no non-trivial rational homomorphism between them. Read: the section on subgroups of these groups, not the whole paper. In the corpus, `docs/audits/2026-11-28-charge-sector-log-energy.md` section 2 already notes that a linear operator applied to the logarithm is additive.
