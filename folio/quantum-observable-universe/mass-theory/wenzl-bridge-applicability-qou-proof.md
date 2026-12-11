*Proof.* The idea is that the aether supplies one trace on every
$H_n(R, q)$, the categorical trace of $\mathbf{C}$ read through $\tau$,
and that a Markov trace with a given parameter is unique. So the Markov
trace is this categorical trace, and its weights can be read off from
Wenzl's formula. Steps 1 and 2 build the trace and compute its parameter,
Step 3 gives uniqueness, Step 4 the closed form.

*Step 1 (Schur--Weyl setup).* Self-duality of $A$ and rigidity of
$\mathbf{C}$ give a braided monoidal action of the
:refterm[braid group]{#braid-group} $B_n$ on $V^{\otimes n}$,
$V = \tau(A)$. Tannaka--Krein reconstruction realises
$\mathbf{C} \simeq \mathbf{Rep}(H)$, and the braiding commutes with the
diagonal $H$-action, so the action factors through a surjection of the
Hecke algebra of type $A_{n-1}$ onto the centraliser:

$$
  H_n(R, q) \;\twoheadrightarrow\; \mathrm{End}_H(V^{\otimes n}).
$$

For $n \le 2$ this is an isomorphism; for $n \ge 3$ and $V$ of rank $2$ it
is the Temperley--Lieb quotient, whose kernel is the sum of the blocks
$\lambda$ with more than two rows. Correspondingly
$V^{\otimes n} \cong \bigoplus_{\lambda} V_\lambda^H \otimes V_\lambda^{H_n}$,
the sum running over $\lambda \vdash n$ with at most two rows, where
$\dim_R V_\lambda^{H_n} = d_\lambda$ is the Hecke irrep dimension. A trace on
$\mathrm{End}_H(V^{\otimes n})$ pulls back along the surjection to a trace on
$H_n(R, q)$ that vanishes on the remaining blocks.

*Step 2 (fibre-functor trace = Markov trace).* Take $V = \tau(A) = R^d$ with
its weight basis $v_0, \dots, v_{d-1}$, on which $K$ acts by $q^{2b}$, so
the quantum dimension is $[d] = \sum_{b<d} q^{2b}$ (for $d = 2$ this is
$1 + q^2$, which is $[2]_q = q + q^{-1}$ up to the unit $q$). Jimbo's
$R$-matrix gives the action of $\sigma_i$ on $V^{\otimes(n+1)}$, and the
quantum trace of an endomorphism $f$ is the ordinary trace of
$K^{\otimes(n+1)} f$; divided by $[d]^{\,n+1}$ it is $1$ on the identity.
It is cyclic because $K^{\otimes(n+1)}$ commutes with the image of the
Hecke algebra. It is compatible with adding a strand, because an extra
strand that carries the identity contributes the factor $[d]$, which the
normalisation removes. The Markov property is a one-strand computation:
for $x \in H_n$ the last strand is touched only by $\sigma_n$, and the
weighted partial trace of the crossing over that strand,
$\sum_{b<d} q^{2b}\,R_{ab,ab}$, equals $q^{2d-1}$ whatever the colour $a$
of the other strand is. So $\mathrm{tr}(x\,\sigma_n) = z\,\mathrm{tr}(x)$
with $z = q^{2d-1}/[d]$, which for $d = 2$ is $z = q^3/(q^2 + 1) = q^2/[2]_q$,
matching $z_{\mathrm{GL}} = q\,z = Q^2(1 - Q)/(1 - Q^2)$ in Step 4 below.

*Step 3 (uniqueness of the trace).* A family of functionals on the tower
$\{H_n(R, q)\}$ that is a trace on each $H_n$, compatible with the
inclusions $H_n \hookrightarrow H_{n+1}$, normalised by $\mathrm{tr}(1) = 1$
and Markov with parameter $z$ is determined by $z$
([Jones–Markov trace](#thm:jones-markov-trace); Chlouveraki HDR Theorem 6.20).
The reason is that $H_{n+1}$ is spanned by the elements
$\iota(w)\,r_j$ with $w \in H_n$ and $r_j = \sigma_n \sigma_{n-1} \cdots$
a descending run of length $j \le n+1$. For $j = 0$ the trace of
$\iota(w)$ is the trace of $w$ one level down. For $j \ge 1$ the run is
$\sigma_n\,\iota(t)$ for some $t \in H_n$, so cyclicity moves $\iota(t)$ to
the front and the Markov property removes $\sigma_n$:
$\mathrm{tr}(\iota(w)\,\sigma_n\,\iota(t)) = z\,\mathrm{tr}(t w)$.
By induction on $n$ every value is fixed by $z$ and $\mathrm{tr}(1) = 1$.
The trace of Step 2 has all four properties, so it is the Markov trace
$\mathrm{tr}_M$ at that parameter. In particular $\mathrm{tr}_M$ is
determined by $(\mathbf{C}, A, \tau)$, which is the first half of the
statement.

*Step 4 (Wenzl bridge supplies the closed form).*  The
$g$-convention isomorphism $g_i := q \sigma_i$ transports
$\mathrm{tr}_M$ on $\sigma$-Hecke (with the framework's $z$) to
$\mathrm{tr}_{\mathrm{GL}}$ on $g$-Hecke (with
$z_{\mathrm{GL}} = q \cdot z$).  By Wenzl 1988, the Markov trace
on $g$-Hecke at $z_{\mathrm{GL}} = Q^r(1 - Q)/(1 - Q^r)$ has
weights $\omega_\lambda(Q) = s_{\lambda, r}(Q)$ given by the
principal Schur specialisation, where $Q = q^2$. At $r = 2$ this is the
parameter found in Step 2, so Wenzl's trace is a normalised Markov trace
with the same parameter, and by Step 3 it is $\mathrm{tr}_M$. Its weights
therefore give the Wenzl-bridge closed form
([Wenzl's hook-content closed form for $y_\lambda$](#prop:y-lambda-closed-form-wenzl-bridge)):

$$
  y_\lambda \;=\;
  \frac{s_\lambda(1, Q, Q^2, \ldots, Q^{r - 1})}
       {\sum_{\mu \,\vdash\, n} d_\mu \cdot s_\mu(1, Q, Q^2, \ldots, Q^{r - 1})}.
$$

The only inputs are the structure $(\mathbf{C}, A, \tau)$ of the
:refterm[aether]{#aether} and the cited uniqueness theorem, so no
parameter is chosen. The weights $s_\lambda(1, Q)$ vanish for $\lambda$ with
more than two rows, consistent with the Temperley--Lieb quotient of Step 1.

## Satisfaction of the hypotheses by the QOU aether

| Hypothesis                                                            | QOU realisation                                                                                                                   |
| --------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------- |
| Rigid :refterm[braided monoidal category]{#braided-monoidal-category} | $\mathbf{C}$ as the [rigid :refterm[braided monoidal category]{#braided-monoidal-category}](#def:rigid-monoidal-category) of QOU |
| Self-dual fundamental object                                          | $A$ as the [fundamental confined particle](#def:confined-particle), self-dual via $A^* \cong A$ from the antipode                |
| Fibre functor                                                         | [$\tau \colon \mathbf{C} \to R\text{-mod}$](#prop:fibre-functor-atlas) realising the state bundle                                |
| Tannaka--Krein Hopf algebra                                           | $H = U_q(\mathfrak{sl}_2)$ in the running QOU example                                                                             |
| $V = \tau(A)$ has $q$-dimension $[2]_q = q + q^{-1}$ ($r = 2$)        | direct from $A$ being the spin-$\tfrac{1}{2}$ representation, fixing $z = q^2/[2]_q = q^3/(q^2 + 1)$                            |

$\square$
