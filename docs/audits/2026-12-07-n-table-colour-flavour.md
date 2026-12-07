# N-table, colour and flavour group: N30, N31, N33, N34, N35/N36, N42 (2026-12-07)

Milestone `qou-nt00` ("N-table to zero"). The register (`introduction/intro-named-choices.md`) is read as on branch `claude/n-table-dependency-pass-2026-12-07`, after the [dependency pass](2026-12-07-n-table-dependency-pass.md), with 20 counted choices. This audit changes no register row, number, q₀ or scored row. Every retirement or rewording below waits for the owner's card. No measured value enters any statement or proof; the observed number of colours is not used anywhere.

Model of a retirement: N11 into N35/N36 (`BondWordFermiChannel`: the cup–cap is `[2]` times the projector onto the `−q⁻¹` channel), and N32 (`AntiparticleDualWeightTrace`: dual weights leave every weighted trace unchanged). In each case a Lean theorem shows that the row's content follows from rows that stay, and the row retires with a pointer to it.

## Summary

| Row | Verdict | Confidence | New Lean | What the owner would be asked |
|---|---|---|---|---|
| N30 colour-singlet reading | **(c)** reduces to "colour is a gauge datum: hadrons are read through invariants `Hom(1, −)`", which is the meaning of N34's word *colour* | medium | none (the numbers are `tr_singlet` and the ribbon twists, already proved) | Merge N30 into N34 (count −1) |
| N31 annular label | **(b)** definitional: the annular class is the universal trace of the word | medium-high (math), medium (classification) | `AnnularLabelUniversalTrace` | Retire as a definition (count −1) |
| N33 β functional | **(c)** the `1/dim W_s` normalisation is forced; what is left is "every state of a sector has equal weight" plus the sign | high (math), medium (scope) | `SectorTracialStateUniqueness` | Reword to the equal-weight principle; optionally merge with N13 into one "states" row |
| N34 rank three, `Λ³W ≅ 1` | **(c)+(d)**: the rank is the strand count less two, so it is the same datum as N35's 5. The `SU(3)` datum (volume form, non-self-dual) stays an axiom. The count 5 is the least chiral count free of the `ℤ/16` anomaly, but 7, 9, … also pass | high (negative), medium (reduction) | `ColourRankZ16Chirality` | Merge "rank three" into N35's count; keep the `SU(3)` datum; choose between Bring `S₅` and minimality as the cited reason for 5 |
| N35 module `5 = W ⊕ V` | **(b)/(c)**: the generator of the flavoured universe (W vs W̄ is a convention); its only content is the count, shared with N34 | medium | (same file) | Fold into the N34 datum |
| N36 matter pair in `−q⁻¹` | **(c) in part, (d) for the rest**: W–W pairs are forced by the baryon singlet, bonded V–V pairs by the cup–cap ruling, and mixed pairs are a Klein convention. That *every* pair uses the channel is Pauli's principle | medium | none (reason given in §6) | Move the remainder to a cited premise (spin–statistics) |
| N42 neutral line of V | **(d)**, with a sharper reading: perturbative anomaly freedom cannot fix it (proved), and it is exactly "the least faithful integral hypercharge glue" | high | `HyperchargeScaleNotAnomalyFixed` | Keep, reworded as minimal glue; or merge with "the Higgs is a copy of V" into N12 |

If every recommendation is taken: N30, N31 and N35's separate content retire, and N34 shrinks to the `SU(3)` datum plus one count premise. That is 20 → 18. N36 moves to a cited premise (→ 17 if cited premises are not counted, as the milestone states).

All four Lean files compile, lean-direct, sorry-free, axioms `propext`, `Classical.choice`, `Quot.sound` only (§ Build).

---

## 1. N30: the colour factor is read on the colour-singlet channel

**Literature.** That only colour singlets are observed is the colour hypothesis (Greenberg 1964, `greenberg1964`; Han–Nambu 1965). Its structural form is Doplicher–Haag–Roberts: the observable algebra is the gauge-invariant part `𝔉^G` of the field algebra. The superselection sectors are the representations of the compact gauge group `G`, recovered from the category of sectors (Doplicher–Haag–Roberts, CMP 23 (1971) 199, `doplicher-haag-roberts1971`; Doplicher–Roberts, Invent. Math. 98 (1989) 157, `doplicher-roberts1989`; Haag 1996, `haag1996`, ch. IV). In a ribbon category the observable content of an object `X` is `Hom(1, X)`. For `SL₃` the invariant of `W^{⊗3}` is the determinant, and that of `W ⊗ W̄` is the evaluation (classical invariant theory; Kuperberg's `A₂` spiders).

**Corpus.** `def:labelled-mass-trace`. `QOU.MassTheory.MTower.ColourWeightFromTrace.tr_singlet`: given N34, the antisymmetriser is the cable symmetriser at `−q⁻¹`, it absorbs every cable generator, and the normalised trace is `1/[3]³`. The owner ruled on 2026-12-07 that N30 depends on N34. The [backup-D probe](2026-12-07-anomaly-forcing-lepton-number-generations.md) found the colour factor equal to 1 on the four lepton/boson words.

**Verdict: (c), reducible to the meaning of "colour" in N34.** Once the reading channel is fixed, both numbers in the row are forced:
- **Baryon.** `Hom(1, W^{⊗3})` is one-dimensional, spanned by the volume form of N34 (clause 2, with clause 3 excluding the self-dual alternatives). Each generator acts on `Λ³W` by its `−q⁻¹` eigenvalue, so a word acts by `(−q⁻¹)^{n₊}(−q)^{n₋}`.
- **Meson.** On `W ⊗ W̄` the singlet channel is the evaluation, and the full twist acts there by `θ_1/(θ_W θ_W̄) = q^{−16/3}`.

What N30 adds is only *which* channel: the invariant one. That is exactly the content of calling `W` a **colour** (gauge) object. In the DHR reading a gauge symmetry is one whose observables are its invariants, and that is the reason the corpus says "colour" rather than just "a rank-three object". N34 already states this word as an axiom datum ("the colour fundamental").

**Obstruction to a full derivation.** The corpus does not define "observable" as `Hom(1, −)` for the colour factor. The labelled mass takes the full Reshetikhin–Turaev invariant of the colour sub-braid, which on a closed baryon is the sum over all channels. The singlet reading is a restriction of that invariant. So N30 cannot be derived from the definition of the labelled mass. It can be merged into N34 by stating N34 as "W is a gauge (colour) object: rank three, volume form, non-self-dual, and hadrons are read through `Hom(1, −)`".

**Owner question.** Merge N30 into N34 as above (count −1), with DHR/Doplicher–Roberts cited as the reason a gauge object is read through its invariants? Or keep N30 as its own row?

## 2. N31: a particle's label is its annular class

**Literature.** The HOMFLY skein of the annulus has degree-`n` part equal to the cocentre `H_n/[H_n, H_n]` of the Hecke algebra. Closing a braid in the solid torus identifies `ab` with `ba` and imposes nothing else, and the cocentre has a basis indexed by partitions `λ ⊢ n` (Turaev 1988; Hoste–Kidwell, Trans. AMS 321 (1990) 197; Aiston–Morton 1998, `aiston-morton-1997`; Morton, *Power sums and Homfly skein theory*, Geom. Topol. Monogr. 4 (2002), arXiv:math/0111101; Morton–Manchon 2007, `morton-manchon-2007-homfly-annulus`, arXiv:0707.2851). Every trace on `H_n` (Ocneanu's Markov trace, the character of each block) factors through the cocentre, by definition of the cocentre.

**Verdict: (b), definitional.** The annular label is the universal trace of the word. `QOU.StandardModel.AnnularLabelUniversalTrace`:
- `label_mul_comm`: the label is conjugation-invariant.
- `trace_factors`: every linear map `f` with `f(ab) = f(ba)` factors **uniquely** through the label. This covers the mass (Markov trace), each sector trace and each colour coordinate.
- `trace_eq_of_label_eq`: no trace separates two words with the same label.

These hold over any algebra over a commutative ring. So the label is not one choice among several invariants. It is the canonical object that every mass-type reading already factors through. It adds no number and moves no mass. The register row's own text says the colour-singlet coordinate of N30 is the `λ = (1³)` coordinate of the label, which is consistent with this.

**What remains, and where it already lives.** That a particle is identified by trace-type invariants of its *chosen word, strand count included*, and not of its closure alone. That rests on the fixed corpus words, which are already rows N5 and N26. The identification "annular skein in degree `n` = cocentre of `H_n`" is cited, not formalised.

**Owner question.** Retire N31 as "Defined: the label is the universal trace (`trace_factors`)", relying on N5 and N26 (count −1)?

## 3. N33: the β-decay functional (per-state sector mass, udd − uud)

**Literature.** A linear functional on a full matrix algebra `M_d(k)` that vanishes on commutators is a multiple of the trace. If it is also normalised (`τ(1) = 1`) and `d` is invertible, it is `Tr/d`: the unique tracial state (standard; e.g. Lam, *A First Course in Noncommutative Rings*, §16 on central simple algebras). On a subalgebra that is a direct sum of blocks, the tracial states have one free weight per block, which is the content of N13's "one weight per block".

**Corpus.** `def:sector-labelled-mass` defines `m̂_s(β) = F · Tr_s(K^{⊗3}β)/dim W_s` (owner ruling 2026-12-05: "a particle's mass is an expectation in its own states"). `QOU.Nuclear.SectorStateNormalisation.perState_ne_zero` shows that the plain traces divided by `dim` give zero. Bean `qou-1j51`: C1 is a theorem under N33.

**Verdict: (c). The normalisation is forced; one principle remains.** `QOU.StandardModel.SectorTracialStateUniqueness`, over any commutative ring:
- `eq_smul_trace`: a tracial functional on `Matrix n n R` is `τ(E_ii) · trace`.
- `tracial_state_eq`: with `τ 1 = 1` and `card n` a unit (field-only step, a named hypothesis), it equals `(card n)⁻¹ · trace`.
- `perState_difference`: for two sectors of size `d`, the difference of the tracial states on the pivotally weighted words is `F d⁻¹ (k_n tr β_n − k_p tr β_p)`. At `d = 3` this is the register's `[2]³/3` times the share difference.

So `1/dim W_s` is not a choice once the sector's mass is a tracial **state of the whole sector algebra `End(W_s)`**. The remaining content, stated precisely:
1. **Equal weight per state.** The braid image on a nucleon sector is not all of `End(W_s)`; for `dim 3` it is the block sum `(3) ⊕ (2,1)`. Traces on it have two free weights. Requiring traciality on all of `End(W_s)` means every state of the sector counts equally, which is the microcanonical reading of "an expectation in its own states". This is a genuine premise, of the same kind as N13 (which weight per block).
2. **The pivotal weight inside the trace.** This is the integrand of the mass itself (convention D, `Tr(K^{⊗3}β)/[2]³`), not a new choice. Conditioning the Markov state on a sector would cancel `K` and give the zero of `perState_ne_zero`.
3. **The sign** (`d` on `K = q`), fixed by the 2026-12-05 label ruling. The typing `udd`/`uud` is the derived former N4.

**Owner question.** Reword N33 to "each state of a particle's sector has equal weight (the tracial state of `End(W_s)`); the `1/dim` normalisation follows (`tracial_state_eq`)". Count unchanged, unless the owner also merges it with N13 into one "which state reads the mass" row (count −1).

## 4. N34: the colour fundamental has rank three, with `Λ³W ≅ 1`

**Literature.**
- Perturbative anomaly freedom does not fix the number of colours. With `N_c` colours the conditions are solved for every `N_c`, with `Q_u = (1 + 1/N_c)/2` and `Q_d = (−1 + 1/N_c)/2` (Bär–Wiese, *Can one see the number of colors?*, Nucl. Phys. B 609 (2001) 225, arXiv:hep-ph/0105258; Geng–Marshak 1989; Minahan–Ramond–Warner 1990).
- Witten's global `SU(2)` anomaly gives `N_c` odd for Standard Model content (Witten, PLB 117 (1982) 324).
- The `ℤ/16` anomaly of `Spin ×_{ℤ/2} ℤ/4` is generated by one Weyl fermion of `ℤ/4` charge 1. One generation of `Λ^{even} 5` is 16 such fermions with `X = 5(B − L) − 4Y` (García-Etxebarria–Montero, JHEP 08 (2019) 003, arXiv:1808.00009, `garciaetxebarria2018`; Hsieh, arXiv:1808.02881).
- Routes that give three (6D, framing, `ℤ/9`) are surveyed in the [anomaly-forcing audit](2026-12-07-anomaly-forcing-lepton-number-generations.md) §2; each needs an extra input.

**Corpus.**
- `def:flavoured-quantum-observable-universe`: clause 2 forces fibre dimension 3, and degree 3 is the first degree whose volume form admits a separating central phase.
- `prop:odd-strands-force-chirality`: matter is chiral iff the strand count `n` is odd.
- `prop:strand-count-from-bring`: `n = 5`, conditional on `S₅`.
- `prop:colour-strand-count`: `3 + 2`, conditional on complex colour and a weak doublet.
- N9 row: rank two of `V` is derived.

**New (Lean `QOU.StandardModel.ColourRankZ16Chirality`, integer arithmetic only):**
- `xCharge_mod_four`, `xCharge_odd`: on the even part of `n` strands, every state has `X = n − 2|S| ≡ n (mod 4)`, a unit when `n` is odd. So every matter state contributes the same `±1` to the `ℤ/16` anomaly of the centre `ℤ/4 = ⟨exp(iπX/2)⟩`.
- `two_mul_card_evenSubsets`: the even part has `2^{n−1}` states.
- `sixteen_dvd_iff`: `16 ∣ 2^{n−1} ⟺ n ≥ 5`.
- `isLeast_five`: 5 is the least odd strand count whose one-generation module is free of this anomaly. `three_anomalous`: at `n = 3` the anomaly is `±4`.
- `seven_admissible`, `admissible_of`: every odd `n ≥ 5` passes, so this does not derive 5.
- `colour_rank_of_strands`: with the weak block of rank two (derived), the colour rank is `n − 2`. It is odd and at least 3, and equals 3 exactly at the least admissible count.

Witten's global anomaly is silent here. In `Λ^{even}` with colour rank `k`, the doublets are `Λ^a W ⊗ V` with `a` odd, `2^{k−1}` of them, which is even for every `k ≥ 2`.

**Verdict: (c) for the rank, (d) for the rest.**
- **Rank (c).** Given rank `V = 2` (derived), "rank `W` = 3" is the same datum as "the starting module has 5 strands". Merge the rank half of N34 into the count of N35.
- **The `SU(3)` datum (d).** `Λ³W ≅ 1` and non-self-duality remain an axiom datum. Perturbative anomaly freedom cannot fix it: the spinor of `Spin(2n)` contains `U(1)_{det W}` anomaly-free, so nothing forces colour to be `SU` rather than `U`.
- **The count 5 (d).** It needs one premise. Either Bring's `S₅` (corpus, conditional), or the new minimality "the least chiral strand count free of the `ℤ/16` anomaly of its centre" (`isLeast_five`). A third input under the second option is that the centre `ℤ/4` is a gauged symmetry, as it is in `Spin(10)`.
- **To derive 5 outright** would need an argument excluding 7, 9, …: a reason one generation must be the *smallest* anomaly-free chiral exterior module. Nothing in the corpus supplies one.

**Owner questions.**
- (i) Merge "rank three" into N35's count, keeping in N34 only the `SU(3)` datum (volume form plus non-self-duality, read as colour)?
- (ii) Which reason for 5 the register cites: Bring `S₅`, or the `ℤ/16` minimality (`isLeast_five`), or both?

## 5. N35: the starting module is `5 = W ⊕ V`

**Literature.** Georgi–Glashow (PRL 32 (1974) 438): `5 = 3 ⊕ 2` of `SU(5)`. The structure group of a splitting `W ⊕ V` with total volume form is `S(U(3) × U(2)) ≅ (SU(3) × SU(2) × U(1))/ℤ₆` (Baez–Huerta 2010, `baez-huerta2010`).

**Verdict: (b)/(c).** In the flavoured universe the only objects supplied are `V` (rank two, derived) and `W` (axiom datum). Every labelled strand is a `V`-strand or a `W`-strand, so their sum is the generating object, not an extra choice.
- Taking `W` rather than `W̄` is charge conjugation of colour, a convention like N37.
- The one substantive content of "5" is the count, which §4 shows is the same as N34's rank.

**Flag for the owner.** The labelled mass labels a quark strand `W ⊠ V`: colour *and* weak on one strand. The Fermi-wedge blocks use `5 = W ⊕ V`: colour *or* weak per strand. These are two different readings of "strand". The register uses both, and neither is wrong as a definition, but the row should say which one N35 means.

**Owner question.** Fold N35's separate content into the N34 datum (with N36 staying as its own row, see §6)?

## 6. N36: a matter strand pair lies in the `−q⁻¹` channel

**Literature.**
- Hecke symmetries and their two quadratic algebras: the quantum exterior algebra (finite, with a one-dimensional top degree when the rank is right) and the quantum symmetric algebra (infinite). Gurevich, *Algebraic aspects of the quantum Yang–Baxter equation*, Leningrad Math. J. 2 (1991) 801; Manin, *Quantum groups and non-commutative geometry* (1988).
- Super-type Hecke symmetries of type `GL(m|n)` mix the two channels.
- Commuting versus anticommuting between *different* fields is removable by a Klein transformation (Araki, J. Math. Phys. 2 (1961) 267; Streater–Wightman, *PCT, Spin and Statistics, and All That*, §4-4).
- Spin and statistics: Pauli 1940; algebraic form in Guido–Longo, CMP 172 (1995) 517; DHR statistics `doplicher-haag-roberts1971`.

**Corpus.** `prop:hecke-sign-channel-is-fermi` (the two channels, and diagonal states in the `q`-channel), `prop:fermi-pair-wedge`, and `BondWordFermiChannel` (cup–cap `= [2]·` projector onto `−q⁻¹`).

**Verdict: (c) for three classes of pair, (d) for the remainder.**
- **W–W pairs.** The baryon is the volume form `Λ³W ≅ 1` realised on three quark strands (N30/N34). The symmetric algebra of a rank-`k` fundamental has no `SL_k` invariant in any positive degree (invariant polynomials on `k^k` under `SL_k` are constants), and the `q`-symmetric algebra is its flat deformation. So if quark pairs used the `q` channel, the baryon would not be a matter state. W–W pairs are therefore forced into `−q⁻¹`, given that the baryon is a product of matter strands.
- **Bonded V–V pairs.** The cup–cap `e = q − σ` (owner ruling 2026-12-07) factors through `Λ²V ≅ 1`. `BondWordFermiChannel` puts every bonded pair in `−q⁻¹` (this is the former N11).
- **Mixed W–V pairs.** Both relations give a 32-dimensional algebra. At `q = 1` the difference is the Klein convention, so this is (b).
- **What is not reduced (d).** That *every* V–V pair (not only bonded or singlet-closing pairs) and every W–W pair (not only within a baryon) uses `−q⁻¹`. This is the Pauli principle as an exclusion rule for all pairs of identical strands. Nothing in the corpus forces it, and the super-type Hecke symmetry is a consistent alternative at the level of algebra.

**No new Lean.** Formalising "Sym^k of the rank-`k` fundamental has no invariant", even at `q = 1`, needs an `SL_k` action on the symmetric algebra. That is not a small file and was not attempted. The bonded case is already `BondWordFermiChannel`.

**Owner question.** Move the remainder of N36 to a **cited premise** (spin–statistics: Pauli 1940; Guido–Longo 1995), with the forced cases recorded as Readings? Or keep it as a counted choice?

## 7. N42: electric charge vanishes on one line of V

**Literature.**
- Anomaly freedom fixes the hypercharges of one generation up to one overall scale and the `u ↔ d` label. A neutral lepton fixes the scale (Geng–Marshak, PRD 39 (1989) 693; Minahan–Ramond–Warner, PRD 41 (1990) 715; Foot–Lew–Volkas on charge quantisation).
- The `ℤ₆` global form of the gauge group is the level-one statement (Baez–Huerta 2010; Tong, *Line operators in the Standard Model*, JHEP 07 (2017) 104).
- The prior work in `anomaly-forcing-2026-12-07/` (card and audit) found that anomaly freedom fixes the singlet count mod 16 relative to generations, not the hypercharge scale.

**Corpus.** `AnomalyFreeHyperchargeUniqueness.neutral_lepton_iff`, `QuarkHyperchargeFromDeterminant.neutral_lepton_iff_six_yQ`, `neutral_lepton_iff_neutral_vLine` (Higgs reading), `HyperchargeWittClass.glue_iff`, `NeutralVLineSearch.integral_singlets_without_neutral_line`. Bean `qou-v42n`: a scope-(a) negative for the Reeb grading, Furey's ideal and the Higgs blocks.

**New (Lean `QOU.StandardModel.HyperchargeScaleNotAnomalyFixed`):**
- *Formal negative.* `anomalyFree_smul`, `anomalyFree_smul_iff`: the four perturbative anomaly conditions are homogeneous, so they are invariant under every rescaling of the charges. `neutral_lepton_not_scale_invariant`: the `y_Q = 1/6` solution has a neutral lepton, and its double is anomaly-free without one. No argument from the perturbative conditions can derive N42. The `ℤ/16` class reads `X`, not the scale of `Y`, so it cannot either (§4).
- *Sharper reading.* Take `Q_n = T₃ + (n/6)·Y'` with `Y' = (2,2,2,−3,−3)`, the primitive generator of the centre of `S(U(3) × U(2))`.
  - `V_integral_iff`: integral on the colour-singlet lines ⟺ `n` odd.
  - `W_fractional_iff`: the colour `ℤ/3` genuinely glued (fractional quark charge) ⟺ `3 ∤ n`.
  - `neutral_iff`: a neutral line ⟺ `n = ±1`.
  - `neutral_iff_least`: among faithful `n` (prime to 6), a neutral line ⟺ `|n|` is least.
  - `three_not_faithful_five_not_neutral`: the bean's counterexample `y_V = 3/2` is `n = 3` (not faithful); `n = 5` is the first faithful glue with no neutral line.

**Verdict: (d), a genuine premise, now stated as one minimality.** N42 is equivalent to "the hypercharge circle is glued with the least faithful winding". Integrality on singlets and fractional quark charge are forced by the gauge group being `S(U(3) × U(2))` acting on `W ⊕ V`; leastness is not. Deriving N42 would need either:
- a reason for least winding, for example that the charge lattice is generated by the charges of `5`, or
- the Higgs being a copy of `V` with a vev. The vev's stabiliser is then the neutral-line `U(1)` (`neutral_lepton_iff_neutral_vLine`). That ties N42 to N12 (the Higgs link), which is itself a choice.

**Owner question.** Keep N42, reworded as "the hypercharge glue has least faithful winding (`neutral_iff_least`)", with the anomaly negative recorded? Or merge it with "the Higgs is a copy of V" into the N12/N15 row (count −1, but N12 grows)?

---

## Build

Lean was not built with `lake`, to avoid writing to the shared checkout's `.lake`. A scratch environment was set up outside the checkout:
- toolchain `leanprover/lean4:v4.24.0` restored from the orphan branch `cat/folio-assistant-sci/lake-cache/toolchain-v4-24-0`;
- Mathlib oleans from `cat/folio-assistant-sci/lake-cache/qou-v4-24-0`, both cloned into `/tmp/leanws` with `git clone --depth=1` (no ref of the shared checkout touched).

Each file was then checked lean-direct, from its path in the checkout:

```
LEAN_PATH=<restored package lib dirs> LEAN_NUM_THREADS=1 nice -n 19 \
  ~/.elan/toolchains/leanprover--lean4---v4.24.0/bin/lean \
  folio/quantum-observable-universe/lean/QOU/StandardModel/<File>.lean
```

| File | Result | Axioms (`#print axioms`, every theorem) |
|---|---|---|
| `ColourRankZ16Chirality.lean` | exit 0, no output | ⊆ {propext, Classical.choice, Quot.sound} |
| `SectorTracialStateUniqueness.lean` | exit 0, no output | ⊆ {propext, Classical.choice, Quot.sound} |
| `AnnularLabelUniversalTrace.lean` | exit 0, no output | ⊆ {propext, Classical.choice, Quot.sound} |
| `HyperchargeScaleNotAnomalyFixed.lean` | exit 0, no output | ⊆ {propext, Classical.choice, Quot.sound} |

No `sorry`, no new `axiom`. Each file imports Mathlib only. They are not yet added to any import list or content block: that is left for the PR that applies the owner's card. `lake build QOU` was not run.
