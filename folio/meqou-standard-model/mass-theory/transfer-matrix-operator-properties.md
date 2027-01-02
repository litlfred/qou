The [transfer matrix](#def:transfer-matrix-operator)
$T_{K_1, K_2}(q)$ acts on the Gröbner--Shirshov-reduced Hecke chain,
generates a non-commutative operator algebra under composition, and
catalogues single-generator $2 \times 2$ crossing factors alongside
multi-generator left-multiplication operators.

**Action on the Gröbner--Shirshov ideal**

The transfer matrix acts on the Iwahori--Hecke algebra element
$a\sigma_i + b$ (the Gröbner--Shirshov-reduced chain at generator
$\sigma_i$) by left multiplication followed by Hecke reduction:

$$
  T_{K_1, K_2}  \cdot  (a\sigma + b)
   := 
  (c\sigma + d)(a\sigma + b)
  \stackrel{T^2 = (q-q^{-1})T + 1}{\longrightarrow}
  a'\sigma + b'
$$

where:

$$
  a' = ac(q - q^{-1}) + ad + bc,
  \qquad
  b' = ac + bd.
$$

In matrix form:

$$
  \begin{pmatrix} a' \\ b' \end{pmatrix}
  = 
  T_{K_1, K_2}(q)
   \cdot 
  \begin{pmatrix} a \\ b \end{pmatrix}
$$

The product of $k$ transfer matrices at generator $\sigma_i$
gives the full chain reduction $M_i = \prod_{j} T_j(q)$, and
the Markov-traced volume is $\hat{V}_i = z \cdot (M_i)_{21} + (M_i)_{22}$, read from the second row of $M_i$.

**The operator algebra**

Transfer matrices compose: if strands $K_1$, $K_2$, $K_3$
cross in sequence at generator $\sigma_i$, the combined
operator is:

$$
  T_{K_1 K_3} \circ T_{K_1 K_2}
  = 
  T_{K_1, K_3}(q) \cdot T_{K_1, K_2}(q)
$$

(matrix multiplication). This is **non-commutative**: the
order of crossings matters.

**Single-generator quadratic quotient:**

$$
  I_i = \bigl(\sigma_i^2 - (q - q^{-1})\sigma_i - 1\bigr) = \ker(\pi_i),
$$

where $\pi_i \colon \mathbb{Z}[q, q^{-1}][\sigma_i] \to \mathrm{span}_{\mathbb{Z}[q, q^{-1}]}\{\sigma_i, 1\}$ reduces an unreduced polynomial product $\prod_j (c_j\sigma_i + d_j)$ modulo the quadratic Hecke relation, and $M_i(q) = \prod_j T_j(q)$ computes the coordinates of that reduced coset representative in the basis $(\sigma_i, 1)$.

**Interaction catalogue**

Pairwise two-strand crossings at a single generator $\sigma_i$ are represented by $2 \times 2$ transfer matrices determined by the strand pair and crossing orientation, whereas multi-generator mediators such as the photon act by left multiplication on $H_3(q)$:

**Nuclear interactions (quark-level, Level 1)**

Each quark is an unknot strand of $\mathcal{B}_3$ ([up quark](#def:up-quark)), with flavours distinguished by crossing orientation.

| Interaction | $K_1$ | $K_2$ | $T(q)$ | Physical |
|-------------|-------|-------|--------|----------|
| $\mathfrak{u}\mathfrak{u}$ | unknot, $\sigma_i$ | unknot, $\sigma_i$ | $T_{pp}$ | proton-proton repulsion |
| $\mathfrak{d}\mathfrak{d}$ | unknot, $\sigma_i^{-1}$ | unknot, $\sigma_i^{-1}$ | $T_{nn}$ | neutron-neutron |
| $\mathfrak{u}\mathfrak{d}$ | unknot, $\sigma_i$ | unknot, $\sigma_i^{-1}$ | $T_{\mathrm{mix}}$ | proton-neutron binding |

**Electromagnetic interactions (electron-level)**

| Interaction | $K_1$ | $K_2$ | Physical |
|-------------|-------|-------|----------|
| $e$-$\mathfrak{p}$ | $\sigma_0\sigma_1\sigma_0$ (Hopf closure) | $\mathcal{B}_3$ | Electron-nucleus Coulomb |
| $e$-$e$ | $\sigma_0\sigma_1\sigma_0$ | $\sigma_0\sigma_1\sigma_0$ | Electron-electron repulsion |

The photon is not a knot, so it has no row in this table: it is an element of $H_3(q)$, treated in the next subsection.

**The photon acts by left multiplication on $H_3(q)$**

The [photon](#def:photon) is $\gamma(\varphi) = 1 + \varphi_0\sigma_0 + \varphi_1\sigma_1 + \varphi_{01}V$ with vertex $V = \sigma_0\sigma_1^{-1}$. It is a linear combination of four braid words spanning two generators rather than a single-generator two-strand crossing. The $2 \times 2$ matrices $T_{K_1, K_2}$ above act on one generator at a time, so they cannot carry the vertex $V$, which interleaves $\sigma_0$ and $\sigma_1$ ([factorization caveat](#meqou-foundations:thm:markov-trace-generator-ordered-factorisation)). The photon's transfer matrix is left multiplication $L_\gamma$ on all of $H_3(q)$. Over a field with $[2]_q[3]_q \neq 0$, $H_3(q)$ splits into the trivial block, the sign block and the two-dimensional block $V_{(2,1)}$, and $L_\gamma$ acts on them by

$$
  1 + q(\varphi_0 + \varphi_1) + \varphi_{01},
  \qquad
  1 - q^{-1}(\varphi_0 + \varphi_1) + \varphi_{01},
  \qquad
  1 + \varphi_0 S_0 + \varphi_1 S_1 + \varphi_{01}\,S_0 S_1^{-1},
$$

where $S_0, S_1$ are the images of $\sigma_0, \sigma_1$ in $V_{(2,1)}$. Both one-dimensional characters send $V$ to $1$. On $V_{(2,1)}$, $\det V = 1$ and $\operatorname{tr} V = 2 - [3]_q$ ([vertex trace](#prop:photon-vertex-sl2)).

**Powers of a single generator**

The matrix $T_{pp}$ is left multiplication by $\sigma$ on the basis $(\sigma, 1)$ of $H_2(q)$. Its eigenvalues are the two Hecke eigenvalues,

$$
  \lambda_{\pm} = \tfrac{1}{2}\bigl[(q - q^{-1}) \pm \sqrt{(q - q^{-1})^2 + 4}\,\bigr] \in \{\,q,\ -q^{-1}\,\},
$$

because $(q - q^{-1})^2 + 4 = (q + q^{-1})^2$. Its powers satisfy the second-order recurrence of the [transfer-matrix difference equation](#meqou-foundations:prop:transfer-matrix-difference-equation): $\sigma^n = a_n\sigma + a_{n-1}$ with $a_n = \bigl(q^n - (-q^{-1})^n\bigr)/(q + q^{-1})$. For $q > 1$ the dominant growth is $q^n$.

**Interaction as Δ operator**

Any interaction that changes the crossing type from
$(K_1, K_2) \to (K_1', K_2')$ is encoded by the
**interaction operator**:

$$
  \Delta_{K_1 K_2 \to K_1' K_2'}(q)
  = 
  T_{K_1', K_2'}(q) - T_{K_1, K_2}(q)
$$

This is a 2$\times$2 matrix with polynomial entries in $q$.

| Interaction | $\Delta$ operator | Physical process |
|-------------|-------------------|------------------|
| $\beta^-$ decay | $\Delta_\beta = T_{\mathrm{mix}} - T_{nn}$ | $\mathfrak{d} \to \mathfrak{u}$ crossing change |
| $\beta^+$ decay | $-\Delta_\beta = T_{\mathrm{mix}} - T_{pp}$ | $\mathfrak{u} \to \mathfrak{d}$ crossing change |
| Photon absorption | $L_\gamma$, left multiplication on $H_3(q)$ | photon word appended |
| Pair creation | $L_{\gamma(\varphi)} L_{\gamma(\psi)}$ on $H_3(q)$ | $\gamma\gamma \to e^- e^+$ (Breit--Wheeler) |

For beta decay, $\Delta_\beta$ is **universal**
([beta decay matrix](#prop:beta-decay-transfer-matrix)):
the same matrix for every nucleus.

For photon absorption, the operator acts as a multiplicative **extension** rather than a two-matrix difference: the photon $\gamma(\varphi)$ multiplies the word
on the left. It is not a single $2 \times 2$ factor, because its
vertex $V = \sigma_0\sigma_1^{-1}$ involves two generators.

**Composition rules**

**Sequential interactions** (two interactions in sequence at
the same generator):

$$
  \Delta_{\mathrm{total}} = (T_2 + \Delta_2)\,T_{\mathrm{between}}\, (T_1 + \Delta_1) - T_2\,T_{\mathrm{between}}\,T_1 = \Delta_2\,T_{\mathrm{between}}\,\Delta_1 + \Delta_2\,T_{\mathrm{between}}\,T_1 + T_2\,T_{\mathrm{between}}\,\Delta_1
$$

**Parallel interactions** (interactions at different generators):

$$
  \frac{P_{\mathrm{final}}}{P_{\mathrm{initial}}}
  = 
  \prod_{i \in \mathrm{affected}} \frac{\hat{V}_i^{\mathrm{final}}}{\hat{V}_i^{\mathrm{initial}}}
$$

The generators factorize: each affected generator contributes
independently to the Skein polynomial ratio. In the compositional network calculus of Baez and Fong \cite{baez-fong2018}, open passive linear two-ports form a dagger compact category of cospans whose black-box functor lands in Lagrangian Dirichlet--Neumann relations over a field, composing sequential stages by relational Schur elimination of internal boundary variables; here each stage acts over $\mathbb{Z}[q, q^{-1}]$ on the two-dimensional Gröbner--Shirshov normal-form module without division, preserving the noncommutative Hecke generator order across sequential compositions.
