---
# qou-xst2
$schema: bean/1.0.0
title: 'GAP: on any number of strands the least nontrivial linking-free words are the four Borromean words (Lean)'
status: todo
type: task
priority: normal
created_at: 2026-12-28T17:27:40Z
updated_at: 2026-12-28T17:27:40Z
parent: qou-xst1
---

thm:borromean-word-minimal is a finite check on three strands. Claim for every number of strands: a freely reduced word with at most six letters that is pure, has all linking numbers 0 and is not the trivial braid is (σ_i σ_{i+1}^-1)^3, (σ_{i+1}^-1 σ_i)^3, or one of these with all signs changed.

Argued by hand with an exact computation (Artin action on the free group), not in Lean. A generator that occurs once moves a strand across its gap and never back, so in a pure word each generator occurs at least twice, and six letters use at most three. If they are not one run of neighbours the word splits into commuting blocks with fewer than six letters, each trivial. Three generators, six letters: 16 words, all trivial. Two generators: 12 trivial, 4 not. Fewer than six letters: none.

Lean needs: the once-occurring generator lemma for the permutation, the reduction to a run of at most three generators, and the finite check on four strands (freeness of the Artin action is on main). Script and draft: project folder stokes-from-pairing-2026-12-28 (least_words.py). Session: https://claude.ai/code/session_01Qmmkt9N9Bu2RNHT9SDKNCW
