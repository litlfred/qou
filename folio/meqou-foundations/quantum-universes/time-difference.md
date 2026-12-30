Let $\mathbf{C}$ be a balanced braided monoidal category with [time operator](#def:categorical-time) $T$, and suppose that the morphisms between two objects can be added and subtracted, and that composition and the tensor product are additive in each argument. This holds, for instance, for the comodules of a Hopf algebra after transcription. A quantum universe itself does not assume it.

The **:defterm[time difference]{#time-difference}** of a process $P \colon X \to Y$ is the process

$$
  d_T(P) \;=\; T_Y \circ P - P \;=\; P \circ T_X - P \colon X \longrightarrow Y .
$$

It compares the process one turn later with the process now. The two expressions agree because $T$ is natural. On an object $A$ write $d_T = d_T(\mathrm{id}_A) = T_A - \mathrm{id}_A \colon A \to A$, so that $d_T(a) = d_T \circ a$ for every $a \colon X \to A$.

The subscript names the step along which the difference is taken. A plain $d$ is a differential with values in one-forms, while $d_T$ sends $A$ back to $A$. Where morphisms cannot be subtracted, the difference is read multiplicatively: by the [balancing law](#prop:categorical-time-calculus), the [meeting time](#def:categorical-time) $M_{X,Y} = T_{X \otimes Y} \circ (T_X \otimes T_Y)^{-1}$ is what the time of a pair adds to the times of its parts.
