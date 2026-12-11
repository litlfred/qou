1. **The pre-$\tau$ object.** By definition
   $\mathrm{Vol}_q(\beta) = \mathrm{tr}_M(\beta)$. The Markov trace at
   $z = q^{3}/(q^{2}+1)$ can be built without leaving the ring
   $\mathbb{Z}[q^{\pm 1}][(q^{2}+1)^{-1}]$: it is the quantum trace of the
   rank-$2$ fundamental object, the trace of Jimbo's $R$-matrix representation
   on $V^{\otimes n}$ weighted by $K = \mathrm{diag}(1, q^{2})$ on each strand
   and divided by $(1+q^{2})^{n}$. Its matrix entries are Laurent polynomials in
   $q$, and the only denominator is the quantum dimension $1+q^{2}$, so its
   values lie in that ring. Because a Markov trace with a given $z$ is unique
   ([applicability of the Wenzl bridge](#prop:wenzl-bridge-applicability-qou)),
   this is $\mathrm{tr}_M$, and therefore $\mathrm{Vol}_q(\beta)$ lies in
   $\mathbb{Z}[q^{\pm 1}][(q^{2}+1)^{-1}]$ for every $\beta$. The
   [cleared mass trace](#prop:full-pole-structure-mass-trace) shows the same
   thing from the normal form: it writes $\mathrm{Vol}_q(\beta)$ as a
   polynomial in $z$ with coefficients in $\mathbb{Z}[h]$, $h = q - q^{-1}$.
   No absolute value, logarithm or limit is used at this stage.
2. **The specialisation.** $\tau_{\mathrm{arch}}$ evaluates this element at
   $q = q_0$, which is defined because $q_0^{2} + 1 \neq 0$. Only then are the
   archimedean operations applied: the absolute value and, since $\mathrm{Vol}_{q_0}(\beta)\neq0$ by hypothesis, the logarithm give
   $\Phi_1(\beta) = \ln\lvert\mathrm{Vol}_{q_0}(\beta)\rvert$, and dividing by
   $\hbar_{q_0}^{2}$ gives $\mathfrak{m}_{\mathrm{alg}}(\beta)$.

This proves the displayed identity, which is a definition of
$\mathfrak{m}_{\mathrm{alg}}$ together with the claim that its only pre-$\tau$
input is algebraic. The tower terms $\Phi_q(|\hat V_i|)$ of the
[unified knot mass formula](#conj:knot-mass-formula-unified) are not used: they
contain an absolute value and are themselves archimedean.

The identification of $\Phi_1(\beta)$ with the hyperbolic volume
$\mathrm{Vol}(K)$ is pending. It is conditional on the volume
conjecture and is recorded separately in
[Topological mass formula (Archimedean)](#conj:topological-mass-formula).
$\square$
