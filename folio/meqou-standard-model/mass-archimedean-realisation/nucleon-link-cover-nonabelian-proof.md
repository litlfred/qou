Three of the four colourings are small and can be checked by following the word. The fourth needs an
infinite group, which we glue together from two groups of matrices.

**Three blocks: permutations.** Here $a = 1$, and in cycle notation the other colours are

| block | $\Gamma$ | $b$ | $c$ |
|---|---|---|---|
| proton, $\sigma$ | permutations of $\{0,\dots,4\}$ | $(1\,2\,3\,4)$ | $(0\,1\,4)(2\,3)$ |
| neutron, $\sigma$ | permutations of $\{0,\dots,5\}$ | $(0\,1\,2\,3\,4)$ | $(2\,5\,4)$ |
| neutron, $\sigma^{-1}$ | permutations of $\{0,\dots,4\}$ | $(0\,1\,2\,3\,4)$ | $(2\,3\,4)$ |

Following the eleven letters of the word gives the colours $1, b, c$ back, and
$bc \ne cb$. This is a finite check.

**The proton block on the $\sigma^{-1}$ branch.** A search in some small groups found no such
colouring, so we build a group for it. Take the colours

$$
  a = u v^{-1} u, \qquad b = u^{-1} v\, u^{-2} v^{-1} u^{-1}, \qquad c = u
$$

as words in two letters $u$ and $v$. Put $h = v^2$ and $\mu = u^2$. Following the eleven letters, the
colours close up if $h\mu = \mu h$ and if the following relations hold. The first involves only $u$ and
$h$, and the second only $v$ and $\mu$:

$$
  (u h)^3 = u^2, \qquad (v\mu)^4 = v^6 .
$$

So it is enough to satisfy each relation in a group of its own and to glue the two groups
along the subgroup of $h$ and $\mu$. Here are two groups of linear maps of the plane
$\mathbb{Q}^2$:

$$
  v = \begin{pmatrix} -2 & 4 \\ -2 & 2 \end{pmatrix},\quad
  \mu = \begin{pmatrix} 3 & -1 \\ 2 & 0 \end{pmatrix},\quad
  v^2 = -4,
  \qquad\text{and}\qquad
  u = \begin{pmatrix} 0 & -4 \\ 16 & 0 \end{pmatrix},\quad
  h = \begin{pmatrix} \tfrac14 & 0 \\ -1 & 1 \end{pmatrix},\quad
  u^2 = -64 .
$$

The first group satisfies the second relation, since $(v\mu)^4 = -64 = v^6$, and the second group
satisfies the first relation.

In each of the two groups $\mu$ and $h$ commute and generate a free abelian group of rank
two. To see this for the first group, apply $\mu^m h^n$ to the eigenvectors $(1,2)$ and
$(1,1)$ of $\mu$, with eigenvalues $1$ and $2$, while $h = -4$. If the product is the
identity, the first vector gives $(-4)^n = 1$, so $n = 0$, and then the second gives
$2^m = 1$, so $m = 0$. The second group is similar: $h$ fixes $(0,1)$ and
divides $(3,4)$ by $4$, while $\mu = -64$.

Let $\Gamma$ be the amalgam of the two groups over $\mathbb{Z}^2$, where $\mu$ and $h$ on
one side are identified with those on the other. Each factor embeds in an amalgam over a
common subgroup. In $\Gamma$ both relations hold, so the colouring closes up.

It remains to see that $a^{-1}b$ and $a^{-1}c$ do not commute. The second relation gives
$a^{-1}b = u v^{-1} u$, and $a^{-1}c = u^{-1}v$. If these two commuted, then $u$ and $v$ would
commute, and so would $u$ and $h = v^2$. But $u$ and $h$ lie in the second factor and do not
commute there, and that factor embeds in $\Gamma$.
