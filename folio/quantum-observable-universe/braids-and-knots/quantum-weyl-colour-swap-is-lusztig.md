*Let $T$ be the map of $V^{\otimes 3}$, $V = K^3$, given by the table in [the explicit colour swap](#prop:quantum-weyl-colour-swap). Then $T$ is the action on $V^{\otimes 3}$, through the iterated coproduct of $U_q(\mathfrak{gl}_3)$, of Lusztig's quantum Weyl element for the simple root exchanging colours $0$ and $1$ \cite{lusztig1993}, given on a vector $v$ of weight $n$ under the simple coroot by*

$$
  T v = \sum_{a - b + c = -n} (-1)^{b} q^{\,b - ac} E^{(a)} F^{(b)} E^{(c)} v .
$$

*Here $E^{(a)}$ and $F^{(b)}$ are the divided powers of Lusztig's integral form over $\mathbb{Z}[q, q^{-1}]$, whose action on $V^{\otimes 3}$ has entries in $\mathbb{Z}[q, q^{-1}]$, specialised to $K$; the identity holds for every unit $q$ of any commutative ring $K$. (Formalised: the identity for the explicit matrices $E^{(a)}, F^{(b)}$ with $[a]_q!\,E^{(a)} = E^a$ and $[b]_q!\,F^{(b)} = F^b$; that these matrices are the specialisations of the integral-form divided powers is the standard step recorded in the proof and not formalised, and so is the weight argument that discards the terms with $a$, $b$ or $c \ge 4$.)*

On $V$ itself the same formula gives $e_0 \mapsto -q\,e_1$, $e_1 \mapsto e_0$ and $e_2 \mapsto e_2$, the corrected swap (checked by hand in the proof, not formalised).
