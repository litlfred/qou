# E3 ingest — electroweak-vev attack, round 2 (2026-12-18)

Agent E3. Read-only on the repo (main 57934ec33); no PRs. Source list: `../lit/literature.md` §(c).

## Format (mirrors QOU's ingest conventions)

QOU's `library/<doc-id>/` holds full extracted text, which Carl's rule forbids here. These files instead carry what
`skills/local/paper-relevance-triage.md` asks a triage to produce, plus the fields of `library/<doc-id>/manifest.jsonld`
`meta` that can be filled without text. Each `<slug>.md` has:
- YAML front matter: `doc_id` in the library's `arxiv-<id>` style, title, authors, venue, DOI, arXiv id, source URL,
  access, `proposed_ref_key`, `in_references_bib`, `read_depth`, `assessed_by`/`assessed_at`, `relevance`
  (core / supporting / tangential), and `slots`. Unverified fields are marked `UNVERIFIED`.
- A fair-use summary in our own words. No text is copied; each summary links to the source.
- Key results with in-source locators, domain and evidence location (in-paper or elsewhere), the use for QOU, and a target.
- "This paper's Lean": targets, each with a human-readable statement. Cited results follow the cited-result-escalation
  pattern (`class …Hypothesis : Prop` with `Cited result: <claim_id>`). Nothing is built.
- Proposed actions using the triage vocabulary (add-reference, cite-in-block, new-remark, aid-proof, compute-check),
  each with a target.
- A "was anything useful?" verdict.

A later PR can turn these files into ledger rows and bib entries. It should not place them in `library/` as extracted
documents.

`references-to-add.bib` has 64 BibTeX entries. They cover every Must and Should row of literature.md §(b) that is not
in `/tmp/qou/references.bib`, plus the ingested papers. I checked that no key collides with an existing key. Each entry is
`[unreviewed]` and records field by field what was VERIFIED (from the arXiv listing in this session) and what was not.

## Access notes

- `export.arxiv.org` is refused by the proxy (403). `arxiv.org/abs` and `arxiv.org/pdf` work through WebFetch, but the
  tool reads only about the first 100k characters, so late sections of long papers were not read (marked in `read_depth`).
- Paywalled, so cite only: NJL, BHL 1990, MTY 1989, Pagels–Stokar, Adler 1972, JBW 1964, Nielsen 1981, Hughes 1980/81,
  Rosso–Jones 1993, and Witten 1991 CMP (Project Euclid is behind bot protection). For each I ingested an open proxy that
  restates the result.
- **Biane (Jucys–Murphy and the semicircle) was not ingested.** The open copy (Adv. Math. 138 (1998), on a course page)
  failed to fetch. arXiv math/0006111 is a different Biane paper (character factorisation, no Jucys–Murphy elements).
  Śniady math/0304275 covers the Jucys–Murphy free cumulants and the transition measure, but it was read at abstract level
  only. Open item.
- **Attribution error in literature.md, row 1.21 and the ingest list.** hep-th/9910008 is by Acharya and Narayana Swamy,
  not Baker–Johnson.

## Per-paper verdicts

| file | verdict | vev slot moved |
|---|---|---|
| `aganagic-ooguri-saulina-vafa-2005.md` | **core** | **e, N12 (reading):** in q2DYM, the internal-trivial term of a pair of pants (χ = −1) with boundary colours R₁, R₂, R₃ equals S₀₀²·Π dim_q R_i. That gives [4][6][8] = Π dim_q(spins 3/2, 5/2, 7/2), and [2]/2 = dim_q/dim of the doublet. This matches Agent A's e = n − 2 = −χ(pants). **q: negative.** The Casimir weight Q^{p·2j(j+1)} is never Q¹ for integer p. |
| `witten-1992-two-dimensional-gauge-theories-revisited.md` | supporting | e (the classical dim^χ structure). **z: negative.** 2D YM gives π only in even powers: genus-4 SU(2) gives ζ(6) = π⁶/945, together with the (2π)^{dim G} factors. |
| `martin-ruizruiz-2001.md` | core (caveat) | **s:** the sign follows whether the carrier self-interacts. A deformed U(1) antiscreens. Every QOU sign rule therefore needs the premise "the EM carrier is not self-interacting". |
| `nink-reuter-2013.md` | supporting | **s:** an open, citable per-field spin rule −(−1)^{2S}[(2S)² − 1/3]. Scalars and spinors have one sign and vectors the other. Neither a pure statistics rule nor a pure spin rule gives both signs, which agrees with Agent B. |
| `quigg-shrock-2009.md` | core prior art | **κ (framing):** v is a condensate decay constant, additive over doublets (v² = n f²). |
| `hill-simmons-2003.md` | supporting | **κ (negative for the log family):** the Pagels–Stokar form carries N_c/(4π²) and a log. Lemma: it can never equal H = [2]/(8π) with rational coefficients, since π is irrational. |
| `lopezcastro-pestieau-2006.md` | prior art only | none. Flag for the N12 (W/Z/H) thread. |
| `lopezcastro-pestieau-2013.md` | prior art only | none. Σm² = v² is a sum rule; QOU's tree is a product. Flag for N12. |
| `acharya-narayanaswamy-1997-no-eigenvalue.md` | supporting (prior art and a caution) | κ/M3 framing only. Both fixed points must cite the finite-QED eigenvalue programme and say how it failed. |
| `strohmaier-uski-2013.md` | tangential at the depth read | none. λ₁(Bring) was not confirmed from this source. |
| `hikami-2004-torus-link.md` | supporting, negative | **q:** the framing prefactors for the doublet are q^{−3m/2} per T(2,2m), so the total lies in q^{(3/2)ℤ} and is never q¹. This corroborates Agent D's refutation of framing as the source of q. |

Nothing ingested here derives a slot outright. Three results shrink the search space: the q2DYM pants reading (e, N12),
the self-interaction premise (s), and two Lean-provable negatives for q (Casimir weight, framing). One negative applies to
the simplest π-reading of z.

## Re-prioritised attack list

1. **q2DYM pair-of-pants tree (new; top).** Preregister the rule before computing anything: tree = vacuum term of the
   U_q(sl2) pants amplitude with boundary spins (3/2, 5/2, 7/2), times one dim_q/dim factor per unit of −χ. Prove in exact
   sympy and Lean that the rule gives ([2]/2)·[4][6][8]. Then apply the same rule to the EM carriers. **Likely failure point,
   to test first:** for n = 2 the surface is an annulus (χ = 0). Its q2DYM amplitude is δ_{R₁R₂}, not dim_q R₁·dim_q R₂,
   so the EM tree [9][10] does not follow unless the rule adds a puncture. T(3,5) is also not a 2-strand carrier. This tests
   Agent A's one-integer rule inside a standard TQFT. It leaves the factor q open.
   Bears on e and N12. Tractable.
2. **Loop sign as a Casimir lemma plus two named premises (B and A, refined).** Use Nink–Reuter's spin rule (L1/L2) and
   Martín–Ruiz Ruiz's self-interaction caveat. The premises are (i) the vev loop is a carrier self-loop and (ii) the EM
   carrier is not self-interacting after q-deformation. This replaces audit channel C3 and needs no matter content.
   Tractable in Lean (norm_num).
3. **Factor q: close the two refuted routes in Lean, then look elsewhere.** AOSV L4 rules out the Casimir weight at integer
   p; Hikami L1 rules out framing. With Agent D's Haar/singlet weight premise, the remaining candidate is a θ-term
   (e^{iθC₁}) or Agent D's ordered singlet weight. Both are a free choice until a rule fixes them. Record this as a named
   premise.
4. **κ framing (C, refined).** Present α_v = m_p/v as the ratio of a hadronic mass to a condensate decay constant (Quigg–Shrock).
   Show by Hill–Simmons L1 that the Pagels–Stokar or log family cannot produce H. Then carry out literature.md attack 4: the
   gap equation on a compact surface written as a finite spectral sum. That attack is still unattempted.
5. **Zero mode z.** The Witten/ζ route gives only even powers of π, so drop it. Keep the mean Bergman-density reading
   g/Area = 1/(3π) times n = 3, from Gauss–Bonnet. Spectral determinants (Strohmaier–Uski) would give a transcendental
   constant and would count only as a compute-check.
6. **Prior-art paragraph (do now, no maths).** Cite López Castro–Pestieau ×2, Quigg–Shrock, finite QED (Adler, JBW,
   Gell-Mann–Low, Acharya–Narayana Swamy), Beck, and Finkelstein SL_q(2) in the novelty paragraph of
   `ident:electroweak-vev-fixed-point`. The entries are in `references-to-add.bib`.
7. **Open reads.** Biane 1998, if Agent D's Jucys–Murphy/Markov route needs the semicircle. Hill–Simmons §4.1 (BHL
   compositeness), using an offset read. AOSV §5 (chiral blocks), only if attack 1 needs the non-vacuum terms.

## Flags for N12 (another thread; flag only)

- The q2DYM reading identifies W, Z, H ↔ T(2,4), T(2,6), T(2,8) with U_q(sl2) spins 3/2, 5/2, 7/2. This is a
  representation-theoretic reading of the carriers and could change how N12 is argued.
- López Castro–Pestieau's m_W = (1+e)v/4, m_Z = √((1+e²)/2)·v/2 and Σm² = v² are prior art that the W/Z/H formulae must
  cite.
