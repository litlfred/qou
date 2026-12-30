In braided monoidal terms the parameter $q$ is not a new kind of object. It is a scalar of the [vacuum ring](#cor:vacuum-ring) $E_0 = \mathrm{End}_{\mathbf{C}}(\emptystrand)$ together with a choice of handedness.

Start from the closed loop. Its value $d$ lies in $E_0$, and by the [loop-lift proposition](#prop:loop-parameter-lift) the parameter $q$ is a root of
$$
t^2 - d\,t + 1 = 0 .
$$
Any root $q$ is a unit of $E_0$, and its inverse is the other root, with $q + q^{-1} = d$. Conversely every unit $q$ is a root of this quadratic for $d = q + q^{-1}$. Reversing the braiding (the mirror) swaps the two roots, $q \leftrightarrow q^{-1}$, and leaves $d$ unchanged. So $d$ is the part of the parameter that the mirror cannot see, and $q$ is $d$ together with a choice of chirality.

Only the ratio of the two crossing eigenvalues matters. The crossing has eigenvalues $q$ and $-q^{-1}$. Rescaling the braiding by a central unit $c$ multiplies both eigenvalues by $c$ and leaves their ratio $-q^2$ unchanged. So $q$ up to the mirror does not depend on how the braiding is normalised \cite{kassel1995, turaev1994}.

The parameter commutes with the frame automatically. Since $q \in E_0$ is the value of a closed diagram, it is [coinvariant under the frame coaction](#cor:closed-diagram-frame-coinvariant); see also the [frame and framing remark](#rem:frame-vs-framing). No separate condition is needed.

The numerical value $q_0$ enters only after transcription, as a character $E_0[q] \to \mathbb{R}$ that sends the formal parameter to a real number. Before that step $q$ is a formal element of the vacuum ring.
