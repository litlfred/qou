The coevaluation is a sum over the basis, so the composite can be followed
term by term: each term $b_i \otimes b_i^\vee$ is carried to the number
$b_i^\vee(\Phi b_i)$, which is the $i$-th diagonal entry of the matrix of
$\Phi$. Summing the diagonal gives the matrix trace, and the matrix trace in
any basis is the module trace. Basis independence then comes for free, since
the right-hand side never mentions the basis.

*Step 1: insert $\Phi$.* The map $\Phi \otimes \mathrm{id}_{M^\vee}$ is
$R$-linear, so it passes through the finite sum defining
$\mathrm{coev}_M(1)$:
$$
  (\Phi \otimes \mathrm{id}_{M^\vee})\Bigl(\sum_i b_i \otimes b_i^\vee\Bigr)
  = \sum_i \Phi(b_i) \otimes b_i^\vee .
$$

*Step 2: swap and evaluate.* The transposition turns each term into
$b_i^\vee \otimes \Phi(b_i)$, which is now in the source of
$\mathrm{ev}_M$; evaluation contracts it to $b_i^\vee(\Phi(b_i)) \in R$. So
$$
  \mathfrak{S}_\Phi = \sum_{i \in I} b_i^\vee\bigl(\Phi(b_i)\bigr).
$$

*Step 3: read off the diagonal.* The $(i,j)$ entry of the matrix
$[\Phi]_b$ of $\Phi$ in the basis $b$ is the $i$-th coordinate of
$\Phi(b_j)$, namely $b_i^\vee(\Phi(b_j))$. The sum in Step 2 is therefore
the sum of the diagonal entries, the matrix trace
$\mathrm{tr}\,[\Phi]_b$.

*Step 4: matrix trace is module trace.* For a free module of finite rank the
module trace of an endomorphism equals the trace of its matrix in any basis
(the basis-invariance of the trace). Hence
$\mathfrak{S}_\Phi = \mathrm{tr}\,[\Phi]_b = \mathrm{tr}_R(\Phi)$, and since
$\mathrm{tr}_R(\Phi)$ is defined without reference to $b$, so is
$\mathfrak{S}_\Phi$. $\square$

The argument is the basis form of the rigid-category picture: in a rigid
braided category the same composite is taken as the definition of the
categorical trace, and on a finite-rank free fibre that categorical trace is
the familiar sum of diagonal entries.
