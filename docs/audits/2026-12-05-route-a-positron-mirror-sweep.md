# Route A sweep: blocks that read the positron as the mirror word (bean qou-nt10, 2026-12-05)

Owner card 2026-12-05 08:41Z, *"Route A: weights flip"* (PR #11720,
`docs/audits/2026-12-05-borromean-vs-positive-quark-crossings.md`): the antiparticle is
the dual-weight map, word unchanged; reversing every crossing is time reversal. This note
records the derivation check of every downstream site that still read the positron as
the mirror word $\sigma_0^{-1}\sigma_1^{-1}\sigma_0^{-1}$, or the antiparticle as crossing
reversal. Stacked on PR #11720.

## Literature first

- **Antiparticle = conjugate (dual) object.** In algebraic QFT the antiparticle of a
  superselection sector is its conjugate sector (Doplicher–Haag–Roberts); in a rigid
  braided category this is the dual object $V^*$, with the evaluation/coevaluation maps as
  pair annihilation/creation. Route A's "dual weights, same word" is this reading.
- **Mirror = orientation reversal.** In Reshetikhin–Turaev invariants, the mirror of a link
  is computed with the reversed braiding $c^{-1}$ (equivalently $q \mapsto q^{-1}$), and
  reversing the orientation of a component coloured $V$ equals colouring it by $V^*$
  (Turaev, *Quantum invariants of knots and 3-manifolds*, I.2). For $U_q(\mathfrak{sl}_2)$,
  $V^* \cong V$, so the coloured Jones polynomial cannot see the dual: the antiparticle
  has the particle's trace. This is what Route A gives (positron mass = electron mass,
  exactly) and what the mirror reading did not (the mirror word's normal form differs).
- **Prior art for the old reading.** Helon models (Bilson-Thompson 2005) take the
  antiparticle as the mirror image with twists reversed; that is the reading the owner's
  card retires here.
- In-library: charge conjugation as an antilinear operator on the fibre, not on the
  geometry (Chamseddine–Connes–Marcolli, `arxiv-hep-th-0610241v1`; Dubois-Violette,
  `arxiv-1604.01247v2` §4.5).

## A check on Route A itself: the dual must take the whole weight

`computations/probes/named-choices/route_a_dual_weight_charges.py` (exact, `Fraction`).
With $Q = T_3 + B/2$ (`up-quark-properties`) and $Q = T_3 + Y/2$ for leptons:

| dual acts on | $Q(\bar u)$ | $Q(\bar d)$ | $Q(e^+)$ |
|---|---|---|---|
| $(T_3, B, Y)$ | $-2/3$ | $+1/3$ | $+1$ |
| $T_3$ only | $-1/3 = Q(d)$ | $+2/3 = Q(u)$ | $0$ |

So "$\lambda \mapsto -\lambda$ (so $T_3 \mapsto -T_3$)" read narrowly reproduces the one-marker
no-go (E1 of the 2026-12-03 chirality-markers finding) and makes the positron neutral.
`def:antiparticle` now says the whole strand weight is dualised ($T_3$, $B$, $Y$). This
assumes the fibre's strand weight carries $B$ and $Y$ as well as the $K = \mathrm{diag}(q,q^{-1})$
weight; that is how `up-quark-properties` and `lepton-word-gauge-ledger` already write the
charge, but it is worth the owner's eye.

## Sites changed

| Block | What the old text used | Verdict |
|---|---|---|
| `predicted-spectra/breit-wheeler-pair-production` | $e^+$ = mirror word | Word channel $\varphi_{01}\psi_0+\varphi_1\psi_{01}$ is the common word of $e^\pm$; $H_3$ carries no weights, so the Hecke product does not separate $e^-$ from $e^+$. Charge conservation is $\lambda+(-\lambda)=0$. |
| `mass-theory/breit-wheeler-vertex` | positron "supplied by the mirror process" | Same word; weights decide which member is $e^+$. |
| `observations/breit-wheeler-pair-creation-intro` | "conjugate trefoil pair" | One word (Hopf link), dual weights. |
| `nuclear-interactions/intro-pair-production-anyon` | bar conjugate = positron | Bar conjugate is time reversal; dual weights from the fold point are open. |
| `nuclear-interactions/two-photon-pair-production` | bar-paired operator gives $e^+$; writhe "conserved" | **Scope (a) negative for the conjecture's mechanism:** the bar-paired step gives $e^- \sqcup e^-_T$, not $e^-e^+$. The real pair is not bar-invariant as words and has writhe $+6$ from a writhe-$0$ source. Which crystal step produces the dual weights is open. |
| `observations/pair-creation-energy` | $\mathfrak E(e^+) = -3/q$; pair residual $3h$ read as "net Coulomb repulsion" | $\mathfrak E(e^+) = 3q$; the $-3/q$, the gap $3(q+q^{-1})$ and the residual $3h$ are now statements about the time-reversed electron. (Critical-distance note: a positive "repulsion" for an $e^+e^-$ pair had the wrong sign anyway.) |
| `appendix-knot-periodic-table/particle-nf-table` (+ table data) | $e^+$ row = mirror NF, "Jones of the mirror trefoil" | $e^+$ row = electron row with dual weights; the old row is $e^-_T$. (The "net = Jones polynomial" sentence was already wrong: net is a coefficient sum, and the closure is a Hopf link.) |
| `appendix-knot-periodic-table/hecke-operations-table1-data` | mirror word labelled Positron | Relabelled time-reversed electron. |
| `predicted-spectra/chirality-trefoil-electron-positron` | $e^+ = (e^-)^{-1}$; antiproton by mirroring; Feynman–Stueckelberg | Mirror pairs are $e^-$/$e^-_T$; antiproton by dual weights (Borromean word is conjugate to its mirror). |
| `predicted-spectra/beta-decay-skein-properties` | $\mathbb Z/2$ table row | The involution sends the word to its mirror; $e^+$ is the dual-weight word. |
| `predicted-spectra/knot-operator-selection-proof` | positron demand profile | That profile is $e^-_T$'s; $e^+$ has the electron's. |
| `predicted-spectra/fundamental-particles-intro` | $e^+$ = mirror word | Rewritten. |
| `predicted-spectra/lepton-number-categorical-properties` | $e^+$ word; "mirror acts freely" | Added: since the antiparticle keeps the word, no function of the word gives $\pm1$; $L$ must come from weights. Agrees with the block's own refutation of $L = \mathrm{sign}(w)$. |
| `predicted-spectra/parity-violation-skein-interpretation` | $q \leftrightarrow q^{-1}$ = CP with C = mirror | The involution does not act on weights, so it is not C; "$\hat C$ violated by mass ordering" is false under Route A ($e^\pm$ share every trace). |
| `observations/cp-violation-evidence`, `cp-violation-spectral-form` | cite "antiparticle crossing reversal" | Now "crossing reversal"; the $\delta_{CP}$ algebra is unchanged but compares a word with its time reversal. |
| `predicted-spectra/linking-relations-table` | global crossing change = antiparticle | Time reversal. |
| `nuclear-interactions/p-from-braid-mirror` | bar sends $e^-$ to $e^+$, "profile of C" | Sends to $e^-_T$: profile T, and $\sigma\mapsto-\sigma^{-1}$ is PT. |
| `knots-particles-confinement/up-quark-properties` | crossing orientation marks antiparticle | Orientation marks time; the dual weight marks antiparticle and must flip $B$ with $T_3$ (probe above). |
| `appendix-standard-model/lepton-word-gauge-ledger` | antilepton = mirror word | Dual weights; mirror = time reversal. |
| `braids-and-knots/knot-notation-convention` (+ table 1) | lepton mirror = charge conjugation | Lepton mirror = time reversal. |
| `observations/complex-chirality-rotation` | phase $\theta$ interpolates particle/antiparticle | It interpolates a word and its mirror; C is not reached. |
| `observations/building-block-knots` (+ table 4) | Antiparticle column; $p$ "not same type" | Mirror column; $p$, $n$: same type (Borromean word conjugate to its mirror). |
| `appendix-mass-binding-algorithms/tm-notation-table3-data` | Antiparticle column | Time-reversal column. |
| `knots-particles-confinement/pion`, `w-boson` | $\pi^-=\sigma_0^{-2}$, $W^-=\sigma_0^{-4}$ | Same word, dual weights (matches `def:categorical-meson` in #11720). |
| `predicted-spectra/antineutrino-knot` | antineutrino = mirror unknot | Kept; noted that the dual weight does the work (the unknot is its own mirror). |
| `knots-particles-confinement/antiparticle` | "$T_3 \mapsto -T_3$" | Whole weight ($T_3$, $B$, $Y$). |

Not machine-validated: the content validator needs the full platform
(`scripts/setup-folio-assistant.sh`); the light platform lacks `unist-util-visit`. Dollar and
brace balance checked on all changed `.md`.

## Left open, for the owner or a follow-up

1. **Lean.** `QOU.StandardModel.Particles.antiparticle` (the `lean.ref` of `def:antiparticle`)
   is still `w.map flipSign`, i.e. crossing reversal, so the definition block and its Lean
   no longer say the same thing. About 20 Lean files name the mirror word `positron`
   (`ElectronPositronWrithe`, `WeakVertexElectronFactor`, `ParticleSPolyRelations`,
   `HelicityCommonSource`, `BraidWordOnShellAndMagicReadout`, `GammaGammaEndpointSelection`,
   `ParticleKnots`, `positron-knot.lean`, `beta-decay-skein.lean`, `electron-knot.lean`,
   ...). Their theorems stay true of the mirror word; the fix is a rename
   (`antiparticle` → `timeReversal`, `positron` → `electronTimeReversed`) plus a weighted
   `antiparticle` on `(word, weights)`. Needs a Lean build, so it is its own PR.
   **Done in PR #11788** (user tap 2026-12-05 "Yes, rename and add"): `timeReversal`,
   weighted `antiparticle`, and the mirror word renamed `electronTimeReversed` in seven Lean
   files. Still open: `Composites.Meson.positive` keys `π⁻`/`K⁻` to the crossing sign;
   `prop:antiparticle-crossing-reversal` and the electroweak-triplet block still read C as
   crossing reversal (content claims, for the owner).
2. **`conj:p-from-braid-mirror`** reads the mirror as parity P; the ruling reads it as
   time reversal T. The two readings conflict; not resolved here.
3. **`conj:symmetric-crystal-pair-production`**: which crystal step produces dual weights.
4. **`complex-chirality-rotation` item 3**: the CPT composite $\mathcal X_\pi \circ P \circ T$
   now has $\mathcal X_\pi$ landing on T, so the composite needs restating.
5. **Quark rows still keyed to crossing sign** (`particle-nf-table` $\mathfrak d = \sigma_0^{-1}$,
   `knot-notation-convention` quark paragraph with $T_3 = \tfrac12\mathrm{sgn}\,\kappa$,
   `building-block-knots` table 4 $u/d$ rows): stale since the 2026-12-03 two-marker
   ruling, outside this bean.
6. `information-theory/jet-planck-steps-table2-data` lists antiparticles per jet step with a
   chirality column; the listing is still correct, the chirality column now describes mirrors.
