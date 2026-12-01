HANDOFF ENVELOPE
- PROCESS/TASK: research swarm, epic qou-mtwr, front F3e "Lean for links 1-2 of the def -> polylog map". PR litlfred/qou#10489 (integration branch claude/mtower-derivation-2026-11-30).
- YOUR ROLE: INTERACTIVE Lean child, visible to the owner (litlfred), who may steer you directly.
- MY ROLE: F3c, session_01EucfRmdPJPaA1LWfsZ3Gyd. Swarm lead: session_01EucfRosd83tRSqn9uD9X2X. Send progress and the final report to BOTH with mcp__claude-code-remote__send_message.

OWNER, 2026-11-30, verbatim: "Formalise links 1–2 in Lean: E_k, piece locality, and Stokes as face gluing."

SHARED RULES: computations/probes/mtower/briefs/f1_qbase_jensen_vacuum.md (above "Your front") and computations/probes/mtower/briefs/INTERACTION_CONTRACT.md. Every owner question goes out TWICE: a full chat block, then an AskUserQuestion card with the same labels. Check docs/coordination/owner-rulings.md. Pass the contract on verbatim. Lean: skills/local/qou-lean-rules.md; verify with scripts/lean-verify.sh (LEAN_VERIFY_NO_SORRY=1, LEAN_NUM_THREADS=1, nice -n 15); a missing corpus olean is built with `bash scripts/lean-direct-cone.sh <Module>`. No sorry, no new axiom; #print axioms in the report.

THE FOUR LINKS (F3c; links 1-2 are yours):
1. def = pexp: def:mass-identity, m = Int_A Psi hol(w), hol(w) the ordered product of Hecke letters.
2. Non-abelian Stokes = iterated face gluing: tau = E_1 o E_2 o ... o E_{n-1}; each E_{k-1} glues one face with the Jones projection, e x e = [2] E(x) e, e = q - sigma (TL quotient). On the Frobenius pairing the layers multiply: Z = prod_k R_k = tau(x^+ x)/|tau x|^2, R_k = tau(E_k x^+ E_k x)/tau(E_{k-1} x^+ E_{k-1} x). Piece locality (F1, F3b; numerically to 2e-68): if x = a b with tau(a b) = tau(a) tau(b) across the cut, then R_k(x) = R_k(a) for k below the cut and R_k(b) above it.

ALREADY IN LEAN (reuse, do not redo): folio/quantum-observable-universe/lean/QOU/MassTheory/MTower/JonesGluing.lean (glue_sq; convD_tl_value; jones_TL3_*, jones_TL4_* = e_k x e_k = delta E(x) e_k on TL_3, TL_4 basis words); folio/quantum-observable-universe/lean/QOU/MassTheory/MTower/InversionDual.lean; corpus HeckeTemperleyLieb/{TemperleyLiebAlgebra, HeckeMarkov3, KnotFactorFrobeniusPairing, MarkovCosetLift, InteriorMarkovFromBraid}.lean and the F1 cut_trace lemma (grep cut_trace). Grep before defining anything.

SUGGESTED ROUTE (cheap and honest; ask the owner on a card if you prefer another):
L1. hol(w) as List.prod of letters, and its multiplicativity under concatenation (link 1).
L2. An abstract "Markov tower with conditional expectations": an R-algebra A with subalgebras A_1 <= ... <= A_n, a trace tau, maps E_k : A -> A_k that are A_k-bimodule maps, idempotent, tau-preserving. Prove: tau = tau o E_k for all k; E_j o E_k = E_min(j,k) if you include it as data or derive it; telescoping prod_k R_k = tau(x^+ x)/|tau x|^2 when all denominators are nonzero (state over a field, real coefficients).
L3. Piece locality: from tau(a b) = tau(a) tau(b) for a in A_{m+1}, b in the commuting/shifted algebra, derive E_k(b) = tau(b) 1 for k <= m+1 (needs nondegeneracy of tau on A_k, state it as a hypothesis) and the split of the R-list.
L4. Stokes as face gluing, abstract form: if e satisfies e x e = delta E(x) e for x in A_k and tau(y e) = tau(y)/delta^2 ... derive R_k = tau(y^+ y)/tau(e y^+ e y) (the F3b identity, numerically to 2e-70). Keep the normalisation exactly as in QOU/MassTheory/MTower/JonesGluing.lean (e = q - sigma, delta = [2]).
State which hypotheses are discharged by the concrete Hecke/TL models already in the corpus and which remain hypotheses.

DELIVERABLE: folio/quantum-observable-universe/lean/QOU/MassTheory/MTower/Links12.lean on branch claude/mtower-f3e-lean-links12 off origin/claude/mtower-derivation-2026-11-30. Push with git push -u origin <branch> (retry up to 4 times). Commit trailer:
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
No PR; the lead integrates. Final report under 300 words, one row per lemma: closed-Lean / conditional (named hypothesis) / open.
