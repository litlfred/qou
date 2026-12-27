The proposition does not say that the gate excludes dimension $3$. Its proof uses that every
simple of the single-fibre category is self-dual, which is why the cross terms drop out. A
complex-type simple $X$, with $X \not\cong X^{*}$, pairs to a singlet only with its conjugate. So
an object containing $X$ but not $X^{*}$ passes the gate at any dimension, odd included. The Lean
exhibits such an object of dimension exactly $3$ (`complex_three_passes_gate`), and shows that it
fails once the conjugate is added (`witness_fails_once_conjugate_present`).

So the gate rules out every three-dimensional object built from $V$ alone, and it is silent on a
complex-type triple. That is the room the postulated $W$ occupies.
