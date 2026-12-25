*In $\mathrm{SU}(2)_4$ the algebra $A = L_0 \oplus L_4$ has three local modules
$\mathbb{1}, f_+, f_-$ (Kirillov--Ostrik), and the fixed point $L_2$ resolves into $f_\pm$
(Fuchs--Schellekens--Schweigert). Granting these, the resolved $S$-matrix, with entries $r$,
$r\omega$, $r\omega^2$, satisfies $S^2 = C$, $S\bar{S} = 1$ and $(ST)^3 = xS^2$, and the Verlinde
fusion is $f_+ \otimes f_+ = f_-$, $f_+ \otimes f_- = \mathbb{1}$: the modular data of
$\mathrm{SU}(3)_1$. So $f_+$ and $f_-$ are dual to each other, and neither is self-dual.*

The fixed point $L_2$ of the simple current splits into $f_\pm$. With $\omega^2 + \omega + 1 = 0$
and $3r^2 = 1$, the resolved $S$-entries $(S_{ff} \pm x)/2$, where $S_{ff} = -r$ and
$x = r(2\omega + 1)$, equal $r\omega$ and $r\omega^2$. The resulting $S$ satisfies $S^2 = C$, the
swap of $f_+$ and $f_-$; it is unitary; $(ST)^3 = x S^2$ with $T = \mathrm{diag}(1, \omega, \omega)$;
and the Verlinde fusion is $f_+ \otimes f_+ = f_-$, $f_+ \otimes f_- = \mathbb{1}$. In particular
$\mathrm{Hom}(\mathbb{1}, f_+ \otimes f_+) = 0$.

> **Scope.** The data lives at the root of unity $q = e^{i\pi/6}$, not at a real $q$. Each $f_\pm$
> has quantum dimension $1$; the $3$ is the classical dimension of its restriction to
> $\mathrm{SU}(2)$, which is $L_2 = \mathrm{Sym}^2 V$. Among the Kirillov--Ostrik algebras at the levels
> checked ($k = 4n$ with $n \le 6$, and $E_6$, $E_8$), $k = 4$ is the only one with a non-self-dual
> local pair restricting to dimension $3$. The existence of the local modules and the
> fixed-point resolution are cited \cite{kirillov-ostrik2002, fuchs-schellekens-schweigert1996};
> the Lean checks the resolved table.
