---
thread: m_K/m_π (3,4) pair derivation
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMRppQsMQF3c1Awu33wrkmM7
state: working
updated: 2026-12-11T14:15Z
---
# m_K/m_π (3,4) pair derivation

## Goal and state
The goal is to derive m_K²/m_π² = [3]_q[4]_q, or to show formally why it stays a selection. The row is still labelled **Selected**. Every route run so far is a scope-(a) negative:
- Hecke clasp traces.
- Label totals.
- sl₂ fusion: the fusion rule is chosen, not forced.
- Jones trace and energy on the clasp words.
- The γγ word: K and π are the same word, so the ratio reduces to an iff on μ_s.
- GMOR: an iff on μ_s.

Every route ends at the same statement: μ_s/μ_d = 2[3][4] − 1. The step in progress tests the corpus generation-word reading (word part m_k from T(2,2k)) against that statement.

## Open PRs and branches
- qou#13431: γγ word Lean (`MesonGammaGammaRatioEquivalence`). Open, queued with the merge manager.
  reset; cd ~/space_cats/qou && git fetch && git switch claude/mk-mpi-gammagamma-word-2026-12-11 && git pull
- Also (commit 404e2cf7d54): KaonChannelRangeFromStrands.lean, [2]..[6] range derived from words; fusion-to-mass rule not normalised at pion (normalised gives [4]/[3]); audit §10.
- Also (commit 1c5796de826): MesonQQbarChannelNotThreeFour.lean (main's sl3 [3][4] channel is two-antiquark, not q-qbar); audit §8-9; owner-rulings row 'Record as formal selection' (tap 14:37Z). Base-ring fix of MesonGammaGammaRatioEquivalence (22597d3fae0), ratchet clean.
- Also (commit 1aa3f9c733c): StrangeDownRatioSumOfWords.lean, preregistered subword-sum rule gives m_s/m_d = 4 at q=1, not 23.
- Also (commit fe65bd02d06): StrangeDownRatioAnyWord.lean, any single word gives ratio 2^k at q=1, never 23; open: quark as linear combination of words, or non-trace functional.
- Done on the same branch (commit 5ac6249ecc0, verified sorry-free, audit §5 pushed): `StrangeDownRatioFromGenerationWords.lean`. Two-strand ring-mass ratios times any jet weight ℏ_q^j never equal 2[3][4]−1, because at q = 1 they give 1/2, 1 or 2 against 23.
- Merged: #9449, #9477, #9502, #11726, and beans PR #11732.

## Next derivation step
If the generation-word lemma lands, the remaining options are:
- a quark word part that does not descend from T(2,2k);
- a non-trace mass functional. This changes def:mass-identity and needs Carl's own tap (coordinator, 2026-12-11).

## Waiting on Carl (cards and taps)
- Carl's own tap: "Define K and π from strands", tap message cmsg_01CLiYvjTLE97k3bqmy2GDQMNooGEPNTqJbeW95eS7xQAK (2026-12-05T09:29:51Z).
- Later cards were closed on the recommended option under the standing rule. They carry no tap from Carl:
  - cmsg_01CLiYvjTLE97k3bqmy2GDQMArdSHz4rEK1GSTqLQr6kRr (other K/π words);
  - cmsg_01CLiYvjTLE97k3bqmy2GDQM52yAhyPpenb7CBq5fuxoho (derive μ_s/μ_d).
- No card is open right now.

## Beans
- qou-mk34, "derive meson fusion pair (3,4)": todo (open gap).

## Notes for the next session
- Audit: docs/audits/2026-12-05-mk-mpi-fusion-and-gmor-routes.md, sections §1 to §4 (§5 pending).
- No fitting. Never pick a route by its miss.
