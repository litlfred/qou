Everything follows from two relations, $\omega^2 + \omega + 1 = 0$ and $3r^2 = 1$, applied to a
$3 \times 3$ table, so the proof works over any commutative ring containing such $\omega$ and $r$:
no field, no square roots, no matrices beyond the table itself.

First the split block. With $S_{ff} = -r$ and $x = r(2\omega + 1)$, the sum $-r + x = 2r\omega$
needs no relation, and $-r - x = -2r(1 + \omega) = 2r\omega^2$ uses $\omega^2 = -1 - \omega$. So
the two resolved entries are $r\omega$ and $r\omega^2$, written without division as
$2 \cdot (\text{entry}) = S_{ff} \pm x$. Squaring, $x^2 = r^2(4\omega^2 + 4\omega + 1) = -3r^2 = -1$.

Now the table has first row and column $r$ and lower block
$\begin{pmatrix} r\omega & r\omega^2 \\ r\omega^2 & r\omega \end{pmatrix}$. Each entry of $S^2$
is a sum of three products, each $r^2$ times a power of $\omega$. Whenever the three powers are
$1, \omega, \omega^2$ the sum is $r^2(1 + \omega + \omega^2) = 0$; whenever they are all $1$ it is
$3r^2 = 1$. That pattern puts $1$ at $(\mathbb{1}, \mathbb{1})$, $(f_+, f_-)$ and $(f_-, f_+)$ and
$0$ elsewhere, which is the swap $C$. The same bookkeeping with the conjugate table ($\omega$ and
$\omega^2$ exchanged) gives $S\bar S = 1$, and with $T = \mathrm{diag}(1, \omega, \omega)$ inserted it
gives $(ST)^3 = x S^2$. Since $S^2$ is the charge conjugation and it exchanges $f_+$ and $f_-$, each
is the dual of the other and neither is self-dual. These relations, with $T$ of twist
$e^{2\pi i/3}$, are the modular data of $\mathrm{SU}(3)_1$.

Finally the Verlinde formula $N_{ab}^{c} = \sum_m S_{am} S_{bm} \bar S_{cm} / S_{\mathbb{1}m}$, with
$1/S_{\mathbb{1}m} = 3r$, reduces again to sums of $1, \omega, \omega^2$: it gives
$N_{f_+ f_+}^{f_-} = 1$ and $N_{f_+ f_+}^{\mathbb{1}} = N_{f_+ f_+}^{f_+} = 0$, and
$N_{f_+ f_-}^{\mathbb{1}} = 1$ with the other two coefficients $0$. The coefficient
$N_{f_+ f_+}^{\mathbb{1}} = 0$ is $\dim \mathrm{Hom}(\mathbb{1}, f_+ \otimes f_+)$.

The input itself is cited, not proved: that $A$ has exactly these three local modules
\cite{kirillov-ostrik2002}, and that the fixed point resolves with entries $(S_{ff} \pm x)/2$
\cite{fuchs-schellekens-schweigert1996}. The Lean theorem
`FlavourLocalModuleSU3LevelOne.local_module_modular_data` checks every identity above in one
statement, each entry by a `linear_combination` of the two relations. The $E_6$, $E_8$ check in the
scope note, and the $D$-type levels $k = 4n$ with $n \le 6$ as a cross-check, is the exact probe
`computations/eightfold_way/condensed_flavour_w_local_modules_probe.py`.
