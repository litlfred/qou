**Construction, verification, and coherence of the QOU $\mathrm{Frob}_p$ instance**

This remark records the finite-place coherence checks, the status of
the instance, the downstream consumers, and the cross-prime coherence of
the [QOU $\mathrm{MotivicGaloisCharacter}$ instance via Habiro $\to \mathrm{Frob}_p$](#rem:qou-motivic-galois-instance)
construction.

**Construction and verification**

- **Compatibility verification.** One performs two finite-place coherence checks on every $(p, \text{atom})$ cell. First, Galois-norm integrality holds: the trace $N(\mathrm{Frob}_p) = \sum_{\sigma \in \mathrm{Gal}(\mathbb{Q}(\zeta_{2p})/\mathbb{Q})} \sigma(\mathrm{Frob}_p)$ yields a rational integer (residual $< 10^{-7}$). Second, Weil purity holds at small primes: at $p \in \{2, 3\}$, the orbit-spread $\max|\sigma(\mathrm{Frob}_p)| - \min|\sigma(\mathrm{Frob}_p)|$ remains below $10^{-10}$ for every atom, and the inferred weight $w = 2 \log_p |\mathrm{Frob}_p|$ takes integer or near-integer values. At larger primes, the spread grows. The QOU motive remains mixed in general, consistent with the brane tower forming a sum across cohomology degrees.

- **The prime $2$.** The values at $p = 2$ in these checks are those of the stored partial sums. The trace itself has no value in $\mathbb{Z}[i]$.

- **Status: there is no instance.** The motivic Galois character consists of a single datum, the Frobenius assignment $\mathrm{frobenius\_at}$, and nothing supplies it for the QOU aether, so [Motivic Galois character $\chi^{\mathrm{mot}}_A$ of the Frobenius--Hopf aether](#meqou-foundations:def:motivic-galois-character) is not discharged here.

**Downstream consumers**

Were the instance in hand, theorems that carry [Motivic Galois character $\chi^{\mathrm{mot}}_A$ of the Frobenius--Hopf aether](#meqou-foundations:def:motivic-galois-character) as a hypothesis could consume it directly, and the [motivic perpetual obstruction, Euler form](#meqou-foundations:conj:motivic-perpetual-obstruction-euler) would become unconditional for the QOU aether. That is the intended payoff, not a present fact: there is no instance, so those theorems still carry the hypothesis.

What *is* unconditional is a narrower result on a different route:
the obstruction is derived directly from the prime-ideal-collapse
invariant $C = a_0(-1) + 2 a_1(-1)$, without going through a motivic
Galois character at all.

**Coherence**

For odd primes $p_1$, $p_2$ the values at $\zeta_{2p_1}$ and $\zeta_{2p_2}$ are [images of one element](#prop:markov-trace-at-roots-of-unity) of $\mathbb{Z}[u^{\pm1}, (u^4+1)^{-1}]$. This does not use the Habiro ring, which does not contain the trace, and it does not extend to $p = 2$. The deeper $\ell$-adic archimedean Weil/Deligne behaviour lies outside this construction.
