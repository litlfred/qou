The $\mathrm{Cal}_q$ carrier of record is
$m_\mu/m_e = \mathrm{Vol}(4_1)/\hbar_q^{2}$, with $\hbar_q = 1 - q^{-1}$
([calibration inputs](#rem:calibration-inputs)). This remark states how it
relates to the quantum-dilogarithm (Stokes) form
$\mathrm{Vol}(4_1)\,q/(\ln q)^{2}$, and what is still needed to derive
either one.

**Two variables for one step.** Write $t = \ln q$, so $q = e^{t}$. The
step of the $q$-difference operator $d_q$ is
$\hbar_q = 1 - e^{-t}$ ([aether deformation parameter](#meqou-foundations:def:aether-parameter)). It is
the discrete step, and $t$ is its continuum generator. The two are related
by the Todd series

$$
  \frac{1}{\hbar_q} = \frac{1}{1 - e^{-t}}
  = \frac{1}{t} + \frac{1}{2} + \frac{t}{12} + O(t^{3}),
$$

whose coefficients are Bernoulli numbers. This is the Euler–Maclaurin
correction between summing over steps and integrating.

**The two carriers.** Suppose the leading term of the figure-eight
partition function is $\log Z \approx \mathrm{Vol}(4_1)/s$ for a small
variable $s$, and define the carrier as $M = -\partial \log Z/\partial
\hbar_q$.

- With $s = \hbar_q$, the carrier is $\mathrm{Vol}(4_1)/\hbar_q^{2}$,
  exactly.
- With $s = t = \ln q$, and $dt/d\hbar_q = q$, it is
  $\mathrm{Vol}(4_1)\,F$ with $F = q/(\ln q)^{2}$.

The Todd series gives

$$
  F = \frac{1}{\hbar_q^{2}} + \frac{1}{12} + O(\hbar_q),
  \qquad
  F - \frac{1}{\hbar_q^{2}} \ge \frac{1}{12} \quad (q > 1).
$$

So the two carriers agree at leading order. They differ by
$\mathrm{Vol}(4_1)/12$ at order $\hbar_q^{0}$, which is $0.091\,\%$ of
$m_\mu/m_e$ at $q_0$.

**An exact form of the relation.** With
$\widehat{A}(x) = (x/2)/\sinh(x/2)$, the Todd function factors as
$t/(1 - e^{-t}) = e^{t/2}\,\widehat{A}(t)$. Hence, exactly,

$$
  \frac{\mathrm{Vol}(4_1)}{\hbar_q^{2}}
  = \mathrm{Vol}(4_1)\,\frac{q}{(\ln q)^{2}}\;\widehat{A}(\ln q)^{2},
  \qquad
  \widehat{A}(t)^{2} = 1 - \frac{t^{2}}{12} + \frac{t^{4}}{240} - \cdots .
$$

The carrier of record writes both the exponent and the derivative in the
step $\hbar_q$ of $d_q$ (the Jackson chart). The Stokes form writes the
exponent in $\ln q$ and the derivative in $\hbar_q$, so it mixes the two
charts; its difference from the carrier is the factor
$\widehat{A}(\ln q)^{2}$. Writing both in $\ln q$ gives
$\mathrm{Vol}(4_1)/(\ln q)^{2}$, which differs already at order
$\hbar_q^{-1}$.

**Lattice sum versus integral.** The two forms read the same data in two
ways. In $t = \ln q$, the leading exponent is a Laplace integral of the
constant density $\mathrm{Vol}(4_1)$ over $s \ge 0$; the carrier sums the
same density over the integers $s = n \ge 0$:

$$
  \frac{\mathrm{Vol}(4_1)}{\ln q} = \mathrm{Vol}(4_1)\int_0^\infty q^{-s}\,ds,
  \qquad
  \frac{\mathrm{Vol}(4_1)}{\hbar_q} = \mathrm{Vol}(4_1)\sum_{n \ge 0} q^{-n}.
$$

On the mass side the same holds one order up:
$q/(\ln q)^{2} = q\int_0^\infty s\,q^{-s}\,ds$, while
$1/\hbar_q^{2} = \sum_{n \ge 0} (n+1)\,q^{-n}$. The difference between a
sum over a unit lattice and the integral it approximates is the
Euler–Maclaurin series, whose coefficients are the Bernoulli numbers; this
is the whole content of the $\widehat{A}(\ln q)^{2}$ factor, and its first
term is the $\tfrac{1}{12} = B_2/2$. The lattice sum is the kind of sum
from which the Jackson $q$-integral of $d_q$ is built, and
$\sum_{n \ge 0} q^{-n}$ is the limit of the $q$-integers
$\sum_{n<N} q^{-n}$. So within the paper's own calculus the carrier is
the natural reading and the Stokes form is its continuum limit. This is an
argument for the chart, not a derivation of it: it does not show that the
mass reads its Borel data on the integer lattice, nor that the density is
constant.

**Destination of the difference.** Neither choice discards the
$\tfrac{1}{12}$; a change of variable only moves it. Exactly,

$$
  \frac{\mathrm{Vol}(4_1)}{\ln q}
  = \frac{\mathrm{Vol}(4_1)}{\hbar_q} - \frac{\mathrm{Vol}(4_1)}{2}
    - \frac{\mathrm{Vol}(4_1)\,\hbar_q}{12} + O(\hbar_q^{2}).
$$

The constant drops out of $M$. The last term contributes
$+\mathrm{Vol}(4_1)/12$ to $M$, at the same order as the one-loop terms
of a full asymptotic series. In the Garoufalidis–Zagier form of the
figure-eight Kashaev asymptotics,
$\widehat\Phi(h) = e^{V/h}\,\Phi(h)$ with $h = \ln q$, those terms are:

- the power prefactor, which contributes $-\tfrac{3}{2}\hbar_q^{-1}$ and a
  constant to $M$;
- the first coefficient of the series $\Phi$.

A full series gives the same $M$ in either variable. Only truncations
differ.

**Content of the carrier of record.** Keeping only
$\mathrm{Vol}(4_1)/\hbar_q^{2}$ claims that the expansion in $\hbar_q$
truncates cleanly. In other words, the order-$\hbar_q^{0}$ terms of $M$
must sum to almost zero. The comparison points constrain this claim:

- The fine-structure Form B uses no figure-eight carrier, and it fixes
  $q_0$ within about $12$ ppb of the value fixed by the proton and muon
  identities with $\mathrm{Vol}(4_1)/\hbar_q^{2}$.
- With the Stokes form, the proton and muon pins move by $43$–$50$ ppm,
  and no calibration reconciles them with the fine-structure value.

**A one-loop test.** Write
$\log Z = \mathrm{Vol}(4_1)/t - \kappa\log t + a_1 t + O(t^{2})$. Then

$$
  M = \frac{\mathrm{Vol}(4_1)}{\hbar_q^{2}} + \frac{\kappa}{\hbar_q}
    + \Bigl(\frac{\mathrm{Vol}(4_1)}{12} + \frac{\kappa}{2} - a_1\Bigr)
    + O(\hbar_q),
$$

so the carrier of record is exact through order $\hbar_q^{0}$ only if
$\kappa = 0$ and $a_1 = \mathrm{Vol}(4_1)/12 \approx 0.16916$. Neither
natural figure-eight partition function meets both conditions:

- The Kashaev invariant has $\kappa = \tfrac{3}{2}$, so it fails already at
  order $\hbar_q^{-1}$.
- The Andersen–Kashaev state integral has $\kappa = 0$. After the formal
  rotation $i\,\mathrm{Vol} \to \mathrm{Vol}$ its first coefficient is
  $a_1 = 11/(72\sqrt{3}) \approx 0.08821$, about half the required value.
  At $q_0$ it moves $M$ by $4.1\times 10^{-4}$ relative to the carrier,
  against $9.1\times 10^{-4}$ for the Stokes form.

The Bernoulli factors in the expansions of $(x;q)_\infty$ (Todd) and of
the Faddeev dilogarithm ($\widehat{A}$) act as operators on
$\mathrm{Li}_2$ and feed into $a_1$; they do not reparametrise $t$ as
$\hbar_q$. So this mass functional, with these two partition functions,
does not supply the $\widehat{A}^{2}$ dressing. Other functionals and
other choices of $Z$ are not excluded.

**Open derivations.** The relation above is mathematics. That
$\mathrm{Vol}(4_1)/\hbar_q^{2}$ is the right truncation is an open
derivation, not a fact. It needs three things.

1. **The mass functional.** A proof that $M = -\partial\log Z/\partial
   \hbar_q$, for an identified $Z$, is the mass of the categorical
   construction. Otherwise $\mathrm{Vol}(4_1)/\hbar_q^{2}$ needs its own
   derivation. Here $Z$ cannot be the mass of one fixed braid, with or
   without a power of $\hbar_q$ in front: for such a $Z$ the slope is a
   volume over $\hbar_q^{2}$ only when the volume is zero
   ([the log-mass slope](#meqou-geometry-and-mass:prop:log-mass-slope-not-volume)).
2. **The discrete action.** A proof that the categorical action, built by
   non-abelian Stokes at finite step $\hbar_q$, has leading term exactly
   $\mathrm{Vol}(4_1)/\hbar_q$, with no Todd corrections.
3. **The cancellation.** A proof that the order-$\hbar_q^{0}$ terms
   cancel, including the prefactor term. The Garoufalidis–Zagier series is
   stated at roots of unity, $h = 2\pi i/N$. Carrying it to real $q > 1$
   needs the rotation $i\,\mathrm{Vol} \to \mathrm{Vol}$, which is also
   open.
