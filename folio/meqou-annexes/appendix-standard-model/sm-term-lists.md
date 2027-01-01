The [addresses](#prop:sm-many-body-terms) say where a term can sit in general. For a mass, a binding energy, a decay and a loop of charge more is known about the form of the quantity, and the list becomes short enough to write down. Each item below states the form it assumes. [Cell terms](#meqou-standard-model:def:cell-term) $\varphi_O$ are the unique terms with $O(X) = \sum_{T \subseteq X} \varphi_O(T)$.

1. *Elementary masses. Take two positions of the [matter grid](#meqou-standard-model:prop:sm-constituents-complete) whose product contains a colour singlet.*
   - *With no Higgs factor the hypercharges must cancel and the two positions must not form a weak doublet. Only $(0,0)$ with itself does this, the right-handed neutrino.*
   - *With one factor of the Higgs doublet, one position is a weak doublet, the other is not, and the hypercharges add to $\pm\tfrac12$. There are exactly four pairs: $(1,1)$ with $(2,0)$, $(1,1)$ with $(2,2)$, $(3,1)$ with $(0,2)$ and $(3,1)$ with $(0,0)$. These are the masses of the up quark, the down quark, the electron and the neutrino.*
   - *With two factors of the Higgs doublet and two weak doublets of matter, the hypercharges add to $\pm 1$ or $0$. The only pair is $(3,1)$ with itself.*
2. *Masses of links. Let $O$ be a quantity on the parts of a link with $O(\varnothing) = 0$. For two components, $O(ab) = O(a) + O(b) + \varphi_O(ab)$. For three components, if $O$ adds up over each pair, then $O(abc) = O(a) + O(b) + O(c) + \varphi_O(abc)$ and the three pair terms are zero.*
3. *Binding. Let $C$ be a finite set of cells. Let each cell $c \in C$ have a neighbourhood $N(c) \supseteq c$ and a weight $g_c$ that may depend on which sites of $N(c)$ are occupied. For $O(X) = \sum_{c \in C,\, c \subseteq X} g_c(X \cap N(c))$,*
$$\varphi_O(T) = \sum_{c \in C,\; c \subseteq T \subseteq N(c)} \;\sum_{c \subseteq U \subseteq T} (-1)^{|T \setminus U|}\, g_c(U).$$
   *So a cluster that lies in no neighbourhood has no term. If the weights of the cells inside $T$ do not change on $T$, the term is $g_T(T)$ when $T$ is a cell, and zero otherwise.*
4. *The cap. Let a site contribute $f(k)$ when it is occupied and $k$ of its neighbours are, and nothing when it is empty, with $f(k) = k\,w$ for $k \le 3$. The term on the site and two or three of its neighbours is zero. On the site and four neighbours it is $f(4) - 4w$.*
5. *Decay into two parts. Let a body $A \sqcup D$ break into $A$ and $D$, let $O(\varnothing) = 0$, and let the two parts settle to the values $a$ and $b$. Then*
$$a + b - O(A \sqcup D) = - \sum_{T \text{ meets } A \text{ and } D} \varphi_O(T) \;+\; \bigl(a - O(A)\bigr) + \bigl(b - O(D)\bigr).$$
   *If $A$ has two members and $A \sqcup D$ has $Z$, exactly $2(Z-2)$ pairs meet both parts.*
6. *Loops of charge. Let $R$ be a commutative ring without additive torsion. Let a finite set of states be paired with their antiparticles, so that the charge $Q$ changes sign and a weight $w$ does not. Then $\sum_s w_s Q_s^k = 0$ for every odd $k$.*
7. *The charges of the grid. Over the sixteen states of one generation, $\sum Q^k = 0$ for odd $k$, $\sum Q^2 = \tfrac{16}{3}$ and $\sum Q^4 = \tfrac{88}{27}$.*

**How to read item 1.** The four pairs with one Higgs factor are the known mass terms of the Standard Model with a right-handed neutrino. The pair with two Higgs factors is the one that Weinberg found for neutrino masses \cite{weinberg1979}. The list is by labels: it says which pairs are allowed, with any number of generations, and not how large the masses are.

**How to read items 3 and 4.** Item 3 is a complete list, because the outer sum runs over the finitely many cells near $T$. Item 4 is an example where a term appears that no cell carries. It is there because the cap counts all neighbours of a site at once.

**What is assumed.** In item 1, one Higgs doublet with hypercharge $\pm\tfrac12$, and that a mass term must be neutral for colour, for the weak doublet and for hypercharge. In item 2, that the mass adds up over components that are not linked. In item 3, that the binding is such a sum over cells, with the sites held fixed. In item 6, that charge enters through closed loops and that a state and its antiparticle have the same mass. [The next remark](#rem:sm-term-completeness-by-formula) compares the formulas of the paper with these lists.
