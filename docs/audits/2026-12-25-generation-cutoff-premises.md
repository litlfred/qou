# What "three generations" still assumes on main (2026-12-25)

Source: N5 row of intro-named-choices.md and thm:lepton-seifert-cutoff-and-boson-bar-plancherel-order
(knots-particles-confinement/lepton-seifert-cutoff-and-boson-bar-plancherel-order.ts). No unclaimed
generations/chirality/mixing bean is left in open-work-items.md (qou-xtcl, the T(2,9)/g=4 keystone, is
in-progress since 2026-12-07 with no activity since).

## The chain on main
Charged lepton of generation g = positive T(2,2g), linking number g. Cutoff g ∈ {1,2,3}:
1. Genus window: g_Seifert(T(2,2g)) = g − 1 < g(Σ_4) = 4, so g ≤ 4.
2. Exclusion of g = 4, by either
   (a) Chebyshev–Adams indecomposability of the word length L(g) = 2g + 1 of the once-stabilised
       3-strand word σ_0^{2g}σ_1: L ∈ {3,5,7} prime, L(4) = 9 = 3·3 composite; or
   (b) T(2,8) is already the Higgs.
3. Ordering (identity permutation) from Frohman–Gelca monotonicity: derived, no premise beyond q > 1.

## Premises still assumed
P1. Strict sub-saturation: a matter rung's Seifert genus is strictly below g(Σ_4). Why strict, and why
    Bring's genus bounds a link's Seifert genus at all, is not derived. With ≤ instead of <, g = 5 enters.
P2a. "Word length must be Chebyshev-indecomposable" (L prime): asserted, not derived. Also, L is not a
    link invariant. σ_0^{2g}σ_1 ∈ B_3 and σ_0^{2g} ∈ B_2 have the same closure T(2,2g) (Markov
    stabilisation), with lengths 2g+1 and 2g. On the 2-strand form the lengths are {2,4,6,8}, and the
    criterion would exclude g = 2, 3, 4. So P2a holds only after fixing the once-stabilised 3-strand form.
    The Markov-invariant version "ψ^g indecomposable" (g = 1 or prime) gives the same cutoff {1,2,3} inside
    the window g ≤ 4, but it is equally an assertion.
P2b. "T(2,8) is the Higgs" is conj:higgs-t28, a conjecture. Main also uses 4_1 as the Higgs elsewhere
    (Carl's Dec 4 ruling: leave both 4_1 and T(2,8) open). So (b) rests on an open choice.
P3. The dictionary itself (N5: lepton of generation g ↔ T(2,2g)) is a named choice.

## Most derivable
P2 is the single remaining exclusion (g = 4 vs not), the same gap as qou-xtcl. Neither route derives it:
(a) depends on a non-invariant word length, and (b) on an open conjecture. Recommendation: relabel the
cutoff on main as "g ≤ 4 derived from the genus window; g = 4 excluded by a named premise (P2)". The
alternative is to look for a Markov-invariant reason that T(2,8) cannot be a fermion rung (for example
its two-component genus-3 Seifert surface meeting all three exceptional divisors, as conj:higgs-t28 says).

## Update 17:58Z: a presentation-independent exclusion is already on main
prop:three-generations-even-ladder (knots-particles-confinement/three-generations-even-ladder.md; Lean
QOU/BringsSurface/EvenLadderEssentialCurves.lean, configB_bring) proves: if the minimal Seifert surface F_k
of T(2,2k) (genus k−1, two boundary curves; a link invariant) embeds in Σ_4 with each boundary curve
null-homologous (equivalently separating) and essential, then k ∈ {1,2,3}. Euler additivity gives
g = (k−1) + h_1 + h_2 with h_1, h_2 ≥ 1, so k ≤ g − 1 = 3. This uses no word length and no Higgs assignment,
and it needs no separate strictness premise: k ≤ 3 comes out of the essential condition. With non-separating
curves (configuration A), k ≤ 4 and g = 4 survives. So the whole exclusion of g = 4 is the one premise
"each link component stays null-homologous on the aether, as it is in S³".

Neither the N5 row nor thm:lepton-seifert-cutoff-and-boson-bar-plancherel-order cites this proposition;
they use the 9 = 3·3 word-length rule and the Higgs occupancy instead.

Other overclaims found:
- intro-key-results.md: "allows exactly three generations ... All of these counting steps are proved"
  omits the null-homologous premise.
- brings-surface/archimedean-yekutieli.md: "exactly three generations is a Galois-theoretic statement"
  has no proof behind it (six branch points under S_3, orbits asserted).

## Draft wording (for Carl's card)
N5 row, replacing the cutoff sentence: "The cutoff g ∈ {1,2,3} is conditional: if the minimal Seifert
surface of T(2,2g) embeds in Bring's surface with each link component null-homologous and essential, then
g ≤ 3 (three generations, even ladder). Without the null-homologous premise the genus window gives g ≤ 4.
The word-length rule 9 = 3·3 depends on the once-stabilised three-strand presentation σ_0^{2g}σ_1 and is
not used." The Higgs-occupancy argument is dropped from the cutoff (both Higgs candidates stay open).
intro-key-results: "... allows exactly three generations, provided each link component stays
null-homologous on the surface".

## Step 2: presentation-independent routes and a no-go (18:0xZ)
Two routes on main use only invariants of T(2,2k), and both give {1,2,3}
(`even_ladder_two_premises_agree`, Lean):
(i) Separating embedding: the minimal Seifert surface (genus k−1, two boundary curves) embeds in Σ_4 with
    each component null-homologous and essential ⇒ k ≤ g − 1 = 3.
(ii) S_5 equivariance: the Milnor monodromy of T(2,2k) has order lcm(2,2k) = 2k, a link invariant. If it
    is realised by an automorphism of Bring's surface, 2k is an element order of S_5 ({1,…,6}) ⇒ k ≤ 3
    (`EquivariantGenerationBridge`, a class with no instance).
No-go for the plain invariants. Genus, signature, linking number and Alexander polynomial are invariants
of T(2,2k) in S³. They cannot decide the question, because the abstract Seifert surface F_k embeds in Σ_4
non-separatingly (configuration A) for every k ≤ 4 (`configA_bring`). So g = 4 and g ≤ 3 are separated only
by a property of how F_k sits in Σ_4 (route i) or of how the monodromy acts on Σ_4 (route ii), never by
the link alone. Each route needs one premise, and neither premise is derived.
Z/5 remark: in the three-plus-one split, the coupling line has charge d and the generations have
2d, 3d, 4d. Together they use all four non-zero classes of Z/5, so a fourth generation with its own
non-zero charge does not fit. This is not a derivation, since the split was set up for three
generations.

## Step 3: comparing the two premises (18:1xZ)

Facts used (cited, standard): S_5 acts conformally on Bring's surface Σ_4 with quotient orbifold
signature (0; 2, 4, 5) (Riemann–Hurwitz: 6 = 120(−2 + 1/2 + 3/4 + 4/5)). So a non-identity element has a
fixed point only if its order divides 2, 4 or 5. Elements of order 3 and 6 have no fixed points. An
order-6 element g = (abc)(de) has g³ = (de), a transposition, which does have fixed points.

Milnor fibre of T(2,2k): F_k = {x² + y^{2k} = 1}, genus k−1, two boundary curves, χ = 2 − 2k.
Monodromy h(x, y) = (−x, e^{πi/k} y), of order 2k.

### Monodromy premise, read geometrically, fails at k = 3
Suppose some g ∈ S_5 of order 6 preserves an embedded copy of F_3 (with any action at all, not only h).
g is orientation-preserving and conformal, so its powers have isolated fixed points, and none lies on ∂F_3:
near a boundary fixed point the involution would rotate by π and swap the two sides of F_3. In ⟨g⟩ only g³
(order 2) has fixed points, so the quotient F_3/⟨g⟩ is an orbifold Q with r cone points, all of order 2.
Riemann–Hurwitz gives χ(F_3) = 6χ(Q) − 6·r·(1/2), that is −4 = 6χ(Q) − 3r. Reducing mod 3 gives
−4 ≡ 2 ≢ 0, a contradiction. So no element of order 6 in S_5 preserves any embedded F_3, and the Milnor
monodromy of T(2,6) is not realised by Bring's symmetries. (The same holds for h directly: h² fixes the
two points (±1, 0), but order-3 elements of S_5 act freely on Σ_4.)
- k = 1: h is a free rotation of the annulus by π; an involution can do this. No obstruction.
- k = 2: CORRECTION. This also fails, and main already proves it: lean/QOU/BringsSurface/
  EvenLadderMonodromyFixedPoints.lean (`no_equivariant_k2`, `no_equivariant_k3`). For a 4-cycle g on
  Bring, Fix(g²) = Fix(g) (2 points each, Macbeath's formula). Since h² fixes (1,0) but h fixes nothing,
  a 4-cycle cannot restrict to h.
So the geometric monodromy premise keeps only k = 1 (main's Lean, Dec 4). My Euler argument for k = 3 is
slightly stronger than main's, since it rules out every order-6 action on F_3 and not only h:
  theorem no_order_six_action_on_F3 : ¬ ∃ χ r : ℤ, -4 = 6 * χ - 3 * r := by rintro ⟨χ, r, h⟩; omega Main's EquivariantGenerationBridge only
asks for an element of order 2k. That is a numerical coincidence test, not a realisation, and its
geometric version contradicts its own conclusion at k = 3.

### Null-homologous premise is satisfied for k = 1, 2, 3
Σ_4 = C_1 ∪ F_k ∪ C_2 with C_i of genus h_i ≥ 1, one boundary curve each, and h_1 + h_2 = 5 − k:
k = 1: (2, 2); k = 2: (1, 2); k = 3: (1, 1). These exist by the classification of surfaces
(`configB_bring`). Each boundary curve separates and is essential. For k = 4 we would need h_1 + h_2 = 1,
so one side is a disk and the curve is inessential.

### Relation between the premises
Neither implies the other. The null-homologous premise holds at k = 3, and the geometric monodromy
premise fails there. No single statement about the S_5 action gives both: any S_5-geometric version
excludes k = 3. So the monodromy route does not need less. Recommendation: keep the card on the
null-homologous premise. Keep the order-of-S_5 agreement only as a remark that names its numerical
nature, and add the k = 3 obstruction as a proposition.


## Step 4: where the order test is offered as a reason, and the colour-singlet route (18:1xZ)
Places that offer the order-2k test:
- knots-particles-confinement/three-generations-even-ladder.md: "The same three values are exactly those
  for which S_5 has an element of order 2k, the order of the Milnor monodromy". This is labelled a
  separate observation, but it does not say that realisation fails.
- lean/QOU/StandardModel/EvenLeptonLadderS5Equivariance.lean docstring: EquivariantGenerationBridge
  "under the bridge, there are exactly three generations". It does not point to the realisation no-go.
- nuclear-interactions/symmetry-preserving-leptons.md: old odd ladder T(2,3/5/7). It says "the equivariant
  criterion predicts exactly two generations ... Three generations are observed, matching the
  topological-embedding criterion", which chooses between criteria by the observed count, and it uses
  "genus saturation at T(2,9)". Superseded by the even ladder (Carl, 2026-12-04).
- No block cites EvenLadderMonodromyFixedPoints.
Draft correction, appended to the three-generations sentence: "This agreement is numerical only. Realising
the Milnor monodromy by an automorphism of Bring's surface fails for k = 2 and k = 3 (fixed-point count;
Lean EvenLadderMonodromyFixedPoints), so the S_5 order test is not a second derivation." Add the same
pointer to the EquivariantGenerationBridge docstring.

Colour-singlet route (19405, ColourSingletNullHomology on main since Dec 4). A lepton component is
null-homologous if its homology class is fixed by the colour S_3, and the colour S_3 acts through a point
stabiliser (its odd elements are odd in S_5). 19405 turns the parity part into an iff, and the Bring–Weyl
clause of N34 (19409) supplies the parity. What is still missing is exactly one statement: the carrier class
in H_1(Σ_4) of a colourless strand is fixed by the colour S_3 (an equivariance of the strand → H_1
dictionary). It does not follow from N34. N34 says how colour permutations sit in S_5, not where a lepton's
curves lie. Since H¹ has no colour-fixed vectors, this statement is equivalent to the null-homology premise
itself, restated in representation terms. So the colour route renames the premise as "colourless strands
carry colour-invariant classes". That is a more natural premise, shared with confinement, but it is not
a derivation.
