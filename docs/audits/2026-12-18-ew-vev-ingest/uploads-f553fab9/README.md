# ING2 ingest — owner-uploaded papers, electroweak-vev attack (2026-12-18)

Agent ING2. Read-only on the repo; no PRs, no commits. Format mirrors `../ingest/README.md`: YAML front matter, a fair-use
summary in our own words, key results with in-source locators, "this paper's Lean" with human-readable statements
(cited results as `class …Hypothesis : Prop`), proposed actions, and a verdict. No paper text is copied beyond locators.
Sources: owner uploads from qou-private commit f553fab9 (`uploads/…`), read with pdftotext. The RT scan has no text layer
and was read as page images (partial depth).

Exact checks: `check.py` (sympy, run with `python3 -I check.py`) → `check_out.txt`. No measured value is used anywhere.
This is a literature check, not a data comparison, so no preregistration was needed.

## Files

| file | relevance | claims touched |
|---|---|---|
| `witten-1991-quantum-gauge-theories-2d.md` | core | R3a, E1 |
| `buffenoir-roche-1994-q-lattice-gauge.md` | core | R3a, D |
| `oeckl-2006-2dym-with-corners.md` | core | R3a, CarrierStateNotSewn |
| `blau-thompson-1993-lectures-2d-gauge.md` | supporting | E1 |
| `stevan-2010-cs-torus-links.md` | supporting | D |
| `hahn-2015-torus-knots-cs-path-integral.md` | supporting | D |
| `reshetikhin-turaev-1991-3-manifold-invariants.md` | supporting (partial read) | D |

## Verdicts on the three claims

### 1. R3a — sewing forces λ^χ; λ = D^{−1}; BCBQ breaks sewing; CarrierStateNotSewn

- **Structure: confirmed.** Witten (2.63), (2.66), (2.68) and Oeckl (27), (32), (33) give a pure Euler weight
  Z_{g,n} = λ^χ μ^n in a single representation sector. The same pairing is used for self-sewing and for sewing two surfaces
  (Oeckl §4.4; `check.py` C1c/C1d). A cylinder-normalised amplitude is not of this form, so R3a's diagnosis of BCBQ stands.
- **Value λ = D^{−1}: contradicted as standard 2DYM.**
  - Witten (2.51), (2.66), (2.68), Blau–Thompson (2.96), Buffenoir–Roche (96)–(99) and Oeckl (33)–(34) all have
    dim^{+χ}: Z(S_{0,3}) = 1/dim, so λ = dim.
  - Buffenoir–Roche has **no inverse-measure convention**: each q-Haar integration gives 1/[d] (78)–(79).
- **Sign: not resolved by boundary-state normalisation.** Witten's f(Θ) (2.80) and (3.21) rescales μ only; closed surfaces
  are unchanged (C1b).
- **The sign can be reversed only by an Euler-type counterterm.** There are three such knobs:
  - Witten's e^{Δv χ} (2.6)–(2.9), (2.20), (3.13). In the doublet-only sector, e^{Δv} = D^{−2} gives D^{−χ} (C1a).
  - Buffenoir–Roche's free t_α (p. 29). They set t_α = −1.
  - Oeckl's disc weight α(0). It is forced to 1 when the pairing is the Haar inner product (23)–(25), so D^{−χ} requires a
    non-Haar open-string pairing.
- **Proposed named premise: `DoubletSectorEulerCounterterm`** (e^{Δv} = D^{−2}). This states RawEulerWeight's real content.
- **CarrierStateNotSewn: consistent but not derived.** Oeckl §5.2 (36) treats Wilson-loop carriers as labelled empty
  regions, with arbitrary labels, which is evaluation and not gluing. Witten (2.74)–(2.80) does the same with boundary
  states. The [c] label normalisation is free.

### 2. E1 — no 1/π and no n·g/Area from SU(2) 2DYM

- **Confirmed.**
  - Closed surfaces give 2ζ(2g−2)/(2π²)^{g−1}, which is rational (Witten (3.11); Blau–Thompson (2.96)–(2.100)).
  - The area enters only through e^{−ρc₂/2} (Witten (2.42), (2.51)), and no g/ρ term exists.
  - Blau–Thompson's small-ε expansion (2.93) is analytic up to ε^{g−3/2}.
- **New detail: there is one source of odd π, but it does not survive.**
  - The symplectic-volume prefactor carries **1/(2π) per puncture** (Witten (4.114); Blau–Thompson (2.120); C2).
  - This cancels against the character sum for rational holonomy. Example: g = 4, s = 1, θ = ½ gives β(7) = 61π⁷/184320,
    so the volume is rational (Witten (3.25)).
  - The only other odd π is the non-analytic reducible-point term ε^{g−3/2} (Blau–Thompson (2.92)–(2.93)). This is
    consistent with E1's `AbelianZeroModeCoupling`, since the odd π lives on the abelian locus.

### 3. D — single factor q

- **Confirmed (framing refuted as source).**
  - Twists are q^{2j(j+1)} (RT p. 595 T-matrix; Hahn (5.3a)). For the doublet this is q^{3/2}.
  - Framing and deframing factors are θ^{writhe} with writhe = pq (Hahn (A.1)–(A.3); Stevan (5.3), (5.4), (6.1)). They
    scale with the crossing number. For the doublet T(2,m) the Rosso–Jones value is q^{−3m}(q^{2m}[3] − 1)/[2]
    (C3; Rosso–Jones sign convention as used in `check.py`).
  - RT normalisations are global: C^{−σ₋} with F(S³) = 1 (pp. 558–559); S₀₀ in Hahn (5.8).
  - Buffenoir–Roche twist powers v^{(1+t)χ} give q¹ only for fractional t.
- **No natural single q accompanies a product of quantum dimensions.** `OneAbelianUnitTwist` remains a premise.

## Open items

- RT pp. 549–557 and 560–591 were not read, because the scan has no text layer and no OCR tool was available.
- Venue and DOI fields marked UNVERIFIED.
- N12: nothing here distinguishes W/Z/H (no change).
