# Bean `qou-g71v` — `murakami-murakami2001` In-Corpus Locator Audit (`library/arxiv-math-9905075v2`)

**Date:** 2026-11-28  
**Beans resolved:** `qou-g71v` (primary: Murakami–Murakami 2001 ingested via `qou-oacl` PR `#10170` as `library/arxiv-math-9905075v2`, all 81 non-generated source citers audited against the held text); sibling `qou-mzv5` (`library/0803219` confirmed already registered as `murakami2008-acta-vietnam`, plus `murakami2000yokota` wired to `library/arxiv-math-0008027v1`).

---

## 1. Exact Structural Inventory of `library/arxiv-math-9905075v2`

H. Murakami & J. Murakami, *The colored Jones polynomials and the simplicial volume of a knot*, Acta Mathematica **186**(1) (2001), 85–104 (`DOI: 10.1007/BF02392716`; `arXiv:math/9905075v2`, 18 pp., 5 extracted section files):

| Section (`library/arxiv-math-9905075v2/sections/`) | Numbered Statements & Exact Content |
|---|---|
| `sec-front-matter.md` (pp. 1–2) | Abstract & roadmap (§1–§5). |
| `sec-000-1-preliminaries.md` (§1, pp. 2–3) | Enhanced Yang–Baxter operators $S = (R, \mu, \alpha, \beta)$ and $(1,1)$-tangle operator trace $T_{S,1}(\xi)$. |
| `sec-001-2-the-intersection-of-the-generalized-alexander.md` (§2–§3, pp. 3–10) | **Theorem 2.1**: Akutsu–Deguchi–Ohtsuki invariant $\Phi_N(L, (N-1)/2)$ equals the normalized $N$-colored Jones polynomial $J_N(L)$ at $t = s^2 = \exp(2\pi i / N)$. **Remark 2.2** (Deguchi). **Proposition 3.1**: Explicit four-case hypergeometric entry formula for the Vandermonde-conjugated colored-Jones $\check{R}$-matrix $\tilde{R}_J = (W \otimes W)(\mathrm{id} \otimes D) R_J (\mathrm{id} \otimes D^{-1})(W^{-1} \otimes W^{-1})$. |
| `sec-002-4-kashaevs-r-matrix-and-his-invariant.md` (§4, pp. 10–15) | **Proposition 4.1**: Four-case entry formula for Kashaev's $\check{R}$-matrix $R_K$. **Proposition 4.2**: $R_K = s^{-(N+1)(N-3)/2} \tilde{R}_J$. **Lemma 4.3**: Charge-conservation intertwining $(\mathrm{id}\otimes D)R_J(\mathrm{id}\otimes D^{-1}) = (D^{-1}\otimes \mathrm{id})R_J(D\otimes \mathrm{id})$. **Proposition 4.4**: $R_K$ satisfies the Yang–Baxter equation. **Lemmas 4.5–4.8**: Enhanced YB operator equivalence $S_K = (R_K, \mu_K, -s, 1) \simeq S_J$. **Theorem 4.9**: For every link $L$ and integer $N \ge 2$, $\langle L\rangle_N = J_N(L)$. |
| `sec-003-5-relation-between-the-simplicial-volume-and-the.md` (§5 & App. A, pp. 15–18) | **Conjecture 5.1 (Volume Conjecture)**: For every knot $K$, $\|K\| = \frac{2\pi}{v_3} \lim_{N\to\infty} \frac{\log |J_N(K)|}{N}$ (real modulus only). **Remark 5.2**: Torus knots have vanishing limit (citing Kashaev–Tirkkonen private communication and Morton's formula). **Remark 5.3**: Fails for split links ($J_N = 0$). **Conjecture 5.4** (Vassiliev unknot faithfulness) and **Lemmas 5.5–5.6** proving Conjecture 5.1 $\implies$ Conjecture 5.4. **Remark 5.7** (Melvin–Morton–Rozansky). **Lemma A.1**: Quantized Pascal product formulas for $S(\alpha,\beta)$ and $T(\alpha,\beta)$. |

**What `murakami-murakami2001` does NOT contain (verified by exhaustive search of all 5 section files):**
1. **No asymptotic proof of the Volume Conjecture for $4_1$**: §5 (p. 15, lines 14–23) explicitly notes only that Kashaev found numerical agreement for $4_1, 5_2, 6_1$. The rigorous proof of $\lim_{N\to\infty}\frac{2\pi}{N}\log|J_N(4_1; e^{2\pi i/N})| = \mathrm{Vol}(4_1) = 2\,\mathrm{Cl}_2(\pi/3)$ is due to T. Ekholm with published proofs in Andersen–Hansen (`andersen-hansen2006`, `library/arxiv-math-0506456v1`) and Murakami (`murakami2008-acta-vietnam`, `library/0803219` §2 & §3, Theorem 3.1).
2. **No Chern–Simons / complexified volume $\mathrm{Vol}(K) + i\,\mathrm{CS}(K)$**: Conjecture 5.1 takes the real modulus $\log|J_N(K)|$; the complexification removing $|\cdot|$ is Murakami, Murakami, Okamoto, Takata & Yokota (2002), *Experiment. Math.* **11**(3), 427–435 (`murakami-murakami-okamoto-takata-yokota2002`, cited as Conjecture 2.2 `[49]` in `library/0803219`).
3. **No Habiro ring $\widehat{\mathbb{Z}[q]}$ or Ohtsuki $\kappa$-tower expansion**: Those belong to `habiro2002` / `habiro2008` and `ohtsuki2016` / `andersen-hansen2006`, respectively.

---

## 2. Audit Results Across All 81 Non-Generated Source Files

All 81 `.md`, `.ts`, `.lean`, and `.py` files matching `git grep murakami-murakami2001` were audited:

### A. Clean Citers (62 files — no changes needed)
- **55 `.ts` / `.md` / `.lean` / `.py` sites** cite `[kashaev1997, murakami-murakami2001]` accurately for the colored-Jones reformulation ($\langle L\rangle_N = J_N(L)$, Theorem 4.9) and/or the Simplicial Volume Conjecture statement (Conjecture 5.1).
- **2 Python producer header comments** (`computations/habiro_interpolation_wlambda.py:62` and `computations/mu_p_pin_sensitivity_map.py:35`) carry a loose parenthetical `(Habiro ring / root rigidity)`. Both scripts own committed witnesses (`computations/habiro-interpolation-wlambda.witness.json` and `computations/mu-p-pin-sensitivity-map.witness.json`) keyed by `scriptHash`; they are intentionally left untouched so witness provenance is not dirtied for a comment-only gloss, while their 4 downstream Lean modules are updated below.
- **5 bibliography / schema / index sites** (`folio/references/murakami-murakami2001.json`, `library/INDEX.md`, historical duplicate notes).

### B. Misattributions & Stale Locators Fixed (19 source files)
1. **`4_1` / $3_1$ Proof Attribution (`appendix-surreals/`, `folio/schema/references.ts`)**:
   - `folio/quantum-observable-universe/appendix-surreals/b1-figure-8-row-theorem.{ts}` & `b1-figure-8-row-theorem-proof.{ts,md}`: Cited `[murakami-murakami2001]` specifically for Theorem 4.9 ($\langle 4_1\rangle_N = J_{4_1}^{(N)}(e^{2\pi i/N})$), added `[andersen-hansen2006, murakami2008-acta-vietnam]` for the proved saddle-point limit $\mathrm{Vol}(S^3\setminus 4_1) = 2\,\mathrm{Cl}_2(\pi/3)$, and wired reciprocated `of:` / `proofs:`.
   - `folio/quantum-observable-universe/appendix-surreals/kashaev-surreal.{ts,md}`: Separated `[Theorem 4.9, Conjecture 5.1]{murakami-murakami2001}` (reformulation) from the proved $4_1$ limit (`[andersen-hansen2006, murakami2008-acta-vietnam]`) and proved $3_1$ torus-knot limit (`[murakami2004a, murakami2008-acta-vietnam]`).
   - `folio/schema/references.ts:1288`: Updated inline header comment from `(Volume Conjecture proof)` to `(Theorem 4.9 <L>_N = J_N(L) & Conjecture 5.1)`.
2. **Complexified Volume $\mathrm{Vol}(K) + i\,\mathrm{CS}(K)$ Attribution**:
   - Registered Crossref-verified `folio/references/murakami-murakami-okamoto-takata-yokota2002.json` (`DOI: 10.1080/10586458.2002.10504485`).
   - Updated `folio/quantum-observable-universe/lean/QOU/Nuclear/ImQDecayLinearResponse.lean:25`, `folio/quantum-observable-universe/lean/QOU/Nuclear/OhtsukiTowerBarParity.lean:38`, `folio/quantum-observable-universe/mass-endomorphism/mass-modulus-em-phase-color-grading.{ts,md}`, and `folio/quantum-observable-universe/braids-and-knots/self-dual-higgs-real-volume.{ts,md}`.
3. **Habiro Ring vs Root-of-Unity Specialization & Ohtsuki Asymptotic Glosses (`.lean`)**:
   - Updated `folio/quantum-observable-universe/lean/BraidKnotOctonion/PinRobustnessOfRatios.lean:44`, `BraidKnotOctonion/PolynomialShadowRigidity.lean:84`, `QCalculus/BWVacuumRowHabiroBoundaryData.lean:42`, and `QCalculus/BWVacuumRowHabiroRigidity.lean:37` to cite `Theorem 4.9 & Conjecture 5.1` alongside `[habiro2008]`.
   - Updated `folio/quantum-observable-universe/mass-theory/algebraic-geometric-dilog-equivalence.lean:204, 296` to separate `[murakami-murakami2001] Conjecture 5.1` from `[ohtsuki2016], [andersen-hansen2006]`.
   - Updated `folio/quantum-observable-universe/lean/MathlibExt/NonAbelianStokes.lean:805` (recording `arxiv-math-9905075v2` as held) and `computations/volume-def-reconcile.lean:68, 78` (adding `Theorem 4.9` and `Conjecture 5.1`).

---

## 3. Sibling Held Murakami Library Entries (`qou-mzv5` & `murakami2000yokota`)

1. **`library/0803219` (`Bean qou-mzv5`)**: Confirmed already registered (`2026-11-15`) as `folio/references/murakami2008-acta-vietnam.json` (*An introduction to the volume conjecture and its generalizations*, Acta Math. Vietnam. **33**(3), 219–253, 2008, `status: completed` on `beans`).
2. **`library/arxiv-math-0008027v1` (`murakami2000yokota`)**: `folio/references/murakami2000yokota.json` noted *"Held in full at library/arxiv-math-0008027v1/"* in prose while missing its structured `"library"` block; wired `"library": { "docId": "arxiv-math-0008027v1", "dir": "library/arxiv-math-0008027v1", "pages": 21, "sections": 7, "arxiv": "math/0008027v1" }`.
