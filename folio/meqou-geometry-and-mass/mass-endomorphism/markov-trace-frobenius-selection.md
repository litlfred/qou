*Let $R \supseteq \mathbb{Q}(q)$ with $q$ generic; write $[m]_q = (q^m - q^{-m})/(q - q^{-1})$, so that $[2]_q = q + q^{-1}$. A **Markov trace** on the tower $H_1 \subset H_2 \subset \cdots$ is a compatible family of linear functionals $\tau_n \colon H_n(R,q) \to R$ satisfying M1 ($\tau(1) = 1$), M2 (cyclicity, $\tau(xy) = \tau(yx)$) and M3 ($\tau(x \sigma_{n-1}) = z \, \tau(x)$ for $x \in H_{n-1}$), for a parameter $z \in R$.*

*Let $\tau$ be a cyclic functional on $H_3(R, q)$ satisfying M1 and M3 for an unknown parameter $z$, and write $\tau = y_{(3)}\chi_{(3)} + y_{(2,1)}\chi_{(2,1)} + y_{(1^3)}\chi_{(1^3)}$ for its expansion in the irreducible characters. Suppose $\tau$ is the categorical trace of the fibre action on $V^{\otimes 3}$, where the mass fibre $V$ is two-dimensional, the fundamental of $\mathrm{SU}_q(2)$. Then $\tau$ puts no weight on the channel $V^{\otimes 3}$ lacks and nonzero weight on the two-row channel it supplies,*

$$
  y_{(1^3)} = 0 \quad (\text{row cap}), \qquad y_{(2,1)} \neq 0 \quad (\text{faithfulness}),
$$

*and these two conditions, together with M1 and M3, determine the weights and the parameter:*

$$
  [2]_q^{2}\, y_{(2,1)} \;=\; 1,
  \qquad
  y_{(3)} \;=\; 1 - 2\,y_{(2,1)},
  \qquad
  z \, [2]_q \;=\; q^{2},
$$

*that is, $y = \bigl([4]_q/[2]_q^{3},\ 1/[2]_q^{2},\ 0\bigr)$ and $z = q^{3}/(q^{2}+1)$. Neither condition may be dropped: without the row cap $z$ is free across the Ocneanu family, and without faithfulness the trivial character $y = (1, 0, 0)$ at $z = q$ satisfies M1, M3 and the row cap alike.*

The antecedent, that the mass-channel trace is the categorical trace of the fibre action, holds once the mass channel is read on the closed-diagram layer of the canonical readout of a [quantum observable universe](#meqou-foundations:def:quantum-observable-universe); that [the closure of a braid is this quantum trace](#meqou-foundations:thm:braid-closure-quantum-trace) is proved, and that the normalised quantum trace on $V^{\otimes n}$ is the Markov trace is shown in [its own remark](#meqou-standard-model:rem:categorical-trace-is-the-markov-trace). The post-transcription module trace weights $\lambda$ by the classical $\dim V_\lambda$ and is not a Markov trace for generic $q$, so the layer is a choice.

**The general facts around the selection.** Three facts frame the proposition. They hold at every level and are proved in their own blocks. *(Uniqueness at a fixed parameter.)* For each $z$ there is exactly one Markov trace on the tower with that parameter, the Ocneanu–Jones trace $\mathrm{tr}^{z}_M$: [the Hecke functional](#prop:markov-trace-hecke-functional) constructs it, and the first step of the proof of [the weight formula](#meqou-standard-model:prop:y-lambda-closed-form-wenzl-bridge) shows that there is no other. Non-degeneracy of the induced pairing plays no role, since on split semisimple $H_n(R,q)$ every nowhere-vanishing weight vector gives a non-degenerate form. *(All levels.)* Put $Q = q^2$. At $z = q^{3}/(q^{2}+1)$, which is the case $r = 2$ there, [the weight formula](#meqou-standard-model:prop:y-lambda-closed-form-wenzl-bridge) reads $y_\lambda = s_\lambda(1, Q)/\sum_\mu d_\mu s_\mu(1, Q)$, with the Schur polynomials in two variables. These vanish for $\ell(\lambda) \geq 3$, and $s_{(n-k,k)}(1, Q) = Q^k(1 + Q + \cdots + Q^{n-2k})$. The denominator is $(1 + Q)^n$, the $n$-th power of the first power sum. So $y_{(n-k,k)} = [\,n-2k+1\,]_q/[2]_q^{\,n}$ and $y_\lambda = 0$ for $\ell(\lambda) \geq 3$, at every $n$. *(The pairing.)* The form $\langle x, y\rangle := \mathrm{tr}_M(xy)$ is then degenerate on $H_n(R,q)$ for $n \geq 3$. Let $I_n$ be the kernel of the surjection $H_n(q) \twoheadrightarrow \mathrm{TL}_n(q)$ with $\sigma_i \mapsto q - e_i$. It is not the kernel of the other usual map, $\sigma_i \mapsto e_i - q^{-1}$. When $R$ is a field, [the radical theorem](#thm:hecke-radical-is-tl-kernel), whose index $n$ counts generators and is one less than the number of strands here, says that the radical is exactly $I_n$. So the form descends to a non-degenerate symmetric Frobenius form on $\mathrm{TL}_n(q)$. These facts go back to Jones \cite{jones1987} and Wenzl \cite{wenzl1988}.

| form | $\tau(1)$ | $z = \tau(\sigma_i)$ | $y_\lambda$ | radical of $\langle \cdot, \cdot \rangle_\tau$ | non-degenerate? |
|---|---:|---:|---|---|---|
| Jones–Markov $\mathrm{tr}_M$ ($z = q^{3}/(q^{2}+1)$) | $1$ | $q^{3}/(q^{2}+1)$ | $y_{(n-k,k)} = [\,n-2k+1\,]_q / [2]_q^{\,n}$; $y_\lambda = 0$ for $\ell(\lambda) \geq 3$ | $I_n = \ker(\sigma_i \mapsto q - e_i)$ (zero for $n \leq 2$) | **no** on $H_n(q)$; **yes** on $\mathrm{TL}_n(q) = H_n(q)/I_n$ |

**Context: from the aether to the Markov trace**

The chain from the QOU aether to the Markov trace runs through four
steps:

**Step 1: Cat-action of $\mathbf{C}$ on the state bundle**

A quantum observable universe specifies a rigid monoidal category $\mathbf{C}$ with a fibre functor $\tau \colon \mathbf{C} \to \mathbf{Vect}$. The category fixes the acting Frobenius–Hopf algebra $A$. The typical case is $A = H_n(R, q)$.

**Step 2: Non-abelian Stokes at finite slice**

Yekutieli's non-abelian Stokes theorem at finite slice depth yields the multiplicative trace on the closed surface obtained by Markov closure of the braid word $T_w$:

$$
  \int_{S^1} T_w
  \;=\;
  \mathrm{tr}\bigl(\rho(\sigma_{i_1}) \cdots \rho(\sigma_{i_\ell})\bigr).
$$
This trace is the categorical trace in $\mathbf{C}$. It depends on the fibre functor $\tau$.

**Step 3: Frobenius pairing**

The categorical trace descends to an integral $\int_A \colon A \to R$, defining the symmetric associative bilinear form

$$
  \langle x, y \rangle_\tau \;:=\; \tau(xy).
$$

Under the row cap this form is **not** non-degenerate on $A = H_n(R,q)$: its radical is the ideal $I_n$ defined above, and it is the quotient $\mathrm{TL}_n(q) = A/I_n$ that is Frobenius relative to the induced integral.

The QOU mass identity uses the Frobenius co-Casimir trace identity: for a self-dual Frobenius algebra $A = H_n(R, q)$ with Markov trace $\tau$ and $\tau(p_\lambda) \neq 0$ for every central idempotent $p_\lambda$, the quantum-co-dimension element $C_{\dim_q} := \sum_{\lambda \in \widehat{A}} \frac{1}{\dim_q(\lambda) \cdot \tau(p_\lambda)} \cdot p_\lambda \in Z(A)$ satisfies

$$
  \tau(C_{\dim_q}) \;=\; \sum_\lambda \frac{1}{\dim_q(\lambda)}.
$$

> **Open.** As written, $C_{\dim_q}$ divides by $\tau(p_\lambda)$ and the sum runs over *every* Wedderburn block, so at $z = q^{3}/(q^{2}+1)$ the element is **undefined**: $\tau(p_\lambda) = 0$ for every $\lambda$ with $\ell(\lambda) \geq 3$. Two ways out, with different costs.
>
> **(a) Restrict to the radical quotient.** Read $C_{\dim_q}$ and the identity on $\mathrm{TL}_n(q) = H_n(q)/I_n$, i.e. sum only over $\ell(\lambda) \leq 2$. The identity then holds verbatim with a smaller right-hand side. **Cost:** every published value computed through the co-Casimir, in particular Term 4 of the six-term mass identity $\mathrm{tr}(G^{-1} \cdot D)$, is computed on a different index set and would change accordingly.
>
> **(b) Retire the co-Casimir route.** Drop it alongside the refuted Frobenius / co-Casimir result on the two-block atom word. **Cost:** Term 4 loses its derivation and the six-term identity is reduced to five derived terms plus a gap.
>
> Until this is decided, Term 4 cannot simultaneously retain its published value and assert that the co-Casimir identity holds on $H_n(R,q)$ at $z = q^{3}/(q^{2}+1)$.

The **Jones–Markov form** $\mathrm{tr}_M$ satisfies:
- $\mathrm{tr}_M(1) = 1$.
- $\mathrm{tr}_M(x \sigma_{n-1}) = z \cdot \mathrm{tr}_M(x)$ for $x \in H_{n-1}$, with $z = q^{3}/(q^{2}+1)$ (derived in the proposition, not stipulated).

Its block weights are $\mathrm{tr}_M(p_\lambda) = y_\lambda$, given by the Ocneanu hook–content product at framing ratio $a^2 = z / z_{-}$, where $z_{-} = z - (q - q^{-1})$. At $z = q^{3}/(q^{2}+1)$ that ratio is exactly $q^{4}$, since $z_{-} = 1/(q(q^{2}+1))$ and hence $z / z_{-} = q^{4}$ identically in $q$. The numerator factor $z \, q^{c(x)} - z_{-} \, q^{-c(x)}$ therefore vanishes precisely on cells of content $c(x) = -2$, the cells in position $(r+2, r)$, the first of which is $(3,1)$; and a Young diagram contains such a cell if and only if $\ell(\lambda) \geq 3$. Hence $y_\lambda = 0 \iff \ell(\lambda) \geq 3$: the row cap is not an extra input to the weight formula but a reading of it, and the vanishing set is *exactly* the set of blocks that make up $I_n$. The uniqueness at a fixed parameter then fixes $\mathrm{tr}_M$ among traces with this $z$; it says nothing about non-degeneracy.

**Step 4: Wedderburn + Markov-trace formula**

The trace $\mathrm{tr}_M$ admits the explicit form:

$$
  \mathrm{tr}_M(x) \;=\; \sum_\lambda y_\lambda(q) \cdot \chi_\lambda(x),
$$
where the sum runs over $\lambda \vdash n$ with $\ell(\lambda) \leq 2$, every other character being annihilated, and $y_{(n-k,k)} = [\,n-2k+1\,]_q / [2]_q^{\,n}$. Equivalently $\mathrm{tr}_M$ factors through $\mathrm{TL}_n(q)$, whose dimension is $\mathrm{Catalan}(n)$ \cite{kimlee2018}, and the surviving blocks carry $\sum d_\lambda^2 = \mathrm{Catalan}(n)$ of the $n!$ dimensions of $H_n(q)$. For a geometric construction of a two-parameter trace on the Hecke algebra whose expansion in irreducible characters is given by Lusztig's Fourier transform and mixed Poincaré polynomials of character sheaves, see \cite[§5, Prop.~8]{webster-williamson-2014-markov}.

**Discussion**

This proposition is a structural theorem about the representation theory of the Hecke algebra. No fitting or empirical input enters, and no numerical $q_0$: the selection is division-free over a generic commutative domain. What it is **conditional** on is one named categorical premise, which is open: that the mass-channel trace is the categorical trace of the fibre action on $V^{\otimes n}$. Conditional-proved is not premise-established.
