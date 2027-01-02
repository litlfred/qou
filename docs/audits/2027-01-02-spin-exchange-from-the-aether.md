# The crossing of spin from functoriality (2027-01-02)

Bean qou-6ldx. The owner asked that spin be a consequence of the categorical action and not a separate choice (2027-01-02 16:52Z). Before this:
[is spin a consequence of the action](2027-01-02-spin-from-the-action.md), [how far the q-ILP follows from the action](2027-01-02-q-ilp-from-the-action.md).
No definition or number changes. No measured value is used. The wording of `prop:aether-second-label` is repaired (section 6).

Status words: **Lean** = `QOU/Nuclear/ExchangeOnAether.lean`, no `sorry`; **by hand** = a short argument here.

## Answer

The named choice N77 has three parts: (a) the second label of the isospin strand F is the spin; (b) the second label of colour does not count; (c) the two labels are exchanged as in O_q(SU(2)).

**Part (c) can be replaced by a statement that names neither O_q(SU(2)) nor a direction:**

> **Q.** A state carries the pair of labels X^∨ ⊗ X on its strands X, a functional and a state. A braid word is an isomorphism w of the strands, and it acts on the pair as any isomorphism of X does.

So it acts on the state by w and on the functional by the dual of w⁻¹. This is the only way to carry a functional along that keeps its value on every state (`prop:aether-second-label`, item 2). Then:

1. **Direction.** Where one label crosses by c, the other crosses by the inverse, at the same q. This fixes the direction of spin relative to isospin. The direction of isospin itself is the choice N71.
2. **Nothing changes in the aether.** The element of the aether that the pair defines stays the same (Lean `transport`). The old exchange rule is now a conclusion of Q.
3. **Cost.** The trace of the word over the pair is tr(w) · tr(w⁻¹), and tr(w⁻¹) is the trace of the mirror word. For quark strands without active pairs this is the isospin and spin part of the full-trace action in `def:fixed-strand-q-ilp`. The scales of the crossings cancel, as they do there. With leptons the isospin trace also runs over their strands, and with an active pair the projector does not split into the two labels.

Q is how functoriality makes any isomorphism act on X^∨ ⊗ X, which is End(X): by conjugation. It is still a premise, because **C** also has another exchange (section 3). Parts (a) and (b) stay choices.

## 1. The argument

Let j : X^∨ ⊗ X → A be the map to the aether. Its relation is j ∘ (f^∨ ⊗ 1) = j ∘ (1 ⊗ f) for every map of strands f. For an isomorphism w put move(w) = (w⁻¹)^∨ ⊗ w.

- j ∘ move(w) = j ∘ ((w⁻¹)^∨ ∘ w^∨ ⊗ 1) = j (Lean `transport`, also for w : X → Y between different strands, so a quark may pass an antiquark).
- move(v) ∘ move(w) = move(v ∘ w) (Lean `move_comp`), so a word acts crossing by crossing, in its order.
- The trace of f^∨ ⊗ g over X^∨ ⊗ X is tr(f) · tr(g) (standard in a category with a spherical structure, not in Lean). So the trace of move(w) is tr(w⁻¹) · tr(w).
- Reading a word backwards fixes each crossing and does not change the trace, for strands of rank two, where the trace is a sum of Hecke characters. It turns w⁻¹ into the mirror word (Lean `mirror_trace`, with these two facts as hypotheses). The independent reader checked tr(w⁻¹) = tr(mirror) exactly on 36 random words with three to five strands.

## 2. Is another exchange possible? Only up to a scale

Suppose one does not accept Q, and asks less:

> **P.** An exchange of two neighbouring quarks moves one label by the crossing c and the other by a map h. Both are made from those two strands alone and are the same whatever other strands are present. The exchange is an operation on the aether: the new element depends only on the old one.

- Then h followed by c commutes with every endomorphism of the strands (Lean `central_of_acts`, in any monoidal category with duals), and conversely (Lean `acts_of_central`). This is `ActionSeesWords.central_of_seen` for the pair.
- On two strands of F this says nothing, because each isospin occurs there once. On three strands isospin ½ occurs twice, and the cups and caps on strands 1, 2 and on 2, 3 do not commute. This leaves h = a · c⁻¹ with a scalar a (Lean `three_strands`; its algebraic proof multiplies by [3], which the real strand does not need). The form h = x + yU is the general one by `strands-are-planar`, if q² − 1 is not a zero divisor.
- The same crossing on both labels does not pass (Lean `same_crossing`).
- If the exchange leaves the vacuum alone, a = 1 (by hand): it multiplies the coefficient of cap and cup by a, and that coefficient is q + q⁻¹ times the unit of the aether. This uses the relation for the maps between two strands and the empty strand. It excludes a = −1 too; such a sign would belong to the whole quark and not to F.

P is the old exchange rule up to the scale a. It adds a reason: an exchange that is well defined on the aether can only multiply by a number. It covers quarks only. It uses all coefficients of three strands, not only those of a nucleon.

## 3. What is still assumed in Q

The braiding of **C** also exchanges two factors F^∨ ⊗ F of the aether. It moves both labels in the same direction, and crosses each label with the other label of the second factor. So **C** supplies two exchanges: that of the factors, and that of the strands inside one pair. Q takes the second. The reason is that in the q-ILP a braid word is an isomorphism of the strands X and not a braiding of elements of the aether. This is how its states are written; it is not derived from the axioms of a quantum universe. Q also uses that isospin labels do not cross spin labels, as the product ⊠ in `def:quark-spin` says.

`def:quark-spin` says that the relation of the aether "is not imposed on these states". Q agrees with this: move(w) acts on the pair before the relation, and only its image in the aether does not change.

## 4. The action still does not count exchanges on the aether itself

The categorical action is a trace over A. By item 2 an exchange acts there as the identity, so that trace does not see the word. The cost tr(w) · tr(w⁻¹) is a trace over the pair, before the relation.

Maps i, p between the pair and the aether with p ∘ i = 1 cannot repair this and respect the exchange at once (by hand). Let one Φ serve the exchange whatever other strands are present: Φ ∘ j = j ∘ move(w ⊗ 1) for every number of further strands. These images fill the aether, so Φ = 1. If also Φ ∘ i = i ∘ move(w), then move(w) = p ∘ i ∘ move(w) = 1. But for one crossing of two strands move(w) has the eigenvalues 1, −q² and −q⁻², so for q ≠ 1 this fails.
With a retraction that does not respect the exchange (`ActionSeesWords.retract`), the cost is a trace over the aether.

So Q answers the first of the three missing statements of `rem:q-ilp-and-the-action` in part: the mirror word on spin has a reason. The step from the pair to the aether is still missing, and so are the projector for active pairs and colour and the other terms of the action.

## 5. Colour

Q applies to every strand. If the second label of colour were counted, it too would cross by the inverse. This does not decide part (b). The Lean of section 2 covers rank two only. For colour its conclusion holds by hand, because the two products of neighbouring crossings on three colour strands are independent.

## 6. A repair on a page

`prop:aether-second-label` asked for its relation "for every f : X → X", and took vectors and linear forms as its example. Then f runs over all linear maps, and π(φ, x) can depend on φ(x) alone, which excludes O_q(SU(2)), the case the page is about. The relation is now asked for maps of strands only, in the page and in the Lean (`AetherSecondLabel.Moves`, `ActionSeesWords.central_of_seen`). The four conclusions do not change.

## 7. Literature

That an operation on the coend which comes from the strands is a central element is standard (Lyubashenko; Majid). The relation of O_q with one index crossing by R and the other by its inverse is due to Faddeev, Reshetikhin and Takhtajan. The papers were found by a search and not reread.

## 8. Proposed wording for N77 (not made; it needs the owner's tap)

Isospin becomes the state and spin the functional, so that isospin keeps the direction N71 gives it. Today `def:quark-spin` has them the other way round and uses that the matrix of a crossing is symmetric, which is then not needed. No number changes, since the trace is the same.

> Take the strand F that carries the isospin of a quark. Its isospin label is the state. Call the module of the other label, the functional, F′. It is the dual of F, so it has rank two as well.
>
> **How it crosses.** A braid word is an isomorphism w of the strands, and it acts on the pair of labels as an isomorphism does: on the state by w, and on the functional so that its value on every state is kept. So where isospin crosses by a braid word, spin crosses by its mirror word: the same crossings in the same order, each one inverted. The element of the aether that the pair defines does not change.
>
> **What is chosen.** This is the named choice N77. It has three parts: the second label of F is the spin; the second label of the colour W is not a label of the quark; and a braid word acts on the two labels of F as an isomorphism of the strands does. The third part is a choice because the category also has another exchange, the braiding of two elements of the aether, which moves both labels in the same direction. Given the third part, spin crosses by the inverse of the crossing of F, at the same q, and N71 fixes the crossing of F.

Taking the dual of the strands reverses their places. This does not change the trace.

The count of choices stays 14. Part three changes from a comparison with O_q(SU(2)) to a statement about braid words.

## 9. Still open

1. Why the second label of F is the spin, and why the one of colour does not count.
2. The step from the pair to the aether (section 4).
3. Degree or value, and a rule for the order of comparison in the q-ILP.
