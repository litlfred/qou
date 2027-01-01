# Drafts for qou-brv4 (quark definition, F against V) and qou-brv7 (coframe)

Written 2027-01-01 against `origin/main`. Drafts only: nothing in the paper has
changed and no pull request is open. Paper changes need the owner first.

## 0. What was checked first

- **Open restating pull requests (qou-x2v3 waves 1 to 13).** None of them
  changes `particles-defined/quark.md`, `nuclear-isospin.md`, `w-boson.md` or
  any frame or coaction block. The only nearby file is
  `particles-defined/meson-pair-state.md` in #22448, which cites `def:quark`
  for the word "weight" and is not affected by the drafts below.
- **The word coframe on main.** Four paper pages use it. Three mean the
  coframe of general relativity, the one-forms $e^a$ (named choice N28
  "Coframe soldering", `frame-soldering-details.md`,
  `reeb-beltrami-regular-flow-proof.md`); the fourth
  (`main-commutative-diagram-interpretation.md`) repeats N28. No paper page
  uses "backscatter". The probe preregistration
  `computations/probes/pairing_backscatter_coframe/PREREGISTRATION.md` uses a
  third sense: the part of $dx$ along the one-form $\theta$.
- **The coaction is already named.** `def:universal-frame` and
  `def:quantum-universe` call the natural family
  $\delta_X \colon X \to A \otimes X$ the *frame*, and the Frame axiom already
  states coassociativity and the counit law. So "the coframe is the coaction"
  needs care: see section 2.

## 1. qou-brv4

### 1a. `def:quark` (`folio/meqou-standard-model/particles-defined/quark.md`)

Only the first sentence and the last sentence of the second paragraph change.

**Before (first sentence).**

> A **quark** is a strand of the Borromean braid
> $\mathcal{B}_3 = (\sigma_0\sigma_1^{-1})^3$ carrying three data:

**After.**

> A **:defterm[quark]{#quark}** is a strand of a braid word
> [labelled](#def:labelled-mass-trace) $W \boxtimes F$, colour times flavour,
> carrying three data:

(the three items stay as they are), and a new sentence straight after the
list:

> The three strands of the Borromean braid
> $\mathcal{B}_3 = (\sigma_0\sigma_1^{-1})^3$ of a
> [baryon](#def:borromean-baryon) are quarks, and so is the quark strand of a
> [meson](#def:categorical-meson).

**Before (end of the second paragraph).**

> No crossing or strand datum of $\mathcal{B}_3$ carries the generation
> index; it is recorded on the strand.

**After.**

> No crossing of a braid word carries the generation index, and neither does
> the label $W \boxtimes F$; it is recorded on the strand.

Block file: add `def:labelled-mass-trace`, `def:borromean-baryon` and
`def:categorical-meson` to `uses` if the cycle check allows it.
`def:categorical-meson` and `def:labelled-mass-trace` already point at
`def:quark` and `def:nuclear-isospin`, so the two new links to them may have
to be plain links that are not in `uses`. Not tested.

Points to decide:

1. `def:up-quark` and `def:down-quark` still say "an unknot ... within the
   Borromean link $\mathcal{B}_3$". With the new wording they describe the
   quark of a baryon only. Either leave them (they are then true of baryon
   quarks and silent on mesons) or restate them the same way. I left them out
   of this draft.
2. The tag `borromean` and the Lean reference
   `QOU.StandardModel.Particles.Quark` were not checked against the new
   wording. The Lean file was not read.

### 1b. One sentence on F against V at the W vertex (`w-boson.md`)

**Before (second paragraph).**

> The vertex acts on the weak factor $V$ of a strand and leaves colour alone.
> A weak singlet does not absorb a $W$.

**After.**

> The vertex acts on the weak factor $V$ of a strand and leaves colour alone.
> A quark strand carries $F$ in place of $V$: on a left-handed quark the
> vertex acts on $F$ through the isomorphism $\iota \colon V \to F$ of
> [nuclear isospin](#def:nuclear-isospin), and a right-handed quark, whose
> $T_3$ is $0$, does not absorb a $W$. A weak singlet does not absorb a $W$.

Why this wording. `def:nuclear-isospin` already says that $\iota$ keeps the
weight on a left-handed quark and that a $W$ then changes $f$ by one. The new
sentence says the same thing at the vertex and adds nothing to it. It does
not say that $\iota$ commutes with crossings: `def:nuclear-isospin` leaves
that open, and so does this draft. `w-boson.ts` gains `def:nuclear-isospin`
in `uses`.

Not claimed and not checked: that the vertex $\Phi$ of
`prop:weak-triplet-vertex`, carried across by $\iota$, is still the unique
such map on $F$. Uniqueness there is for maps that commute with raising and
lowering on $V$; on $F$ it holds exactly when $\iota$ is a module map, which
the paper has as a linear isomorphism that keeps the weight and no more.

## 2. qou-brv7

### 2a. The clash to settle first

The assignment says: define the coframe as the coaction with its
coassociativity. The paper already calls that coaction the **frame**
(`def:universal-frame`: "A frame on $\mathbf{C}$ is an object $A$ equipped
with morphisms $\delta_X \colon X \to A \otimes X$ ... natural in $X$";
coassociativity is in the Frame axiom of `def:quantum-universe` and in
"chosen frame"). And N28 uses "coframe" for the one-forms $e^a$ of gravity.
A new definition "coframe := the coaction" would give one map two names and
one name two meanings.

Three ways to write it. Variant A is the one drafted in full.

| | What "coframe" names | For | Against |
|---|---|---|---|
| **A (drafted, my recommendation)** | The coaction at one object: the comodule $(X, \delta_X)$. The frame is the whole family $(A, \delta)$; the coframe of $X$ is its component with the two laws. | Follows the assignment. Not a synonym: family against component. Needs nothing new proved. | Still shares the word with N28's $e^a$; a sentence must separate them. |
| B | The frame of the dual strand, $\delta_{X^\vee}$, the strand that comes back. | Closest to "backscatter" as the probe uses it (a strand closed on its own dual by a cup and a cap). | My reading, not the owner's words. Needs duals. |
| C | No definition; a remark only, attached to the Frame axiom. | Adds no term. | Does not do what the bean asks ("a definition"). |

**Question for the owner (for the swarm manager to card; default A).** Which
of A, B, C? And under any of them: is the coframe of N28 (the one-forms
$e^a$) meant to be the same thing read in the gravity model, or a different
thing that keeps the name "coframe soldering"? The draft below says
"different unless shown", which is the safe reading.

### 2b. Variant A: new definition block `def:coframe`

Place: `folio/meqou-foundations/quantum-universes/`, after
`def:quantum-universe`. `uses: ["def:quantum-universe",
"def:universal-frame"]`.

**Before.** No such block.

**After (`coframe.md`).**

> Let $(\mathbf{C}, A)$ be a
> [quantum universe with a chosen frame](#def:quantum-universe)
> $\delta$, with coproduct $\Delta$ and counit $\varepsilon$ on $A$. The
> **:defterm[coframe]{#coframe}** of an object $X$ is the pair
> $(X, \delta_X)$: the object with the component
> $\delta_X \colon X \to A \otimes X$ of the frame at $X$. It is a comodule
> of $A$, that is,
> $$
>   (\mathrm{id}_A \otimes \delta_X) \circ \delta_X
>   = (\Delta \otimes \mathrm{id}_X) \circ \delta_X,
>   \qquad
>   (\varepsilon \otimes \mathrm{id}_X) \circ \delta_X = \mathrm{id}_X ,
> $$
> up to the associator and the unitor of $\mathbf{C}$. The first law is
> *coassociativity*. A morphism $f \colon X \to Y$ is a map of coframes,
> $\delta_Y \circ f = (\mathrm{id}_A \otimes f) \circ \delta_X$, because the
> frame is natural. The frame is the family $(A, \delta)$; a coframe is what
> it gives at one object. The coframe of gravity, the one-forms $e^a$ of the
> [frame connection](#meqou-annexes:def:frame-connection) in named choice
> N28, is a different object and is not identified with this one here.

Lean: `MathlibExt/UniversalFrame.lean` has `Frame` and proves the comonoid
laws (`comul_assoc`, the counit law) for a universal frame. A statement of
the two comodule laws for $\delta_X$ under that name was not looked for; the
block would start as `not_checked` with the nearest reference, or wait for a
small Lean lemma.

### 2c. Separate remark `rem:coframe-backscatter-reading`

`interprets: ["def:coframe"]`. A reading, not a result.

> **Reading.** The frame sends a strand out with a record of it in the
> aether, $X \to A \otimes X$. Read from the aether's side, the factor $A$ is
> what comes back from the strand, its *backscatter*. Coassociativity says
> that a record of a record is the record split by $\Delta$: looking at $X$
> and then looking again at what is left gives the same two records as
> looking once and dividing the record in two. So the records of earlier
> events agree however they are grouped, and the coframe frames the past of
> the strand consistently. Nothing here is proved beyond the two laws of the
> [coframe](#def:coframe); that $A$ is what returns from the strand is a way
> of reading $\delta_X$, and no scattering process is defined.

Owner's words behind the remark, for the ruling row and not for the paper
(2027-01-01, as relayed by the swarm manager): "coframe - backscatter , yes
consistent framing of casual past events".

Points to decide:

1. "framing" in the owner's sentence. In the paper *framing* is the time
   operator $T$ and `frame-vs-framing.md` keeps it apart from the frame. The
   remark above says "frames ... consistently" and avoids the noun. If the
   owner means the time operator, the remark should instead cite
   `prop:coend-ribbon-functional`
   ($T_X = (\mathrm{id}_X \otimes \tau_T) \circ \delta_X$) and say that the
   framing is read off the coframe.
2. `frame-vs-framing.md` would gain one line for the third word, coframe.
   Not drafted.
3. The probe preregistration uses "coframe" for the $\theta$ part of $dx$.
   It is outside the paper; if Variant A is taken, a one-line note there
   would say which sense it uses.

## 3. Not done

No block was edited, no nodes regenerated, no check run, no Lean read beyond
a grep of `UniversalFrame.lean`. The `uses` cycle question in 1a and the
Lean references in 1a and 2b are open.
