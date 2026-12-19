# Lepton number and the neutrino under the CP-image antiparticle (bean `qou-8are`), 2026-12-18

Follow-on to `docs/audits/2026-12-04-electroweak-gap-map.md` §3, §3b, §8, §8a. Research only.
**No definition, block, number or `q₀` is changed.** Carl's standing pick on this question is
*"Keep open, research more"* (owner-rulings row 2026-12-04); every option below needs his own card.
Preregistration (committed before the probes ran):
`docs/audits/2026-12-18-lepton-number-cp-followon-prereg.md`. Lean:
`folio/quantum-observable-universe/lean/QOU/StandardModel/NeutrinoCPSelfConjugacy.lean`
(Mathlib only; `lean` v4.24.0 single-file, exit 0, no warnings, no `sorry`, no new axioms;
`#print axioms` shows at most `propext`, `Classical.choice`, `Quot.sound`). No measured value
enters any statement or proof.

## Short answer

1. **Under the current `def:antiparticle` the neutrino is not self-conjugate.** Two separate
   reasons, and neither settles Dirac against Majorana.
   - *The word.* Since the 2026-12-07 ruling the neutrino is `σ₁ ∈ B₂` (framing `+1`), not the
     empty word. Its mirror `σ₁⁻¹` is a different word (`nu_ne_cp`). The §3b obstruction
     (`no_wordlevel_neutrino_lepton_number`) used the old empty-word neutrino and no longer
     applies. But `def:antiparticle` itself reads the framing sign as the **helicity**. A
     Majorana neutrino also has two helicity states (Case 1957), so the word separates `ν_L`
     from its CP partner for either kind of neutrino. Destabilised to `B₁`, both words are
     empty (`destab_nu`, `destab_nubar`): the separation is framing data only.
   - *The weights.* `ν_L` has `(T₃, Y) ≠ 0`, so `−λ ≠ λ`. That is the SM statement that the CP
     partner of `ν_L` is a right-handed antineutrino. It does not settle Dirac against Majorana.
2. **The Dirac/Majorana question sits on the gauge-singlet `ν^c` (`ν_R = Λ⁰K⁵`).** Whether
   "dual weights" acts like reading (i) on it depends on what the strand weight contains.
   - **(a) The weight is `(T₃, B, Y)`.** This is the owner's 2026-12-05 wording, *"Whole weight
     (T3, B, Y)"*, which the current `def:antiparticle` text repeats. Then `ν^c` has weight `0`
     and the dual weights fix it. Every CP-odd function of the weight vanishes on `ν^c`
     (`cpOdd_zero`), and `ν^c ν^c` has weight `0`, so nothing in the weights forbids it
     (`majorana_pair_weights`). This is §8's reading (i′)/(iii) on the singlet: **Majorana
     allowed**. And `L` is not even linear in `(B, Y, T₃)` on the fifteen other states
     (`no_linear_L_BYT3`).
   - **(b) The weight is the `Λ•K⁵` label `S` with dualisation `S ↦ Sᶜ`.** This is what
     `prop:even-strand-generation` item 2 already does. The weight then carries the strand count
     `|S|`, and with it `X = 5 − 2|S|`. `S ↦ Sᶜ` has no fixed point, because 5 is odd
     (`compl_ne_self`), so `ν^c = e_∅` and its conjugate `e_{Fin 5}` are different. `L` is
     then a linear, CP-odd function of the weight on all sixteen states,
     `L = B − (X + 4Y)/5` (`L_from_weights`), and `ν^c ν^c` carries `X = 10 ≠ 0` and ℤ/4 charge
     2 (`majorana_pair_weights`, `majorana_Z4`). This is §8's reading (i) with `C_L = Vec_ℤ`:
     **Dirac**, unless something carrying `X` (`B − L`) is broken.
3. **`Y = B − L` reaches only the doublets.** There `L = B − 2Y` (with `Y_Q = 1/6`;
   `L_doublets`), which is CP-equivariant. It fails on `e^c` (`L_doublets_fails_ec`) and cannot
   reach `ν^c`. What determines `L` from flipped weights on every state is the `X` (strand-count)
   coordinate, as in 2(b).
4. **§8a still holds, and now holds on a firmer basis.** CP commutes with Markov stabilisation:
   the stabilising letter's sign flips and the new strand's weight is dualised (`cp_stab`).
   Stabilisation is also injective (`stab_injective`). So the jet tower maps each
   particle–antiparticle pair to a pair. It can neither create a self-conjugacy nor remove one,
   and so it cannot decide Dirac against Majorana. One correction to §8a: a stabilising strand
   joins an existing closure component, so it carries that component's weight, not grade `0`.
   A per-strand sum moves by that weight (`strandSum_stab`), so `L` must be read per component
   or from the total of the state, not per strand. New side result: the level weight is not
   bar-invariant at fixed `q`, since `ℏ_{q⁻¹} = −q ℏ_q` (`hbar_bar`). The extra factor is the
   same for every weight, so it does not bear on `L`. Under the N32 readout at `q⁻¹` it cancels.

**Confidence.** High for every Lean statement, which is exact and machine-checked. Medium-high
that 2(a) against 2(b) is the real fork. The open point is whether the corpus means its two
dualisations, `def:antiparticle`'s `(T₃, B, Y)` and `prop:even-strand-generation`'s
`S ↦ Sᶜ`, to be the same map. Both negate every traceless charge
(`traceless_empty_eq_univ`). They differ only on the strand count, and that is exactly the
datum that decides the neutrino.

## 1. Literature first

- **Majorana and Dirac.** Majorana, Nuovo Cim. 14 (1937) 171. Case, Phys. Rev. 107 (1957) 307:
  a two-component Majorana neutrino still has two helicity states, and its "antineutrino" is
  the opposite helicity. That is the physics behind "the framing sign is the helicity does not
  decide Dirac/Majorana". Schechter & Valle, Phys. Rev. D 25 (1982) 2951: observing
  `0νββ` implies a Majorana mass term (the black-box theorem; already cited in the gap map §8).
  Kayser, Gibrat-Debu & Perrier, *The Physics of Massive Neutrinos* (World Scientific 1989),
  Ch. 1–2.
- **`B − L` as a weight, and Majorana mass from its breaking.** Pati & Salam, PRD 10 (1974)
  275. Georgi (1975) and Fritzsch & Minkowski, Ann. Phys. 93 (1975) 193 (`SO(10)`, 16 =
  spinor). Davidson, PRD 20 (1979) 776, and Mohapatra & Marshak, PRL 44 (1980) 1316: when
  `B − L` is a local symmetry, a Majorana `ν_R` mass needs `B − L` breaking by two units. That
  is case 2(b). Minkowski, PLB 67 (1977) 421, and Weinberg, PRL 43 (1979) 1566 (the dim-5
  `ΔL = 2` operator). Baez & Huerta, Bull. AMS 47 (2010) 483: `Λ•ℂ⁵` and the `X`
  (`U(1)` of `U(5)`) grading, the corpus's own source for `prop:even-strand-generation`.
- **The ℤ/4.** García-Etxebarria & Montero, JHEP 08 (2019) 003, with `X = 5(B−L) − 4Y` (cited
  in `prop:weyl-fermion-count-mod-sixteen`). That `ν^c ν^c` has ℤ/4 charge 2 is arithmetic
  here (`majorana_Z4`), not a claim from the paper. Ibáñez & Ross, PLB 260 (1991) 291:
  discrete gauge symmetries as remnants of `U(1)_{B−L}`.
- **Braid and preon models.** Bilson-Thompson, *A topological model of composite preons*,
  hep-ph/0503213 (2005). There `ν` and `ν̄` are a braid and its top-to-bottom mirror built from
  the same neutral helons. Lepton number is a braid-minus-anti-braid count. Majorana/Dirac and
  `ν_R` are not discussed (checked against the arXiv text). Bilson-Thompson, Markopoulou &
  Smolin, CQG 24 (2007) 3975. Gresnigt, *Braids, normed division algebras, and Standard Model
  symmetries*, arXiv:1803.02202. There the neutrino braid is untwisted and
  "only come[s] in one handedness". The neutrino's idempotent is trivial while its helon braid
  is not; Gresnigt does not treat lepton number or Majorana/Dirac (checked against the arXiv
  text). Furey, PLB 742 (2015) 195, *Charge quantization from a number operator*: the neutrino
  is the vacuum idempotent and charge is `N/3`, the analogue of `ν^c = Λ⁰` and `X = 5 − 2k`
  here.
- **Category-theoretic.** A Majorana-type object is a self-dual simple object; a Dirac one is a
  non-self-dual simple object paired with its dual. Kitaev, Ann. Phys. 321 (2006) 2, App. E
  (the 16-fold way). Deligne, Mosc. Math. J. 2 (2002) 227 (super-Tannakian categories
  `Rep(G, ε)`: the strand-parity grading). Freed & Hopkins, Geom. Topol. 25 (2021) 1165, and
  Witten, RMP 88 (2016) 035001 (`Pin±` structures and Majorana fermions). The fork in §2 is the
  question whether `[ν^c]` is self-dual in the strand category, in this language.

Only the Bilson-Thompson and Gresnigt statements were checked against the source text in this pass. The other bibliographic data are from memory and need a check before they go into `references.bib`. None of these supplies a derivation inside the corpus. They are the prior art the paper should
cite wherever it states the result (see §6).

## 2. Task 1: self-conjugacy under the current `def:antiparticle`

`def:antiparticle` (main, 9ea593ba68c): `(w; λ₁…λₙ) ↦ (w^σ; −λ₁…−λₙ)`, with `λᵢ` the whole
weight and `T₃, B, Y` all changing sign.

**Theorem (Lean `cp_fixed_iff`, `cp_fixed_iff_int`).** A weighted word is its own CP image iff its
word is empty and every strand weight satisfies `−λ = λ`. In a torsion-free weight lattice that
means `λ = 0`.

Consequences:

| State | Word | Weight `(T₃, B, Y)` | Weight with `X` | CP-fixed? |
|---|---|---|---|---|
| `ν_L` | `σ₁ ∈ B₂` | `(½, 0, −½)` | `X = −3` | no, by word and by weight |
| `ν^c` (= `ν_R`, `Λ⁰K⁵`) | no word fixed in the corpus | `(0, 0, 0)` | `X = 5` | (a) weight fixed; (b) not fixed |

So "dual weights" acts like reading (i) **exactly when the weight lattice contains the `X`
(equivalently `B − L`) direction**. Torsion-free means `ℤ` and not `ℤ/2`: dualisation in a
lattice never produces a `ℤ/2` grading. Reading (i′) (Majorana) arises only when the `L`
direction is **absent** (case a), never as 2-torsion.

**Why the word does not decide it.** The neutrino word's CP partner `σ₁⁻¹` is the opposite
framing, and `def:antiparticle` already names the framing sign as the helicity. A Majorana
`ν_L` and its CP partner also differ in helicity (Case 1957). So `nu_ne_cp` is true and the
question is still open. Unframed and destabilised, both words are the empty word in `B₁`,
which is §3b's obstruction at the minimal level. Framing is the only word datum that separates
them.

**Where the two dualisations in the corpus differ.** `prop:even-strand-generation` item 2 takes
the charge conjugate to be `S ↦ Sᶜ` on `Λ•K⁵`. That sends `e_∅` (`ν^c`) to `e_{Fin 5}`, a
different state of the odd part (`compl_ne_self`). Every traceless charge, every `y` with
`Σyᵢ = 0`, so `T₃`, `Y` and every colour weight, is `0` on both (`traceless_empty_eq_univ`). So
`def:antiparticle`'s `(T₃, B, Y)` sees no difference between `ν^c` and its conjugate, and
`S ↦ Sᶜ` does. One more corpus datum pulls the other way: N34 gives `Λ³W ≅ 𝟙`, and
`Λ²V ≅ 𝟙` holds at rank two, so `det 5 = Λ⁵K⁵ ≅ 𝟙`. If that isomorphism identified the labels
`∅` and `Fin 5`, `ν^c` would be self-conjugate (Majorana). But `∅` is even and `Fin 5` is odd,
and N37 makes "even part is matter" the helicity convention. An identification that respects
the strand parity therefore cannot be that one. In super-category language `Λ⁵K⁵ ≅ Π𝟙`, not
`𝟙` (Deligne). This is the precise form of the open question.

## 3. Task 2: does `Y = B − L` determine `L` from flipped weights?

- **On the left-handed doublets, yes:** `L = B − 2Y` with `Y_Q = 1/6`, i.e. `Y = B − L` in
  `Q = T₃ + Y/2` (`L_doublets`). The relation is linear and homogeneous, so it commutes with
  the dual weights: `L ↦ −L`. It needs `B` to be a weight, and the 2026-12-05 ruling makes it
  one.
- **Not beyond them.** On `e^c` it gives `−2`, not `−1` (`L_doublets_fails_ec`). No
  `ℚ`-linear `aB + bY + cT₃` reproduces `L` on the fifteen states without `ν^c`
  (`no_linear_L_BYT3`). The proof uses only `Q_u`, `Q_d`, `u^c` and `L_ν`: `Q_u − Q_d` gives
  `c = 0`, then `Q` and `u^c` give `a = b = 0`, and then `L_ν` gives `0 = 1`. On `ν^c` no
  CP-odd function of `(T₃, B, Y)` can be non-zero (`cpOdd_zero`).
- **With the strand count, yes on all sixteen:** `L = B − (X + 4Y)/5` with `X = 5 − 2k`, where
  `k` is the exterior degree (`L_from_weights`). This agrees with the table
  `X = 5(B−L) − 4Y` of `prop:weyl-fermion-count-mod-sixteen` (`X_eq_table`). Since
  `|Sᶜ| = 5 − |S|`, `X` is CP-odd (`X_compl`). So the CP map flips `L` on every state exactly
  when `k` is part of the weight.

**Link to §3b's path A.** Path A wanted `L` to read the strand count. The `X` coordinate *is*
the strand count of `Λ•K⁵`, a different count from the braid strand count of §3b. It is a
weight, so it is not a Markov-variant presentation datum. That moves path A's cost from "states
graded by tower level" to "the weight lattice includes the central `U(5)` direction".

## 4. Task 3: the jet-tower finding of §8a under the new definition

- **Still true:** the tower does not decide Dirac against Majorana. CP commutes with
  stabilisation, `cp(stab_{n,e,a} x) = stab_{n,¬e,−a}(cp x)` (`cp_stab`), and `stab` is
  injective (`stab_injective`). So the pair `{x, cp x}` at level `n` goes to the pair
  `{stab x, cp(stab x)}` at level `n + 1`. Self-conjugacy, and so the ℤ-or-ℤ/2 question, is the
  same at every level.
- **Correction.** §8a said "the added strand must carry slot grade 0". Under `def:antiparticle`
  a strand weight is the label of a closure component, and a Markov stabilisation joins the new
  strand to strand `n`'s component, so the new strand carries that component's weight `a`. A
  per-strand sum then moves by `a` (`strandSum_stab`). `L` is preserved only when it is read
  per component (Reshetikhin–Turaev colouring) or from the conserved total weight of the
  state. It is not preserved per strand.
- **New side result.** `ℏ_{q⁻¹} = −q ℏ_q` (`hbar_bar`). At fixed `q` the CP image of a level-`k`
  state carries `(−q)^k ℏ_q^k`, so its energy reading moves by an extra `−k`
  (`U(q^k) = −k`; `LevelWeightEnergy.energy_zpow`). This shift is the same for every weight, so
  it does not bear on `L`. Under the N32 readout at `q⁻¹` it cancels. It is recorded for the
  N32 audit (`docs/audits/2026-12-07-antiparticle-cp-image.md`).

## 5. Inconsistencies seen in blocks (not edited; for the owner or a content PR)

1. `rem:lepton-number-categorical-properties`, table row `e⁺`: "σ₀σ₁σ₀ with dual weights
   (closure: Hopf link)". Under `def:antiparticle` the positron is the **mirror**
   `σ₀⁻¹σ₁⁻¹σ₀⁻¹`, which closes to the negative Hopf link. The `ν_e` rows still give
   `K_{0_1}` rather than the ruled `σ₁^{±1}`.
2. Same block: "One neutrino or antineutrino … with lepton number −1" contradicts its own
   table, where `ν_e` has `+1` and `ν̄_e` has `−1`.
3. Same block: the Markov-II and minimal-level refutations, and §3b, all use the empty-word
   neutrino. Since the 2026-12-07 framing ruling, the word-level obstruction is gone at the
   framed level and remains only at the unframed minimal level.
4. Hypercharge normalisation differs between blocks. `def:neutrino-knot` uses
   `Q = T₃ + Y/6`, N37 uses `Q = T₃ + Y/2` with `Y_Q = 1/3`, and
   `prop:weyl-fermion-count-mod-sixteen` uses `Y_Q = 1/6`. The relations above are stated in
   `Y_Q = 1/6`.
5. `thm:bring-a4-seesaw-pmns-weinberg-lock` (status `verified`) assigns `(B−L)(ν_R) = −1`, which
   is case 2(b). `def:antiparticle`'s `(T₃, B, Y)` is case 2(a). The two blocks sit on
   opposite sides of the fork.

## 6. For the owner (card material, nothing applied)

Question: *What does the antiparticle dualise on the neutral singlet `ν^c`?*

- **A. The `Λ•K⁵` label (`S ↦ Sᶜ`, so `X` flips).** `def:antiparticle`'s weight becomes the
  `Λ•K⁵` label. `L = B − (X+4Y)/5` is a theorem, and `ν` is Dirac unless `B − L` is broken.
  This matches `prop:even-strand-generation` and the seesaw block. It changes the wording
  "`T₃, B, Y`" of the 2026-12-05 ruling.
- **B. `(T₃, B, Y)` only, as ruled 2026-12-05.** `ν^c` is self-conjugate in its weights,
  Majorana is allowed, `L` is defined only `mod 2` on the singlet, and
  `def:lepton-number-categorical` has to say so. `prop:even-strand-generation`'s `S ↦ Sᶜ` is
  then a different map, and the paper has to say which one is C.
- **C. Keep open.** Record the fork and change nothing.

Prior art to cite wherever this is stated: Case 1957; Schechter–Valle 1982; Mohapatra–Marshak
1980; Davidson 1979; Baez–Huerta 2010; García-Etxebarria–Montero 2019; Bilson-Thompson 2005;
Gresnigt 2018; Furey 2015; Kitaev 2006; Deligne 2002.

## 7. Probe outcomes against the preregistration

| # | Predicted | Outcome |
|---|---|---|
| P1 | holds | holds (`compl_ne_self`, `decide` over 32 subsets) |
| P2 | holds | holds (`X_even_part`, `X_compl`) |
| P3a | holds | holds (`L_from_weights`, `X_eq_table`) |
| P3b | no solution | no solution (`no_linear_L_BYT3`) |
| P3c | holds | holds (`L_doublets`); fails on `e^c` as expected |
| P4 | holds | holds (`majorana_pair_weights`, `majorana_Z4`) |
| P5 | holds | holds (`cp_stab`, `stab_injective`) |
| P6 | holds | holds (`hbar_bar`) |
| P7 | holds | holds (`nu_ne_cp`, `destab_nu`, `destab_nubar`) |

Negative controls (scratch file, not committed): replacing `4Y` by `3Y` in `L_from_weights`
fails on `e^c`. On four strands (`Fin 4`) a state with `X(Sᶜ) = X(S)` exists (`|S| = 2`), so the
fixed-point-free result really uses that 5 is odd.
