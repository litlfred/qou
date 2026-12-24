# Testing the ten nuclear binding conjectures (2026-12-04)

Owner, 2026-12-04 (project chat): *"send siblings to work conjectures. they may be wrong/need restatment"*.
Thread "Test the nuclear binding conjectures". Set: the ten hypotheses behind the Conditional nuclear
rows of `computations/scorecard_epistemic_status.py` (ledger `ACCURACY.md` §2b).

Lean: `folio/quantum-observable-universe/lean/QOU/Nuclear/NuclearBindingConjectures.lean` (generic
fields, no measured value in any proof). No row was selected by its miss; numbers below are reported
after each verdict was reached on structural grounds.

## Verdicts at a glance

| Conjecture | Verdict | Change proposed |
|---|---|---|
| `three-strand-port-cap` | **Stated claim false** (per-nucleon budget broken by the geometric mean); port count 3 is proved by the corpus | Restate the budget as global (AM–GM), or move edges to the `min` rule (card) |
| `bond-uses-one-fundamental-port` (W6) | **Inconsistent with the corpus** (breaks the K₄ = ⁴He saturation and the A = 5 exclusion) | Retire to a flagged backup (card) |
| `linear-spectral-measure` | Open; **sharpened**: ℳ₁ is a Hilbert series (proved) | Wording: "one generator = one meridian step"; tension with the cell conjecture noted |
| `pauli-ladder-fermi-spacing` | Spacing formula is the classical Fermi gas (proved form); **radius stale** | Use one radius law (card) |
| `coulomb-cell-fibre-steps` | Owner-confirmed (Dec 4); open; tension with the spectral measure | None |
| `watson-fcc-thomson-blob-coulomb` | Lattice clauses are theorems, not hypotheses; physics clause conflicts with the literature CSB share | Split the class (card) |
| `uniform-sphere-fcc-charge` | **Stated (new block)**; producer had a **factor-2 error** (fixed) | Fix applied: ³He pair carries 6/5 |
| `alpha-preformation-unity` | **Stated (new block)**; S = 1 is the upper bound, so the ⁸Be miss refutes the WKB inputs, not S | Restate as S ≤ 1 bound (card) |
| `ruled-trace-deuteron-bond` | **Stated (new block)**; stale on the Dec 4 U-1 unit | Re-run on U-1 (follows the owner's tap) |
| `colour-fidelity-bond-premise` | **Stated (new block)**; refuted for light nuclei (B₃/B₂ = 2, B₄/B₂ = 3 forced) | Move the row to a flagged backup (card) |

## 1. Three-strand port cap

**Literature.** Saturation of nuclear forces (Wigner 1933; Heisenberg exchange); close-packed and FCC
nuclear models (Pauling's spheron model, 1965; Cook and Dallacasa's FCC model, 1987) give every bulk
nucleon 12 neighbours with no port cap. Fractional edge colouring and fractional b-matchings
(Schrijver, *Combinatorial Optimization*, ch. 30–31): weights `x_e ∈ [0,1]` with `Σ_{e∋v} x_e ≤ b`.

**What the corpus already proves.** `prop:ckm-web-port-cap-and-mode-sum` item 1: a baryon density
operator is a (3,3)-web with 6 fundamental ports = 3 conjugate strand-pair ports, and a bond that uses
one strand pair gives exact saturation on K₄ (2·3 = 6) and excludes K₅. So the **count three is
proved**, given that a bond uses one strand pair. The hypotheses are (i) one strand pair per bond and
(ii) uniform sharing `min(1, 3/d)`. That is a fractional 3-matching at its vertex-uniform point, the
fractional relaxation of the Tait 3-edge-colouring cap the Derived BBN rows already use.

**Counterexample to the stated claim.** The block says *"no nucleon hands out more than three bonds'
worth"*. Production weighs each edge by the **geometric mean** `√(c_u c_v)` (and faces and tetrahedra by
the 3rd and 4th roots). A geometric mean of unequal shares is strictly above the smaller one
(`geomean_gt_left`), so a degree-`d` nucleon with larger-share neighbours hands out more than 3
(`geomean_breaks_budget`). On the production FCC clusters (edges only):

| A | max per-nucleon edge budget | nucleons over 3 | Σ edges, geometric | Σ edges, min |
|---|---|---|---|---|
| 12 | 3.98 | 4 | 17.68 | 15.22 |
| 40 | 3.46 | 16 | 59.07 | 51.53 |
| 100 | 3.53 | 56 | 147.36 | 128.46 |
| 208 | 3.48 | 102 | 309.33 | 283.71 |
| 238 | 3.38 | 116 | 353.29 | 322.58 |

(script: per-vertex sums of `√(c_u c_v)` over `build_fcc_shell_ordering`.)

**What does hold.** `√(ab) ≤ (a+b)/2` (`geomean_le_arith`), so the geometric-mean edges keep the
**global** bound `Σ_e w_e ≤ ½ Σ_v d_v c_v ≤ 3A/2` of the corpus proposition. The `min` rule keeps the
per-nucleon budget on every graph (`min_rule_budget`) and is the pointwise largest symmetric rule that
does (`min_rule_maximal`).

**Restatement (card).** (A, recommended) keep production and restate the claim as the global bound;
(B) move edges, faces, tetrahedra and hinges to the `min` rule, which keeps the per-nucleon budget
(changes production; impact to be reported after the choice, never used to choose).

## 2. W6: one fundamental port per bond

**Literature.** None outside the corpus (audit `2026-12-04-extensive-term-per-contact-shape.md`).

**Test.** With 6 ports per nucleon and `p` ports per bond, `K_A` fits iff `p(A−1) ≤ 6`. Strand pairs
(`p = 2`) stop at A = 4 with exact saturation, which is how the corpus reads ⁴He and excludes A = 5
(`strand_pair_stops_at_four`). W6 (`p = 1`) admits K₅, K₆ and K₇ (`one_port_admits_seven`), so it
contradicts the K₄ saturation of `prop:ckm-web-port-cap-and-mode-sum` and the A = 5 gap reading. W6
and the three-strand cap are two formulations side by side, which the owner's one-formulation rule
(2026-11-27) forbids. **Recommendation: retire W6 to a flagged backup** (card); its row
`binding_w6_fundamental_port` would go with it.

## 3. Linear spectral measure

**Literature.** Hilbert series of quadric hypersurfaces (Stanley, *Combinatorics and Commutative
Algebra*, ch. I); Peter–Weyl for SU(2) and `O_q(SL₂)` (Klimyk–Schmüdgen, *Quantum Groups and Their
Representations*, ch. 4): `O_q(SL₂) = ⊕_n V_n ⊗ V_n*` with `dim = (n+1)²`.

**Proved.** `ℳ₁(x) = (1+x)/(1−x)³ = Σ (n+1)² xⁿ` is the Hilbert series of `k[a,b,c,d]/(ad−bc)`, the
associated graded of `O(SL₂)` in generator degree: `C(n+3,3) − C(n+1,3) = (n+1)²`
(`quadric_cone_hilbert_function`) and `(1−x)⁴ ℳ₁(x) = 1 − x²` (`spectralM1_mul_one_sub_pow_four`). So
the argument `x` weighs **one generator, that is one strand**. `x = q⁻¹` reads "each strand is one
meridian step of holonomy q"; `x = q⁻²` reads "each strand is two steps".

**Tension (no card yet).** `conj:coulomb-cell-fibre-steps` says the nucleon's unknot takes **two**
meridian steps. If one strand's weight were the unknot's step count, the measure would be `q⁻²`, the
quadratic argument. The two conjectures agree only if a generator of `O_q(SL₂)` is half of the closed
unknot (one of the two arcs `V_n ⊗ V_n*`). That is a candidate common derivation for both; it is not
proved here. Neither conjecture is changed.

## 4. Pauli ladder at the Fermi spacing

**Literature.** Fermi gas level density `g(ε_F) = 3A/(2ε_F)` and kinetic symmetry energy `ε_F/3`
(Bohr–Mottelson, *Nuclear Structure* I, §2-1). The empirical `a_sym ≈ 23` MeV is about half kinetic,
half potential (isovector interaction).

**Verdict.** The spacing `8ε_F/(3A)` is exactly one spin-paired level per species at the Fermi-gas
density of states; this part is classical, not a hypothesis. The real hypothesis is the density. The
block says the radius law `R = λ̄_π A^{1/3}` is "the step the corpus Coulomb also takes", but since the
owner's tap on 2026-12-04 the corpus Coulomb uses `c = q₀²`, and production's lattice is the FCC
packing `r₀ = 0.829 λ̄_π`. Three radii are now in use. Values (illustration only, not in any proof):

| radius law | r₀ (fm) | ε_F (MeV) | ε_F/3 |
|---|---|---|---|
| `c = 1` (as stated) | 1.414 | 24.1 | 8.0 |
| `c = q₀²` (Coulomb cell) | 1.742 | 15.9 | 5.3 |
| FCC packing (production lattice) | 1.172 | 35.0 | 11.7 |

**Restatement (card).** Take the Fermi density from the network the ladder corrects, the FCC packing
(recommended, consistency); or the Coulomb cell; or keep `c = 1` and correct the sentence.

## 5. Coulomb cell as two meridian steps

Confirmed by the owner's tap (2026-12-04). Open: the step count. Sibling "Derive the Coulomb radius
and α preformation" finds the needed coefficient runs from `q₀²` (A = 3) toward the FCC value (heavy),
so a single `c` is a light-nucleus statement. Tension with §3 noted. No change.

## 6. Watson–FCC Thomson ground state

**Literature.** Watson (1939) lattice integrals; Joyce, "On the exact evaluation of the face-centred
cubic lattice Green function"; Guttmann, "Lattice Green functions in all dimensions" (2010).
³He–³H: the binding difference 0.764 MeV is mostly Coulomb, with a charge-symmetry-breaking share of
order 0.07 MeV (Nolen–Schiffer anomaly; Nogga et al., Phys. Rev. C 67, 034004 (2003); Machleidt and
Müther, nucl-th/0011057).

**Verdict.** Three clauses of `WatsonFccThomsonBlobCoulombClass` (`I = 4G`, octahedral symmetry of the
nearest neighbours, the 12-neighbour Poisson equation at the origin) are **theorems** about the actual
FCC lattice Green function, not hypotheses; only the ³He pair-energy and d+d identification clauses are
physics. The class should be split so only those two are conjectural. The literature also says the
d+d split is not only the pp Coulomb pair: a CSB share of about a tenth is expected. **Card: split the
class.** Proving the lattice clauses in Lean needs the lattice Green function as a convergent sum, a
larger job (bean to file).

## 7. Uniform-sphere FCC charge (new conjecture block)

**Literature.** Uniform-sphere Coulomb `(3/5)Z(Z−1)e²/R` (Bethe–Bacher 1936); the mean inverse distance
of two independent uniform points in a ball is `6/(5R)` (checked here by Monte Carlo, 1.2005 at 4·10⁶
samples).

**Bug found and fixed.** `collision_and_network_predictions_scorecard.py` gave the one pp pair of ³He
`(3/5) αħc/R`. The law is `Z(Z−1)/2` pairs at `6/(5R)`, so one pair carries `6/5`
(`uniform_sphere_pair_coefficient`, `he3_single_pair_coefficient`). Corrected for both the FCC radius
and the pion-Compton radius. Effect: d+d split at `r₀^FCC` 0.511 → 1.022 MeV (−33.1 % → +33.8 %
against 0.764). The fix follows from the corpus law; it was not chosen by the number.

## 8. α-cluster formation probability one (new conjecture block)

**Literature.** Buck, Merchant and Perez cluster model (S = 1 for even-even emitters); quasi-spin
formation amplitudes (sibling thread, PR #11341).

**Verdict.** `S` is a probability, so `S ≤ 1`, and then `Γ ≤ Γ_WKB` (`width_le_wkb`). The ⁸Be width is
`Γ_exp/Γ_WKB ≈ 7.7`, so **no `S ≤ 1` fits** (`no_preformation_of_width_gt`): the miss refutes the WKB
inputs (touching radius `2·r₀^FCC·4^{1/3}`, barrier, assault rate), not `S`. **Restatement (card):** state
`S_αα = 1` as the upper bound and file the miss against the radius. The radius/preformation sibling
(PR #11341) agrees: the quasi-spin law `S = κ W_p W_n` (κ open) is a refinement inside the bound
(`κ W_p W_n ≤ 1`) that predicts only κ-free ratios, not a rival formulation. The same sibling finds the
FCC packing is the corpus-consistent bulk length, which supports the §4 recommendation.

## 9. Ruled-trace deuteron bond (new conjecture block)

Hypotheses: bond `V(2)^{⊗3}` picked as the cheapest that passes, and the tower unit `E₀`. Since the
owner's tap of 2026-12-04 (15:44Z) U-1 is `m_e/f`, `f = q²(q²−1)/(q⁴+1)`. The two units differ by
`q(q+1)/(q⁴+1)` (`tower_unit_over_U1`), so the row is stale until re-run on U-1. Re-running follows the
tap; it is not a new choice.

## 10. Colour-fidelity bond premise (new conjecture block)

Under the premise the binding is piece-local, `B(A) = (A−1)b`, so `B₃/B₂ = 2` and `B₄/B₂ = 3` at every
truncation (`ColourFidelityBondPremise.ratios`), against about 3.8 and 12.7 measured, and no pairwise
sum can reach light-nuclear binding (`QOU.MassTheory.AmeBindingNotPairwise`). **Refuted as a light
binding model.** Card: keep the provisional row, or move it to a flagged backup (recommended).

## Files

- Lean: `QOU/Nuclear/NuclearBindingConjectures.lean`.
- New blocks: `observations/{uniform-sphere-fcc-charge, alpha-preformation-unity, ruled-trace-deuteron-bond, colour-fidelity-bond-premise}.{ts,md,jsonld}`, listed in `observations.ts`.
- `computations/scorecard_epistemic_status.py`: the four NOT_YET rows now name their conjectures.
- `computations/obs/collision_and_network_predictions_scorecard.py`: 6/5 fix; witness and `ACCURACY.md` regenerated.

## Addendum, 2026-12-04 afternoon: owner taps applied and follow-ups

**Taps applied (owner cards, 16:43–16:46Z).**
- *Retire W6 to a backup*: block retitled as a backup with the K₅–K₇ reason; row `binding_w6_fundamental_port`
  is Unclassified and labelled "backup, not scored".
- *FCC packing of the network* (Pauli density): `pauli_ladder_conditional.py` now uses `r₀^FCC`.
  ε_F = 35.03 MeV, a_kin = 11.68 MeV. Binding mean 33.6 % → 35.3 % (production 30.4 %, same scale);
  composite Q_β median 62.2 % → 47.1 %, exothermic 771 → 939 of 1009. Stays Conditional.
  The FCC-vs-Coulomb-cell tension is tracked as bean `qou-fcct`.
- *Split the class* (Watson): `FccLatticeGreen` carries the three lattice facts;
  `WatsonFccThomsonBlobCoulombClass` extends it and only its two physics fields are conjectural.
  Both Lean files re-checked lean-direct, exit 0.
- *Restate as the bound S ≤ 1*: `AlphaPreformationUnity` now has `0 ≤ S ≤ 1`; theorem `width_le`.
  The quasi-spin rule is a refinement inside the bound (sibling #11341 agrees).
- *Add it as a Conditional row* (min rule): new conjecture `conj:per-nucleon-port-budget`, Lean class
  `PerNucleonPortBudget` with theorem `budget`, row `binding_min_port_budget` (mean 44.18 %, median
  44.80 %; production on the same Coulomb 30.76 %). Admitted under the new KG rule
  `req:math-sci-discipline#conditional-admission` (folio-assistant-sci PR #271).

**Min-rule probe** (preregistered in `computations/probes/strong_deficit_port_cap/PREREGISTRATION.md`):
strong part −18 % at ¹⁶O, −13 % at ⁵⁶Fe, −10 % at ²⁰⁸Pb, ⁴He unchanged. Prediction (8–14 %, more at small A)
held in direction; ¹⁶O fell more than predicted.

**Po-212/214 quartet factor `1 + [2]_q/3 = 1.670`** (owner review, 16:42Z): matches only the miss; not adopted.
One number against one shared offset (the ²¹⁰Po denominator); the independent ratio ²¹⁴Po/²¹²Po is
1.60 vs 1.62 (1.2 %, not 0.3 %). The power is not fixed (amplitude vs probability: 1.67 vs 2.79). No
proposition links the 2→3 bipyramid stiffening to p–n pairing. The effect itself is in the literature
(Andreyev et al., PRL 110, 242502 (2013)). Out-of-sample test card open (Rn, Ra, Th at N = 126 → 128).
Also noted: the review's c(A) interpolation gives 1.108 at A = 3, not its anchor q₀².

**Colour fidelity without premise P** (owner, 16:48Z: P is a bad assumption; binding comes from knot
operators that depend on topology; see the knot convolution operator and the q-ILP). Under
`KnotConvolutionOperator.act_comp` a connected sum multiplies block scalars, so P is the tower of a
connected sum of bond pieces. Step 1 (preregistered, `computations/probes/mtower_closed_web/`): the tower on
the whole cluster word. Step 2: the link topology chosen by the q-ILP (PR #11348).

**Step 1 result** (`computations/probes/mtower_closed_web/closed-web.witness.json`, truncation K = 6; a K = 8 run
finished A = 3 but ran out of memory at A = 4, about 5.3 GB already at K = 6):

| | P (piece-local) | whole chain word, K = 6 | K = 8 | AME |
|---|---|---|---|---|
| B₃/B₂ | 2 | 2.586 | 2.480 | 3.81 |
| B₄/B₂ | 3 | 4.258 | — | 12.72 |

Dropping the factorisation moves both ratios up, as predicted. B₄/B₂ falls inside the preregistered window
[2, 4.5]. B₃/B₂ lands on the edge of [1.5, 2.5]: inside at K = 8, just outside at K = 6, so it is not
converged in K. The chain stays far from ⁴He (4.3 against 12.7). As preregistered, reaching it needs closed
loops (step 2: q-ILP topology). Nothing is wired.

## Addendum: closed-web step 2, topology over the q-ILP (preregistered, 585054ccc)

Probe `computations/probes/mtower_closed_web/closed_web_qilp_probe.py`, aggregate witness
`closed-web-qilp.witness.json`, K = 6. States: the path bond graph plus every subset of the K_A loop edges, loop
bonds as Birman–Ko–Lee band words on the strand triple (i, j, j+1) (reduces to `bond(i)` on the path, checked).

| A | loop edges | crossings | B_A/B₂ |
|---|---|---|---|
| 3 | none (path) | 30 | 2.586 |
| 3 | (0,2) = K₃ | 42 | 2.650 |
| 4 | none (path) | 42 | 4.258 |
| 4 | one loop edge | 54–60 | 4.215–4.289 |
| 4 | two loop edges | 66–72 | 4.228–4.298 |
| 4 | all three = K₄ | 84 | 4.249 |

AME: 3.81, 12.72. Piece-local P: 2, 3.

Preregistered checks:
1. R1 (q-ILP, fewest crossings) picks the path at A = 3 and 4, reproducing step 1 exactly. **Held.**
2. Loops add binding. **Failed.** Closing loops moves B_A by at most 2.5 % (A = 3) and 1 % (A = 4), in both
   directions; K₄ is not above the path.
3. Windows K₃ ∈ [2.6, 4.5]: 2.650, held (at the edge). K₄ ∈ [4.5, 9]: 4.249, **failed**.
4. R3 (Z(q₀) average, weight 1, labelled probe): 2.600 and 4.261, at the path. Held; the path carries 78 % and
   52 % of Z(q₀).

R2 (energy pick) is not well defined at K = 6: every B_A changes sign with K (positive for K ≤ 2, negative from
K = 4), so "largest binding" depends on the truncation. Its formal pick at K = 6 is the (0,3) web, ratio 4.215.

Reading. At K ≤ 6 the colour-fidelity tower does not see the bond topology: every web on four nucleons gives
B₄/B₂ = 4.25 ± 0.04, a third of AME. The departure from P (2 → 2.59, 3 → 4.26) comes from evaluating the whole
word, not from loops. So the q-ILP cannot select a saturated web through this functional at this truncation;
the topology dependence the owner points to (shell saturation) has to enter through another operator, or at
higher K (K = 8 at A = 4 exceeds this container's memory). Nothing wired; the colour-fidelity row stays as is.

## Addendum: two card outcomes (2026-12-04, ~18:30Z)

- Owner tap "Keep tapped forms, bin the others": the four duplicate classes of
  `QOU/Observations/ConditionalRowConjectures.lean` (`RuledTraceBond`, `ColourFidelityBondPremise`,
  `UniformSphereFccCharge`, `AlphaPreformationUnity`) went to the Recycle Bin (fsh-guts
  `retired-lean/observations/`, commit 57cbe57e90b); the file keeps `SeifertIsGramJacobian`.
- Colour-fidelity row to a flagged backup (card recommended option, taken on the standing rule): the row is now
  Unclassified, labelled backup, and out of the conjecture map. Reason: P forces 2 and 3 (proved), and neither the
  whole word nor any closed web through K₄ comes near 3.81 and 12.72 at K = 6.

## Addendum: the webs under the centre average E_Z (exploratory, not preregistered)

Coordinator suggestion, after PR 11420 put E_Z (conditional expectation onto the centre) into the mass-tower chart.
Probe option `QOU_MTOWER_CHART=centre`; states `states/state-centre-K*.json`.

- K = 6, all 11 webs: B₂ changes sign between K = 5 and 6 (0.024 → −0.073), so every ratio at K ≤ 6 is a ratio
  to a near-zero denominator (B₄/B₂ "12.2" at K = 6 is this artefact, not a match). Not usable.
- E_Z does see topology: at fixed K the A = 4 webs spread widely (K = 3: B₄/B₂ from 0.17 to 1.49).
- Higher K (A ≤ 3): B₂ = −0.200 (K = 12, last step 0.003); B₃(path) = −0.665, B₃(K₃) = −0.909 (K = 10, last step
  0.02). All negative: the whole cluster word is **anti-bound** under E_Z. Ratios at K = 10: B₃/B₂ = 3.49 (path),
  4.77 (K₃); AME 3.81. Not adopted: the sign is wrong, and neither web is picked by the q-ILP on anything but
  crossings (which picks the path).
- A = 4 at K = 8 runs out of memory (15 GB) even alone under E_Z; the channel-trace route stores d_J² entries per
  channel, which at n = 6 is no smaller than the doubled word.

### K = 8 at A = 4 under E_Z (out-of-memory fixed)

The K = 8 out-of-memory came from the engine's `_ops`, which builds dense d×d letter matrices for every channel
and both signs (about 7×10⁸ arb balls at n = 6, k = 8) before sparsifying them. The probe now builds the sparse
letters straight from the path labels (`_sparse_direct`, checked equal to the engine at k = 3, n = 5) and updates the
running product in place. A = 4 at K = 8 then runs in 10 min (path) and 30 min (K₄) at 128-bit arb; the K₄ run
repeated at 192 bits agrees to 12 digits, and both agree with the 360-bit K = 6 run to 10 digits.

| K | B₂ | B₃/B₂ path | B₃/B₂ K₃ | B₄/B₂ path | B₄/B₂ K₄ |
|---|---|---|---|---|---|
| 6 | −0.073 | 5.95 | 9.31 | 12.21 | 15.73 |
| 7 | −0.129 | 4.23 | 6.13 | 8.21 | 10.28 |
| 8 | −0.161 | 3.77 | 5.28 | 7.14 | 8.79 |

AME 3.81, 12.72. Every B is negative (anti-bound), and the ratios are still falling with K because B₂ has not
converged (B₂ = −0.200 at K = 12). The momentary closeness of B₃/B₂(path) = 3.77 at K = 8 to 3.81 is not a
result. Under E_Z the closed web K₄ binds less than the path at every K (more negative B): loops cost, they do
not saturate. Nothing wired.
