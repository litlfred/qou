---
# qou-8pl2
$schema: bean/1.0.0
title: 'PLAUSIBLE-NOT-PROVED: Gell-Mann–Okubo from the crossing-energy splitting'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - 8f-flavour
created_at: 2026-08-06T00:00:00Z
updated_at: 2026-12-16T11:50:42Z
parent: qou-8lxd
---

## UPDATE 2026-08-07 — the question was MIS-POSED; reframed

`QOU/Eightfold/GellMannOkuboIdentity.lean` (sorry-free, generic `[CommRing R]`):

* `gmo_identity` : for the first-order octet ansatz
  `m²(I,Y) = a + b·Y + c·(I(I+1) − Y²/4)`, the combination
  `4m_K² − 3m_η² − m_π²` vanishes **for all a, b, c**.
* `gmo_cannot_discriminate` : two arbitrarily different breaking patterns give
  the SAME value of the combination (zero).
* `gmo_independent_of_breaking_strength` : `b` — the entire hypercharge
  dependence, i.e. the whole content of a breaking mechanism — cancels exactly.

**So GMO has no discriminating power.** If the QOU crossing-energy splitting is
first-order octet it reproduces GMO automatically, and doing so is NOT evidence
for the framework — every first-order octet model does equally well. The
original bean framing ("derive the splitting pattern from the crossing energy")
was asking for something that would prove nothing.

**Both numbers in the old comparison were wrong to compare.** The ~3.3% is the
q-deformation of `dim_q(adjoint)` — a *dimension*, not a mass splitting, and not
a quantity that can appear on either side of GMO. Category error; withdrawn.

## The reframed open question

The only testable content is the **~6% deviation**, which measures the failure
of first-order breaking: second-order terms in the mass operator, plus η–η′
singlet mixing. The framework has derived no second-order term, so it currently
predicts deviation **0**, not 3.3%.

* A derived second-order term giving ≈6% would be a genuine prediction.
* A derived second-order term giving a different value would **falsify** the
  crossing-energy mechanism. That is a real falsification test and it is worth
  running.
* Note η–η′ mixing is entangled with the singlet channel, which at N=2 does not
  exist at all (`RowCapObstruction.lean`) — so this is downstream of `qou-8pl3`.

## Original claim (retained)

The meson mass relation `4 m_K² = 3 m_η² + m_π²` should follow from the
crossing-energy splitting pattern on the `A_2` weight lattice, the kaon
involving a strange-quark braid word of different writhe than the pion.

## Status

**Asserted, never derived.** The chapter previously said the relation "is a
consequence of" the crossing-energy pattern and then, one sentence later, called
the numerical agreement "an open cross-check" — a claim and its own retraction
in the same paragraph. Rewritten (see the `content(eightfold)` honesty pass).

## The one numerical datum

`computations/gmo_meson_crosscheck.py`:
* experimental GMO deviation: `≈ 6%`
* `q`-deformation of the adjoint quantum dimension at `q_0 ≈ 1.11`: `≈ 3.3%`

Same order of magnitude, factor `≈ 2` apart, **no mechanism connecting them**.
This is currently recorded as an unexplained coincidence of scale and must not
be cited as agreement.

## What would settle it

1. Derive the mass operator from the crossing energy
   `E_×(q) = ½(q − q⁻¹)` acting on the octet braid words, and show the GMO
   combination is the eigenvalue relation it induces. Note GMO is conventionally
   an SU(3)-breaking statement about the *linear* mass operator (squared masses
   for mesons); the derivation must reproduce that structure, not just a number.
2. Or show the factor-2 discrepancy is a genuine prediction of the framework
   (i.e. QOU predicts GMO should be violated at ~3.3%, contradicting the ~6%
   observed) — that is a **falsification test**, and running it is more valuable
   than continuing to describe the two numbers as close.

## Blocked on

Both routes are gated on `N = 3` (item 1 of the chapter's open problems) and on
hypercharge `Y` (item 2), since inter-multiplet splittings depend on `Y`. Within
an isospin multiplet the splitting is electromagnetic and comes from the writhe
difference, which IS derived — that sub-case is the honest place to start.

## Progress Update (Round 55 — PR #8185)
- [x] Formalized non-vacuous Lean 4 theorems (`0` `sorry`, `0` vacuity advisories across all 6 static audits) in `folio/quantum-observable-universe/lean/QOU/Eightfold/ColourConjugationGMODeviationAndAsymmetry.lean` and wired into `QOU.lean`.
- [x] Added 50-dps `mpmath` probe `computations/probes/colour_conjugation_gmo_deviation_and_asymmetry_probe.py` and 2-commit stamped witness `computations/probes/colour-conjugation-gmo-deviation-and-asymmetry.witness.json` (`scriptCommitSha: dc490df3193b70802e4608a98cc9402380f4dbcd`, `HEAD: ea791bb906663eb37105b3486abd6e07818699ed`).
- [x] Opened `litlfred/qou#8185` (status kept at `in-progress` per no-unilateral-closure policy).



## Claim reset 2026-11-22
In-progress only through an untouched batch PR / no live branch (applicability review, thread "Coordinate the L2 1-ppQ derivation plan"; plan doc /mnt/project-files/l2-1ppq-coordination/). Reset to todo under the stalled-claim policy; nothing in the work was judged. Re-claim if you pick it up.

## 2026-12-04 — operator-level first-order GMO proved (S1, [#11307](https://github.com/litlfred/qou/pull/11307), branch `claude/eightfold-flavour-su3-gmo-2026-12-04`)
`FlavourFundamentalMultiplets.firstOrder_gmo_adjoint`: for the general spurion operator `αA + β{T,A} + γ[T,A]` on `End W` (with `T = diag(t,t,t_s)`), `4m_K = 3m_η + m_π` holds for every coupling, so the `(I,Y)` ansatz is what the operator gives. `secondOrder_gmo_defect`: the term `εTAT` moves the GMO combination by `−2ε(t − t_s)²`, a shape whose sign is the sign of an unfixed `ε`. The ≈6 % deviation stays open and needs a derived `ε`.

### Update (2026-12-16T11:50:42Z)
Claimed by W3 claude/eightfold-casimir-gmo-fano-drain-2026-12-16 (session_92bff8c9-777d-458a-a380-8dd5bf5cc0f3).

- 2026-12-16T13:03:11Z (`origin/main @ a9de20830d58`): Closed via PR #15173 (`CrossingEnergySecondOrderDiscriminator.lean` + 85-dps witness): proved zero-fit `q`-Chebyshev second-order decuplet GMO discriminator (`M_Delta ~ 1230.9 MeV`) and scope-(a) meson `U(1)_A` audit.

## 2026-12-19 — all four flavour orders (PR #15895, thread "Finish eightfold SU(3) and GMO")
`QOU/EightfoldWay/MurphyOctetMiddleOrders.lean` (T2, sorry-free) adds the orders u<s<d, d<s<u (isospin = the non-simple root sl₂ of U_q(sl₃)) and s<u<d. Proved: in every order the orientation alone fixes the Λ–Σ⁰ order (`lambda_order_of_orientation`, `gmo_lock_fails_SUD`); the lock "GMO > 0 ↔ Λ above Σ⁰" holds in u<d<s and d<s<u (reversed; forward only for q² < 2+√6) and fails in u<s<d and s<u<d. Magnitudes stay short in every cell: |GMO|/(Ξ−N) ≤ 0.0185 against 0.068 (≥ 3.7×). The ~6 % deviation still needs a derived second-order coefficient; no flavour order supplies it at first order. Audit: docs/audits/2026-12-19-gmo-middle-orders.md.
