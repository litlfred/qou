**Proof.** A Hecke normal form is a representative: it is a word in the
generators that evaluates back to the element it was computed from. So two
elements with the same normal form are the same element, and anything computed
from the element, the Markov trace included, agrees. The braid word is only
needed up to the braid relations, because those already hold in the Hecke
algebra.

*The Hecke class of a hadron.* The generators $\sigma_i$ of $H_n(R, q)$ are units,
with $\sigma_i^{-1} = \sigma_i - (q - q^{-1})$, and satisfy the braid and
far-commutation relations, so $\sigma_i \mapsto \sigma_i$ defines a homomorphism
from the braid group to the units of $H_n(R, q)$ (formal check: `heckeRep`). The
Hecke class $T_\beta$ of a hadron is the image of its linking braid $\beta$.
Isotopic linking braids are equal in the braid group and so have the same Hecke
class (formal check: `heckeClass_eq_of_braid_eq`).

*Equal normal forms give equal classes.* Write $\mathrm{nf}(x)$ for the
:refterm[Hecke normal form]{#hecke-normal-form} of $x \in H_n(R, q)$; it is a
word that evaluates to $x$. If $\mathrm{nf}(T_\beta) = \mathrm{nf}(T_{\beta'})$, evaluating both
sides gives $T_\beta = T_{\beta'}$.

*The invariants.* A linear functional on $H_n(R, q)$, in particular a Markov
trace on the Hecke tower, applied to equal elements gives equal values (formal
check: `hadron_unique_hecke`, which bundles the isotopy step and this one). Only
the Hecke class enters: the constituents and localisation points of the two
hadrons play no part in the argument and are not compared.

The converse, from equal Hecke classes back to isotopic braids, is not claimed:
it would need the map from braids to $H_n(R, q)$ to be injective. $\square$
