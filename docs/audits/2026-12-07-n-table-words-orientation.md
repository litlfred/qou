# N-table: words and orientation (N29, N1/N2, N5, N8, N9, N26), 2026-12-07

Milestone `qou-nt00`; epics `qou-nt01` (N29), `qou-nt02` (N1/N2), `qou-nt03` (N5, N8), `qou-nt04` (N9, N26). This builds on the [dependency pass](2026-12-07-n-table-dependency-pass.md), the [N29/N1/N2/N3 attack](2026-12-05-n29-n1-n2-n3-attack.md), the [attack vectors](2026-12-05-named-choices-attack-vectors.md), the [consolidation audit](2026-12-05-named-choices-dependency-and-consolidation.md) and the [closure candidates](2026-12-04-named-choices-closure-candidates.md). The retirements of N3 (`TwoPhotonExponent`), N11 (`BondWordFermiChannel`) and N32 (`AntiparticleDualWeightTrace`) are the model followed here: a short Lean statement over a ring or a group, then a verdict.

**Nothing in the register, any block, any number or `q₀` is changed here.** Every change proposed below needs the owner's card. No measured value enters any statement or proof.

Verdict key: **(a)** derivable from the remaining axioms and choices; **(b)** gauge, so the construction does not depend on the choice; **(c)** reducible to or mergeable with another choice; **(d)** genuinely a premise.

## New Lean (all compiled, no `sorry`, no new axioms)

| File | What it proves | Axioms |
|---|---|---|
| [`QOU/StandardModel/ReebRootNeutralSectorGauge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/ReebRootNeutralSectorGauge.lean) | `chargeStep_fixed_iff`: for a primitive `Ω`-th root `ζ` and a nonzero element of weight `n`, `χ_ζ a = a ↔ Ω ∣ n`. `chargeStep_fixed_gauge`: two primitive roots fix the same homogeneous elements. `chargeStep_eigen_eq_iff`: two weights are separated by `χ_ζ` iff by `χ_ζ'`. Over any `CommRing`, with `NoZeroSMulDivisors R A` | propext, Classical.choice, Quot.sound |
| [`QOU/StandardModel/PhotonVertexConjugacyGauge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/PhotonVertexConjugacyGauge.lean) | In any group with `s₀s₁s₀ = s₁s₀s₁`: `Δ = s₀s₁s₀` swaps `s₀, s₁` by conjugation; the four neutral vertices `s₀s₁⁻¹, s₁⁻¹s₀, s₁s₀⁻¹, s₀⁻¹s₁` are pairwise conjugate (`vertex_isConj_flip`, `_rotate`, `_inv`, `_mirror`); `borromean_isConj_mirror`; `electron_isConj_stabilised_meson` (`s₀s₁s₀ ~ s₀s₀s₁`); `electron_not_isConj_mirror` (given a writhe homomorphism); `vertex_writhe_zero` | propext (Quot.sound for the writhe lemma) |
| [`QOU/StandardModel/StrandComponentLedger.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/StrandComponentLedger.lean) | An exact strand ledger by `decide`: components, the framing of each component, twice the linking number, and the sub-braid left after deleting strands, for `ν`, `ν̄`, `e`, `μ`, both `τ` representatives, the Borromean word, the photon vertex and the meson. `two_strand_shortest_linked`, `sigmaPow_ladder` (`k ≤ 8`) | none |

Command (lean-direct, against the restored `lake-cache/qou-v4-24-0` oleans in `/tmp/leanws/root`; the `QOU.Core` cone `ReebWeightGrading → ReebStepReadings → ChargeStepRootGauge` was compiled first into a private output directory):

```
LEAN_NUM_THREADS=1 LEAN_PATH=<out>:<packages>/*/.lake/build/lib/lean nice -n 19 lean -j1 QOU/StandardModel/<File>.lean -o <out>/QOU/StandardModel/<File>.olean
```

All three exit 0 with no messages. `#print axioms` was run on the headline theorems.

---

## N29: the Reeb root `ζ`, `ζ^Ω = 1`

**Literature.** The Galois group of `ℚ(ζ_Ω)/ℚ` is `(ℤ/Ω)^×` and acts simply transitively on the primitive `Ω`-th roots (Washington, *Introduction to Cyclotomic Fields*, Thm. 2.5, `washington1997`). So any statement over `ℤ[ζ]` that holds for one primitive root holds for all of them, and a construction that uses `ζ` only through such statements does not depend on which root is taken. In Hopf-algebra language, the grading automorphism `E ↦ aE`, `F ↦ a⁻¹F` is a Hopf automorphism for every unit `a` and commutes with the R-matrix (Kassel, *Quantum Groups*, VII.3 and VIII.2, `kassel1995`). Nothing in the literature picks a root of unity for a Reeb or charge step. The corpus has already found this ([attack vectors](2026-12-05-named-choices-attack-vectors.md); `ChargeStepRootGauge`).

**Verdict: (b) gauge, high confidence.** The row has three parts.

1. *Which primitive root.* `ChargeStepRootGauge` (on main) shows that two primitive roots generate the same cyclic group of steps, and that the step sees a weight only modulo `Ω`. `ReebRootNeutralSectorGauge.chargeStep_fixed_iff` (new) shows that the charge-neutral homogeneous elements of `χ_ζ` are exactly those of weight `≡ 0 (mod Ω)`, and the condition does not mention `ζ`. So the fixed sector, the eigenvalue partition of the weights and the group of steps are all the same for every primitive `Ω`-th root. The [associator result](2026-12-06-named-choice-linkage-table.md) (row L6) adds that no trace row can see `ζ`.
2. *A non-primitive root.* If `ζ` has order `d ∣ Ω`, then everything above holds with `d` in place of `Ω`. So the only datum is the period itself.
3. *The period `Ω`.* A corpus search finds no equation that uses `ζ` or `Ω` except to state periodicity (`def:categorical-reeb-derivation` says "when a period is needed, it is the order `Ω`"). The charge is the weight `n`, read from the derivation `ξ`, which needs no `ζ`.

**What the row's dependants actually use.** N5, N9, N43 and N45 cite N29 for the *orientation* clause, "the positive crossing is the forward direction of time". The register already says this clause is not a choice. The Lean result `electron_not_isConj_mirror` makes it precise: the four neutral vertices and the Borromean word are conjugate to their crossing reversals, so the photon and baryon words cannot see the orientation, while a word with nonzero writhe can (the electron, writhe `3`, is not conjugate to its mirror). So the orientation is the mirror binary, and it matters only for the lepton and meson words. The mirror is time reversal (`def:antiparticle`), and the theory at `q` and its mirror at `q⁻¹` correspond under it, so the orientation is a **convention of the same kind as N37**. It is not a gauge within one theory.

**Owner question.** Retire N29 as a gauge, with `ChargeStepRootGauge` and `ReebRootNeutralSectorGauge` as the record? If so, move the orientation sentence to the conventions, next to N37 and N45. N5, N9, N43 and N45 would then rest on `rem:i-as-braiding-orientation` (convention), not on N29. The alternative is to keep the row and record the gauge in its text, as the owner did on 2026-12-05. Count: 20 → 19 if retired.

---

## N1/N2: the four-term photon and term-by-term neutrality

**Literature.** In `H₃(q)` the span of `1, σ₀, σ₁, σ₀σ₁` is the product `H_{σ₀}H_{σ₁}`, which is the Bruhat interval `[e, s₀s₁]` (Humphreys, *Reflection Groups and Coxeter Groups*, 5.9; Kassel–Turaev §4.1 for the Hecke relation). The vertex `σ₀σ₁⁻¹ = σ₀σ₁ − hσ₀` gives the same span. The Garside element `Δ = σ₀σ₁σ₀` conjugates `σ₀ ↔ σ₁` (Kassel–Turaev, *Braid Groups*, §1.3, `kassel2008`; Garside 1969). A first-order element `1 + x·g` is the shape of Jones's Baxterization `R(x) = 1 + x e` (Jones, "Baxterization", 1990). No literature source fixes a photon as a braid word; the braid-preon models (Bilson-Thompson 2005, `bilson-thompson2005`; Bilson-Thompson–Markopoulou–Smolin 2007, `bilsonthompson2007`) give the photon as an untwisted three-ribbon braid, which is the reading closest to `1 + x·V`, but they offer no derivation.

**Verdict: (d) premise, narrowed; part (b). Medium confidence.**

What is now settled:

- **Which vertex, and which order of crossings, is a gauge (b).** `PhotonSupportAndMinimalNeutral` (on main) shows that the reduced neutral two-crossing words are exactly the four `σᵢ^ε σⱼ^{−ε}`, `i ≠ j`. `PhotonVertexConjugacyGauge` (new) proves that these four are pairwise conjugate in any group with the braid relation, so in `B₃` and in the units of `H₃(R, q)`. The vertex is conjugate to its inverse and to its crossing reversal. The attack audit's "the order is a chirality choice" is therefore not a choice: every closure and every trace is blind to it. Under conjugation by `Δ`, the photon `γ(φ₀, φ₁, φ₀₁)` goes to `1 + φ₀σ₁ + φ₁σ₀ + φ₀₁·σ₁σ₀⁻¹`, so the photon family is fixed up to relabelling.
- **N2 ⇔ exchange symmetry** (`TwoPhotonExchange.exchange_forces_neutral`, on main). For generic `q`, "the two photons of a bound state commute" forces term-by-term neutrality. The extraction of the ten equations from the matrix equation is still sympy, not Lean.
- **Given N2, the photon is `1 + x·V`.** Each single crossing has writhe `±1` (`vertex_writhe_zero` and the ledger's `vertex_framing` record that `V` is neutral and closes to one framing-`0` component). So N1 + N2 together say: a photon is the identity plus a multiple of a minimal neutral word in `B₃`.

What stays chosen is the **first-order shape**, "the identity plus one multiple of the minimal neutral word", and its home on three strands. Neither follows from anything in the register. To derive it one would need either (i) a Baxterization statement that the photon is the spectral-parameter family of the vertex (this needs a Yang–Baxter equation in `x`, and `V` satisfies a cubic, not the TL quadratic, so it is not automatic), or (ii) the exchange condition adopted as the definition of a two-photon state, which turns N2 into a reading.

**Owner question.** Record N1's vertex and order as a gauge (`PhotonVertexConjugacyGauge`), so that the row says "photon = `1 + x·V`, `V` any minimal neutral word; first-order shape chosen". The count is unchanged. Separately, adopt exchange as the definition, which would derive N2 from N1. That was asked earlier and is still open.

---

## N5: the lepton ladder (charged lepton of generation `g` = positive `T(2,2g)`)

**Literature.** The pure 2-braids are `σ^{2k}`, and the closure of `σ^{2k}` is `T(2,2k)` with linking number `k` (Birman 1974, §1.4, `birman1974`; Rolfsen 1976, §5.D, `rolfsen`). Lepton generations as braid or twist data appear in Bilson-Thompson's helon model (`bilson-thompson2005`), where generations are not fixed, and in Finkelstein's `SU_q(2)` knot model (`finkelstein2008`), where leptons are trefoils. Neither has a ladder by linking number. Anomaly freedom does not fix the number of generations in four dimensions ([anomaly audit](2026-12-07-anomaly-forcing-lepton-number-generations.md) §2). No source derives "generation = linking number".

**Verdict: (d) premise, with a (c) merge for the two-constituent part. Medium confidence.**

New facts (`StrandComponentLedger`, by `decide`):

- Each ledger word has two components with `2·lk = 2g`: `e` 2, `μ` 4, `τ` 6, `τ'` 6. `sigmaPow_ladder` checks for `k ≤ 8` that `σ₀^k` has two components iff `k` is even, with `2·lk = k`.
- **The two-strand component of the electron is the neutrino word.** Deleting strand `1` from `σ₀σ₁σ₀` leaves exactly `σ₁ ∈ B₂`, the framing-`+1` unknot of N8 (`electron_restrict_02`). The other component is a bare strand. This answers tension 1 of the [closure candidates](2026-12-04-named-choices-closure-candidates.md) ("what are the two constituents of a charged lepton?") as a reading: a neutrino-word loop, linked `g` times with a bare strand.
- **The framing pattern is not uniform across the ledger.** The muon `σ₀⁴σ₁⁻¹` and the tau `σ₀⁶σ₁⁻¹` carry the *antineutrino* word `σ₁⁻¹` (framing `−1`) on their two-strand component (`muon_restrict_12`, `tau_restrict_12`). The other tau representative `σ₀⁵σ₁σ₀` carries `σ₁` (`tau'_restrict_02`). N5 is stated for unframed link classes and the mass is Markov-invariant, so nothing scored moves. But any framing-sensitive reading (the N31 annular label, the reading of lepton number from framing) depends on the representative. This should be recorded.
- `electron_isConj_stabilised_meson`: the electron word is conjugate to `σ₀²σ₁`, the positive stabilisation of the meson word. So N5 at `g = 1` and N26 at `+` name the same link.

What N5 still chooses: (i) "a charged lepton has two constituents" (the same principle as N26, see below); (ii) **generation = linking number**, which is the ladder proper; earlier work showed that the count `1, 2, 3` is not forced (`tr σ^{2g}` never truncates); (iii) "positive", which is the orientation convention of N29's second clause, not a separate choice.

**Owner question.** (1) Merge the two-constituent clause of N5 with N26 into one rule, "a two-constituent state is the closure of a pure 2-braid `σ^{2ℓ}`, `ℓ` its linking number". N5 then keeps only "generation = `ℓ`", and N26 keeps only "meson `|ℓ| = 1`". This is the pure-braid principle of the open card (outside swarm, item 3). (2) Note the framing pattern on the ledger words. Count unchanged unless N26 is absorbed (see N26).

---

## N8: neutrino = unknot of framing `+1` (`σ₁ ∈ B₂`); antineutrino `σ₁⁻¹`

**Literature.** The Călugăreanu–White–Fuller formula `Lk = Tw + Wr` gives the framing of a closed ribbon (Moffatt–Ricca, "Helicity and the Călugăreanu invariant", `moffatt-ricca-helicity`). The closure of `σ₁^{±1} ∈ B₂` is the unknot with blackboard framing `±1` (Markov stabilisation, Birman 1974, §2.2). In braid-preon models the neutrino is the untwisted braid (Bilson-Thompson 2005). The antiparticle of a Weyl particle is its CP image, which reverses helicity; C alone gives a state that does not exist (Weinberg, *The Quantum Theory of Fields* I, §2.5 and §5.9). No literature derives a neutrino word.

**Verdict: (d) premise, partly (a); one internal inconsistency to put to the owner. Medium confidence.**

- *Knot type: derived (a).* Any one-component closure of a word on at most two strands with one crossing is the unknot. `nu_components`/`nu_framing` and `nuBar_*` record framings `±1`. The [attack vectors](2026-12-05-named-choices-attack-vectors.md) already had "B₁ trivial ⇒ unknot".
- *Framing magnitude `1`:* this is the shortest word with nonzero writhe. It is a minimality reading, as in N26.
- *Sign:* this is the orientation convention (N29 second clause, `electron_not_isConj_mirror`).
- **Inconsistency.** `def:antiparticle` (Route A, the owner's choice of 2026-12-05) says the antiparticle *keeps the word* and dualises the weights. N8 says the antineutrino is the *mirror word* `σ₁⁻¹`. Under Route A the antineutrino would be `σ₁` with dual weight, which has framing `+1`, so framing would not tell the two apart. `def:antineutrino-knot` states both ("the antiparticle keeps the word …" and "the antineutrino the closure of its mirror `σ₁⁻¹`"). The two agree only if the antineutrino is the **CP** image (dual weights *and* mirror), which is the Weyl-fermion reading from the literature. The mirror is time reversal in `def:antiparticle`, not parity, so even that needs a sentence. This is not a derivation. It is a question that has to be settled before N8 can be stated cleanly.
- **Edge to N9 is stale.** `def:up-quark` writes the quark as the neutrino unknot localised in a colour tube (`𝔲 = ν|…`), and the register's N9 rests on N8 for that reason. But every Borromean strand, taken alone, is the empty word with framing `0` (`borromean_restrict_single`, `quark_strand_ne_nu`), while the neutrino now has framing `+1`. After the 2026-12-07 framing ruling the quark strand is not the neutrino word.

**Owner question.** Is the antineutrino (A) the CP image, dual weights plus mirror, so that both block statements hold and the framing sign is helicity; or (B) the Route A antiparticle `σ₁` with dual weight, so that framing does not separate `ν` and `ν̄` and the 2026-12-07 sentence is reworded; or (C) is the mirror kept and Route A given an exception for neutral leptons? A is recommended (it is the standard Weyl reading). Separately: drop the N9 → N8 edge.

---

## N9: quark = unknot strand carrying a weight of `V`

**Literature.** Each component of the closure of a pure braid is the closure of a one-strand braid, so it is an unknot (Birman 1974, §1.4). The Borromean braid `(σ₁σ₂⁻¹)³` is pure (Rolfsen 1976, §3.F). In Georgi–Glashow, the quark doublet is `Q = W ⊗ V ⊂ Λ²(W ⊕ V)` (Georgi–Glashow 1974; Baez–Huerta 2010, `baez-huerta2010`). So the left-handed quark carries a weight of the weak doublet `V` by representation theory once `5 = W ⊕ V` is given. In the helon model, quarks are partly twisted ribbons in one braid (Bilson-Thompson 2005).

**Verdict: (c) reducible, medium-low confidence. "Unknot" is (a); "strand = constituent" is N26's principle; "weight of `V`" is close to N35.**

- *"Unknot" is derived (a).* `borromean_pure` (three components), `borromean_lk` (pairwise `lk = 0`), `borromean_framings` (each `0`) and `borromean_restrict_single` (each strand alone is the empty word) show that each quark strand of the baryon word is a framing-`0` unknot. No separate choice is needed once the baryon word is fixed (N3, retired, derived from N1/N2).
- *"A quark is one strand"* is the same principle as N26's "closure components = constituents". On a pure word, strands and components coincide.
- *"Carries a weight of `V`".* With rank two derived and `5 = W ⊕ V` (N35), the quark doublet is `W ⊗ V`, so the flavour label is a weight of `V`. But the register says N35/N36 rest on N9, and I did not find where N35's statement uses N9 other than through the name "quark". If that edge is only nominal, N9's weight clause reduces to N35 + rank two. If the edge is real, the two are circular and should be one row. I did not settle this. It needs a reading of `prop:fermi-pair-wedge` and `prop:slot-from-even-shape` that I did not do in full.
- *The N8 edge is stale* (see N8).

**Owner question.** Merge N9 into the N26 constituent rule (strand = component) and the N35/N36 row (strand weights from `5 = W ⊕ V`), with "unknot" recorded as derived (`StrandComponentLedger`). Count 20 → 19. Before the card goes out, someone should check whether N35 depends on N9 for more than the name.

---

## N26: closure components = constituents, fewest crossings; meson `σ₀^{±2}`

**Literature.** The Hopf link is the only non-split two-component link with two crossings (Rolfsen 1976, appendix table). For three components, fewest crossings gives the 3-chain, not the Borromean rings, and at `|lk| = 3` there are two 6-crossing two-component links (LinkInfo; probe `constituent_principle_check.py`, [closure candidates](2026-12-04-named-choices-closure-candidates.md)). Pure braids and their closures: Birman 1974, §1.4. Mesons as linked pairs: Finkelstein 2008 (`finkelstein2008`), Bilson-Thompson 2005.

**Verdict: (c) merge with N5 (and N9) into one pure-braid constituent rule; the meson case is then a theorem. Medium confidence on the merge; high on the theorem.**

- **Meson theorem.** `two_strand_shortest_linked`: among all two-strand words of length `≤ 2`, exactly one has two components and `lk = +1`, namely `σ₀²` (and `σ₀^{−2}` for `lk = −1`). `sigmaPow_ladder`: two components iff the exponent is even, and then `lk` is half of it. So, given "a two-constituent state is a pure 2-braid closure" and `|lk| = 1`, the meson is forced. "Fewest crossings" is replaced by "shortest pure braid", and on two strands the two agree.
- **Same link as the electron.** `electron_isConj_stabilised_meson`: `σ₀σ₁σ₀ ~ σ₀²σ₁`. The electron (N5, `g = 1`) and the positive meson have the same closure. The register already records that they differ only through the N31 label.
- **As worded, N26 is too weak** for three strands and for the tau (known). As the pure-braid rule ("one strand per constituent; the shortest pure braid with the prescribed pairwise linking"), it covers the meson, the lepton two-component shape and, given pairwise `lk = 0`, the Borromean word.

What would still be chosen after the merge: the rule itself (strand = constituent, shortest pure braid); generation = `lk` for leptons (N5); `|lk| = 1` for mesons ("linked, minimally"). The rule's three-strand case (Borromean = shortest pure 3-braid with pairwise `lk = 0`, non-split) needs Milnor's `μ̄(123) ≠ 0` for "non-split". That is not in the ledger here, because a combinatorial `decide` cannot see a triple linking number.

**Owner question.** Adopt the pure-braid constituent rule as one row replacing N26 and the constituent clauses of N5 and N9 (the open outside-swarm card, item 3). With N9 merged, 20 → 19 for this row; N5 stays as "generation = `lk`".

---

## Summary

| Choice | Verdict | Confidence | Lean | Ask |
|---|---|---|---|---|
| N29 | (b) gauge; the orientation clause is a convention (mirror) | high | `ReebRootNeutralSectorGauge`, `ChargeStepRootGauge`, `electron_not_isConj_mirror` | retire as gauge; move orientation to conventions |
| N1/N2 | (d) narrowed; the vertex and its order are (b) | medium | `PhotonVertexConjugacyGauge` | record the gauge; adopt exchange to derive N2 (open) |
| N5 | (d) "generation = lk"; the two-constituent part is (c) with N26 | medium | `StrandComponentLedger` (ladder, electron ⊃ `ν` word, framing pattern) | merge into the pure-braid rule; note the ledger framings |
| N8 | (d) partly (a); antineutrino clause inconsistent with Route A | medium | `StrandComponentLedger` (`nu_*`, `nuBar_*`) | CP reading (A/B/C); drop the N9 → N8 edge |
| N9 | (c) into N26 + N35; "unknot" (a) | medium-low | `borromean_*`, `quark_strand_ne_nu` | merge; first check the N35 → N9 edge |
| N26 | (c) the pure-braid rule; the meson case is a theorem | medium (merge), high (theorem) | `two_strand_shortest_linked`, `sigmaPow_ladder`, `electron_isConj_stabilised_meson` | adopt the rule (open card, item 3) |

## Not done

- Milnor `μ̄(123)` for the Borromean word (the non-split condition of the three-strand rule).
- The Lean extraction of the ten exchange equations (N2).
- A general (not `k ≤ 8`) Lean proof of the two-strand ladder. The general fact is standard (Birman §1.4).
- Whether N35/N36's statement uses N9 for more than the word "quark".
- The 2026-12-05 attack audit cites a `mirror_law` lemma (`MarkovTraceSymmetries`) for the `q ↔ q⁻¹` mirror. A grep under `lean/QOU` on this branch did not find it, so this note does not rely on it.
- Humphreys (*Reflection Groups and Coxeter Groups*), Garside (1969), Jones ("Baxterization", 1990) and Weinberg (*QFT* I) are cited from memory and are not in `references.bib`. Their entries should be checked before any of this goes into a block.
