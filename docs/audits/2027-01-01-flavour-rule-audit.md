# The old rule "down-down is the inverse crossing": what depends on it

Bean `qou-flv1`. Nothing in the book or in ACCURACY.md is changed by this audit.
The proposed changes are in [the plan](2027-01-01-flavour-rule-plan.md), the pages in [the page list](2027-01-01-flavour-rule-pages.md).

**Old rule** (`def:typed-crossing-operator`). With `h = q − q⁻¹`: up-up `σ`, down-down `σ⁻¹ = σ − h`, mixed `σ − h/2`. The same rule is used for proton and neutron pairs.

**Ruled reading.** Up and down both carry positive crossings and differ in the weight of the strand (owner, 2026-12-03, `docs/coordination/owner-rulings.md`, "two chirality markers", which says it supersedes up = `σ`, down = `σ⁻¹`; now `def:nuclear-isospin`). The other half of that ruling, that crossing orientation marks the antiparticle, was replaced on 2026-12-05 (*"Route A: weights flip"*: "the strand-weight half stands"). Today the antiparticle is the dual process, and in the same universe the mirror word is not the antiparticle (`def:antiparticle`). Nothing below uses the replaced half. Owner, by card, 2027-01-01, on the pages and numbers that still use the old rule: *"A Follow my ruling (Recommended)"*.

## Result

1. The two rules are not equivalent. Under the old rule up-up and down-down differ by the number `h`. Under the ruled reading they are equal.
2. The ruling fixes the like pairs. For a **mixed** pair there are two readings, and both are computed here:
   - **S, same letter:** every pair crosses by `σ`. Then every proton-neutron difference made by these letters is exactly 0.
   - **M, average kept:** like pairs `σ`, mixed pairs `σ − h/2`. Then some differences are 0 and others are not.
3. **Proton-neutron pairs: M applies.** The ruling of 2026-12-07 (*"Braid plus trace average"*) is about "each pn pair in the atom", and 2026-12-15 says *"that row's trace-average rule stands"*.
   **Up-down quark pairs: open.** No ruling gives them the average. The row of 2026-12-15 mentions "the averaged nucleon letters" only while it describes the atom word. Against the average: up and down "both carry positive crossings" (2026-12-03), and named choice N71 gives `F` the crossing direction of `W` (2027-01-01). Read literally, that is S. It is a question for the owner, in the plan.
4. The theorems on given letters stay true. No Lean statement becomes false; some names and docstrings do.
5. Not affected under either reading: `m_n`, `Δm_np` and `Q_β(n)` as scored in ACCURACY.md (the weight split 0.3254 MeV and pathway A1), the production binding with like and unlike letters, and the trace ratios 2.944 and 5.775.

**Corrections.** My first report (message of 2027-01-01, about 20:40Z) said that all these differences become 0. That is true only under S. The first version of this audit said that M applies to every mixed pair, and that an inverse crossing marks the antiparticle; the independent check of 2027-01-02 found both wrong.

## How to check

| Claim | Command (from the repository root) |
|---|---|
| all numbers below, old values reproduced first | `python3 computations/audits/flavour_rule_recompute_audit.py` (about 1 minute; `--section algebra`, `nucleon`, `chain`, `beta`, `typed` for one part) |
| the page list is complete for the three searches | `python3 computations/audits/flavour_rule_page_scan.py` |

The first script uses exact rational functions of `q` and 70-digit arithmetic, and stops if a published value is not reproduced. It was not preregistered: it recomputes printed values and tests no hypothesis against measurement.

## 1. Why the rules differ (`--section algebra`)

- With `t = +½` for up and `−½` for down, the old letter is `(σ − h/2) + (h/2)(t₁ + t₂)`. It adds a number that depends on flavour. A Hecke crossing on the flavour strand `F` cannot do that: on `F ⊗ F` it has the same entry `p` on up-up and on down-down.
- The mirror image does not repair it. Mirror together with up ↔ down preserves the old rule, but the mirror turns the time `T` of a process into `T⁻¹` (`def:antiparticle`). It is not an exchange of flavour.
- On `F ⊗ F` the crossing has eigenvalue `p` on up-up, down-down and the symmetric mixed state, and `−p⁻¹` on the antisymmetric mixed state. So flavour still matters, through symmetric against antisymmetric, not through up against down.
- Under S, what separates up from down is the pivot `K`, by `q²`. The scored `Q_β(n)` uses exactly this.

## 2. Numbers

S and M are defined in the result. `p = q` is used for sizes: named choice N71 takes `F` coherent with the colour `W` (owner, 2027-01-01, 21:58Z), which gives `F` the `q` of the model. The zeros under S do not use it. No reading is preferred because of an error; the errors are printed because ACCURACY.md prints them.

**What a difference under M means.** Exchanging up and down everywhere changes nothing under M. But the page words are `[u,u,d]` and `[u,d,d]`, and the exchange turns `[u,u,d]` into `[d,d,u]`. What is left is the place of the like pair in the word. For the word without its last two letters, the trace under M depends on the order in which the quarks are listed:

| Order | `[u,u,d]` | `[u,d,u]` | `[d,d,u]` | `[d,u,d]` | `[u,d,d]` | `[d,u,u]` |
|---|---|---|---|---|---|---|
| Trace, M | 0.5444 | 0.5444 | 0.5444 | 0.5444 | 0.6263 | 0.6263 |
| Trace, S | 0.6912 | 0.6912 | 0.6912 | 0.6912 | 0.6912 | 0.6912 |

A neutron written `[d,d,u]` has the proton's element. So under M the difference between the nucleon words is a property of the chosen order, not of the two particles. In the β baselines it comes from the number and the places of the mixed pairs: in ³H and ³He two of the three pairs are mixed in both, and only their places differ.

**Which column holds.** Proton-neutron pairs keep the average in every case. What is open is the up-down quark pair: answer A (`σ`) or answer B (the average), question 1 of the plan.

| Rows | If A | If B |
|---|---|---|
| β baselines, census, bond asymmetry (nucleon pairs only) | M | M |
| `Q_α`, chain only (the quark letters cancel) | M | M |
| `Q_α`, mixed (the proton-neutron letter cancels) | S | M |
| single wrap, fifteen crossings, nucleon words, typed nuclei (quark letters only) | S | M |
| `B_sym_1d` ²H, ³H, ³He, ⁴He, MeV (both kinds) | 0.446, 1.236, 1.236, 2.027 | M |
| chain `δB_α`, MeV (both kinds) | −26.27 | M |

The values in the column "If A" are printed by `--section chain` as "quarks sigma, pn averaged".

### In ACCURACY.md

| Row | Old | S | M | Section |
|---|---|---|---|---|
| β baseline ³H, MeV | 0.03675 | 0 | 0.01726 | `beta` |
| ¹⁴C | 0.14379 | 0 | 0.02155 | |
| ⁶⁰Co | 0.08553 | 0 | 0.12897 | |
| ⁹⁰Sr | 0.05482 | 0 | 0.15896 | |
| ¹³⁷Cs | 0.15314 | 0 | 0.36693 | |
| ²¹⁰Bi | 0.52314 | 0 | 0.73693 | |
| `Q_α`, chain only: median `Q`, MeV | −2.697 | −1.834 | −1.134 | `chain` |
| same: median, mean error, % | 157.3, 193.3 | 139.0, 163.4 | 124.1, 139.2 | |
| `Q_α`, mixed: median `Q`, MeV | 19.79 | 26.17 | 23.29 | |
| same, median error for `57 ≤ A ≤ 150`, `A ≥ 151`, all, % | 1043.2, 265.7, 320.3 | 1411.5, 383.5, 455.7 | 1245.2, 330.3, 394.6 | |
| same, mean error, % | 1265.2, 445.7, 584.5 | 1705.0, 621.5, 805.0 | 1506.5, 542.1, 705.4 | |
| chain `δB_α`, MeV | −21.46 | −26.97 | −23.39 | |
| diagnostic F10o, "neutron heavier", `Δ_D` | 0.1617 | 0 (one word for both) | not computed | |

The six baselines use the retired readout (fault b). With the current readout, M gives 0.02197, 0.06365, 0.01868, 0.26933, 0.47731, 0.62656.

### On pages and in witnesses

| Quantity | Old | S | M |
|---|---|---|---|
| single-wrap `Q_β(n)` (`prop:neutron-qvalue-symbolic`), tower and order-zero scale, MeV | 0.4491, 0.4447 | 0 | 0 |
| fifteen-crossing difference: coordinate sum, trace (order zero), augmentation, MeV | 1.4285, 0.9294, 1.6545 | 0 | 0.0962, 0.3431, 0 |
| trace of the proton word, neutron word | 0.629328, 0.475134 | 0.807031 both | 0.629328, 0.712928 |
| same without the last two letters | 0.5444, 0.4153 | 0.6912 both | 0.5444, 0.6263 |
| census, ³H and ⁴He interface product | 0.247298, 0.151516 | 0.375387, 0.229995 | the same as S (no mixed letter) |
| `B_sym_1d`: ²H, ³H, ³He, ⁴He, MeV | 2.071, 5.514, 3.396, 6.839 | −0.254, 0.537, 0.537, 1.327 | 1.885, 3.580, 3.210, 4.905 |
| bond asymmetry `L_nn/L_pp − 1` | 85.2 % (the page prints about 78 %) | 0 | 0 |
| typed ²H, bound/free trace ratio | 1.00061 | 1.00148 | 1.00039 |
| typed ³H, over; under | 1.00186; 1.00189 | 1.00448; 1.00450 | 1.00121; 1.00123 |
| typed ³He, over; under | 1.00232; 1.00234 | 1.00448; 1.00450 | 1.00188; 1.00190 |
| `L_β = ħc/Q_β`, the "width length" of `prop:calibration-lengths` | a length | does not exist (`Q_β = 0`) | exists with another `Q_β` |

Under M the word `[u,d,d]` has the larger trace, so the sentence "the down quark carries less weight" has no support in either column. The typed light nuclei stay unbound (ratio above 1) in all three columns. The ⁴He cells with typed letters were not recomputed.

## 3. Limits named in the first report, now closed

- **Pathway A1** (`computations/standard_model/np_two_sector_pathway_a_probe.py`): reads CODATA, `q₀`, `vol(4₁)` and the `α` form. No crossing letter. Not affected.
- **Trace ratios 2.944 and 5.775**: `scripts/generate-accuracy-scorecard.py` takes only rows with `nucleon_cell == "bare_gg_V3"`, which have no flavour letters. Not affected. The `typed_uud_udd` rows beside them are affected (table above).
- **The 15 witnesses without a known producer**: 13 name the script without its folder. All producers are found; none names a typed letter or imports a letter module directly. Their own upstream witnesses were not traced further.

## 4. Pages

The list has 325 pages, found by wording, by number, or by link (updated 2027-01-02 at main `5364a316f4`, after pages had moved and left):
71 in class (i), a theorem on given letters with a wrong reading sentence; 126 in class (ii), the content is the difference itself; 128 in class (iii), nothing to change.
I read 101 of them in full, the strongest candidates. The others I sorted from their opening and the passages that matched, so a class there can be wrong; each page is read in full before its batch.

**Not in the list: the partner knots.** At least nine more pages give an up quark the trefoil and a down quark its mirror as "lepton partner", for example `strangelet-witten-stability` and `lepton-meson-torus-knot-dictionary`. By the same ruling up and down differ in the weight and not in the crossings, so this reading needs the same look. It has its own numbers (Jones values), and it is not sorted here.

Texts and numbers quoted in this audit were read at main `768ec7cac1`, 2027-01-01.

Ten pages already follow the ruling and contradict the old rule, for example `up-quark-properties` ("every quark carries positive crossings"). `prop:colour-factor-nucleon-blind` already proves that proton and neutron differ only by the pivot.

## 5. Faults found that are not the flavour rule

| | Fault | Evidence |
|---|---|---|
| a | `prop:neutron-qvalue-symbolic` states the trace, 0.4491 MeV. The code citing it (`derived_masses.q_beta_predicted_mev`, `derive_m_baryon_volume_form`) and `prop:q-beta-over-e0-classical-vanishing` use the coordinate sum `m_e(q+1)(1+2q−q²)/(2q³)` = 0.78365 MeV | `--section nucleon`, "fault a" |
| b | The six β baselines in ACCURACY.md use the readout `first_column_RETIRED`. The current readout gives 0.04553, 0.30174, 0.16081, 0.08928, 0.29727, 0.44652 MeV, which `rem:spectral-decomposition-qvalue-interpretation` already prints. The book contradicts itself | `--section beta` |
| f | `categorical-neutron-properties` gives two traces for one element, 0.4083 and 0.415. The first multiplies the three flavour letters in the order 0, 1, 0, the second in the order 0, 0, 1 of the definition | `--section nucleon` gives 0.4153 |
| g | `per-block-hopf-jones-absorption-pattern` and `phi-d-syt-count-conjecture` use a `(2,1)` difference computed without the confinement core. `chi-per-irrep-cyclotomic-closed-forms` has the one with the core, which has an extra non-cyclotomic factor. So "all three match" is not true of the present words | symbolic recomputation in `H₃(q)` |
| h | `calibration-inputs` still says "6 benchmarks at 4.4 % MAE" and `mass-formula-validation` "MAE is 4.4 % across all benchmarks"; the β baselines miss by far more | ACCURACY.md |

The open questions are in the plan.

## 6. Literature

The point used here is standard. For a Hecke braiding on a module, `R(v ⊗ v) = q (v ⊗ v)` for every basis vector `v`, so two equal flavours cross alike: [Jimbo, *Lett. Math. Phys.* 11 (1986) 247](https://doi.org/10.1007/BF00400222). Charge symmetry of nuclear forces, the exchange of all up and down quarks, is the corresponding physical statement: [Miller, Opper, Stephenson, *Annu. Rev. Nucl. Part. Sci.* 56 (2006) 253](https://arxiv.org/abs/nucl-ex/0602021). I checked the bibliographic data and abstracts, not the full texts.

Corpus: the 2026-12-03 ruling; `gg_production_bond_probe.py`, which already called the nn/pp asymmetry an artefact of the letters; `prop:colour-factor-nucleon-blind`; `docs/audits/2026-12-14-n26-invariant-rework-plan.md`, which noticed the 0.4083.
