---
doc_id: arxiv-quant-ph-9907009v2
doc_title: "arXiv:quant-ph/9907009v2 10 Nov 1999"
section_id: page-009
section_title: "Page 9"
section_number: null
pages: 9-9
source_pdf: 9907009v2.pdf
source_sha256: e3f207a1170ff3ed
toc_source: undetermined
doc_brief: "arXiv:quant-ph/9907009v2 10 Nov 1999 — 15 sections: Page 1; Page 2; Page 3"
---
FIG. 4. Time evolution of the 6×6 density matrix for the basis
states |¨- ↑⟩, |¨- ↓⟩, | ¨⌣↑⟩, | ¨⌣↓⟩, | ¨
⌢↑⟩, | ¨⌢↓⟩as the object evolves in
isolation, then decoheres, then gets observed by the subject. The
ﬁnal result is a statistical mixture of the states | ¨⌣↑⟩and | ¨⌢↓⟩,
simple zero-entropy states like the one we started with.
1. Eﬀect of Ho: constant entropy
If the object were to evolve during a time interval t
without interacting with the subject or the environment
(Hso = Hoe = 0), then according to equation (1) its
reduced density matrix ρo would evolve into UρoU † with
the same entropy, since the time-evolution operator U ≡
e−iHot is unitary.
Suppose the subject stays in the state |¨- ⟩and the
object starts out in the pure state |↑⟩. Let the object
Hamiltonian Ho correspond to a magnetic ﬁeld in the y-
direction causing the spin to precess to the x-direction,
i.e., to the state (|↑⟩+|↓⟩)/
√
2. The object density matrix
ρo then evolves into
ρo = U|↑⟩⟨↑|U † = 1
2(|↑⟩+ |↓⟩)(⟨↑| + ⟨↓|)
= 1
2(|↑⟩⟨↑| + |↑⟩⟨↓| + |↓⟩⟨↑| + |↓⟩⟨↓|),
(23)
corresponding to the four entries of 1/2 in the second
matrix of Figure 4.
This is quite typical of pure quantum time evolution: a
basis state eventually evolves into a superposition of ba-
sis states, and the quantum nature of this superposition
is manifested by oﬀ-diagonal elements in ρo. Another fa-
miliar example of this is the familiar spreading out of the
wave packet of a free particle.
2. Eﬀect of Hoe: increasing entropy
This was the eﬀect of Ho alone. In contrast, Hoe will
generally cause decoherence and increase the entropy of
the object. As discussed in detail in Section III and the
Appendix, it entangles it with the environment, which
suppresses the oﬀ-diagonal elements of the reduced den-
sity matrix of the object as illustrated in Figure 4. If Hoe
couples to the z-component of the spin, this destroys the
terms |↑⟩⟨↓| and |↓⟩⟨↑|. Complete decoherence therefore
converts the ﬁnal state of equation (23) into
ρo = 1
2(|↑⟩⟨↑| + |↓⟩⟨↓|),
(24)
corresponding to the two entries of 1/2 in the third ma-
trix of Figure 4.
3. Eﬀect of Hso: decreasing entropy
Whereas Hoe typically causes the apparent entropy of
the object to increase, Hso typically causes it to decrease.
Figure 4 illustrates the case of an ideal measurement,
where the subject starts out in the state |¨- ⟩and Hso is of
such a form that gets perfectly correlated with the object.
In the language of Section II, an ideal measurement is a
type of communication where the mutual information I12
between the subject and object systems is increased to its
maximum possible value. Suppose that the measurement
is caused by Hso becoming large during a time interval so
brief that we can neglect the eﬀects of Hs and Ho. The
joint subject+object density matrix ρso then evolves as
ρso 7→UρsoU †, where U ≡exp

−i
R
Hsodt

. If observing
|↑⟩makes the subject happy and |↓⟩makes the subject
sad, then we have U|¨-↑⟩= | ¨⌣↑⟩and U|¨-↓⟩= | ¨⌢↓⟩. The
state given by equation (24) would therefore evolve into
ρo = 1
2U(|¨- ⟩⟨¨- |) ⊗(|↑⟩⟨↑| + |↓⟩⟨↓|)U †
(25)
= 1
2(U|¨-↑⟩⟨¨-↑|U † + U|¨-↓⟩⟨¨-↓|U †
(26)
= 1
2(| ¨⌣↑⟩⟨¨⌣↑| + | ¨⌢↓⟩⟨¨⌢↓|),
(27)
as illustrated in Figure 4.
This ﬁnal state contains a
mixture of two subjects, corresponding to deﬁnite but
opposite knowledge of the object state.
According to
both of them, the entropy of the object has decreased
from one bit to zero bits.
In general, we see that the object decreases its en-
tropy when it exchanges information with the subject
and increases when it exchanges information with the
environment.4 Loosely speaking, the entropy of an ob-
ject decreases while you look at it and increases while
you don’t5.
4If n bits of information are exchanged with the environ-
ment, then equation (3) shows that the object entropy will
increase by this same amount if the environment is in ther-
mal equilibrium (with maximal entropy) throughout. If we
were to know the state of the environment initially (by our
deﬁnition of environment, we do not), then both the object
and environment entropy will typically increase by n/2 bits.
5 Here and throughout, we are assuming that the total
system, which is by deﬁnition isolated, evolves according to
the Schr¨odinger equation (1). Although modiﬁcations of the
Schr¨odinger equation have been suggested by some authors,
either in a mathematically explicit form as in [55,56] or ver-
bally as a so-called reduction postulate, there is so far no
experimental evidence suggesting that modiﬁcations are nec-
essary. The original motivations for such modiﬁcations were
1. to be able to interpret the diagonal elements of the
density matrix as probabilities and
2. to suppress oﬀ-diagonal elements of the density matrix.
The subsequent discovery by Everett [64] that the probability
interpretation automatically appears to hold for almost all
observers in the ﬁnal superposition solved problem 1, and is
discussed in more detail in, e.g., [29,66–74]. The still more
9
