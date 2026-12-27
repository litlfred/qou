*Part 1* (`photon_mul_comm`, `comm_sq`, `trace_word`, `trace_crossing`, `generator_triple`, `comm_sq_trace`). With the Hecke and braid relations, $V[s, t]$ reduces to $h\,sts + ts - h^2 st - hs - ht - 1$, and $[s, t]^2 = st + ts - hs - ht - 2$. Cyclicity and $s^2 = hs + 1$ give $\tau(sts) = \tau(s^2 t) = h\tau(st) + \tau(t)$; the same identity with $s, t$ exchanged, together with $sts = tst$ and $\tau(ts) = \tau(st)$, gives $\tau(s) = \tau(t)$. Substituting, both traces collapse to multiples of $\Theta$.

*Parts 2 and 3* (`wwgamma_value`, `wwww_value`). By induction on the Hecke relation, $s^{n} = f_n s + f_{n-1}$ and likewise for $t$. A commutator $[s^{m+1}, t^{n+1}]$ is therefore $f_{m+1} f_{n+1} [s, t]$ (the scalar parts commute with everything), and the traces follow from part 1.

*Part 4* (`piL_sq`, `piR_sq`, `trace_piL_piR`, `wwz_sandwich_value`). The factors satisfy $\Pi_L^2 = (q + q^{-1})\Pi_L$ and $\Pi_R^2 = (q + q^{-1})\Pi_R$, and $\tau(\Pi_L t \Pi_R t) = -\Theta$. Expanding $t^4$ and $s^6$ by the $f_n$ and collecting gives the closed form.

*Part 5* (`theta_block`, `theta_markov`, `theta_markov_eq_zero_iff`). Substitute in the definition of $\Theta$ and use $q q^{-1} = 1$; over a domain a product vanishes only if a factor does.
