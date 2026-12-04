**Conjecture.** Baryon number is conserved modulo the number of generations $N_g = 3$ on every channel into which the proton can decay, and the proton is the lowest state with $B \equiv 1 \pmod 3$.

Under the conjecture no allowed channel lies below the proton, so its open-channel width is $\Gamma_p = 0$ (`no_open_channel_mod`, `proton_width_zero_mod`). The Pusz–Woronowicz passivity of a ground state is proved for any ordered spectrum; that the proton's decay channels keep $B$ modulo $3$, with the proton at the bottom of its residue class, is the hypothesis.

Exact conservation of $B$ is not assumed. In the Standard Model it fails: the electroweak anomaly allows transitions with $\Delta B = \Delta L = N_g$ ('t Hooft 1976), so only $B$ modulo $N_g$ is exact. Restated in this weaker form by the owner, 2026-12-04. The other states with $B \equiv 1 \pmod 3$ have $B = -2$ or $B = 4$ so they carry at least two baryons or antibaryons.

Lean: class `BaryonNumberModSuperselection` in [`BaryonNumberSuperselection.lean`](../lean/QOU/StandardModel/BaryonNumberSuperselection.lean), with modulus $n = 3$.
