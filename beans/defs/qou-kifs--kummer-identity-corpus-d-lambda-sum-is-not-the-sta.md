---
# qou-kifs
$schema: bean/1.0.0
title: 'Kummer identity: corpus D := Lambda-sum is NOT the standard Bloch-Wigner (Im Li_2 + log|z|arg(1-z))'
status: completed
type: task
priority: medium
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T19:20:00Z
updated_at: 2026-12-22T17:12:00Z
parent: qou-r9ih
---

Found 2026-08-08 by reading **Neumann–Zagier 1985 §3** (uploaded by the owner
as a scan; readable once `poppler` was installed — see `folio-assistant` PR #85).

## The two definitions

`QOU/Archimedean/BlochWignerLobachevsky.lean` **defines**

    BlochWigner_lob z  :=  Λ(arg z) + Λ(arg 1/(1−z)) + Λ(arg(1−1/z))

The literature's Bloch–Wigner function is a **different expression**:

    D(z) = Im Li₂(z) + log|z| · arg(1 − z)          (N–Z eq. (39))

built from the **dilogarithm**, not from `Λ`. Their equality is **Kummer's
identity** (Lewin, *Polylogarithms*, p. 121 eq. (5.5)), which N–Z invoke
explicitly to pass from

    eq. (37)   Vol(S(z)) = Λ(α) + Λ(β) + Λ(γ)       [Milnor, Thurston Ch. 7]
    eq. (38)   Vol(S(z)) = D(z)

It is a **theorem, not a definitional unfolding**. The corpus has silently
adopted the name of one object for the other.

## Why it matters (and why it has NOT yet caused harm)

Exposure is small — only 2 files mention `BlochWigner_lob`, and the second
(`QOU/Machinery/QDilogarithm.lean`) only *cites* it in prose. **No downstream
theorem has transported a dilogarithm fact onto it.** So this is a naming/status
defect caught early, not a live laundering.

The risk it creates is specific: N–Z, Zagier, and Bloch prove things about
**their** `D` — the five-term relation, functional equations, the `Vol + i·CS`
framing. Any of those cited onto `BlochWigner_lob` would be unjustified until
Kummer is proved. The docstring now says this explicitly.

## Status of the identity: currently UNPROVABLE here

**Mathlib has no polylogarithm or dilogarithm at all** — checked 2026-08-08
across the restored olean tree: zero `*polylog*` / `*dilog*` modules. So
`Im Li₂` cannot even be *written* in this corpus, let alone related to the
Λ-sum. Closing this bean therefore requires either:

* a Mathlib-gap fill defining `Li₂` (a real piece of work — the analytic
  continuation to the cut plane `ℂ \ [1,∞)` is the substantive part, and N–Z
  rely on it); or
* proving Kummer in a `Λ`/`Cl₂`-only formulation that never mentions `Li₂`,
  which may be possible since `Cl₂(θ) = Im Li₂(e^{iθ})` already ties the two on
  the unit circle — the corpus has `BlochWigner_unit_circle` for exactly that
  case. **Extending off `|z| = 1` is the open part.**

The second route is the cheaper one and should be scoped first.

## Evidence they do agree (not assumed blindly)

`computations/qbeta/xi_classical_limit_probe.py` (PR #4769, merged) evaluates
the **dilogarithm** form `polylog(2,z).imag + arg(1−z)·log|z|` and cross-checks
it against the corpus's angle route at the substrate anchor: they match to the
Λ-sum probe's ~1e-6 series accuracy. That is **evidence for Kummer, not a proof
of it** — and it means my own merged probe straddles the two definitions, which
is only safe *because* the cross-check is there.

## Relation to H4 / T2 — a useful factorisation

The H4 target factors cleanly:

    Vol(S(z))  =  D(z)        (GEOMETRIC — the whole of H4/T2, open)
    D(z)       =  Λ-sum       (ANALYTIC  — Kummer, this bean)

Proving Kummer closes the **analytic** factor only. It does **not** shorten H4:
the geometric identification is untouched by it. Recorded so nobody mistakes
"we proved the Bloch–Wigner identity" for progress on the volume theorem.

## Links

* `qou-5gai` H4 / `qou-w3eg` — the geometric factor
* `qou-idvt` T2 — same statement, ideal-tetrahedron side
* N–Z §3, eqs (37)–(39) — `library/1-s20-0040938385900047-main/1-s2.0-0040938385900047-main.pdf`


## Progress Update (2026-11-16T21:42:42Z)
- Implemented machine-checked Lean 4 theorem in `folio/quantum-observable-universe/lean/QOU/QBeta/ExtendedBlochFlatteningAndGaussianCell.lean` and 80-dps `mpmath` / exact rational witness `computations/probes/extended-bloch-flattening-and-gaussian-cell.witness.json`.
- Opened PR https://github.com/litlfred/qou/pull/8212 (`6f86defb7b9ef2d83e38ac9d5dd375a7109fbabd`); keeping `status: in-progress` until PR merges.

## 2026-11-22 — wave-2 review of the claiming PR (thread "Work dilogarithm and Bloch beans")

The claim on this bean comes from PR #8212 (`QOU/QBeta/ExtendedBlochFlatteningAndGaussianCell.lean`, opened 2026-11-16/17, still open, `mergeable_state: dirty`). I read every theorem in that file. Each one is an identity in scalar variables over `ℚ` or `ℝ` (`ring` / `linarith` / `field_simp`), and where the bean's claim appears it appears as a hypothesis (for example `#8224` proves `A_ω = 3` from the hypothesis `a_omega_phi = 3`). No theorem touches the bean's actual objects (no `LiTwo`, `blochD`, `Φ_b`, state integral, measure or limit). **So PR #8212 does not discharge this bean.** The W4 triage (PR #8531, `docs/coordination/2026-11-20-batch-pr-triage.md` on that branch) listed it as NEEDS-REWORK for conflicts only, because its scan deliberately does not flag real- or rational-typed one-liners.

Status left unchanged: resetting the claim and closing the PR are the owner's call, and the recommendation went to the coordinator. The work this bean describes is still open, as stated above this note.

## 2026-11-22 — applicability verdict (STRICT review, wave-2 brief)

**RESCOPE.** Kummer identity on Im z>0 is proved: blochD_eq_lob (BlochWignerFiveTermInstance.lean:546). Remaining: BlochWigner_lob is 0 below the axis, so it is D only on the upper half plane; rename or document.

## 2026-11-22 — lower half plane (dilog/Bloch thread)

`blochD_eq_neg_lob_conj` and `blochD_eq_lob_signed` (new `QOU/Archimedean/BlochWignerLobachevskyLowerHalf.lean`, branch `claude/archimedean-limit-endpoints-2026-11-22`, sorry-free, standard axioms): for Im z < 0, D(z) = −BlochWigner_lob(z̄), so the Λ-sum gives D on all of ℂ∖ℝ up to sign and conjugation. This closes the documentation half of the RESCOPE. Not done: renaming `BlochWigner_lob` (a rename tranche needs the owner) and the geometric H4 factor. Bean left open for the owner to close.



## 2026-11-23 — WS4 Consolidation Update (PR #9189)
- Consolidated `#9151` (`QOU/MathlibExt/BlochWignerLobachevskyLowerHalf.lean`: `blochWigner_eq_lobachevskySum` for all `z.im ≠ 0`, 2 theorems, 0 `sorryAx`) into Ready PR https://github.com/litlfred/qou/pull/9189 (`b5d39499b04`).


## 2026-11-23 Merge Update (Rule 13a Guard)

PR #9189 (`bdb0f07969a`) merged `BlochWignerLobachevskyLowerHalf.lean` (`D(z) = -Λ-sum(z̄)` for `Im z < 0`); kept open per bean body (`BlochWigner_lob` rename & geometric `H_4` factor).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

_2026-12-22T16:54:35Z_ — Claimed by clt-local — pushed to cat/cat-harness/beans so sibling sessions see it before this branch has a PR (bean 35nj).

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

COMPLETED: the identity the bean asks for is proved on main, recompiled from source 2026-12-22 with standard axioms. `QOU.Knot.KummerRadial.kummer`: for Im z > 0, `BlochWigner_lob z = (cLiTwoExt z).im + log|z| * arg(1-z)`. `blochD_eq_lob_signed` (`BlochWignerLobachevskyLowerHalf.lean`) covers Im z < 0 with the sign, which is the documentation half of the 2026-11-22 rescope. The geometric factor Vol(S(z)) = D(z) is not part of this bean; it is tracked in qou-5gai and qou-w3eg. Renaming `BlochWigner_lob` is optional and is the owner's call.
