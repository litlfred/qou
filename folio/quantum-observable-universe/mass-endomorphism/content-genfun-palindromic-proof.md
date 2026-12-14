The whole argument rests on one symmetry of the index set. Transposing a Young
diagram, $(i,j) \mapsto (j,i)$, sends a partition $\lambda \vdash n$ to its conjugate
$\lambda' \vdash n$, and doing it twice gives back $\lambda$, so conjugation is a
bijection of the partitions of $n$ onto themselves. Two quantities behave simply under it.

*The content changes sign.* A cell $(i,j)$ of $\lambda$ contributes $j-i$; the same cell
seen in $\lambda'$ is $(j,i)$ and contributes $i-j$. Summing over the cells,
$\mathrm{content}(\lambda') = -\mathrm{content}(\lambda)$.

*The number of standard tableaux does not change.* A standard tableau of shape $\lambda$
is a bijective filling of the cells by $1,\dots,n$ that increases whenever one moves to a
cell that is weakly right and weakly below (equivalently, along each row and down each
column). Reflecting the filling in the diagonal gives a filling of $\lambda'$, and the
condition "weakly right and weakly below" is symmetric in the two coordinates, so the
reflected filling is again standard. Reflection is its own inverse, so it is a bijection
$\mathrm{SYT}(\lambda) \to \mathrm{SYT}(\lambda')$ and $f^{\lambda'} = f^\lambda$.

**Palindromy.** Re-index the sum defining $C_n(q^{-1})$ by conjugation. Because
conjugation is a bijection, the sum over $\lambda$ equals the sum over $\lambda'$:

$$
C_n(q^{-1}) = \sum_{\lambda} f^{\lambda}\, q^{-\mathrm{content}(\lambda)}
= \sum_{\lambda} f^{\lambda'}\, q^{-\mathrm{content}(\lambda')}
= \sum_{\lambda} f^{\lambda}\, q^{\,\mathrm{content}(\lambda)} = C_n(q),
$$

the third equality being the two facts above. Only the invertibility of $q$ is used, so the
identity holds with $q$ any unit of any commutative ring, in particular in
$\mathbb{Z}[q,q^{-1}]$.

**First moment.** The same re-indexing applied to $M = \sum_\lambda f^\lambda\,\mathrm{content}(\lambda)$
gives $M = \sum_\lambda f^{\lambda'}\,\mathrm{content}(\lambda') = -M$, so $2M = 0$ in
$\mathbb{Z}$ and $M = 0$. This is the derivative of $C_n$ at $q = 1$.

**Bar-even second order.** For a single exponent $e \in \mathbb{Z}$ the polynomial
$q^e - 1 - e(q-1)$ is the remainder of $q^e$ after its value and slope at $q=1$, and it is
divisible by $(q-1)^2$. For $e = m \geq 0$ this follows by induction from
$X_{m+1} = q\,X_m + m(q-1)^2$, where $X_m = q^m - 1 - m(q-1)$. For $e = -m$, multiplying by
the unit $q^m$ gives $q^m\big(q^{-m} - 1 + m(q-1)\big) = -X_m + m(q-1)(q^m - 1)$, and both
terms are divisible by $(q-1)^2$ since $q - 1 \mid q^m - 1$. Now write

$$
C_n(q) - C_n(1) = \sum_\lambda f^\lambda\Big(q^{\mathrm{content}(\lambda)} - 1
- \mathrm{content}(\lambda)(q-1)\Big) + (q-1)\,M .
$$

The last term is zero by the first-moment step and every summand is divisible by
$(q-1)^2$, so $(q-1)^2 \mid C_n(q) - C_n(1)$.

**The value at $q = 1$.** $C_n(1) = t(n) := \sum_{\lambda\vdash n} f^\lambda$ counts all
standard tableaux with $n$ cells, and $I(n)$ counts the involutions of $\{1,\dots,n\}$. Both
sequences start $1, 1$, so it suffices to show that both satisfy

$$
a(n+2) = a(n+1) + (n+1)\,a(n).
$$

*Involutions.* Sort the involutions $\sigma$ of $\{1,\dots,n+2\}$ by the image of one point
$z$. If $\sigma(z) = z$, then $\sigma$ is an involution of the other $n+1$ points: $I(n+1)$
choices. If $\sigma(z) = a \neq z$, then $\sigma(a) = z$, and $\sigma$ commutes with the
transposition $(z\,a)$ because it maps the pair $\{z, a\}$ to itself; so $(z\,a)\sigma$ is an
involution fixing $z$ and $a$, that is, an involution of the remaining $n$ points, and
$\sigma \mapsto (z\,a)\sigma$ is a bijection (it is its own inverse). There are $n+1$
choices of $a$, which gives $I(n+2) = I(n+1) + (n+1)I(n)$.

*Tableaux.* Write $\mu \lessdot \rho$ when the diagram $\rho$ is $\mu$ with one cell added.
Three facts about this covering relation give the recurrence.

1. *Branching.* In a standard tableau of shape $\rho \vdash n+1$ the largest entry $n+1$ sits
   in a cell with nothing to its right or below it, a corner, since any such cell would need a
   larger entry. Deleting it leaves a standard tableau of shape $\rho$ minus that corner, and
   putting $n+1$ back reverses this. So $f^\rho = \sum_{\mu \lessdot \rho} f^\mu$.
2. *Covers versus corners.* A diagram $\mu$ can take a new cell at the end of row $0$, and at
   the end of row $k+1$ exactly when row $k+1$ is shorter than row $k$, which is exactly when
   the last cell of row $k$ is a corner. So $\mu$ has one more cover than it has lower covers.
3. *Distinct diagrams.* For $\mu \neq \nu$ of the same size $m$, a common cover must contain
   $\mu \cup \nu$, which has at least $m+1$ cells, so there is one common cover if
   $|\mu \cup \nu| = m+1$ and none otherwise; likewise there is one common lower cover if
   $|\mu \cap \nu| = m-1$ and none otherwise. As
   $|\mu \cup \nu| + |\mu \cap \nu| = 2m$, the two counts are equal.

Facts 2 and 3 say that for $\mu, \nu$ of the same size the number of common covers equals
the number of common lower covers plus $1$ if $\mu = \nu$. From this, by induction on
$|\kappa|$,

$$
\sum_{\rho \gtrdot \kappa} f^\rho = (|\kappa|+1)\, f^\kappa :
$$

expand each $f^\rho$ by branching, so that the left side becomes $\sum_\mu f^\mu$ times the
number of common covers of $\kappa$ and $\mu$; replace that number by $[\mu = \kappa]$ plus
the number of common lower covers $\nu$; the first part gives $f^\kappa$, and the second
regroups as $\sum_{\nu \lessdot \kappa} \sum_{\mu \gtrdot \nu} f^\mu
= \sum_{\nu \lessdot \kappa} |\kappa|\, f^\nu = |\kappa|\, f^\kappa$, by induction and then
branching for $\kappa$. Finally, by branching and fact 2,

$$
t(n+2) = \sum_{\mu \vdash n+1} f^\mu\,\#\{\rho \gtrdot \mu\}
= \sum_{\mu \vdash n+1} f^\mu \big(\#\{\kappa \lessdot \mu\} + 1\big)
= \sum_{\kappa \vdash n} \sum_{\mu \gtrdot \kappa} f^\mu + t(n+1)
= (n+1)\,t(n) + t(n+1).
$$

The two sequences therefore agree, and $C_n(1) = I(n)$. $\blacksquare$

### Remarks (not part of the proof)

The two structural steps, re-indexing by a weight-preserving, exponent-negating
involution for palindromy and the vanishing first moment for bar-evenness, hold for any
finite index set carrying such an involution; partition conjugation is the instance used
here. For $n=4$ the five partitions carry $(f^\lambda, \mathrm{content}(\lambda))$ equal to
$(1,6), (3,2), (2,0), (3,-2), (1,-6)$, so $C_4(q) = q^6 + 3q^2 + 2 + 3q^{-2} + q^{-6}$
and $C_4(1) = 10 = I(4)$.

The identity $\sum_{\lambda\vdash n} f^\lambda = I(n)$ is classically read off the
Robinson–Schensted correspondence, which sends a permutation $w$ to a pair $(P,Q)$ of
standard tableaux of the same shape and $w^{-1}$ to $(Q,P)$, so that the involutions are
the pairs with $P = Q$ (Stanley's Corollary 7.13.9 \cite{stanley1999}). The recurrence
argument above uses only the covering relation of Young's lattice; the relation
"common covers equal common lower covers plus $[\mu = \nu]$" is the identity $DU - UD = I$
for the up and down operators on Young's lattice.
