# Findings (see probe_out.txt; scope a, Conditional)
- H0 passes (34 cases, n<=5): the seminormal rep is a valid H_n(q) and L_k eigenvalues are q^(2 content). Corpus already has this in HeckeTemperleyLieb/QJucysMurphy.lean (definition, not eigenvalue theorem).
- H1: only 490/1916 (25.6%) adjacent tableau steps (n<=7) differ by content +1; differences range -6..6 except 0. The Doppler step q^2 is the all-boxes-in-a-row case, not a per-fold law.
- H2: exact, but base q^3 and 3/2 decoys satisfy the same identity: it is the G_m group law, not spectral evidence.
- H3: mu_{k+1}/mu_k not constant (3.04, 2.04, 1.71, 1.55 at q=1.1; q^2=1.21). H3b exact: branching n->n+1 shifts the content Casimir by q^(2c) of the added box. This flow IS the tracker: Doppler appears as the per-box shift, with c varying per branch.
- H4: rescaled ratio constant for a=-q only; multiplying by q^(+-2k) breaks it. A per-fold Doppler rescale does not turn a general q-Bessel mode into the single Hahn-Exton mode.
- Not done: Lean statements (no toolchain in session); fold-weight tests on lepton six folds (PR 12499 not merged); web literature only searched, arxiv.org blocked.
Literature: library arxiv-math-0503040v3 and arxiv-q-alg-9608020v2 hit on Jucys-Murphy/Okounkov-Vershik terms; web: Mathas-type JM eigenvalue results (arXiv 1206.0612, 0912.3701). Uploads wanted: Koelink 1994 (E_q(2), Hahn-Exton), Okounkov-Vershik, Ram "Seminormal representations of Weyl groups and Iwahori-Hecke algebras".

## Literature check (2026-12-06, after uploads; checked against the PDFs, not recalled)
- Isaev-Ogievetsky arXiv:0912.3701 (held as library/arxiv-0912.3701v1): content q^(2(n-m)) assigned to each node of a standard tableau; content strings of tableaux (1, q^2, q^-2, ...) confirm H0 and the branch-dependent shift.
- Okounkov-Vershik (library/arxiv-math-0503040v3) and Ram (library/arxiv-math-9511223v1) already held; the earlier "missing" list was wrong for these two.
- Koelink arXiv:math/9409231 (Graf addition formula): treats the group of plane motions and the Hahn-Exton product formula. This is NOT the Duke 1994 paper (E_q(2) and Hahn-Exton, Duke Math J. 76); the Duke paper is still missing and its statements were not checked here.
- Ahmedov-Duru math/9812108: Hahn-Exton function as zonal spherical function on E_q(2)/U(1), Green function on the quantum plane (checked in text).
- Arhancet 2610.00649: bilateral birth-death operator with Hahn-Exton eigenfunctions; for alpha=d it is the radial part of a Casimir on E_r(2)/T with completely positive heat semigroup, obtained by CONTRACTION of the Casimir dynamics on the Podleś sphere (Mosco convergence). This is the closest thing found to a tracker of q-Bessel heat spectra under a flow: a contraction compact -> E_r(2). It is a different flow from the JM branching tracker (contraction parameter, not folds). Whether either carries a q^2 Doppler step is untested.
- Not verified: the Lean snippet quoted in the thread (no toolchain in session); the Borel/Hahn "quadratic q^(k(k-1)/2) twist" explanation of why q^(+-2k) rescale fails is a plausible reading of the 1phi1 form, not something checked against a source here.
- Per light-ingest rule: no full text added to qou; Arhancet and Ahmedov-Duru/Koelink need bib entries with access status only.

## Contraction test (contraction_dilation_probe.py, contraction_out.txt; exact Fractions, r=10/11, scope a, Conditional)
Source formulas read from the rendered page 38 of Arhancet 2610.00649: (8.3) compact Casimir, (8.5) plane Casimir. Identification q=1/r is an assumption.
- C1 exact: Lambda_l = q^-1 (q-1/q)^2 [l][l+1]. The compact Podles Casimir rates are the same mu_l=[l][l+1] as the H3 heat rates, so H3 and the contraction literature describe one spectrum.
- C2 exact (bands -3..3): the plane Casimir satisfies C T = tau T C for the unit shift T f(k)=f(k+1), tau = r^2 = q^-2. Decoys C T = r T C and C T = tau^2 T C fail. This IS a q^2 Doppler step, but it is a dilation covariance of the contraction limit (quantum plane), not a per-fold shift of the Hecke spectrum.
- C3: compact Lambda_{l+1}/Lambda_l = 3.04, 2.04, 1.71, ... (not constant, same as H3), so the compact side has no per-step factor; the factor tau appears only after contraction. Paper's Thm 8.4: A_N = C_e + tau^N U^N B U^-N, i.e. the defect decays by tau per contraction step (quoted, not re-proved).
Reading: Doppler (1+o)/(1-o)=q^2 ties to the E_r(2) dilation, not to the Hecke JM branching. Whether folding of strands acts as that dilation is untested and no evidence here says it does. New bib entries: arhancet2026, ahmedovduru1998, koelinkgraf1994 (ACCESS status only); the Duke paper is already koelink1994.

## Is folding a dilation? (fold_dilation_probe.py, fold_dilation_out.txt, FoldDilation.lean; scope a, Conditional; 2026-12-06)
Fold = a letter sigma_s^(+-1) of a folding word (side s, orientation); betaFinalFold readout (s0 s1^-1)^3 s3 s4^-1 s3 s4^-1 s4 s5^-1 acts on Young seminormal irreps of H_9(q), q=11/10, exact Fractions. Test form: X C = tau C X, tau = q^-2.
- Verdict: **neither the E_r(2) dilation; at most an index shift.** 
- D1 proved (Lean, sorry-free): X C = tau C X with det X det C a unit forces tau^n = 1 on an n-dim space. tau^N != 1 for q^-2, N=8,27,42, so no invertible fold operator on a finite irrep satisfies the covariance with any Casimir candidate. The infinite shift passes (C2) and its finite truncation fails exactly at the two boundary sites.
- D2: each letter satisfies L_(s+1) = sigma_s L_s sigma_s (an INDEX shift of Jucys-Murphy elements, not a conjugation). The ratio L_(s+1)/L_s equals q^2 on 76.6% / 58.8% / 25.0% of (basis x step) for shapes (8,1), (7,2), (3,3,3), q^-2 on 1.6% / 3.2% / 25%, other on 21.9% / 38.0% / 50%. So the Doppler step q^2 per fold holds only on the row-adjacent part of the space and the share depends on the irrep.
- D3: the word X has det 1 and X L_j != t L_j X for any j, any t != 1, on all three irreps. D4: random invertible X also fails.
- Reading: folding moves which JM element is read (index shift, content change dc), and its eigenvalue ratio is q^(2 dc), not one fixed q^2. The plane dilation exists only in the contracted infinite-dimensional limit. Not tested: a fold acting on the infinite E_r(2) side, or a Hecke-to-E_r(2) contraction map that sends sigma_s to T (no such map is in the corpus or the papers read).
