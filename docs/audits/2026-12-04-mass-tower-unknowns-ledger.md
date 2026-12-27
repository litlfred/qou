# Mass tower unknowns ledger (2026-12-04)

Thread "Narrow the mass tower's unknowns". This ledger lists every open input,
choice or hypothesis that the mass tower depends on, with a ratchet count. The
count may only go down: a row leaves the ledger when it is derived, proved or
ruled by the owner, and the row's closing reference is kept below.

Scope split with the thread "Close and group the N1–N29 items": this ledger owns
the mass-tower rows of the named-choice register (N13, N16–N25). That thread owns
N1–N12, N15, N26–N29 and the layout of `intro-named-choices.md`.

No empirical value enters any argument below. Where a row is a calibration, it is
labelled as one.

## Ratchet

| Date | Open unknowns | Change |
|---|---|---|
| 2026-12-04 (start) | 21 | baseline: 10 rows of table A + 11 rows of table B (the q₀ calibration is not counted) |
| 2026-12-04 15:52Z | 18 | owner card "Apply all three": N16 derived, N19 derived, N21 merged into U-1; N17 reworded, no count change |
| 2026-12-07 02:04Z | (register 26 → 24) | owner cards "Retire N25" and "Apply both": N25 derived from N20 (totality, PR 12676); N17 merged into N18 (extensivity, PR 12620); lepton restart filed under C-FW1 (PR 12635) |
| 2026-12-19 | table B −2 | U-qJ answered (PR 15731); U-Pf closed, derived given N18 and N20 (no new choice) |
| 2026-12-19 | table A synced to the register | N13 cited premise, N23 derived, N24 merged into N18 (all already in `intro-named-choices.md`; ledger was stale). Active mass-tower choices: N18, N20 |
| 2026-12-25 | table A −1 | N20 retired into the cited exclusion premise (PR 18966). Active mass-tower choices: N18 only (register: 10 active in all) |
| 2026-12-25 (evening) | table A +1 | N20 reopened in the register (15:55Z), so the morning's −1 is undone. Active mass-tower choices: N18, N20 (register: 16 active in all). Also U-bond and U-mb annotated from PRs 19233 and 19489, and issue 18668 closed as done by PR 18669 (section below) |
| 2026-12-26 | table B −1 | U-mes ruled: keep the mass identity, record the labelled trace as the separator (owner card 07:43Z) |

## A. Named choices of the mass tower

Source: `folio/quantum-observable-universe/introduction/intro-named-choices.md`,
`mass-theory/mtower-assumed-principles.md` (items 1–11),
`mass-theory/mass-tower-colour-fidelity.md`.

| Row | Content | Status now | Proposal | Rests on |
|---|---|---|---|---|
| N13 | Mass channel read on the closed-diagram layer (categorical trace) | **moved to a cited premise** (Ocneanu–Jones Markov trace; register, checked 2026-12-19) | — | cited |
| N16 | One-row colour tower: level k weighted by w_k = τ(P_k), levels summed | **closed: derived** (owner card 2026-12-04) | — (§1) | N13, rank two, def:mass-tower-su-q2-valued |
| N17 | Slot-level additivity (source of the log in f) | **closed: merged** into N18 (owner card 2026-12-07) | — | N18 |
| N18 | Extensivity over independent parts (pieces of a link, levels of a slot) | choice; narrowed by PRs 19011, 19182, 19215 (section 2026-12-25): what is left is additivity over the levels of a slot (with the logarithmic readout) | keep; held by the other swarm's workers W2, W5 | — |
| N19 | Cluster decomposition | **closed: derived** from N18 (owner card 2026-12-04) | — (§2) | N18 |
| N20 | Totality (defined at every fugacity x ≥ 0 and every q > 1) | **reopened** (register, 2026-12-25 15:55Z): the PR 18966 closure into the exclusion premise (former N36) used totality as an unnamed input, dropped the second requirement (a one-generator quadratic level algebra), and nothing proved carries the cited premise to slot levels. The closure is kept in the register as a record, not accepted | choice again; see the section below | exclusion premise (cited), not yet carried to slot levels |
| N21 | Binding unit Q_β(n) | **closed: merged** into U-1 (owner card 2026-12-04); scored row now in U = m_e/f/(1−ħ_q²) = 4.5450 MeV at q₀ (qbeta_e0.canonical, PR #11327) | — (§3) | U-1 |
| N23 | Fixed presentations | **closed: derived** (centre projection E_Z, owner 2026-12-04; register, checked 2026-12-19) | — (§4, route 3) | — |
| N24 | Vacuum form (sign of the subtraction) | **closed: merged** into N18 (passivity above the unknot vacuum fixes λ > 0; register, checked 2026-12-19) | — | N18 |
| N25 | Orientation x_k = 1/R̂_k | **closed: derived** from N20 (owner card 2026-12-07, PR 12676) | — | N20 |

## B. Other open inputs the mass tower depends on

| Id | Unknown | State | Owner thread |
|---|---|---|---|
| U-1 | Energy unit | **ruled** m_e/f (Carl's tap, 2026-12-04 15:44Z), u = q(q+1)/(q⁴+1) kept; E₀ = m_e/(q(q−1)) (u → 1) is the documented backup (`owner-rulings.md`, 2026-12-04 15:44Z row). Open: the electron weight w_e vs carrier coefficient (`qou-ku91`) | Drive the mass tower formula milestone |
| C-q0 | q₀ (proton pin) | calibration, separate class | — |
| U-ud | μ_u, μ_d in the convention-D pair mass | **narrowed (2026-12-27): not an independent unknown.** Only μ_d − μ_u enters the tower (m_n − m_p = κ(μ_d − μ_u), `PairSkeinMassConventionD`), and the nucleon masses keep AME with a label. So μ_d − μ_u is fixed by the n–p cell divisor, which is a named choice: Carl chose "Keep the mixed cell, named" (owner card 2026-12-26 12:39:04Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQMUGWimYyVdj6kRkJzkbYyZn), recorded in PR 19865. See the refresh section | Close the n–p splitting and beta-decay gaps |
| U-mes | Meson/electron mass coincidence (bean qou-wp3y) | **ruled (owner card 2026-12-26 07:43Z, "Keep mass identity, record separator"): closed as a recorded limit.** `def:mass-identity` is unchanged. The labelled trace def:labelled-mass-trace stays a named conditional beside it and is the recorded separator of all three coincidences: meson/electron by the colour factor (`meson_colour_factor_ne_one`), W/μ and Z/τ by the weak label (`WeakAdjointLabel`, PR 15663). No row uses the labelled mass | this thread |
| U-H | Higgs knot 4₁ vs T(2,8) | **ruled (owner card 2026-12-26 13:12:03Z, "The doublet; h is its A+ part"; supersedes the 2026-12-04 "leave both open"):** T(2,8) carries the Higgs doublet, h is its bar-even A+ part, and 4₁ is the Higgs mass mechanism (`owner-rulings.md`, 2026-12-26 rows; N12 row) | Derive electroweak hypercharge and Higgs |
| U-gen | Generation count via `EquivariantGenerationBridge` (no instance) | named hypothesis | Derive generations, chirality and mixing |
| U-chi | Chirality bit; hypercharge sign bit (qou-h0zz) | **one bit, not two (owner, 2026-12-18 row):** C is the N37 convention up to the inner weak Weyl reflection; χ is the q ↦ q⁻¹ deck bit stated once in N32. Nothing adopted | generations / electroweak |
| U-mb | Many-body coupler (binding-ratio no-go, #10573) | open; missing datum named (M1, `2026-12-04-m1-centre-chart-fusion-loss.md`): a coupler with positive connected 3- and 4-body parts that beats the pieces' fusion loss. P-cell anti-binding under E_Z explained (spectator dilution, Lean `CentreFusionDataProcessing`). Brunnian 3-body letter converged (block route): u₃ > 0 but 4.08–4.29 MeV (³H) vs AME 1.81, so the open datum is the Brunnian channel's weight. ⁴He four-body Brunnian letter (B4-Com): u₄ ≤ 1.97 MeV (proved tail at k = 5) vs AME 9.24, so it cannot carry u₄. Weight blocked: Markov = Plancherel = JW candidate ρ_k is unbounded and sign-changing at q₀ (5.6e3 at k=3); M5 (#11701) then showed the Markov state is positive at q₀; its Cauchy–Schwarz share as weight gives u₃ ≈ 2 keV (#11707). Anatomy (Dec 5): the collapse of the coupled chart is the real-q₀ magnitude of the R-eigenvalues (S₂ ×10¹⁰–10⁴⁵); the polar coupler does not collapse. | M1 sibling "Derive the many-body binding coupler" |
| U-Pf | Bar covariance P_f and the log-det radial form (prop:mtower-verma-origin) | **closed (2026-12-19): derived given N18.** P_f is a proposition from N18 on the derived levels, for either statistic; the log-det reading is N18 itself (one premise, owner tap 01:27Z); the Verma weight −1 is forced by P_f; N20 fixes the sign (section below) | this thread |
| U-rb | Ribbon bond lemma at colour k ≥ 2 | **proved for all k** (Dec 4, `RibbonBondColour.lean`, thread M3); hypothesis: upper piece's own cut | M3 |
| U-qJ | Nucleon colour recurrences: little q-Jacobi or q-Bessel | **answered (2026-12-19): neither.** J_k(G) is Habiro's closed Borromean formula, a polynomial in x_k = q^{2(k+1)} + q^{−2(k+1)} in the Askey–Wilson basis, so the recurrence is Askey–Wilson / q-Racah type (section below) | this thread |
| U-bond | γγ bond selection (N11) | choice, owned by the register thread | Close and group the N1–N29 items |

Closed today and kept here for the record: lepton words e = Hopf, μ = T(2,4),
τ = T(2,6) (owner tap); Coulomb cell radius c = q₀² (owner tap).

## 1. N16 is derived given N13

`mass-tower-colour-fidelity.md`, ingredient 3, already shows that w_k is the
Markov state of N13 applied to the Jones–Wenzl projector P_k, and that the only
freedom left is the level at which V_k is realised: at level k + 2j the same
summand would get w_k/[2]^{2j}. That freedom is not real.

- The colour-k slot is computed on the colour-k cable: ω̂_k = J_k/[k+1]^n, and
  J_k replaces each strand by k parallel strands carrying P_k. The idempotent the
  slot is evaluated on is P_k on k strands. Weighting the slot at level k + 2j
  would weigh a different idempotent (the two-row (k+j, j) minimal idempotent of
  TL_{k+2j}) from the one the slot is computed on. So "read the weight where the
  slot is computed" fixes the level to k, which is the one-row sector.
- In rank two (derived, prop:transcription-fibre-rank-two) every simple module is
  V_k, and its first appearance in V^{⊗n} is the one-row channel (k) at n = k.
  So "one-row" is not a selection among channels.
- Per-level additivity is the additivity of a state on K_0
  (def:mass-tower-su-q2-valued: a state is an additive map). It is part of the
  definition of the K_0-valued mass, not an extra principle.

What remains is N13 itself (which state) and the definition. Proposal: retire N16
as derived, as N14 and N22 were. This changes the register, so it goes on a card.

## 2. N17, N18, N19: one principle on two decompositions

The register thread noted that on the mass, piece-locality (N18) and extensivity
under connected sum are equivalent: piece-locality gives M(A # B) = M(A) + M(B)
with the unknot as unit (mass 0), and extensivity on every connected sum plus
Schubert's unique prime decomposition gives the sum over prime pieces.

But N17 as worded in the assumed-principles remark ("the source of the logarithm
in f") is a different statement. The tower formula applied to a whole word is
not extensive under #: ω̂_k is multiplicative under connected sum, so R̂_k is
multiplicative, while f(xy) ≠ f(x) + f(y) − f(1). The logarithm comes from the
slot gas: f(x) = h Σ_m ln(1 + x q^{−(2m+1)}) is the log of the slot product, so
N17 is additivity of the slot free energy over slot sites. Proposal: reword N17 as
"slot-level additivity (the slot functional is the log of the slot product)", and
let N18 carry mass extensivity under #.

N19 (cluster decomposition, M(A ⊔ B) = M(A) + M(B)) is N18 applied to the split
decomposition. A link decomposes uniquely into split components, and each
non-split link into prime pieces (Hashizume 1958; Schubert 1949 for knots). If
"prime piece" in N18 means a piece of this canonical decomposition (split, then
prime), N19 follows from N18. Proposal: state N18 on the canonical decomposition
and retire N19 as derived. Caveat: N23 evaluates on fixed presentations, so the
pieces are taken as presented sub-words; this does not change the argument.

## 3. N21 merges into U-1

N21 sets the binding unit to Q_β(n) = 0.78233 MeV, a measured value. That makes
N21 a fourth calibration, not a named choice. Today's ruling fixes the energy
unit as U-1 = m_e/f with f = q²(q²−1)/(q⁴+1). The n–p thread found that the n–p
strong unit, E0/U-1 and the C9-Λ unit are one unknown. Proposal: the binding unit
of the mass tower is the ruled unit U-1, and Q_β(n) leaves the tower (it stays a
comparison value only). This is a master-parameter-class change, so it needs the
owner's own tap. It moves every binding in MeV by one common factor; ratios of
bindings do not move (assumed principles, item 6).

## 4. N23, N24, N25

- N24 is one bit (the unsubtracted form is already excluded by N18). Former N22
  showed the sign of binding is the product of the N24 and N25 signs. N25 is more
  than a sign (it decides boundedness, item 10), so the pair is grouped, not
  merged.
- N23: stabilisation is already normalised by c_±; conjugation is the only
  obstruction. A research path that would close N23 without a choice: evaluate on
  a canonical representative of the conjugacy class (Garside super summit set,
  averaged), which is an invariant of the braid class.

## 5. Meson/electron coincidence (bean qou-wp3y)

Fact (PR #11313, `MesonElectronMassCoincidence.lean`): the mass of
def:mass-identity is a Markov invariant, so it reads only the oriented link class.
σ₁² (meson) and σ₁σ₂σ₁ (electron) both close to the positive Hopf link, so both
masses are [4]/q³.

What separates the two words (Lean, sorry-free, `QOU/Observations/MesonElectronSeparatingInvariants.lean`, checked with Lean 4.24.0 by kernel evaluation):

| Word | strands | components (strands) | winding around the braid axis | writhe | lk |
|---|---|---|---|---|---|
| σ₁σ₂σ₁ (electron) | 3 | {1,3}, {2} | 2, 1 | 3 | 1 |
| σ₁² (meson) | 2 | {1}, {2} | 1, 1 | 2 | 1 |

So the two differ in exactly three places, each a possible reading for the mass:
(a) the framing (writhe 3 vs 2; the q^{−2w} correction erases it);
(b) the braid axis (closure ∪ axis, the Morton link: the electron's first
component winds twice); (c) the strand count. Any of (a)–(c) changes
def:mass-identity, a core definition, so it needs the owner's own tap. The
electroweak thread already has a keep-open card with the owner; this ledger does
not add a second card. Note: (b) was tested on 2026-11-27 (#9847, #9879) for the
lepton ladder and then ruled out in favour of the braid class; that ruling is the
reason the coincidence exists.

## Literature

- H. Schubert, *Die eindeutige Zerlegbarkeit eines Knotens in Primknoten*, S.-B. Heidelberger Akad. Wiss. (1949): unique prime decomposition of knots.
- Y. Hashizume, *On the uniqueness of the decomposition of a link*, Osaka Math. J. 10 (1958): unique decomposition of non-split links.
- V. F. R. Jones, *Hecke algebra representations of braid groups and link polynomials*, Ann. of Math. 126 (1987): Markov trace on the Hecke/TL tower.
- H. Wenzl, *On sequences of projections*, C. R. Math. Rep. Acad. Sci. Canada 9 (1987): Jones–Wenzl idempotents and their traces [k+1]/[2]^k.
- R. Kirby, P. Melvin, *The 3-manifold invariants of Witten and Reshetikhin–Turaev for sl(2,C)*, Invent. Math. 105 (1991): cabling by P_k gives the coloured Jones polynomial.
- H. R. Morton, *Threading knot diagrams*, Math. Proc. Cambridge Philos. Soc. 99 (1986): closed braid together with its axis.
- E. A. Elrifai, H. R. Morton, *Algorithms for positive braids*, Quart. J. Math. 45 (1994): super summit set, a finite conjugation-invariant set of representatives.

## Addendum: lead for option (c)

The generations thread (PR #11313) checks that the 2-strand Ocneanu weights
y₂ = (q⁴+q²+1)/(q²+1)² and y₁₁ = q²/(q²+1)² are the restriction of the 3-strand
trace, which is why the strand count drops out. Its suggestion: the jet-level
reading of the level-weight energy (#9945), where the strand count is the jet
level, is the natural separator. That is option (c). It still changes
def:mass-identity, so it needs the owner's own tap.

## Addendum: a fourth separator, colour content (S4, PR #11308)

`ColourContentMesonProbe.lean` (PR #11308), built on the colour-on-strand-slots
model, gives the meson a colour factor F = X/Y with
X − Y = (t²−1)(t⁸−1)(t¹²+t⁶+1)(t⁸+t²+1), q = t³. So F > 1 away from q = 1, but
only at second order. The electron's factor is 1, and the proton singlet channel
is exactly 1, so q₀ does not move. Colour content separates the meson from the
electron without changing the link-class reading of def:mass-identity, so unlike
(a)–(c) it is not a core-definition change. It cannot be the binding scale.
Status: lead, owned by S4; this ledger tracks it as option (d) for qou-wp3y.

## Addendum: the pattern W/μ and Z/τ (PR #11313)

`mass_W_eq_mu` and `mass_Z_eq_tau` (PR #11313) give m(σ₁⁴) = m(μ) and m(σ₁⁶) = m(τ): the
2-strand boson words and the 3-strand lepton words close to the same torus links
T(2,4), T(2,6). The coincidence is one pattern: each 3-strand lepton word is the
2-strand word with one negative stabilisation σ₂⁻¹ added.

Framing and winding separate these pairs as well (Lean, same file, sorry-free):

| Pair | writhe | axis winding | lk |
|---|---|---|---|
| W σ₁⁴ / μ σ₁⁴σ₂⁻¹ | 4 / 3 | [1,1] / [1,2] | 2 / 2 |
| Z σ₁⁶ / τ σ₁⁶σ₂⁻¹ | 6 / 5 | [1,1] / [1,2] | 3 / 3 |

So options (a), (b), (c) all separate every pair. Whether option (d), colour
content, separates W/μ and Z/τ is open: it needs the colour factor of #11308 on
σ₁⁴, σ₁⁶ and the two lepton words (asked of S4).

## Addendum: option (e), the weak slot V ⊗ V* (S4 lead), tested

S4 (#11308 §6a): colour content is 1 on W, μ, Z, τ (all colourless), so option (d)
separates only the meson/electron pair. S4's lead (e): the boson strand reads
V ⊗ V* instead of V. For sl₂, V* ≅ V through the pivotal structure, so this is the
2-cable of each boson strand, and def:mass-identity itself is unchanged.

Probe `computations/probes/meson_electron/weak_slot_cable_probe.py` (exact sympy,
calibrated so m(σ₁²) = m(σ₁σ₂σ₁) = [4]/q³):

| Word | mass |
|---|---|
| W = σ₁⁴ = μ = σ₁⁴σ₂⁻¹ | (q²+1)(q⁸+q⁴−q²+1)/q¹² |
| Z = σ₁⁶ = τ = σ₁⁶σ₂⁻¹ | (q²+1)(q⁴+1)(q⁸−q²+1)/q¹⁸ |
| W cabled, V⊗V on both strands | (q²+1)²(q²⁴−q²²+2q²⁰−2q¹⁸+3q¹⁶−2q¹⁴+4q¹²−4q¹⁰+4q⁸−3q⁶+3q⁴−2q²+1)/q⁴⁰ |
| meson cabled | (q²+1)²(q¹²−q¹⁰+2q⁸+2q⁴−q²+1)/q²⁰ |

So (e) separates W from μ (and the meson from the electron). At q = 1 the cabled W
gives 16 = dim(V⊗V)², against 4 for μ. The reason it separates is that the cable
changes the link class, so (e) is a change of the boson words (register row N12,
owned by the register and electroweak threads), not a new reading of the mass.
It needs a card there. Framing caveat: the blackboard framing of the cable is used.

## Labelled-mass prototype: (A) labelled trace vs (B) labelled invariant

Carl, in the hub thread (2026-12-04 ~16:17Z): *"so we need some "colour" aware trace in
addition to current mass trace?"*, then *"or if not trace, incariant?"*; card choice
"Prototype the labelled trace first". This is a prototype beside def:mass-identity, not a
change to it. The three tests: (1) reduces to the current mass when every strand is 𝟙 ⊠ V;
(2) separates meson/e, W/μ, Z/τ; (3) the proton singlet stays at 1, so q₀ does not move.

**A first constraint on both candidates.** On lepton words (all strands 𝟙 ⊠ V), test (1)
forces the candidate to equal the current mass, which is a function of the link class
(PR #11313). So on unlabelled words no candidate can use the writhe, the axis winding, the
strand count or the length parity: those are the readings (a)–(c), which change
def:mass-identity. Any separation that keeps def:mass-identity must come from the labels.

### (A) Labelled RT trace on C_colour ⊠ C_weak

Strand labels: quark W ⊠ V, lepton 𝟙 ⊠ V, W/Z boson 𝟙 ⊠ (V ⊗ V*). The RT invariant of a
Deligne product factorises: m_lab = F_colour · m_weak. F_colour is the sl₃ invariant of the
quark sub-link normalised by its unlink; m_weak is the current mass of the weak-labelled
link, with a V ⊗ V* strand read as its 2-cable (V* ≅ V for sl₂).

1. **Reduction: yes.** 𝟙-labelled strands are transparent with trivial twist, so
   F_colour = 1 on lepton words, and with every weak label V, m_weak is the current mass.
2. **Separation: yes.** Meson/e by F_colour (S4, `ColourContentMesonProbe.lean`, F > 1 on
   the full W ⊗ W̄ channel). W/μ and Z/τ by m_weak (cable probe above: the 2-cabled σ₁⁴ is not
   T(2,4)).
3. **Proton: only on the singlet channel.** `computations/probes/meson_electron/sl3_colour_factor_probe.py`
   (explicit sl₃ R-matrix): the Borromean baryon (σ₀σ₁⁻¹)³ on the full channel W^{⊗3} has
   F_full = −(t⁴⁸ − 2t⁴² − t³⁶ − 5t²⁴ − t¹² − 2t⁶ + 1)/(t¹²(t⁶−t³+1)²(t⁶+t³+1)²) ≠ 1
   (= 1 at q = 1), so q₀ would move. On the singlet channel Λ³W ≅ 𝟙 it is exactly 1 (S4).

So (A) passes all three only with a **channel rule**: a hadron is read on its colour-singlet
channel. That rule must then apply to the meson too. On the singlet 𝟙 ⊂ W ⊗ W̄ the Hopf clasp
acts by θ_𝟙/(θ_W θ_W̄) = q^{−16/3} (θ_W = q^{8/3}), so the singlet-channel meson factor is
q^{−16/3} < 1, not S4's full-channel F > 1. It still separates the meson from the electron,
but in the other direction. The channel rule is a new named choice inside (A).

### (B) A labelled invariant that is not a trace

- **Pre-closure data** (writhe, winding, strand count, length parity) fail test (1) on lepton
  words, by the constraint above. The length parity (−1)^ℓ is the sign of the closure
  permutation, (−1)^{n−c} (Lean `parity_law_all`); after stabilisation it is (−1)^c, which is
  +1 on both members of every pair (S4, #11308 §6b). It is option (c) read mod 2.
- **The mass's own ℤ/2.** Under θ: q ↦ −q, m(β̂)(−q) = (−1)^c m(β̂)(q) (from [2]^n and
  tr(w)(−q) = (−1)^ℓ tr(w)(q)); every pair has c = 2, so it does not separate.
- **A label character** (a factor depending only on the multiset of labels): with the
  proton fixed at 1 and invariance under the antiparticle map, the quark and antiquark
  characters are 1, so it is 1 on the meson and fails test (2).
- **The 8-dimensional classification.** The closest match in the corpus is the (ℤ/2)⁸ =
  H¹(Bring; ℤ/2) classifying trace-preserving outer automorphisms of TL₃ over Bring
  (docs/audits/2026-11-27-observer-intent-outer-automorphisms.md, item 2e; dim ker Δ₁ = 8).
  It is a group of symmetries that preserve the mass trace, so it leaves every word's mass
  unchanged and cannot separate the pairs. (The Hecke centre, the other match, is spanned by
  symmetric functions of Jucys–Murphy elements; on H₃ it has dimension 3, not 8.)

### Verdict

(A) is the minimal candidate. It keeps def:mass-identity on unlabelled words, separates all
three pairs, and keeps the proton at 1, given two named data: the strand labels (quark
W ⊠ V, lepton 𝟙 ⊠ V, boson 𝟙 ⊠ (V ⊗ V*)) and the colour-singlet channel rule. Under that
rule the meson's colour factor is q^{−16/3}. No candidate of type (B) passes all three tests.
Adopting (A) is the owner's tap.

Literature: P. Deligne, *Catégories tannakiennes* (1990), §5 (Deligne product);
B. Bakalov, A. Kirillov Jr., *Lectures on tensor categories and modular functors* (2001),
§1–3 (ribbon categories, RT invariant, multiplicativity); V. G. Turaev, *Quantum Invariants
of Knots and 3-Manifolds* (1994), Ch. I–II; M. Jimbo, *A q-analogue of U(gl(N+1)), Hecke
algebra, and the Yang–Baxter equation*, Lett. Math. Phys. 11 (1986).

Addendum to option (e): reading the boson strand as the adjoint V₂ only (Jones–Wenzl P₂
on each cable) instead of V ⊗ V* = V₂ ⊕ V₀ also separates both pairs:
W ↦ (q²−q+1)(q²+q+1)(q²⁴+q¹⁸−q¹⁴+q¹²−q⁸+2q⁶−q²+1)/q⁴⁰ (9 = (dim V₂)² at q = 1),
Z ↦ (q²−q+1)(q²+q+1)(q³⁶+q³⁰−q²⁶+q²⁴−q²⁰+q¹⁸−q¹⁴+q¹²+q¹⁰−q⁸+q⁶−q²+1)/q⁶⁰;
Z with V ⊗ V*: (q²+1)²(q³⁶−q³⁴+2q³²−2q³⁰+3q²⁸−4q²⁶+5q²⁴−4q²²+6q²⁰−6q¹⁸+6q¹⁶−6q¹⁴+6q¹²−5q¹⁰+5q⁸−4q⁶+3q⁴−2q²+1)/q⁶⁰.
V ⊗ V* versus V₂ alone is a further choice inside the boson label.

### Wired (owner card "Wire as a named conditional", 2026-12-04 ~16:31Z)

Block `def:labelled-mass-trace` beside def:mass-identity; named choice N30 (colour-singlet
channel rule); Lean `QOU/MassTheory/LabelledMassTrace.lean`, conjecture class
`ColourSingletChannelRule`, sorry-free given the class: `labelledMass_colourless`,
`proton_colour_factor_one`, `meson_colour_factor_ne_one`. No scored row uses the labelled mass
yet, so no row is Conditional and q₀ does not move. Ratchet: U-mes (qou-wp3y) moves from open to
"conditional on N30"; the named-choice count rises by one (N30), by the owner's card.
## N23 research path: the bar anti-involution as dagger

Literature first. Squier (*The Burau representation is unitary*, Proc. AMS 90, 1984) makes
the braid group act unitarily for an antilinear form with q ↦ q⁻¹; Kazhdan–Lusztig
(*Representations of Coxeter groups and Hecke algebras*, Invent. Math. 53, 1979) give the bar
involution of the Hecke algebra (q ↦ q⁻¹, T_w ↦ T_{w⁻¹}⁻¹). Garside / Elrifai–Morton
canonical forms (super summit set) are the other route: averaging over a finite
conjugation-invariant set.

The chart's dagger today is linear, s† = s, and R̂ changes under conjugation (that is N23).
Composing the bar map with word reversal gives an antilinear anti-involution ι with
ι(σᵢ) = σᵢ⁻¹, hence ι(y) = y⁻¹ for every braid y. Then ω̂(ι(yWy⁻¹)·yWy⁻¹) = ω̂(ι(W)W), so
R̂^ι(W) = ω̂(ι(W)W)/ω̂(W)² is conjugation-invariant by construction. Probe
`computations/probes/meson_electron/n23_bar_dagger_probe.py` (exact, illustrative four-term
element, conjugation by σ₀): current chart 1.03002 → 1.02827 (changes); ι chart 0.911558 →
0.911558 (invariant). On a pure braid, ι(W)W = 1.

The cost: ι is not a positive dagger at real q, so Cauchy–Schwarz is lost and R̂^ι can drop
below 1. In the test, x = 1/R̂^ι = 1.097 > q = 1.06 lies outside the disc of f, so adopting ι
would close N23 but reopen the domain question of N25. Next step: evaluate R̂^ι on the
production pieces (their letter coefficients must be carried as functions of q for the bar
map), then put the switch to the owner on a card.

### N23 shadow on the production G cell (negative)

`computations/probes/meson_electron/n23_iota_shadow_probe.py` (fusion engine, q₀, K = 20).
Both G-cell pieces are pure braids, so R̂^ι_k = [k+1]^{2n}/J_k(W)².

| piece | k = 1 | k = 2 | k = 3 | k = 4 | k = 5 | k = 6 |
|---|---|---|---|---|---|---|
| G, herm | 1.00315 | 1.0819 | 2.103 | 83.70 | 1.0e4 | 7.8e5 |
| G, ι | 1.00288 | 1.0600 | 1.552 | 14.51 | 59.05 | 22.78 |
| bond.G, herm | 1.00619 | 1.168 | 4.893 | 2764 | 1.08e4 | 1.57e4 |
| bond.G, ι | 1.00590 | 1.133 | 2.779 | 79.34 | 0.450 | 4.4e−5 |

At k = 1 the two charts agree to 3·10⁻⁴. From k = 5 on, R̂^ι(bond.G) drops below 1
(J_k grows), so x = 1/R̂^ι leaves the disc and the slot turns positive. Summed to K = 20 the
G-cell bond term is b(G) = +0.1609 (herm, production) against −6.127 (ι): the ι chart
unbinds the deuteron, driven entirely by high colours. **Verdict: the bar dagger closes N23
structurally but fails the binding sign; N23 stays a named choice.** The remaining route is
the Elrifai–Morton super summit set average (finite, conjugation-invariant, keeps the herm
dagger and Cauchy–Schwarz). No card: nothing to adopt.

## N23 route 2: the super summit set (Elrifai–Morton)

Literature first. Garside (*The braid group and other groups*, Quart. J. Math. 20, 1969)
gives the left normal form Δ^p A₁⋯A_r; Elrifai–Morton (*Algorithms for positive braids*,
Quart. J. Math. 45, 1994) define the super summit set SSS(W), the finite set of conjugates of
minimal canonical length, reach it by cycling and decycling, and show it is connected under
conjugation by simple elements. Franco–González-Meneses (*Conjugacy problem for braid groups
and Garside groups*, J. Algebra 266, 2003) give the minimal-simple-element closure; Gebhardt
(*A new approach to the conjugacy problem in Garside groups*, J. Algebra 292, 2005) the ultra
summit set USS ⊆ SSS; Gebhardt–González-Meneses (*Cyclic sliding*, J. Symb. Comp. 45, 2010)
the sliding-circuit set SC ⊆ USS. SSS(W) depends only on the conjugacy class, so any
function averaged over it is a class invariant. Word reversal is an anti-automorphism of Bₙ,
so the herm chart is a function of the braid element (not of the word spelling); only
conjugation moves it.

Code: `computations/probes/meson_electron/garside_sss.py` (exact: normal form, cycling,
decycling, SSS by BFS over all n! simple conjugators; every representative checked against
the Burau matrix at t = 3/7 and against the traces of its first n powers) and
`n23_sss_probe.py` (fusion engine at q₀, herm chart on each SSS representative).

Scope: only the G cell is made of braid letters. The P-cell words (p, n) contain the letter
s − h/2, which is a Hecke-algebra element, not a braid, so the SSS route does not apply to
them. The scored ruled-trace row uses cell G.

| piece | strands | production word in SSS? | SSS = USS = SC size | herm M over SSS (K = 6) |
|---|---|---|---|---|
| G = (σ₀σ₁⁻¹)³ | 3 | yes (inf −3, sup 3) | 4 | −0.755203 on all 4 (= production) |
| bond.G | 4 | no (production has inf −4, sup 4; SSS has inf −3, sup 3) | 12 | three values, 4 each: −0.940196, −0.987720, −0.993106; production −0.916087 |

At K = 6: b(G) = +0.16088 (production) against +0.21847 (SSS average). At K = 7 and K = 8 the bond term is unchanged to 7 digits (0.1608838 production, 0.2184712 SSS; the high colours cancel between G and bond.G), so b(G) has converged; the earlier K = 20 production value is 0.1609. A K = 20 SSS run did not finish in 30 minutes and was stopped; it is not needed for the verdict. Output: `computations/probes/meson_electron/n23_sss_probe.K8.out.txt`.

**Verdict (shadow, nothing scored).** The SSS average is conjugation-invariant, keeps the herm
dagger and Cauchy–Schwarz (every x_k ≤ 1), and keeps the G cell bound, raising b(G) by about a
third. It does **not** close N23 outright: the herm chart is not constant on SSS(bond.G) (three
values, and SSS = USS = SC here, so no smaller canonical set picks one), so the route replaces
"fixed presentation" by "uniform weight on the super summit set". That is still a named choice,
but a canonical one (the counting measure on a class invariant) rather than a word. Adopting it
changes the production chart, so it is the owner's call.

**Ruled (owner card, 2026-12-04 18:02Z, `cmsg_01CLiYvjTLE97k3bqmy2GDQMDM8ADhN3cLwKs5TQdWwyFS`): "Keep N23, record SSS as backup".** N23 stays as it is; the SSS average is the documented conjugation-invariant backup. Production unchanged; ledger stays at 18.

## N24/N25: the sign pair

Corpus first. F12e (`docs/audits/2026-12-01-mtower-f12e-stokes-orientation-s2.md`) shows by the
Jacobi triple product that the orientation x ↦ 1/x acts as f ↦ Θ − f with Θ ≥ 0 a Gaussian
term, so modulo Θ the orientation N25 is the overall sign of f, the same kind of bit as N24.
The product of the two signs is the sign of every binding at once, and that sign is the
owner's stretch ruling (2026-12-01 ~00:24Z, `owner-rulings.md` row 492; Lean
`TowerRatioSign.lean`). Nothing derived in the corpus fixes it, and fixing it from the
measured sign of the deuteron binding would be a fit. **Result: no narrowing.** The pair stays
grouped; its content is one sign bit (the stretch ruling) plus one Θ bit (whether the Gaussian
term enters, which decides boundedness). Merging the rows would relabel, not remove, a choice.

### Three forms of the SSS average (owner: "probe the averaging... with divided powers?")

`computations/probes/meson_electron/n23_sss_average_forms_probe.py`, K = 6, output `n23_sss_average_forms_probe.K6.out.txt`.
f has the divided-power expansion f(x) = Σ (−1)^{n−1} xⁿ/(n[n]_q), so the mean of the mass, E f(x),
uses all moments of the fidelity, and f(E x) uses only the first. The gap between them is the
cumulant correction (κ₂, κ₃, … through the moment–cumulant relation in divided powers).

| form | b(G) |
|---|---|
| production (fixed words) | 0.16088 |
| (a) mean of the mass over SSS (recorded backup) | 0.21847 |
| (b) mean of the fidelity x_k over SSS, then f | 0.21835 |
| (c) Hecke class sum W̄ = (1/N)Σ y; J_k(W̄) = J_k(W) since J_k is a trace | 0.15886 |

(a) − (b) = 1.2·10⁻⁴: the higher cumulants hardly matter, so the weighting question collapses
to the first moment. (c) is a different object: it averages the words coherently, so the cross terms
J_k(y†z), y ≠ z, enter. It moves even the G piece, where all four SSS words give the same chart,
and it lands within 1.3% of production. (c) also extends to the P-cell words, which are already Hecke
combinations. Shadow only; N23 stays (owner card 18:02Z).

## N23 route 3: the observable as the conjugation average (centre projection)

Owner idea (18:06Z): the observable is potentially many states, and what we see is the average
over the Hecke class. Made exact: at colour k the word acts on V_k^{⊗n} = ⊕_J V_J ⊗ M_J, and
averaging over conjugation projects onto the centre of the centraliser algebra. The projection is
the trace-preserving conditional expectation (unique given the Markov trace; Jones, *Index for
subfactors*, Invent. Math. 72, 1983; Goodman–de la Harpe–Jones, *Coxeter graphs and towers of
algebras*, 1989, Ch. 2):

E_Z(W) = ⊕_J (t_J/d_J)·1_{M_J}, t_J = tr_{M_J} ρ(W), d_J = dim M_J,

so E_Z(yWy⁻¹) = E_Z(W) for every braid y. The chart becomes

x_k^Z = J_k(W)² / ([k+1]ⁿ Σ_J [J+1] t_J²/d_J),

a conjugacy invariant with no presentation and no weight choice. Cross terms inside each M_J
(interference between paths) are averaged out, and only the channel-resolved traces t_J remain.
Cauchy–Schwarz over channels (Σ_J [J+1] d_J = [k+1]ⁿ) gives x^Z ≤ 1, and x^Z ≥ x^herm(W) because
‖W_J‖²_F ≥ t_J²/d_J. Both inequalities are asserted in the probe at every (piece, k). The finite SSS
class sum (route 2(c), 0.1589) lies between production and this limit.

Probe `computations/probes/meson_electron/n23_centre_projection_probe.py` (fusion engine, q₀,
per-channel traces cross-checked against J_hecke). Output `n23_centre_projection_probe.K8.out.txt`.

| bond term | production (herm, fixed words) | centre projection |
|---|---|---|
| b(G), K = 6 / 8 | 0.16088 / 0.16088 | 0.11513 / 0.11509 |
| b(p), K = 8 | +0.0201 | −0.1995 |
| b(n), K = 8 | −0.0025 | −0.1257 |

On the scored G cell every binding is (A−1)·b(G), so the centre chart rescales all G-cell bindings
by 0.7154 and leaves every ratio unchanged (the deuteron in U-1 goes 0.731 → 0.523 MeV). The P cell
(typed p/n words, not scored) unbinds in the centre chart. Compute: the numerator needs only the
channel traces of W, not the doubled word W†W.

Conditional-promotion check (owner rule, 2026-12-04 11:45/11:46): compute improves (half the word,
no doubled trace); more faithful (a conjugacy invariant of the braid class, realising the
class-average reading of the observable); errors on the same scale for the scored row (a common
factor 0.715). It qualifies as a candidate. Adopting it replaces the production chart (core
definition), so it is the owner's own tap. If adopted, N23 is retired as derived and the ratchet
goes 18 → 17.

### Adopted: the conjugation average in production (owner, ~18:06–18:09Z)

Owner, verbatim: *"update this way, especially if fixes compute.   fits in with phislopcial
ramblings..."* (msg `cmsg_01CLiYvjTLE97k3bqmy2GDQMPBNzsyU2Q5qwcjxycrJeoC`; ruling row in
`owner-rulings.md`). This supersedes the 18:02Z card "Keep N23, record SSS as backup".

- **Operation**: E_Z, the trace-preserving conditional expectation onto the centre of the colour-k
  centraliser algebra. Lean `QOU/MassTheory/CentreAveraging.lean` (Mathlib, sorry-free):
  `avg_conj` (conjugation-invariant), `avg_idem`, `trace_avg`, `avg_central` (central elements, hence
  any series in the twist, pass through), `channel_cauchy_schwarz` (x ≤ 1).
- **Prior art**: Umegaki (1954) conditional expectations; Pimsner–Popa (*Entropy and index for
  subfactors*, Ann. Sci. ÉNS 19, 1986); Jones (1983), Goodman–de la Harpe–Jones (1989). The Markov
  trace is τ = (centre state with weights [J+1]) ∘ E_Z, so the trace alone is not the operation.
  The colour mixing Σ_k τ(P_k) plays the role of the Kirby colour Ω = Σ dᵢVᵢ (Reshetikhin–Turaev).
- **Compute**: the numerator needs the channel traces of W only, not the doubled word W†W. At
  k = 8, 10 on the 4-strand bond pieces the new numerator costs about one J_k(W) (0.24–1.41 s)
  against 0.47–2.73 s for the herm pair. K = 20 production: 170 s on 4 processes.
- **Register**: N23 retired as derived; 21 → 20 active; ratchet baseline lowered.
- **Before → after (K = 20, unit U-1)**: G cell, the scored ruled-trace row. Every G binding scales by
  0.7136 and the ratios are unchanged (2, 2, 3): ²H 0.731 → 0.522 MeV, ³H/³He 1.462 → 1.044,
  ⁴He 2.194 → 1.565, ¹²C 8.04 → 5.74. The P cell (typed p/n words, unscored) was near zero and now
  anti-binds: ²H −0.010 → −0.555, ⁴He +0.076 → −1.971 MeV. The P-cell sign is a flag for the coupler
  work, not a reason to revert (no choosing by miss). **Explained (M1, 2026-12-04):** 1/x^Z = 1 + χ² of the
  word's channel distribution from Plancherel, and an idle strand can only lower χ² (data processing), so
  reading the nucleon on fewer strands than the bond costs D ≥ 0 (zero in herm). The P-cell bond letters
  bind (K = 12: p +0.366, n +0.521); D (0.556, 0.644) is the whole anti-binding.
  See `2026-12-04-m1-centre-chart-fusion-loss.md`.
- **Backup**: `QOU_MTOWER_CHART=herm` reproduces the former chart.

## M5 pass (2026-12-04, evening): the averaging check and the remaining rows

Thread "Derive the remaining mass-tower named choices" (sibling M5, bean qou-nt06). Lean:
`QOU/MassTheory/CentreAveragingRing.lean` (Mathlib, sorry-free, checked with Lean 4.24.0).

### Is E_Z divided-power friendly? (owner averaging ruling, 2026-12-04 ~18:08Z)

Divided powers live over a commutative ring R where integers need not be invertible. On one
channel block M_J of dimension d_J the answer is exact:

- `tracial_eq_smul_trace`: every R-linear functional φ with φ(AB) = φ(BA) is φ(E₁₁)·tr. So a
  conjugation average has no freedom beyond one scalar per block.
- `isUnit_card_of_tracial_state`: if moreover φ(1) = 1, then d_J is a unit of R. So the
  normalised average E_Z exists on a block **iff** d_J is invertible in R. On the production
  ring (char 0) it is; over ℤ[q^±1] it is not, for any block with d_J > 1.
- `CentreAveraging.lean` is now stated over R with an inverse of d_J supplied (`avg_conj`,
  `avg_one`, `trace_avg`, `avg_idem`), and `channel_cauchy_schwarz` is the division-free weighted
  form (Σ a u)² ≤ (Σ a)(Σ a u²) over an ordered commutative ring (strangler-clean).
- `avg_central`: central elements pass through E_Z, so every divided power γₘ(z) of the
  twist that exists in R does too. This is the divided-power compatibility the ruling asks for;
  it needs no extra condition.
- `chart_cleared`: multiplying by Π d turns Σ w t²/d into Σᵢ wᵢ tᵢ² Π_{j≠i} d_j, so the chart
  x^Z = (Σ w t)² / (Σ w d · Σ w t²/d) is N/D with N, D ring expressions in w, t, d. So the chart (the only place E_Z enters compute) is defined over
  R[1/D] for one element D, without inverting the block dimensions one by one.

Result: E_Z is divided-power friendly in the sense that matters (it commutes with every divided
power of the twist, and the chart needs one localisation, at D). The normalisation 1/d_J is
not divided-power: it is a plain integer denominator, unavoidable for a normalised average
(uniqueness lemma). The Hecke class sum without normalisation (route 2(c)) is integral but is a
different object (it keeps cross terms).

Compute paths: the chart R̂_k is computed only in `computations/mtower_colour_fidelity.py`
(through `mtower_fusion_engine.py`); with this PR its default is the centre chart. Every other
mass compute reads the Markov trace τ = (centre state with weights [J+1]) ∘ E_Z, which is
unchanged by E_Z. So every compute path uses E_Z.

### N13: the trace property is now forced; only Markov compatibility remains

With the observable read through E_Z (owner ruling above), the mass functional is conjugation
invariant by construction. By `tracial_eq_smul_trace` it is then a state on the centre: one
weight c_J per block. What N13 still fixes is the weights c_J ∝ [J+1], i.e. compatibility with
the inclusion TL_n ⊂ TL_{n+1} (Markov property; then z = q³/(q²+1) is forced by
prop:markov-trace-frobenius-selection). Proposal: reword N13 as "the centre state is Markov
(compatible with the tower)". This narrows N13; it does not retire it. Owner's tap.

### N25: the domain question is closed by Cauchy–Schwarz

On the centre chart, x_k = 1/R̂_k = cos²θ_k, the squared cosine between the channel vectors
(√(w_J d_J)) and (√(w_J/d_J) t_J) (`CentreAveraging.channel_cauchy_schwarz`). So 0 < x_k ≤ 1
always, and x_k = 1 exactly when E_Z(W) is a scalar. The orientation 1/R̂_k is therefore the
unique one whose fugacity is a fidelity in (0,1]; the other orientation gives R̂_k ≥ 1. What
remains of N25 is the F12e content: modulo the Gaussian term Θ, the orientation is an overall
sign of f, and that sign times N24 is the stretch ruling. Proposal: reword N25 as "the slot
fugacity is the channel fidelity x_k = cos²θ_k ∈ (0,1]". Narrowing, not retirement. Owner's tap.

### N20: its stated reason does not bite on the chart's range (flag)

N20 selects the exclusion statistic because its slot product is positive for every positive
fugacity, while the bosonic product Π(1 − x q^{−(2m+1)})⁻¹ has poles at x = q^{2m+1}. Since
x_k ≤ 1 and p = q⁻¹ < 1 on the centre chart, `boson_slot_factor_pos` shows the bosonic factors are positive
on every fugacity the chart produces. So positivity on the realised range does not select
exclusion; N20 only bites for fugacities x ≥ q, which never occur. Item 11 (Molien measure,
derived given N20) inherits this. No proposal yet: N20 needs another reason (or a no-go). Next
lead: the q-difference equation of the slot (SlotDividedPower.lean) on the whole x-line, and
whether the bosonic slot fails the divided-power expansion E(x) at x = −q.

### N17, N18

No narrowing in this pass. Leads kept: N17 from the K_0 additivity of the slot gas (each slot
site a TL idempotent; is the slot functional a state on K_0 of the slot algebra?); N18 from
E_Z on connected sums (E_Z of a #-sum word is the tensor of the pieces' averages on the
channel decomposition, which would make the chart multiplicative and f additive only up to
the slot nonlinearity).

### N17: the logarithm in the slot functional is forced (Dec 5, M5)

`QOU/MassTheory/SlotLogUniqueness.lean` (any commutative ring, division-free, sorry-free). Write
each slot site's factor as 1 + t (t = x q^{−(2m+1)}). Combining two independent sites multiplies the
factors: (1 + s)(1 + t) = 1 + (s + t + st), the multiplicative formal group law Ĝ_m (corpus
prop. aether-parameter-formal-group). Suppose a slot functional F ∈ R⟦t⟧ is additive over independent
sites, F(s + t + st) = F(s) + F(t). Then F(0) = 0 (`primitive_coeff_zero`),
(b+1)F_{b+1} + bF_b = 0 (`primitive_coeff_rec`), and (n+1)F_{n+1} = (−1)ⁿF_1
(`primitive_coeff_cleared`). So F = F_1·log(1 + t): every morphism Ĝ_m → Ĝ_a is a multiple of the
logarithm (Hazewinkel 1978 §1.6). Existence is already on main (`logOnePlus_subst_mulLaw`). The one
free datum F_1 is the slot scale h.

So N17's logarithm is derived. What N17 still chooses is that the slot sites are independent (their
factors multiply) and that a slot's cost depends on the slot only through its factor. The same
argument covers the bosonic slot product, so N20 is untouched. Count unchanged; a rewording of N17
needs the owner's tap.

### Markov stabilisation on the centre chart (bean qou-jkyz): not fixed, and no longer universal

Probe `computations/probes/mtower/m5_centre_stab_probe.py` (output `m5_centre_stab_probe.K3.out.txt`,
q₀, k = 1..3). It evaluates R̂^Z_k on W and on W σ_n^{±1}. The stabilisation code was checked
against the herm chart, which reproduces the known universal factor c₊ = 3.0051383 at k = 1
(4.4977 at k = 2) for every word.

| word | k | R̂^Z | stab₊ ratio | stab₋ ratio |
|---|---|---|---|---|
| σ₀² (Hopf, meson) | 1 | 1.0259 | 1.9288 | 3.0339 |
| σ₀σ₁σ₀ (electron, also Hopf) | 1 | 1.9786 | 2.1595 | 3.3787 |
| σ₀³ (trefoil) | 1 | 2.1388 | 2.2284 | 3.6907 |
| G cell | 1 | 1.0000021 | 1.3440 | 1.7918 |

Findings:
- The centre chart is a conjugacy invariant, but not a Markov invariant: the stabilisation ratio
  depends on the word, so unlike the herm chart it cannot be normalised by a universal c₊.
- So the centre chart is not a link invariant: the meson σ₀² and the electron σ₀σ₁σ₀ close to
  the same Hopf link and get R̂^Z_1 = 1.026 vs 1.979.
- Production is unaffected: no production piece contains a stabilisation (witness note
  `stabilisation`), and the scored G-cell numbers are unchanged. But the chart may only be called
  a braid-class (conjugacy) invariant, never a link invariant.
- qou-jkyz: first lead was a Markov-compatible average, E_Z composed with the tower conditional
  expectation E_n : TL_{n+1} → TL_n (E_n(x σ_n) = z x for x ∈ TL_n, Jones 1983), so that a
  stabilised word averages back to z times the original.
- **Proved (Dec 5, duality-transfer thread, PR #11693, `QOU/Nuclear/SpectralDualityTransfer.lean`,
  `markov_weights_eq_qdim`, comm ring, sorry-free).** Take a tower trace on the two-row quotients with
  block weights t n m. Clebsch–Gordan tower consistency (t n (m+1) = t (n+1) (m+2) + t (n+1) m,
  t n 0 = t (n+1) 1) plus Markov scaling t n m = sⁿ w m with s·[2] = 1 force w m = w 0·[m+1].
  The Hecke dimensions f^λ run the recursion the other way (the multiplicity swap). So no chart whose
  denominator uses f^λ-normalised block weights, E_Z included, is Markov-compatible, and the only
  Markov-compatible weights are the quantum dimensions: the Markov trace itself. On that trace
  the chart is x = 1. This proves the stabilisation negative above. It also closes the E_Z ∘ E_n lead
  within the theorem's scope (charts built from a tower trace with block weights): anything that
  lead produces is Markov-compatible, so it is the Markov trace and gives x = 1. qou-jkyz is
  therefore a proved no-go, not an open gap. The adopted prime-piece rule (Carl's tap) stays the
  way the chart is evaluated on links.

### N20 lead: exclusion vs boson is one more sign of the same kind as N24 and N25

Termwise, the bosonic slot functional is f_B(x) = −h Σ ln(1 − x q^{−(2m+1)}) = −f(−x), where
f is the exclusion slot functional. So N20 is the choice of the involution x ↦ −x, f ↦ −f, the
same kind of bit as N24 (f ↦ −f on the subtracted form) and, modulo the Gaussian term Θ of F12e,
N25 (x ↦ 1/x acts as f ↦ Θ − f). Divided powers do not separate the two: exclusion gives
E(x) = Σ xⁿ q^{−n²}/(q^{−2};q^{−2})_n, boson gives Σ xⁿ q^{−n}/(q^{−2};q^{−2})_n, and both are
Euler q-exponentials (e_q · E_q = 1 up to x ↦ −x). What separates them is only that E is entire.
So N20, N24, N25 are three generators acting on (x, f), and the binding sign (the stretch ruling)
fixes one product of them. Next: find which products are already fixed by derived facts
(x ∈ (0,1] by Cauchy–Schwarz on the centre chart; vacuum mass 0 by N18), to see how many bits
are really free.

**Applied (owner card 23:36Z, "Apply both rewordings")**: N13 and N25 reworded in `intro-named-choices.md` and `mtower-assumed-principles.md` (item 10); count unchanged.

### Counting the free bits among N20, N24, N25 (M5, Dec 5 00:10Z)

Facts used: x_k = 1/R̂_k ∈ (0,1] (Cauchy–Schwarz on the averaged chart); every variant of the
scored form s·Σ w (g(·) − g(1)) vanishes on the vacuum, so N18's vacuum condition fixes none of
the bits; f and f_B are both increasing, f(1/x) is decreasing.
- **Sign.** The sign of every binding is s(N24) × (orientation sign of N25). N20 does not enter
  it. The stretch ruling fixes this product: one bit, already ruled.
- **Finiteness.** `boson_pole_ge_one` (Lean, CentreAveragingRing): the bosonic slot has poles at
  fugacities x = q^{2m+1} ≥ 1. Evaluated at R̂_k ≥ 1 (the orientation N25 rejects) it meets them
  (q₀^1 ≈ 1.11 is in the range of R̂); evaluated at x_k ≤ 1 it never does (`boson_slot_factor_pos`).
  So the cell (boson, R̂) is excluded.
- **Count.** 2 × 2 × 2 = 8 sign/statistic/orientation cells; finiteness removes 2; the stretch
  ruling halves the rest: **3 admissible charts** remain, (exclusion, 1/R̂) [production],
  (boson, 1/R̂) and (exclusion, R̂). Caveat on the sign: the register derives the stretch
  criterion (former N22) *from* N24 and N25, so "N24 follows from N25 plus the stretch ruling" is
  the same relation read backwards, and retiring N24 would only move the bit into a restored N22.
  No count change. What is new is the finiteness exclusion: N20 and N25 together are a three-way
  choice, not two independent bits, and N20 is free only in the fidelity orientation. Θ (F12e)
  stays inside the (exclusion, R̂) cell.

### N18 lead: the centre chart is not multiplicative under connected sum (M5, Dec 5 ~01:10Z)

Probe `computations/probes/mtower/m5_connected_sum_probe.py` (output `.K3.out.txt`, q₀). For a
braid connected sum W₁ # W₂ (one shared strand) it prints R̂(W₁#W₂)/(R̂(W₁)R̂(W₂)).

| sum | k = 1 | k = 2 | k = 3 | herm chart |
|---|---|---|---|---|
| Hopf # trefoil | 0.7249 | 0.7549 | 0.8122 | 1 (all k) |
| Hopf # Hopf | 0.9863 | 0.9446 | 0.9092 | 1 |
| trefoil # figure-eight | 0.6999 | 0.6322 | 0.7054 | 1 |

The herm chart is exactly multiplicative under # (so f applied to the whole word versus to the
pieces differs only through the nonlinearity of f, as §2 says). The centre chart is strictly
sub-multiplicative: a connected sum has a higher fidelity than its pieces. Consequences:
- N18 (piece-locality) now carries more weight: without it, the centre chart would give two
  unlinked-but-summed pieces a spurious *anti*-binding under the stretch criterion
  (R̂(bound) < Π R̂(pieces)).
- Lead for M1: the P-cell anti-binding under E_Z may be this effect, if the P-cell bound words
  contain a #-decomposable part that the bond-piece split does not separate. Not checked yet.
- Lead for N18 itself: the defect is a ratio of channel data. If it is a fixed function of
  the pieces' channel distributions (π₁ ⋆ π₂ under fusion), N18 restated on E_Z data might be
  derivable as "f acts on the fusion-convolved channel law".

### Search for a multiplicative chart (owner, Dec 5 01:32–01:34Z: "we need one that is multiplicative, or at least search for one"; "divided powers… trace that has a version of the average… invariants on SU_q for subalgebras and sub-ideals"; "try a quantum Berry center")

Three families tested at q₀ (probes in `computations/probes/mtower/`, outputs beside them):

1. **Group averages over conjugation.** At generic q the image of B_n is dense in the unit group
   of each block (Jones density), so the braid-conjugation average equals the average over all
   units, which is E_Z (uniqueness, `CentreAveragingRing.tracial_eq_smul_trace`). E_Z is not
   multiplicative (connected-sum probe above). So no conjugation-invariant *group* average is
   multiplicative. The herm chart (no average) is exactly multiplicative but not conjugation
   invariant.
2. **Coloured-Jones monomials** (`m5_multiplicative_chart_probe.py`, `m5_monomial_search.py`).
   Each Jt_j = J_j/[j+1] is a link invariant and multiplicative under #, so every Laurent monomial
   Π Jt_j^{e_j} is a chart invariant under both Markov moves, conjugation and #, equal to 1 on the
   unknot (checked: ratio exactly 1 on Hopf#trefoil, trefoil#fig-8; Hopf σ₀² = σ₀σ₁σ₀). But none
   keeps the fidelity bound: e.g. R^top_k = Jt_{2k}/Jt_k² is 0.66 on Hopf and 1.12 on fig-8 at
   k = 1, and a search over e_j ∈ [−2, 2], j = 1..4 finds **no** monomial with R ≥ 1 on nine
   test links (Hopf±, trefoil±, fig-8, T(2,4), 5₁, G cell, P cell). So multiplicativity plus
   link invariance costs the Cauchy–Schwarz bound x ≤ 1 (N25's domain).
3. **Drinfeld-centre / braid-axis average** (`m5_axis_centre_probe.py`). The centre data t_J is
   the annular (solid-torus) closure; pairing it with a meridian of colour a around the braid axis
   gives G_a = Σ_J [(a+1)(J+1)] t_J, an invariant of closure ∪ axis. a = 0 is J_k (multiplicative,
   Markov). For a ≥ 1 it is neither: #-ratio 1.01–1.16, stabilisation ratio 1.04–1.73 (k ≤ 2,
   a ≤ 3). This also explains the stabilisation defect of E_Z: its data are solid-torus
   invariants, and stabilisation is not a solid-torus move.

Conclusion so far: among averages, multiplicativity under # comes only from the plain trace (a = 0)
and what is built multiplicatively from it, and those lose x ≤ 1. Remaining routes: (i) E_Z on each
prime piece of the canonical decomposition, extended multiplicatively (multiplicative by
construction; uses N18); (ii) coideal (q-Onsager) subalgebras of U_q(sl₂), whose commutants are
blob / type-B TL algebras with their own Markov traces (annular, Geck–Lambropoulou); (iii) monomial
charts with the domain question of N25 reopened.
4. **Barycentric (owner "quantum Berry center" = barycentric).** Take the channel law
   π_J = [J+1] t_J / J_k(W) as barycentric coordinates on the simplex of channel idempotents, with
   barycentre the Plancherel law μ_J = [J+1] d_J/[k+1]ⁿ. The centre chart is already a distance from
   the barycentre: 1/x^Z = 1 + χ²(π‖μ). `m5_barycentric_probe.py` tests the Rényi family
   (α = ½, 1 (= exp KL, the log / divided-power form), 2, 3): on Hopf # Hopf the #-ratio is
   0.95–0.995, not 1; on most words π has negative entries (t_J < 0), so the log barycentre is
   not even defined. The channel law is a signed measure, so barycentric divergences are the
   wrong tool unless a positive law is found first.
5. **Geometric barycentre of the spectrum (Fuglede–Kadison determinant).** Δ_τ(W) = exp τ(log|W|)
   is the τ-weighted geometric mean of the spectrum, conjugation invariant and multiplicative for
   *every* product, Δ(AB) = Δ(A)Δ(B) (Fuglede–Kadison 1952). But a conjugation-invariant
   homomorphism from B_n to the positive reals factors through the abelianisation B_n → ℤ, so on
   braid words Δ = Δ(σ)^{writhe}: only the writhe survives. Multiplicativity under all products is
   too strong; the right requirement is multiplicativity under # only.

So far the only #-multiplicative, conjugation-invariant charts found are the coloured-Jones
monomials (family 2), which lose x ≤ 1, and E_Z applied per prime piece (route (i)), which is
multiplicative by construction.

Check for route (i): the production bound pieces are `bond(0) + shifted(Y, 1)` with
bond(0) = (σ₀σ₁⁻¹)³ on strands 0–2 and Y on strands 1–3. The two parts share *two* strands
(generator σ₁ occurs in both), so the bound word is not a visible braid connected sum, and the
sub-multiplicativity of the centre chart under # does not act on it directly. Correction to the lead
sent to M1: the P-cell anti-binding is not explained by a hidden # in the bound words, at least not
a visible one. The nucleon words p, n, G are 3-strand closures (G is the Borromean rings, prime).
So route (i) leaves production unchanged; it would only fix the rule for composite words.

### Adopted (owner card 01:46Z): the averaged chart per prime piece; the others kept as backups

Owner, card "Centre average per prime piece" (cmsg_01CLiYvjTLE97k3bqmy2GDQMH761WyzRSwihYQLVXuREn1),
then *"Keep others as backup"* (01:46:35Z). Applied: `mass-tower-colour-fidelity.md` states
R̂_k(L₁ # L₂) := R̂_k(L₁)R̂_k(L₂) on the canonical decomposition; Lean
`CentreAveragingRing.primeLocalChart_mul`, `primeLocalChart_nil`, `one_le_primeLocalChart`
(multiplicative, unknot 1, x ≤ 1 kept). Production pieces are prime: no number changes.
Backups, in order: (1) herm chart, `QOU_MTOWER_CHART=herm`; (2) coloured-Jones monomials
(exact link invariants, lose x ≤ 1); (3) coideal (q-Onsager) traces, untested; (4) SSS averages
(route 2).

### "Divided powers average" (owner 01:46:54Z): second divided-power moment, negative

Under E_Z each block keeps only its first moment t_J/d_J. The next divided-power moment,
E_Z(γ₂(W)) = tr(W_J²)/(2 d_J), gives the conjugation-invariant chart
R^dp_k = [k+1]ⁿ J_k(W²)/J_k(W)² (`m5_dp_moment_chart_probe.py`). It equals R^Z on 2-strand words,
fails x ≤ 1 on the G cell (R^dp_1 = 0.9971), is not Markov (stabilisation ratio 1.25–10.5) and not
multiplicative (#-ratio 0.81–0.98). Negative; kept only as a record.

### "q divided powers" (owner 01:47Z): the q-divided-power average

The centre average divides block J by the integer d_J, which is not a divided-power denominator
(`isUnit_card_of_tracial_state`). Its q-analogue, the balanced q-ballot number (q-hook formula; at
k = 1, M_J is the two-row module (n−m, m), J = n − 2m),
d_J(q) = [n]_q! [J+1]_q / ([m]_q! [n−m+1]_q!),
has an inverse whose only denominators are q-factorials and q-integers, i.e. it lives in the
q-divided-power ring. With the Cauchy–Schwarz normaliser Σ_J [J+1] d_J(q) in place of [2]ⁿ, the
q-averaged chart keeps x ≤ 1 by construction and is conjugation invariant (it uses only the traces
t_J). Probe `m5_q_divided_average_probe.py` (k = 1, q₀):

| word | R^q | R^Z |
|---|---|---|
| Hopf σ₀² | 1.025851 | 1.025851 |
| Hopf σ₀σ₁σ₀ | 1.983946 | 1.978614 |
| trefoil | 2.138803 | 2.138803 |
| fig-8 | 7.757415 | 7.743644 |
| G cell | 1.0000174 | 1.0000021 |

Near q₀ the q-average is the centre average to 3–4 digits. It inherits the same two defects
(stabilisation ratio word-dependent, 1.35–2.23; #-ratio 0.71–0.99), so the prime-piece rule still
applies to it. Next: (a) k ≥ 2 (q-weighted path counts on the fusion graph of V_k); (b) Lean the
q-hook identity over a commutative ring so 1/d_J(q) is a ring element after inverting q-factorials;
(c) a card on whether the q-average should replace E_Z's integer normaliser in production.

### Which normaliser is derived (owner 01:55Z: "need to derive, justify the correct one")

Owner cards 01:52Z ("Yes, after Lean + k≥2") and 01:54Z ("Kostka–Foulkes, clear denominators"),
then *"Others as backup"* and *"Need to derive justify correct one"*. Before wiring, the derivation:

1. **Within a block the normaliser is forced to be the integer d_J.** The average is unital
   (E(1) = 1) and conjugation invariant. Lean `CentreAveragingRing.tracial_state_eq`: a tracial
   functional with φ(1) = 1 on a block of dimension d is φ = tr · d⁻¹. A normaliser d' ≠ d gives
   φ(1) = d/d' ≠ 1. So the q-normaliser cannot sit inside a unital conjugation-invariant average.
2. **Across blocks the weights are forced by N13.** N13 (owner 23:36Z) says the centre state is
   Markov, so block J carries weight [J+1] (the quantum dimension of V_J), and the chart is
   x = (Σ[J+1] t_J)² / (Σ[J+1] d_J · Σ[J+1] t_J²/d_J).
3. **Where the q-hook does appear canonically:** the canonical symmetrising trace of the Hecke
   algebra, τ_H(T_w) = δ_{w,1}, has block weights proportional to the generic degrees D_λ(q), and
   at k = 1, λ = (n−m, m), D_λ(q) is exactly the q-hook product d_J(q) (balanced). So the q-ballot is
   a block *weight* of a different trace (the Hecke trace instead of the Markov trace), not a
   within-block normaliser. Using it would mean changing N13 (Markov → Hecke), a register change.
   A within-block q-normaliser would instead need a KMS (twisted) state tr(D_J ·)/tr(D_J) on M_J,
   which is not conjugation invariant (only under units commuting with D_J).
4. **Divided-power friendliness without a q-normaliser.** `chart_cleared` shows the chart with the
   integer d_J is N/D over R[1/D] for one element D, so no block dimension has to be inverted on its
   own.

Result: the derived normaliser is the integer d_J (with Markov weights). The Kostka–Foulkes and
cable q-hook normalisers are implemented in `computations/qnormaliser.py` as backups
(`QOU_MTOWER_QNORM=kf|hook`; default `int`), not wired into production. Lean for them: `qint_sub_eq`
(q-hook = Gaussian difference up to q^m) and `ballot_hook` (d_J(1) = d_J at k = 1).

### M5 for M1: a bounded Brunnian coupler share from the Markov state (Dec 5)

M1 (#11613, `m1_brunnian_weight_probe.py`) found that the Markov expectation of the Brunnian coupler,
ρ_k = τ(S β)/τ(S), is unbounded and changes sign at q₀ (³H: 0.72, −0.08, 5.6e3, …). It read this as
the Markov state not being positive at real q₀. This section shows it is not that. The block weights
[J+1] are positive at every real q > 0. In the path basis (`mtower_fusion_engine._ops`) and in the
unitary-normalised trivalent basis (the q-6j route), every letter is a symmetric matrix (checked to
1e-108 at k ≤ 3). So τ(Aᵀ B) is a positive inner product, and the transpose of a word is the
reversed word. ρ_k only says that β is not a contraction at real q.

The bounded share needs no new datum. It is the squared cosine
s_k = τ(Sβ)² / (τ(SSᵀ) τ(βᵀβ)), and 0 ≤ s_k ≤ 1 is weighted Cauchy–Schwarz. The Lean is
`QOU/MassTheory/CouplerShareCauchySchwarz.lean` (`weighted_cauchy_schwarz`, `share_num_sq_le`;
ordered commutative ring, sorry-free). The symmetric-letter basis is a numerical input and is not
proved in Lean. Probe: `computations/probes/mtower/m5_coupler_cs_share_probe.py`, which runs on top of
#11613. K = 3 output:

- ³H: s₁ = 4.06e-3, s₂ = 2.09e-9, s₃ = 5.26e-12
- ³He: s₁ = 5.62e-3, s₂ = 1.32e-9, s₃ = 2.00e-10
- No block has a negative norm entry.

Nothing is wired and nothing is adopted. Whether u₃ should use s_k as its mixture weight is M1's
call, and it needs Carl's tap if it changes a scored row. It must not be chosen by its miss.

## N17 with tied fugacities: two slot levels suffice (2026-12-07)

Thread "Strangle the mass-tower named choices N16 to N25" (epic qou-nt06). Builds on PR 11733
(`SlotLogUniqueness.lean`, the logarithm is forced for independent sites).

**Literature first.** Cauchy's logarithmic equation f(xy) = f(x) + f(y) has only the logarithm
among measurable solutions (Aczél, *Lectures on Functional Equations*, 1966, §2.1). Over a
ℚ-algebra a morphism of formal groups Ĝ_m → Ĝ_a is fixed by its linear term (Hazewinkel 1978
§1.6, used by PR 11733). Neither treats the case where the two arguments are tied to one variable,
which is the slot's case: every slot level m sees the same fugacity x, with weight a_m = q^{−(2m+1)}.

**Result** (`QOU/MassTheory/SlotLogTiedFugacity.lean`, any commutative ring for the uniqueness,
ℚ-algebra for the logarithm; sorry-free, axioms propext, Classical.choice, Quot.sound only).
Let a functional F of the slot factor be additive over two levels at one fugacity:
F(x(a + b + abx)) = F(ax) + F(bx) in R⟦x⟧ (`TiedAdditive`). If (a + b)ⁿ − aⁿ − bⁿ is a
non-zero-divisor for n ≥ 2, F is fixed by its linear term and F(0) = 0 (`tied_unique`), so over a
ℚ-algebra F = F₁·log(1 + t) (`tied_eq_smul_log`). On positive weights over an ordered ring the
condition holds (`tied_reg_of_pos`); the levels m = 0, 1 give a = q⁻¹, b = q⁻³ > 0.

**What changes for N17.** The hypothesis of PR 11733 (additivity for independent formal
fugacities, a two-variable identity) is replaced by additivity for two actual slot levels of the
same slot. N17 still chooses that the cost of a set of slot levels is one function of their joint
factor, additive over disjoint sets of levels. That is extensivity over independent parts, the
same kind of principle as N18 (mass additive over split components and prime pieces). The
difference is the clause "one function of the joint factor", which N18 does not have: on links
the mass is not a function of the multiplicative chart (`no_additive_slot_law`, 2026-12-05 attack
doc). So N17 and N18 are one principle on two decompositions only if that clause is stated with it.
Count unchanged; a merge of N17 into N18 needs the owner's tap.

## N20 and N25 as one totality principle (2026-12-07)

Thread "Strangle the mass-tower named choices N16 to N25" (epic qou-nt06). Carries out the
recommendation of `2026-12-05-mass-tower-choices-n18-n20-n25-attack.md` (merge N25 with the N20
totality statement).

**Literature first.** The corpus sources are the 2026-12-05 attack doc (totality in q for N25, the
real zero of the Borromean Markov numerator, `exists_omegaNum_zero`), the M5 count above (3
admissible cells of 4 after finiteness), and `CentreAveragingRing.boson_slot_factor_pos` (boson
factors are positive on x ≤ 1). Outside: the Euler/Rothe q-exponentials (exclusion E(x) is entire,
boson e_q(x) has poles at x = q^{2m+1}); real zeros of Jones-type polynomials (left trefoil). No
source states totality as a selection rule for a mass formula.

**Result** (`QOU/MassTheory/MTower/SlotTotality.lean`, ordered commutative ring, division-free,
sorry-free; axioms propext, Classical.choice, Quot.sound). One class `MassTotality ω e s o`: the mass
formula is defined at every admissible parameter value, in two directions: (i) no slot factor
1 ± x·p vanishes on fugacities x ≥ 0 for any level weight 0 < p ≤ 1; (ii) on a reference word the
denominator of the chart argument (e for the fidelity ω²/e, ω² for R̂) is nonzero at every q > 1.
`totality_iff`: if e > 0 on q > 1 and ω has a zero at some q > 1, then MassTotality s o ↔
s = exclusion ∧ o = fidelity. Boson fails (i) at x = 1/p; the inverse orientation fails (ii) at the
zero of ω. Each direction is needed (`directions_independent`). For the production Borromean core the
two hypotheses are `energyNum_pos` and `exists_omegaNum_zero` (the one archimedean input, IVT on the
palindromic sextic, in `NamedChoiceAttackN18N25Real.lean`). The sign bit (N24 × orientation sign, the
stretch ruling) is not part of it.

**What changes.** N20 and N25 become one named choice, the totality principle, with the production
cell derived from it. Proposal: count −1 (retire N25 into N20 reworded as "totality"). Owner's tap;
until then the register is unchanged. Caveat: direction (i) asks for the whole half-line x ≥ 0,
while the chart only realises x ∈ (0, 1]; that is the content of the principle, not a derivation
(M5 flag above stands: positivity on the realised range alone does not select exclusion).

## qou-wp3y follow-on (2026-12-18): the weak label V ⊗ V* separates W/μ and Z/τ

Lean `QOU/MassTheory/WeakAdjointLabel.lean` (Mathlib). For U_q(sl₂), V* ≅ V and V ⊗ V* ≅ V₂ ⊕ V₀,
so a boson strand (label 𝟙 ⊠ V⊗V*, read as its 2-cable) evaluates as the sum over the summands of
each component. W = σ₁⁴, Z = σ₁⁶ are T(2,4), T(2,6) with both components coloured V ⊗ V*; μ, τ
are the same links coloured V, V. Two-colour traces from `LeptonTwoColourTorus` (Rosso–Jones,
cited). Separator: the h² coefficient of log(J/U), which no monomial normalisation and no unlink
normalisation changes.

| pair (link) | boson, V ⊗ V* | lepton, V |
|---|---|---|
| general T(2,2k) | 6k² | 3k²/2 |
| W / μ, T(2,4) | 24 | 6 |
| Z / τ, T(2,6) | 54 | 27/2 |

Proved for every k: `boson_kappa_two`, `lepton_kappa_two`, `boson_ne_lepton` (k ≥ 1), `W_ne_mu`,
`Z_ne_tau`; the boson multiset has 16 terms and no h¹ term. `boson_reads_double_lk`: a boson on
T(2,2k) has the h² coefficient of a lepton of linking number 2k (the 2-cable doubles the linking
between the bundles' strands, and only the V₂ ⊗ V₂ summand pair contributes). Caveat checked in
Python: the V⊗V*-coloured Hopf link has the same h² coefficient as the V-coloured T(2,4), but the
two normalised traces differ as polynomials, so higher cumulants separate them.

Gap move for qou-wp3y: the labelled trace now separates all three coincidences. Meson/electron
by the colour factor (N30, `meson_colour_factor_ne_one`), and W/μ, Z/τ by the weak label (this
file). No new named choice: the label V ⊗ V* was already part of def:labelled-mass-trace; this
makes its evaluation explicit. Nothing is scored, since no row uses the labelled mass yet.
## U-qJ (2026-12-19): the nucleon colour trace is Habiro's Borromean formula

Literature first. Habiro, *On the colored Jones polynomials of some simple links*, RIMS Kôkyûroku
1172 (2000) 34–43 (library `1172-3`, Results), gives the coloured Jones polynomial of the
Borromean rings as a terminating sum. The production nucleon G = (σ₀σ₁⁻¹)³ closes to the
Borromean rings, and the production engine matches the formula with the sign (−1)^i and a = q:

J_k(G) = Σ_{i=0}^{k} (−1)^i h^{4i} ([k+i+1]!/[k−i]!)³ ([i]!)²/([2i+1]!)²,  h = q − q⁻¹.

Probe `computations/probes/mtower/uqj_borromean_habiro_probe.py` (preregistered: relative 1e-40).
It matches the fusion engine at q₀ for k = 1..20, with worst relative difference 9.3e-69
(output `uqj_borromean_habiro_probe.out.txt`). This independently checks the production engine at
every production colour, which is new: until now it was only cross-checked against F6b for k ≤ 3.

Structure (Lean `QOU/MassTheory/NucleonColourCyclotomic.lean`, comm ring with q a unit, sorry-free):
`brace_pair` gives {a+j}{a−j} = x_a − y_j, so J_k(G)/[k+1]³ is a polynomial in the one colour
variable x_k = q^{2(k+1)} + q^{−2(k+1)}, written in the Habiro basis ∏_{j≤i}(x − y_j).
`habiro_basis_eq_aw` identifies that basis with the Askey–Wilson basis (az, a/z; q²)_i, where
z = q^{2(k+1)} and a = q². So the colour recurrence sits at the top of the q-Askey scheme
(Askey–Wilson / q-Racah), not at the little q-Jacobi or q-Bessel level the row asked about.

Consequences:
- The sum alternates. At real q₀ it cancels heavily (max|term|/|J| ≈ 14 to 32 for k ≥ 5), and
  J_k(G) changes sign (J₅ = −33.9, J₈ < 0, J₁₀ < 0). The engine reproduces these signs, so they
  are not numerical artefacts.
- J_k(G) is exact in O(k) terms, so no recoupling engine is needed for the nucleon trace itself.
  The centre chart still needs the per-channel traces, and the 4-strand bond words are not
  Borromean, so production still needs the engine there.
- Bean `qou-mtrc` (the q-holonomic recurrence for the tail): no longer needed for the tail, which
  is bounded by `ColourTailBound` (F8). The recurrence now exists explicitly (q-Zeilberger on a
  q-hypergeometric summand; Garoufalidis–Lê 2005 guarantee one).

## U-Pf (2026-12-19): closed, derived given N18

Re-check of row U-Pf against main after the M2 thread's merges. Nothing new is chosen; each piece
of the row is now a result on main that rests only on named choices already in the register.

- **P_f.** `prop:mtower-verma-origin` is a proposition, not a conjecture: given extensivity on the
  levels of a slot (N18, assumed principle 2) and the derived levels K_m = q^{−(2m+1)}
  (`FramingLevels.lean`), every slot coefficient is s^{n+1}/(n[n]_q), bar invariant for either
  statistic s = ±1 (Lean `SlotBarCovariance.slot_coeff_bar_invariant_any_statistic`,
  `Backing.MtowerVermaOrigin.mtower_verma_origin`; level sum as a formal power series in t = q^{−1},
  no limit).
- **Log-det radial form.** The K-normalised log-determinant over M(−ρ) and slot-level additivity are
  one premise (owner tap 01:27Z Dec 19, decision cmsg_01CLiYvjTLE97k3bqmy2GDQM4iC897XxmwWDg1QpDabpLz;
  `docs/audits/2026-12-19-n18-one-slot-premise.md`; Lean `SlotFockTrace.det_one_add_prodMap`,
  `cost_union`, `SlotLogUniqueness.primitive_coeff_cleared`). So it is N18, not a separate input.
- **Verma weight.** Among lowering ladders of highest weight λ, P_f holds only at λ = −1 when q has
  no torsion (PR 15453, Lean `MTower.VermaWeight.bar_covariant_iff`). The module is forced, not chosen.
- **Statistic.** Exclusion vs bosonic is N20 (totality, item 5), one sign: the bosonic slot at q is the
  exclusion slot at −q (`SlotStatisticSwap.exclusion_neg_eq_bosonic`). Production fugacities lie in
  (0, 1), so this sign changes no production value.

So U-Pf leaves table B. Its content is carried by N18 and N20, which stay in table A as choices.
Not closed by this: the strand-tower route to the radial levels stays refuted
(`SlotTransport.functional_affine`), which is a negative result, not an open input.

## N20 after the sign-bit rulings (2026-12-19): no further narrowing

Question: do the Dec 18 sign-bit rulings (one bit, the deck q ↔ q⁻¹; the root q > 1 clause of
the calibration) settle N20, the slot statistic?

No. `SlotStatisticSwap.exclusion_neg_eq_bosonic` shows that the slot depends on a pair: the per-level
factor ℓ (exclusion ln(1 + y) or bosonic −ln(1 − y)) and the sign of the level ladder
(±q^{−(2m+1)}, type 1 or type −1 Verma module). Only their product is visible, since
(exclusion, −ladder) = (bosonic, +ladder). The ladder sign is already fixed by the definitions: the
levels are the de-framing by θ = +q² (`FramingLevels.theta_plus_field`, `level_weight_eq_deframing`), and
the calibration's root clause fixes q > 1. Neither fixes ℓ. N18 does not fix ℓ either:
`SlotLogUniqueness` forces the cost to be the logarithm of the joint factor, but whether a level's own
factor is 1 + y (exterior Fock trace) or (1 − y)⁻¹ (symmetric) comes before that. So N20 stays as one
bit, now located exactly: the per-level Fock factor, exterior or symmetric. Production values do not
depend on it (all x_k ∈ (0, 1)).

N13 is no longer a choice in the register (cited premise, Ocneanu–Jones Markov trace), and the
Markov-compatible chart is a proved no-go (PR 11693), so there is nothing to narrow there.

Active mass-tower choices after this pass: N18 (extensivity) and N20 (one bit, the per-level Fock
factor). Remaining table B rows owned here: U-mes (separated; adoption is the owner's core-definition tap).

## Refresh after the Dec 19–25 merges (2026-12-25)

**N20: retired.** PR 18345 narrowed totality to two requirements, and PR 18966 closed it into the
exclusion principle, a cited premise (the former N36). Each slot level is read on the exterior side,
with graded factor 1 + xK_m of Λ(ψ), ψ² = 0. This matches the 2026-12-19 location of the bit
(the per-level Fock factor); the bit is now supplied by the cited premise, not chosen.

Check that the q* argument uses no measured input: it does not. The register's argument uses only the
Borromean Markov core t(q, q⁻¹) = 3 − h⁴[3]_q. Then t(1, 1) = 3, and at q = 2 (h = 3/2, [3] = 21/4)
t = 3 − 1701/64 = −1509/64, so t has a real zero q* in (1, 2). Recomputed here: q* = 1.5733442412.
Totality asks for the slot at every q > 1, so the argument concerns the whole half-line, not the pin q₀.
No calibration and no measured value enters.

**N18: still a choice, narrower.** It is held by the other swarm (workers W2, W5), so this ledger only
records where it stands.
- PR 19011: the Markov trace is multiplicative under ⊔, so any strictly monotone logarithmic readout
  gives M(∅) = 0 and split-union additivity. Quadratic and saturating valuations are excluded.
- PR 19182 (`QOU.StandardModel.N18N32VermaShiftUniquenessAndConvergenceLock`): the coefficient
  equation k[k]_q c_k = (−1)^{k−1} with c₁ = 1 fixes every slot coefficient; the Verma shift exponent
  s = 2 is forced; finite-level N24 passivity holds.
- PR 19215: links the Verma log-determinant reading to N18 (the 2026-12-19 one-premise ruling).
- PR 18998: N-table independence and countermodels, including for N18.

What N18 still assumes after these: that the cost is additive over the levels of a slot, read through a
logarithmic readout. Extensivity on link pieces through one-row or one-column cables, and under ⊔, is a
theorem; through a mixed-shape cable no extensivity is chosen.

**U-mes**: unchanged. It waits on the owner's core-definition tap.

**Tower results to cite** (all merged): PR 18608 (the Markov trace on the Hecke tower is positive),
PR 18679 (the Euler characteristic doubles at each brane level; closes issue 18677), PR 17664 (exact
tower evaluation modulo primes, with rational lifting), PR 17083 (μ₀ = E₀; no free energy unit),
PR 17239 (fitted-E₀ producers moved to the bin).

Open in this ledger after this pass: N18 (choice, other swarm) and U-mes (owner's tap). (Superseded the same evening: N20 was reopened, see the evening section.) Every other
row is closed, derived, cited or owned by another thread.

## N20 reopened, and two binding results that touch table B (2026-12-25, evening)

**N20 is a choice again.** The register reopened it at 15:55Z, after this ledger's morning refresh. The
PR 18966 closure read each slot level on the exterior side through the cited exclusion premise, but it
used totality itself as an unnamed input, it dropped the second requirement of the PR 18345 narrowing (a
one-generator quadratic level algebra), and nothing proved carries the cited premise to slot levels. The
morning section's q* check still stands: the sign change of t(q, q⁻¹) = 3 − h⁴[3]_q uses no measured
input. What it supports is the need for an exterior reading somewhere on (1, 2), not the closure.

Neither binding result below changes a count. Both are preregistered probes, and nothing in production changed.

**U-bond (bond selection): least action and fewest crossings are different rules on bonds.**
PR 19233 (`computations/probes/least_action_agreement/`, issue 16232) tests `conj:least-action-principle`
against the fewest-crossings rule. On positive words the two agree exactly: on all 84 gluon words and on
the covalent bonds built from σ₄, σ₅, σ₆, the dequantised action deg_q tr_M(T_w) equals the crossing
count, as prop:positive-word-degree says, and both pick σ₅². On the full photon alphabet, with the letters
V_s = σ_sσ_{s+1}⁻¹, they disagree. Least action picks V₅V₄ (degree −2) in order pe and a four-way tie at
degree −1 in order ep, while fewest crossings picks σ₅². This does not refute the conjecture, which is
stated on positive feasible sets. It does mean least action does not settle the bond under the full
photon alphabet (rem:ilp-covalent-bond) without restricting to positive bonds, so it cannot replace the
bond choice N11 on its own. The evidence note is on the conjecture (PR 19483).

**U-mb (missing strong binding): the helium-4 pairing term stands in for it.**
PR 19489 (`computations/probes/he4_pairing_double_count/`, issue 18788). On a level with one pair slot,
the pairing energy is the pair's own interaction: the Ω = 1 case of `pairingEnergy` in
`QOU/Nuclear/QuasiSpinSeniorityStaggering.lean` gives −G. The production helium-4 tetrahedron already
holds 2·b_like = 3.5910 MeV in its two like bonds and adds 3/4·w_tet = 2.5448 MeV of pairing on top.
If the like bond is that pair's interaction, 71 % of the added term is counted twice. Removing it moves
every Q_α by exactly −2.5448 MeV and raises the Q_α median error from 17.93 % to 68.03 %. The term is
therefore doing the work of binding the bond network does not supply, which is the U-mb datum. Whether
production keeps it is left to the derived-terms work and the owner's card.

Also checked: issue 18668 (pair term split into its disconnected and connected parts) was done by PR 18669,
which reached main through PR 18632. The disconnected (M − 1)Σg part carries the A² growth, and the
heavy-nucleus gap sits in the bond term and its scale. The issue is now closed.

## N18 and N20 share one premise (2026-12-26)

PR 19844 (`computations/probes/n18_braided_fock_levels/`, preregistered) and the note
`docs/audits/2026-12-26-n18-n20-one-level-premise.md`. The joint factor ∏(1 + xK_m) that N18's slot clause
uses, and the product of exterior factors that route 2 of reopened N20 needs, both require that
distinct levels of a slot exchange by a scalar flip. With the slot module's own braiding the braided
exclusion algebra of the Verma slot M(−1) allows at most two occupied levels (exact to depth 12), and
that model is positive too, so the premise is not supplied. With a scalar flip the subset basis and the
joint factor follow over any commutative ring (Lean on branch `claude/n18-skew-exterior-levels-lean`,
waiting on the owner's card). No count change: N18 and N20 stay open, now with one shared premise named.

## U-mb, many-body coupler: re-measured, and literature (2026-12-26)

Bean qou-nyo9, claimed by this thread. On main, three routes now fail to supply the three- and
four-nucleon cell terms: the Turaev–Viro sum with the ruled bond label (`octahedral_edge_label`: zero
cell energy), the exact cup–cap trace (`literal_cells_a4`: under 0.5 MeV), and the tower cell cumulants
(`computations/probes/tower_cell_cumulants/`, 2026-12-24: wrong-sign three-nucleon cells, a four-nucleon
cell a tenth of the data's). Piece-local cost fixes 3H/2H = 2 and 4He/2H = 3 by construction
(`AmeBindingNotPairwise`), and the closed chain web is sub-additive (PR 11613).

**Literature.** In the effective field theory of short-range two-body forces, the three-body system
cannot be renormalised with two-body input alone. A three-body contact term with its own parameter is
required at leading order, and it is not fixed by two-body data (P. F. Bedaque, H.-W. Hammer and
U. van Kolck, "Renormalization of the three-body system with short-range interactions", Phys. Rev. Lett.
82 (1999) 463, doi:10.1103/PhysRevLett.82.463, arXiv:nucl-th/9809025). The topological reading of
three-body binding without two-body binding as Brunnian structure is N. A. Baas, "New states of matter
suggested by new topological structures" (arXiv:1012.2698), and Baas, Fedorov, Jensen, Riisager and
others, "Higher-order Brunnian structures and possible physical realizations" (arXiv:1205.0746). These
give context, not a weight.

**Reading.** This matches what the corpus found. A many-body coupler is an independent input in the
standard theory as well, so the U-mb datum is a premise to name, not a missing derivation from the bond
weights. No candidate weight is proposed here, and none is fitted. A premise for it would be an owner
decision.

**U-mb premise, not adopted (2026-12-26).** The exact form, cell locality plus covariance by cell type, is
in `docs/audits/2026-12-26-many-body-coupler-premise.md`. Carl chose "Don't add it, record it" (owner
card, 14:15Z). U-mb stays an open unknown and the register count is unchanged.

## Refresh (2026-12-27)

- U-H and U-chi were stale. They now cite the later rulings: the Higgs doublet reading (2026-12-26) and
  the one-bit sign ledger (2026-12-18). Neither changes this ledger's count of mass-tower choices.
- N18: the slot clause is now two inputs, the level premise and a log readout of the joint factor.
  Additivity over levels follows from these, and no level cluster term of two or more levels survives
  (Lean `MathlibExt/SlotLevelLogCluster.lean`, PR 20394, owner card 2026-12-27 03:11Z). Separately, the
  nuclear n-body term already reads energies through the log of the Markov trace (`def:cluster-n-body-term`,
  owner card 2026-12-26 23:20Z). That is the same functional form, applied to nuclear cores rather than
  slot levels, so it does not by itself close N18's log readout on slots.
- Open rows owned here: N18 (log readout and level premise, both named) and N20. U-mb is recorded as
  not adopted (2026-12-26). U-1's proton side, U-ud, U-gen and U-bond are owned by other threads.

**U-ud folds into the n–p cell divisor (2026-12-27).** This was checked with the thread "Close the
n–p splitting conditional", which has nothing in flight on μ_u or μ_d.
- In the tower, μ_u and μ_d enter only as μ_d − μ_u = (m_n − m_p)/κ, with κ = (q⁴+1)/(q(q²+1)). So the
  row is one number, not two.
- The n–p split of the convention-D cell depends on one open choice, the per-state divisor: the
  classical count d_μ/[2]³, or the quantum weight Ω(P_μ). The quantum weight gives a split of 0, and so
  does normalised-trace uniqueness on End(W_μ) (proton-12 thread, 2026-12-26). Carl chose "Keep the mixed cell, named"
  (owner card 2026-12-26 12:39:04Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQMUGWimYyVdj6kRkJzkbYyZn),
  recorded in PR 19865: K stays in the observable and the classical count 3 divides. That fixes μ_d − μ_u. So U-ud is that choice, read
  through κ, and not a separate unknown.
- This agrees with the 2026-11-21 no-go (`docs/audits/2026-11-21-per-quark-flavor-split-not-derived.md`).
  There, every U_q(sl₂)-symmetric differentiator gives a split that vanishes to first order, and a
  nonzero split needs a datum that breaks the symmetry. The classical count d_μ is such a datum: it is
  not a quantum dimension. The U_q-invariant normalisations give 0, as the no-go predicts.
- Fitting μ_u or μ_d to the 1.293 MeV split would hide the divisor freedom. It is not done.
