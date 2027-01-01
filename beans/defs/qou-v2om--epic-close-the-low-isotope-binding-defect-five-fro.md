---
# qou-v2om
$schema: bean/1.0.0
title: 'EPIC: close the low-isotope binding defect — five fronts, formalize-first'
status: in-progress
type: epic
priority: normal
tags:
    - compute-accuracy
created_at: 2026-08-26T03:37:39Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-10v9
---

Owner picked "try all 5, prioritize what is formalized and provable first"
(2026-08-26). Five fronts dispatched in parallel, ordered by formalizability.

## The reframing that produced the fronts

**The low-isotope defect is NOT one defect.** Against the complete-graph
pairwise MAXIMUM `B_allpairs` (`K_A`):

    3H 0.945    4He 1.647    6Li 0.743    7Li 0.639     (B_AME / B_allpairs)

Too strong at A=2 and A=6,7; too weak at A=4. A scale error is monotone; this
is not. Corroborated by the plateau comparison (4He +10.5%, 6Li/9Be -25%) --
the alpha-cluster signature.

**And the residual changes sign:** `R(2H) = -0.61`, every other isotope
positive. This morning's Faddeev-Niemi sum-of-squares argument proved a
non-negative functional cannot equal a sign-changing target, and that
generalises beyond FN to ANY correction non-negative for all A. **So no
positive additive term can fix 4He while 2H overshoots by 27%.** F1 is
therefore logically prior to F2/F3/F4, not merely cheapest.

## The five, in dispatch order (formalize-first)

| bean | front | why this rank |
|---|---|---|
| `qou-39bx` | F1 deuteron overshoot | primary task is a LEAN STATEMENT (is `B_sym(2H)` parameter-free?), and it gates the others |
| `qou-09e0` | F5 indexing | pure Lean/algebra; target just narrowed to "a second central element in `F_1`" |
| `qou-o37w` | F4 derive `R(q,x)` | formalize-first by construction -- a derived target exists in `BindingEigenfunctionTwoTier` |
| `qou-hh9q` | F2 the n=3 term | semi-formal: is n=3 FORCED by the two derived anchors? 3 points, 2 anchors, 1 unknown |
| `qou-52x7` | F3 cluster substructure | least formal, highest fit hazard -- dispatched WITH a mandatory pre-registration step |

## Guards carried into the briefs

- F3 must commit a pre-registration (criteria + scheme count) BEFORE computing,
  on the FN template that worked today.
- F4 is warned that the `[n]_q^2` 6.9% near-miss is a TRAP, and that a tuned
  recursion is the banned seventh Delta_lambda ansatz.
- F2 is warned that fitting n=3 to A=3 data is circular -- the question is
  whether n=3 is FORCED, not whether a working value exists.
- F5 is warned that a win supplies the INDEX, not the magnitude (which is a
  Seiberg-Witten period), and must get the quantifier right: "no filtration
  DEFINABLE FROM THE GS DATA", not "no filtration" -- one exists trivially.
- F1 is told that if `L_pn` provably cannot hit the deuteron without moving the
  CAL-2-locked alpha, that is a scope-(b) exclusion of the whole `B_sym`
  construction.

## Already closed this session, do not re-attack

- Single global topological charge functionals (FN, scope-(b), sign + shape).
- All three `J^bullet` readings (`qou-wjbd`, PR #5812).



## Reorganisation 2026-10-04

Now the epic for P1.BIND under PROGRAM: L2 at 1 ppQ (mass and binding accuracy).

## Claim reset 2026-11-15

Was in-progress with no bean update since October 2026. Reset to todo by the owner-approved bean triage (same rule as the 2026-10-04 reset). Nothing in the work was judged. Re-claim it if you pick it up.

- **Round 87 (`https://github.com/litlfred/qou/pull/8401`, head `e8b8112ae090b9f21e8140c9696e25d7da0297c6`)**: Formalized theorem + 80-dps witness (`status: in-progress`).

Claimed by claude/w4-colour-reconn-stokes-aomega-20261123 (Worker 16, 2026-11-23)

Claimed 2026-11-23 by claude/w4-colour-reconn-stokes-aomega-20261123 (Worker 16, session ): formalizing ColourReconnectionStokesAssembly.lean + 80-dps probe w4_colour_reconn_stokes_aomega.


## W4 Progress 2026-11-23 (Worker 16 — PR litlfred/qou#9221, Issue litlfred/qou#9220, head cc9bf82aa8b)
- Formalized `QOU/Nuclear/ColourReconnectionStokesAssembly.lean` (`0 sorry`, `0 custom axioms`, §7c generic): proved general-$A$ $\mathrm{SU}(3)_c$-singlet multiplicities $(1, 5, 42, 462)$ (`su3SingletDim_light_nuclei`), exact $6q$ $\mathcal{U}_q(\mathfrak{sl}_3)$ $\check{R}_{2,3}(q)$ overlap $q^3/[3]_q$ & $q$-Fierz eigenvalues $+[2]_q/(2[3]_q), -[4]_q/(2[3]_q)$ (`sixQuark_R23_overlap`, `qFierz_charPoly_roots`), and strict multi-channel Rayleigh–Ritz / 2-state $O(v^4)$ Bloch–Horowitz Schur-complement ground-energy lowering (`multiChannel_schur_rayleigh_lt`, `colourReconnection_lowers_ground_energy`).
- Pre-registered 80-dps probe `computations/probes/w4_colour_reconn_stokes_aomega/w4_colour_reconn_stokes_aomega_probe.witness.json` (`q0Anchor = "proton"`, `6/6` assertions): coupling $|\mathbf{1}^A\rangle$ to the $(4, 41, 461)$ hidden-colour reconnection channels in Hoefsmit $S^{[A,A,A]}(q_0)$ reverses the factorized $\gamma\gamma$-chain unbinding ($E_- < 0$ across all 6 models), and complete-graph $K_A$ pair exchange (`V2`) boosts $A=2:3:4$ scaling from chain $1:2.003:3.006$ to $1:2.564:7.293$ (`G1`) and $1:2.254:6.397$ (`G2`; in $E_{\mathrm{osc}}(q_0)=42.2478\;\mathrm{MeV}$, `G2__V2` gives $2.2648\;\mathrm{MeV}$ at ${}^2\mathrm{H}$, $5.1059\;\mathrm{MeV}$ at $A=3$, $14.4877\;\mathrm{MeV}$ at ${}^4\mathrm{He}$).
- Remaining open for this epic: combining $S^{[A,A,A]}_{\mathrm{col}}$ with $\mathrm{SU}(4)$ spin-isospin Wigner $[4]$ space-exchange weighting (for the remaining $\sim 1.75\text{–}1.99\times$ $\alpha$-cluster jump to $12.72\times$) and W6 absolute scale normalization.

2026-11-28 (merge-steward, epic kept in-progress per bean-coordination/Rule-13a: 219 open child beans + AlphaQuartetPauliWignerSaturationHypothesis): exploratory `AlphaQuartetPauliWignerSaturation` (citing ruled `T3` valence + proton-pinned 80-dps witness, `5/5` green, division-free `CommRing` Lean) landed on `origin/main` in PR #9999 (`8fcfa9e031cb68e47bfbd05cb31fbaa2fbf60c3d`).


- **2026-12-01T22:28Z (`merge-steward`):** Completed 6-PR collision/networks/scorecard/confinement wave + `qou-private#6`:
  1. **`litlfred/qou-private#6`** (`dc17d28b05a1` -> **`37f1a6428ecc9fd4c9a37a66182d19381f0485f3`**): 8 full-PDF/eprint archive files.
  2. **`PR #10821`** (`7778a7907a52` -> **`3ca236a3c0882847f2f7d7d82db540ad5f11dbf4`**): Child A `qou-spgf` `completed` (`ElectricalCollisionSaddle` + `FusionResonance` + Networks §4 + 3D visualizer).
  3. **`PR #10822`** (`16b6735abccf` -> **`f5e98e9b0446f520ca8384fb6cfc4b33e40c3de9`**): Child B `qou-aspu` `completed` (`BovierKramersResistanceAndCanonicalPenalty` + 5 L1 KG packages).
  4. **`PR #10823`** (`d5ec38cf65c4` -> **`7a0f9abd6b793dbfa8ed7ab21d29db369b817555`**): `ACCURACY.md` Category 6 §3.7a-c + `m_tau/m_e` `Derived` promotion.
  5. **`PR #10804`** (`749e4fd25a50` -> **`18df0a5863fc68a115f8e8324888c0c24a0f55d9`**): Child D `qou-94jv` `completed` (`whole_nucleus_weight_state_probe` $K_3/K_4$ loop routing + `owner-rulings.md` rescue; follow-up Child G `qou-rmkn` minted).
  6. **`PR #10824`** (`17e4fbc0312e` -> **`eabac6f6f8347f6492b4df4f7f048b43bcbb1878`**): `/en/beans/` & `/en/accuracy/` link fixes.
  7. **`PR #10825`** (`1b18de02c6bd` -> **`b592952fd42fb7beef15ee3a6f8338ed088acd8b`**): Child E `qou-bb5h` `completed` (`GammaGammaEndpointSelection.lean` & Hopf meson $\sigma_0^{\pm 2}$; superseded draft `#10153` closed). All 6 initial child beans (`A..F`) of `qou-ijm3` are now `completed`!

## Sub-Epic Organization (2027-01-01)

Tier-1 evidence-based triage completed on `2027-01-01`: `150 -> 129` open descendants (`15 completed`, `6 scrapped`, `0` false closures). Surviving open children are grouped under 6 thematic sub-epics below (`qou-8p6w` remains a direct active sub-epic with its 3 `2026-12-31` items; `qou-8ffl` and `qou-uhx0` are also nested under `qou-v2om`).

| Sub-Epic | Open Children | Domain |
|---|---:|---|
| `qou-v2g1` | 26 | Binding front: Delta_lambda magnitude, A=2..4 deuteron/triton/4He & two-row stratum |
| `qou-v2g2` | 24 | Binding front: Many-body cumulants (b3, b4), cluster/halo geometry & coordination |
| `qou-v2g3` | 16 | Binding front: Isospin, asymmetry, pairing, shell/spin-orbit & Coulomb shape |
| `qou-v2g4` | 22 | Binding front: q-Difference kernel R(q,x), resurgence, Stokes & Ptolemy/Bring geometry |
| `qou-v2g5` | 21 | Binding front: Magnus engine, braid/Hecke selection (gamma-gamma/SDP) & framing |
| `qou-v2g6` | 16 | Binding front: Compute hygiene, legacy wiring & exposition/scope cleanup |
