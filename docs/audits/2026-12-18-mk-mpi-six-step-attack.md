# m_K/m_π: six-step attack on the selected ratio (2026-12-18)

Named choice N40, bean `qou-mk34`. Owner brief 2026-12-18 14:08Z (one sibling per SM conditional: physics statement, two or more math statements, catalogue, agents on tractable options, deep literature search, prior art). Owner tap 14:50Z: "Audit, citations and Lean". Builds on, does not re-derive: [2026-11-20](2026-11-20-mk-mpi-derivation-status.md), [2026-11-27 selection status](2026-11-27-mk-mpi-selection-status.md), [2026-12-05 fusion and GMOR routes](2026-12-05-mk-mpi-fusion-and-gmor-routes.md) §§1–13, [strand words round 2](2026-12-05-mk-mpi-strand-words-round-2.md), [2026-12-12 status](2026-12-12-mk-mpi-pair-selection-and-alpha-em-sorry-status.md).

**Verdict: the row stays Selected.** Seven new attacks, each preregistered before evaluation and computed in exact `sympy`, find no derivation of `m_K²/m_π² = [3]_q[4]_q`. No number, block, named choice or `q₀` changes. No measured value enters any test or Lean statement; the one PDG comparison (A1) is a preregistered pass/fail, not a selector.

## 1. The problem

**Physics.** K and π are pseudo-Goldstone bosons; at leading order (GMOR) `m_K²/m_π² = (m_s/m̂ + 1)/2`, so the ratio measures the strange-to-light breaking strength. `[3]_q[4]_q` is therefore equivalent at LO to `m_s/m̂ = 2[3]_q[4]_q − 1` (23 at `q = 1`). That LO number is order- and scheme-dependent: chiral perturbation theory does not predict it \cite{leutwyler2009-light}, and quark-mass ratios are not fixed by low-energy data alone \cite{kaplan-manohar1986}; see also \cite{leutwyler1996-ratios, ecker1995-chpt, weinberg1977-quark-masses}. Only `m_K²/m_π²` should be claimed as the observable.

**Math, five readings of one target.** Find a value-blind rule that outputs `q⁵[3]_q[4]_q = (q⁴+q²+1)(q⁶+q⁴+q²+1) = Φ₃Φ₆Φ₄Φ₈(q)` on the kaon and `1` on the pion:

1. Hecke: objects in `H_n(q)` and a mass functional with ratio `[3][4]` (blocked: trace mass is `2^c` at `q = 1`).
2. Fusion: a rule `F(h_π, h_K)` with `F(h, h) = 1` (blocked: §§10–11 of the fusion audit).
3. Laurent polynomials: `q^k N = q⁵[3][4]·D` with `N, D` corpus invariants (blocked at `q = 1`: 12, and 23 is prime).
4. Graphs / dynamical systems: Perron–Frobenius growth ratios (blocked: §13 non-trace candidates).
5. ILP / search: `(3,4)` unique under S1+S2, which follow from S3; the fusion-to-mass step is the selection.

## 2. New attacks (all files in `computations/probes/mk_mpi_six_step_2026_12_18/`)

| Attack | Result | Blocking invariant | Folder |
| --- | --- | --- | --- |
| Coloured Hopf link, 25 readings (sl₂, sl₃, sl₂×sl₃ colourings; S-matrix ratios; twists; cyclotomic readings on crossing counts 6, 8) | No exact pass, none 12 at `q = 1` | At `q = 1` a coloured Hopf value is `dim a · dim b`; unknot-normalised readings give 1. `[3][4]` is the split unlink `V₃ ⊔ V₄`; the Hopf link gives `[12]` | `hopf/` |
| EM addend `(α/π)(1 + log(1 + ℏ_q))` vs 10 physics objects and 10 q-side candidates | No standard object has its form | Closest is the photon-loop chiral log `(α/π)M²[c + ¾ ln(μ²/M²)]`: wrong coefficient, argument and scale. The addend is 20–300× smaller than known K/π EM shifts \cite{bijnens1993-dashen, urech1995, moussallam1997, donoghue-perez1997} | `em/` |
| A1 Gavrilik q-GMO at real `q₀` \cite{gavrilik2001, gavrilik2000-cabibbo, gavrilik2004-cabibbo} | `m_η` predicted +2.56 %, inside the preregistered 3.5 % band | Blind to `[3][4]` (replacing it moves η by 0.01 %); q-Serre \cite{gavrilik1994-qserre} fixes no real `q` | `a1-gavrilik/` |
| A2 representation readings extended to D, D_s (10 rules) | All fail | Charm lemma (§3) | `a2a3/` |
| A3 Casimir 23 | Identity proved for all `(a, b)`; match with `2ab − 1` only for adjacent pairs | Numerology (§3) | `a2a3/` |
| A4 vector/axial pair with ratio `1 + ℏ_q` (DGMLY) \cite{das-guralnik-mathur-low-young1967} | 0 of 72 labelled pairs, 0 of 160 words | Even a pair gives constant ¾, not 1; DGMLY has the wrong sign on the ratio | `a4-dgmly/` |
| Literature, 39 items | Nobody derives the number | Some 1960s–80s primaries read via metadata only | `lit/` |

## 3. Lean (lean-direct, `0 sorry`, axioms `propext`, `Classical.choice`, `Quot.sound` or fewer)

`QOU.EightfoldWay.MesonCasimirJet` (generic `CommRing`, §7c, no fractions). With `t = q + q⁻¹`, `s = t − 2`:

- `six_qn_jet`: `6[n]_q ≡ 6n + n(n² − 1)·s (mod s²)` for every `n`.
- `thirtysix_qn_mul_jet`: `36[a][b] ≡ 36ab + 6ab((a² − 1) + (b² − 1))·s (mod s²)`.
- `casimir_sum_sub_gmor`, `casimir_sum_eq_gmor_iff`: `(a² − 1) + (b² − 1) − (2ab − 1) = (a − b − 1)(a − b + 1)`, so equality iff `|a − b| = 1`. For `(3,4)` both are 23; since the corpus already imposes adjacency, the match adds no selection information.

`QOU.StandardModel.CharmStrangeLabelCollapse`:

- `label_charm_eq_label_strange`: in the corpus labelling (`2k + 3`), charm and strange both carry 5.
- `label_rule_antiD_eq_kaon`: any rule reading only generation labels gives `u c̄` the kaon's value, so a label rule fitting the kaon predicts `m_D = m_K`.
- `up_down_cross_ratio_generation_blind`: in the factorised mass of `QuarkWordMassDeterminant`, `m_c · m_d = m_u · m_s` (and the same for any two generations): the up/down weight ratio ignores the generation.

The charm lemma is wider than this row: separating charm from strange needs a generation-dependent weight, separate up-type words (Pati–Salam neutrino partners), or a non-factorised mass matrix. Raised to the owner on a card (2026-12-18).

## 4. Prior art added to `references.bib`

Gavrilik et al. (`gavrilik2000-cabibbo`, `gavrilik2004-cabibbo`, `gavrilik1994-qserre`, `gavrilik-iorgov1998`, `gavrilik-kachurik-tertychnyj1995`, beside the ingested `gavrilik2001`): q-integer coefficients in pseudoscalar mass relations tied to torus-knot Alexander polynomials. Differences from QOU: Gavrilik's `q` is a root of unity (or fixed from `f_K/f_π`), QOU's `q₀` is real and fixed from the proton; QOU uses a product `[3][4]`, not a ratio. Quark-mass ratios: `leutwyler1996-ratios`, `leutwyler2009-light`, `ecker1995-chpt` (with the existing `weinberg1977-quark-masses`, `kaplan-manohar1986`). EM self-energies: `das-guralnik-mathur-low-young1967`, `urech1995`, `moussallam1997`, `bijnens1993-dashen`, `donoghue-perez1997`. Knot-length hadron masses: `buniy-kephart2003-glueballs`, `buniy-kephart2004-tight`, `buniy-cantarella-kephart-rawdon2014`. Not added (primary not opened): Oakes 1969, Jehle 1971, Langacker–Pagels 1973.

## 5. Remaining routes

- A non-trace mass functional (changes `def:mass-identity`; owner's own tap).
- The charm-label gap (card, 2026-12-18).
- A6 Cabibbo cross-link through Oakes / Gatto–Sartori–Tonin against QOU's own θ_C reading (not run).
- Prose: call the EM addend an "α-scaled residual with no identified physical object" (proposed, not applied).
- Cross-row: the quark-mass thread finds the chiral premise P7 (`m_s/m̂ = 3[3]_q²`) disagrees with N40's LO `2[3][4] − 1` at `q₀`; at most one can stand.
