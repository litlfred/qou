# Findings (see probe_out.txt; scope a, Conditional)
- H0 passes (34 cases, n<=5): the seminormal rep is a valid H_n(q) and L_k eigenvalues are q^(2 content). Corpus already has this in HeckeTemperleyLieb/QJucysMurphy.lean (definition, not eigenvalue theorem).
- H1: only 490/1916 (25.6%) adjacent tableau steps (n<=7) differ by content +1; differences range -6..6 except 0. The Doppler step q^2 is the all-boxes-in-a-row case, not a per-fold law.
- H2: exact, but base q^3 and 3/2 decoys satisfy the same identity: it is the G_m group law, not spectral evidence.
- H3: mu_{k+1}/mu_k not constant (3.04, 2.04, 1.71, 1.55 at q=1.1; q^2=1.21). H3b exact: branching n->n+1 shifts the content Casimir by q^(2c) of the added box. This flow IS the tracker: Doppler appears as the per-box shift, with c varying per branch.
- H4: rescaled ratio constant for a=-q only; multiplying by q^(+-2k) breaks it. A per-fold Doppler rescale does not turn a general q-Bessel mode into the single Hahn-Exton mode.
- Not done: Lean statements (no toolchain in session); fold-weight tests on lepton six folds (PR 12499 not merged); web literature only searched, arxiv.org blocked.
Literature: library arxiv-math-0503040v3 and arxiv-q-alg-9608020v2 hit on Jucys-Murphy/Okounkov-Vershik terms; web: Mathas-type JM eigenvalue results (arXiv 1206.0612, 0912.3701). Uploads wanted: Koelink 1994 (E_q(2), Hahn-Exton), Okounkov-Vershik, Ram "Seminormal representations of Weyl groups and Iwahori-Hecke algebras".
