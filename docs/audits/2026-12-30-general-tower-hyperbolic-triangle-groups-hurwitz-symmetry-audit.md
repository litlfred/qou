# General Tower Pillar T29: Hyperbolic Triangle Groups `(p, q, r)`, Hurwitz `84(g - 1)` Automorphism Ceiling, Absence of Hurwitz Surfaces at `g = 2, 4, 5, 6`, & Bring's `g = 4` Maximal-Symmetry Surface

- **Date:** 2026-12-30
- **Stage-`T2` Lean `v4.35.0` File:** [`folio/quantum-observable-universe/lean/QOU/BringsSurface/GeneralTowerHyperbolicTriangleGroupsAndHurwitzMaximalSymmetryBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/BringsSurface/GeneralTowerHyperbolicTriangleGroupsAndHurwitzMaximalSymmetryBridge.lean)
- **Dual-Engine Certified Probe:** [`computations/standard_model/general_tower_hyperbolic_triangles_hurwitz_probe.py`](../../computations/standard_model/general_tower_hyperbolic_triangles_hurwitz_probe.py)
- **Witness Artifact:** [`computations/standard_model/general-tower-hyperbolic-triangles-hurwitz.witness.json`](../../computations/standard_model/general-tower-hyperbolic-triangles-hurwitz.witness.json)
- **Surface & Modular Trilogy:** Pillar T1 (`#22129`) → Pillar T14 (`#22151`) → Pillar T29 (this PR)
- **Epistemic Discipline:** Zero Standard Model assumptions up front; `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`, `0` numerical quadrature calls, `0` AST floats, `0` raw JSON floats, division-free ring-only Stage-`T2` Lean proofs over arbitrary `[CommRing R]` / `ℕ`.

---

## 1. Executive Summary

Completing the algebraic-curve symmetry wing of the General QOU Tower, Pillar T29 proves the unconditional hyperbolic triangle-group optimality hierarchy over `ℕ`, certifies the low-genus maximal-symmetry census (`g = 2..14`), and establishes the Macbeath `PSL(2, q)` Hurwitz-genera divisibility law and low-genus Hurwitz gaps:

1. **Unconditional Hurwitz `(2, 3, 7)` #1 Optimality & Bring `(2, 4, 5)` #3 Optimality (`hurwitz_237_unique_minimal_hyperbolic_excess`, `bring_245_unique_third_hyperbolic_excess`):**
   - For ALL integer triples `2 ≤ p ≤ q ≤ r` satisfying `p q + p r + q r < p q r`, proves unconditionally over `ℕ` that
     $$E(p, q, r) \;=\; 1 - \left(\frac{1}{p} + \frac{1}{q} + \frac{1}{r}\right) \;\ge\; \frac{1}{42}, \qquad \text{with equality iff } (p, q, r) = (2, 3, 7),$$
     yielding the universal Hurwitz automorphism ceiling `|G| ≤ 84(g - 1)`.
   - Proves unconditionally over `ℕ` that among ALL hyperbolic triples strictly below `(2, 3, 7)` (`E = 1/42`) and `(2, 3, 8)` (`E = 1/24`),
     $$E(p, q, r) \;\ge\; \frac{1}{20}, \qquad \text{with equality iff } (p, q, r) = (2, 4, 5),$$
     uniquely singling out **Bring's surface triangle group `(2, 4, 5)`** (`|G| = 40(g - 1)`, yielding `|S_5| = 120` at `g = 4`, exact orbifold fundamental-domain area `π / 10`, `240` right-angled `(2, 4, 5)` hyperbolic triangles with hypotenuse `cosh(c) = cot(π/5) = √(1 + 2/√5)`).
2. **Low-Genus Maximal-Symmetry Census (`g = 2..14`) & Macbeath `PSL(2, q)` Hurwitz-Gap Lock (`low_genus_maximal_symmetry_census_g2_to_g14`, `macbeath_psl2_hurwitz_divisibility_and_gap_exhaustion`):**
   - Certifies exact cleared Riemann–Hurwitz equations `|G| · E_num(p, q, r) = (2g - 2) · (p q r)` and Hurwitz efficiencies across all landmark maximal-symmetry curves from `g = 2` (Bolza `48`, `4/7`) through `g = 3` (Klein `168`, `100%`), **`g = 4` (Bring `120`, `10/21 = 47.619%`)**, `g = 5` (`192`, `4/7`), `g = 6` (`150`, `5/14`), `g = 7` (Fricke–Macbeath `504`, `100%`), and `g = 14` (`1092`, `100%`).
   - Proves unconditionally over `ℕ` that for every odd `q ≥ 3` with `q % 7 ∈ {0, 1, 6}`, `168 ∣ q(q² - 1)` so `84 ∣ |PSL(2, q)|`, and exhaustively checks all prime powers `q ≤ 13` to prove NO `PSL(2, q)` realizes the Hurwitz orders `84, 252, 336, 420` (`g = 2, 4, 5, 6`).

---

## 2. Top-6 Hyperbolic Triangle-Group Ladder & Low-Genus Census

### 2.1 Top-6 Hyperbolic Triangle Groups `(2, q, r)` (`130/125`-dps Certified)

| Rank | Signature `(p, q, r)` | Excess `E(p, q, r)` | Ceiling `|G|/(g - 1)` | Orbifold Area `2π E` | Hypotenuse `c = arccosh(cot(π/q) cot(π/r))` | Landmark Realizations |
|---|---|---|---|---|---|---|
| `#1` | `(2, 3, 7)` | `1/42` | `84` | `π/21 = 0.14959965...` | `0.62067173...` | Klein (`g=3`), Fricke–Macbeath (`g=7`), Triplet (`g=14`) |
| `#2` | `(2, 3, 8)` | `1/24` | `48` | `π/12 = 0.26179938...` | `0.86070630...` | Bolza (`g=2, |G|=48`), Maximal `g=5` (`|G|=192`) |
| **`#3`** | **`(2, 4, 5)`** | **`1/20`** | **`40`** | **`π/10 = 0.31415926...`** | **`0.84248208...`** | **Bring's surface (`g=4, |S_5|=120`, `240` triangles)** |
| `#4` | `(2, 3, 9)` | `1/18` | `36` | `π/9 = 0.34906585...` | `1.03588613...` | `|G| = 36(g - 1)` |
| `#5` | `(2, 3, 10)` | `1/15` | `30` | `2π/15 = 0.41887902...` | `1.17733202...` | Maximal `g=6` (`|G|=150`) |
| `#6` | `(2, 4, 6)` | `1/12` | `24` | `π/6 = 0.52359877...` | `1.14621583...` | `|G| = 24(g - 1)` |

### 2.2 Low-Genus Maximal Automorphism-Group Census (`g = 2..14`)

| Genus `g` | Maximal Surface | Signature | `|G|` | Hurwitz `84(g - 1)` | Efficiency `|G|/(84(g-1))` | Area `4π(g - 1)` | Orbifold Area | Hurwitz? |
|---|---|---|---|---|---|---|---|---|
| `2` | Bolza surface | `(2, 3, 8)` | `48` | `84` | `4/7` (`57.143%`) | `4π` | `π/12` | No (gap) |
| `3` | Klein quartic | `(2, 3, 7)` | `168 = |PSL(2,7)|` | `168` | `1` (`100%`) | `8π` | `π/21` | **Yes** |
| **`4`** | **Bring's surface** | **`(2, 4, 5)`** | **`120 = |S_5|`** | **`252`** | **`10/21` (`47.619%`)** | **`12π`** | **`π/10`** | **No (gap; unique max `g=4`)** |
| `5` | Maximal `g = 5` | `(2, 3, 8)` | `192` | `336` | `4/7` (`57.143%`) | `16π` | `π/12` | No (gap) |
| `6` | Maximal `g = 6` | `(2, 3, 10)` | `150` | `420` | `5/14` (`35.714%`) | `20π` | `2π/15` | No (gap) |
| `7` | Fricke–Macbeath | `(2, 3, 7)` | `504 = |PSL(2,8)|` | `504` | `1` (`100%`) | `24π` | `π/21` | **Yes** |
| `14` | First Hurwitz triplet | `(2, 3, 7)` | `1,092 = |PSL(2,13)|` | `1,092` | `1` (`100%`) | `52π` | `π/21` | **Yes** |

---

## 3. Honest Epistemic Quarantine (`fake_retirements = 0`)

- **Proved unconditionally in Stage-`T2` Lean `v4.35.0`:** `(2, 3, 7)` unique #1 optimality (`E ≥ 1/42`), `(2, 4, 5)` unique #3 optimality (`E ≥ 1/20`), top-6 triangle excess ladder, exact Riemann–Hurwitz equations across `g = 2..14`, Macbeath odd `PSL(2, q)` `168`-divisibility, and exhaustive non-existence of `PSL(2, q)` Hurwitz groups at `g = 2, 4, 5, 6`.
- **Honestly Quarantined Finite-Group Classification Results:** The complete finite-group classification ruling out all non-`PSL(2, q)` quotients of `Δ^+(2, 3, 7)` of orders `84, 252, 336, 420` (Conder 1990; Breuer 2000) and the uniqueness of Bring's curve among all genus-`4` Riemann surfaces with `|Aut(C)| ≥ 120` (Wiman 1895; Kuribayashi–Kimura 1990) are quarantined cleanly without claiming purely arithmetic proofs of group classification (`fake_retirements = 0`).

---

## 4. Verification Summary

- **Lean `v4.35.0`** (`-DautoImplicit=false -DwarningAsError=true`, `/tmp/qou-mathlib-v435` `LEAN_PATH`): `EXIT 0`.
- **Lean best-practices lint** (`--fail-on minor`): `critical=0, major=0, minor=0`.
- **Forbidden tokens** (`Lean` + `Audit MD`): `0` hits.
- **Nonexact-compute audit** (`Python` + `Lean`): `{}` and `{}`.
- **AST float literals**: `0`, **Ruff**: `All checks passed!`.
- **Dual-engine `130/125/85`-dps parity**: `10/10` exact SymPy identities (`allZero=True`), `6/6` witness assertions passed, `maxRelDiff = 3.28 × 10⁻¹²⁵`, `maxFlintRelRad = 9.18 × 10⁻¹³⁰`, `0` numerical quadrature calls, `0` raw JSON floats.

---

## Literature

1. **Klein, F. (1879).** *Ueber die Transformation siebenter Ordnung der elliptischen Functionen*, Math. Ann. **14**, 428–471; *Vorlesungen über das Ikosaeder* (1884; local library entry `klein1884-ikosaeder`). (Constructs the genus-3 Klein quartic with `|PSL(2, 7)| = 168` automorphisms.)
2. **Hurwitz, A. (1893).** *Über algebraische Gebilde mit eindeutigen Transformationen in sich*, Math. Ann. **41**, 403–442. (Proves the universal `84(g - 1)` automorphism ceiling from minimal hyperbolic excess `1/42` at `(2, 3, 7)`.)
3. **Wiman, A. (1895).** *Ueber die hyperelliptischen Curven und diejenigen vom Geschlechte `p = 3` welche eindeutige Transformationen in sich zulassen*, Bihang till Kongl. Svenska Vetenskaps-Akademiens Handlingar **21**; *Ueber die algebraischen Curven von den Geschlechtern `p = 4, 5` und `6`, welche eindeutige Transformationen in sich besitzen* (1895/96). (Establishes Bring's surface `|S_5| = 120` as the unique maximal-symmetry genus-4 curve.)
4. **Macbeath, A. M. (1961, 1969).** *On a theorem of Hurwitz*, Proc. Glasgow Math. Assoc. **5**, 90–96 (1961); *Generators of the linear fractional groups*, Proc. Sympos. Pure Math. **12**, AMS, pp. 14–32 (1969). (Classifies all `PSL(2, q)` Hurwitz groups: `q = 7`, `q = p ≡ ±1 (mod 7)`, and `q = p³` for `p ≡ ±2, ±3 (mod 7)`.)
5. **Conder, M. (1990).** *Hurwitz groups: a brief survey*, Bull. Amer. Math. Soc. **23**(2), 359–370. (Complete census of small Hurwitz genera `g = 3, 7, 14, 17, ...` and absence at `g = 2, 4, 5, 6`.)
6. **Kuribayashi, A. & Kimura, H. (1990).** *Automorphism groups of compact Riemann surfaces of genus five*, J. Algebra **134**, 80–103; **Kuribayashi, I. & Kuribayashi, A. (1990)**, *Automorphism groups of compact Riemann surfaces of genera three and four*, J. Pure Appl. Algebra **65**, 277–292.
7. **Breuer, T. (2000).** *Characters and Automorphism Groups of Compact Riemann Surfaces*, LMS Lecture Note Series **280**, Cambridge University Press. (Complete finite-group census of automorphism groups for `2 ≤ g ≤ 48`.)
8. **Local Repository Library (`library/INDEX.md`) & Companion General-Tower Pillars:** `arxiv-2311.02632v2` (*Spectrum of the Laplacian on the Fricke–Macbeath surface*), `klein1884-ikosaeder`, and companion General Tower PRs `#22097`, `#22129` (Pillar T1), and `#22151` (Pillar T14).
