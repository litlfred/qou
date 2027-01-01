The coordinate of $b \cdot e_w$ at $e_T$ is a product of minors,
$$
  p_T(b\,w) = \prod_{j=1}^{r} p_{C_j}(b\,w), \qquad p_C(g) = \det\bigl(g_{c,\,l}\bigr)_{c \in C,\; l \leq \lvert C \rvert} ,
$$
where $b\,w$ is the matrix with the columns $b e_{w(1)}, \dots, b e_{w(n)}$. So the formula is a statement on the functions $p_T$ on the *cell* of $w$, the set of the
$b\,w$ with $b$ upper triangular without zeros on the diagonal: those with $T \in B_w$ are a basis of the span of all of them. Independence can be read off from one leading
minor at a time. Spanning is harder: a relation that holds for all matrices expresses $p_T$ by products that need not be standard below $w$. The proof starts from the case where the cells of all permutations are
allowed and cuts down to $w$ one column length at a time; independence is what makes each cut exact.

For subsets $D$, $C$ of $\{1, \dots, n\}$ write $D \preceq C$ if, for every $m$, $D$ has at least as many elements below $m$ as $C$. For sets of equal size this means that the $i$-th smallest
element of $D$ is at most that of $C$ for all $i$. Two facts are used throughout.

- *(a)* On the cell of $\tau$ let $C = \tau(\{1, \dots, k\})$. Then $p_C$ has no zero there, and a minor $p_D$ with $\lvert D \rvert = k$ that is not zero there has
  $D \preceq C$. Indeed, a nonzero term of the determinant matches each element of $D$ to an element of $C$ that is at least as large.
- *(b)* $u \leq v$ in the Bruhat order exactly when $u(\{1,\dots,k\}) \preceq v(\{1,\dots,k\})$ for all $k$.

**Step 1: smaller cells.** *Over an infinite domain, let $F$ be a combination of products $p_T$ of the given sizes. If $F$ is zero on the cell of $w$, it is zero on the cell of every
$u \leq w$.* The products $p_T$ change by one common factor when a multiple of an earlier column is added to a scaled later one. Use induction along $w = s_i u > u$. The columns
$b e_i$ and $b e_{i+1}$ stand in this order in $b\,u$. Replace $b e_i$ by $b e_i + t\, b e_{i+1}$. For $t \neq 0$ subtract this new column from $t$ times the later column $b e_{i+1}$, which leaves $-b e_i$ in
the later place. This is a column operation of the allowed kind, and the result is a point of the cell of $w$, so $F$ is zero
at it. As $F$ is a polynomial in $t$, it is zero at $t = 0$ too. So $F$ is zero on the cell of $u$. The same column operation shows that for each upper triangular $b$ the function $g \mapsto F(b\, s_i\, g)$ is zero on the
cell of $u$. This function is again a combination of products $p_T$ of the given sizes, because by the Cauchy–Binet formula a minor $p_C(a g)$ is a combination of the minors $p_D(g)$ with $\lvert D \rvert = \lvert C \rvert$.
By induction both functions are zero on the cells below $u$. By the lifting property of the Bruhat order, a permutation below $w$ is either below $u$ or $s_i$ times one below $u$.

**Step 2: independence.** *Let $Z \subseteq S_n$. Over an infinite domain, the $p_T$ with $T \in \bigcup_{\tau \in Z} B_\tau$ are linearly independent on the cells of $Z$.* Take a relation and, among the
sequences with a nonzero coefficient, one whose first set $C$ is lowest. By Step 1 the relation holds on the cells of the $\tau$ that lie below an element of $Z$ and have
$\tau(\{1,\dots,k_1\}) = C$. By (a) only sequences with first set $C$ survive there, and the common factor $p_C$ has no zero. What is left is a relation for the sizes $k_2, \dots, k_r$, so all
its coefficients are zero by induction, a contradiction.

**Step 3: all matrices.** *Over $\mathbb{Z}$, every $p_T$ has a nonzero integer multiple that is a combination of the $p_S$ with $S \in B_{w_0}$, as functions of all matrices.* Order the sizes so that they
decrease. If $C_j \not\preceq C_{j+1}$ for neighbours, there is an $m$ such that $C_{j+1}$ has more elements below $m$ than $C_j$. Choose the rows of $C_j$ that are at least $m$ and the rows of $C_{j+1}$
below $m$. These are more than $\lvert C_j \rvert$ rows. The alternating sum of $p_{C_j}\, p_{C_{j+1}}$ over all permutations of the chosen rows is an alternating form in more than $\lvert C_j \rvert$ vectors of
length $\lvert C_j \rvert$, so it is zero \cite[§8.1]{fulton1997}. The permutations that keep both sets of rows give a positive multiple of $p_{C_j}\, p_{C_{j+1}}$. In all other terms $C_j$ loses an element
$\geq m$ and gains only elements $< m$, so the binary number $\lvert C_j \rvert_2 = \sum_{c \in C_j} 2^c$ drops, and $C_1, \dots, C_{j-1}$ do not change. So the sequence $(\lvert C_1 \rvert_2, \lvert C_2 \rvert_2, \dots)$ drops in the
lexicographic order, which has no infinite descent here. By induction a multiple of $p_T$ is a combination of products $p_S$ with $C_1 \preceq C_2 \preceq \cdots$. These $S$ are the
semistandard tableaux of the shape, and by [the count at $x = 1$](#prop:demazure-standard-columns) there are $\lvert B_{w_0} \rvert$ of them, a number that does not depend on the order of the sizes. Now take the
$\lvert B_{w_0} \rvert$ products from $B_{w_0}$, together with $p_T$. These are $\lvert B_{w_0} \rvert + 1$ elements of a space spanned, up to multiples, by $\lvert B_{w_0} \rvert$ elements, so they satisfy a relation. By
Step 2 the coefficient of $p_T$ in it is not zero.

**Step 4: cutting down.** Say that the sizes $k_1, \dots, k_r$ are *good* on a set $Y$ of permutations if on the cells of $Y$ every $p_T$ has a nonzero integer multiple that is a combination of the $p_S$,
$S \in \bigcup_{\tau \in Y} B_\tau$. By Step 1 this property passes to the set of all permutations below an element of $Y$. *Let $Y$ contain with each permutation all smaller ones, let $k, k_1, \dots, k_r$ be good on $Y$, and let $\lvert C \rvert = k$. Then $k_1, \dots, k_r$ are good on
$Y_C = \{v \in Y : v(\{1,\dots,k\}) = C\}$.* For a proof, write
$$
  m\; p_C\, p_T = \sum_{S} c_S\, p_S \qquad \text{on the cells of } Y .
$$
Look first at the $v \in Y$ with $v(\{1,\dots,k\}) \prec C$. By (a) the left side is zero there, and so are the terms whose first set $D$ does not satisfy $D \prec C$. The terms with $D \prec C$ are standard below such
$v$, so $c_S = 0$ for them by Step 2. On the cells of $Y_C$ the terms with $D \not\preceq C$ are zero as well. So only terms with first set $C$ are left, and $p_C$ cancels.

Start with the sizes $1, 2, \dots, n, k_1, \dots, k_r$, which are good on $S_n$ by Step 3, and cut with $C = w(\{1\})$, then $C = w(\{1,2\})$, and so on up to $n$, passing to all smaller permutations before each cut. What
remains are the sizes $k_1, \dots, k_r$ and a set that contains $w$. By (b) all its elements are below $w$. So *on the cell of $w$ every $p_T$ has a nonzero integer multiple that is a
combination of the $p_S$ with $S \in B_w$.*

**Step 5: from $\mathbb{Z}$ to $R$.** Let $b$ be the generic matrix. A function that is zero on the cell over an infinite domain is zero as a polynomial in the $b_{il}$. Let $L \subseteq \mathbb{Z}^{B_w}$ be spanned by the vectors
$(\text{coefficient of } b^m \text{ in } p_S(b\,w))_{S \in B_w}$, one for each monomial $b^m$. If $L$ were not everything, there would be a prime $p$ and a nonzero linear form $\mathbb{Z}^{B_w} \to \mathbb{F}_p$ that is zero on $L$.
It would be a linear relation of the $p_S$, $S \in B_w$, over $\mathbb{F}_p$, hence over the infinite domain $\mathbb{F}_p[t]$, against Step 2. So $L = \mathbb{Z}^{B_w}$, and there are integral linear forms $\lambda_S$ on polynomials, each using
finitely many coefficients, with $\lambda_S(p_{S'}) = \delta_{S S'}$ for $S, S' \in B_w$. Apply $\lambda_S$ to $m\, p_T = \sum_S c_S\, p_S$: every $c_S$ is $m\, \lambda_S(p_T)$. Hence
$$
  p_T(b\,w) = \sum_{S \in B_w} a_{T S}\; p_S(b\,w), \qquad a_{T S} = \lambda_S(p_T) \in \mathbb{Z} .
$$
This identity of integral polynomials holds over $R$. It says that the coordinate at $e_T$ of a vector of $V_w$ is the combination of its coordinates in $B_w$ with the coefficients $a_{TS}$, so a vector of $V_w$ with zero coordinates in $B_w$ is zero.
The forms $\lambda_S$ give vectors of $V_w$ whose coordinates in $B_w$ are the unit vectors. This is item 1.

**Step 6: weights.** Every term of $p_T(b\,w)$ has degree $\lvert \{j : i \in C_j\} \rvert$ in the variables of row $i$. So a coefficient vector of $b \cdot e_w$ involves only $e_T$ of one weight, and $V_w$ contains the weight
components of its elements. By item 1 the part of weight $x^\nu$ is isomorphic to the functions on the $T \in B_w$ with $x^T = x^\nu$. Their number is the coefficient of $x^\nu$ in $\sum_{T \in B_w} x^T$, which is
$\pi_w(\prod_j x_1 \cdots x_{k_j})$ by [the formula for standard column sequences](#prop:demazure-standard-columns). This is item 2.

**Step 7: orbits.** A linear form on $M$ is zero on all coefficients of $b \cdot e_w$ exactly when it takes $b \cdot e_w$ to the zero polynomial. Over an infinite domain this means that it is zero at all upper triangular $b$ without
zeros on the diagonal: multiply by $\prod_i b_{ii}$ to include the others. This is item 3. $\square$
