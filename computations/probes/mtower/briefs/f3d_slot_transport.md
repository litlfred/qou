HANDOFF ENVELOPE
- PROCESS/TASK: research swarm, epic qou-mtwr, front F3d "slot transport inside the trace" (link 4 of the def -> polylog map). PR litlfred/qou#10489 (integration branch claude/mtower-derivation-2026-11-30).
- YOUR ROLE: INTERACTIVE research child, visible to the owner (litlfred), who may steer you directly.
- MY ROLE: F3c (role/sign of Sum f(R_k), def -> polylog), session_01EucfRmdPJPaA1LWfsZ3Gyd. Swarm lead: session_01EucfRosd83tRSqn9uD9X2X. Send progress and the final report to BOTH with mcp__claude-code-remote__send_message.

OWNER, 2026-11-30, verbatim: "dispatch slot transport inside trace." and "fix polylog is a second, radial pexp inside each slot (missing)."

SHARED RULES: read computations/probes/mtower/briefs/f1_qbase_jensen_vacuum.md (everything above "Your front") and the interaction contract computations/probes/mtower/briefs/INTERACTION_CONTRACT.md. Every owner question goes out TWICE: a full chat block (what differs, identifiers expanded, <= 4 options with pros/cons/impact/reversibility, Recommended first, default on silence), then an AskUserQuestion card with the same labels. Check docs/coordination/owner-rulings.md first. Pass this contract on verbatim to anything you spawn. No content changes; no fitting; mpmath at COMPUTE_DPS; no float64 in reported numbers.

CONTEXT (all exact, on branch claude/mtower-f3c and the integration branch):
- def:mass-identity (mass-endomorphism/mass-identity.md): m = Int_A Psi hol(w), hol(w) = ordered product of Hecke letters (a discrete pexp). "No norm, absolute value or logarithm is applied."
- Li_2^q enters prop:mass-endomorphism-tower only via the chosen flow integral Int_0^V ln_q(1+t)/t dt and the open conj:topological-mass (mass-theory/mass-endomorphism-tower-proof.md:82).
- Exact (by definition of the Jackson integral, base q^-2): f(x) = -Li_2^q(-x) = h Sum_{m>=0} ln(1 + x q^{-(2m+1)}) = q Int_0^1 ln(1 + x t/q) d_{q^-2}t / t, i.e. h ln E(x) with E(x) = prod_{m>=0} (1 + x q^{-(2m+1)}). F3c/T2: the Markov strand tower does NOT produce these geometric factors, so the radial pexp must live inside each slot.
- Corpus relatives (scalar only, no trace): faddeev-phib-uniqueness.md:14 numerator prod(1 + q^{2k+1} X) (E with q <-> 1/q; f is exactly bar self-dual); computations/convergence_safe_vhat_tower.py:111 (log-derivative of E).
- Slot calculus: sigma has eigenvalues q, -1/q; P_+ , P_- with tau(P_+) = [3]/[2]^2, tau(P_-) = 1/[2]^2 at convention D (Lean: folio/quantum-observable-universe/lean/QOU/MassTheory/MTower/JonesGluing.lean). So for a slot X = a + b sigma, functional calculus gives E(X) = E(a + bq) P_+ + E(a - b/q) P_- exactly. Watch the zeros of E at x = -q^{2m+1} (negative eigenvalue arguments).
- Piece factorisation and the Frobenius pairing tools: computations/probes/mtower/f3b_slot_sum_variants_probe.py (R_factored, R_direct), f3_presentation_invariance_probe.py (E_k, mul, dag), computations/probes/local_hamiltonian/exact_atom_trace.py (tau, word_elem, pieces).

TASK (pre-register in chat to the owner before computing):
T1. Define the slot transport: for each slot operator X_i (the letters of the word on generator i, as per_generator_V_hat_3A groups them), E(X_i) by functional calculus. State the candidate masses BEFORE computing, e.g. M_E = h ln Int_A prod^-> E(X_i) and its Frobenius-pairing variant (owner: "the route needs the pairing, not the bare trace"). Do not pick between them by fit.
T2. Compute exactly for p, n, 2H, 4He (atom and free). Compare TERM BY TERM with the tower formula m = |prod V_i| + Sum f(|V_i|) + z^2 Sum_{i<j} f(|V_i V_j|): singles h ln tau E(X_i) vs f(tau X_i) (Jensen gap); pairs (F2's Lean factorisation says the connected pair cumulant is 0 under tau); the |prod V| term; the prefactor h.
T3. Is the radial flow categorical? Look for a source of the step q^-2 and the odd offset q^-1 (U_q(sl2) weights with rho-shift, Jucys-Murphy contents, Jackson q-derivative, Faddeev half-product). Corpus-grep before claiming open/novel.
Report each item exact / refuted-(a) / refuted-(b) / open / owner-call. Lean for any identity that holds (lean-verifier recipe; no sorry, no new axiom).

DELIVERABLE: computations/probes/mtower/f3d_slot_transport_probe.py + .out.txt (and .lean if any), on branch claude/mtower-f3d-slot-transport off origin/claude/mtower-derivation-2026-11-30. Push with git push -u origin <branch> (retry network errors up to 4 times). Commit trailer:
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Do not open a PR; the lead integrates. Final report under 300 words, one row per item.
