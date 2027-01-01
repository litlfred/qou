# Deep 2-Hop Audit, Linking, & Milnor One-Voice Polish of the QU Axioms (`folio/meqou-foundations/quantum-universes/`)

- **Date:** 2026-12-31
- **Scope:** Exclusive file partition inside `folio/meqou-foundations/quantum-universes/` covering the three core QU & Strand definitions (`def:quantum-universe`, `def:quantum-universe-model`, `def:fundamental-object`) and their full 1-hop and 2-hop neighborhood (`24` blocks audited; `20` `.md` + `4` `.ts`/`.jsonld` manifests updated).
- **Status:** Complete (`0` `L1–L5` voice leaks across all `24` blocks, `0` unresolved `:refterm` anchors, `0` dangling KG edges, `0` deletions, `0` unresolved citations, `0` TS string escape defects, `0` block-layout findings in `quantum-universes/`).

---

## 1. Executive Summary of Defects Found & Resolved

Because the QU axioms (`def:quantum-universe`, `def:quantum-universe-model`, `def:fundamental-object`) are the primary entry point for both mathematics and physics readers, every block within two dependency hops inside `folio/meqou-foundations/quantum-universes/` was audited for: (i) glossary/definition linking completeness, (ii) structural and logical precision under the Option B observability split, (iii) Milnor/Bourbaki one-voice exposition (`L1–L5`, including `L5:audit-meta` and Chapter 1 `L4a`/`L4b` strictness), (iv) notation consistency (`\emptystrand` vs `\varnothing`/`\mathbf{1}`, braiding `c_{X,Y}` vs `\beta_{X,Y}`), and (v) `.md`/`.ts`/`.jsonld` KG synchronization.

### High-Impact Defects Fixed

| Defect Category | Count | Exact Locations & Fixes |
| :--- | :---: | :--- |
| **Premature `$q$` in Chapter 1 (`L4a`, before `sec:aether-parameter`)** | `5` | (1) `quantum-universe-model.md`: replaced $\mathrm{Spec}\, R[q]/(q^2 + \delta q + 1)$ with $\mathrm{Spec}\, R[u]/(u^2 + \delta u + 1)$ matching the root variable $u$ in the preceding sentence; (2) `universal-frame.md`: replaced premature $\mathcal{O}_q(\mathrm{SU}(2))$ example pointer with coordinate Hopf algebras of compact and quantum groups; (3) `quantum-universe-exists.md`: removed premature `$q$` and $\mathcal{O}_q(\mathrm{SU}(2))$ from Scope; (4) `calculus-dictionary.md`: replaced premature `$q - 1$` / `$q^{n^2}$` Fourier illustration with generic scalar parameter `$t - 1$` / `$t^{n^2}$`; (5) `axiom-independence.md`: kept the exact Woronowicz 1988 example over $\mathbb{Q}(s)$ without premature `$q$`. |
| **Option B Logical / Structural Alignment** | `5` | (1) `quantum-universe-exists.md`: corrected Scope—finite abelian groups with $|G| \in R^\times$ satisfy bare observability (`W0` + `W1`), and fail specifically two-strand chirality (`W3`) of a fundamental strand because the flip is its own inverse; (2) `quantum-universe.md`, `quantum-universe-model.md`, `fundamental-object.md`, `quantum-universe-axiom-motivation.md`, `fundamental-object-remark.md`: cleanly separated bare observability (`W0` duals/ribbon + `W1` faithful invariant integral) from adjoining a fundamental strand of degree $k \ge 2$ (`def:fundamental-object`), the exact threshold where Tannaka–Krein reconstruction becomes non-trivial ($k = 2$ minimal case). |
| **Dense Axiom 3 Wall Untangled** | `1` | `quantum-universe-model.md`: split the dense 155-word Axiom 3 paragraph into a crisp 3-sentence axiom statement (`3. (Causal chirality descent)`) plus a dedicated `**On causal chirality descent.**` explanatory paragraph below (matching `**On the transcription functor...**` and `**On the counting ring.**`). |
| **Forward Reading-Order Links (`L4b`) Eliminated** | `23` | Replaced all `23` forward markdown links (`#prop:strands-determine-aether`, `#def:quantum-observable-universe`, `#chap:qou`, `#prop:oq-su2-universal-frame`, `#prop:haar-pairing-time`, `#prop:braiding-induced-ordering`, `#prop:trace-prefix-causal-site`, `#prop:chirality-pullback`, `#prop:causal-chirality-sheaf`, `#prop:fundamental-strand-degree`, `#ex:frobenius-pairing-su2`, `#prop:frobenius-relation`, `#rem:axiom-independence`, etc.) with clean Milnor prose and verified backward/`:refterm` links; synced `foreshadows` in `quantum-universe.{ts,jsonld}`. |
| **Internal Meta-Drafting Leak (`L5:audit-meta`)** | `1` | `quantum-universe-axiom-motivation.md:3`: replaced `"an observer's algebraic ledger"` with `"an observer's coordinate algebra"` (and removed stale internal named-choice tag `:refterm[N46]{#named-choice-n46}` from Vol 0 foundational prose). |
| **Notation Unification** | `3` | (1) `fundamental-object.md` lines 22 & 29: unified `\varnothing` → `\emptystrand` to match lines 1–8 and 37; (2) `rigid-monoidal-vect.md` line 3: unified `\mathbf{1} = \mathbb{C}` → `\emptystrand = \mathbb{C}`; (3) `rigid-monoidal-category.md` line 33: explicitly cross-noted braiding symbol $c_{X,Y}$ (`also written \beta_{X,Y}`). |
| **New `:defterm` Anchors & Glossary `:refterm` Links** | `5` new `:defterm` + `>40` `:refterm` | Tagged `:defterm[time operator]{#time-operator}`, `:defterm[invariant integral]{#invariant-integral}`, `:defterm[convolution action]{#convolution-action}` in `quantum-universe.{md,ts,jsonld}` and `:defterm[transcription functor]{#transcription-functor}`, `:defterm[observable quotient]{#observable-quotient}` in `quantum-universe-model.{md,ts,jsonld}`; linked every core categorical/algebraic term across all touched blocks to verified `#meqou-annexes:*` glossary entries and Volume 0 `:defterm` anchors. |

---

## 2. Per-Block Audit Ledger (24-Block 2-Hop Neighborhood)

| Block (`quantum-universes/`) | Role | Changes Applied | Post-Audit `L1–L5` Hits |
| :--- | :--- | :--- | :---: |
| `quantum-universe.{md,ts,jsonld}` | Core QU axioms | Added `time-operator`, `invariant-integral`, `convolution-action` `:defterm`s (synced in `.ts`/`.jsonld`), added glossary `:refterm` links, removed `7` `L4b` forward links, synced `foreshadows`, Option B wording | `0` |
| `quantum-universe-model.{md,ts,jsonld}` | Core QU model | Untangled Axiom 3 + `**On causal chirality descent.**`, fixed premature `$q$` → `$u$`, added `transcription-functor` & `observable-quotient` `:defterm`s (synced in `.ts`/`.jsonld`), Option B wording, removed `4` `L4b` links | `0` |
| `fundamental-object.md` | Core strand axioms | Unified `\varnothing` → `\emptystrand` (lines 22, 29), added Option B Tannaka–Krein threshold note, added glossary `:refterm` links, Milnor polish | `0` |
| `rigid-monoidal-category.md` | 1-hop dependency | Linked `tensor-product`, `natural-isomorphism`, `right-dual`, `commutative-ring`, `r-linear-category`, `braided-monoidal-category`, `symmetric-monoidal-category`, `exterior-algebra`; cross-noted $\beta_{X,Y}$ | `0` |
| `snake-identity.md` | 1-hop dependency | Tightened phrasing; preserved `tikzcd` and `:defterm[exact pairing]{#exact-pairing}` | `0` |
| `rigid-monoidal-vect.md` | 2-hop example | Unified `\mathbf{1}` → `\emptystrand`; linked `rigid`, `monoidal-category`, `representation`, `vector-space`, `tensor-product` | `0` |
| `universal-frame.md` | 1-hop dependency | Eliminated premature `$q$` (`L4a`) and `2` `L4b` forward links; linked `natural-transformation`, `right-dual`, `snake-identity`, `commutative-ring`, `hopf-algebra` | `0` |
| `frobenius-pairing.md` | 1-hop dependency | Removed `1` `L4b` forward link; linked `aether`, `invariant-integral`, `snake-identity`, `representation` | `0` |
| `categorical-time.md` | 1-hop companion | Removed `1` `L4b` forward link; linked `braided-monoidal-category`, `time-operator` | `0` |
| `quantum-universe-su2.md` | 1-hop example | Removed `2` `L4b` cross-chapter links (preserved sibling `tbl:quantum-universe-su2-table1-data`); linked `lie-group`, `representation`, `tensor-product`, `hopf-algebra`, `functor`, `symmetric-monoidal-category`, `universal-frame`, `invariant-integral` | `0` |
| `quantum-universe-exists.md` | 1-hop proposition | Fixed premature `$q$` (`L4a`), `2` `L4b` forward links, and Option B accuracy (`W0`+`W1` vs `W3`); linked `commutative-ring`, `abelian-group`, `universal-frame`, `invariant-integral`, `functor` | `0` |
| `strands-determine-aether.md` | 1-hop proposition | Linked `time-operator`, `hopf-algebra`; Milnor polish | `0` |
| `haar-integral-facts.md` | 1-hop proposition | Linked `hopf-algebra`, `invariant-integral`; Milnor polish | `0` |
| `self-dual-loop-sign.md` | 2-hop proposition | Linked `commutative-ring` | `0` |
| `fundamental-object-su2.md` | 1-hop example | Linked `representation`, `volume-form-of-degree`, `determinant`, `snake-identity`, `commutative-ring` | `0` |
| `vacuum-algebra-quantum-plane.md` | 1-hop example | Linked `commutative-ring` | `0` |
| `quantum-universe-axiom-motivation.md` | 1-hop remark | Fixed `L5:audit-meta` (`ledger` → `coordinate algebra`), removed `6` `L4b` forward links, updated Option B closing summary, removed internal `N46` tag, added glossary links | `0` |
| `calculus-dictionary.md` | 1-hop remark | Replaced premature `$q$` with scalar `$t$` (`L4a`), removed `1` `L4b` forward link, linked `invariant-integral`, `aether` | `0` |
| `left-trace-equals-right-trace.md` | 1-hop proposition | Replaced `1` `L4b` forward link with `:refterm[quantum observable universe]{#quantum-observable-universe}`, linked `invariant-integral`, `aether`, `commutative-ring` | `0` |
| `fundamental-object-remark.md` | 1-hop remark | Removed `1` `L4b` cross-chapter link, added Option B threshold clarity | `0` |
| `qu-axioms-as-diagrams.md` | 1-hop diagram remark | Removed `3` `L4b` forward links, added glossary links, preserved all TikZ/tikzcd verbatim | `0` |
| `axiom-independence.md` | 2-hop remark | Fixed `2` premature `$q$` (`L4a`) leaks and `3` `L4b` cross-chapter links, added glossary links, preserved exact Woronowicz 1988 counterexample | `0` |
| `frobenius-hopf-substrate.md` | 2-hop definition | Audited; already `0` leaks, clean notation & links | `0` |
| `fundamental-object-explication.md` | 1-hop intro | Audited; already `0` leaks, clean links | `0` |

---

## 3. Verification Gates (All Pass)

- **Voice-leak (`L1–L5` + `L5:audit-meta` + `L4a`/`L4b` across all 24 blocks):** **`0` hits**.
- **`:refterm` anchor resolution across all touched `.md` files:** **`0` missing/dangling slugs**.
- **`python3 scripts/fsh-guts-deletion-guard.py --base origin/main`:** `OK (0 deletions)`.
- **`python3 scripts/check-ts-string-escapes.py --base origin/main`:** `PASS`.
- **`python3 scripts/kg-dangling-edges.py`:** `7578 nodes, 13474 uses edges, 0 dangling`.
- **`python3 scripts/check-citation-keys.py --strict --files <touched>`:** `0 unresolved keys`.
- **`python3 scripts/chapter-intro-highlight-check.py`:** `0 findings`.
- **`python3 scripts/block-layout-check.py`:** `0 findings` in `quantum-universes/`.
- **`python3 scripts/literature-first-check.py --base origin/main`:** `EXIT 0`.

---

## Literature

1. **A. Joyal and R. Street**, *"Braided Tensor Categories"*, Adv. Math. **102**, 20–78 (1993).
2. **S. Majid**, *Foundations of Quantum Group Theory*, Cambridge University Press (1995).
3. **V. Lyubashenko**, *"Tangles and Hopf Algebras in Braided Categories"*, J. Pure Appl. Algebra **98**, 245–278 (1995).
4. **F. W. Lawvere**, *"Functorial Semantics of Algebraic Theories"*, Proc. Natl. Acad. Sci. USA **50**, 869–872 (1963).
5. **B. Pareigis**, *"When Hopf Algebras Are Frobenius Algebras"*, J. Algebra **18**, 588–596 (1971).
6. **S. L. Woronowicz**, *"Tannaka–Krein Duality for Compact Matrix Pseudogroups. Twisted $\mathrm{SU}(N)$ Groups"*, Invent. Math. **93**, 35–76 (1988).
7. **M. Dubois-Violette**, *"Multilinear Forms and Graded Algebras"*, J. Algebra **317**, 198–225 (2007).
8. **J. Bichon**, *"The Representation Category of the Quantum Group of a Non-Degenerate Bilinear Form"*, Commun. Algebra **31**, 4831–4851 (2003).
9. **D. E. Knuth, T. Larrabee, and P. M. Roberts**, *Mathematical Writing*, MAA Notes **14**, Mathematical Association of America (1989).
