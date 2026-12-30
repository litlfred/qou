Algebraic rearrangement of the 3-term recursion
$4(n+1)\, a_{n+1} + 6n\, a_n + (2n-1)\, a_{n-1} = 0$ from
[Per-block character closed forms: extensions](../../meqou-geometry-and-mass/mass-endomorphism/qbeta-per-block-chi-closed-forms-extensions.md), Extension 5, dividing through by $4(n+1)$ (positive for $n \geq 0$).

**Structural relationship to the constant-kernel recursion**

The constant-kernel recursion defined in
[$c_k$ precision-ladder recursion induced by the fibre-level Habiro $q$-difference equation](../mass-habiro-plancherel/q-beta-c-k-recursion-from-habiro-q-difference.md)
captures the **constant-kernel** depth-$d$ linear recursion

$$
  c_{k+1} = \sum_{j=0}^{d-1} \text{kernel}(j) \cdot c_{k-j}
$$

where $(\text{kernel}(j))_{0 \le j < d}$ is a fixed coefficient vector independent
of $k$. The $z$-Taylor recursion above also has depth 2 in the sense
that each step uses two prior coefficients ($a_n$ and $a_{n-1}$),
but its kernel coefficients depend on $n$:

| Property | constant-kernel recursion | $z$-Taylor recursion |
|---|---|---|
| **Depth** | $d$ (fixed) | 2 |
| **Kernel** | a fixed vector in $R^d$ | a pair of real coefficients depending on $n$ |
| **Linearity** | linear in $c_k, \dots, c_{k-d+1}$ | linear in $a_n, a_{n-1}$, with $n$-dependent coefficients |

**Origin of the kernel difference.** The constant kernel of the ladder
recursion reflects a fibre-level Habiro element whose
$q$-difference equation $F(q \xi) = R(q, \xi) \cdot F(\xi)$ has a
Laurent polynomial $R$ of fixed degree $d$; the change-of-basis from
the Habiro $(u; u)_m$ ring to the ladder $u^k$ inherits the constant
kernel. The $z$-Taylor recursion, by contrast, is the descent of a
**second-order linear ODE with rational coefficients** for
$z(q) = \sqrt q / (1 + q)$ around $q = 1$; the ODE's
polynomial-in-$q$ coefficients become polynomial-in-$n$ recursion
coefficients under Taylor expansion.

**Bridge to closure.** A constant-kernel recursion for the $c_k$ cannot be
obtained from the $z$-Taylor recursion alone (the kernel
shapes differ). However:

1. The Q$_\beta$ ladder $c_k$ — which the constant-kernel recursion
   ultimately describes — is conjectured to be expressible in the $z$-basis via
   the open f-map. If the f-map identifies
   the Habiro element $F(q)$ whose Taylor coefficients are the $c_k$,
   and if $F(q)$'s $q$-difference equation has constant Laurent
   coefficients in $\xi$, then the resulting constant-kernel recursion
   would inherit its kernel from $F$ — **not** from the $z$-recursion.
2. The $z$-recursion's role in this picture is **auxiliary**. The
   function of this recursion satisfies $(1+q)^2\,z(q)^2 = q$. It is not
   the canonical Markov parameter $q^3/(q^2+1)$, and that parameter is the
   one that enters $\Delta\mathrm{tr}_M(q)$ through the canonical Wenzl
   weights $y_\lambda(q)$ (see
   [Per-block character closed forms: extensions](../../meqou-geometry-and-mass/mass-endomorphism/qbeta-per-block-chi-closed-forms-extensions.md),
   Extension 4). To recover the f-map one would eventually convolve the
   Taylor expansions of those weights against the per-block characters.
   The numbers $a_n$ are not the coefficients of those weights, and the
   $z$-recursion is not a substitute for the ladder $c_k$ recursion.

**Pending claims**

- **A concrete constant-kernel recursion for the $c_k$.** That would require the
  open f-map identification.
- **A formula for the $c_k$ in terms of the $a_n$.** Open, contingent
  on the f-map. $\square$
