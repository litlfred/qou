# Preregistration: the one-sided weak-vertex factor on Q, derivation attempt (written before the run)

Scope (a). Coordinator relay 2026-12-06 14:05Z (owner: "keep pushing on the lead factor, see what you can derive"). Parent: PR 12419 and `neutron_chiral_g2_q_corrections` (lead flag 1/(1+2o), +0.35 %, no derivation).

## Literature and corpus first
`OneSidedWeakVertex` / `WeakVertexLeftProjector` (Lean, `QOU.Confinement.*`, `weak_left`): the left vertex acts as eigenvalue q^-1, the right as q, and `W - s = -h P_L`. The symmetric reference vertex weight is the average [2]/2. Hence per vertex, with o = h/[2] = tanh(ln q): W_L/(avg) = 1 - o, W_R/(avg) = 1 + o, and (1+o)/(1-o) = q^2 (exact). No outside source fixes how a one-sided vertex enters a Q-value; the sqrt(5) and weak-chirality audits record none. Framework named before computing: the scored Q uses the symmetric vertex weight; a one-sided reading replaces it at each weak vertex of the decay (the quark vertex d -> u W and the lepton vertex W -> e nu), k = 1 or 2 vertices.

## Candidates (fixed now)
Per-vertex multipliers (1-o)^k, (1+o)^-k, (1+o)^k, (1-o)^-k for k = 1, 2 (8 forms), plus the lead 1/(1+2o) carried from the earlier probe. Note 1/(1+2o) is the first-order form of (1+o)^-2 = 1/(1+2o+o^2): they differ by the o^2 term (about 1 %), so only (1+o)^-2 has a stated framework.
Target F_req = 0.824947. Hit within 1 %. Null from the span of the 9 candidates. Notable if hits exceed twice the null AND the hit is a framework form (not the lead).
Report, for the best framework form: Q, m_n, ppm of m_n and %, against the two current cells (+177 ppm scored per-state; -486 ppm Markov).
