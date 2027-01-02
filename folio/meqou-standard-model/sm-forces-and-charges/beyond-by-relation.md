The axioms **S0** to **S2** of [the Standard Model](#def:standard-model) say which strands there are, that they are independent, and how many copies of $\mathcal{G}$ occur in $\mathcal{M}$. They leave some coefficients free. Each theory in this table changes one or more of them. None is claimed to be true, and none is excluded by a proof: **S0** excludes joined strands and further strands by assumption. The comparison with experiment is in Volume 3 (*Empirics*).

**Two strands become one.**

| Theory | What replaces S0, mathematically | Physics it predicts | Status of the mathematics |
|---|---|---|---|
| $\mathrm{SU}(5)$, Georgi and Glashow \cite{georgi-glashow1974} | One strand $Z$ of degree $5$. It takes the place of $W$, $V$, and $L$, and after breaking it becomes $W_x \oplus V_y = (W \otimes L^{\otimes x}) \oplus (V \otimes L^{\otimes y})$. Its volume form then gives $\det(W_x \oplus V_y) \cong \emptystrand$, i.e. $3x + 2y = 0$. | $12$ force carriers that turn quarks into leptons, and so proton decay. One coupling at high energy, with $\sin^2\theta_W = \tfrac38$. Magnetic monopoles. | [Proved](#prop:strands-joined): $Z$ is not a sum of two strands while its crossing lasts. The rest is cited. |
| Pati and Salam \cite{pati-salam1974} ([beyond-SM table](#rem:beyond-standard-model)) | One strand $U$ of degree $4$, which becomes $(W \otimes N) \oplus N'$ for two lines with charges $B - L = \tfrac13$ and $-1$, and a second strand $V_R$ of degree $2$. Matter is $(U \otimes V) \oplus (U^* \otimes V_R)$. | $6$ carriers that turn a quark into a lepton, for example in $K_L \to \mu e$. A $W_R$ boson. | The same proposition covers $U$. [The charges](#prop:further-line) are proved. The rest is cited. |
| $\mathrm{SO}(10)$ \cite{fritzsch-minkowski1975} | One strand of rank $10$ with a pairing with itself, which becomes $Z \oplus Z^*$. The sixteen matter states, $\mathcal{G} = \Lambda^{\mathrm{even}} Z$, become one elementary strand, a half-spinor. | Everything in the two rows above, and a right-handed neutrino as part of the same multiplet. | Cited, for $q = 1$. A strand of rank $10$ that is its own antistrand [is not a fundamental strand](#meqou-foundations:prop:fundamental-strand-degree), because the ring of its pairing grows exponentially. So this theory needs a weaker axiom N0 as well. |

**One more strand.**

| Theory | What is added, mathematically | Physics it predicts | Status of the mathematics |
|---|---|---|---|
| Left and right ([beyond-SM table](#rem:beyond-standard-model)) | An independent strand $V_R$ of degree $2$. The line then counts $B - L$, and hypercharge is $\tfrac12(j - 1) + \tfrac12(B - L)$. After breaking, $V_R$ becomes two lines. | A $W_R$ boson, a second $Z$ boson, and heavy neutrinos. | [The charges](#prop:further-line) are proved, and so is [the change of the crossing](#prop:strands-joined) when $V_R$ breaks. |
| Chiral colour \cite{frampton-glashow1987} | A second strand $W'$ of degree $3$: the left-handed quarks carry $W$ and the right-handed quarks carry $W'$. After breaking, $W' = W$. | Eight heavy partners of the gluons. New quarks as well, because each generation has two triplets of $W$ and their anomaly has to cancel. | Cited. The count of two triplets is the level $(1, 1)$ of **S1**. |
| A further line | An independent line $L'$. It is neutral on all matter, or it is without anomalies and then [a combination of hypercharge and $B - L$](#prop:further-line). | A hidden photon in the first case, a $Z'$ boson in the second. | Proved, for the same charges in every generation. |

**The relations inside one strand change.**

| Theory | What changes, mathematically | Physics it predicts | Status of the mathematics |
|---|---|---|---|
| Elliptic colour | The volume form of $W$ becomes the one of Sklyanin's algebra, with the relations $a\,x_i x_{i+1} + b\,x_{i+1} x_i + c\,x_{i+2}^2 = 0$, indices modulo $3$ and $c \neq 0$ \cite{artin-tate-vandenbergh1991}. Then $W$ is not [elementary](#meqou-foundations:def:elementary-strand), because its full turn has order three. $V$ has too few letters for this. | Two strands of different colours can become two of the third colour. The total number of colour strands is conserved, but the amount of each colour only modulo $3$. Then no continuous symmetry protects eight massless gluons. | Expected. That [the Standard Model](#def:standard-model) excludes every elliptic $W$ uses that $W$ is elementary and has two eigenvalues, over $\mathbb C$ and by hand. For generic $a, b, c$ the ring has the size of the polynomial ring in three letters \cite{artin-tate-vandenbergh1991}. The conservation modulo $3$ is read off the relations. With the exchange times a primitive cube root of unity as crossing, $W$ is a [fundamental strand](#meqou-foundations:def:fundamental-object) of a [quantum observable universe](#meqou-foundations:def:quantum-observable-universe) for generic $a, b, c$, by hand. The statement on the gluons is a physical reading. |

**Another number.**

| Theory | What changes, mathematically | Physics it predicts | Status of the mathematics |
|---|---|---|---|
| A fourth generation | The $3$ in **S2** becomes $4$. No relation changes. The phases of the mixing matrix, $\tfrac12(n-1)(n-2)$ for $n$ generations \cite{kobayashi-maskawa1973}, go from $1$ to $3$. | Two more quarks and two more leptons. | Each generation is free of anomalies [by itself](#prop:sm-anomalies), so any number is allowed. |

**Only a coefficient.** Here **S0** to **S2** stay as they are.

| Theory | What is chosen, mathematically | Physics it predicts | Status of the mathematics |
|---|---|---|---|
| Heavy neutrino mass ([beyond-SM table](#rem:beyond-standard-model)) | A nonzero element of $\mathrm{Hom}(\emptystrand, \emptystrand) = R$ for the state at $(0, 0)$, as [explained below](#rem:beyond-standard-model). | Double beta decay without neutrinos. | Follows from **S1**. The physics is cited. |
| A second Higgs doublet | Two copies of the doublet instead of one. Every mass term then has two coefficients. | One charged and two more neutral scalar particles. | Follows from [the charges](#prop:sm-charge). The physics is cited. |
| Equal weights ([beyond-SM table](#rem:beyond-standard-model)) | One rule for the norms of the colour and the weak charges, [the exchange of a colour strand with a weak strand](#meqou-foundations:prop:split-bundle-cross-symmetry-single-norm). | $\sin^2\theta_W = \tfrac38$ at the energy where the rule holds. | Proved from the rule. The rule is not derived. The axioms give the same value from [one scale of the charged strands](#prop:strength-of-the-line), if crossings are read as gauge exchange. |
