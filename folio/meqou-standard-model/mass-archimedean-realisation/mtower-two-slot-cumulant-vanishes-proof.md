By bilinearity of $\tau$,
$$
  \tau\bigl((a + b\,t_0)(c + d\,t_1)\bigr) = ac + ad\,\tau(t_1) + bc\,\tau(t_0) + bd\,\tau(t_0 t_1).
$$
The Markov weights make $\tau(t_1) = z$, and they make the Markov property hold on $H_3$: $t_0$ lies in $H_2$ and $t_1$ is the new generator, so $\tau(t_0 t_1) = z\,\tau(t_0)$. This last step carries the content: it is what lets the pair term split. Substituting, the right-hand side is $ac + adz + bc\,\tau(t_0) + bdz\,\tau(t_0) = (a + b\,\tau(t_0))(c + dz)$, which is $\tau(a + b\,t_0)\,\tau(c + d\,t_1)$. $\square$
