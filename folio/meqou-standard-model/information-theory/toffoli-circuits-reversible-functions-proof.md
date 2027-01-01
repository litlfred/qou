The plan is to build gates with many controls first. A gate with all possible controls swaps just two states, and such swaps generate every permutation. What stands in the way is that building it needs one unused wire. This is why one further wire makes every permutation possible, and why parity appears without it.

**Many controls through a spare wire.** Let $g_{S,t}$ have at least three controls, and let $b \ne t$ be a wire outside $S$. Split $S$ into two disjoint smaller sets $A$ and $B$, with $A$ of size two. Then
$$
  g_{S,t} = g_{A,b}\; g_{B \cup \{b\},t}\; g_{A,b}\; g_{B \cup \{b\},t} .
$$
Indeed, the bit of $t$ is flipped twice, once under the condition "$B$ and $b$" and once under the condition "$B$ and $b$ changed by $A$". The two flips cancel unless $A$ and $B$ both hold only ones. The wire $b$ is changed twice in the same way, so it returns to its value, whatever that was. The second gate on the right leaves a wire of $A$ unused. The first has two controls, and the second has one control less than $g_{S,t}$, so at least two. By induction on the number of controls, *every controlled gate with at least two controls that leaves some wire unused is a circuit of Toffoli gates*. In particular every controlled gate that leaves a wire unused is a circuit of NOT, CNOT and Toffoli gates.

**Swaps of neighbours.** Call two states neighbours if they differ in one bit. For a state $z$ and a wire $t$, let $e_{z,t}$ be the permutation that swaps $z$ with its neighbour in direction $t$ and fixes every other state. If $z$ holds only ones outside $t$, then $e_{z,t} = g_{W \setminus \{t\},\,t}$. Any other $e_{z,t}$ is the conjugate of this one by the NOT gates on the wires where $z$ holds $0$. Any two states are joined by a path of neighbours. Conjugating along the path writes the swap of any two states as a product of swaps of neighbours. Since swaps generate all permutations, a group that contains every $e_{z,t}$ contains every permutation.

**Item 1, at most three wires.** Here $g_{W \setminus \{t\},t}$ has at most two controls, so it is one of the allowed gates, and every $e_{z,t}$ is a circuit.

**Item 2.** Extend every permutation by the identity on the new wire. The extension of $g_{W \setminus \{t\},t}$ is the gate with the same controls and the same target, and it leaves the new wire unused. So it is a circuit by the first step, and so is the extension of each $e_{z,t}$. Extension respects composition. Hence the permutations $f$ whose extension is a circuit form a group that contains every $e_{z,t}$, and this group is everything.

**Item 1, four or more wires: circuits are even.** A gate $g_{S,t}$ with at most two controls has an unused wire $a \ne t$. Split its action by the bit of $a$. On the states with $a = 1$ it acts as $g_{S \cup \{a\},t}$, and on the states with $a = 0$ it acts as the conjugate of that gate by the NOT gate on $a$. So $g_{S,t}$ is the product of two conjugate permutations. These have the same sign, and the product is even.

**Item 1, four or more wires: every even permutation is a circuit.** It is enough that the product of any two swaps of neighbours is a circuit. Every even permutation is a product of an even number of such swaps, and these can be taken in pairs.

*Parallel swaps.* Let $z'$ be the neighbour of $z$ in a direction $a \neq t$. If $z$ holds only ones, the same splitting by the bit of $a$ gives $e_{z,t}\, e_{z',t} = g_{W \setminus \{t,a\},\,t}$. This gate leaves $a$ unused, so it is a circuit. Conjugation by NOT gates gives the claim for every $z$. If $z'$ is the neighbour of $z$ in direction $t$ itself, then $e_{z,t} = e_{z',t}$ and the product is the identity. Now change one bit after another. If $e\,e'$ and $e'e''$ are circuits, then so is $e\,e'' = (e\,e')(e'e'')$. Hence $e_{z,t}\, e_{w,t}$ is a circuit for all states $z$ and $w$.

*Swaps at a corner.* Let $t \ne c$ be two directions, and let $z$ hold only ones. Choose two further wires $a$ and $d$; this is where four wires are used. Let $z_a$ and $z_d$ be the neighbours of $z$ in these directions. By the last step
$$
  P = e_{z,t}\, e_{z_a,t} \qquad\text{and}\qquad Q = e_{z,c}\, e_{z_d,c}
$$
are circuits. The four swaps commute with one another, except for $e_{z,t}$ and $e_{z,c}$, which share the state $z$. Therefore in $(PQ)^2$ the swaps $e_{z_a,t}$ and $e_{z_d,c}$ cancel, and
$$
  (PQ)^2 = (e_{z,t}\, e_{z,c})^2 = e_{z,c}\, e_{z,t} .
$$
The last equality holds because $e_{z,t}\,e_{z,c}$ is a cycle of length three, whose square is its inverse. So $e_{z,c}\, e_{z,t}$ is a circuit, and so is its inverse $e_{z,t}\, e_{z,c}$. Conjugation by NOT gates gives this for every state. Together with the parallel case, the product of any two swaps of neighbours is a circuit.

**Item 3.** Add two wires that hold $1$. First, every controlled gate $g_{S,t}$ on the $n$ wires is computed by Toffoli gates with these constants. If $S$ has at most two elements, add constant wires to the controls until there are two. The result is a Toffoli gate, it acts on the other wires as $g_{S,t}$ does, and it leaves the constants unchanged. If $S$ has more than two elements, then $g_{S,t}$ itself leaves the constant wires unused. By the first step it is a circuit of Toffoli gates.

The permutations that can be computed in this way form a group. It contains the NOT gates and the gates $g_{W \setminus \{t\},t}$, hence every $e_{z,t}$, hence every permutation.

*One further wire is not enough.* A Toffoli gate changes a state only if two wires hold $1$. So a circuit of Toffoli gates fixes every state in which at most one wire holds $1$. The state $(0, b)$ is of this kind for both values of $b$. Hence $G(0, b) = (0, b)$ and $f(0) = 0$.

**Item 4.** The map $(x, y) \mapsto (x, y \oplus h(x))$ of $\{0,1\}^{n+m}$ is its own inverse, so it is a permutation. Apply item 3 to it and set $y = 0$. $\square$
