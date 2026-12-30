---
# qou-rat8
$schema: bean/1.0.0
title: 'Rational associator tower: explicit even forms + APŠ natural denominators'
status: in-progress
type: feature
priority: normal
created_at: 2026-12-05T00:40:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-dk7p
---

Carl (Dec 4 2026, 6:46 PM ET): "And the rational tower forms". Source: braided-literature-gaps survey item (Alekseev–Podkopaeva–Ševera, arXiv:1002.2331).

Done in PR #11660: exact even rational associator through degree 8 (pentagon, hexagon, inversion exact mod degree 9); denominators attain APŠ D(n) in degrees 2, 4, 8 (degree 6: D(6)/2); Lean NaturalDenominators(+Link): D(n), b_p, D(m)D(n) | D(m+n), Phi_2..Phi_8 natural, phi5Poly = 1+Phi_2+Phi_4, NaturalAssociatorsAPS named hypothesis with level-5 instance.

Next:
1. Lean certificate: AssocU4 9 (expHalfTrunc 9) Phi_8 (normal-form evaluator in U(t_4), not `module`). Makes GeneralStep's d = 6, 7, 8 steps unconditional.
2. Degrees 10, 12 by the same solver (hours); check whether even + natural stay compatible.
3. Not removed: the archimedean step (APŠ uses GT_p surjectivity via KZ).

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22T16:46:26Z ("Complete the Standard Model and isotope results", round-5 lane F5)
Claimed. Working on step 1, the degree-8 Lean certificate.

## 2026-12-22T16:47:02Z ("Complete the Standard Model and isotope results", round-5 lane F5)
**Missing before this can close:** the pentagon, hexagon, inversion and group-likeness in Lean in degrees 7 and 8; degree 6 has only the pentagon, in a harness outside the library.

## 2026-12-22T17:51:02Z ("Complete the Standard Model and isotope results", round-5 lane F5)
Step 1 done, one degree further than asked, on branch claude/project-thread-khtbm3 at 37e49cf3df (owner card open, not on main). `KZLevelTen.lean`: `assocU4_ten` and `GL_ten`, a group-like rational associator modulo words of length 10 (degrees 7 and 8 checked, degree 9 free because the series is even). Every test is evaluated by the Lean kernel through the word-trie evaluator `WordTrie.lean` / `TrieAssociator.lean`; no native_decide. Consequences: the lifting step holds for 3 <= d <= 9 (`steps_expHalfTrunc_le_nine`), KZAssociatorExists reduces to N >= 11, and TowerBase holds for n <= 9.
**Missing before this can close:** the lifting step at degrees d >= 10. The same evaluator needs about 70 s and 5 GB at degree 8, so degree 10 needs a cheaper test, and the general step needs the theorem, not a computation.

## 2026-12-22T18:04:15Z ("Complete the Standard Model and isotope results", round-5 lane F5)
Pushed to PR #17456 at 61448cba64 (owner tapped "Add to the open PR", 2026-12-22T18:03Z). Merging waits on its own card.

## 2026-12-22T19:40:29Z ("Complete the Standard Model and isotope results", round-5 lane F5)
PR #17456 merged 2026-12-22 (eight Lean results). What this item still needs is unchanged from the previous note.

**2026-12-23, PR #18138 (issue #18137).** The lifting statements for `exp(x/2)` at every level, with no hypothesis, are in it (`RationalAssociator/AllLevels.lean`). Not yet on main: it merges after the Kohno B, C, D branch `claude/kohno-bcd-7rv0kw`. Session: https://claude.ai/code/session_01Qmmkt5a1xDRYx8MVsKzHEq

**2026-12-23, PR #18138 merged** (12:19Z, merge commit `5844ef16e2`). On main now. The lifting step at degrees d >= 10 for `exp(x/2)`, listed as missing on 2026-12-22, is covered by the theorem in `AllLevels.lean`. Session: https://claude.ai/code/session_01Qmmkt5a1xDRYx8MVsKzHEq

**2026-12-23, PR #18343 merged** (15:28Z, merge commit `de4b3c844b`, issue #18340). The rational-associator files no longer assume an integral domain: their results hold over any commutative ℚ-algebra (nontrivial where a theorem descends to ℚ), and descent has a version over any commutative ring with a retraction (`Descent.lean`, `exists_of_baseChange_of_retraction`). Session: https://claude.ai/code/session_01Qmmkt5a1xDRYx8MVsKzHEq

## 2026-12-29 tracker hygiene (qou-w3yy)
Re-pointed `parent` from feature `qou-3fdg` to nearest legal epic ancestor `qou-dk7p` (`feature` requires an `epic` or `milestone` parent).
