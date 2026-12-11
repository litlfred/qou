---
# qou-vayp
$schema: bean/1.0.0
title: 'Unclaimed owner threads from session_01VQDpPcGfQnYtGnKTekPURH: intro fast-pass, observer intent/Out(A), test particles'
status: completed
type: task
created_at: 2026-12-04T17:45:27Z
updated_at: 2026-12-04T23:06:00Z
---

Owner raised these in session_01VQDpPcGfQnYtGnKTekPURH (2026-11-25..27); that session never ran them (child spawns were refused). Knot VC (qou-yvgk, qou-pc7n), dilog/Bloch (qou-eao2) and Lawvere squeeze (qou-rc4t) were taken by other sessions and are NOT in scope here.

1. Introduction fast pass (AI review of the 2026-11-23 build, unverified): (a) Abstract on p.1 empty in the 11-23 build, present 11-19: check for a render regression; (b) q0 calibration wording inconsistent: p.6 says m_mu/m_e is inverted for q0 (CAL-2), p.7 and 0.1.4 say q0 is pinned on m_p/m_e and m_mu/m_e is a prediction, Ch.3 p.72 lists (m_e, m_mu/m_e, Q_beta) as inputs. AGENTS.md two-layer convention decides it (corpus-derived fix); (c) proposals for the owner: shorten the philosophical opening, instantiate pi_V on the Hopf fibre, an exact-computed worked miniature (braid word -> Convention-D trace in Q(q) -> q0), a reader routing table before the ToC.
2. Observer intent: QOU.Intent defines intent as a 1-jet A/m_p^2 with a sign eps. Claimed defects to check: m/m^2 = 0 on a semisimple Hecke fibre (needs R[[h]]); sign too coarse (direction w in W_1); scalar commutator [q1',q2'] = 0; tr_D of commutators vanishes. Lean targets: Goldman-Iwahori involution sigma -> -sigma^-1 is an automorphism of H_n(R,q) and not inner (moves the trivial character q -> -q^-1); on Bring {5,4} (b1=8) locally-inner mod globally-inner automorphisms surject onto H^1(T,R^x) (255 sign classes); flux-threading intent is not a radius<3 cellular automaton. Suspect claims to refute or scope: GNVW index = q+q^-1 on TL_inf; 'trace-preserving outer automorphisms <=> H^1 != 0'.
3. Test particles: assess Souriau ker(d theta) evolution space -> MPD equations, Majid-Simao quantum jet bundles (2023; 3rd-order jets force braid relations; C(S_3) example), Caianiello maximal acceleration. Verify references exist, ingest if useful, short verdict table.
Source text: the owner's chat gist is on litlfred/qou-private branch claude/clever-mccarthy-hngte7, commit b0e7978ce, uploads/discussions/2026-11-25-owner-gist-binding-photon-dec.md (not merged to qou-private main; merge or drop per owner). The intent/intro/test-particle discussions themselves exist only in that session's chat.

2026-12-04 (thread "Fix repo hygiene beans from watch batch 1"): Item 2 (Intent defects) and item 3 (test particles) were already done on main: docs/audits/2026-11-27-observer-intent-outer-automorphisms.md, QOU/Core/HeckeGoldmanIwahori.lean, QOU/Core/IntentHolonomy.lean, def:observation now an intent (w_p, delta q_p) with w_p in h W_1, Intent.lean imported by QOU.lean. Item 1: owner card 18:21Z 'Fix q0 wording, draft the rest'. Intro already reads the proton pin; two Physical Observations sentences fixed in PR #11440. Abstract source non-empty. Structural proposals on a second card. Not touched: def:three-calibration-discipline still defines ideal CAL-2 via m_mu/m_e (core definition, owner's own call).
PR #11440 (q0 wording) merged 2026-12-04. Second card: owner chose 'Worked miniature only', drafted as PR #11446 (Hopf link from braid word to number; braid figure generated from the word, per owner 'need figure of braids'). Held for owner review. Close when #11446 merges.
PR #11446 merged 2026-12-04 23:05Z on the owner's 'Merge'. Closed. Still owner-only, not done here: def:three-calibration-discipline (ideal CAL-2 via m_mu/m_e).
