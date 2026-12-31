---
# qou-8e6n
$schema: bean/1.0.0
title: Formalise Weil's bound for curves over finite fields in Lean (thm:hasse-weil-bound, provedIn weil1948)
status: completed
type: task
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-22T15:18:38Z
updated_at: 2026-12-31T16:30:10Z
parent: qou-pcit
targets:
    - 'thm:hasse-weil-bound'
---

thm:hasse-weil-bound (folio/quantum-observable-universe/braids-and-knots/hasse-weil-bound.ts) cites weil1948 §VIII. Its lean.ref QOU.AlgebraicSubstrate.hasse_weil_bound is conditional on the hypothesis class IsWeilZeta, which carries the two Weil inputs (rationality and functional equation with the Riemann hypothesis), so the cited theorem itself is not proved (bean qou-hwax repaired the earlier False-proving axioms). Found 2026-12-22, round-5 lane cited-blocks-not-checked (log qou-sfms): no formalisation bean existed. Size: Mathlib has no zeta function of a curve over F_q and no Riemann hypothesis for curves; Bombieri–Stepanov is the shortest known route and still a large layer, or an owner ruling that the citation suffices.

## Done when

A Lean theorem proves the Hasse–Weil bound for the curves the block states, unconditionally, and lean.ref points at it, or the owner rules the citation sufficient and the block says so.

## 2026-12-22T17:33:31Z — owner ruling: formalise (long-running)
Owner card 2026-12-22 17:28Z, option "That, plus Borel and Weil". Queued after PR #17426 in thread Reconcile the compute and accuracy backlog.

## 2026-12-22T17:39:03Z — scoping (session_01Qmmkt5ZMWZazqDu6gwQaua)
Pinned Mathlib has Weierstrass curves and the elliptic-curve group law, finite fields and Chevalley–Warning, but no zeta function of a curve, no Riemann–Roch for curves, and no Hasse bound. The block's Lean carries the two Weil inputs as the class IsWeilZeta.
Milestones in order of reach:
- M1: Hasse's bound |#E(F_q) - q - 1| <= 2 sqrt q for elliptic curves, by Manin's elementary proof or by positivity of the degree form on End(E) (needs the Frobenius isogeny and its degree; the latter part is the bulk).
- M2: Stepanov's method for y^m = f(x) (Schmidt's book, ch. I–II): elementary, several thousand lines, gives |N - q| <= C sqrt q with an explicit C.
- M3: Bombieri–Stepanov for a general curve needs Riemann–Roch on curves. Only then can IsWeilZeta be discharged as stated.
The bound in the block's own form (eigenvalues of the local q-zeta) follows from M3; M1 and M2 are the special cases on the way.

## 2026-12-22T18:10:00Z — claimed (session_01Qmmkt7yHEwrQ5audL7azvr, thread "Prove Weil's bound for curves in Lean")
Branch claude/project-thread-q0e601. Starting with M1. Route: Manin's elementary proof, run over the function field F_q(E) with the b-invariant form of the x-coordinate addition law, so that it covers every elliptic curve in every characteristic. Heights are degrees of coprime pairs in F_q[x]; no isogeny theory needed. The owner is asked on a card before any math PR.

## 2026-12-22T19:05:00Z — M1 done on branch (session_01Qmmkt7yHEwrQ5audL7azvr)
QOU.HasseWeil.hasse_bound : ((Nat.card W.toAffine.Point : ℤ) - q - 1) ^ 2 ≤ 4 * q for every W.IsElliptic over a finite field, all characteristics. Five files under folio/quantum-observable-universe/lean/QOU/MathlibExt/HasseWeil/, commit 342de87abd on claude/project-thread-q0e601, sorry-free, axioms propext/Classical.choice/Quot.sound, compiled lean-direct. Manin's argument: degree of x(Frob - n Q) obeys d(n+1)+d(n-1)=2d(n)+2 via coprime-pair minors; d(0)=q, d(1)=#E. Owner asked on a card whether to open the math PR now. Block text unchanged (Bring's curve is genus 4). Next: M2.

- 2026-12-22 (claude/project-thread-q0e601, a6d9cd08a4): **M2 done.** Stepanov's bound for
  y^d = g(x) over F_q (d ≥ 2, d | q − 1, gcd(deg g, d) = 1): `(N − q)^2 ≤ C(d, m)^2 · q`,
  `Polynomial.Stepanov.card_points_sq_le` in `QOU/MathlibExt/Stepanov/*.lean` (7 files, standard
  axioms only, 0 warnings). Elementary: auxiliary polynomial with distinct-degree nonvanishing,
  truncated Taylor expansion (no Hasse derivatives), dimension count, level-set bound, d-th root
  count. Next: M3 (Bombieri–Stepanov via Riemann–Roch for general curves), long-running.
  PR not opened yet: waiting on the owner's card.

- 2026-12-22 20:25Z: owner tapped "Open PR, admit the new files". Draft PR #17603, issue #17602, head be4b45c6c5; 10 files admitted at T4 (owner-rulings row). Not merged: merge steward after owner merge yes.

- 2026-12-22 21:10Z, literature first for M3: AxiomMath/Weil (github.com/AxiomMath/Weil, Apache-2.0,
  announced 2026-11-06) proves the Weil conjectures for smooth proper varieties in Lean, sorry-free,
  standard axioms, ~980 AI-written modules on a Stacks port, Lean v4.34.0-rc2, not yet human-reviewed.
  math-inc/RiemannHypothesisCurves covers hyperelliptic y^2 = f(x) only (Bombieri–Stepanov,
  Iwaniec–Kowalski ch. 11). qou is on Lean v4.24 with no Riemann–Roch in its Mathlib. Owner asked on
  a card: cite the external Lean proof / upgrade Lean and depend on it / build Riemann–Roch in qou.
  PR #17603 (M1+M2) is conflict-free at 8d65facfa8; merge card posted.

- 2026-12-22 21:24Z: owner card taps. (1) "Merge it" on PR #17603; handed to the merge steward
  (thread "Take over the swarm from the handover") at head 8d65facfa8. (2) M3 route: option
  verbatim "Build Riemann–Roch in qou" on "How should the Weil-bound block get its unconditional
  proof?" (over "Cite the Lean proof now" and "Upgrade Lean, depend on it"). Plan: places of a
  function field F/F_q via Mathlib's Dedekind/HeightOneSpectrum machinery on the integral closures
  of F_q[x] and F_q[1/x]; divisors, L(D), Riemann's inequality; Weil repartitions for
  Riemann–Roch; then Bombieri's proof of RH; then rationality/functional equation and IsWeilZeta.

- 2026-12-22 (later): M3 Riemann–Roch done in scratch, sorry-free, axioms propext/choice/Quot.sound.
  `RiemannRoch.riemannRoch`: F finite separable over k(x), k algebraically closed in F; two charts
  (integral closures of k[x] and of the degree ≤ 0 ring at infinity); genus g = dim H¹(0); there is W
  with l(D) − l(W − D) = deg D + 1 − g for all D, deg W = 2g − 2, l(W) = g. Route: Euler
  characteristic by induction on divisors, deg (f) = 0, Weil differentials Ω(A) = (U₁ + U₂)^⊥,
  Ω is an F-line (Riemann count), canonical divisor = largest A with ω ∈ Ω(A). 17 files, ~2,040 lines,
  copies in the project folder weil-riemann-roch/ (R1–R16, T1). Not yet in the repo: waits for #17603.
  Next: Frobenius and Bombieri's upper bound, then constant field extensions and the zeta function.

- 2026-12-22 23:00Z: Bombieri's bound proved in scratch (B1–B10, no sorry, standard axioms):
  `RiemannRoch.bombieri` (q₀² = card k > (g+1)⁴ ⇒ #degree-1 places ≤ Q + (2g+1)q₀) and
  `bombieri_twisted` (τ-twisted, weighted by degree, for the Galois lower bound). RH1/RH2: bounded
  power sums ⇒ ‖αᵢ‖² ≤ q given N_r = q^r + 1 − Σαᵢ^r and two-sided bounds for even r. Siblings:
  constant field extensions done (C1–C8, bean qou-cfe3); zeta (Z*) and Galois lower bound (G*)
  in progress. Plan and file map: project folder weil-riemann-roch/PLAN.md.

- 2026-12-24 03:15Z (session_01Qmmkt7CddvgCYLFbNcztr4, thread "Prove all temporarily approved results"): the block's written proof still went through intersection theory and the Hodge index theorem (cited) and kept provedIn weil1948. Branch claude/hasse-weil-every-curve-1798080900 (a94e141bb5, issue #18689): statement for every curve over F_q, proof text replaced by Bombieri's proof as the Lean does it, provedIn removed, new Lean RiemannRoch.hasse_weil / hasse_weil_curve (standard axioms). Owner card out before the PR.

## 2026-12-31 — Verified Closed

Verified closed on `origin/main` (`f5c90ea0fc0a`): GitHub issue `#18689` is CLOSED, `QOU/Transcendental/WeilRH/HasseWeil.lean` (`RiemannRoch.hasse_weil`) and `QOU/Transcendental/WeilRH/HasseWeilCurve.lean` (`RiemannRoch.hasse_weil_curve`) are present with `0` `sorry` (standard axioms only), and `folio/meqou-foundations/braids-and-knots/hasse-weil-bound.ts` points to `qou:RiemannRoch.hasse_weil_curve` with Bombieri's proof in place and `provedIn` removed (all child beans already closed).
