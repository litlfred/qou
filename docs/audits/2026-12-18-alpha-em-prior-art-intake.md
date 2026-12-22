# α_EM Form C: prior-art bibliography and five-paper intake (2026-12-18)

Owner decision card: "Add the missing prior art to the bibliography and ingest the top five papers?" → **Add all and ingest top five** (tap 2026-12-18 14:33Z).
Source list: the α_EM conditional literature search of 2026-12-18 (prior-art column), plus sibling additions.
Open steps referred to below: **T2** (the two-loop connected slot of 1/α is the KMS-subtracted sunset ζ(3) − Li₃(q⁻²); Lean premise `HaarModularSunsetIdentificationPremise` in `QOU/StandardModel/AlphaEmHaarModularSunsetBlochDefect.lean`), **L3** (why Li₃, not Li₂), **CF** (per-loop channel factorisation).

Every reading below is a reading of the literature. None enters a formal proof as an input.

## 1. Bibliography entries

Each field was checked against an arXiv abstract page, the Crossref record, the INSPIRE record or the printed title page (which one is in each entry's `note`). Files: `folio/references/<key>.json`, registered in `ORDER` in `folio/schema/references.ts`; `references.bib` regenerated with `bun run scripts/check-references-bib.ts --write`.

| key | work | checked against |
|---|---|---|
| `kallen-sabry1955` | Källén, Sabry, *Fourth order vacuum polarization*, Mat.-Fys. Medd. Dan. Vid. Selsk. 29 no. 17 (1955) | printed title page (SDU scan) |
| `johnson-willey-baker1967` | Johnson, Willey, Baker, *Vacuum polarization in QED*, Phys. Rev. 163 (1967) 1699–1715 | Crossref. Crossref lists the authors as Johnson, Willey, Baker, so the key follows that order |
| `broadhurst-kataev-tarasov1993` | PLB 298 (1993) 445–452, hep-ph/9210255 | arXiv, Crossref |
| `broadhurst-kreimer1997` | PLB 393 (1997) 403–412, hep-th/9609128 | arXiv, Crossref |
| `matassa2015` | MPAG 18 (2015) art. 6, arXiv:1310.7477 | arXiv, Crossref |
| `dhoker-green-vanhove2015` | JHEP 08 (2015) 041, arXiv:1502.06698 | arXiv, Crossref |
| `dhoker-green-gurdogan-vanhove2017` | CNTP 11 (2017) 165–218, arXiv:1512.06779 | arXiv, INSPIRE |
| `zagier1990` | Math. Ann. 286 (1990) 613–624 | Crossref, author's scan |
| `bloch-vanhove2015` | J. Number Theory 148 (2015) 328–364, arXiv:1309.5865 | arXiv, INSPIRE |
| `jentschura-nandori2014` | EPJ H 39 (2014) 591–613, arXiv:1411.4673 | arXiv, INSPIRE |
| `fredenhagen-lindner2014` | CMP 332 (2014) 895–932, arXiv:1306.6519 | arXiv, Crossref |
| `landsman-vanweert1987` | Phys. Rep. 145 (1987) 141–249 | Crossref |
| `connes2004-suq2` | J. Inst. Math. Jussieu 3 (2004) 17–68, math/0209142 | arXiv, Crossref |
| `connes-moscovici2006` | *Type III and spectral triples*, math/0609703 (cited as the preprint) | arXiv. The published version could not be verified |

**Dropped (could not be verified):**
- **Wyler 1969**, C. R. Acad. Sci. Paris A 269, 743. The work has no DOI and I found no landing page. The only check was the reference list of Jentschura–Nándori 2014 (ref. [3]), which is a secondary source.
- **Atiyah 2018**, *The fine structure constant*. It was circulated as an unrefereed preprint and has no arXiv id, DOI or journal record. There is no citable source.

None of the 16 requested works was in the bibliography before this PR. The existing entries `broadhurst1998`, `bloch-kerr-vanhove2016`, `zagier1991` and `carey-rennie-tong2008` are different works.

## 2. Intake: five papers, fair use

Licence status is unknown for all five, so every entry is recorded by reference under fair use (owner, 2026-12-04). No PDF is committed and no text is held. Each `library/<doc-id>/` holds:
- `candidates.json`: a hand-written result index. Statements are short and in our own words, and only results relevant to T2, L3 and CF are stated.
- `licence.json`
- `intake.json`

**Entry records completed 2026-12-19.** The three arXiv PDFs and the two scans (gymarkiv.sdu.dk for Källén–Sabry, the author's MPIM page for Zagier) were fetched once the hosts were allowed. `referenced-source.py` wrote each `referenced.json` (sha256 and outline; Matassa and Zagier carry no embedded outline), and `gen-library-jsonld.ts --entry` wrote each `manifest.jsonld`. The arXiv papers carry the non-exclusive distribution licence and the two scans carry no licence statement, so all five stay fair-use referenced records with no text or PDF held. The interim `intake.json` files were dropped, because `check-l1-complete` rejects them as undeclared children; their outline and provenance now sit in `referenced.json` and `licence.json`. `check-l1-complete` passes for all five entries.

### 2.1 D'Hoker–Green–Vanhove 2015 (`dhoker-green-vanhove2015`, `library/arxiv-1502.06698v2`)
**Summary.** The paper studies the genus-one modular functions C_{a,b,c} that arise in the low-energy expansion of the Type II four-graviton amplitude. It derives Laplace eigenvalue equations for them and gives algebraic relations at low weight.
- **The sunset constant is ζ(3), with coefficient 1. It is not ζ(3)/3.** Eq. (3.11), repeated as (1.7): **C_{1,1,1} = E₃ + ζ(3)**.
  - Normalisation: E_s = Σ' τ₂^s / (π^s |mτ+n|^{2s}), eq. (1.3), where the π^{-s} factor is the authors' choice (footnote 2).
  - Proof: ΔC_{1,1,1} = 6E₃ (eq. 3.10), so C_{1,1,1} − E₃ is harmonic. The constant is fixed by the cusp expansion (3.12), which with y = πτ₂ reads C_{1,1,1} = 2y³/945 + ζ(3) + 3ζ(5)/(4y²) + O(e^{−2y}).
  - Attribution: the authors credit an earlier direct evaluation of the lattice sums to Zagier (their ref. [38]).
- The 2026-12-18 literature table (row C1) says "E₃ + ζ(3)/3". **That is wrong.** The Lean module `QOU/Core/FlatSunsetConnectedPeriod.lean` already carries `C111 = E3 + zeta3` with the same Green-function normalisation, which agrees with the source.
- **Relevance to T2.** C_{1,1,1} − E₃ = ζ(3) holds exactly for every τ. The difference has no q-series correction. The flat-torus sunset therefore supplies the constant ζ(3) and nothing else. It cannot by itself supply a modulus-dependent −Li₃(q⁻²) term, so the KMS subtraction in T2 has to come from somewhere else.

### 2.2 Fredenhagen–Lindner 2014 (`fredenhagen-lindner2014`, `library/arxiv-1306.6519v5`)
**Summary.** The paper constructs KMS states for interacting perturbative QFT. In finite volume it uses Araki's perturbation theory (Thm 2), and Thm 3 takes the adiabatic limit.
- Prop. 3, eq. (29): the interacting KMS state is an alternating series, order by order in the coupling, of integrals over the imaginary-time simplex βSₙ of **connected** free correlators.
- **Relevance to T2 and CF.** This is the rigorous frame for "the loop slot is a KMS object", and each order is built from connected pieces. The paper states **no per-order factorisation theorem**, so it supports CF but does not decide it.
- No vacuum subtraction enters. The vacuum is the β → ∞ limit. The vacuum-to-thermal Wick reordering is a finite shift, c(β) = 1/(12π²β²) (eqs. 40–41).

### 2.3 Matassa 2015 (`matassa2015`, `library/arxiv-1310.7477v2`)
**Summary.** For real 0 < q < 1 the paper defines ζ^{(a,b)}(z) = Tr(Δ_L^{−a} Δ_R^{b} |D_q|^{−z}).
- Prop. 8: the spectral dimension is a + |b|, and there are simple poles when b ≠ 0.
- Prop. 9: the modular group matches that of the Haar state if and only if b = 1.
- Thm 11: the Haar state is the residue at the spectral dimension.
- Prop. 12: a further residue condition forces a = 2, so the spectral dimension is 3.
- **Relevance to L3: negative.** The zeta function is a sum of geometric q-series. **No polylogarithm, no Σ q^{−2n} n^{−3} and no ζ(3) appear.** The paper gives the closest existing "zeta function of the SU_q(2) modular operator", but it does not produce Li₃.

### 2.4 Zagier 1990 (`zagier1990`, `library/zagier1990-bwr-polylog`)
**Summary.** The paper constructs the single-valued polylogarithms D_m (Prop. 1), with D_m(1/x) = (−1)^{m−1} D_m(x).
- Thm 1: the q-average Σ_l D_{a,b}(q^l x), with a correction term, is an elliptic function. Its Fourier expansion is a Kronecker–Eisenstein double series with denominators (mτ+n)^a (mτ̄+n)^b.
- Thm 3: ζ_F(2) is expressed through D₂.
- Conjectures 1–2: ζ_F(m) is expressed through D_m, with numerical examples for m = 3.
- **Relevance to L3.** Thm 1 is the precise "polylog of a fugacity, summed over a q-lattice, equals a lattice Eisenstein sum" mechanism. With a + b − 1 = 2 it turns q-shifted trilogarithm sums into weight-3 lattice sums. It is the best available route to linking a Σ Li₃(q^l x) object to E₃.
- The OCR of the Kronecker formula is garbled, so check the exact prefactor against the printed page before any block quotes it.

### 2.5 Källén–Sabry 1955 (`kallen-sabry1955`, `library/kallen-sabry1955-mfm-29-17`)
**Summary.** The paper computes the e⁴ vacuum-polarisation kernel in two steps. Eq. (49) gives the imaginary part above the pair threshold. A dispersion relation then gives the subtracted real part, eq. (57). The low-energy coefficient (59) agrees with Baranger–Dyson–Salpeter.
- The transcendental functions that appear are a Spence (dilogarithm) integral and Clausen-type functions (A.14).
- **No trilogarithm and no ζ(3) appear.** The literature table's "Li₂/Li₃" for row A2 should read "Li₂ (Spence) and Clausen". This finding comes from a poor OCR text layer, so the equations should be checked against the scan.

### Not ingested; constant checked
- The two-loop on-shell asymptotic constant is **a₂ = 5/24 − ζ(3)**: Broadhurst–Kataev–Tarasov eq. (15), credited there to Hagen–Samuel and Lautrup–de Rafael. The table's "ζ(3) − 5/24" is the same constant with the opposite sign convention.
- I could not read Johnson–Willey–Baker (paywalled), so the constant is checked only through BKT.
- BKT also confirms that ζ(3) first enters the on-shell QED β-function at **four** loops (eq. 27). β₃ in eq. (26) is rational.

## 3. Literature re-scan of the held library
`scripts/library-question-scan.py "sunset zeta(3) modular graph function Eisenstein trilogarithm KMS Haar state SU_q(2) two-loop vacuum polarization"`. Older held entries among the top hits:
- `arxiv-1601.08181v3` (Bloch–Kerr–Vanhove, local mirror symmetry and the sunset): background. It treats the massive flat sunset, not the torus graph function.
- `carey-rennie-tong2008` (Haar state is KMS, twisted cyclic theory): background for T2. It is already cited.

The five new entries and the new references are found by the scan, which means they are findable for the next question.

## 4. Usefulness report
1. **D'Hoker–Green–Vanhove 2015: useful now.**
   - It fixes the sunset constant: ζ(3) with coefficient 1 (eq. 3.11), confirming the Lean cited field `FlatTorusSunset.sunset`.
   - It corrects literature row C1.
   - It shows that C₁,₁,₁ − E₃ is modulus-independent, so the −Li₃(q⁻²) part of T2 is not supplied by the flat-torus sunset. This narrows T2.
   - Suggested doc fix, which needs owner approval: `FlatSunsetConnectedPeriod.lean` says "Conjectured by D'Hoker–Green–Vanhove; proved by Zagier". The source derives the identity itself (Laplace equation plus cusp data) and credits Zagier with an earlier direct evaluation.
2. **Zagier 1990: useful later (L3).** Thm 1 is the q-lattice averaging mechanism that links Σ D₃(q^l x) to weight-3 Kronecker–Eisenstein sums. It gives a candidate route for L3, not a proof.
3. **Fredenhagen–Lindner 2014: useful later (T2, CF).** It gives the rigorous connected-correlator expansion of interacting KMS states. It does not prove per-loop factorisation, so CF stays open. It gives literature support only.
4. **Matassa 2015: not useful for L3.** The modular zeta function contains no polylogarithm. It is background for the Haar-as-residue picture only.
5. **Källén–Sabry 1955: not useful for T2 or L3.** It has no ζ(3) and no Li₃, and it corrects literature row A2. It is cited as the historical source of the two-loop Π.

Recorded only: no Lean was written and no `Prop` was discharged in this PR.
