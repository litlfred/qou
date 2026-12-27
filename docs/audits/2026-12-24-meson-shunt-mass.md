# Pion and kaon masses as shunts: one premise in place of two

Date: 2026-12-24. Beans qou-hu7x and qou-mkem. Lean: `QOU/EightfoldWay/MesonShuntMass.lean`, sorry-free, axioms
`propext`, `Classical.choice`, `Quot.sound` only. Measured values appear only in the section marked *comparison*.
Follows `2026-12-23-pion-kaon-mass-laws.md`, which left three gaps: the reason for the two assumptions behind the mass
laws, the photon coupling, and the strange weight.

Notation: `p0, pp, kp, k0` are the squared masses of π⁰, π⁺, K⁺, K⁰; `S = m_s/m_d`; `Q` is the total charge of a meson.

| Gap | Result | Lean |
|---|---|---|
| Two assumptions (bar-even mass, mass squared) | **Reduced to one premise**: a strand weight is a shunt of the aether operator `-Δ + m²` | `rest_mode_iff`, `mass_sq_even` |
| Photon, kaon and pion shares | **Derived under that premise**: share 1, neutral mesons not shifted, π⁺ and π⁻ alike | `laws_of_shunts`, `defect_neutral`, `defect_conj` |
| Photon, size of the shift | **Open.** Reduced to one number, the mean square phase of the photon on an edge | `shift_quadratic`, `resonance_factor` |
| Strange weight | **Not determined** by the operator. **Conditional** on the Georgi–Jarlskog locks it gives one relation | `strange_free`, `strange_iff`, `locks_ratio` |

## 0. Verdict from the definitions (read this first)

The premise behind sections 1 to 3 is **not derived, and the paper's definitions do not give it**. Sections 1 to 3 are
therefore consequences of an assumption, not links of a derivation. Lean: `QOU/EightfoldWay/MesonMassFromDefinition.lean`,
sorry-free, same axioms.

| Definition | What it says | Lean |
|---|---|---|
| Labelled mass (`def:labelled-mass-trace`) | Reads the word, and on each strand the label and the weight. These are the same for the strange and the down quark, so **the kaon has the pion's mass** | `strand_strange_eq_down`, `kaon_eq_pion` |
| With the mass laws at equal photon shares | Equal masses force `B (m_s - m_d) = 0` | `laws_need_generation` |
| Forced shunt (`prop:aether-shunt-forced`) | Depends only on the strand's object, so it is the same for `s` and `d` | `forced_shunt_unique_value` |
| The same for a pair, on `X ⊗ Y` | `n_Y w_X + n_X w_Y + w_X w_Y`, so shunts of two strands do **not** add | `forced_shunt_pair` |
| Mass (`def:mass-identity`) | Linear in the cycle, so scalars `a`, `b` on the strands enter as `a b`, never as `a + b` | `strand_scalar`, `product_not_sum` |

**First break.** The kaon differs from the pion only by the generation index of one strand, and `def:quark` states that no
crossing or strand datum carries that index. The axioms of the quantum universe, the quantum observable universe and the
flavoured universe do not mention a generation (checked independently in the first-principles chain of the same day). Any
mass that separates the two must read the generation (`separating_mass_reads_generation`).

**The missing postulate, exactly.** *A rule that assigns to each generation `g = 1, 2, 3` a change of the strand that carries
it, in the data the mass reads.* The mass reads three things, so the rule has three possible places. None is chosen here.

| Place | What the postulate would have to state | What then follows |
|---|---|---|
| The strand's endomorphisms | An element `γ_g` of `End(X)`, `X = W ⊠ V`. `X` is simple, so `γ_g` is a scalar | Kaon mass over pion mass is `γ_2/γ_1`, the same for every meson with one strange strand (`scalar_ratio`) |
| The strand's object | An object `X_g` in place of `X` | The mass is the invariant of the same word with the new label |
| The word | A word for each generation, in place of the common `σ_0²` | The mass is the trace of the new word |

**Independence.** The first kind of rule keeps every first-generation mass and realises every value of the kaon-to-pion
ratio (`ratio_independent`). So the definitions do not determine the ratio. Read as written, they give 1.

## 0b. The braid tower and its levels

litlfred, 2026-12-24: *"Are you working with all strands on the q-tower? Generations seen on level?"* Section 0 used only the
two-strand word. The tower `H_1 ⊂ H_2 ⊂ …` with its one Markov trace follows from the braiding, so it belongs to the
derived structure. Lean: `QOU/EightfoldWay/GenerationTowerLevel.lean`, on the repository's `MarkovTrace`, sorry-free, same axioms.
Write `h = q - q⁻¹` and `w = 1 + h z = tr(σ_0²)`, the trace of the meson word.

| Reading of "level `k`" | What it does | Exact consequence |
|---|---|---|
| A strand's level: it is wrapped once around all `k` strands below it (Jucys–Murphy element) | With nothing else on the strands below, multiplies the trace by `w` for each strand (`tr_murphy`) | `tr = w^k`, so every step between levels has the same ratio `w` (`level_ratio_constant`). With braiding below, it does not factor: around two strands with one crossing the trace misses `w² z` by `h² z (1 + h z - z²)` (`tr_wrap_all_two`) |
| Full twists on the same two strands, as in the lepton rule *linking number = generation* | A two-term recurrence | `M_{g+2} = (h² + 2) M_{g+1} - M_g` (`twist_ladder`) |
| The recursive brane tower `A_{n+1} = T(A_n)`, where a level adds differentials | Nothing, for a mass read at the level below | New elements have mass zero (`tangent_level_unseen`) |

**So section 0 needs one correction.** No definition says that a generation is a level, but the tower already supplies an action for
a level. The missing statement is therefore shorter: *which level a strand of generation `g` has*. With it, nothing is free.

A strand wrapped only around the *last* strand below does multiply every trace by `w` (`tr_wrap`). On a state of total spin `n/2`
the closed full wrap takes the value `q^(n+1) + q^(-n-1)` in the framing where the open wrap acts by `q^n` and `q^(-n-2)`
(`loop_value`), so a level is read through the spin of what lies below it. This agrees with the loop in `chain.md`, section 5a.

**What it would imply.** Take the pion as level 1 and the kaon as level 2, and read the mass as the trace. At the calibrated
`q₀` the kaon-to-pion ratio is then `w = 1.128` on the first reading and `1.157` on the second. Both tend to 1 as `q → 1`. The first has two
more consequences: a strand of level 2 needs a third strand in the kaon, against the rule of one strand per constituent (N26), and
nothing in the tower stops at three levels. Comparison: the measured ratio of the charged masses is 3.54, so neither reading
gives it while the mass is the trace. An energy operator that reads the level differently is not excluded, but the postulates do not select
one (`chain.md`, section 3).

## 0c. Checked against the named choices and the rulings (2026-12-24, later)

Sections 0 and 0b start from the definitions alone. The named choices, the calibrations and the owner's rulings also count as
given. Against them:

| Given | Consequence here |
|---|---|
| Rulings of 2026-12-14: π⁺ and K⁺ are both the class of `σ_0²`; labels tell them apart and are recorded as data; their basis is sought through confinement first, then strand colours, then the order in q | Equal words were already known, and `2026-12-14-particle-labels-confinement.md` already found that confinement and the order in q do not separate the two. What section 0 adds is the proof for the labelled mass and the independence. Of the ruled routes only strand colours is untested. It lets the trace read the generation, which is the missing rule of section 0 |
| N5, and the ruling of 2026-11-29: a lepton's generation is its linking number, one step is `σ_0²`, and the cutoff at three is derived | "Nothing stops at three levels" in section 0b holds for strand levels only |
| Ruling of 2026-12-03: quark partner counts are 2, 4, 6 | A quark's label already follows the twist count. The dictionary's 3, 5, 7 is the older reading |
| N26: the shortest pure braid with a *prescribed* linking | `σ_0⁴` for a kaon would not break N26. It breaks the 2026-12-14 ruling on the kaon's class. A third strand breaks both |
| N18: mass is additive over independent parts and is read through a logarithm | The ratios 1.128 and 1.157 in section 0b read the mass as the trace itself. They say nothing about the mass tower of N18 |
| N40: the kaon-to-pion ratio `([3][4])^{1/2}` | A fitted row, so it is not used as an input |

## 0d. Generations as full twists

litlfred, 2026-12-24, on a card: *"Full twists, as for leptons"*. The word of the kaon stays `σ_0²` (2026-12-14), so the twists are a
label. **Assumption of this section:** a strand of generation `g` makes `g` full twists with a partner strand (the partner counts
2, 4, 6), and the mass reads the label by closing the partner. Lean: `QOU/EightfoldWay/GenerationFullTwist.lean`, sorry-free. Write
`M_g = tr(σ_0^(2g))`, the trace of the lepton ladder.

| Result | Lean |
|---|---|
| The label multiplies the trace of every word by the same factor `M_g`. It does not see the rest of the hadron. Proved for a label on the last strand | `tr_label` |
| A meson with labels `a`, `b` has trace `M_a M_1 M_b` | `meson_label` |
| Twisting the kaon's word itself, against the ruling, gives the same kaon-to-pion ratio `M_2 : M_1` | `word_or_label` |
| `M_2 = (h² + 2) M_1 - 1`, so the ratio is below `h² + 2` | `M_two`, `ratio_lt` |
| Down to strange changes all hadrons by the same factor | `one_factor` |
| The clasp `σ_1^{n_1} σ_2^{-n_2} σ_1 σ_2^{-1}` of `rem:meson-mass-splitting` already carries the counts 2, 4, 6 as full twists, but it closes to a knot. By the reasoning of `def:categorical-meson` it is not a two-constituent closure, so it is an invariant of the flavour pair and not a meson word | `clasp_transitive` |

**What this settles.** The label has an action with no free number. It does not give the masses, for either way the paper reads a mass:

1. *Mass as the trace.* The kaon-to-pion ratio is `1.157` at `q₀` and below `h² + 2 ≈ 2.04`. Measured: 3.54.
2. *Mass as a logarithm of the trace* (N18, or `-q ∂_q log`). The label then adds a fixed amount, the same for every hadron.

Independently of `q₀`, the first reading makes the ratio, and the second the difference, the same for every pair that differs by
down to strange. Measured (PDG, rounded):

| Pair | Ratio | Difference (MeV) |
|---|---|---|
| `K⁺`, `π⁺` | 3.54 | 354 |
| `Σ⁺`, `p` | 1.27 | 251 |
| `D_s⁺`, `D⁺` | 1.05 | 99 |

Neither column is constant. This holds for any label that acts on its own strand by a factor, whatever the factor is. So under these
two readings the generation has to be seen through the crossings of the quark with the other constituents, or the mass has to be read
by another operator. The paper does not yet give either one, and none is added here.

## 0e. The generation seen through the quark's crossings (2026-12-26)

Here the partner of the quark is another constituent, and not a closed extra strand. This is a study: for the meson it changes the
kaon's word, against the ruling of 2026-12-14. The operator is read by closing the braid, `<P> = tr_q(β P) / tr_q(β)`, a candidate
of the first-principles thread that is not adopted (`chain.md`, section 5c).

**Status.** The first-principles thread has since dropped this state as a candidate: separate groups do not add in it, and its value
changes when a strand is added. The results below are statements about that state and not a route to masses.

**Meson.** The only other constituent is the antiquark, so the word is `σ_0^(2g)`. Lean:
`QOU/EightfoldWay/GenerationCrossingClosure.lean`, sorry-free. Let the operator be `f(2)` on spin 1 and `f(0)` on spin 0, with `q` and
`-q⁻¹` the values of `σ_0`.

| Result | Lean |
|---|---|
| `<P>_g = f(0) + w_g (f(2) - f(0))`, `w_g = [3] / ([3] + q^(-4g))` | `closure`, `value_eq` (for `f(0) = 0`) |
| For `P`: `f(0) = 0`, `f(2) = [2] h²`. As `q → 1`, `w_g → 3/4` for every `g`, so all generations agree there. As `g` grows, `w_g → 1` for `q > 1` and `w_g → 0` for `0 < q < 1` | by hand |
| Kaon to pion, two twists to one: `([3] + q⁻⁴) / ([3] + q⁻⁸)`, above 1 and below `4/3` for every `q > 1`, for every braid-commuting operator with `f(0) = 0` | `one_lt_two`, `two_to_one_lt` |
| `1/w_g - 1` is geometric in `g` | `quotient_geometric` |

The value depends only on the number of twists. It cannot tell which strand carries the generation.

**Baryon.** The word of the first generation is `V³`, `V = σ_0 σ_1⁻¹`, with pairwise linking zero, so the label can add only `g - 1` twists.
There are at least two places for them, and they differ. Exact computer algebra, not Lean, with `<P> = f(1) + w (f(3) - f(1))`:

| Word | `w` at `g = 2` | `<P>` over the `g = 1` value, at `q₀` |
|---|---|---|
| `σ_0^(2(g-1)) V³` | `-q⁸ / (q¹² - 3q¹⁰ + 2q⁸ - 3q⁶ + 3q⁴ - 3q² + 1)` | 1.063 |
| `σ_1^(2(g-1)) V³` | `q² / (q² + 1)` | 1.061 |

All have `w = 1/2` at `q = 1`, so here too the ratios tend to 1.

**What this settles.** If the word enters linearly and only `g` changes, three generations satisfy `M_3 + M_1 = (q² + q⁻²) M_2` for any
operator (tau thread, `NaturalOperatorGeneration.lean`, branch `claude/project-thread-oa7gqf`). The closure value escapes this relation, being a
quotient, but at `q₀` its kaon-to-pion ratio is 1.065 against the measured 3.54, and the bound `4/3` holds for every `q > 1`.

**Not given by the paper:** how the labels `a`, `b` of the two strands combine into one number of twists (`a + b - 1`, `max(a, b)` and `a b`
all give 1 for the pion and 2 for the kaon), which partner a strange quark twists with in a baryon, and that the energy is the closure
value. None is chosen here.

## 0f. The rule for nucleons, and the hints from physics (2026-12-27)

litlfred, 10:55 UTC: *"What about the kion and pion? What does physics give us on hints for for any types of relations between
them?"* Lean: `QOU/EightfoldWay/MesonIsospinEnergy.lean`, sorry-free. Write `d = q + q⁻¹`.

**The rule for nucleons on a meson.** A word that is one piece has energy `f(n) = q^(n+1) + q^(-n-1) - d` at total isospin `n/2`
(adopted for nucleons that touch, `chain.md`, 5ac). It says nothing on mesons; applied to them it gives:

- With the paper's strange quark (lower weight of `V`), K⁺ and π⁺ both have isospin 1 and the same energy.
- With the usual flavour isospin (strange has 0), the kaon has `f(1)` and the pion `f(2)`, with `8 f(1) < 3 f(2)` (`half_below_one`). The
  order is wrong for every `q > 0` other than 1. The nucleon also has `f(1)`, so the pion would be heavier than it.
- Read as a clock, `g` full twists have the real factors `q^(2g)` and `q^(-2g)`: no frequency (`twist_trace_gt`).

**What physics says** (leading order in the quark masses):

| Relation | Source | Measured |
|---|---|---|
| `m_π² = B(m_u + m_d)`, `m_K² = B(m_s + m_u)` or `B(m_s + m_d)` | Gell-Mann, Oakes, Renner; arXiv:hep-ph/0703297, eq. 67; arXiv:2410.21912, eq. 28 | not a test on their own |
| `4 m_K² = m_π² + 3 m_η²` | Gell-Mann, Okubo; hep-ph/0703297, eq. 69 | left side 6.9 % higher |
| `m_ρ² - m_π² = m_{K*}² - m_K²` | Beane, arXiv:hep-ph/9802283 (abstract): not explained by the symmetries of the QCD Lagrangian | 5.6 % apart |
| π, K, η become massless when the quark masses vanish, the other hadrons stay heavy | hep-ph/0703297 | |

**Counterparts in the braid setting.**

1. *A quantity that adds in the square: yes, at first order.* The quantum pressure forces the gap `dim_q X - dim X` on a strand `X`
   (`prop:aether-shunt-forced`). It is a square mass: `(q^(1/2) - q^(-1/2))²` for isospin 1/2 and `(q - q⁻¹)²` for isospin 1
   (`gap_square`). For a pair it is the sum of the two gaps, each times the dimension of the partner, plus their product (`gap_pair`,
   `gap_first_order`). This has the form of the first relation, with no term put in. That the gap is the squared mass of a meson is an assumption.
2. *The generation: no.* The strange and the down strand have the same gap, so the kaon has the pion's (`gap_generation`). If they
   differed, the kaon would differ from the pion by that difference times `d`.
3. *A limit that makes only the pion massless: no.* As `q → 1` every gap vanishes, the nucleon's too, and the gap of isospin 1 stays
   `d + 2 ≥ 4` times that of isospin 1/2 (`pion_gap`). A quark and an antiquark with isospin 0 have energy 0 for every `q` (`f_zero`), but the
   pion has isospin 1.
4. *Gell-Mann–Okubo: no information.* It holds for every first-order octet breaking (`GellMannOkuboIdentity.lean`).
5. *The vector relation: not testable here.* It needs the spin of the quark pair, which the setting does not have
   (`2026-12-26-rho-spin-label-not-derived.md`, on main).

**The missing statements, exactly.**

- **A.** The gap (or energy) of a strand as a function of its generation. The definition gives the same for all three.
- **B.** A symmetry, broken by the vacuum, that makes the isospin-1 pair massless while the nucleon stays heavy.
- **C.** That the forced gap of a pair is the squared mass of the meson.

A is also the finding of `2026-12-26-meson-generation-readout-no-go.md` (on main). litlfred's tap there (2026-12-26 22:48 UTC) keeps the labelled
trace without a generation slot, so no definition is changed here.

## 0g. Is there a broken symmetry that makes the pion light? (2026-12-27)

A text search of the paper and the rulings for a chiral symmetry, a condensate and a Goldstone mode. Statement B of section 0f stays
missing. Each candidate and why it does not give it:

| Candidate | What it gives | Why it is not B |
|---|---|---|
| N66, the domain wall | One massless chiral mode per fermion, so a separate left and right symmetry (`MathlibExt/DomainWallZeroMode.lean`). Conditional on the choice that the hopping has an extra direction with a boundary | It is the symmetry, not its breaking. Nothing couples left to right or fixes a vacuum |
| `rem` on the three calibrations | Names the pion the pseudo-Goldstone boson of broken chiral SU(2) and quotes a condensate of 240 MeV | A description with an outside number. The pion mass is a calibration there |
| Higgs and `B - L` condensates | Break the electroweak and `B - L` symmetries | They act on other charges; not on the isospin-1 quark pair |
| The gap `h = q - q⁻¹` of the photon-letter wave, zero at `q = 1` | A light wave near `q = 1`, given the crossing clock (`chain.md`, 5k) | The nucleon word is lighter still: `(2 sin(W/2))² = h⁴(h² + 3)`, below `h²` while `h²(h² + 3) < 1` (`nucleon_clock_below`; `h² ≈ 0.044` at `q₀`) |
| The Yukawa word `Π_L(σ_0) σ_1⁸ Π_R(σ_0)` (ruling of 2026-12-13; review of the classified vertex operators, 2026-12-27) | Couples left to right through the Higgs | An explicit coupling, as a quark mass is. It breaks the symmetry by hand and not by the vacuum, any even power works as well, and the word is the same for all generations |
| Isospin 0 pair, energy 0 for every `q` | A massless pair | Isospin 0, not 1 |

The same review finds that no classified vertex word changes strangeness, and that every operator `a + b·(cup after cap)` on the pair is the one scalar
`a` on the whole flavour octet, so none separates the kaon from the pion.

By hand: a finite number of strands has a finite-dimensional state space, and there a symmetry is not broken spontaneously. So B needs an infinite
system, that is, a statement about the vacuum of the aether and not about the meson's word.

**What would close it.** The size of the condensate, with the light quark masses. `2026-12-26-pion-decay-constant-not-derived.md` (on main) reaches the same
number from the decay constant: the leading-order chiral relations hold for every value of `f_π`, and the condensate goes with it.

## Literature

- Gell-Mann, Oakes, Renner 1968: the squared meson mass is linear in the quark masses at leading order.
- Dashen 1969: in the chiral limit the photon shifts the squared masses of π⁺ and K⁺ equally and does not shift the
  neutral ones. The correction is large: FLAG 2021 (arXiv:2111.09849, eq. 47) gives `ε_FLAG = 0.79(6)`, where
  `ε_FLAG` is the kaon shift minus the pion shift over the pion splitting. The kaon share is then about 1.8, not 1.
- Das, Guralnik, Mathur, Low, Young 1967: the size of the pion shift from the vector and axial spectra. The corpus has
  no derived vector and axial pair (`2026-12-18-mk-mpi-six-step-attack.md`, row A4).
- Georgi, Jarlskog 1979: `m_s/m_d = m_μ/(9 m_e)`. Read against the corpus in `2026-12-05-strange-breaking-ms-over-mhat.md`.

## 1. The form of the laws

**On the word.** Let `x`, `y` insert a weight on the two strands, with `σx = yσ`. Any functional with `τ(ab) = τ(ba)`
has `τ(yσ²) = τ(σxσ) = τ(xσ²)`. So a mass that is additive in the strand weights and read on the meson word `σ₀²` is
`B(m_a + m_b)` at `q` itself (`word_insertion`). The asymmetry found on 2026-12-23 belongs to the pair mass, which puts
one weight on a positive crossing and the other on a negative one.

**On the operator.** Take the paper's twisted Laplacian (`tlap`) in space and the path Laplacian in steps, with a shunt
`w`. The mode at rest is constant in space and falls by `s⁻²` per step. It solves the operator exactly when
`(s - s⁻¹)² = w + Σ_B κ_AB (1 - U_AB)` at every site. Write `M = s - s⁻¹`.

- The operator is linear in the shunt, and the fall enters it through `s² + s⁻² - 2 = M²`. So it is the square of `M`
  that is linear in the weights.
- `s ↦ s⁻¹` sends `M` to `-M` and fixes `M²`. So the evenness is not a separate assumption.
- Two strands that move together ground the pair in parallel, so `w = w_a + w_b`.
- A flavour-blind interaction adds the same constant to every meson. That is a common shift of the strand weights
  (`shunt_shift`, `constant_absorbed`), so it changes the strange ratio and not the form.

**What is still a premise.** That a quark's mass acts as a shunt, that the two strands move as one, and that the shunt is
linear in the quark mass. If the shunt is `(μ + m)² - μ²`, it is `2μm` up to `m²` (`weight_expansion`), so the last one is a
first-order statement.

## 2. The photon

The twist of total charge `Q` is `U^Q`, because the twists of the two strands multiply.

- `Q = 0` gives no shift. K⁺ and π⁺ both have charge 1, so their shifts are equal and the kaon share is `ε = 1`. This is
  Dashen's statement. The model has it exactly at this order, and nature does not (comparison below).
- With `U = 1 + θ + γ`, `θ² = 2γ`, and an average `E` that kills `θ`, an edge gives `-Q² E(γ)`. So the shift is second order
  in the photon and goes with `Q²`. A vertex of first order in the photon cannot give it.
- `E(γ)` is the photon's mean square phase on an edge. It needs the photon propagator at one edge, in units of the mass
  scale. The corpus does not derive it, so the difference between the charged and neutral pion is **not** derived here.
- A point-like pair gives no scale for `E(γ)`. In the classical sum rule the scale comes from the resonances: with one
  vector and one axial resonance and two sum rules as **hypotheses**, the photon average is cut off by
  `V A / ((Q + V)(Q + A))` (`resonance_factor`), and `f_V² = 2F²` gives `A = 2V` (`axial_twice_vector`). `F` cancels. The
  shift is then `(3α/2π) log 2 · m_ρ²`, by the cited integral, which is not formalised here. The model derives neither the
  sum rules nor the rho mass.

## 3. The strange weight

- Every choice of weights is realised (`strange_free`), so the operator alone cannot give `S`. The three
  `StrangeDownRatio` files reach the same end from the word side.
- With `m_s = S m_d` and `ε = 1` the laws say exactly `(S - 1) k0 = (S + 1)(kp - pp)` (`strange_iff`). The photon shift
  has dropped out.
- Under `conj:heavy-quark-yukawa-boundary-locks`, `g² y_s y_e = y_μ y_d` (`locks_ratio`), so `S = m_μ/(N m_e)`. With the
  norm of the vertex, `N = [3]_q²` (`charm-lock-coefficient-from-bar-even-mass`, under premise B). `N` was fixed to this
  value before the comparison was run, because the paper already derives it there. The candidate itself is P2 of
  `2026-12-05-strange-breaking-ms-over-mhat.md`.
- The kaon–pion core `2m_s = ρ(m_u + m_d)` and `S` together force `ρ m_u = (2S - ρ) m_d` (`core_and_locks`). They are
  compatible only at that value of `m_u/m_d`.

## 4. Comparison (measured values, not used above)

PDG masses, `q₀` from the proton.

| Quantity | Model | Measured | Remark |
|---|---:|---:|---|
| `S`, norm `[3]_q²` | 22.32 | 20.18 at share 1; 19.32 at share 1.79 | 10.6 % and 15.5 % high |
| `S`, classical 9 | 22.97 | same | shown for reference |
| K⁺ from K⁰, π⁺ and `S = 22.32` | 495.84 MeV | 493.68 MeV | +0.44 % |
| K⁰ − K⁺ from the same | 1.77 MeV | 3.93 MeV | 55 % low |
| Pion shift, resonance hypotheses, measured `m_ρ` | 1452 MeV² | 1261 MeV² | +15 %; conditional, not a model value |
| `m_u/m_d` if the core also holds | 0.859 | 0.559 at share 1; 0.495 at share 1.79 | the two do not fit together |

The 0.44 % is not a success. The K⁺ row starts from the measured K⁰, so the kaon splitting is the test, and it fails by
55 %. "Measured" for `S` and `m_u/m_d` means the leading-order laws solved on the measured meson masses.

## What is left

1. The photon's mean square phase on an edge, in mass units. It gives the pion splitting. By the classical
   route this means the rho mass and the two sum rules.
2. The correction to equal shares. It is about 0.8 of the pion splitting in nature and zero in this model.
3. A derivation of the Georgi–Jarlskog locks, or another source for `S`. As it stands, the one in the paper is 10 to 15 %
   high.
4. `m_u/m_d`, without which no kaon mass follows from the pion mass.
