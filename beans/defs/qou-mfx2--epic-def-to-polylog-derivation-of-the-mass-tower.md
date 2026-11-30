---
# qou-mfx2
title: 'EPIC: def → polylog derivation of the mass tower (links 1–4, sign, conjugation invariance)'
status: in-progress
type: epic
priority: critical
parent: qou-mfx1
created_at: 2026-11-30T12:45:00Z
updated_at: 2026-11-30T12:45:00Z
---

Gap, recorded 2026-11-30 (owner: "Record the gap as open and keep production on S"): Li₂^q is NOT derived from def:mass-identity. The proof of prop:mass-endomorphism-tower inserts it through conj:topological-mass plus a chosen abelian flow integral. F1 proved −Li₂^q(−x) = h·ln∏_m(1 + xq^{−(2m+1)}) (Lean QDilogCoeffHasSum.lean): h × log of a q-exponential.

Links of the def → polylog map, with their owners (owner rulings 2026-11-30):
1. E_k / piece locality / Stokes as face gluing, in Lean: F3e session_01EucfRqeUQamJsRUYEnW6HJ (brief f3e_lean_links12.md on claude/mtower-f3c).
2. The route needs the Frobenius pairing, not the bare trace: F3c session_01EucfRmdPJPaA1LWfsZ3Gyd.
3. The log chart M = h·ln Z, derived from the pairing: F3c.
4. The polylog as a second, radial pexp inside each slot (the slot transport inside the trace): F3d session_01EucfRoxhD4Ty2guET2pSZW (brief f3d_slot_transport.md).
Also:
- The sign/orientation of Σf(R_k): under the current orientation B_der = −Σ_bonds g(R_bond) < 0 (F1). Exploring g(1/R): F3c.
- Conjugation invariance (full Markov): F6b session_01EucfRnpdm1iB57ReL7upht. The interim alternative is (c), F_c = Σ[D(R_k/[4]) − D(q³)].
- Pair term: owner "Record, wait F6". F2b session_01EucfRnegiSH2V7QWZnkPTc holds.
Production stays on S until the owner rules on a card.
