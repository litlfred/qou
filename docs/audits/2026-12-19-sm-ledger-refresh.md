# SM-36 operator ledger refresh from main (2026-12-19)

Addendum to [`2026-12-13-sm-term-ledger.md`](2026-12-13-sm-term-ledger.md) (issue #14066). Audit only: it reads what is on `origin/main` at `0301dad666` (PR titles, merge commits, Lean file names and docstrings). It does not re-run any compute and does not re-prove any Lean. "Done" below means a real Lean operator or ring-first identity is on main for that single operator, not that the row's class is covered and not that its coupling values are derived.

## Literature
No new literature claims. Rows 28-36 stay dimension-6 samples, not a basis (38 independent psi^4 operators against one row, PR 14083).

## Per-row status

| Rows | What is on main | Main PRs / file | Still open | Live owner (thread title) |
|---|---|---|---|---|
| 1 | U(1)_Y kinetic as an abelian-fibre operator | 14094 `Sm36YangMillsU1` | continuum action (gauge-truncation class, no instance) | Finish mixing and electroweak PRs |
| 2-3 | non-abelian field strength with the Lie bracket | 14100 `Sm36YangMillsNonAbelian` | group-valued links and covariance: PR 14106 open | Wire SM-36 rows (this thread) |
| 4 | theta term | none merged | PR 14103 (theta density is a coboundary, abelian lattice) open | Wire SM-36 rows; Finish colour SU(3) and strong CP |
| 5-10 | multiplet map, exterior-algebra dimension; Stage-T2 `[CommRing R]` kinetic operators | 14096 `Sm36FermionMultiplets`; 15220 `ChargedCurrentVertexFermionRowsAndBsmScales` (rows 5-20) | no Weyl kinetic operator: the plain lattice fermion doubles 16-fold (PR 14091) | Finish mixing and electroweak PRs |
| 11-13 | colour current / vertex words | 14109 `Sm36YukawaVertex` (12-13), 15220 | alpha_s value (Selected, two colour readings; PRs 15487, 15565); SU(3) action | Finish colour SU(3) and strong CP; Derive colour rank 3 from Hecke symmetry |
| 14-20 | weak and hypercharge current operators | 15220 | V-A mechanism, braid words per chiral fermion; V_ud / g_A (15464) | Finish mixing and electroweak PRs |
| 21-23 | |DH|^2 word, h-order chain for v and quartic | 14111 `Sm36HiggsChainOrder`; EW vev third pass 15721; on-shell Higgs, Furey, Landau-Yang 15749 | vev fixed-point instance; m_H prefactor | Finish mixing and electroweak PRs |
| 24-27 | Yukawa rows as a Conditional sandwich word | 14109; CKM 15589, 15627, 15636, 15461; neutrino ring masses 15643; PMNS A4 TM2 15465; quark-mass premises stated as conjectures 15446 | mass values (premises are conjectures, not derived) | Finish flavour mass PRs |
| 28-29 | (2,1)-hook idempotent of H3(q); second doublet term types, mixing vanishes by orthogonality | 14204 `Sm36SecondDoublet`; 14113 `Sm36HookIdempotent` **open** | H2 selection negative; owner: no ruling, all options open; H2 Yukawa FCNC open | Wire SM-36 rows (14113); Higgs thread |
| 30-31 | single operators as Kron-elimination contact coefficients; row-31 scale ordering M_Z < M_4C^(6) < M_4C^(7) < M_R | 15714 `Sm36KronContacts` **open**; 15220 (scale algebra) | kappa_W, g, u and masses not derived; Weinberg period reduced to one q-correction (14065); M_R / M_U negative (13905) | Wire SM-36 rows; Construct SM M_R and M_U threshold |
| 32 | Mobius cumulant, n = 3 case | 14104 `Sm36MobiusCumulant`; 15220 | scale Conditional | binding threads |
| 33-35 | jet differentials as iterates of the real Euler operator | 14069 `Sm36RealOperators`; 15220 (scales) | row 34 barEven versus euler (euler is bar-odd) record; `NeutralCurrentVertexRow34EulerAndMirrorExclusion` is on main and not yet reconciled here | Wire SM-36 rows |
| 36 | formal dichotomy, theta-bar loop vanishing, N47 range | 15229 `Row36DichotomyThetaBarLoopAndN47Range` | the dichotomy itself (zero-instance class) | Find completeness argument (stalled; unowned) |

## Overlap to resolve
PR 15714 and merged PR 15220 both use `clearedKron1Vertex` and both address row 31. 15714 adds only the coefficient-ratio form (`weinbergCoeff`, `patiSalamCoeff`, `rowCoeff`) for rows 30 and 31 and does not restate 15220's scale hierarchy. I did not diff the two files line by line; a reviewer should confirm no duplicate declarations.

## Not checked
Thread states come from the project thread list, not from reading each thread. Strangler and paper-preflight were not re-run after the reorg merge.

## Diff of PR 15714 against merged PR 15220 on row 31 (done 2026-12-19)
- No duplicate declaration names: 15714 adds `Ratio`, `scale`, `kron_contact`, `kron_pure_contact`, `weinbergCoeff`, `patiSalamCoeff`, `rowCoeff` in `Sm36KronContacts`; 15220 has `row31_patisalam_scale_hierarchy_patch_variation_and_selection` and `row32_...`.
- Convention differs: 15220 writes the scale as `MZ * s^k` with `s = 1/(q^2 - 1)` (`(q^2-1) * s = 1`); 15714 writes `scale MZ u k = MZ * u^k` with `u` free, so `u := s` matches. 15714's `scale_seven_sq` is the special case of 15220's `(MZ s^7)^2 = MZ (MZ s^14)`.
- What 15714 adds: the Kron-elimination contact form of the two coefficients and the row-to-coefficient map `rowCoeff`. What it does not add: the scale ordering, patch variation, or Delta(3B) = 0, which stay in 15220.
- Row 36 now has an owner: the Wire SM-36 rows thread (coordinator request 2026-12-19). 15229 already proves the dichotomy characterisation and biconsistency; the dichotomy itself stays open.

## Findings relayed from the SM-36 audit thread (PR 13817, section 16)
Recorded as relayed; I did not re-derive them.
- CKM conditional B (J nonzero) conflicts with the V_ud / g_A class (J = 0). Rows 24-27 cannot take both; owner: Finish flavour mass PRs.
- The PMNS seesaw Schur complement is scale-invariant, so it cannot fix M_R. Row 30's scale stays open.
- That audit's Mobius and Euler Lean files overlap the upstream ones (rows 32, 34). Which to retire to fsh-guts is undecided; nothing is moved or deleted here, and a retirement is a content change that needs the owner.

## Row 34 import gap is closed on main
The 2026-12-13 ledger listed "connect `euler` to the row statement (import gap)" for row 34. `NeutralCurrentVertexRow34EulerAndMirrorExclusion.lean` (merged, PR 15220 family) imports both `TransferChannelAndQuantumPressureCalculus` and the completeness file and proves on the Laurent ring `D_ln(P_press) = h_q` and `D_ln(h_q) = 2 + P_press` (`row34_euler_quantum_pressure_two_cycle`), with a `Row34QuantumPressureProfile` instance. Here `D_ln` raises the q-degree structure of a bar-even quantity to the bar-odd `h_q`, which agrees with the earlier record that `euler` is bar-odd; the old `barEven` label on the row-34 statement is therefore about `P_press`, not about `euler`. I read the docstring and theorem names only; I did not re-run the Lean. The profile instance is a ring identity, so the quantum-pressure profile as a physical statement stays Conditional.
