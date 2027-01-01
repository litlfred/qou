*By the [chain decomposition](#prop:canonical-closure-nucleon-chain) the closure of the
canonical word is the connected sum of the closures of its $A$ nucleon blocks, joined at the
$A-1$ interface generators. So the normalised Markov trace on $H_{3A}$ factorises over the
chain,*

$$
  \mathrm{tr}_M(W)
  \;=\;
  \prod_k \mathrm{tr}_M(\mathrm{intra}_k)\,
  \prod_i \bigl[\,w_+\,(q + d_i) + w_-\,(-q^{-1} + d_i)\,\bigr],
  \qquad
  w_+ = \frac{[3]_q}{[3]_q+1},\quad w_- = \frac{1}{[3]_q+1},
$$

*because a closed braid whose word is a product of sub-words on strand sets
overlapping in one strand is [a connected sum](#meqou-foundations:prop:closed-braid-connected-sum),
and the Markov trace -- like every multiplicative link invariant -- is
[multiplicative under connected sum](#meqou-foundations:prop:connected-sum-multiplicativity),
not only under the split union of
[the KS shortcut](#rem:ks-multiplicativity-via-markov). Each interface
generator carries the single letter $\sigma + d$, whose two-strand trace is*

$$
  w_+(q + d) + w_-(-q^{-1} + d) \;=\; z + d,
  \qquad z = \frac{q^3}{q^2+1},
$$

*so the free-minus-atom log-ratio is exactly a sum over the $A-1$ interfaces:*

$$
  L(Z,N) \;=\; \sum_{\text{interfaces}} -\log(z + d_i),
  \qquad
  L_{pp} = -\log z,\quad
  L_{nn} = -\log(z - h) = \log\bigl(q(q^2+1)\bigr),\quad
  L_{pn} = -\log(z + d_{pn}).
$$

**Measured**

At 200 bits, with $q$ from the fifty-digit aether value, the full $H_{3A}$ Markov trace
of the canonical word agrees with $\prod_k \mathrm{tr}_M(\mathrm{intra}_k)\prod_i (z + d_i)$
to $\sim 10^{-60}$ at $A = 2, 3, 4$. The three constants $-\log(z+d)$ reproduce the
binding arc's bond constants (measured there in $H_6$) to all sixty digits.

**Consequence for the binding gap**

The [linear-chain closed form](#meqou-foundations:thm:markov-trace-generator-ordered-factorisation)
$B_{\mathrm{sym}} = a\,[(Z-1)L_{pp} + L_{pn} + (N-1)L_{nn}]$, which the proof
of that result took as its *named structural input*, is a
corollary of the topology: connected sum $\Rightarrow$ multiplicative trace
$\Rightarrow$ additive $L$. The canonical closure therefore carries **no
many-body binding at all** -- not by measurement, by theorem. The many-body
cumulants the binding arc found ($c_3 < 0$, $c_4 < 0$, $c_5 > 0$, the
order-six datum) belong to the *all-pairs* bond model, whose band-routed
bonds interleave generators across blocks and destroy the chain form. With
$\alpha = m_e/(q_0(q_0-1)) = 4.185981$ MeV the chain gives $^4$He
$8.6817$ MeV against $B_{\mathrm{AME}} = 28.2957$, namely $31\,\%$; the missing
$69\,\%$ is absent from the canonical closure because a connected sum has
nothing to put there. Any closure that carries genuinely many-body binding
must fail to be composite -- non-split, prime, with the kind of irreducibly
multi-component linking the Borromean rings have and this chain does not. That
is the precise form of "the missing binding is not in the bond graph", and it
says which topology the search has to move to.

The affine law also disposes of the obvious repair. Any modification acting as
an interface offset -- a convention change, a fractional twist insertion
$q^{2c(\lambda)/n}$ -- has bond constant $-\log(z+d)$ with no trace to run, so
invert it: closing $^4$He on the chain with a common offset needs
$-\log(z+d) = 2.253212$, i.e. $d = -0.507627 = -2.4281\,h$. The algebra's
letters supply $d \in \{0, -h/2, d_{pn}, -h\}$, so $d/h \in [-1, 0]$: the
required offset is $2.43\times$ more negative than the most negative letter
that exists. No interface offset can close the gap.

The quantity $L$ itself is a free-energy difference over the Markov state
sum; that it is the binding energy is a separate and open claim.

**The intra factors cancel**

$L$ does not depend on the letters inside a nucleon block. Given the connected-sum
factorisation, $\mathrm{tr}_M(W_{\text{atom}}) = F \prod_i (z + d_i)$ and
$\mathrm{tr}_M(W_{\text{free}}) = F$ with $F = \prod_k \mathrm{tr}_M(\mathrm{intra}_k)$, so
the ratio is $\prod_i (z+d_i)$ for any $F \neq 0$: the invariance is cancellation. The
difference route $B = Q_\beta\bigl(\mathrm{tr}_M(W_{\text{free}}) - \mathrm{tr}_M(W_{\text{atom}})\bigr)
= Q_\beta\, F\,(1 - P)$, $P = \prod_i (z + d_i)$, keeps the factor $F$, and so depends on the
intra block. A block is also not a braid: two of its eleven letters are averaged,
$\sigma - (h/2)\cdot 1$, outside the image of $\rho : B_n \to H_n(q)$, so it is a weighted sum
of branch closures rather than one link, and the chain decomposition holds branch by branch.

**Proved, checked and cited parts**

The factor algebra is proved: the
affine law $\mathrm{tr}_2(\sigma + d) = z + d$ from the level-2 Wenzl weights;
the mirror factor $z - h = 1/(q(q^2+1))$ and
$\mathrm{tr}_2(\sigma)\,\mathrm{tr}_2(\sigma^{-1}) = 1/[2]_q^2$, hence
$L_{pp} + L_{nn} = 2\log(q + q^{-1})$; positivity of all three factors for
$q \ge 1$; and that $-\log$ of a product of positive factors is the sum of the
$-\log$s. The chain decomposition is proved for every $A$ and both branches; the
factorisation of the $H_{3A}$ trace rests on it and on the
[connected-sum multiplicativity](#meqou-foundations:prop:connected-sum-multiplicativity) of the
Markov trace, and is checked numerically at $A \le 4$. Nothing here says which prime closure would carry
many-body binding, or that one exists in the framework.
