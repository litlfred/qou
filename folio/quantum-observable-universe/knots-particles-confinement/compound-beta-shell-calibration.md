*Let $E_0^{(2)} = \mathfrak{Q}_\beta$ be the free-neutron β-decay Q-value, the CAL-2 proxy, kept as a symbol. A β-decay $(Z, N) \to (Z+1, N-1)$ preserves $A$, so the shell it can cross is a :refterm[proton]{#categorical-proton} or :refterm[neutron]{#categorical-neutron} shell: let it cross a magic number, either $Z < Z_{\mathrm{magic}} \le Z+1$ or $N-1 < N_{\mathrm{magic}} \le N$, with magic numbers in $\{2, 8, 20, 28, 50, 82, 126\}$. Assume the parent contains $\sigma_{\mathrm{shell}}$ and the daughter contains a different shell operator or a cross-shell transition. Then the Q-value of the magic-crossing decay is:*

$$
  \mathfrak{Q}_\beta(\text{magic-crossing})
  \;=\;
  E_0^{(2)} \cdot
  \Bigl(
    \bigl|\mathrm{tr}_M^{\mathrm{parent}}\bigr|
    \;-\;
    \bigl|\mathrm{tr}_M^{\mathrm{daughter}}\bigr|
    \;-\;
    \bigl|\mathrm{tr}_M^{\mathrm{e^- + \bar\nu}}\bigr|
  \Bigr).
$$

*Equivalently, the shell-binding target $y_{\mathrm{target}}(A_{\mathrm{magic}})$ correlates to the cumulative β-decay chain reaching the magic anchor via the categorical trace. To formalize the full binding scale, one combines multiple β-decay Q-values along the isobar chain through the magic anchor.*

**Scope.** The single magic-crossing Q-value identity above rests on the categorical trace. The compound-chain extension — combining Q-values along the isobar chain to isolate a shell-binding target — is exploratory: it subtracts model-predicted non-magic Q-values (a circular step) and carries an unresolved unit mismatch. It is therefore not a fit-free calibration and does not enter any shell-binding derivation.

**Bookkeeping.** The identity is energy bookkeeping. The Q-value of a decay is the
mass of the parent minus the masses of everything it decays into, and in this
reading each of those masses is the unit $E_0^{(2)}$ times the absolute value
of a Markov trace. Substituting the second fact into the first gives the
formula. Nothing in the argument uses the shell structure.

By definition of the Q-value of $(Z, N) \to (Z+1, N-1) + e^- + \bar\nu$,
$$
  \mathfrak{Q}_\beta = M_{\mathrm{parent}} - M_{\mathrm{daughter}} - M_{e^- + \bar\nu}.
$$
The proposition reads each mass as
$M_X = E_0^{(2)}\,\lvert\mathrm{tr}_M^{X}\rvert$, with one common unit
$E_0^{(2)}$, kept as a symbol. Substituting and collecting the common factor
gives
$$
  \mathfrak{Q}_\beta = E_0^{(2)}\Bigl(\lvert\mathrm{tr}_M^{\mathrm{parent}}\rvert
  - \lvert\mathrm{tr}_M^{\mathrm{daughter}}\rvert
  - \lvert\mathrm{tr}_M^{e^- + \bar\nu}\rvert\Bigr).
$$

What the identity rests on: the reading $M_X = E_0^{(2)}\lvert\mathrm{tr}_M^X\rvert$
is the proposition's own hypothesis. It is not derived here, and it differs
from [the mass identity](#def:mass-identity), which takes no absolute value.
The hypotheses that the decay crosses a magic number, and that parent and
daughter carry different shell operators, are not used: the identity holds for
every β-decay under the same reading. The compound-chain extension described
after the statement is not part of the proposition and is not proved.
