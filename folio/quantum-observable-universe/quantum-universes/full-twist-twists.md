Let $\mathbf{C}$ be a braided monoidal category with a *twist*: a natural automorphism $\theta$ of the identity functor (not a monoidal one) satisfying the balancing axiom $\theta_{X \otimes Y} = c_{Y,X} \circ c_{X,Y} \circ (\theta_X \otimes \theta_Y)$. For objects $A, B, C$ let $R_{A,B,C} = c_{A, B \otimes C} \circ \alpha_{A,B,C} \colon (A \otimes B) \otimes C \to (B \otimes C) \otimes A$ move the first strand past the other two. Then the composite of three such moves, the positive full twist $\Delta^2 = (\sigma_1\sigma_2)^3$, is

$$
  R_{C,A,B} \circ R_{B,C,A} \circ R_{A,B,C}
  \;=\; \theta_{(A \otimes B) \otimes C} \circ \bigl((\theta_A^{-1} \otimes \theta_B^{-1}) \otimes \theta_C^{-1}\bigr),
$$

and for every morphism $f \colon (A \otimes B) \otimes C \to D$,

$$
  f \circ \Delta^2 \;=\; \theta_D \circ f \circ \bigl((\theta_A^{-1} \otimes \theta_B^{-1}) \otimes \theta_C^{-1}\bigr).
$$

In particular, when $\theta$ acts on $A, B, C, D$ by closed diagrams, the full twist acts on $\mathrm{Hom}((A \otimes B) \otimes C, D)$ by the single scalar $\theta_D\,\theta_A^{-1}\theta_B^{-1}\theta_C^{-1}$ \cite{turaev1994, bakalovkirillov2001}.
