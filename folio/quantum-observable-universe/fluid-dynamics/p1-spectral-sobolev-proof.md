**Proof sketch.** Parts (a) and the exact eigenvalues in (b) are proved below; the displayed lower bound in (b) and the constant $C_q$ in (c) do not hold as stated, since $\mu_k^{(q)}(q-q^{-1})^2 = q^{2k} - 2 + q^{-2k} < q^{2k}$ for $k \geq 1$, and the Cauchy--Schwarz constant obtained in (c) is $\bigl(\sum_{k \in \mathbb{Z}} (1+[k]_q^2)^{-1}\bigr)^{1/2}$, which exceeds $C_q$.

**Part (a).**

The argument adapts the classical Rellich--Kondrachov
compactness theorem to the $q$-deformed setting.

*Step 1: Self-adjointness.*
$\Delta_q$ is formally self-adjoint with respect to
$\langle\cdot,\cdot\rangle_\varTheta$ by the
[Hodge--Laplacian relation](#rem:hodge-laplacian-relation):
$\langle \Delta_q\alpha, \beta\rangle_\varTheta
= \langle d_q\alpha, d_q\beta\rangle_\varTheta +
\langle \delta_q\alpha, \delta_q\beta\rangle_\varTheta
= \langle \alpha, \Delta_q\beta\rangle_\varTheta$.
This follows from the [Hodge--Laplacian relation](#rem:hodge-laplacian-relation).

*Step 2: Non-negativity.*
$\langle \Delta_q\alpha, \alpha\rangle_\varTheta
= \lVert d_q\alpha\rVert^2 + \lVert\delta_q\alpha\rVert^2
\geq 0$.
This is immediate from Step 1.

*Step 3: Eigenvalue computation.*
The [Kelvin dispersion derivation](#prop:kelvin-dispersion-derivation)
computes, from the $q$-derivative $D_q(z^k) = [k]_qz^{k-1}$, the relation
$\Delta_q(z^k) = -[k]_q^2z^k$ in the analyst's sign convention; for the
non-negative operator of Step 2 this reads $\mu_k^{(q)} = [k]_q^2$ on $z^k$.

*Step 4: Completeness of eigenbasis.*
The eigenfunctions $\{z^k\}_{k \in \mathbb{Z}}$ form a complete
orthogonal system in $\overline{\Omega^1(A)}$.

This is the [quantum Peter--Weyl
theorem](#thm:quantum-peter-weyl), using
Tannaka--Krein reconstruction (the fibre functor $\tau$ gives
$A \cong \bigoplus_j \mathrm{End}(\tau(V_j))$, spanned by
matrix coefficients) and Schur's lemma.

*Step 5: Compact resolvent.*
Given completeness, the resolvent acts on the eigenbasis as
$(\lambda - \Delta_q)^{-1}(z^k) = (\lambda - [k]_q^2)^{-1}z^k$.
Since $[k]_q = q^{k-1} + q^{k-3} + \cdots + q^{-(k-1)} \geq q^{k-1}$ for
$k \geq 1$, the eigenvalues $[k]_q^2$ grow exponentially, so
$|\lambda - [k]_q^2| \geq \tfrac12 [k]_q^2$ for all but finitely many $k$ and
$(\lambda - [k]_q^2)^{-1} \to 0$.  The resolvent is therefore compact and
**trace-class**, since

$$
  \sum_{k=1}^\infty \frac{1}{[k]_q^2}
   \leq 
  \sum_{k=1}^\infty q^{-2(k-1)}
   = 
  \frac{q^2}{q^2 - 1}
   <  \infty .
$$

**Part (b).**
By Step 3, $\mu_k^{(q)} = [k]_q^2$ with
$[k]_q = (q^k - q^{-k})/(q - q^{-1})$, so

$$
  \mu_k^{(q)}
  = \frac{q^{2k} - 2 + q^{-2k}}{(q - q^{-1})^2}
  \;\leq\;
  \frac{q^{2k}}{(q - q^{-1})^2}\left(1 + q^{-4k}\right),
$$

and, from $[k]_q \geq q^{k-1}$, $\mu_k^{(q)} \geq q^{2k-2}$ for $k \geq 1$.
Hence $\mu_k^{(q)} = \Theta(q^{2k})$.

**Proof of (c): Sobolev embedding.**

For $v = \sum_k \hat{v}_kz^k$ with
$\lVert v \rVert_{H^1_q}^2
= \sum_k (1 + [k]_q^2)|\hat{v}_k|^2 < \infty$:

$$
  |v(s)|
   \leq 
  \sum_k |\hat{v}_k|
   \leq 
  \left(\sum_k \frac{1}{1+[k]_q^2}\right)^{1/2}
  \!\cdot\!
  \left(\sum_k (1+[k]_q^2)|\hat{v}_k|^2\right)^{1/2}
$$

by Cauchy--Schwarz, using $|z^k(s)| = 1$. The second factor is
$\lVert v \rVert_{H^1_q}$. The first factor is

$$
  \Bigl(1 + 2\sum_{k=1}^\infty \frac{1}{1+[k]_q^2}\Bigr)^{1/2}
  \;\leq\;
  \bigl(1 + 2C_q^2\bigr)^{1/2},
$$

using $[-k]_q = -[k]_q$; it is finite for $q > 1$ since
$[k]_q^{-2} = O(q^{-2k})$, and it is attained by
$\hat{v}_k = (1+[k]_q^2)^{-1}$, so no smaller constant serves.
