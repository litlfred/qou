Let $Z(V) = V^{N} W(V)$ be the partition function of $N$ strands in volume $V$, where $W$ is a polynomial weight that records the binding of the knot. The [ideal gas law](#prop:quantum-ideal-gas-law) is the case $W = c$ constant. Write $P$ for the pressure and $T$ for the temperature. Then

$$
  P\,Z \;=\; T\,V\,Z'(V) \;=\; T\bigl(N\,Z + V^{N}\,V W'(V)\bigr),
$$

so the binding enters as the single extra term $V W'$, and it vanishes for $W$ constant, which gives $PV = NT$.

Set $Z = V^{n+1} W$ and $B = (n+1)W + V W'$. Then $Z' = V^{n} B$. At a zero $v$ of $B$, which is the equilibrium volume at $P = 0$, the next two derivatives are

$$
  Z''(v) \;=\; v^{n}\,B'(v), \qquad v\,Z'''(v) \;=\; 2n\,Z''(v) + v^{n+1}\,B''(v).
$$

The first is the stiffness of the bound state at equilibrium and the second is its leading anharmonic correction. Both are fixed by the weight $W$ and by the strand count alone. The identities are algebraic and hold over any commutative ring. They do not say that $W$ is the Gibbs factor of a diatomic molecule or that $v$ is a bond length, and no vibrational constant is obtained from them.
