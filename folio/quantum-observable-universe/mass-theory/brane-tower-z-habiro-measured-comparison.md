**Measured comparison.** The level-selection claim of the [brane-tower conjecture](#conj:brane-tower-z-habiro) is tested against the measured binding energies of the light isotopes, AME 2020 \cite{ame2020}: $B(\mathrm{D}) = 2.224566$ MeV, $B(\mathrm{T}) = 8.481798$ MeV and $B({}^3\mathrm{He}) = 7.71806$ MeV. These are inputs, not results. The target is a rule closing all three to within about $5\%$ without per-atom retuning; the probes below use a looser $10\%$ threshold, to stay robust against rounding in the witness arithmetic.

**Uniform-depth sweep.** A uniform-depth numerical evaluation sweeping $k \in \{1, 2, 3, 4, 5, 6, 8, 10\}$ across $\{D, T, {}^3\mathrm{He}\}$ shows:
1. The absolute formula overshoots at every uniform $k$.
2. The subtractive form has a sign-flip at $k = 2$.
3. ${}^3\mathrm{He}$ overshoots at every $k \geq 2$ in subtractive form.

**The six probed families.** Each row gives the worst-atom relative error of the best candidate in the family. Every one exceeds the $10\%$ threshold, so each meets the hypothesis of the symbolic refutation in the conjecture's formal statement (one isotope missed at every admissible level).

| family | worst-atom error | witness |
|---|---|---|
| scalar, uniform depth (best $k = 2$, subtractive form) | $+134\%$ (${}^3$He) | `probe-phiq-uniform-k` |
| scalar, $n_\star = \ell n_0 + k$ at $(14, 27, 20)$ | $+1.18 \times 10^6\,\%$ (${}^3$He) | `probe-phiq-n-star-rule` |
| operator-valued, per eigenvalue (best $k = 1$) | $64.75\%$ (T) | `probe-phiq-operator-valued` |
| multiplicity-refined and Type-B-folded depth (best rule R2) | $55.97\%$ (${}^3$He) | `probe-phiq-multiplicity-refined` |
| pair-knot, product volume | $1056.9\%$ (T) | `probe-phiq-pair-knot-magic-shell` |
| pair-knot, Markov-trace volume | $996.6\%$ (T) | `probe-phiq-pair-knot-markov-trace` |

Per atom, some families do close individually: the per-eigenvalue operator form gives $-6.87\%$ for D at $k = 1$ and $-8.00\%$ for T at $k = 2$, and the product-volume pair-knot form gives $-19.43\%$ for ${}^4$He. No uniform choice closes ${}^3$He. At tritium the best per-eigenvalue value $B_{\mathrm{op}} = 2.9896$ MeV ($k = 1$) misses the AME value by $5.49$ MeV, against a $10\%$ threshold of $0.848$ MeV. Until 2026-12-11 these errors were Lean definitions compared with the threshold by `norm_num`; the Lean now states only the symbolic refutation, and the numbers are recorded here.
