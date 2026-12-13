# N43: the Lorentz channel of the well reduces the factor 2, it does not derive it (2026-12-13)

Thread "Derive N43 spin-orbit normalisation". Scope (a). Nothing wired, no model number changed, no measured
value enters any statement. Preregistration (pushed before the run, commit 07dd87938):
[`computations/probes/n43_lorentz_channel/PREREGISTRATION.md`](../../computations/probes/n43_lorentz_channel/PREREGISTRATION.md).
Probe and witness in the same directory (exact sympy). Lean:
[`QOU/MassTheory/SpinOrbitLorentzChannel.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/SpinOrbitLorentzChannel.lean).

## The question
N43 (register row "Nuclear shell and bond") leaves three clauses open: (b) raw $q^{-2}(q-1)$ against kinetic
$q-1$, (c) a shared radial length between the Reeb term and the well, (d) the Thomas reduction. The corpus
premise $(q_0-1)/2$ is half the two-field value $\kappa = q-1$, and earlier tests found no forcing argument for
the 1/2: not the Thomas half (it lives in the vector coupling, audit 2026-12-05-thomas-half-test), not an
orientation average (PRs 12210, 12215, 12216), not a trace weight (audit 2026-12-05-n43-factor-half-derivation).
This pass asks the one mechanism in the literature that produces an exact factor 2 in a spin-orbit strength:
the Lorentz character of the well.

## Literature first
Ginocchio, arXiv nucl-th/9710019 (read): for $H = \alpha\cdot p + \beta(m+V_S) + V_V$ the upper component obeys
$\sigma\cdot p\,(E+m+V_S-V_V)^{-1}\sigma\cdot p + V_V + V_S$, so the well enters the spin-orbit term only through
$V_V - V_S$. Spin symmetry (no $l\cdot s$) at $V_S = V_V$, pseudospin symmetry at $V_S = -V_V$. Serot and Walecka
(held as `serot-walecka1986`) give nuclear mean fields with $V_S \approx -V_V$; this is the textbook reason the
relativistic spin-orbit is about twice the Thomas (vector-only) value.

## Result (all four preregistered claims hold, exact)
Harmonic scalar $S = s r^2/2$, vector $V = k r^2/2$, tensor (Reeb, Dirac-oscillator) coupling $f$; $\sigma\cdot L$
coefficient $c$ of the upper component, from two exact $l=1$ eigenstates.

| claim | statement | outcome |
|---|---|---|
| P1 | $c$ depends on $(s,k)$ only through $k-s$ (exact) | holds |
| P2 | scalar only $=$ vector only at $k=-s$ (exact) | holds: $c_S = -4s/(4m+2\epsilon+s r^2)^2$ |
| P3 | balanced $s=-k$ $=$ vector only at $2k$ (exact); leading factor 2 | holds: $k/(2m^2)$ against $k/(4m^2)$ |
| P4 | leading $c = -f + (k-s)/(4m^2)$; the $-f$ piece is channel-blind | holds |

Lean (generic ring, sorry-free): `reebLift_sq` gives $(aD+M\Gamma)^2 = a^2D^2 + a[D,M]\Gamma + M^2$ for an even
Reeb lift $M$, and `reebLift_sq_of_comm` shows a constant lift has no cross term (no $l\cdot s$ source). The
channel arithmetic `wellLS_balanced_eq_two_mul_iff` states: the well value is twice the vector-only value iff
$s=-k$. `raw_cross_weight`, `kinetic_cross_weight`: clause (b)'s two numbers are the cross weight before and after
dividing the square by its kinetic weight $q^{-2}$; `kinetic_ne_two_mul_raw`: they are never a factor 2 apart
unless $q^2 = 2$.

## Verdict
* **Reduction.** If the spin-orbit is carried by the well, an exact factor 2 between two readings is the same
  statement as channel balance $V_S' = -V_V'$. So N43's 1/2 is equivalent to "the reference value $\kappa = q-1$
  is a balanced-channel value, the physical one single-channel" (or the reverse), and to nothing finer.
* **Not a derivation.** The Reeb (tensor) term that sets $\kappa$ is channel-blind at leading order (P4), so its
  own Lorentz structure cannot give the 1/2. The corpus operator $\mathcal D = q^{-1}\nabla + \hbar_q\iota_\xi\nabla$
  on its spinor module has a $\Gamma$-type (mass) Reeb term and no identity-coupled term, so it does not fix the
  balance. The factor stays a choice; it is now a named physical choice (Lorentz split of the well) rather than
  a bare number.
* **Clause (b).** The raw and kinetic readings differ by $q^{-2}$, never by 2; the 1/2 is independent of (b).
* **Clause (c).** `reebLift_sq_of_comm`: with a constant Reeb lift the cross term is zero, so the spin-orbit needs
  a radial profile of the lift. Clause (c) (shared radial scale) is therefore load-bearing, not a convention.

## Caveats
Scope (a). Harmonic potentials, leading orders in $1/m$. At order $1/m$ the tensor coefficient is rescaled by
$1 + (k-s)r^2/(4m) - \epsilon/(2m) + \dots$, which also depends on $k-s$; that is an energy correction, not an
overall factor 2. Identifying the corpus $\Gamma$ (chirality on $S^2_q$) with the Dirac $\beta$ (scalar channel)
is a Reading. The corpus premise parameters were not mapped to $f$, $k$, $s$.

## Register edit proposed
N43 stays counted. Add to its statement: "The factor 1/2 between the premise and $\kappa = q-1$ is, in the Dirac
reduction, equivalent to the Lorentz split of the well (balanced $V_S = -V_V$ versus one channel); the corpus
operator does not fix that split. Clause (b) differs by $q^{-2}$, never 2." Sent to "Close the N-table choices".

## The weight 1/[2] (owner question 2026-12-13 19:08Z: "does 1/[2] work? derivable?")
Preregistration (pushed before the work): `computations/probes/n43_qdim_half/PREREGISTRATION.md`.
Value: $1/[2]_q = 1/(q+q^{-1}) = 0.497290546$ at $q_0$, 0.54 % below 1/2; $\kappa = (q-1)/[2] = 0.0546913$ against the
premise 0.0549893. It tends to 1/2 as $q \to 1$. Not chosen by any comparison.

* **R1, doublet average** (divide by the quantum dimension $[2]$ of the spin-1/2 doublet): fails as a derivation for the
  same reason as the classical 1/2; it needs an equal weight per state, which the projector algebra does not supply (PR 12216).
* **R2, framed curl factor**: derived identity (Lean `QOU/MassTheory/SpinOrbitFramedCurlWeight.lean`, sorry-free,
  axioms propext, Quot.sound). With the corpus two-row fibre value $z\,[2] = q^2$ (FramedTraceReading), the framed
  curl factor at $N = 2$ is exactly $1/[2]$ for both signs: $(q^{-2}z)[2] = 1$, $(q^{2}(z-h))[2] = 1$
  (`framed_pos_curl_weight`, `framed_neg_curl_weight`, `framed_curl_weight_sign_blind`). So $1/[2]$ is a corpus
  object, the writhe-blind framed curl factor on the spin doublet, and $\kappa\,[2] = q-1$ is the q-analogue of the
  premise $\kappa\cdot 2 = q-1$ (`kappa_qdim`).
* **Not derived:** that the N43 spin-orbit weight equals that curl factor. This link is a Reading. It is the
  natural one (spin-orbit is the twist of the spin ribbon, PR 11272), but nothing in the corpus forces it.

Verdict: 1/[2] is a named candidate with a corpus meaning, $w = q^{-2}z_D$ on the two-row fibre; scope (a), N43 stays counted.
