The octet is the mixed block of $V^{\otimes 3}$. Its weights are
fixed by subtraction: whatever weight occurs in $V^{\otimes 3}$ and is not
accounted for by the decuplet and the singlet must lie in the two copies of the
octet. That subtraction leaves the content $uds$ twice in each octet, at the
same weight, and this collision is the whole point of the proposition: a weight
cannot tell the two $uds$ states apart, so anything computed from the weight
cannot either. The braid side can. Inside the two-dimensional Hecke module, the
first crossing $\sigma_1$ has two different eigenvalues, one for each $uds$
state, and the projectors onto its eigenlines separate them. The decomposition
is conditional on $\dim V = 3$. The proof covers
the mathematical content of the proposition: the decomposition, the weight
table, the non-injectivity of the weight map, and the diquark projectors. The
comparison with measured hyperon masses is not part of the proof.

*Decomposition.* By [the Schur--Weyl proposition](#meqou-foundations:prop:three-fold-quantum-schur-weyl-channels)
at $N = 3$, $V^{\otimes 3} \cong V_{(3)} \otimes S^{(3)} \oplus V_{(2,1)} \otimes
S^{(2,1)} \oplus V_{(1^3)} \otimes S^{(1^3)}$ with flavour dimensions
$10, 8, 1$ and multiplicities $1, 2, 1$. As a flavour representation this is
$\mathbf{10} \oplus \mathbf{8} \oplus \mathbf{8} \oplus \mathbf{1}$, the two
octets being the two copies indexed by a basis of $S^{(2,1)}$.

*Weights.* The weights of $V_{(2,1)}$ are those of $V^{\otimes 3}$ minus those
of $V_{(3)}$ and $V_{(1^3)}$. In $(2I_3, Y_s)$ coordinates, with $u, d, s$ of
weights $(1, \tfrac13), (-1, \tfrac13), (0, -\tfrac23)$, a monomial of content
$(a,b,c)$ has weight $(a - b,\ (a + b - 2c)/3)$. The weight $(0,0)$ has content
$uds$ only; its multiplicity in $V^{\otimes 3}$ is $3! = 6$, in
$V_{(3)}$ it is $1$, in $V_{(1^3)}$ it is $1$, so $6 = 1 + 2m + 1$ gives
multiplicity $m = 2$ in $V_{(2,1)}$. A content with exactly one repeated
letter, such as $uud$, occurs $3$ times in $V^{\otimes 3}$, once in $V_{(3)}$
and not in $V_{(1^3)}$, so $3 = 1 + 2m$ gives $m = 1$; a content $xxx$ occurs
once in $V^{\otimes 3}$ and once in $V_{(3)}$, so $m = 0$. The resulting eight weights are the table
rows, and the list $(2I_3, Y_s)$ has exactly one repeated entry, $(0,0)$.

*Non-injectivity.* Since $\Lambda$ and $\Sigma^0$ have the same weight, any map
$f$ defined on weights, with values in any set, satisfies
$f(w_\Lambda) = f(w_{\Sigma^0})$. The ten decuplet weights are pairwise
distinct, so on the decuplet some function of the weight (the weight itself)
separates all states. Isospin is not a function of the weight on the octet,
because $\Lambda$ and $\Sigma^0$ share a weight and have $I = 0$ and $I = 1$.

*Diquark projectors.* On $S^{(2,1)}$, $\sigma_1$ satisfies
$(\sigma_1 - q)(\sigma_1 + q^{-1}) = 0$ and is not scalar, so both eigenvalues
occur, each once. Then $P_\Lambda = [2]_q^{-1}(q - \sigma_1)$ and
$P_{\Sigma^0} = [2]_q^{-1}(\sigma_1 + q^{-1})$ satisfy
$P_\Lambda + P_{\Sigma^0} = 1$ and
$P_\Lambda P_{\Sigma^0} = -[2]_q^{-2}(\sigma_1 - q)(\sigma_1 + q^{-1}) = 0$, so
they are complementary rank-one idempotents projecting onto the
$-q^{-1}$- and $q$-eigenlines of $\sigma_1$. Fix a basis in which
$\sigma_1 = \operatorname{diag}(-q^{-1}, q)$; the braid relation and the
quadratic relation then force
$$
  \sigma_2 = \begin{pmatrix} q^3/(q^2+1) & 1 \\[2pt]
  (q^4 + q^2 + 1)/(q^2 + 1)^2 & -1/(q(q^2+1)) \end{pmatrix}
$$
up to rescaling the off-diagonal entries by $t$ and $t^{-1}$, which leaves every
trace below unchanged. Its trace is $q - q^{-1}$ and its determinant $-1$, as the
quadratic relation requires of a non-scalar $\sigma_2$, and the off-diagonal product
$(q^4 + q^2 + 1)/(q^2 + 1)^2 = [3]_q/[2]_q^2$ is what the braid relation fixes. A direct computation in this basis gives
$\operatorname{tr}(P_{\Sigma^0}J_2) = q^2$ and $\operatorname{tr}(P_\Lambda J_2) = q^{-2}$
for $J_2 = \sigma_1^2$; $\operatorname{tr}(P_{\Sigma^0}V) = q^6\operatorname{tr}(P_\Lambda V)$
for $V = \sigma_1\sigma_2^{-1}$; and
$$
  \operatorname{tr}(P_\Lambda V^3) - \operatorname{tr}(P_{\Sigma^0}V^3)
  = \frac{(q - q^{-1})^3 (q^2 + q^{-2})\,[3]_q}{[2]_q} .
$$
The operators $J_2$ and $J_3$ commute because $J_2J_3$ is the full twist, which is
central, and $J_2$ is invertible.

*The words of content $uud$.* The three words $uud, udu, duu$ span an
$H_3(q)$-module isomorphic to $S^{(3)} \oplus S^{(2,1)}$, since this weight occurs
once in $V_{(3)}$, once in $V_{(2,1)}$ and not in $V_{(1^3)}$. On $S^{(3)}$ every
$\sigma_i$ is $q$, so $P_\Lambda$ vanishes there; cutting $P_{\Sigma^0}$ down to
the other summand leaves the two projectors on $S^{(2,1)}$. So the traces are the
same in both pictures:
$\operatorname{tr}(P_\Lambda\sigma_1) = -q^{-1}$,
$\operatorname{tr}(P_{\Sigma^0}\sigma_1) = q$,
$\operatorname{tr}(P_\Lambda\sigma_2) = q^3/(q^2+1)$ and
$\operatorname{tr}(P_{\Sigma^0}\sigma_2) = -1/(q(q^2+1))$.

Because $S^{(2,1)}$ is the unique two-dimensional irreducible module of
$H_3(q)$ at generic $q$, these traces do not depend on the basis. The
difference vanishes at $q = 1$ to third order in $q - q^{-1}$. At generic
$q \neq \pm 1$ every factor of the closed form is non-zero, so there the projectors
separate $\Lambda$ from $\Sigma^0$.

What is not proved: that $\dim V = 3$ is supplied by the framework (at
$\dim V = 2$ there is no octet, by the row cap in
[the Schur--Weyl proposition](#meqou-foundations:prop:three-fold-quantum-schur-weyl-channels)), and any
identification of the trace difference with a mass difference. $\square$
