The categorical :refterm[lepton number]{#meqou-standard-model:lepton-number-categorical} has several structural properties.

Each :refterm[beta decay]{#meqou-standard-model:beta-decay-skein} applies the Skein relation at one crossing. This produces a smoothing $L_0^{\pm}$. It contains exactly one lepton and one antilepton, so it leaves the sum of lepton charges unchanged ([lepton number is additive](#meqou-standard-model:prop:lepton-number-additive)).

Each smoothing $L_0^{\pm}$ contributes:
- One charged lepton ($e^- = \sigma_0\sigma_1\sigma_0$, or $e^+$, its mirror word with dual strand weights by [antiparticle](#meqou-standard-model:def:antiparticle)) with lepton number $\pm 1$.
- One :refterm[neutrino]{#meqou-standard-model:neutrino-knot} or antineutrino ($\nu_e$, one strand with framing $+1$, or $\nu_e^{\sigma}$, the dual strand, drawn as its mirror with framing $-1$) with lepton number $\mp 1$.

The net lepton number of each $L_0^{\pm}$ pair is zero.

**Conservation.**
Lepton number is conserved by construction:

1. Skein smoothings produce lepton pairs with net lepton number $0$ ([item 2](#meqou-standard-model:prop:lepton-number-additive)). The nuclear sector loses one crossing. Hadrons carry lepton number $0$. The total is $\Delta L = 0$.
2. Gröbner–Shirshov re-reduction acts within the Iwahori–Hecke algebra. It produces no smoothings. The total is $\Delta L = 0$.
3. Markov moves change the braid representative but not the :refterm[link type]{#meqou-foundations:link-type}. The total is $\Delta L = 0$.

Every process expressed as a sequence of Skein relations and Hecke reductions conserves lepton number.

**Lepton number is not a $\mathbb{Z}$-grading (proved).**
The Skein module $\mathcal{K}(S^3; q)$ admits no $\mathbb{Z}$-grading by the
smoothing count with the nuclear sector in grade $0$ and each smoothing shifting
the grade by $+1$.

The skein relation is *inhomogeneous* for such a grading. Writing it as
$$
  L_+ - L_- = (q - q^{-1})\,L_0 ,
$$
the left-hand side is a difference of grade-$g$ classes, hence grade $g$,
while the right-hand side carries one further smoothing, hence grade $g+1$
(scalars are grade-preserving). An element lying in two distinct homogeneous
components is $0$, so the relation forces $(q - q^{-1})L_0 = 0$ and
$L_+ = L_-$. Imposing the grading therefore annihilates every smoothing:
it would make lepton number identically $0$, which is the one value it
cannot take.

This is an exact structural exclusion of *one construction* (by the defining disjointness of homogeneous components); it does not
touch lepton number itself, the Skein module, or the $Y = B - L$ route.

**What this leaves, and where $L$ does live.**
An inhomogeneous relation is what a *filtration* tolerates rather than a
grading, but the Vassiliev filtration grades **invariants** $v : K \to R$, not states,
so it does not by itself supply a state-valued $L$.

The carrier is the **braid word**, not the knot type. This is forced:
$L$ cannot factor
through the unframed knot type, since the mirror must move the carrier and the
unknot is amphichiral. It is also the convention of
[Crossing reversal gives the mirror picture of the antiparticle](#meqou-standard-model:prop:antiparticle-crossing-reversal), which takes the mirror to be
$\sigma_i \mapsto \sigma_i^{-1}$ on braid words, records that it
*preserves the knot type*, and notes that it agrees with braid inversion on traces.

In its two-strand diagram $\nu_e$ is the closure of $\sigma_1$. The braid words are $\nu_e = \sigma_1$ and, under the three-strand electron assignment
([electron](#meqou-standard-model:def:electron-knot)), $e^- = \sigma_0\sigma_1\sigma_0$, with
mirrors $\sigma_1^{-1}$ and $\sigma_0^{-1}\sigma_1^{-1}\sigma_0^{-1}$, which are distinct braid words
(the neutrino words close to the unknot, the electron words to the positive and
negative Hopf links), which is exactly how the mirror acts freely. Both electron
words have writhe $\pm 3$.
The writhes follow from the
words, and the candidate
$$
  L(\beta) = \mathrm{sign}\bigl(\mathrm{writhe}(\beta)\bigr)
$$
reproduces every row of the table below, hadrons included. It is a
**candidate**, not a derivation: $\mathrm{sign}$ is a choice of function, the
quark braid word is still not yet specified, and chirality ($u_L$ vs
$u_R$) is not yet represented.

**And it is refuted, under both readings of the gauge freedom.**

*Markov II.* Stabilisation raises the writhe by $1$ without changing the link,
so $L$ jumps from $0$ to $1$ on the baryon, violating conservation clause 3
above, which requires $\Delta L = 0$ under Markov moves.

*Minimal-level normal forms.* The escape from the first refutation was that
states are Gröbner--Shirshov normal forms, with the observable evaluated at the
lowest level of the :refterm[aether]{#meqou-annexes:aether} tower. That closes the escape rather than opening
it. The neutrino words $\sigma_1^{\pm 1}$ close to $\unknot = T_{2,1}$, the **unknot**, whose
braid index is $1$: its minimal-level normal form is the *empty* word, and so is
its mirror's. At the level where the framework says observables live, $\nu_e$
and $\nu_e^{\sigma}$ are the **same state**, and no function of the state can
give them $+1$ and $-1$, quite apart from $\mathrm{sign}(0) = 0 \neq +1$.
This is proved, and it is the same obstruction
established above for the unframed knot type,
reappearing once the canonical representative is pinned.

So the "carrier is the braid word, not the knot type" escape is unavailable at
minimal level, where the braid word is determined by the knot type. Thus $L = \mathrm{sign}(w)$ is refuted; lepton number itself and the $Y = B - L$
route are untouched, and what the refutation locates is that $L$ must come from
data the writhe does not carry: the framing or the smoothing history, not the
crossing sum.

**The antiparticle is told by the strand, not by the word.** The [antiparticle](#meqou-standard-model:def:antiparticle) keeps the sign of every crossing and has the dual strand weights, so a lepton and its antilepton have the same writhe. The mirror pairs in the paragraphs above are a lepton's word and the mirror picture of its antilepton, and only in that picture does the orientation of the word separate them. The refutation of $L = \mathrm{sign}(w)$ above does not depend on this and still stands. The weights are data the writhe does not carry, of the kind the refutation calls for.

**Individual lepton assignments.**

| Particle | Knot type | Lepton number $L$ | Origin |
|----------|-----------|:---:|--------|
| $e^-$ | $\sigma_0\sigma_1\sigma_0$ (closure: positive Hopf link) | $+1$ | $L_0^{-}$ charged component ($\beta^-$) |
| $e^+$ | $\sigma_0^{-1}\sigma_1^{-1}\sigma_0^{-1}$ with dual weights (closure: negative Hopf link) | $-1$ | $L_0^{+}$ charged component ($\beta^+$) |
| $\nu_e$ | one strand (closure: unknot, framing $+1$) | $+1$ | $L_0^{+}$ neutral component ($\beta^+$) |
| $\nu_e^{\sigma}$ | one strand with dual weights (closure: :refterm[mirror unknot]{#meqou-standard-model:antineutrino-knot}, framing $-1$) | $-1$ | $L_0^{-}$ neutral component ($\beta^-$) |

The charged lepton carries $L = \pm 1$. The neutrino carries $L = \mp 1$. Each pair sums to zero.

**The $\chi = -6$ constraint.**
In the Descartes universe, the Euler characteristic $\chi_{\mathrm{eu}}(M_0) = -6$ constrains :refterm[Bring's surface]{#meqou-foundations:brings-surface}. The :refterm[torus knot generators]{#meqou-standard-model:torus-knot-generators} $T(2, n)$ with odd $n \leq 7$ exhaust the fermion spectrum. In the two-strand torus-knot model the electron ($T_{2,3}$) and neutrino ($\unknot = T_{2,1}$) are the lowest torus knots in this sequence, and the smoothing $L_0^{-}$ decomposes into those single-component closures. **This selection does not hold for the three-strand electron braid.** The closure of $\sigma_0\sigma_1\sigma_0$ is the Hopf link, which has two components and is not a $T(2,n)$ with odd $n$. So the $\chi = -6$ constraint, as stated, does not select the electron. This concerns only the genus-exhaustion argument above, not lepton number, whose conservation clauses above do not use it.

**Which moves conserve lepton number.**
In the Standard Model, lepton number conservation is an accidental symmetry. Here, skein smoothings, Hecke reductions and Markov moves conserve it, by the three clauses above. The Skein relation is the operation among them that changes crossing type, and it always produces exactly one lepton pair. The Iwahori–Hecke algebra contains no mechanism to produce an odd number of leptons.

A Majorana mass term for the right-handed neutrino $\nu^c$ is not one of these moves, and it changes lepton number by two. The joint five-strand volume form arising from [axiom S0 of the Standard Model](#meqou-standard-model:def:standard-model) allows it, if that form holds for the strands with every charge that the couplings preserve, and does not fix its size ([one generation from five strands](#meqou-annexes:prop:even-strand-generation)).
