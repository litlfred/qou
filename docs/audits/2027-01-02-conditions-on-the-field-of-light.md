# Which natural condition on the field is missing?

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, nothing is adopted.
Owner, 2027-01-02, relayed by the swarm manager: *"try this... see what comes from QOU axioms, or are we missing things like "coherent" V and W are "bound"? some condition to add to SM axioms that is natural in this context?"* and *"is photon operator autmoatically bound to any L in a QOU model?"*
Follows `2027-01-02-light-as-a-network-of-the-line.md` and #22972.

## 1. Rules, fixed before the results

*Known beforehand:* candidates A to C and the last question with a first answer came from the manager. The exclusions in the earlier notes are known. I had sketched the self-dual candidate in my head.

- **C1.** For each condition: what it says for any datum `V_i`, `L_i`; whether it follows from S0 to S2; what it fixes; what stays free; its price.
- **C2.** "Independent of S0 to S2" needs a reason: two cases that satisfy the axioms and differ in the condition.
- **C3.** Conditions are also compared with each other. Pairs that contradict are named.
- **C4.** No condition is recommended or dropped because of a measured number. Exclusions from earlier notes are quoted with their premises. There is no new comparison here, and no value is computed for a complete set of conditions.
- **C5. The photon and the line.** I compare `def:photon` with the phase operator of a line: type, naturality, value on copies of a line. The word *photon* is used only for `def:photon`. Otherwise I write *field of light* or *phase operator*.

## 2. Answer

1. **Yes, something is missing, and it is of another kind.** "Coherent" and "bound" speak about strands and how they cross. The strength of light needs two facts about the *field*: a weight for a face, and the length of an edge. S0 to S2 mention neither.
2. **The natural condition of the same type is this:** *a face that carries `X` costs `f` inverse turns of `X`, with one whole number `f` for all strands.* I call it the **clock condition**. It works for every datum. It is to fields what "bound" is to strands.
3. **It still does not give a number.** `f` and the length of an edge stay. Two conditions are needed, one for the strength and one for the length.
4. **No condition on the list follows from S0 to S2.** All of them are additions.
5. **The photon is not bound to a line by its definition.** What is automatic for every line is its *phase operator*, and that is another object.

| condition | any datum? | from S0–S2? | fixes | still free | price |
|---|---|---|---|---|---|
| **A** clock condition, `f` for all strands | yes | no | all ratios of strengths | `f`, length | direction of time; the same cost in space and time; dimensions and characters from ordinary lattice theory |
| **A1** the same with `f = 1` | yes | no | strength at one edge, given the lattice | length | as A; excluded on the star lattice for light alone (#22966) |
| **B** no field has an own term | no | no | all strengths at one edge | length, weight of pairs | contradicts A, and carriers that act on themselves |
| **B′** only lines have no own term | yes | no | the part of `L` | `f` for each strand, length | contradicts A and C |
| **C** one scale for fields too | at most two strands on one line | no | ratios of strengths | one strength, length | follows from A and "bound" |
| **D** electric and dual side alike | lines only | no | the strength at one edge, for every `q` | length | strong objections (section 4); `f` not whole, or `q` fixed |
| **E** an edge is `ln q` Compton lengths of a strand | yes | no | length, in units of one mass | which strand, strength | needs a mass |
| **F** light is the phase operator of the unbroken line | yes | no | how light meets matter | strength, length | needs the vacuum's choice as a new category |

## 3. Why none of them follows (C2)

S0 to S2 are statements about objects and crossings. A face, its weight and the length of an edge do not occur in them. So take any model of S0 to S2. It can be put on a lattice with one weight or with another, and with any edge length. Both cases satisfy the axioms, and they differ in A to E. For F the same holds: the axioms do not say what light is.

This is a simple argument, and it also says what a condition must do. It has to *join* the crossings to the lattice. A joins them by the clock. That is why it is the closest relative of "bound".

## 4. The conditions one by one

**A, the clock condition.** Let a face carry an object `X` of the strand, and let its weight be the inverse turn of `X`, `f` times.
- *For a line* this is the weight `U^(−f n²)` of #22966.
- *For a strand with more letters* the turn on an irreducible part `X` is `q` to the Casimir of `X`, if the volume of the strand is the vacuum. So the cost is the Casimir, as in the heat-kernel weight of lattice theory, which is the sum over irreducible `X` of `dim(X) · e^(−t·C(X)) · character of X`.
- *What has to be added for such strands:* the clock gives only the factor in the middle. The dimensions and characters are part of the condition. The known weight belongs to the ordinary group, while the strands of the model belong to its `q`-form, where dimension and character are `q`-numbers. So: the cost comes from the clock, and the rest is taken from ordinary lattice theory.
- *What it gives:* the strengths of all fields have the ratios of their crossings, at one edge and before the finite constants between lattice and continuum. If `V` and `W` are bound to `L`, that is one scale for the fields: with `e² = 2f c ln q`, `c = 3/4`, and `g² = 4f ln q` the ratio `e²/g²` is 3/8, the value of one scale. So **A and "bound" give C.**
- *What it does not give:* `f`; the sign, since the cost needs the *inverse* turn and the clock page leaves the direction open; and the lattice.

**A1.** `f = 1` is the simplest case. It is still a choice. On the star lattice it is excluded for light alone, under the premises named in #22966. On the cubic lattice that is open.

**B, no field has an own term.** All strength is then the answer of charged pairs, and `1/α = 0` at one edge.
- For strands whose carriers act on themselves, the weak part is at 0 too, and its slope has the other sign. So `1/α` would become negative. This is the exclusion of `2027-01-02-strength-at-a-length.md`, at leading order and with three generations.
- So B is not possible for every datum. It needs enough matter for every strand.

**B′, only lines have no own term.** There is a reason on a page: the carrier of `Y` is zero exactly when `Y` is a line (`prop:phase-or-force`, item 6). "No carrier, no own term" is natural and holds for every datum. The part of `L` is then the answer of the pairs alone, and it has the right sign. But:
- `V` and `W` keep their own strengths, so more numbers stay free than before;
- it contradicts C: with one scale at one edge, `1/α_L = 0` forces the same for `V` and `W`, and that is B again.

**C, one scale for carriers and their fields.** It turns three strengths into one. It is a consequence of A for bound strands. By the page on "bound", at most two strands can be bound to one line in the full sense.

**D, electric and dual side alike.** This is the owner's word "dual networks" as a condition. The sum over whole charges with the cost `a n²` is, by Poisson's formula, a sum over whole fluxes with the cost `π² m²/a`. Both sides are alike exactly for `a = π`. With `a = f c ln q` this says `f c ln q = π`.
- It fixes the strength by itself, for every `q`: `α = a/2π = 1/2` at one edge. It needs no surface and no count.
- It is a rule for lines only. For `V` and `W` the sum over irreducible parts is not turned into itself, so there is no such exchange.
- *Against, 1:* for a given `q` the number `f` is then not whole in general. With `f` whole it fixes `q` instead, against the ruling that `q` is not derived.
- *Against, 2:* it holds for one face and not for the whole lattice. Without charged matter one side has phases on the edges and the other has whole numbers, so they are not the same theory. Matter on one side only breaks the symmetry too.
- *Against, 3, the strongest:* in the sum over whole charges on a cubic lattice in four dimensions, magnetic charges are there already. From memory (second reader and author, not opened), that theory has light without mass only for `1/(2a)` above about 0.64, so for `a` below about 0.78. At `a = π` it would have no light at all.

**E, the length.** N64 has `q = e^(a/ξ)`, so an edge is `ln q` times the length `ξ` of a strand. This is the only tie between an edge and a length that I know of on the pages. It becomes a condition when one names the strand, for example the lightest charged one. Then the length is given in units of one mass. It says nothing about the strength.

## 5. Is the photon bound to every line? (C5, F)

**Two objects, as the manager says.**

| | phase operator `φ^L` of a line | `def:photon`, `γ(φ) = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹` |
|---|---|---|
| acts on | every object `X` | three strands of one kind |
| natural in `X` | yes (`prop:phase-or-force`, item 1) | the question does not arise |
| on a product | multiplies, for a line (item 5) | no such rule |
| weights | none | three, chosen |
| up to | nothing | conjugation |

- **Automatic:** every line with a dual has a phase operator, and a zero carrier. So every line meets everything by a phase. That holds in every quantum observable universe.
- **Not automatic:** `def:photon` names no line. I found no page that derives one from the other, and the phase operator is named only on the pages where it is defined.

**On three copies of a line.** Let `L^n` cross itself by `u^(n²)`. Then `σ₀` and `σ₁` are this number, and `γ` is the number `1 + (φ₀ + φ₁) u^(n²) + φ₀₁`. Conjugation does nothing.
- To come from the algebra of the definition, the crossing must be `q` or `−1/q`. By #22969 no power of `L` crosses itself by `q` under one scale.
- It is not the phase operator. That one gives `u^(2nm)` and multiplies when charges add. `γ` adds the constant `1 + φ₀₁`, and if `u` is not a root of unity it multiplies for all `n` only when it is always 1 or always 0. (Weights that are not 0 can still give 1, for example `φ₁ = −φ₀` and `φ₀₁ = 0`.)

So on a line `γ` loses its structure, and it does not become light's phase.

**Which line would light be?** After the vacuum has chosen its direction, light is a mixture of `L` and a diagonal part of `V`. It is *not* a phase operator of any object made from `V`, `W` and `L`. Reason: the phase operator of an object on `V` is a map from `V` to `V`, and these are numbers, because `V` is irreducible. So it is the same on both letters of `V`. But the electric charges of the two letters are 0 and 1. So light is only a *direction* that leaves the vacuum alone.

**Condition F.** "Light is the phase operator of the unbroken line" therefore needs a new category, the one after the vacuum's choice, in which the two letters of `V` are two objects. With it:
- it holds for every datum with a neutral vacuum direction;
- it fixes how light meets matter: by a phase, a number that depends on the two charges. Under one scale its exponent is `2c Q_A Q_B` with `c = 1/∑Q_i²`, by projection. But this crossing is *new data* of the new category. The step after the vacuum's choice keeps products and not the crossing, since the crossing of two letters contains an exchange;
- **it says nothing about the strength of the force.** A phase has no length and no time in it. The manager's expectation is right.

## 6. Which conditions fit together (C3)

- A with "bound" gives C. A with E fixes everything up to `f`, one mass and the lattice.
- **A contradicts B and B′**, and so does A1: A gives every line a cost at one edge, and B and B′ give it none.
- B′ and C contradict each other. So do B and a strand with too little matter.
- D and a whole `f` fix `q`.
- F is independent of all the others.

**The smallest complete set** has one condition for the strength and one for the length, for example A1 with E, or D with E. (For D the strength at one edge is the plain number above, and the objections there stand.) By rule C4 I do not evaluate any of them. On the star lattice A1 is excluded for light alone at every length, so E does not save it there.

## 7. What I would put to the owner

These are candidates and not results. In my reading the order by naturalness, without looking at any number, is:

1. **A, the clock condition**, with `f` left open. It works for every datum, and it extends "bound" to the fields. Taking it means giving up B and B′. It does not give α.
2. **F**, as a definition of the field of light and its charge. It would close the gap between the line `L` and light. It does not give α either.
3. **E**, if a length is wanted.

Nothing forces them. Leaving all of this open is equally consistent.

## 8. What was checked

- By hand, with a second reader, who corrected D, the contradictions of A, and the scope of the heat-kernel weight. No Lean, no script.
- Pages read: `strand-force`, `phase-or-force`, `photon`, `bound-to-a-line`, `categorical-time`. Others searched by words.
- The list is not complete. Another natural condition may exist.

## Literature

- J. Villain, J. Phys. France 36 (1975) 581–590: the sum over whole charges and its dual. From memory.
- P. Menotti and E. Onofri, *The action of SU(N) lattice gauge theory in terms of the heat kernel on the group manifold*, Nucl. Phys. B 190 (1981) 288–300: the weight by the Casimir. From memory.
