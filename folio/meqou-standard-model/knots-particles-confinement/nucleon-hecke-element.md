A **:defterm[nucleon]{#nucleon}** $\mathfrak{N} = [\mathfrak{q}_1, \mathfrak{q}_2, \mathfrak{q}_3]$ is a :refterm[Borromean baryon]{#borromean-baryon} with quark flavors $f_1, f_2, f_3 \in \{\mathfrak{u}, \mathfrak{d}\}$. The **:defterm[nucleon Hecke element]{#nucleon-hecke-element}** evaluates in $H_3(R, q)$ as:

$$
  \mathfrak{N}(f_1, f_2, f_3)
  = 
  \mathcal{B}_3
   \cdot 
  C(f_1, f_2; \sigma_0)
   \cdot 
  C(f_1, f_3; \sigma_0)
   \cdot 
  C(f_2, f_3; \sigma_1)
$$

where:

- $\mathcal{B}_3 = (\sigma_0 \sigma_1^{-1})^3 \in H_3(R, q)$ is the Borromean link element.
- $C(f_i, f_j; \sigma_k)$ is the :refterm[typed crossing operator]{#typed-crossing-operator} for the quark pair at positions $i, j$.
- The three pairwise crossings $(1,2)$, $(1,3)$, $(2,3)$ map to generators $\sigma_0, \sigma_0, \sigma_1$, respectively.
