---
thread: Formalize P vs NP and RH as dichotomies
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMMrbohzD7956gskREgXwXmV
state: review_ready
updated: 2026-12-05T09:07Z
---
# Formalize P vs NP and RH as dichotomies

## Goal and state
RH, P vs NP and (QOU-internal) NS as algebraic-vs-transcendental dichotomies, in Lean, over any comm ring with one archimedean step. Proved (no sorry, no new axioms): digit tower over any comm ring; q-series form (rational vs not, via QLiouville); real form (rational vs Liouville at 1/10); RH ⇔ rhNumber transcendental given DMRCriterion (named); P=NP ⇔ pnpNumber rational for a ClockedSATForm; internal NS regularity ⇔ transcendental (NsObstructionTowerContext, no instance); Báez-Duarte c_k = ℚ-poly at 1/π², RH ⇔ k^(-3/4+ε) decay given BaezDuarteCriterion (named); MathlibExt VP⁰/VNP⁰ + permanent, τ-conj ⇒ VP⁰≠VNP⁰ from named Bürgisser+Valiant; (q;q)_n has ≤2 integer roots. Paper remark rem:open-problems-liouville-dichotomies added.

## Open PRs and branches
- litlfred/qou#11581 RH, P vs NP and NS as algebraic-vs-transcendental dichotomies — base main, clean, checks green, handed to merge queue with Carl's go (msg cmsg_01CLiYvjTLE97k3bqmy2GDQM3NBn59udm238fEc6uJg4QQ)
  reset; cd ~/space_cats/qou && git fetch && git switch claude/open-problems-liouville-dichotomy && git pull

## Next derivation step
Build the explicit clocked TM2/SAT enumeration so ClockedSATForm has a concrete R (until then the P vs NP theorem's content rests on reading R's definition; classically some R always exists). Optional: Valiant permanent ∈ VNP⁰ proof; Liouville lower bound split as product formula (strangler's suggestion).

## Waiting on Carl (cards and taps)
- Card cmsg_01CLiYvjTLE97k3bqmy2GDQM9NpRrGSSTSjz7sWJkZNZFx "Add the remark" — tapped "Add the remark as drafted" (21:32Z Dec 4, tap recorded on the card)
- Card cmsg_01CLiYvjTLE97k3bqmy2GDQMGiycAh7e2TFMHnopbqGgRE "Add NS, Báez-Duarte, τ/VP⁰, q-series paragraphs" — tapped "Add all three paragraphs" (22:58Z Dec 4)
- Nothing open.

## Beans
- None filed by this thread.

## Notes for the next session
Memory: open-problem-liouville-dichotomies.md. Drafts: /mnt/project-files/open-problem-dichotomies-2026-12-04/. Mathlib cache host (lakecache.blob.core.windows.net) is blocked by the proxy: install toolchain by tarball + `elan toolchain link`, build Mathlib from source (~1h). Pushing needs add_repo(litlfred/qou, push) per session. Cited criteria stay named Props, never axioms.
