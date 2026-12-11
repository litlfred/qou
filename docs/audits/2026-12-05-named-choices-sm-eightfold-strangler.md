# Strangling the named-choice register, the SM table and the eightfold table (2026-12-05)

Owner, 2026-12-05 09:39Z: *"also one sibgling strangulate N1-N29 table, SM and 80fold"*, then 09:40Z: *"and strangel 8-fold and SM"*.

**Reading taken.** "Strangle" means every input of each table is one of: **Derived** (with its proof pointer), a **named choice** with an N-ID in the register, a **Conditional** row tied to a named conjecture or Lean class, a **calibration**, or **Open**. Nothing may be assumed without a name. "SM" is the 26-parameter table (`introduction/intro-sm-26-parameters.md`). "8-fold" is the eightfold-status table (`introduction/intro-eightfold-status.md`). This note inventories all three against `main` at `0a74aa44e` and against the open PRs. It changes no content; every edit it proposes is listed in §5 with whether it needs the owner's tap.

## 1. The register (`intro-named-choices.md`)

21 active choices on `main`. N31 and N32 are not on `main`: they live only in open PR #11489. "Tap" means the change touches an axiom, a core definition or a master parameter, so the owner decides.

| ID | Group | State on main | Open work (thread / PR / bean) | Tap needed |
|---|---|---|---|---|
| N29 | Orientation | named choice (root ζ of the Reeb step) | none | — |
| N1 | Neutral words | named choice (four-term photon) | none | — |
| N2 | Neutral words | named choice (term-by-term neutrality) | none | — |
| N3 | Neutral words | named choice (Borromean selection rule) | pure-braid rule would derive it from "pairwise lk = 0" (outside swarm, item 3); Borromean vs positive crossings settled by Route A in #11720 | yes (core word) |
| N5 | Lepton words | named choice (ladder T(2,2g)); absorbs N6, N7 | #11313 proves the S₅ test passes exactly g = 1, 2, 3 (Conditional on `EquivariantGenerationBridge`) | no for #11313 |
| N8 | Lepton words | named choice (neutrino = unknot) | pure-braid rule, n = 1 | yes |
| N9 | Quarks | named choice (quark = unknot strand with a weight of V); absorbs N10 | #11720 Route A: antiparticle = dual weights, owner picked 08:41Z; #11730 shared u/d words | Route A already tapped |
| N4 | Quarks | named choice (nucleon quark typing) | none | — |
| N11 | Quarks | named choice (two-nucleon bond) | γγ word redo per nucleus (#7876, see the 2026-11-15 rescope) | — |
| N26 | Quarks | named choice (components = constituents, fewest crossings) | **wording too weak**: fewest crossings does not pick T(2,6) for the tau, nor Borromean for 3 strands (closure audit 2026-12-04 §tensions). Candidate fix = pure-braid constituent principle. Owner card is open in the outside swarm (item 3 of their list) | **yes** |
| N13 | States | named choice (centre state is Markov) | none | — |
| N15 | Electroweak | named choice (scale 1/dim V₁) | none | — |
| N12 | Electroweak | named choice (W, Z, Higgs torus links) | #11308 electroweak gap map | — |
| N30 | States | named choice (colour factor on the singlet channel) | **rests on Λ³W ≅ 1, i.e. a rank-3 W, which the register does not name** (see §4) | — |
| N33 | States | named choice (β functional = per-state sector difference) | #11700 moves the scored rows (stacked, "do not merge"); owner tapped per-state 01:43Z and "Merge all three" 08:30Z | tapped; merge thread |
| N17 | Mass tower | named choice (slot-level additivity) | #11733 proves the logarithm is forced; waits on the tap "Reword N17 (log derived)" | **yes** |
| N18 | Mass tower | named choice (piece-locality) | none | — |
| N20 | Mass tower | named choice (positivity of slot product) | none | — |
| N24 | Mass tower | named choice (vacuum form) | none | — |
| N25 | Mass tower | named choice (fugacity = fidelity) | none | — |
| N28 | Gravity | named choice (Palatini identification) | none | — |
| N31 | — | **not on main** (annular label, #11489) | #11489, Carl's tap 20:22Z | numbering gap until merged |
| N32 | — | **not on main** (antiparticle readout at 1/q, #11489) | #11489; overlaps Route A of #11720 (both say how an antiparticle is read) | reconcile before merge |
| N6, N7, N10, N14, N16, N19, N21, N22, N23, N27 | Retired | merged or derived, each with its pointer | none | — |

Every active row carries a block link and a "rests on" column; no retired row is missing its reason. The register itself is strangled except for N26 (wording) and the unnamed rank-3 W.

## 2. The SM table (`intro-sm-26-parameters.md`)

Each status cell checked for a pointer.

| Sector | Status cells | Pointer present? | Gap |
|---|---|---|---|
| Charged leptons | m_e calibration; m_τ/m_e derived; m_μ/m_e conditional | yes (Koide trace, pin status) | the muon word is written `σ₀⁴σ₁⁻¹`; its closure is T(2,4) plus a stabilisation, consistent with N5, but the table does not cite N5 |
| Quarks | 2 calibrations; m_K/m_π **selected**; Δm_np conditional; c, b, t open | partly | **"selected (3,4) pair" has no N-ID and no conjecture.** A selected cell is a choice made against the target value; under the no-fitting rule it must be named (as a choice) or relabelled. Top row: #11730 notes `det_missing_top`; restoring the top row is an open owner card (outside swarm item 2) |
| Neutrinos | derived at leading order (unknot, Vol 0); splittings open | yes | rests on N8, not cited |
| CKM, PMNS | open | n/a | — |
| Gauge couplings | α_EM conditional; sin²θ_W(0) = 3/8 derived; α_s open | yes | sin²θ_W = 3/8 is derived *given one neutral lepton exists*, i.e. given N8; not cited |
| v_weak, m_H | conditional; open | yes (electroweak triplet conj.) | rests on N12, N15; not cited |
| θ_QCD | conditional; bound open | partly | #11305 proves the singlet framing phase is 1, so θ = 0 given Λ³W ≅ 1; that would move the reality cell from Conditional on CP-evenness to Derived given the rank-3 W |

## 3. The eightfold table (`intro-eightfold-status.md`)

The table's own right-hand column lists assumed inputs. None of them has an N-ID.

| Row | Assumed input stated in the table | In the register? | Literature |
|---|---|---|---|
| Hypercharge, sin²θ_W(0) | existence of one neutral lepton | implicitly N8 | Georgi–Glashow 1974 (sin²θ_W = 3/8 at unification) |
| Pair wedge Λ²**5** | (a) **5** = C ⊕ V as the starting module; (b) Fermi antisymmetry on matter pairs | **no** | Georgi–Glashow SU(5): **5̄ ⊕ 10**, 10 = Λ²**5** |
| Even-strand generation | selection of even over odd strand parity | **no** | Baez–Huerta 2010 (`baez-huerta2010`): Λ^even ℂ⁵ = the 16 of Spin(10) |
| Gen-1 state separation | Georgi–Glashow slot map, given by definition | **no** | standard SU(5) assignment |
| Multiplets, GMO | rank-3 flavour module W | **no in the register**, but owner-ruled as an axiom datum (qou-j3w6 option A, 2026-11-27); used by N30, #11305, #11307 | Gell-Mann 1961, Ne'eman 1961 |
| Generation windings | essential Seifert boundary; odd windings n ∈ {3, 5, 7} | **no** | — |

**Tension found.** The eightfold row picks *odd* windings T(2,n), n ∈ {3,5,7}, for the three generations. N5 (owner-ruled) uses the *even* ladder T(2,2g), g = 1, 2, 3, and #11313 proves the S₅ test on the even ladder. The odd-winding row predates the N5 ruling. Either the row is relabelled as superseded by N5, or its two readings are stated side by side. This is a content change, so it needs the owner.

## 4. Hidden assumptions, in one list

These are adopted somewhere in the corpus but have no N-ID. **Adopted 2026-12-05 09:47Z** (owner card, option A): all seven registered under these IDs, and the odd-winding row marked superseded by N5.

| Proposed | Assumption | Where it is used | Status today |
|---|---|---|---|
| N34 | rank-3 flavour module W with Λ³W ≅ 1 | N30, eightfold multiplets, #11305, #11307 | owner-ruled axiom datum, not in register |
| N35 | starting module **5** = C ⊕ V | eightfold pair-wedge row | assumed |
| N36 | Fermi antisymmetry on matter pairs | eightfold pair-wedge row | assumed |
| N37 | even strand-count parity for a generation | eightfold generation row | assumed |
| N38 | Georgi–Glashow slot map | eightfold gen-1 row | by definition |
| N39 | essential Seifert boundary on Σ₄ | eightfold windings row | premise; and conflicts with N5 (§3) |
| N40 | the (3,4) pair for m_K/m_π | SM quark row | "selected" |

## 5. Proposed edits

| # | Edit | Tap? |
|---|---|---|
| E1 | Add a "named choices" pointer column (or inline N-IDs) to the SM and eightfold tables: N5, N8, N12, N15, N34+ | no once N34+ exist; the cite of existing IDs is corpus-derived |
| E2 | Register N34 (rank-3 W) in the register, citing the 2026-11-27 ruling | yes (register count) |
| E3 | Register N35–N38 as named choices, or keep them in the eightfold table marked *Assumed* with a sentence saying they are outside the register | yes |
| E4 | Relabel the odd-winding row as superseded by N5, or state both readings | yes |
| E5 | m_K/m_π: register the (3,4) pair as N40, or relabel the cell | yes |
| E6 | θ_QCD reality cell: Derived given N34, once #11305 merges | no (follows a proved theorem) |
| E7 | N26: adopt the pure-braid constituent principle or reword | yes; outside swarm holds the card |
| E8 | N31/N32: reconcile #11489's N32 with #11720 Route A before either merges | coordination |

Nothing above changes a number, q₀ or a Lean statement.

## 6. Tracing up to the axioms (owner, 09:48Z: "see which of these you can make dependent on others... all should be upstream from category theory/axioms. keep tracing up")

**The roots.** The axioms are the fields of the core structure: a braided balanced `R`-linear category with fundamental object `V`, exterior square `Λ²V ≅ 𝟙` with an antisymmetric crossing scalar (`exteriorSquare_antisym`, `QOU/Core/CategoricalFoundations.lean`), extended by the flavour object `W` with `Λ³W ≅ 𝟙`, crossing scalar `c ≠ 1` (`exteriorCube_antisym₁/₂`, `flavourBraid_regular`) and `Hom(𝟙, W ⊗ W) = 0` (`QOU/Core/FlavouredQuantumObservableUniverse.lean`, owner ruling 2026-11-27). Derived from those so far: rank `V` = 2 (unitarity), twist `θ_V = ±q` and the Drinfeld–Jimbo root `c²t = 1` (`QOU/Core/ExteriorAntisymmetryDerivation.lean`), the Markov parameter (N13). **Not derived:** the Hecke relation on all of `V ⊗ V` (bean `qou-x09d`); it is the gap under N36.

**Closures applied in this PR (corpus-derived, no tap):**

| Row | Change | Corpus artifact that decides it |
|---|---|---|
| N38 | **Retired as derived** given N8, N35, N37. The four slot charges are distinct, so the slot map is forced. | `prop:slot-from-even-shape`, Lean `QOU.EightfoldWay.SlotFromEvenShape.slot_forced` |
| N36 | **Narrowed.** The volume forms already lie in an antisymmetric channel by axiom; the choice is only that every matter pair uses that channel. | `prop:hecke-sign-channel-is-fermi` (scope paragraph), axiom fields above |
| N37 | **Narrowed**, now rests on N36. The odd part is the charge conjugate of the even part (complementation, proved); the choice is only which half is matter, the helicity sign. | `prop:even-strand-generation` item 2 and scope |

Register: 28 → 27 active.

**Upstream chain for each active row.** "Axiom" means a field of the core or flavoured structure. "Choice" means it is still adopted.

| Row | Rests on | Route to derive it, or why it stays |
|---|---|---|
| N29 | axioms (grading) | the root ζ is a choice of one root of unity; nothing upstream picks it |
| N1, N2 | axioms | photon = the neutral four-term word; no route found |
| N3 | N1, N2 | pure-braid rule: Borromean = shortest pure 3-braid with pairwise lk = 0 (closure audit 2026-12-04); needs pairwise lk = 0 from N2. **Owner card open (outside swarm, item 3)** |
| N5 | N29 | pure-braid rule with "lepton = two constituents, generation = lk" gives T(2,2g); open tension: what are the two constituents |
| N8 | — | pure-braid rule, n = 1 gives the unknot |
| N9 | N3, N8, N29 | rank two derived; Route A (#11720) fixes the antiparticle map; the "positive crossings" clause conflicts with the Borromean word, settled by Route A |
| N4, N11, N26 | N9 | N26 to be replaced by the pure-braid rule, which would absorb N8 and (given N2) N3 |
| N13 | axioms | Markov z derived given rank two; the Markov-compatibility of the centre state stays a choice |
| N12, N15 | — | no upstream route found; `conj:electroweak-higgs-torus-link-triplet` lists four unfixed choices in its scope |
| N30 | N13, N34 | uses `Λ³W` for the colour singlet, while N34 calls `W` the flavour fundamental: **one object is read as colour and as flavour.** Flagged, not resolved |
| N33 | N9, N30 | owner-ruled definition |
| N17, N18, N20, N24, N25 | — | mass-tower principles; N17 has a derivation of its logarithm (#11733, waits on "Reword N17") |
| N28 | axioms (action) | identification of the action's gravity summand; no route found |
| N34 | axiom | a field of the flavoured structure; strictly an axiom, not a choice inside the theory |
| N35 | N9, N34 | if colour is `W` (as N30 reads it), then `5 = W ⊕ V` is the sum of the two fundamental objects; the choice reduces to "the matter module is `W ⊕ V`" |
| N36 | N35 | needs the Hecke relation on `V ⊗ V` (`qou-x09d`) plus "one channel for all matter pairs" |
| N37 | N36 | the helicity sign; `prop:chirality-independent-of-crossing` shows it is not the crossing sign, so N29 does not fix it |
| N39 | N5 | superseded as a generation rule by N5; it now feeds nothing current, so it could be retired |
| N40 | N34 | the (3,4) pair was selected against the measured ratio; no derivation route found in the corpus (`kaon.md` says only that the kaon has the pion word with one strand of another generation) |

## 7. Hecke relation on V⊗V reduced to the Temperley–Lieb premise (bean qou-x09d)

`QOU.Core.KauffmanCrossing.hecke_quadratic_of_tl`
([`QOU/Core/KauffmanCrossingHeckeQuadratic.lean`](../../folio/quantum-observable-universe/lean/QOU/Core/KauffmanCrossingHeckeQuadratic.lean),
sorry-free, axioms `propext`, `Quot.sound`): over any commutative ring `K` and `K`-algebra `R`, if
`e² = δ·e` with `δ = −(A² + A⁻²)`, then the Kauffman crossing `c = A + A⁻¹·e` satisfies
`(c − A)(c + A⁻³) = 0` (Kauffman 1987). So the Hecke quadratic that N36 places the matter pair in
holds once the Temperley–Lieb relation holds. The TL relation itself is still a premise, not a
consequence of `Λ²V ≅ 𝟙` (spin-1 counterexample stands). qou-x09d narrows to: derive `e² = δ·e`
from the axioms, or register it as a named choice.

## 8. Tait-edge weight dictionary (from PR #12022)

The Tait-edge to $q^{\pm1}$ weight dictionary is not a numbered row of the register (N1 to N42); it
was listed as "chosen, not forced" in the Tait-tower audit. PR #12022
(`docs/audits/2026-12-05-tait-edge-weight-derivation.md`) derives it: $v = -q^{s}[2]_q$ from the
Kauffman crossing split, checked on the figure-eight and Borromean words against an independent
Temperley–Lieb oracle. Two caveats carry over, and neither is hidden by this note:

- the identification $q = A^2$ of the Kauffman variable with the Hecke $\sigma$ is assumed. It is the
  same Temperley–Lieb premise as §7 (the Kauffman crossing satisfies the Hecke quadratic once
  $e^2 = \delta e$); it is not a new input, but it is not derived either;
- the electrical reading of the weight holds only at $q = i$.

No register row is added or retired: nothing in the register rested on the dictionary.
