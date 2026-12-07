The recurrence is the Cayley--Hamilton identity of a $2 \times 2$ matrix whose determinant is forced to be $1$ by a symplectic form. The argument is therefore an implication: *if* the prolonged periods are the values $a_D^{(n)} = \varphi(B^n v_0)$ of one $2 \times 2$ operator $B$ on the $W$-Hodge plane, they obey a one-parameter recurrence. That premise is the content of the [fixed-depth proposition](#prop:prolonged-periods-fixed-depth), and the proof below is conditional on it.

By [A fixed-depth recurrence for the prolonged periods exists (Cayley–Hamilton)](#prop:prolonged-periods-fixed-depth)
the prolongation acts through a $2\times 2$ operator $B$ on the $W$-Hodge plane,
and Cayley--Hamilton gives $B^2 = \mathrm{tr}(B)\,B - \det(B)\,\mathbf 1$.

The cup-product pairing $\langle\alpha,\beta\rangle = \int \alpha\wedge\beta$ on
$H^1$ is a symplectic form preserved by the Gauss--Manin monodromy (it is
topological, hence flat for $\nabla$). It is $S_5$-invariant and restricts
non-degenerately to the rank-$2$ $W$-isotypic Hodge plane (the Hodge--Riemann
bilinear relations make $\langle H^{1,0}, H^{0,1}\rangle$ a perfect pairing).
Therefore $B$ preserves a non-degenerate alternating form on a $2$-dimensional
space, i.e. $B \in \mathrm{Sp}(2) = \mathrm{SL}_2$, so $\det B = 1$.

Substituting $\det B = 1$ into Cayley--Hamilton gives
$B^2 = \tau\,B - \mathbf 1$ with $\tau = \mathrm{tr}\, B$. Multiplying by
$B^n$ and using $B^{n}\!\cdot B^2 = B^{n+2}$, $B^{n}\!\cdot B = B^{n+1}$,
$$
B^{\,n+2} = B^n(\tau B - \mathbf 1) = \tau\,B^{\,n+1} - B^{\,n},
$$
which is the
[one-parameter prolongation recurrence](#prop:sl2-prolongation-recurrence). Applying the
period functional $\varphi(\,\cdot\,v_0)$ gives
$a_D^{(n+2)} = \tau\,a_D^{(n+1)} - a_D^{(n)}$, leaving the single unknown
$\tau$, recoverable from any three consecutive periods as
$\tau = (a_D^{(n)} + a_D^{(n+2)})/a_D^{(n+1)}$.

Each step after the premise is unconditional: the symplectic form gives
$\det B = 1$, and Cayley--Hamilton propagates to every power. So wherever the
recurrence fails for the actual periods, it is the premise that fails. The
closed form $a_D^{(n)} = S(n)/n$ in the statement's scope section grows faster
than any geometric sequence, so it is not of the form $\varphi(B^n v_0)$ for a
fixed $2 \times 2$ operator, and the recurrence holds for the actual periods
only in the range where the premise does. $\qquad\blacksquare$
