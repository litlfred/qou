The integral of a [quantum universe](#def:quantum-universe) is written as in a calculus course because the rules are the same ones. In the first four lines the left column is what the right column says after [transcription](#def:quantum-universe-model), for an aether of functions on a group. The last two lines are rules of the same form for change. They need subtraction, so they are read after transcription; write $d_T a = Ta - a$ for the change of $a$ in one turn of time.

| Calculus | Quantum universe | Reason |
|:--|:--|:--|
| $\int f(x)\, g(x)\, dx$ | $\int ab$ | multiply, then integrate |
| $\int f(y + x)\, dx = \int f(x)\, dx$ | $(\mathrm{id} \otimes \int) \circ \Delta = \eta \circ \int$ | axiom Haar: the integral does not see a translation |
| the integral is unique up to scale | the integral is fixed by $\int 1$ | [facts about the integral](#prop:haar-integral-facts) |
| $\int f g = \int g f$ | $\int ab$ is unchanged by exchange and one turn | axiom Haar |
| the total change of $f$ around a circle is $0$ | $\int d_T a = 0$ | $T$ is natural and $T_{\mathbf{1}} = \mathrm{id}$, so $\int Ta = \int a$ |
| $\int f'' g = \int f g''$ | $\int (d_T a)\, b = \int a\, (d_T b)$ | axiom Haar |

The last line is integration by parts done twice, and so it has no minus sign. The operator $d_T$ is of second order. On Fourier series, let $T$ act by $T e^{inx} = q^{n^2} e^{inx}$. The integral pairs $e^{inx}$ only with $e^{-inx}$, on which $T$ has the same eigenvalue, so $\int (Ta)\, b = \int a\, (Tb)$. At $q = 1$ time stands still, $T = \mathrm{id}$ and $d_T = 0$; what remains is the rate of change in $q$,
$$
  \frac{q^{n^2} - 1}{q - 1} \;\longrightarrow\; n^2 ,
$$
the eigenvalue of $-\,d^2/dx^2$ on $e^{inx}$.

Integration by parts done once, with its minus sign, belongs to a step $\varphi$ that respects products, $\varphi(ab) = \varphi(a)\varphi(b)$, and that the integral does not see, such as a translation. For $d_\varphi a = \varphi(a) - a$, integrating $d_\varphi(ab) = (d_\varphi a)\, b + \varphi(a)\, (d_\varphi b)$ gives
$$
  \int (d_\varphi a)\, b \;=\; -\int \varphi(a)\, (d_\varphi b) .
$$
The time operator is not such a step, because the time of a pair includes the time of the meeting.
