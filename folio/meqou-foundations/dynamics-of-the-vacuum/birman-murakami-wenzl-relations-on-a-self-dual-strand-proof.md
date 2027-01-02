An endomorphism of $V \otimes V$ acts on two neighbouring strands, and an endomorphism of $V^{\otimes 3}$ on three. Both actions respect composition. Actions on disjoint sets of strands commute, by the interchange law. So the first line holds, and the other relations need to be checked only on $V^{\otimes 2}$ and $V^{\otimes 3}$. We write $\mathrm{coev}_{12}$ for the cup that creates the strands $1$ and $2$, and so on.

*Two strands.* We have $e^2 = \mathrm{coev} \circ (\mathrm{ev} \circ \mathrm{coev}) \circ \mathrm{ev} = \delta e$ and $\beta e = (\beta \circ \mathrm{coev}) \circ \mathrm{ev} = r e$. It remains to see that $\mathrm{ev} \circ \beta = r\,\mathrm{ev}$; this gives $e\beta = re$. By the snake identities a map $g \colon V \otimes V \to \emptystrand$ is determined by $g_{12} \circ \mathrm{coev}_{23} \colon V \to V$, and for $g = \mathrm{ev}$ this is the identity. Naturality of the braiding, used for the cup and for the cap, lets a strand pass over or under them, and gives $\beta_1 \circ \mathrm{coev}_{23} = \beta_2^{-1} \circ \mathrm{coev}_{12}$ and $\mathrm{ev}_{12} \circ \beta_2^{-1} = \mathrm{ev}_{23} \circ \beta_1$. So
$$
  (\mathrm{ev} \circ \beta)_{12} \circ \mathrm{coev}_{23} = \mathrm{ev}_{12} \circ \beta_2^{-1} \circ \mathrm{coev}_{12} = \mathrm{ev}_{23} \circ \beta_1 \circ \mathrm{coev}_{12} = r\,\mathrm{ev}_{23} \circ \mathrm{coev}_{12} = r\,\mathrm{id}_V .
$$
Multiplying the third assumption by $\beta$ gives $\beta^2 - 1 = z\,(\beta - \beta e) = z \beta - z r\,e$.

*Three strands.* The relation $\beta_1\beta_2\beta_1 = \beta_2\beta_1\beta_2$ is the Yang–Baxter equation of the braiding, and $e_i e_j e_i = e_i$ follows from the snake identities, as on [the page on the Temperley–Lieb relations](#prop:tl-relations-from-self-dual-strand).

The braiding of $V$ with $V \otimes V$ is $\beta_2 \beta_1$. By naturality a strand can pass in front of a cup:
$$
  \beta_2 \beta_1 \circ \mathrm{coev}_{23} = \mathrm{coev}_{12} .
$$
On the other hand $e_1 e_2 = \mathrm{coev}_{12} \circ (\mathrm{ev}_{12} \circ \mathrm{coev}_{23}) \circ \mathrm{ev}_{23} = \mathrm{coev}_{12} \circ \mathrm{ev}_{23}$, by a snake identity. So $\beta_2 \beta_1 e_2 = \mathrm{coev}_{12} \circ \mathrm{ev}_{23} = e_1 e_2$. The braiding of $V \otimes V$ with $V$ gives $\beta_1 \beta_2 e_1 = e_2 e_1$ in the same way, and naturality for the cap gives $e_i \beta_j \beta_i = e_i e_j$.

Finally $\beta_j e_i = \beta_i^{-1} e_j e_i$ by the relation just proved, and $e_i \beta_i^{-1} = r^{-1} e_i$. So
$$
  e_i \beta_j e_i = e_i \beta_i^{-1} e_j e_i = r^{-1} e_i e_j e_i = r^{-1} e_i .
$$
