---
thread: Improve QOU compute accuracy
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQM2mdxxeTXfjJEvTpoKWd4hV
state: working
updated: 2026-12-05T09:06Z
---
# Improve QOU compute accuracy

## Goal and state
This thread is the lightweight coordinator of the accuracy epic qou-myts (171 compute-accuracy beans). It routes open attack vectors to sibling threads, prods stalled siblings and reports each result to Carl with a link to its thread. It does not derive anything itself and never merges; merges go to "QOU beans/PRs merge management" (cmsg_01CLiYvjTLE97k3bqmy2GDQMPmdG3X45XPNUfYKNR3AYpZ). The attack-vector map is appended to bean qou-myts (beans commit e22aa38). The plan doc is https://claude.ai/artifact/72rTbRRCwt1Nb6a5AdMxtF. No scorecard row has moved since Dec 4; every front so far has returned structure (Lean) or scope negatives.

Carl's latest instructions here: "keep attacking. make sure sibling look at each open" (Dec 4 15:44Z); "make sure open issues are up to date" (cmsg_01CLiYvjTLE97k3bqmy2GDQMXqmKgjVYXror3is5wu4w5e); "Have siblings pursue all leads and keep trying to derive" (cmsg_01CLiYvjTLE97k3bqmy2GDQMSEf4USC9ExzEdCGeVDWrQw); "Continue" (cmsg_01CLiYvjTLE97k3bqmy2GDQMQJhFEnTEnZYCGzZe3CSwwe).

## Open PRs and branches (from the sibling fronts; none merged by this thread)
- qou#11341 Coulomb radius c(A) + quasi-spin α preformation (front e). Open.
  reset; cd ~/space_cats/qou && git fetch && git switch claude/coulomb-radius-alpha-preformation-2026-12-04 && git pull
- qou#11619 α_EM / meson pair family P_N=[N][N+1] (front b). Open.
  reset; cd ~/space_cats/qou && git fetch && git switch claude/alpha-em-meson-pair-family-2026-12-04 && git pull
- qou#11635 genus-4 torus knots force T(2,9),T(3,5); N=2g+1 post hoc (front b, stacked on 11619). Open.
  reset; cd ~/space_cats/qou && git fetch && git switch claude/alpha-em-meson-index-leads-2026-12-04 && git pull
- qou#11616 exact D-frame Q_β c_k ladder. Open; merge before 11731.
  reset; cd ~/space_cats/qou && git fetch && git switch claude/d-frame-ck-ladder-2026-12-04 && git pull
- qou#11731 no ladder supplies the Q_β factor above 1 (front a). Open.
  reset; cd ~/space_cats/qou && git fetch && git switch claude/qbeta-d-factor-above-one-2026-12-05 && git pull
- qou#11735 mu-p: non-negative bar-even dressings go the wrong way (front c). Open.
  reset; cd ~/space_cats/qou && git fetch && git switch claude/mu-p-positive-dressing-no-go && git pull
- qou#11725 bean updates from issue triage (41 mirrored issues; 23 closed). Open.
  reset; cd ~/space_cats/qou && git fetch && git switch claude/issue-mirror-triage-1796460266 && git pull
- qou#11669 deuteron: H₂(q) commutative, binding all central (front d). MERGED 2026-12-05 02:30Z.

## Next derivation step
Collect results as they arrive and report each to Carl with its thread link:
- Q_β: M6 (assembly normalisation) and front G (current-loop element) derive the factor above 1. The Q_β thread collects them.
- mu-p: signed lifts and Schur-element ratios.
- deuteron: connected-channel binding (re-scoped qou-3q7t).
- 1/A scaling: extensive term.
Prod any front idle more than ~3 h.

## Waiting on Carl (cards and taps)
- Q_β factor above 1 — TAPPED "Derive the first two, then decide" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMTDhu8CT7JsMSGaJJq19Hav, 2026-12-05 09:02Z). g(1)/U-1 untouched.
- 41 bean-less issues → mirror into beans: closed by coordinator relay under the standing pick (card cmsg_01CLiYvjTLE97k3bqmy2GDQM4UvRx7b88i8B5GFpbsQ7XF); not Carl's own tap.
- Cards owed by the issue-triage thread: graviton definition (#11071, core definition, needs Carl's own tap), skew Howe uploads (#9129), Python API chips (#11069).

## Beans
- qou-myts epic — in-progress (attack-vector map appended)
- qou-cds1 / qou-wxhi Q_β ladder under D — todo / in-progress
- qou-2002, qou-6gf9 mu-p — todo
- qou-3q7t (re-scoped to connected channel), qou-5m4f, qou-e5jf deuteron — todo
- qou-usft, qou-q0gw Coulomb / α — todo
- qou-3l2l, qou-6ufi, qou-aemx α_EM / meson — todo (qou-aemx recommended completion after 11619 merges)
- issue mirrors tagged issue-mirror-2026-12-04 (parent qou-5vkl)

## Notes for the next session
- Sibling thread ids:
  - Q_β: cmsg_01CLiYvjTLE97k3bqmy2GDQMP2duusdcqC6ky8rArnFpwX
  - α_EM: cmsg_01CLiYvjTLE97k3bqmy2GDQM8Fw53SDspMYrBvzXbFs3YM
  - mu-p: cmsg_01CLiYvjTLE97k3bqmy2GDQMMWUL92qQkLnKyxe6Hq9kTw
  - deuteron: cmsg_01CLiYvjTLE97k3bqmy2GDQM648FBeZYoFc7SiRkife44R
  - Coulomb/α: cmsg_01CLiYvjTLE97k3bqmy2GDQMV55e8SNScAzxkqEbwfPZKp
  - triage: cmsg_01CLiYvjTLE97k3bqmy2GDQMM2LVjpXar8DEvKzVRA19LK
  - 1/A: cmsg_01CLiYvjTLE97k3bqmy2GDQM8T29ZQB18yKaENAsbEUAeE
  - kaon-pion: cmsg_01CLiYvjTLE97k3bqmy2GDQMRppQsMQF3c1Awu33wrkmM7
- Issue status table: /mnt/project-files/qou-compute-accuracy-2026-11-27/issues-2026-12-04/issue-status.md
- Error tabulation (other thread): /mnt/project-files/error-tabulation-2026-12-05/binding-and-beta-errors.md
- Beans live on branch cat/cat-harness/beans, path beans/defs/; fetch into a throwaway repo; `gh` porcelain fails, use `gh api`.
- Rules: no fitting, no empirical values in proofs, never choose between routes by their miss. Always link the thread for each open item in posts.
