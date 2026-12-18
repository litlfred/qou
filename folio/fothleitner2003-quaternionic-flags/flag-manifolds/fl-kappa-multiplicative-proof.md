**Proof (this edition, erratum E5.1).** Multiplicative means $\kappa(gh)=L_{g*}\kappa(h)+R_{h*}\kappa(g)$ for all $g,h$. Write $\Lambda^\ell(x):=L_{x*}\Lambda$ and $\Lambda^r(x):=R_{x*}\Lambda$, so that $\kappa=\pm(\Lambda^\ell-\Lambda^r)$ (the sign depends on which of the two the paper calls $\Lambda^L$; the identity is linear, so the sign does not matter). Since $L_{gh}=L_g\circ L_h$, $R_{gh}=R_h\circ R_g$, and left and right translations commute,
$$
L_{g*}\bigl(\Lambda^\ell(h)-\Lambda^r(h)\bigr)+R_{h*}\bigl(\Lambda^\ell(g)-\Lambda^r(g)\bigr)
=L_{g*}L_{h*}\Lambda-L_{g*}R_{h*}\Lambda+R_{h*}L_{g*}\Lambda-R_{h*}R_{g*}\Lambda
=L_{gh*}\Lambda-R_{gh*}\Lambda .
$$
The right side is $\Lambda^\ell(gh)-\Lambda^r(gh)$. No property of $\Lambda$ is used: every field of the form $\Lambda^\ell-\Lambda^r$ is multiplicative. $\square$

Lean: `FothLeitner2003.lemma_5_3` proves this identity for an abstract monoid with two commuting families of additive translation maps. That is exactly the structure the argument uses.
