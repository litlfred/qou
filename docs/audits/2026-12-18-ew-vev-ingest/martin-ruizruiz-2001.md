---
doc_id: arxiv-hep-th-0007131v2
title: "Paramagnetic dominance, the sign of the beta function and UV/IR mixing in non-commutative U(1)"
authors: [Martín, Carmelo P.; Ruiz Ruiz, Fernando]
year: 2001
venue: Nucl. Phys. B 597 (2001) 197–227   # volume/pages UNVERIFIED; DOI verified from arXiv listing
doi: 10.1016/S0550-3213(00)00726-4
arxiv: hep-th/0007131
source_url: https://arxiv.org/abs/hep-th/0007131
access: open (arXiv)
proposed_ref_key: martin-ruizruiz-2001
in_references_bib: false
read_depth: abstract + listing (WebFetch 2026-12-18); body not read
assessed_by: {kind: agent, model: claude-opus-5-5, name: E3}
assessed_at: 2026-12-18
relevance: core (as a caveat)
slots: [s]
---

# Martín–Ruiz Ruiz 2001 — paramagnetic dominance in non-commutative U(1) (ingest summary)

*Fair-use summary in our own words; abstract-level read.*

## Summary

One-loop computation in non-commutative (Moyal) U(1) gauge theory, background Feynman–'t Hooft gauge: UV divergences
and the non-commutative IR-divergent parts of the 2-, 3-, 4-point functions. The authors attribute the **negative** sign of the
β-function (antiscreening) to **paramagnetic** (spin) effects outweighing **diamagnetic** (orbital) screening — the same
mechanism as in non-abelian Yang–Mills — and relate it to tachyon magnification in string theory. In the IR (UV/IR mixing) the
roles invert: paramagnetic terms screen, diamagnetic terms antiscreen.

## Key results

| locator | statement | domain / evidence | use for QOU | target |
|---|---|---|---|---|
| abstract, §§3–4 (UNVERIFIED locator) | NC U(1) is asymptotically free; its one-loop β₀ has the Yang–Mills form because the photon self-interacts through the star-commutator | analytic, in-paper (β₀ value itself first in Martín–Sánchez-Ruiz, PRL 83 (1999) 476, hep-th/9903077 — UNVERIFIED; from memory: β = −(22/3)g³/(16π²), i.e. U(N) with N → 2) | **the loop sign follows self-interaction of the carrier (C_A-like term), not "abelian vs non-abelian"** | loop sign s, `MinimalElectroweakVevBridgeClass` §6 β-sign evaluation |
| abstract | the sign of the IR (UV/IR mixing) running is opposite to the UV sign, with para/dia roles swapped | analytic, in-paper | warns that "sign of the loop" depends on the regime (UV vs IR); QOU's loop at scale m_p must say which | s |

## This paper's Lean

| # | statement | Lean sketch | status |
|---|---|---|---|
| L1 | (Cited) The one-loop β₀ of NC U(1) is negative. | `class NCU1AsymptoticFreedomHypothesis : Prop` doc `Cited result: arxiv-hep-th-0007131v2#abstract` | cited-result escalation |
| L2 | Sign rule as a lemma on Casimirs: with β₀ = −(11/3)C_self + (matter ≥ 0), β₀ < 0 whenever C_self > 0 and matter = 0; a deformed U(1) with C_self = 2 is in this case. | `theorem selfloop_sign (C : ℚ) (hC : 0 < C) : -(11/3 : ℚ) * C < 0` (trivial; value is naming the premise) | easy |

## Proposed actions

| action | target | rationale |
|---|---|---|
| add-reference | `martin-ruizruiz-2001` (+ `martin-sanchezruiz-1999`) | not in references.bib |
| new-remark | loop-sign discussion of `ident:electroweak-vev-fixed-point` and `prop:em-coupling-fixed-point` | any QOU sign rule of the form "EM carrier loop screens because U(1)" must state why the q-deformed EM carrier is **not** self-interacting; otherwise this paper's mechanism flips the EM sign |

## Was anything useful?

**Yes — as a caveat (core for honesty, does not prove anything).** It shows that the sign is fixed by whether the carrier
self-interacts. That sharpens Agent B's named premise (`EwLoopContentIsDoublet`) and Agent A's s = (−1)^n: both must add a
premise "the EM carrier has no self-coupling in the q-deformed theory". Moves: **s (adds a necessary premise)**.
