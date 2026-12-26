The idea is that the aether supplies one trace on every
$H_n(R, q)$, the categorical trace of $\mathbf{C}$ read through $\tau$,
and that a Markov trace with a given parameter is unique. So the Markov
trace is this categorical trace, and its weights can be read off from
Wenzl's formula. Steps 1 and 2 build the trace and compute its parameter,
Step 3 gives uniqueness, Step 4 the closed form.

The general part of Steps 1–3 is proved in [the ribbon-trace proposition](#prop:wenzl-bridge-ribbon-trace): in any linear ribbon category, a self-braiding with the Hecke relation gives a Hecke action, and the normalised ribbon trace is the unique Markov trace with parameter equal to twist over dimension. What the sketch does not prove is that the aether supplies these hypotheses, in particular that its twist over dimension is $q^3/(q^2+1)$; Step 2 below gives the heuristic computation of that ratio.

*Step 1 (Schur--Weyl setup).* Self-duality of $A$ and rigidity of
$\mathbf{C}$ give a braided monoidal action of the
:refterm[braid group]{#braid-group} $B_n$ on $V^{\otimes n}$,
$V = \tau(A)$. Tannaka--Krein reconstruction realises
$\mathbf{C} \simeq \mathrm{Rep}(H)$, and the braiding commutes with the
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

*Step 2 (fibre-functor trace = Markov trace).* Let $\mathrm{tr}$ be the
normalised categorical trace of $\mathbf{C}$ on
$\mathrm{End}_R(V^{\otimes (n+1)})$, read through $\tau$ and pulled back to
$H_{n+1}(R, q)$ through the surjection of Step 1. It is a trace because the
categorical trace is cyclic. It has the Markov property
$\mathrm{tr}(x \cdot \sigma_n) = z \cdot \mathrm{tr}(x)$ for $x \in H_n$:
since $x$ does not touch the last strand, the trace may first be taken over
that strand alone, and the partial trace of the single crossing $\sigma_n$
over it is a scalar multiple $z$ of the identity on the remaining strand.
With the Hecke presentation $(\sigma_i - q)(\sigma_i + q^{-1}) = 0$ on the
rank-$2$ fundamental $V$ of quantum dimension $[2]_q = q + q^{-1}$
($r = 2$, $Q = q^2$), this scalar is
$z = q^3/(q^2 + 1) = q^2/[2]_q$, which matches
$z_{\mathrm{GL}} = q\,z = Q^2(1 - Q)/(1 - Q^2)$ in Step 4 below.

*Step 3 (uniqueness of the trace).* By Chlouveraki HDR Theorem 6.20
(equivalently Juyumaya's Theorem 12 at $d = 1$), for each value of $z$
there is exactly one family of linear functionals on the tower
$\{H_n(R, q)\}_{n \ge 1}$ that is (a) a trace on each $H_n$, (b) Markov
with parameter $z$, (c) compatible with the inclusions
$H_n \hookrightarrow H_{n+1}$, and normalised by $\mathrm{tr}(1) = 1$
([Jones–Markov trace](#thm:jones-markov-trace)). The categorical trace of
Step 2 has all four properties at $z = q^2/[2]_q$, so it is the Markov
trace $\mathrm{tr}_M$ at that parameter. In particular $\mathrm{tr}_M$ is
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

**Satisfaction of the hypotheses by the QOU aether**

| Hypothesis                                                            | QOU realisation                                                                                                                   |
| --------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------- |
| Rigid :refterm[braided monoidal category]{#braided-monoidal-category} | $\mathbf{C}$ as the [rigid :refterm[braided monoidal category]{#braided-monoidal-category}](#def:rigid-monoidal-category) of QOU |
| Self-dual fundamental object                                          | $A$ as the [fundamental confined particle](#def:confined-particle), self-dual via $A^* \cong A$ from the antipode                |
| Fibre functor                                                         | [$\tau \colon \mathbf{C} \to R\text{-mod}$](#prop:fibre-functor-atlas) realising the state bundle                                |
| Tannaka--Krein Hopf algebra                                           | $H = U_q(\mathfrak{sl}_2)$ in the running QOU example                                                                             |
| $V = \tau(A)$ has $q$-dimension $[2]_q = q + q^{-1}$ ($r = 2$)        | direct from $A$ being the spin-$\tfrac{1}{2}$ representation, fixing $z = q^2/[2]_q = q^3/(q^2 + 1)$                            |
