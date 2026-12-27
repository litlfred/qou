Assume the [$q$-Geometric Langlands conjecture](#conj:q-geometric-langlands), and let $\mathbb{L}_q$ be linear for the Hecke action of $\mathrm{QCoh}(\mathrm{LocSys}_{\check{G}_q}(X))$. There is an object $\mathcal{P}_q$ of $\mathcal{D}_q\text{-}\mathrm{mod}(\mathrm{Bun}_{G_q}(X))$, constructed from the automorphic side alone, with

$$
  \mathbb{L}_q(\mathcal{P}_q) \simeq \mathcal{O}_{\mathrm{LocSys}_{\check{G}_q}(X)}.
$$

At $q = 1$ the corresponding object is the vacuum Poincaré sheaf, which normalises the Langlands functor by its first Whittaker coefficient \cite{gaitsgory-raskin2024-glc1}.

**What follows.** Given $\mathcal{P}_q$, the equivalence is determined by its values:

$$
  \mathrm{Hom}\bigl(\mathcal{E},\, \mathbb{L}_q(\mathcal{M})\bigr)
  \simeq
  \mathrm{Hom}\bigl(\mathcal{E} \cdot \mathcal{P}_q,\, \mathcal{M}\bigr),
$$

where $\mathcal{E} \cdot \mathcal{P}_q$ is the Hecke action of $\mathcal{E} \in \mathrm{QCoh}(\mathrm{LocSys}_{\check{G}_q}(X))$. On underlying ordinary categories, two equivalences with the same normalisation are isomorphic by exactly one isomorphism that respects it ([uniqueness](#prop:normalised-linear-equivalence)).

**The fibre functor is not enough.** Compatibility with the Hecke action and with the fibre functor $\tau$ does not determine $\mathbb{L}_q$. Already for a torus, the tensor product with a character of non-zero weight respects both and is [not isomorphic to the identity](#prop:fibre-functor-not-normalisation).
