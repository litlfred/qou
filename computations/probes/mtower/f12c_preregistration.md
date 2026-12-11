# F12c pre-registration — colour measure (O2) and MeV multiplier (O7)

Written 2026-11-30, before any computation. Lead task (owner, ~22:50Z: *"go on research
and compute upgrades/chagnes"*; *"keep researcing even though adopted... it is
provisiional"*). Provisional formula under test: M(W) = Σ_k τ(P_k)·f(1/R̂_k(W)).

Rules: derived only; no fitting; AME/CODATA never used to choose anything. Outcomes are
reported whatever they are.

## O2 — is the colour measure Σ_k τ(P_k)(·) forced?

Fixed definitions: TL/Hecke tower at real q > 1, δ = [2] = q + q⁻¹, normalised Markov
trace τ(1) = 1; P_k the Jones–Wenzl projector on k strands; τ(P_k) = [k+1]/[2]^k.

Tests, with their decision rules fixed now:

- T1 (candidate i, finite level). Does τ restricted to TL_n decompose as
  Σ_k τ(P_k)·(normalised sector state)? Decide by the exact level-n weights
  b(n,k)[k+1]/[2]^n. If they differ from τ(P_k) at any n, the identity is REFUTED.
- T2 (candidate i, infinite tower). Does τ decompose nontrivially into extremal
  traces? If τ is extremal (its GNS completion is a factor), no nontrivial
  decomposition exists: REFUTED as a sector decomposition. Literature claim, cited
  and not proved here.
- T3 (path measure). Compute the probability law on Bratteli paths that τ induces.
  If τ(P_k) or the normalised T weights [k+1]/[2]^{k+2} equal an exact event
  probability of that law, record the identity in Lean. That gives an
  INTERPRETATION, which is weaker than FORCED.
- T4 (candidates ii and iii). Literature: Jones 1983, Wenzl 1988, Goodman–de la
  Harpe–Jones. Is there a theorem fixing a sum over k? Library first, then
  export.arxiv.org.

The verdict is one of forced / not forced / refuted. "Forced" needs a theorem that
the mass functional must be an expectation under that law. An identity alone is
not enough.

## O7 — the MeV scale

Report only; no calibration change. Test whether the binding multiplier
E_0 = Q_β(n) used in `binding_3A_tower` equals a derived expression:
(a) the CAL-1 unit m_e; (b) the derived E_0 = m_e/(q₀(q₀−1));
(c) Form A m_e|q₀²−2q₀−1|(q₀+1)/(2q₀³) = |h(h−2)/2|·m_e/(q₀(q₀−1));
(d) the z_D-ruled cell. The tower prefactor is h = 1/qdim M(−1).
Verdict: derived relation (exact identity) / cross-check (numerical only) /
separate choice.
