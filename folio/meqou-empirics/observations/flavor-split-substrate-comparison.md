This remark relates the identity of [Aether-pure derivation of the $u$--$d$ flavor split](#meqou-standard-model:prop:flavor-split-aether) to the nucleon mass splitting $(m_n - m_p)/M_N$ under the pair-Skein formula and an aether ansatz for the per-quark split. The ansatz is fitted to measurement, so nothing here is part of the proof of the identity.

*Step 1 (Pair-Skein difference, exact).*

Apply [Pair Skein mass and crossing-by-crossing recursion](../../meqou-standard-model/mass-theory/pair-skein-mass-formula.md) to the :refterm[Borromean baryon]{#meqou-standard-model:borromean-baryon} braids of the :refterm[proton]{#meqou-standard-model:categorical-proton} ($\mathfrak{u}\mathfrak{u}\mathfrak{d}$) and :refterm[neutron]{#meqou-standard-model:categorical-neutron} ($\mathfrak{u}\mathfrak{d}\mathfrak{d}$). This gives the exact relation:

$$
  m_n - m_p
  \;=\;
  \kappa \cdot (\mu_{\mathfrak{d}} - \mu_{\mathfrak{u}}),
  \qquad
  \kappa = \mathrm{tr}_M(\sigma + \sigma^{-1}) = \frac{q^4 + 1}{q\,(q^2 + 1)},
$$

with the Markov trace at the canonical parameter $z = q^3/(q^2+1)$. Dividing by $\mu_{\text{avg}} = (\mu_{\mathfrak{u}} + \mu_{\mathfrak{d}})/2$:

$$
  \frac{m_n - m_p}{\mu_{\text{avg}}}
  \;=\;
  \kappa \cdot
  \frac{\mu_{\mathfrak{d}} - \mu_{\mathfrak{u}}}{\mu_{\text{avg}}}. \tag{1}
$$

*Step 2 (:refterm[Aether]{#meqou-annexes:aether} ansatz for the per-quark split).*

The aether prescription for $(\mu_{\mathfrak{d}} - \mu_{\mathfrak{u}})/\mu_{\text{avg}}$ is:

$$
  \frac{\mu_{\mathfrak{d}} - \mu_{\mathfrak{u}}}{\mu_{\text{avg}}}
  \;\approx\;
  h_q^2 \cdot \frac{\hbar_q}{s},
  \qquad
  h_q = q - q^{-1},
  \quad
  \hbar_q = \frac{q - 1}{q},
  \quad
  s^2 = q. \tag{2}
$$

Here $s$ is the positive square root of $q$, so (2) is an element of $\mathbb{Z}[s^{\pm 1}]$ with $q = s^2$.

This is the minimal aether-atom combination satisfying three conditions:
(a) :refterm[Bar-involution]{#meqou-foundations:bar-involution} antisymmetry under $q \mapsto q^{-1}$ (consistent with the antisymmetry of the splitting under flavor exchange $\mathfrak{u} \leftrightarrow \mathfrak{d}$).
(b) Leading order $(q-1)^3$ at the :refterm[classical limit]{#meqou-foundations:classical-limit-functor}.
(c) Numerical agreement to $-0.13\%$ at the proton-anchored $q = q_0$.

**Scope of Step 2.** Equation (2) is a phenomenological ansatz rather than a derived identity: Condition (c) chooses the form because it agrees with experiment, which is selection against the target. Conditions (a) and (b) do not single it out:

- (b) holds: the right-hand side is exactly $(s^2-1)^3(s^2+1)^2/s^7$, with leading coefficient $4$ at $q = 1$.
- (a) does not hold as stated. Writing $f(s) = h_q^2\,\hbar_q/s$, one finds $f(s^{-1}) = -s^4 f(s)$, so $f$ is antisymmetric under $q \mapsto q^{-1}$ only up to the factor $s^4 = q^2$.

Everything downstream of (2) therefore inherits a fitted input, and no derivation of (2) is known. One class of derived objects is excluded. Suppose the nucleon masses are additive over strands, $m_{\mathfrak{p}} = 2\mu_{\mathfrak{u}} + \mu_{\mathfrak{d}}$ and $m_{\mathfrak{n}} = \mu_{\mathfrak{u}} + 2\mu_{\mathfrak{d}}$, and that $m_{\mathfrak{p}}/m_{\mathfrak{n}}$ is a nonzero integer power of $q$, as for the pivot ratio $q^{\pm 2}$ that the restricted quantum trace gives on the $U_q(\mathfrak{sl}_2)$ commutant. Then, with $s$ as in (2), the per-quark split is $c\,(s^m - 1)/(s^m + 1)$ for a nonzero rational $c$ and an integer $m \ge 1$. This vanishes to first order at $q = 1$, while the right-hand side of (2) vanishes to third order, so the two never agree, and the ansatz also fails bar-parity symmetry. The exclusion says nothing about non-additive strand rules or about objects that break $U_q(\mathfrak{sl}_2)$ symmetry.

*Step 3 (The ansatz does not reach the closed form).*

Substituting (2) into (1) gives

$$
  \frac{m_n - m_p}{\mu_{\text{avg}}}
  \;=\;
  \kappa \cdot h_q^2 \cdot \frac{\hbar_q}{s} .
$$

This is not the closed form $\hbar_q^2 \cdot h_q \cdot [2]_q$ of (3) below. At $q_0$ the ratio of the two is $1.0122$. With the pair-Skein denominator $q^{1/2} + q^{-1/2}$ in place of $\kappa$, one has $h_q/(q^{1/2} + q^{-1/2}) = \hbar_q\sqrt{q}$ and the product collapses to (3). With the derived pair-Skein formula that collapse does not happen, so this computation does not support the conjecture. The conjecture rests on the identity of Step 5 and on [the CODATA comparison](#rem:flavor-split-aether-codata-comparison).

*Step 4 (The closed form, as conjectured).*

The conjectured per-quark form of the nucleon split is

$$
  \frac{m_n - m_p}{\mu_{\text{avg}}}
  \;=\;
  \hbar_q^2 \cdot h_q \cdot [2]_q. \tag{3}
$$

*Step 5.* By the identity of the proposition, multiplied by $3$, the right-hand side of (3) equals $(q-1)^2(1-q^{-4})$.

*Step 6 (Conversion to per-nucleon form).*

The per-quark mass averages to the per-nucleon mass via $M_N = 3 \mu_{\text{avg}}$ (one quark mass per strand of the baryon braid, summed over three strands). Therefore:

$$
  \frac{m_n - m_p}{M_N}
  \;=\;
  \frac{m_n - m_p}{3 \mu_{\text{avg}}}
  \;=\;
  \frac{\hbar_q^2 \cdot h_q \cdot [2]_q}{3}
  \;=\;
  \frac{(q-1)^2 \, (1 - q^{-4})}{3}. \tag{5}
$$
