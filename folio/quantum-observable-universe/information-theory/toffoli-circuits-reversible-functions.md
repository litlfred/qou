Let $W$ be a finite set of $n$ wires. A state gives each wire a bit, so it is an element of $\{0,1\}^W$. For a set $S \subseteq W$ of controls and a target $t \in W \setminus S$, the controlled gate $g_{S,t}$ flips the bit of $t$ when every wire of $S$ holds $1$, and it does nothing otherwise. With $0$, $1$ and $2$ controls it is the NOT gate, the CNOT gate and the Toffoli gate. A circuit is a composite of such gates, each of which may act on any wires.

1. **Without further wires.** For $n \le 3$ the circuits of NOT, CNOT and Toffoli gates are all permutations of $\{0,1\}^n$. For $n \ge 4$ they are exactly the even permutations.
2. **With one further wire.** For every $n$ and every permutation $f$ of $\{0,1\}^n$, the permutation $(x, b) \mapsto (f(x), b)$ of $\{0,1\}^{n+1}$ is a circuit of NOT, CNOT and Toffoli gates.
3. **The Toffoli gate alone.** For every permutation $f$ of $\{0,1\}^n$ there is a circuit $G$ of Toffoli gates on $n + 2$ wires with
$$
  G(x, 1, 1) = (f(x), 1, 1) \qquad \text{for all } x \in \{0,1\}^n .
$$
One further wire is not enough: if a circuit of Toffoli gates on $n + 1$ wires satisfies $G(x, b) = (f(x), b)$ for a constant $b$ and all $x$, then $f(0) = 0$.
4. **Every function.** For every function $h \colon \{0,1\}^n \to \{0,1\}^m$ there is a circuit $G$ of Toffoli gates on $n + m + 2$ wires with
$$
  G(x, 0, 1, 1) = (x, h(x), 1, 1) \qquad \text{for all } x \in \{0,1\}^n .
$$

The further wires are returned as they came, so they can be used again. In item 2 the further wire is needed: by item 1, an odd permutation of $\{0,1\}^n$ with $n \ge 4$ is not a circuit on its own $n$ wires. The result goes back to Toffoli \cite{toffoli1980}.
