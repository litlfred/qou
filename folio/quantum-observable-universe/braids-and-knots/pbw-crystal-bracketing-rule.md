Let $K$ be a nonzero commutative ring, $q \in K$ a unit and $S \subseteq K$ a subring with
$q \in S$ and $1 + qS \subseteq S^\times$. Let $(a_{ij})$ be a positive definite symmetrisable
Cartan matrix of type $A$ to $F$: simple or double bonds, no triangles, and only simple bonds
at the short end of a double bond. Write $q_i = q^{d_i}$ for the symmetrising integers $d_i$,
fix $r_i \in K$ with $r_i(q_i - q_i^{-1}) = 1$, and assume that $1 + q_i^2$,
$1 + q_i^2 + q_i^4$ and $1 + q_i^4$ are units. Let $U_q^-$, the Kashiwara operators
$e'_i, \tilde f_i$ and the PBW monomials $P_w(c)$ of a reduced word $w$ of the longest Weyl
group element $w_0$, with $c$ a label in $\mathbb{Z}_{\ge 0}$ for each positive root, be
defined over $K$ by the usual formulas, with $L(\infty)$ the $S$-span of all
$\tilde f_{i_1}\cdots\tilde f_{i_r}\,1$; over $K = \mathbb{Q}(q)$, with $S$ the functions
regular at $q = 0$, these are the objects of Saito's theorem
\cite[Theorem 2.12]{salisbury-schultze-tingley2017}.

Let $w$ be *simply braided* for a letter $i$: braid moves lead from $w$ to a word that starts with $i$, and each move either exchanges two commuting letters or is a rank-two move whose rank-two root system has $\alpha_i$ as its last root. Let $\Delta_1, \ldots, \Delta_k$ be the root systems of the rank-two moves, in order, and $c^\ell$ the labels of the roots of $\Delta_\ell$ other than $\alpha_i$. Let $\varepsilon_i(c^\ell)$ be the label of $\alpha_i$ when $c^\ell$, with $0$ at $\alpha_i$, is carried to the word of $\Delta_\ell$ that starts with $\alpha_i$, and $\varphi_i(c^\ell) = \max\bigl(0,\ \varepsilon_i(c^\ell) - \sum_{\gamma \in \Delta_\ell^+ \setminus \{\alpha_i\}} c_\gamma \langle \gamma, \alpha_i^\vee \rangle\bigr)$. In the string
$$
  )^{\varepsilon_i(c^k)}\, (^{\varphi_i(c^k)} \;\cdots\; )^{\varepsilon_i(c^1)}\, (^{\varphi_i(c^1)}\; )^{c_{\alpha_i}}
$$
cancel each "$($" against a "$)$" to its right. If the leftmost uncancelled "$($" comes from $\Delta_\ell$, let $c'$ replace $c^\ell$ by $\tilde f_i(c^\ell)$: carry $c^\ell$ to the word of $\Delta_\ell$ that starts with $\alpha_i$, raise the first label by one, carry it back, and keep $c_{\alpha_i}$. If none is left, let $c'$ raise $c_{\alpha_i}$ by one. Then $\tilde f_i P_w(c) \equiv P_w(c')$ modulo $q L(\infty)$, and no other labelling of $w$ has this class.

This is \cite[Theorem 4.5]{salisbury-schultze-tingley2017}. There the number of "$($" is written with the weight of $c$ and a term $\varepsilon_i^*(c^\ell)$; the weight must be that of $c^\ell$, and $\varepsilon_i^*(c^\ell) = 0$ because $\alpha_i$ is the last root of $\Delta_\ell$.
