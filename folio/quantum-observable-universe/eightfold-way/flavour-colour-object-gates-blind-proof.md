The argument is that a test can tell two objects apart only through something it reads, and here everything it reads is the same.

Model a test as a function of the data it is allowed to see: a dimension, a Frobenius–Schur type and a triality class in $\mathbb{Z}/3$. The point is that the two triples reach the same data by different routes.

- **Colour.** The imaginary octonions split as a real line plus $\mathbb{C}^3$, so the triple has complex dimension $(7 - 1)/2 = 3$. It has triality $1$, and its complex type is taken from Günaydin–Gürsey.
- **Flavour.** The $\mathrm{SU}(3)$ fundamental with Dynkin label $(1,0)$ has dimension $(a+1)(b+1)(a+b+2)/2 = 2 \cdot 1 \cdot 3/2 = 3$ by the Weyl formula, and triality $1$. Here the complex type is derived rather than cited: a self-dual representation has triality $0$, and $1 \ne 0$.

The two triples of data are therefore equal, and a function takes equal values on equal arguments. Nothing in this uses that the test returns a yes or no, so it holds for an invariant with values of any kind. The symmetric-square gate and the $\mathbb{Z}/3$ selection rule are such functions, and so is any gate built from $\mathrm{Sym}^3$ or $\Lambda^3$, because those dimensions, $\binom{d+2}{3} = 10$ and $\binom{d}{3} = 1$ at $d = 3$, depend on the dimension alone. This explains why the earlier gates failed. The trouble was not in how they were built: no gate of this kind can succeed.

For the positive half, let a gate also read the Young channel of $V^{\otimes 3}$. Take the gate that asks "is the channel antisymmetric?". It answers yes on colour, whose wavefunction is $\varepsilon_{abc}$, and no on the decuplet (symmetric) and the octet (mixed). So the channel is the first extra datum that can separate the two. The channel assignment is an input, which is why the statement claims only the negative half.

In the Lean, `colour_eq_flavour_data` checks that the two data agree, and `no_object_gate_separates` and `no_object_invariant_separates` draw the conclusion. `tensor_cube_gates_also_blind` covers $\mathrm{Sym}^3$ and $\Lambda^3$, and `some_channel_gate_separates` and `separation_requires_the_channel` give the positive half.
