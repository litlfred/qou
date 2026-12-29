An invariant integral on the aether of a [quantum universe](#def:quantum-universe) is written as in a calculus course because the rules are the same ones. In the first four lines the left column is what the right column says after [transcription](#def:quantum-universe-model), for an aether of functions on a group. The last two lines are rules of the same form for change. They need subtraction, so they are read after transcription, with the [time difference](#def:time-difference) $d_T a = Ta - a$, the change of $a$ in one turn of time.

| Calculus | Quantum universe | Reason |
|:--|:--|:--|
| $\int f(x)\, g(x)\, dx$ | $\int ab$ | multiply, then integrate |
| $\int f(y + x)\, dx = \int f(x)\, dx$ | $(\mathrm{id} \otimes \int) \circ \Delta = \eta \circ \int$ | the integral is invariant: it does not see a translation |
| the integral is unique up to scale | the integral is fixed by $\int 1$, if $\int 1$ is invertible | [facts about integrals](#prop:haar-integral-facts) |
| $\int f g = \int g f$ | $\int ab$ is unchanged by exchange and one turn | [the frame is universal](#prop:strands-determine-aether) |
| the total change of $f$ around a circle is $0$ | $\int d_T a = 0$ | $T$ is natural and $T_{\emptystrand} = \mathrm{id}$, so $\int Ta = \int a$ ([proof](#prop:time-difference-by-parts)) |
| $\int f'' g = \int f g''$ | $\int (d_T a)\, b = \int a\, (d_T b)$, for $a$ on a strand that has an antiparticle | [axiom W0](#def:quantum-observable-universe): an antiparticle keeps the time of its particle |

The last line is integration by parts done twice, and so it has no minus sign. To first order in $q - 1$ the operator $d_T$ is $-(q - 1)$ times a second derivative. On Fourier series, let $T$ act by $T e^{inx} = q^{n^2} e^{inx}$. The integral pairs $e^{inx}$ only with $e^{-inx}$, on which $T$ has the same eigenvalue, so $\int (Ta)\, b = \int a\, (Tb)$. At $q = 1$ time stands still, $T = \mathrm{id}$ and $d_T = 0$; what remains is the rate of change in $q$,
$$
  \frac{q^{n^2} - 1}{q - 1} \;\longrightarrow\; n^2 ,
$$
the eigenvalue of $-\,d^2/dx^2$ on $e^{inx}$.

Integration by parts done once, with its minus sign, belongs to a step $\varphi$ that [preserves the pairing](#prop:time-difference-by-parts), $\int \varphi(a)\, \varphi(b) = \int ab$, such as a translation. With $d_\varphi a = \varphi(a) - a$ it reads
$$
  \int (d_\varphi a)\, \varphi(b) \;=\; -\int a\, (d_\varphi b) ,
$$
and for a small step this is $\int f' g = -\int f g'$. In general the time operator is not such a step. On strands that have antiparticles it moves across the pairing, so $\int (Ta)(Tb) = \int a\,(T^2 b)$.
