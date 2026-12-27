The argument is that a test can tell two objects apart only through something it reads, and here everything it reads is the same.

Model a test as a function of the data it is allowed to see: a dimension, a Frobenius–Schur type and a triality class in $\mathbb{Z}/3$.

- **Colour.** The imaginary octonions split as a real line plus $\mathbb{C}^3$, so the triple has complex dimension $(7 - 1)/2 = 3$. Its complex type and triality $1$ are inputs from Günaydin–Gürsey.
- **Flavour.** The $\mathrm{SU}(3)$ fundamental with Dynkin label $(1,0)$ has dimension $(a+1)(b+1)(a+b+2)/2 = 2 \cdot 1 \cdot 3/2 = 3$ by the Weyl formula. Its complex type and triality $1$ are the standard data of the fundamental, taken as inputs. (They are consistent: a self-dual representation has triality $0$, and $1 \ne 0$.)

The dimensions agree although they are computed differently, and the type and triality agree because they enter with equal values. So the two triples of data are equal, and a function takes equal values on equal arguments. Nothing in this uses that the test returns a yes or no, so it holds for an invariant with values of any kind. The symmetric-square gate and the $\mathbb{Z}/3$ selection rule are such functions, and so is any gate built from $\mathrm{Sym}^3$ or $\Lambda^3$, because those dimensions, $\binom{d+2}{3} = 10$ and $\binom{d}{3} = 1$ at $d = 3$, depend on the dimension alone. No gate of this kind can separate the triples, whatever its construction.

For the separating half, let a gate also read the Young channel of $V^{\otimes 3}$. Take the gate that asks "is the channel antisymmetric?". It answers yes on colour, whose wavefunction is $\varepsilon_{abc}$, and no on the decuplet (symmetric). The colour channel also differs from the octet's (mixed), so the separation does not depend on which flavour multiplet is chosen.

In the Lean, `flavour_colour_object_gates_blind` bundles both halves: `separation_requires_the_channel` (no object-data gate separates, and a channel gate does, built from `colour_eq_flavour_data`, `no_object_gate_separates` and `some_channel_gate_separates`) and `colourChannel_ne_flavourChannels` (colour differs from both flavour channels). `no_object_invariant_separates` and `tensor_cube_gates_also_blind` give the arbitrary-valued and tensor-cube forms.
