---
thread: Test the EM and mass conjectures
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMFqLx1ooDA76B3CjLA4DSLz
state: blocked
updated: 2026-12-11T14:12Z
---
# Test the EM and mass conjectures

## Goal and state
This thread tests five conjectures behind Conditional scorecard rows: Form B α, Form C α, the Seifert Gram Jacobian, the proton Borromean assembly, and baryon-number superselection. All of its work is on main. Results:
- Form B and the pinned Form C are proved mutually exclusive (`formB_formC_exclusive`).
- The QED comparison is proved: the zero mode 2/(3π) equals the QED one-loop β coefficient, and the loop factor H(1) = 1/(4π) is not the two-loop coefficient 1/(2π²).
- The baryon-number conjecture is restated mod 3, and Γ_p = 0 is still proved.
- The muon row now rests on the lepton relation, and the Seifert and Witten α arms are retired backups.
The audit is docs/audits/2026-12-04-em-mass-conjecture-tests.md (§1–6).

## Open PRs and branches
- qou#11377, the four restatements: merged by train (fa9ae275d) and closed.
- qou#11609, the re-run and the QED β comparison: merged.
- No open PRs. The local branches claude/em-mass-conjecture-tests-2026-12-04 and claude/em-qed-beta-comparison-2026-12-04 are both merged, so nothing is left to push.

## Next derivation step
Derive the Form C two-loop coefficient c₂ = (q+q⁻¹)(ζ(3) − Li₃(q⁻²))/(64π²) from the two-loop measure, the connected period κ₂ (see memory alpha-em-two-loop-measure). The current −0.16σ agreement only pins c₂ to ±42 %, so it is not yet a real test. Second lead: why Vol(4₁) appears in the muon relation (conj:muon-lepton-relation) when the muon's own knot is T(2,4).

## Waiting on Carl (cards and taps)
- Card cmsg_01CLiYvjTLE97k3bqmy2GDQMBRXw5FjxpmLnxSK1Rbhzqr, "Drop Form B from the paper and keep it only as a backup in the audit?": OPEN. I recommended the audit backup only. This is the card the thread is blocked on.
- Card cmsg_01CLiYvjTLE97k3bqmy2GDQMAeoB1TdP5K9XCxdgDfu76e, Form C stays the conjecture with Form B as its truncation: tapped Dec 4 16:53Z (the card's id; the tap was recorded as Carl's choice on that card).
- Card cmsg_01CLiYvjTLE97k3bqmy2GDQM6R6uAVX65XoeeijbyBUmGP, muon row moves to the lepton relation and the proton assembly becomes the q₀ calibration: tapped Dec 4 16:53Z.
- Card cmsg_01CLiYvjTLE97k3bqmy2GDQMVDKPYiDFKt2NTBKPt83Smv, retire the Seifert and Witten arms: tapped Dec 4 16:53Z.
- Card cmsg_01CLiYvjTLE97k3bqmy2GDQMCJQVnxLTRBfEH3YvuDtE8o, baryon number mod 3: tapped Dec 4 16:53Z.
- Carl's question in words (msg cmsg_01CLiYvjTLE97k3bqmy2GDQM3VH33LmpXqZ3b2scvYcjZB): does Form B do anything? I answered no; the open card above follows from it.

## Beans
- None created by this thread.

## Notes for the next session
- Memory note: em-mass-conjecture-tests.md.
- Scripts are in docs/audits/em-mass-conjecture-tests-2026-12-04/.
- The Borromean word and its mirror give the same trace, and no positive braid closes to the Borromean rings. Both were sent to the N-table thread for its N9 tension.
- No empirical values appear in any Lean statement.
