Let $L(x)$ be the electron factor of the $\alpha(Z\alpha)^5$ self-energy term, in units $m_e = 1$, and let $g(t)$ be the jump of $x\,L(x)$ at $x = -t$ built from its real intermediate states:

- an electron and a photon on their mass shells, for every $t > 0$;
- an electron–positron pair on its mass shell, for $t > 4$.

Three diagrams enter: the self-energy on the inner electron line, the correction of one Coulomb vertex, counted twice, and the photon that spans both vertices.

**The traces.** Let $a$ be the exchanged momentum, $(l_0, \cdot, \cdot, l_3)$ the photon momentum and $P = l_1^2 + l_2^2$. The Dirac traces of the vertex correction, of the spanning photon, and of a self-energy $A\,\gamma\!\cdot\!p + B$ on the inner line are
$$
\begin{aligned}
N_v &= -4\bigl(a^2l_0 - a^2 - 2al_0l_3 + 2l_0^2 + 4l_0 + 2P + 2l_3^2 - 4\bigr),\\
N_s &= 4\bigl(-2al_0l_3 - 2al_3 + l_0^3 + 3l_0^2 + 3l_0P + 3l_0l_3^2 - 6l_0 - P - l_3^2 + 4\bigr),\\
N_\Sigma(A, B) &= -2\bigl(3a^2A + a^2B - 4A - 4B\bigr).
\end{aligned}
$$
They are evaluated exactly by computer algebra, and the theorem starts from them. On the cut, $a = iw$ with $w = \sqrt t$. Write $\langle f\rangle = \tfrac12\int_{-1}^1 f\,dc$ for the average over the cosine $c$ of the angle between the two particles and the exchanged momentum.

**Electron and photon.** Here $l_0 = \frac{t}{2(1+t)}(1 + iwc)$, $l_3 = \frac{t}{2(1+t)}(iw + c)$ and $P = \frac{t^2}{4(1+t)}(1 - c^2)$. With the two-body phase space $t/(1+t)$ in front, the vertex and spanning diagrams give
$$
g_{e\gamma} = \frac{t}{1+t}\Bigl\langle -\frac{N_v}{t\,l_0} + \frac{N_s}{4\,l_0^2}\Bigr\rangle ,
$$
and the self-energy diagram gives $g_\Sigma = \frac1{t^2}\,N_\Sigma\bigl(-\frac{t(2+t)}{4(1+t)^2},\ \frac{t}{1+t}\bigr)$.

**Electron and positron.** Give one line of the pair the squared mass $M$. The pair has momentum $r = \sqrt{k^2 - M}$ with $k = \frac{1-M-t}{2w}$, and $l_0 = 1 - irc$, $l_3 = -ik$, $P = r^2(1 - c^2)$. For $N = N_v$ or $N_s$ put
$$
A_N(M) = \frac{2r}{w}\Bigl\langle \frac{N}{1 + M - 2irc}\Bigr\rangle .
$$
In the vertex diagrams the remaining propagator is off its mass shell, and $M = 1$. The spanning photon meets the same electron propagator on both sides, so that propagator is on its mass shell twice. This double pole is not an average: it is the derivative in $M$. Together
$$
g_{e\bar e} = \frac{2A_{N_v}(1)}{t} + A_{N_s}'(1).
$$

**The jump.** The jump from real states is
$$
g(t) = \frac t4\Bigl[\frac14\bigl(g_{e\gamma} + g_{e\bar e}\,[t>4]\bigr) + g_\Sigma\Bigr].
$$

**Theorem.** *$g(t) = g_{\mathrm{lit}}(t)$ for every $t > 0$, where $g_{\mathrm{lit}}$ is [the cut of the published electron factor](#prop:lamb-literature-cut-moment).*

That the jump of the electron factor is the one built from real states is a physical premise. It belongs to [the Lamb self-energy term from real states](#conj:lamb-self-energy-real-state).
