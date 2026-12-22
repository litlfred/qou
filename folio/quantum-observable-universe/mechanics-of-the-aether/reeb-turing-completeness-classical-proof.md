This is a published theorem. There are three steps: a dictionary between
Beltrami fields and Reeb fields, a flow whose first-return map runs a Turing
machine, and the realisation of such a return map by a Reeb flow on a closed
$3$-manifold. Undecidability then follows from
the halting problem.

*Beltrami fields are Reeb fields.* Let $X$ be non-vanishing with
$\operatorname{curl} X = f X$ and $f$ nowhere zero, and put $\alpha = g(X, \cdot)$.
The definition of the curl reads $d\alpha = f\,\iota_X \mu$ for the volume form
$\mu$. Contracting with $X$ gives zero, because $\mu$ is alternating, and
$\alpha(X) = g(X, X)$ is positive. So $X / g(X, X)$ satisfies the two equations
of the Reeb field. On a frame that starts with $X$, the form $\alpha \wedge d\alpha$
equals $f\, g(X, X)\, \mu$, which does not vanish, so $\alpha$ is a contact form.
The converse, which builds a metric for a given Reeb field, is the other half of
the correspondence of Etnyre and Ghrist, stated as Theorem 3.2 of
\cite{cardona2021}.

*A machine as a return map.* One step of a Turing machine reads one cell of its
tape, so it is a continuous map $f$ on the compact space of configurations. It
forgets data and is not invertible, while a first-return map must be. The
remedy is to keep the past: on two-way infinite sequences of configurations,
shift by one place and add $f(s_0)$ to the cell that arrives at $0$. The old
value of cell $0$ is still present, in cell $-1$, so the step can be undone, and
this map is a homeomorphism $F$. Started with zeros elsewhere, cell $0$ follows
the machine exactly. Gluing $(x, s + 1)$ to $(F(x), s)$ turns $F$ into the
first-return map of a flow on a compact space, and the orbit of an input enters
the region of halted configurations exactly when the machine halts.

*Realisation by a Reeb flow.* The flow above lives on a compact space, not on a
manifold. Cardona, Miranda, Peralta-Salas and Presas construct a
contact form whose Reeb field has a cross-section on which the first-return map
simulates a generalised shift, and generalised shifts can simulate any Turing
machine \cite{cardona2021}. The Riemannian version, for steady Euler flows on a
Riemannian $3$-sphere, is \cite{cardona2023}.

*Undecidability.* If reachability for this flow were decidable, deciding
whether the orbit through the point that encodes a given input enters the
region that encodes the halting state would decide the halting problem, which
is impossible.

The converse half of the dictionary and the realisation by a Reeb flow are cited
\cite{cardona2021,cardona2023}; the other steps are proved above.
The identification of the categorical Reeb derivation at
$q = 1$ with this contact Reeb field, which carries the result to the aether,
is the framework's reading. $\square$
