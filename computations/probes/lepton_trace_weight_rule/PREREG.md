# PREREG: one lepton mass rule with a trace weight (2026-12-15, written before any run)

Owner card 2026-12-15, "Record the tau bound, then search": "Lean the bound (volume at most 4
tetrahedra, so m_tau/m_e at most 414) as a negative, then preregister a search for a rule with a
trace weight like F_Bor." Owner, same day: "can we write that rule in terms of cap/cup/vacuum ring?"

## Why a new rule is needed (proved, no run)
prop:lepton-connector-monodromy (Lean TauConnectorMonodromy.lean): the muon and tau connectors
x e^-1 are conjugate to sigma0^(n-3) sigma1^-1 (n = 4, 6), images RL and R^3L, two and four
layered tetrahedra. `tau_le_two_mu`: the volume rule hbar^2 m_x = m_e Vol(x e^-1) for both leptons
forces m_tau <= 2 m_mu at every q. So no volume-only rule covers the tau.

## The search space (fixed now; nothing is added after the run)
Every candidate is a vacuum-ring scalar of the connector c_x = x e^-1 (x = mu, tau), written with
the loop d = -(q + q^-1) (prop:lepton-mass-rule-loop-form), times the same q-power and step factor
for both leptons:

  m_x / m_e = W(c_x; q) * q / (-(d + 2))          [ = W / hbar_q^2 ]

with W one of, for the closure of c_x (and, as a second column, of the word x itself):
  W1 = |tr_M|, the normalised Markov trace of the Hecke algebra H_3(q) (corpus convention D, the
       same trace as F_Bor), times [3]_q!/q^3, exactly as F_Bor is built;
  W2 = |J|, the Jones polynomial of the closure at t = q (Kauffman bracket from cup/cap, writhe
       normalised);
  W3 = |tr rho_q(c_x)|, the trace of the reduced Burau image at t = q (the q-deformation of the
       SL2 trace used in the monodromy proof);
  W4 = Vol(c_x) only (the volume rule, as control; expected to fail for tau by tau_le_two_mu).
No coefficient, exponent or index is tuned. The electron is the reference (m_e).

## The q to use
q0 from the proton pin as in constants.q_at (production convention D). As noted in
conj:muon-lepton-relation, re-pinning q0 with a new muon carrier moves q0; so each candidate is
evaluated twice: (a) at the production q0, (b) at the q0 solved from the proton law with that
candidate's muon value as carrier. Both are reported.

## Pass criteria (fixed now)
A candidate passes if, at the same q0 and with no per-lepton choice, it gives m_mu/m_e and
m_tau/m_e both within 1 % of PDG/CODATA, and the q-free ratio m_tau/m_mu within 1 %. A pass is at
most Selected (the family was chosen by the agent, not derived); a fail rules the candidate out.
All four candidates and both columns are reported, pass or fail.

## Method
Exact arithmetic only (sympy: Hecke/Markov traces and Jones polynomials as Laurent polynomials in
q, roots isolated with real_roots), evalf only at the end. Empirical inputs (CODATA 2022 m_mu/m_e,
r_pe; PDG m_tau) sit in one labelled input table and enter only the final comparison, never a
proof. Output to probe.out.txt; verdict to docs/audits/2026-12-15-tau-connector-bound.md.
