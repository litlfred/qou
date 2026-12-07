*Clauses 1 and 3 define beta-stability and double magicity of a :refterm[derived atom]{#derived-atom} $\mathcal{A}(Z, N)$ through its demand and its Markov trace; clause 2 is the result. The derived atom $\mathcal{A}(Z, N)$ is:*

1. ***Beta-stable**, by definition, when, for all single nucleon exchanges $\mathfrak{p} \leftrightarrow \mathfrak{n}$ at fixed $A = Z + N$:*

$$
  |\mathrm{dem}(\mathcal{A}(Z, N))|
  \;\leq\;
  |\mathrm{dem}(\mathcal{A}(Z \pm 1, N \mp 1))|.
$$

*The stable configuration minimizes the demand magnitude at fixed $A$.*

2. ***Shell-closed** if and only if $\mathrm{dem}(\mathcal{A}) = \varnothing$. All NF coefficients are non-negative.*
3. ***Doubly magic**, by definition, when both the :refterm[nucleus]{#stable-nucleus} $\mathcal{N}(Z, N)$ and the atom $\mathcal{A}(Z, N)$ have locally minimal Markov trace $\mathrm{tr}_M$ among neighboring $(Z, N)$.*

The demand-free ${}^3\mathrm{He}$ and the Markov-trace-minimal ${}^4\mathrm{He}$ represent two distinct stability mechanisms: shell closure (zero demand) and action minimization (lowest trace).

## Connection to beta decay

The $e^-$ demand channel in a nucleon normal form records the balance of beta decay. When two normal forms are non-negative in every channel except $e^-$, the one with the less negative $e^-$ coefficient has the smaller demand, so clause 1 prefers it. The single-wrap typed-crossing normal forms of the proton, $L_+ - \tfrac{h}{2}\sigma_0$, and of the neutron, $L_+ - h\sigma_0 - \tfrac{h}{2}\sigma_1 + \tfrac{h^2}{2}$, have $e^-$ coefficient $0$. At single wrap this channel is therefore silent, and the decay of the free neutron is read from the net difference $\mathrm{net}(\mathfrak{n}) < \mathrm{net}(\mathfrak{p})$ instead ([symbolic neutron $Q$-value](#prop:neutron-qvalue-symbolic)).

## Inductive scaling via transfer matrix identities

For nuclei with $A > 4$, the NF computation scales polynomially via inductive Gröbner--Shirshov reduction. The key identity is the transfer matrix factorization: the product of two inter-nucleon crossings reduces via the Hecke relation before the next nucleon is appended. For same-type nucleon pairs:

$$
  C_{pp} \cdot C_{pp} = h_{\mathrm{A}} \cdot C_{pp} + \mathbf{1},
  \qquad
  C_{nn} \cdot C_{nn} = \mathbf{1} - h_{\mathrm{A}} \cdot C_{nn}.
$$

These are instances of the Hecke relation $\sigma_i^2 = h_{\mathrm{A}} \sigma_i + \mathbf{1}$ applied to typed crossings. They ensure that iterated same-type nucleon pairs do not increase the NF complexity beyond linear growth in the number of nucleons.

## Multi-precision $(Z, N)$ grid evaluation

Evaluating the linear program across heavy nuclides requires multiprecision arithmetic (50 decimal digits with 10 guard digits):

- **IEEE 754 binary64 dynamic-range ceiling (`3,558` AME2020 \cite{ame2020} nuclides):** double-precision normal-form coefficients exceed the binary64 exponent bound on $1{,}337 / 3{,}558$ nuclides ($37.6\,\%$) for $A \ge 163$, leaving $0 / 43$ isotopes representable at the magic proton number $Z = 82$ (for example, ${}^{208}\mathrm{Pb}$ reaches $\mathrm{nf}_{\mathrm{net}} \approx -1.2483 \times 10^{499}$, roughly $191$ orders of magnitude beyond binary64).
- **Multi-precision magic-$Z$-dense $(Z, N)$ grid (`4,932` nuclides):** covers $Z \in [0, 92]$, with full $N \in [0, 160]$ scans ($161 / 161$ nuclides solved) at every magic proton shell $Z \in \{2, 8, 20, 28, 50, 82\}$ and $47$ neutron-number points per non-magic $Z$ (including $93 / 93$ nuclides solved at every magic neutron shell $N \in \{2, 8, 20, 28, 50, 82, 126\}$), with zero normal-form overflows across all $4{,}932$ dual solutions.
- **Grid domain:** the synthetic magic-$Z$-dense $(Z, N)$ grid extends to $Z_{\max} = 92$, $N_{\max} = 160$; proton shell $Z = 126$ lies outside the $Z \le 92$ range, while neutron shell $N = 126$ is covered across all $93$ proton numbers.
