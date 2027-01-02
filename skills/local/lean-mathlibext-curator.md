---
name: lean-mathlibext-curator
roles: [collaborator, owner]
description: >
  Curate QOU's non-QOU-specific Lean 4 mathematics under the Two-Tier Community
  Contribution Architecture: Tier A (`MathlibExt` selective `mathlib4` core PR
  candidates) and Tier B (6 standalone Lean Reservoir `lean_lib` community
  packages: `HeckeTemperleyLieb`, `TwistedFrobeniusHopf`, `ToricConicOpt`,
  `CompactQuantumMetrics`, `QCalculus`, `BraidKnotOctonion`). Enforces strict
  zero-`QOU.*` upward imports, §7c base-ring generality, and Mathlib4 style via
  `scripts/lean-best-practices-lint.py` and `scripts/lean-kg-detangler.py`.
allowed-tools: Read Edit Write Bash Grep Glob
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/change-set.schema.json
---

# Two-Tier `Mathlib4` & Lean Reservoir Community Curator (`lean-mathlibext-curator`)

## 1. Architectural Role (Supersedes Single-File `QOU/MathlibExt.lean`)

QOU no longer stages reusable mathematics in a single 5-section `QOU/MathlibExt.lean` file. Instead, all non-QOU-specific mathematics (`~1,680` pure-math modules) is curated into a **Two-Tier Community Contribution Architecture** (Epic `qou-lnkg`, [`docs/audits/2026-11-23-lean-kg-detangler-and-reservoir-options.md`](../../docs/audits/2026-11-23-lean-kg-detangler-and-reservoir-options.md)):

### Tier A — Selective `leanprover-community/mathlib4` Core PR Staging (`MathlibExt`)
Small, foundational, domain-general lemmas that belong directly inside monolithic `mathlib4`:
- `List` / `Finset` / permutation / sort / `foldl`–`foldr` `Monoid` plumbing (`QOU/MathlibExt.lean` §1–§3)
- General linear algebra & matrix lemmas (`CauchyBinet`, `FrobeniusInnerProduct`, `EndBaseChange`, `EndSemisimple*`)
- Elementary ordered-field & `Real.sqrt` / `Real.rpow` / convexity / trapezoid bounds (`ConcaveOnSum`, `CorrectedTrapezoid`, `QOU/MathlibExt.lean` §4)
- General complex/analytic & Čech nerve infrastructure (`ArgumentPrinciple*`, `DoublyPeriodicLiouville`, `Borel*` resummation, `Clausen`, `DirichletL`, `Polylogarithm`, general `Cech*` colimits)

Every Tier-A declaration MUST carry a machine-readable upstream destination tag in its docstring:
```lean
/-- Sorting a list preserves its sum over any `AddCommMonoid`.

    TODO upstream: `Mathlib.Algebra.BigOperators.Group.List` — permutation invariance of `List.sum`. -/
```

### Tier B — 6 Standalone Lean Reservoir Community `lean_lib` Packages
Cohesive, specialized mathematical theories designed as standalone **Lean Reservoir** community libraries depending **only** on `Mathlib` (and `UGB` where applicable) with **strictly zero `QOU.*` model imports**:

| # | Reservoir `lean_lib` Target | Mathematical Scope |
|---:|---|---|
| 1 | **`HeckeTemperleyLieb`** | Iwahori–Hecke $H_n(q)$, Coxeter/Bruhat subwords, Temperley–Lieb $TL_n(q)$ & Catalan bases, Jones/Markov/Ocneanu traces, Hoefsmit seminormal irreps, Young/SYT/Schur–Weyl (layers on [`folio/unital-groebner-bases/lean/`](../../folio/unital-groebner-bases/lean/) `UGB` for Gröbner–Shirshov / Kang–Lee–Lee–Oh normal forms) |
| 2 | **`TwistedFrobeniusHopf`** | Nakayama-twisted Frobenius pairings (`NakayamaTwist`, `TwistedAmbidextrousAdjunction`), Sweedler $H_4$ & Taft $T_N(\omega)$ Hopf algebras (`SweedlerJet`, `SweedlerJetIso`, `SweedlerFrobenius`), Higman norm map (`HigmanNormMap`), antipode & tower adjunctions |
| 3 | **`ToricConicOpt`** | Sturmfels–Thomas toric Gröbner chambers, Graver/universal Gröbner test sets, Birch toric equilibria, symmetry-reduced LP/SDP dual certificates (`SymmetryReducedDualCertificate`, `SDP*`, `LPStrongDuality`, `MatrixFarkasInstance`), Perdew–Parr piecewise-linear kinks |
| 4 | **`CompactQuantumMetrics`** | Finite-dimensional Rieffel–Connes compact quantum metric spaces (`FiniteRieffelQuantumMetric`), `LipSeminorm`, Kantorovich–Rubinstein graph/state duality, Woronowicz $\mathcal{O}_q(\mathrm{SU}(2))$ coordinate algebra (`OqSU2ModularNakayama`), universal noncommutative differentials (`UniversalDifferentials`), finite bicommutant/GNS |
| 5 | **`QCalculus`** | $q$-numbers $[n]_q$, $q$-factorials, Gaussian binomials (`QInteger*`, `GaussianBinomial*`), Thomae–Jackson geometric-grid $q$-integrals & $q$-Leibniz rules (`ThomaeJacksonCalculus`), Faddeev & quantum dilogarithms, Rogers–Szegő, Habiro cyclotomic rings (`Habiro/*`) |
| 6 | **`BraidKnotOctonion`** | Artin braid groups $B_n$ (`BraidGroup*`), Burau/Lawrence–Krammer/Alexander invariants (`PLAlexander`), PL knot topology & $\Delta$-equivalence / Moise assembly (`PL*.lean`), octonion/Hurwitz composition algebras & $\mathfrak{g}_2$/$\mathfrak{su}(3)$ derivations (`Octonion*.lean`), pure Bring curve / Riemann–Hurwitz algebraic geometry |

---

## 2. Placement Decision Tree (Mandatory Before Authoring Any `.lean` File)

1. **Does the statement mention ANY QOU physics/model concept** (`substrate_q`, `q0`, `CODATA`, `MeV`, `Proton`/`Neutron`/`Quark`/`Hadron`/`Nucleus`, `QuantumObservableUniverse`, `BraneTower`, `*Context` manuscript class)?
   - **Yes** → Place in the single canonical **QOU chapter subgraph** (`QOU.Core`, `QOU.LiftingDescent`, `QOU.BraidsAndKnots`, `QOU.BringsSurface`, `QOU.Confinement`, `QOU.EightfoldWay`, `QOU.MassTheory`, `QOU.Nuclear`, `QOU.StandardModel`, `QOU.FluidDynamics`, `QOU.InformationTheory`, `QOU.Observations`). **Never** place QOU model types in `MathlibExt` or Tier-B libraries, and **never** create a new synonym directory (`BP009`).
   - **Hybrid file?** → Factor the pure mathematical theorem into Tier A / Tier B first, then import and instantiate it (`R := ℝ`, `q := substrate_q`) inside the QOU chapter module (`Process_GraphDetanglement` `Task_Move`: *move the shared target first, then the importers*).
2. **Is the pure-math result part of one of the 6 specialized Tier-B domains above?**
   - **Yes** → Curate under the corresponding Tier-B Reservoir subgraph with **zero `QOU.*` model imports**.
3. **Is it a small, general-purpose lemma fitting an existing `Mathlib.*` file?**
   - **Yes** → Curate under Tier-A `MathlibExt` with a `TODO upstream: Mathlib.<Module>` docstring tag (first verify via `lean_leansearch` / `lean_loogle` or `grep` in `.lake/packages/mathlib/Mathlib/` that Mathlib4 does not already have it!).

The placement is re-checked per theorem afterwards by [`lean-mathlib-qa-audit`](lean-mathlib-qa-audit.md) (reuse and contribute verdicts, one ledger file per Lean file).

---

## 2a. Lean themes first, LCC as a second index (owner rulings 2026-12-27, 2026-12-28)

The Lean package tree is the main hierarchy. The Library of Congress
Classification (2024 Class Q schedule) is a second index laid over it, and
more than one classification may be recorded. This replaces the 2026-12-27
layout "own package, QA folders", which the owner superseded on 2026-12-28:
*"Keep lean hierarchy and themes=lean package with extended mathlib contrib
thematic areas. add LCC as secondary hierarchy. Support multiple."*

1. **Papers are as light as possible.** Each paper (forth, UGB, the 2005
   thesis, QOU, speculations) is its own top-level package and keeps only
   what is specific to it. Anything general goes to the core.
2. **`MathlibContrib` keeps Mathlib's own areas.** A file sits at
   `MathlibContrib/<Mathlib area>/<File>.lean` (for example
   `MathlibContrib/RingTheory/…`) and declares the namespace it would have
   upstream, so a `TODO upstream` PR moves it without renaming.
3. **Themes extend that area list.** A subject Mathlib has no area
   for gets its own theme folder inside `MathlibContrib` (owner card
   2026-12-29, superseding one Lake package per theme) with a Mathlib-style name (QuantumAlgebra,
   LowDimTopology, ArithmeticGeometry, QSeries, ComplexGeometry, RandomWalks,
   HomologicalAlgebra, ElectricalNetworks, OperatorAlgebras,
   ConicOptimization; AnalyticMechanics reserved). Analytic results (over ℝ
   or ℂ) go in an `Analytic` sub-namespace of their package.
4. **Every package, area, module and paper records its classifications.**
   The record is a list per scheme; the first entry is where it shelves, the
   rest are cross-listings. In a module docstring:

   ```
   Classification:
     LCC QA612.2 (Mathematics > Geometry > Topology > Algebraic topology >
       Low-dimensional topology > Knot theory. Link theory)
     LCC QC20.7.K56 (Physics > Mathematical physics > Knot polynomials)
   ```

   An LCC number must be a concept in
   [`lcc-class-q-2024/classification-scheme.json`](https://github.com/litlfred/folio-assistant-core/tree/main/library/corpus/lcc-class-q-2024)
   (QA, QB or QC; skill `classification-scheme-ingestion`), with the heading
   path read from that file, never from memory or the 2015 outline. Another
   scheme (for example MSC 2020) is added beside LCC under its own name; no
   file moves when one is added.
   Papers carry their numbers in
   [`folio/classifications.json`](../../folio/classifications.json), checked
   by `python3 scripts/check-paper-classifications.py` (every paper in
   `folio/folio.ts` needs at least one LCC number, and every number must be in
   the scheme).
5. **`MathlibContrib` lives in the fork, not in qou (owner rulings
   2026-12-28 12:59Z, 2026-12-29 09:42Z).** It is the Lake package in the
   `MathlibContrib/` directory of
   [litlfred/mathlib4](https://github.com/litlfred/mathlib4/tree/main/MathlibContrib),
   on the same Lean and Mathlib revisions as qou. The theme "packages" of
   item 3 are **folders inside it**, `MathlibContrib/<Theme>/<File>.lean`
   (namespace `MathlibContrib.<Theme>.…` for the module, the declarations keep
   their own namespaces), not separate Lake packages. qou has one
   requirement, `mathlibContrib`, pinned by commit in
   `folio/quantum-observable-universe/lean/lakefile.toml` and both lake
   manifests. As a Lean author:
   - **New general results are written in the fork**, on a branch there,
     with a pull request against the fork's `main`, merged with a merge
     commit so the pinned commit keeps its name. Then a qou pull request
     moves the `rev` (lakefile plus both `lake-manifest.json` files).
   - **Moving an existing qou module**: the fork copy keeps the file's body
     byte-for-byte (only `import` lines change), and the old qou path keeps a
     one-line import shim (`import MathlibContrib.<Area>.<File>` plus a
     docstring naming where it went), so importers and content blocks do not
     change. Move a module only when everything it imports is Mathlib or
     already in `MathlibContrib` (BP008 applies in the fork too).
   - **Verification without Lake**: `scripts/lean-mathlib-contrib-direct.sh`
     builds the pinned commit's oleans for `lean`-direct
     (`lean -DautoImplicit=false -s 65536`); it needs the Mathlib oleans of
     the same toolchain (`lake-cache/mathlib-v4-35-0` for Lean 4.35).
   - **Licence**: in the fork every file is Apache 2.0, the same licence as
     Mathlib (owner choice 2026-12-29, litlfred/mathlib4#42); the qou copy keeps
     the licence stated there. The batch script rewrites CC BY and MIT header
     lines to the fork's form when it copies a file.

   Tracker: issue #21316, epic `qou-tcvs`; placement plan
   `docs/coordination/lean-placement-plan.json`.
6. **Module names are tidy and grouped by subject (owner 2026-12-29 17:07Z,
   *"that should be a QA audit = tidy, organized names w/ approparite smenatic
   grouping"*).** In `MathlibContrib` a module name says what the mathematics
   is, the way a Mathlib name does:
   - no folder named after a qou chapter or bucket (`MassTheory`, `Nuclear`,
     `StandardModel`, `Core`, `Analytic`, `MathlibExt`, …);
   - file names in UpperCamelCase, never snake_case, with no segment repeated;
   - a file in a Mathlib area sits in the topic folder it builds on
     (`Algebra/Polynomial/…`, `Data/Nat/…`), and a theme file in its keyword
     family (`LowDimTopology/Knots/…`, `QuantumAlgebra/Hecke/…`);
   - no physics words in a file name (mass, nucleon, quark, photon, …);
     Bring's surface is a mathematical object and is allowed.
   The check is `python3 scripts/mathlib-contrib-naming-audit.py`
   (`MATHLIB_CONTRIB_SRC=<fork>/MathlibContrib` to point at a checkout). Its
   baseline `docs/audits/mathlib-contrib-naming-baseline.json` only drains:
   `--check` fails on a new finding. After the 75-file batch of 2027-01-01, a
   file whose declarations carry the `QOU` namespace loses it when it moves, one
   subject at a time, and the same request updates every `lean.ref` that cites
   it (owner, 2027-01-01).

   **A batch, end to end** (batches of about 1,000, one owner approval each):
   1. `python3 scripts/lean-placement-plan.py --write` on current qou main.
   2. `python3 scripts/mathlib-contrib-batch.py --fork <mathlib4 checkout>
      --names batch.json` (`--dry-run` lists the selection first). It takes the
      next modules in dependency order, copies them into the fork, names them
      with `mathlib-contrib-tidy-names.py --only <batch>`, writes the qou shims
      and regenerates the fork's root import list. Only the file header counts
      as imports: an indented `import` inside a docstring is text.
   3. Regenerate the plan again (the batch script has already recorded the analytic
      definitions of moved `QOU/Transcendental/` modules for the per-theorem
      strangler), then build every fork module plus the root
      with lean-direct, and compile every qou shim against that build.
   4. One fork PR and one qou PR (re-pin `mathlibContrib` in the paper
      lakefile and both manifests); run `scripts/kg-update-check.sh --check`,
      `scripts/paper-preflight.sh` and the strangler diff; then ask the owner.

   **The tidy script is not idempotent over the whole package**: a second
   whole-package pass still proposes moves, because topic weights shift as
   the package grows. Run it whole-package never again; batches use `--only`,
   which keeps every other name fixed and suffixes a clashing new name with
   its origin marker (`Analytic`).
7. **No file moves follow from this section by themselves.** Moving modules
   is a refactor of the paper's Lean and waits for the owner's go-ahead
   (`ask-owner-before-changing`).

Rulings: [`owner-rulings.md`](../../docs/coordination/owner-rulings.md), rows
of 2026-12-27, 2026-12-28 and 2026-12-29; requirement node `req-lean-placement`.

---

## 3. Strict Mathlib4 & Lean Reservoir Standards (`BP001`–`BP008`)

Every Tier-A and Tier-B module MUST satisfy all 8 standards enforced by [`scripts/lean-best-practices-lint.py`](../../scripts/lean-best-practices-lint.py):

1. **Explicit `autoImplicit` off (`BP001`):** Include `set_option autoImplicit false` after the module docstring so the file remains sound if extracted outside QOU's `lakefile.toml`.
2. **Header & Docstring Order (`BP002`):**
   - `/- Copyright (c) 2026 ... Apache 2.0 ... -/` header,
   - Targeted `import Mathlib.<Submodule>` lines **before** any `/-! ... -/` block (Lean 4.24+ requirement),
   - `/-! # Title ... -/` module docstring summarizing main definitions, theorems, and `[bibkey]` references,
   - `/-- ... -/` docstring on every public `def`, `structure`, `class`, `theorem`, and `lemma` (`docBlame`).
3. **Minimal Targeted Imports (`BP003`):** Never `import Mathlib` or `import Mathlib.Tactic`; import the exact `Mathlib.Algebra.*` / `Mathlib.Tactic.Ring` modules used.
4. **Mathlib4 Naming (`BP004`):** `UpperCamelCase` for types/`structure`s/`class`es/`inductive`s; `snake_case` for `theorem`/`lemma` proofs and `Prop`-valued predicates; `_of_` hypothesis suffixes on conditional implications.
5. **§7c Maximal Typeclass & Universe Generality (`BP005`):** State algebraic identities over `{R : Type*} [CommRing R]` / `[Field R]` and ordered inequalities over `[Field K] [LinearOrder K] [IsStrictOrderedRing K]` (never gratuitous `ℝ`); keep categories universe-polymorphic `Category.{v, u} C`.
6. **Zero Empirical / Float Literals (`BP006`):** Zero decimal literals (`1.1097`), `Float`, `CODATA`, or `substrate_q`.
7. **Zero Vacuity, Zero `sorry`, Zero Custom Axioms (`BP007`):** Kernel trust boundary strictly `[propext, Classical.choice, Quot.sound]`; zero `: True`, zero `native_decide`, zero `sorry`, zero `axiom`.
8. **Strict Zero-`QOU.*` Upward Import Boundary (`BP008`):** Zero imports from QOU physics/model modules.

---

## 4. Verification & Audit Commands (CPU-Throttled)

Always export single-thread caps and run under `nice -n 15` (see [`lean-build-hygiene.md`](lean-build-hygiene.md)):

```bash
export LEAN_NUM_THREADS=1 RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 \
       OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1

# 1. Lint a specific Tier-B Reservoir package (or `MathlibExt` / `all-community`):
nice -n 15 python3 scripts/lean-best-practices-lint.py --package TwistedFrobeniusHopf

# 2. Lint your branch's changed/added .lean files (blocks critical BP001-BP009):
nice -n 15 python3 scripts/lean-best-practices-lint.py --diff

# 3. Verify zero new community -> QOU.* cut-edges in the KG DAG:
nice -n 15 python3 scripts/lean-kg-detangler.py --summary-only

# 4. Type-check in the isolated symlink-farm overlay (NEVER bare `lake build`):
nice -n 15 bash scripts/lean-overlay-env.sh init
nice -n 15 bash scripts/lean-overlay-env.sh build <LibOrQOU>/<Module>.lean

# 5. Fix up an open PR branch authored against legacy `QOU/<OldSynonym>/` paths:
nice -n 15 python3 scripts/apply-lean-reservoir-migration.py --fixup-branch
```

All `7` community libraries (`MathlibExt`, `QCalculus`, `TwistedFrobeniusHopf`, `ToricConicOpt`, `CompactQuantumMetrics`, `HeckeTemperleyLieb`, `BraidKnotOctonion`) live as top-level `[[lean_lib]]` roots inside `folio/quantum-observable-universe/lean/` (`srcDir = "."`, `0` extra `.lake/build` roots, strict topological DAG order, `community_to_qou_cut_edges == 0`), alongside the `12` canonical monograph subgraphs under `folio/quantum-observable-universe/lean/QOU/<Chapter>/`.

---

## 5. Cross-References

- [`lean-build-hygiene.md`](lean-build-hygiene.md) — CPU throttling, `lean-overlay-env.sh`, and `scripts/*lean*` router.
- [`content-graph.md`](content-graph.md) — Lean subgraph heuristics `L1..L6` and monograph placement rules.
- [`formalizer.md`](formalizer.md) — §7c base-ring cheat-sheet and tactic ladder.
- [`lean-proof-vacuity-audit.md`](lean-proof-vacuity-audit.md) — Semantic non-vacuity and `#print axioms` verification.
