# Open conjectures of the Standard Model annex and the eightfold way: verdicts and changes (2027-01-01)

Twelve blocks that had no owner: nine in `appendix-standard-model`, three in `eightfold-way`. Rule applied: owner
ruling of 2027-01-01 (a choice becomes a definition; a reading or an undefined statement becomes a remark; a proved
fact plus a reading becomes a proposition with a remark; real open questions stay conjectures). The
owner approved all twelve changes by card tap on 2027-01-01 at 19:55:52Z ("Yes, all twelve"), and the pages are
changed as described.

Result: one conjecture stays, seven become definitions, one becomes a proposition, one becomes a remark, and two go
to the Recycle Bin.

## 1. Verdicts

| Block | Verdict | Now |
|---|---|---|
| `bar-even-vertex-conjugate-mass` | Choice: the mass squared is the vertex times its conjugate block | Definition |
| `higgs-pair-scale` | Choice of a model with three assumptions | Definition; the vanishing self-coupling is its proved consequence |
| `majorana-condensate-scale` | Choice of a scale with a free exponent | Definition plus a proposition that the exponent is free |
| `per-generation-z5-charge` | Choice of charges | Definition; the real determinants are its proved consequence |
| `wz-carrier-fibre-surface-mass` | Three choices | Definition; the mass ratio is its proved consequence |
| `gmo-size-witten-veneziano-premise` | Choice: it fixes the amplitude from a susceptibility that is not computed | Definition; the two sums are its proved consequences |
| `shared-spin-isospin-element` | Choice: one element for both channels | Definition |
| `shared-g-within-large-nc-band` | Decided here for the two elements in use | Proposition (section 3) |
| `sm-gauge-truncation` | Undefined: the restriction to observable scales has no definition | Remark marked as a reading |
| `physics-sm-completeness-against-qou` | A question, not a statement; part of it is precise and open | Stays a conjecture, restated (section 4) |
| `physics-sm-infrared-completeness-branch` | One side of that question | Recycle Bin |
| `physics-sm-infrared-incompleteness-branch` | The negation of the other branch | Recycle Bin |

## 2. Where measured values played a part

* **W and Z masses: yes.** The ratio (P₃/P₂)([2]/2)² was found on 2026-12-13 by comparison with the measured W and Z
  masses. `2026-12-13-higgs-braided-properties.md` says of the exponent: "The data select k = 2". The three premises
  that give the exponent 2 were written on 2026-12-18, after that. The framing in premise 2 is also free, and the
  other framing was already known to miss (sin² = 0.179 against 0.231). The definition says this.
* **Band for the two spin-isospin elements: yes.** The width 1/9 comes from large-N_c theory, but the page justified
  it with the 5.2 % gap between the two values that the measurements need.
  `2026-12-17-accuracy-conditional-rows-audit.md` calls it "a tolerance sized to cover the gap". The proposition in
  section 3 uses no measured value.
* **Higgs pair: known in advance.** Hall and Harigaya found the agreement with the weak angle in 2018, and it was
  known here before the run. The comparison page says so.
* **Charge per generation: written to get a zero.** The premise was built so that the strong phase vanishes. The
  older frame condition had been argued from the measured neutron bound (`2026-12-25-strong-cp-claims-audit.md`, F2).
* **Majorana scale: not in the statement.** The exponent 14 used in a comparison remark is a fit, and is already
  labelled as one.
* For the other blocks no such use was found.

## 3. The two spin-isospin elements (new Lean)

`QOU/StandardModel/SpinIsospinTwoElements.lean`. Over an ordered commutative ring, with T = [3]_q, the magnetic row
reads G_mag with T·G_mag = 3T − 4, and the axial row reads G_ax with 3·G_ax = 5.

* `elements_eq_iff`, `three_eq_iff`: the two are equal exactly when T = 3, that is, when q² = 1.
* `two_elements_compared`: both statements for T = [3]_q at an invertible q (T ≥ 3 is proved).
* `elements_band_iff`: for T ≥ 3 they agree within the relative band 1/9 exactly when 31 T ≤ 108.

*Proof.* 3T(G_mag − G_ax) = 4(T − 3). This is zero exactly at T = 3, and q²(T − 3) = (q² − 1)². For T ≥ 3 the gap is
not negative, so 9|G_mag − G_ax| ≤ |G_ax| becomes 36(T − 3) ≤ 5T after multiplying by 3T, which is 31T ≤ 108.

So the two rows in use never read one element for q > 1: the exact version is a choice that the rows do not make.
At the model's q (T ≈ 3.04) the band holds, and the two elements differ by about 1.2 %. The former page's 5.2 % was a
different number, the gap between the values that the two measurements need.

The file compiles on its own, with no `sorry` and the axioms propext, Classical.choice and Quot.sound.

## 4. The completeness question

The three blocks ask how many low-energy operators lie outside the 27 of the Standard Model. They count two things.

* *Operators from non-Markov averages*: "surviving at low energy" is not defined, so there is nothing to prove.
* *Neutral braids*: precise. `prop:balanced-writhe-neutral-state-low-strands` proves that none exist on two or three strands.

The conjecture that replaces all three: **for every n ≥ 4 there is no balanced-writhe neutral state on n
strands.** It follows if the map from the braid group to the Hecke algebra is injective. That is claimed for n = 4 in
the literature the page cites, and open for n ≥ 5. The Lean dichotomy between the branches is the remark that a sum
of two natural numbers is zero or positive, and it stays in the library. The count of operators is now a reading on the same page.
`QOU/StandardModel/NeutralStateHigherStrands.lean` states the conjecture for every number of strands
(`NoNeutralStateFourOrMore`, with "the closure splits" as a parameter, because link closures are not in the library)
and proves that it follows from injectivity (`noNeutralState_of_injective`) and that a neutral braid has writhe 0.

## 5. Other facts the new pages state

* *Majorana scale.* When q² − 1 and the reference mass are units, every exponent has a solution
  (`seesaw_scale_exponent_free`). If everything is defined at q = 1 and the reference mass does not vanish there, the
  exponent must be 0 (`exponent_eq_zero_of_specialisation`). Both are now `prop:majorana-exponent-free` (`majorana_exponent_free`).
* *Bar-even mass.* With the conjugate block equal to the bar image, bar-evenness is automatic. With the other
  reading it fails. For real q the usual adjoint gives the other reading
  (`2026-12-25-premise-b-hermiticity-audit.md`), so the definition departs from it, and says so.
* *Gauge group.* From one strand space alone the group is at most SU(2) (`2026-12-07-freeze-out-mueger-centre.md`), so
  the containment fails there. It can only hold once a colour space is put in.

## 6. Accuracy rows

Three rows rest on blocks that become definitions or on the choice between the two elements:
`sin2_thetaw_msbar_kappa_hat`, `g_a_shared_g` and `tau_n_inner_sharedg`. Under the owner's card "B Relabel both
together" they went from Conditional to Selected. No number changed.

## 7. Which choices a Standard Model axiom fixes

Owner, 2027-01-01 18:05Z, verbatim: *"selected from SM axioms should indicated SM axioms, not selected."* Checked
against S0, S1 and S2 of `def:standard-model`. `sm-axioms-account` says what they leave open: "The three couplings,
the masses, and the mixing angles are not decided by the axioms."

| Block | Fixed by an axiom | Still a choice |
|---|---|---|
| `sm-gauge-truncation` | The three factors: **S0** has one strand of degree 3, one of degree 2 and one line, and each sector gives one factor | That they survive at observable scales (a reading) |
| `shared-g-within-large-nc-band` | N_c = 3, the degree of W: **S0** | Which of the two elements a row reads |
| `per-generation-z5-charge` | Three generations: **S2**. The multiplets of one generation: **S1** | The Z/5 charges and the single step |
| `majorana-condensate-scale` | The state that carries the mass, the empty set: **S1** | The scale and its exponent |
| `higgs-pair-scale` | The strand V of degree 2: **S0** | The Higgs field on sets of strands, SO(10), the scale |
| `physics-sm-completeness-against-qou` | The states counted: **S0**, **S1**, **S2** | Nothing (the restated question is open) |
| `bar-even-vertex-conjugate-mass`, `wz-carrier-fibre-surface-mass`, `gmo-size-witten-veneziano-premise`, `shared-spin-isospin-element` | Nothing beyond the strands themselves | The whole statement: each one is about a size |

The pages name the axiom for the middle column. The three accuracy rows in section 6 rest on the last column, so no
axiom replaces their label. The thread "Label results resting on SM axioms" owns the wording of the label.

## 8. Literature

No new search was made. The sources are those the pages already cite; the large-N_c relation is Dashen, Jenkins and
Manohar (hep-ph/9405431). Nothing is claimed as new.
