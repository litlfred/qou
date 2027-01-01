An :refterm[invariant integral]{#invariant-integral} on the :refterm[aether]{#meqou-annexes:aether} of a [quantum universe](#def:quantum-universe) is written in integral notation because it obeys the same formal identities as ordinary calculus. In the first four rows, the left column is what the right column becomes after [transcription](#def:quantum-universe-model) for an aether of functions on a group. The last two rows state the corresponding rules for differences; they require subtraction and are therefore read after transcription, using the [time difference](#def:time-difference) $d_T a = Ta - a$, the change of $a$ over one turn of time.

| Calculus | Quantum universe | Reason |
|:--|:--|:--|
| $\int f(x)\, g(x)\, dx$ | $\int ab$ | multiply, then integrate |
| $\int f(y + x)\, dx = \int f(x)\, dx$ | $(\mathrm{id} \otimes \int) \circ \Delta = \eta \circ \int$ | the integral is invariant: it does not see a translation |
| the integral is unique up to scale | the integral is fixed by $\int 1$, if $\int 1$ is invertible | [facts about integrals](#prop:haar-integral-facts) |
| $\int f g = \int g f$ | $\int ab$ is unchanged by exchange and one turn | [the frame is universal](#prop:strands-determine-aether) |
| the total change of $f$ around a circle is $0$ | $\int d_T a = 0$ | $T$ is natural and $T_{\emptystrand} = \mathrm{id}$, so $\int Ta = \int a$ ([proof](#prop:time-difference-by-parts)) |
| $\int f'' g = \int f g''$ | $\int (d_T a)\, b = \int a\, (d_T b)$, for $a$ on a strand with an antiparticle | axiom W0 of bare observability: an antiparticle keeps the time of its particle |

The last line is integration by parts performed twice, and therefore carries no minus sign. To first order in a scalar parameter $t - 1$, the operator $d_T$ acts as $-(t - 1)$ times a second derivative. On Fourier series, let $T$ act by $T e^{inx} = t^{n^2} e^{inx}$. The integral pairs $e^{inx}$ only with $e^{-inx}$, on which $T$ has the same eigenvalue, so $\int (Ta)\, b = \int a\, (Tb)$. At $t = 1$ time stands still ($T = \mathrm{id}$ and $d_T = 0$), and the leading derivative in $t$ is
$$
  \frac{t^{n^2} - 1}{t - 1} \;\longrightarrow\; n^2 ,
$$
the eigenvalue of $-\,d^2/dx^2$ on $e^{inx}$.

Integration by parts performed once, with its minus sign, belongs to a step $\varphi$ that [preserves the pairing](#prop:time-difference-by-parts), $\int \varphi(a)\, \varphi(b) = \int ab$, such as a translation. With $d_\varphi a = \varphi(a) - a$ it reads
$$
  \int (d_\varphi a)\, \varphi(b) \;=\; -\int a\, (d_\varphi b) ,
$$
which for an infinitesimal step is $\int f' g = -\int f g'$. In general the time operator is not pairing-preserving: on strands admitting antiparticles it moves across the pairing, giving $\int (Ta)(Tb) = \int a\,(T^2 b)$.
