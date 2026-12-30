The coalgebra $C_{a,\le J}$ of [the observer coend colimit](#thm:aether-as-observer-colimit) is built after transcription, from the fibres $\tau_a(X)$. Its symmetry group $G = \mathrm{Aut}(\tau_a)$ therefore belongs to the fibre functor, not to the category. Nothing pulls $G$ back to the category in a natural way, and the category may be much larger than the representations of $G$. The same coend can, however, be formed inside a braided category itself, with no fibre functor at all.

Let $\mathcal{A}$ be a braided tensor category with duals in which the coend below exists. An example is the ind-completion of the finite-dimensional type-one $U_q(\mathfrak{g})$-modules, for any $q$ that is not a root of unity. Set
$$
\mathfrak{F}_{\mathcal{A}} \;=\; \int^{X \in \mathcal{A}} X^{\vee} \otimes X .
$$
Lyubashenko \cite{lyubashenko1995} and Majid \cite{majid1995} showed that $\mathfrak{F}_{\mathcal{A}}$ is a Hopf algebra in $\mathcal{A}$ itself (a braided Hopf algebra):
- its counit is induced by the evaluations $X^{\vee} \otimes X \to \emptystrand$;
- its product uses the braiding.

For $\mathcal{A} = \mathrm{Rep}_q(G)$ it is the reflection equation algebra, a quantization of the coordinate ring $\mathcal{O}(G)$ with the Semenov-Tian-Shansky Poisson bracket.

Ben-Zvi, Brochier and Jordan made this object the algebra of the annulus. In \cite{ben-zvi-brochier-jordan2018-character-varieties} they identify the factorization homology of $\mathcal{A}$ over the annulus with $\mathfrak{F}_{\mathcal{A}}$-modules in $\mathcal{A}$, and they prove Theorem 1.1 of that paper:
- every object $M$ of a braided module category over $\mathcal{A}$ carries a canonical algebra map $\mu_M \colon \mathfrak{F}_{\mathcal{A}} \to \underline{\mathrm{End}}_{\mathcal{A}}(M)$, a quantum moment map;
- when $M$ is a progenerator, the module category is the category of $\underline{\mathrm{End}}_{\mathcal{A}}(M)$-modules.

Their earlier paper \cite{ben-zvi-brochier-jordan2018-integrating} (Theorems 1.5 and 1.7) computes factorization homology over punctured surfaces by explicit algebras assembled from copies of the same object.

When a fibre functor $\tau$ is given and preserves the coend, it carries $\mathfrak{F}_{\mathcal{A}}$ to the matrix-coefficient coend $\int^{X} \tau(X)^{\vee} \otimes \tau(X)$:
- the coalgebra structures agree, and $\tau$ sends the counit of $\mathfrak{F}_{\mathcal{A}}$ to the trace map $\varepsilon_a([\varphi \otimes x]_X) = \varphi(x)$ of the theorem;
- the products differ, and Majid's transmutation \cite{majid1995} converts the braided product into the ordinary one.

The comparison runs one way only: $\mathfrak{F}_{\mathcal{A}}$ exists whether or not a fibre functor does. The observer coalgebra is therefore the image under transcription of an object that already lives in the category. That object, not the group $G$, is the structure a transcription-free account of the aether can use.
