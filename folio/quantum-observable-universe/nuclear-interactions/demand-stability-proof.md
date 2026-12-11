The proposition has three clauses of different kinds, and we treat them separately. Clause 2 is a theorem about the [demand profile](#def:demand-profile) and holds for every element of a Hecke algebra written in normal form. Clauses 1 and 3 are definitions: they fix what *beta-stable* and *doubly magic* mean for a [derived atom](#def:derived-atom), in terms of the demand magnitude and the Markov trace. That these meanings single out the nuclei observed to be stable is the content of the [periodic-table demand conjecture](#rem:periodic-table-demand), and the argument below does not prove it.

**Clause 2: shell closure is vanishing demand.** The demand profile of $\mathcal{A} = \sum_w c_w\,w$ is the set of pairs $(w, c_w)$ with $c_w < 0$, and its magnitude is $|\mathrm{dem}| = \sum_{c_w < 0} |c_w| = \sum_w \max(-c_w, 0)$. Each summand $\max(-c_w, 0)$ is non-negative, so the sum vanishes exactly when every summand vanishes, that is, exactly when $c_w \geq 0$ for every $w$. The profile is empty under the same condition. So $\mathrm{dem}(\mathcal{A}) = \varnothing$, $|\mathrm{dem}(\mathcal{A})| = 0$ and "all normal-form coefficients are non-negative" are three names for one property. This is why a shell-closed atom is a minimiser of the demand magnitude in every comparison: its demand is $0$, and no demand is negative.

**A comparison lemma behind Clause 1.** Clause 1 compares demand magnitudes across a single nucleon exchange. When two normal forms $c_p$ and $c_n$ are non-negative in every channel except the $e^-$ channel, the demand of each is carried by that one channel, $|\mathrm{dem}(c)| = \max(-c_{e^-}, 0)$. If moreover $c_n(e^-) < c_p(e^-) \leq 0$, then $|\mathrm{dem}(c_p)| = -c_p(e^-) < -c_n(e^-) = |\mathrm{dem}(c_n)|$. So in this situation the configuration with the less negative $e^-$ coefficient is the one Clause 1 calls stable. This is the precise sense in which the $e^-$ channel records the balance of $\beta$ decay.

**Why the inductive step stays linear.** The two identities for same-type nucleon pairs are instances of the Hecke relation. If $C_{pp} = \sigma_i$, then $C_{pp}^2 = \sigma_i^2 = h\,\sigma_i + \mathbf{1} = h\,C_{pp} + \mathbf{1}$ directly. If $C_{nn} = \sigma_i - h$, then

$$
  C_{nn}^2 = \sigma_i^2 - 2h\,\sigma_i + h^2
  = h\,\sigma_i + \mathbf{1} - 2h\,\sigma_i + h^2
  = \mathbf{1} - h(\sigma_i - h)
  = \mathbf{1} - h\,C_{nn}.
$$

In both cases a repeated same-type crossing reduces to a combination of one crossing and the identity. Appending a nucleon therefore never squares the length of a crossing word, and the normal form grows at most linearly in the number of nucleons.

**What remains conditional.** Clauses 1 and 3 identify stability with minimal demand and minimal trace among neighbours. Their agreement with the observed valley of stability and the observed doubly magic nuclei is the periodic-table demand conjecture, which we do not prove. The remark on the single-wrap nucleon normal forms is a direct reading of their coefficients: neither has an $e^-$ term, so the $e^-$ channel adds nothing to the demand of either, and the free-neutron decay is carried by the net difference instead.
