**Proof.** This is a published theorem, and the proof here says how its parts
fit together rather than reproducing it. There are two steps: a dictionary
that turns steady Euler flows into Reeb flows, and a construction of a Reeb
flow whose dynamics encodes a Turing machine. Undecidability then follows from
the halting problem.

*Euler flows are Reeb flows.* On a closed $3$-manifold, a non-vanishing steady
Euler field that is a Beltrami field is, after reparametrisation and a
conformal change of metric, the Reeb field of a contact form; this
correspondence of Etnyre and Ghrist is the starting point of
\cite{cardona2021}.

*Turing completeness.* Cardona, Miranda, Peralta-Salas and Presas construct a
contact form whose Reeb field has a cross-section on which the first-return map
simulates a generalised shift, and generalised shifts can simulate any Turing
machine \cite{cardona2021}. The Riemannian version, for steady Euler flows on a
Riemannian $3$-sphere, is \cite{cardona2023}.

*Undecidability.* If reachability for this flow were decidable, deciding
whether the orbit through the point that encodes a given input enters the
region that encodes the halting state would decide the halting problem, which
is impossible.

Both steps are cited \cite{cardona2021,cardona2023}; Lean statement pending.
Nothing is formalised beyond the named statement. The identification of the categorical Reeb derivation at
$q = 1$ with this contact Reeb field, which carries the result to the aether,
is the framework's reading. $\square$
