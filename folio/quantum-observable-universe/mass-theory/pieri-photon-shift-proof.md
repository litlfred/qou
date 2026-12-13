Let $\gamma = \gamma(\varphi)$ be a [photon](#def:photon). Its
degree-one specialisation $\varphi_{01} = 0$ is the element of the
[degree-one volume lemma](#lem:degree-one-braid-trivial-volume).
Let $\beta_m$ be supported purely on the $\lambda$-block. Here
the *support* $\mathrm{supp}(x)$ of an element is the set of labels
in the Young lattice indexing the isotypic components on which $x$
has a non-zero component, read through Schur–Weyl duality: at
generic $q$, the Hecke algebra $H_n(q)$ and $\mathrm{SU}_q(2)$
generate each other's commutant on $V_{1/2}^{\otimes n}$, where
$V_{1/2}$ is the two-dimensional fundamental representation, and
the simple module $V_\lambda$ is matched with the
$\lambda$-isotypic component of the $\mathrm{SU}_q(2)$ action
\cite{kassel1995}. The hypothesis on $\beta_m$ says its image lies
in the $V_\lambda$-isotypic component.

**Step 1: reduction by linearity.**
Write $\gamma\beta_m = \beta_m + \varphi_0\,\sigma_a\beta_m + \varphi_1\,\sigma_b\beta_m + \varphi_{01}\,\sigma_a\sigma_b^{-1}\beta_m$. Since $\mathrm{supp}(x + y) \subseteq \mathrm{supp}(x) \cup \mathrm{supp}(y)$, it suffices to bound the support of each summand.

**Case $b \leq n - 1$.** Every term lies in $H_n(q)$; the vertex term does too, because $\sigma_b^{-1} = \sigma_b - h$ with $h = q - q^{-1}$. The central idempotent $e_\lambda$ of $H_n(q)$ commutes with every element, and $\beta_m = e_\lambda \beta_m$, so $\gamma\beta_m = \gamma e_\lambda \beta_m = e_\lambda\gamma\beta_m$. Hence $\mathrm{supp}(\gamma\beta_m) \subseteq \{\lambda\}$.

**Case $b = n$.** All four terms lie in $H_{n+1}(q) \supset H_n(q)$. Let $e_\mu$, $\mu \vdash n + 1$, be the central idempotents of $H_{n+1}(q)$. By the branching rule for $H_n(q) \subset H_{n+1}(q)$ at generic $q$ (the same as for $S_n \subset S_{n+1}$) \cite{ram1997}, $e_\mu e_\lambda = 0$ unless $\mu \supset \lambda$. For any $x \in H_{n+1}(q)$,

$$
  e_\mu\, x\, \beta_m \;=\; x\, e_\mu\, e_\lambda\, \beta_m ,
$$

since $e_\mu$ is central. So $e_\mu \gamma \beta_m = 0$ unless $\mu \supset \lambda$. The partitions $\mu \vdash n + 1$ with $\mu \supset \lambda$ are $(\lambda_1 + 1, \lambda_2)$, $(\lambda_1, \lambda_2 + 1)$ when $\lambda_2 < \lambda_1$, and $(\lambda_1, \lambda_2, 1)$. By Schur–Weyl duality for $\mathrm{SU}_q(2)$ \cite{jimbo1986, kassel1995}, $H_{n+1}(q)$ acts on $V_{1/2}^{\otimes(n+1)}$ through its two-row quotient, so the three-row component acts by zero there. This gives the stated containment.

The combinatorial step reads off the rows directly. If deleting a corner of $\mu$ leaves $\lambda$ and $\lambda$ has at most two rows, the deleted box lies in row $1$, $2$ or $3$, because a box in a lower row would force row $3$ of $\lambda$ to be non-empty. So $\mu$ agrees with $\lambda$ in every row but one, where it has one more box. Among the shapes with at most two rows this leaves exactly $\lambda + \square$ and $\lambda - \square$, and the only other shape is $(\lambda_1, \lambda_2, 1)$.

**Formal counterpart.** In the Lean sibling the support of $x$ is the set of shapes $\mu$ whose seminormal representation $\rho_\mu(x)$ is non-zero; at generic $q$ this is the same set as the one cut out by the central idempotents, because $H_n(q)$ is split semisimple with the seminormal representations as its simple modules \cite{ram1997}. The photon on $\sigma_a, \sigma_{a+1}$ is `heckePhoton`. Case $b \leq n - 1$ is `photon_supportedOn_same_level`: a block is a two-sided ideal, which is the identity $\gamma e_\lambda \beta_m = e_\lambda \gamma \beta_m$ read through $\rho$. Case $b = n$ is `photon_pieri_support` (the containment $\mu \supset \lambda$), `photon_pieri_twoRow` (the two-row shapes are $\lambda \pm \square$) and `photon_pieri_threeRow` (the third shape is $(\lambda_1, \lambda_2, 1)$). The step that the three-row block acts by zero on $V_{1/2}^{\otimes(n+1)}$ is also formal: Jimbo's $\check R$-matrix action of $H_{n+1}(q)$ on $V_{1/2}^{\otimes(n+1)}$ vanishes on an element exactly when every block with at most two rows does (`JimboActionKernel.jimbo_eq_zero_iff_twoRow_blocks_vanish`, proved from $\check R$ on the generators and the positivity of the weighted trace form). Combined with the row count this is `photon_pieri_tensor`: on $V_{1/2}^{\otimes(n+1)}$ the product $\gamma\beta_m$ acts by zero if and only if its $\lambda + \square$ and $\lambda - \square$ blocks vanish. That is the displayed containment: the action of $\gamma\beta_m$ on the tensor space is determined by its $\lambda \pm \square$ blocks alone. The manifest points at `photon_pieri_tensor`; case $b \leq n - 1$ is `photon_supportedOn_same_level` in the same file.

**Scope.**
The proposition gives a *containment* of supports, not equality. The
actual coefficients are dictated by the $\phi_i$ and the Hecke-algebra
6j-symbols (matrix elements of the basis change between the
seminormal basis and the inclusion basis); they are not computed
here. For the purposes of the QOU mass-formula pipeline, only the
support statement is used: it bounds the spectral spread induced by a
single photon coupling to one box.

**Relation to the volume vanishing.** The
[degree-one volume lemma](#lem:degree-one-braid-trivial-volume) says
every braid word in the support of $\gamma$ has volume $0$. The Pieri shift is the
*representation-theoretic* counterpart: it tracks how $\gamma$ moves
the Wedderburn support without itself contributing to the archimedean
volume of $\overline{\gamma}$. $\blacksquare$
