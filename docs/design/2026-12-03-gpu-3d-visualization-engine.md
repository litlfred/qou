# Design: a real-time GPU 3D visualization engine, with a WebAssembly pipeline

Issue: [#11098](https://github.com/litlfred/qou/issues/11098). Status: **design
only**; nothing here is built yet. Date: 2026-12-03.

**Decision (owner, 2026-12-03 ~21:45Z): option B**, Rust core plus thin
WebGPU layer (§4). Recorded in
[`docs/coordination/owner-rulings.md`](../coordination/owner-rulings.md).

Owner's ask: *"a really good real time 3-D visualization engine … that could be
plugged into a GPU. How would we design for that"*, and *"can that include a
webasm pipeline?"* Yes; the WebAssembly pipeline is the spine of the
recommended design (§5).

## 1. Summary

- **One Rust core, two front ends.** The mathematics (exact values, fold steps,
  subdivisions, mesh dynamics) lives in one Rust library. It runs in the browser
  as WebAssembly inside a background worker, and natively as a normal Rust
  program. Both draw through the same GPU shader programs, written once in WGSL
  (the WebGPU shading language, which native `wgpu` also reads).
- **The GPU only draws, or does approximate physics.** Anything the paper proves
  stays exact on the CPU side (rational numbers, or polynomials in q with
  integer coefficients). The GPU receives 32-bit floats and is never the source
  of a number quoted as proved. Every drawn object carries a status label:
  **Proved**, **Conditional** (with the conjecture it depends on), or **Drawn
  only** (a drawing choice the corpus does not fix).
- **The scene is described by corpus objects, not by triangles.** A scene file
  says "this folding word, these steps, this q-tetrahedron, subdivided to depth
  3". The core turns that into geometry. So the same scene can be checked
  against Lean, re-rendered at any detail, and exported.
- **Accessible by design.** Everything is reachable by keyboard or by tapping
  large buttons: step forward/back, turn the view by fixed angles, move focus
  object by object. No dragging or precise pointing is ever required. A text
  table mirrors what is on screen.
- **Recommendation:** option B in §4 (Rust core in WebAssembly + a thin
  browser WebGPU renderer, native `wgpu` viewer later sharing the shaders).

## 2. What exists today

| Asset | What it is | Bearing on the engine |
|---|---|---|
| [`simulators/hadron_fold_stepper.html`](../../simulators/hadron_fold_stepper.html) | β-decay folding word stepper, three.js r128 (WebGL) from a CDN, data pasted inline | First "fold steps" scene; already marks steps 7–12 dashed as Conditional on C-FW1 |
| [`simulators/q_tetrahedra.html`](../../simulators/q_tetrahedra.html) | q-tetrahedra, fold ribbon, q-barycentric subdivision panel, SVG only | First q-tetrahedron and subdivision scenes; its palette is dataviz-validated |
| [`simulators/qou_ring_mesh.html`](../../simulators/qou_ring_mesh.html) | Ring Mesh Stepper: mesh, network, double slit and braid reconnection, 2D canvas, loads `pkg-mesh/` | First scene to port to the engine; its numbers are ring residues, so it already obeys the exact-layer rule |
| [`crates/qou-mesh`](../../crates/qou-mesh) | One library for the mesh and double-slit simulators, generic over `RingScalar` (`ZMod`, ℤ, ℚ); no floating point and no measured constant; each function that computes a Lean definition carries a `lean-ref:` tag | **The engine core's exact layer** for meshes, networks, step rules, facet weights and the fold ribbon (braid words with PR #11130) |
| [`crates/qou-mesh-wasm`](../../crates/qou-mesh-wasm) | `wasm-bindgen` wrapper of `qou-mesh`; residues cross as integers in `0..N` | Seed of the browser binding; the per-frame path still needs typed buffers instead of JSON |
| [`crates/qou-scene`](../../crates/qou-scene), [`crates/qou-shaders`](../../crates/qou-shaders) | Skeletons for §3.1 (scene types, schema, status validator) and §3.3 (shared WGSL with CPU twins, including a mod-p sweep step) | Stage 1 and the start of Stage 4 |
| `qou-visualizer-core`, `qou-visualizer-wasm` (retired by PR #11130, in `fsh-guts/deprecated/visualizer/`) | Float network, double slit and Verlet integrators | No longer the seed; restorable if a float reference is ever wanted |
| [`crates/hecke-engine-wasm`](../../crates/hecke-engine-wasm) | Exact-rational Hecke functions in WebAssembly (`[n]_q`, partitions, LR coefficients) | Proof that the exact arithmetic already compiles to WebAssembly without GMP/MPFR |
| [`computations/knots/beta-final-fold.json`](../../computations/knots/beta-final-fold.json) | The β-decay folding word | First real input in the scene format |
| Thread *Tie API schemas to Lean definitions* (issue #11069, PR #11070) | Checker tying API/schema names to Lean declarations | The scene schema's `lean` field must pass that checker |
| Thread *Update mesh dynamics simulator* | Making simulators downstream users of one library API | The engine is one more downstream user of that API, not a second API |

Two consequences. First, most of the parts exist; what is missing is a
**scene format**, a **typed-buffer boundary**, a **GPU renderer**, and a
**build that actually ships the WebAssembly**. Second, the current WebGL
(three.js r128) path cannot run compute shaders, so mesh dynamics and deep
subdivision on the GPU need WebGPU.

## 3. Layers

```
 corpus + Lean           harness API (JSON schemas, Lean-tied names)
       │                          │
       ▼                          ▼
 ┌──────────────────────────────────────────────┐
 │ 1. Scene description  (qou-scene/v1, JSON)   │  what to show, with status labels
 └──────────────────────────────────────────────┘
       │
       ▼
 ┌──────────────────────────────────────────────┐
 │ 2. Math core (Rust)                          │  exact: Q(q) values, fold steps,
 │    exact layer  →  realisation layer         │  subdivision weights, word algebra
 │                    (evaluate at q₀, to f32)  │  approx: positions, mesh dynamics
 └──────────────────────────────────────────────┘
       │ typed buffers (positions, indices, per-element attributes, status)
       ▼
 ┌──────────────────────────────────────────────┐
 │ 3. GPU layer (WGSL shaders, shared)          │  compute: relax mesh, subdivide to
 │    compute passes  →  render passes          │  depth k; render: lines, tubes,
 └──────────────────────────────────────────────┘  faces, dashes, hatching, labels
       │
       ▼
 ┌──────────────────────────────────────────────┐
 │ 4. Shell (HTML/DOM in browser; egui native)  │  buttons, keyboard, text mirror,
 └──────────────────────────────────────────────┘  status legend, export
```

### 3.1 Scene description (`qou-scene/v1`)

A small JSON schema, versioned, validated like the other harness schemas. The
scene names **objects from the corpus**, never raw geometry:

```json
{
  "$schema": "qou-scene/v1",
  "q": { "exact": "q0-proton", "display": 1.1099785827513808 },
  "objects": [
    { "id": "beta", "kind": "foldingWord", "source": "computations/knots/beta-final-fold.json",
      "steps": [1, 12], "status": "byStep" },
    { "id": "t0", "kind": "qTetrahedron", "chirality": "+",
      "subdivision": { "rule": "q-barycentric", "depth": 3 },
      "lean": "qou:MathlibExt.Electrical.FacetStellarCotan.qBarycentre",
      "status": "Proved" },
    { "id": "spiral", "kind": "path", "status": "DrawnOnly",
      "note": "approach path is a mockup; the corpus geodesic is a cycloid" }
  ],
  "encoding": { "palette": "dataviz-default", "statusStyle": "dash+hatch" }
}
```

The example is illustrative: which Lean declaration backs a given drawn
subdivision is fixed when that scene is written, and checked by the Lean-name
checker.

Object kinds for the first versions: `qTetrahedron`, `foldingWord`
(fold ribbon and fold steps), `towerGraph` (Tait-graph / Hecke tower),
`knotOperator` (braid word and its closure), `mesh` (particle network /
slit lattice), `subdivision`. Each kind maps to one function family in the
library API, so the scene format adds no second API.

**Status is per element, not per scene.** `Proved` must carry a `lean`
reference that passes the Lean-name checker (PR #11070); `Conditional`
must carry `conditionalOn` (conjecture labels); `DrawnOnly` must carry a
`note` saying what was chosen. A scene that fails these rules does not load.
This is the machine form of the standing rule that drawn-only elements are
labelled.

### 3.2 Math core

Split into two layers inside one crate family:

- **Exact layer.** Values in ℚ, or in ℤ[q, q⁻¹] / ℚ(q) as polynomials with
  integer coefficients (arbitrary size integers, as `hecke-engine-wasm`
  already does). Fold steps, braid words, closure components, subdivision
  weights (for example the q-barycentric shares q^n/(1+q+q²)^k), Wenzl
  weights. This layer is deterministic, has no floating point, and gives
  bit-identical answers in WebAssembly and native. Its outputs are what tests
  compare to Lean.
- **Realisation layer.** Evaluates exact values at q₀ and chooses positions in
  space. Where a quantity is shown as a number on screen, it is evaluated with
  interval arithmetic (a lower and an upper bound in f64, rounded outward), so
  the label can say "1.10997858 ± 1e-15" honestly. Positions and layout are
  drawing choices and are tagged `DrawnOnly` unless a block fixes them.
- **No empirical inputs** anywhere in either layer, except the calibration
  pin q₀ (proton) already used by the paper, passed in by name.

### 3.3 GPU layer: compute versus render

| Job | Where | Why |
|---|---|---|
| Fold-step algebra, word reduction, closure components | CPU, exact | Small, must be exact |
| Subdivision weights to depth k | CPU, exact, cached per depth | Small table (one weight per sub-cell pattern), exact |
| Subdivision geometry to depth k (vertex positions) | GPU compute | Grows like 3^k or 6^k per face; embarrassingly parallel |
| Mesh dynamics (the `qou-mesh` step rules, Laplacian, quantum pressure) | GPU compute mod p in u32 for large meshes, CPU below a threshold | Exact in `Z/NZ`, so GPU and CPU agree bit for bit; the CPU twin is `qou-mesh` itself. The step rules are Readings, drawn only |
| Tubes for strands, ribbons, dashes, hatching | GPU render (instanced) | Pure drawing |
| Labels, legends, the text mirror | DOM (browser) / egui (native) | Accessibility and crisp text |

Compute shaders are written in WGSL once and used by both the browser
(WebGPU) and native (`wgpu`, which accepts WGSL directly). A CPU reference
implementation of each kernel lives in the Rust core and is the test oracle
for the shader.

### 3.4 Level of detail for q^k subdivision

- Depth k is chosen per object from a **budget** (triangles per frame) and the
  object's size on screen, never by a slider that needs fine pointing. The
  user steps depth with +/− buttons; the engine clamps to the budget and says
  so ("depth 6 requested, showing 5: budget").
- Exact weights for depths 0..k are computed once on the CPU and uploaded as a
  small table; the GPU expands geometry from the table. Changing depth costs
  one compute dispatch, no re-upload of weights.
- Cells too small to see are merged visually (drawn as their parent with an
  "aggregated" mark); the text mirror still lists the exact share of each
  cell, so nothing proved is hidden by level of detail.

### 3.5 Precision rules

1. WebGPU has **no 64-bit floats** in shaders. Everything on the GPU is f32.
   This is acceptable only because nothing on the GPU is a quoted value.
2. A number shown as a reading comes from the exact or interval layer on the
   CPU, never read back from the GPU.
3. Positions are kept near the origin (camera-relative) to avoid f32 jitter.
4. A GPU result that is compared against the core (for tests) uses a stated
   f32 tolerance and is labelled as a drawing check, not a proof.

### 3.6 Encodings as shader inputs

The dataviz palette (orange for +, blue for −, aqua neutral; − hatched, as in
`q_tetrahedra.html`) becomes a small uniform buffer of colour tokens with
light and dark variants. Per element the core emits: a category index (sign,
species, strand), a status code (Proved / Conditional / DrawnOnly), a
thickness (from a corpus weight, or a fixed drawing width marked DrawnOnly),
and a dash phase. The fragment shader draws:

- **status by pattern, not colour alone:** solid = Proved, dashed =
  Conditional, dotted outline + faint fill = Drawn only; so a colour-blind
  viewer, and a grey-scale print, still reads status;
- **sign by colour and hatching:** − always hatched, matching the 2D
  simulators;
- **thickness** from the attribute, clamped to a minimum on-screen width.

Palette changes are a token edit, not a shader edit, and the validator in the
dataviz skill runs on the token file in CI.

### 3.7 Accessibility (keyboard and tap only)

- Every action is a discrete step: Next/Previous fold step, depth +/−, rotate
  15° left/right/up/down, zoom in/out, reset view, play/pause. No drag,
  pinch, or hover is ever required; hover tips also open on focus or tap.
- Tab (or a "next object" button) moves focus object by object; the focused
  object is outlined and its row in the text mirror is highlighted.
- Buttons at least 44 px, in a fixed bar that does not move with the view.
- A **text mirror** (an HTML table) lists every object with kind, status,
  exact value, and Lean link; screen readers read it, and it is the export.
- Respects reduced-motion: animations become instant steps.
- Works on a Chromebook (Chrome has WebGPU on ChromeOS); falls back to the
  current SVG/WebGL views when WebGPU is absent.

## 4. Architecture options

| | **A. All-Rust renderer** | **B. Rust core in WebAssembly + thin WebGPU renderer (recommended)** | **C. Extend the three.js pages** |
|---|---|---|---|
| What it means | Core and renderer in Rust with `wgpu`; compiled to WebAssembly for the browser and to native unchanged | Core in Rust (WebAssembly in a worker in the browser, native lib on desktop); browser renderer is a small TypeScript WebGPU layer; native viewer is `wgpu` + egui later; both use the same WGSL shaders | Keep three.js (WebGL) pages; move only data computation into the existing WebAssembly crate |
| Browser and native agree | Yes, one code path | Yes for all maths and shaders; two small render shells | Browser only |
| GPU compute (mesh dynamics, deep subdivision) | Yes | Yes | No (WebGL2 has no compute shaders) |
| Accessibility | Harder: canvas UI, needs a DOM overlay anyway | Easy: DOM buttons, focus and text mirror | Easy |
| Download size | Large (renderer + wgpu in WebAssembly, several MB) | Core only (estimate 0.5–1.5 MB compressed); renderer a few hundred KB of JS | Small |
| Cost to first useful scene | High | Medium | Low |
| Risk | wgpu web backend and Rust UI churn; slow iteration on visuals | Two shells to keep in step (mitigated: shared shaders and shared scene tests) | Dead end for real-time 3D at scale; three.js r128 is old |
| Commits to | Rust for all UI work | A typed-buffer boundary and WGSL as the shader language | Re-doing the engine later |

**Recommendation (my judgement):** B. It gives GPU compute and identical
maths in browser and native, keeps the accessible DOM controls the owner needs,
and reuses the existing WebAssembly crates (now `qou-mesh-wasm` and `hecke-engine-wasm`). A remains reachable later: the
core and shaders are already Rust/WGSL, so only the shell would move.

**If nothing is decided:** nothing is built; the existing simulators stay as
they are. Stage 0 below (shipping the WebAssembly that the simulators already
try to load) is useful under every option.

## 5. The WebAssembly pipeline

```
 Rust core crates ──cargo build --target wasm32-unknown-unknown──▶ .wasm
       │                         wasm-bindgen ──▶ JS glue + .d.ts types
       │                         wasm-opt (size) ──▶ simulators/engine/pkg/
       │
 browser main thread                     Web Worker
 ┌────────────────────┐   messages     ┌───────────────────────────┐
 │ DOM shell, WebGPU  │◀──────────────▶│ core.wasm: exact layer,   │
 │ device, render loop│  SharedArray-  │ realisation, CPU kernels  │
 │                    │  Buffer ring   │ writes f32 frame buffers  │
 └────────────────────┘                └───────────────────────────┘
        │ queue.writeBuffer(view of the shared memory)  ▶ GPU buffers
```

- **Build.** `wasm-bindgen` (already used by `qou-mesh-wasm` and `hecke-engine-wasm`), with the
  release profile already in `hecke-engine-wasm` (size-optimised, LTO,
  `panic = abort`). Typed exports via `wasm-bindgen` + TypeScript `.d.ts`; no
  JSON strings in the per-frame path (JSON stays for the scene file and
  one-off queries).
- **Worker.** The core runs in a Web Worker so stepping and exact algebra
  never freeze the page. Frame data is written into a ring of buffers.
- **Shared memory.** With `SharedArrayBuffer` the worker and main thread read
  the same memory. Browsers allow this only on *cross-origin isolated* pages
  (two HTTP headers). GitHub Pages cannot set headers; the known workaround is
  a small service worker that adds them (`coi-serviceworker`). Fallback when
  isolation is unavailable: transfer ownership of an `ArrayBuffer` each frame
  (`postMessage` with a transfer list), which moves rather than copies.
- **To the GPU.** WebGPU does not let a page point the GPU at WebAssembly
  memory directly; the honest minimum is one upload per changed buffer
  (`queue.writeBuffer` from a view on the shared memory, no extra JavaScript
  copy). Static geometry is uploaded once; per-frame traffic is only what
  changed (a fold step, a relaxation step). Deep subdivision is generated on
  the GPU, so it never crosses this boundary at all.
- **Exact arithmetic in WebAssembly.** Use pure-Rust big integers and
  rationals (`num-bigint`, `num-rational`, as `hecke-engine-wasm` does) and an
  own small interval type for displayed readings. No GMP/MPFR in the browser
  build. Integers and rationals give the same bits in WebAssembly and native;
  this is tested (§6).
- **Native.** The same core crate builds natively; the native viewer uses
  `wgpu`, which reads the same WGSL shaders. The browser and native renderers
  are checked against each other on a fixed scene set by image diff with a
  tolerance (drawing check only).
- **CI.** One dispatchable workflow (Actions here are dispatch-only by owner
  directive) plus the same steps as a local script: `cargo test` on the core;
  build the `.wasm`; run the core tests again under a WebAssembly runtime
  (`wasm-bindgen-test` in headless Chromium, which is preinstalled); size
  check against a budget; headless WebGPU smoke render of the scene set;
  publish `pkg/` next to the simulators. This also fixes today's silent
  fallback in the two network/double-slit pages.
- **Size and load time.** Budget the core at 1.5 MB compressed, warn at 1 MB.
  Load the core lazily after the page shell is visible; show the static SVG
  view first. Split rarely used kernels into a second module if the budget is
  hit. Cache with the service worker.

## 6. Testing against Lean-derived values

- **Golden files from the corpus.** For each object kind, a JSON file of exact
  values whose correctness is a Lean theorem or a sorry-free identity:
  q-integers, subdivision shares and their sum to 1 at every depth,
  closure component counts of a folding word, Wenzl weights. Each entry
  carries its Lean declaration name, checked by the Lean-name checker.
- **Exact layer tests:** equality, not tolerance, natively and in WebAssembly.
- **Realisation tests:** interval contains the exact value evaluated at
  high precision (the native `qou-values` crate, 80 digits, is the oracle).
- **GPU tests:** shader output against the CPU reference kernel within a
  stated f32 tolerance; labelled as drawing checks.
- **Status tests:** loading a scene with a `Proved` element whose Lean name
  does not resolve, or a `Conditional` element with no `conditionalOn`, fails.
- **Accessibility tests:** every control reachable by Tab, every action has a
  button, the text mirror row count equals the object count (Playwright,
  headless Chromium).

## 7. Staged roadmap

| Stage | Deliverable | Done when | Main risk |
|---|---|---|---|
| 0 | Ship the existing WebAssembly: build `qou-visualizer-wasm` in a dispatchable workflow and publish `pkg/` | **Done (PR #11110), then superseded:** PR #11130 retires that crate and its pages; `qou-mesh-wasm` already ships as `simulators/pkg-mesh/` | — |
| 1 | `qou-scene/v1` schema + validator, status rules, Lean-name check; β-decay word and one q-tetrahedron as example scenes | Validator passes on the examples and rejects the failure cases | Schema overlaps the API thread; coordinate with issue #11069 |
| 2 | Engine core on `qou-mesh`: extend its exact layer with folding words and q-barycentric subdivision (it already has facet weights and the fold ribbon; braid words arrive with PR #11130), realisation layer, golden-file tests native + WebAssembly | Bit-identical exact outputs in both targets | Big-integer speed in WebAssembly at deep k |
| 3 | Browser renderer (WebGPU) with accessible shell and text mirror; ports the fold stepper and q-tetrahedra scenes | Both pages run on WebGPU with SVG fallback; accessibility tests pass | WebGPU availability on the owner's devices |
| 4 | GPU compute: subdivision to depth k, `qou-mesh` step rules mod p; port the Ring Mesh Stepper | 60 fps at the budget on a Chromebook-class GPU; CPU and GPU kernels agree | Performance on integrated GPUs |
| 5 | Native `wgpu` viewer sharing core and shaders; image-diff browser vs native | Scene set renders the same within tolerance | Keeping two shells in step |
| 6 | Tower graphs, knot operators, collision storyboards (fold, squash, unfold) | Each new kind lands as a scene kind with golden tests | Needs ruled words and statements the corpus does not yet have (e.g. the unfolding step); those stay Drawn only or Conditional |

## 8. Risks and open points

- **Content risk, not engine risk.** Many attractive scenes (hadron collision,
  unfolding, spiral approach) have no corpus statement yet. The engine must
  make that visible (Drawn only / Conditional), never hide it.
- **Two APIs.** The scene format must be a thin layer over the library API
  the mesh-dynamics thread is designing, or it becomes a second API.
- **Hosting headers.** Shared memory needs cross-origin isolation; the
  service-worker workaround on GitHub Pages works but adds a reload on first
  visit.
- **WebGPU coverage.** Good in Chrome/Edge including ChromeOS; Safari and
  Firefox have shipped it more recently and may lag; the SVG/WebGL views stay
  as fallbacks.
- **Precision temptation.** A future contributor may read a number back from
  the GPU for a label; §3.5 rule 2 and the status tests exist to stop that.

## 9. Decision

The owner chose **B** on 2026-12-03 (card relayed by the coordinator,
~21:45Z). Stage 0 starts now.

**Update (2026-12-03, ~23:30Z): the engine core is based on `qou-mesh`.**
PR #11130 retires `qou-visualizer-core`, `qou-visualizer-wasm` and the two
pages that loaded them to `fsh-guts/deprecated/visualizer/` (owner's choice
on two decision cards; restorable). The engine's starting point is now
[`crates/qou-mesh`](../../crates/qou-mesh) with its binding
[`crates/qou-mesh-wasm`](../../crates/qou-mesh-wasm), plus the skeletons
[`crates/qou-scene`](../../crates/qou-scene) and
[`crates/qou-shaders`](../../crates/qou-shaders) (issue #11112). §2, §3.3,
§4, §5, §7 and §10 are updated to match. Stage 0 (PR #11110) shipped and is
superseded by that retirement.

## 10. Putting other compute on the GPU

Owner, 2026-12-03: *"can we put other compute on GPU pipeline for speed (e.g.
GB or other rust?)"* and *"clarabel? maybe not b/c arbitrary precision, but i
assume the regular one could…"*.

### 10.1 The rule: the GPU proposes, the exact CPU path certifies

GPUs are fast at fixed-width numbers (32-bit floats everywhere; 64-bit floats
natively on some cards, slowly on consumer cards, and **not at all in WebGPU**;
32-bit integers everywhere). They have no arbitrary-precision or big-integer
arithmetic. So every kernel splits into:

- a **fixed-precision part** that can run on the GPU, which produces a
  *candidate* (a number, a vector, a warm start, a set of active constraints);
- an **arbitrary-precision part** that stays on the CPU (MPFR, exact
  rationals, `arb`-style intervals) and **checks** the candidate. This is the
  role the exact `fmpq` gate and the 256-vs-512-bit agreement check play today
  for the Temperley–Lieb sweep (PR #10969), and the role the exact
  certificate checkers (`sdp_verifier`, `sturm_psd`) play for the SDPs.

No value is quoted, and no proof step is taken, from the GPU part alone. A GPU
result that the CPU check has not confirmed is labelled as a candidate.

There are two GPU-friendly ways to keep a result exact.

1. **Modular (multi-prime) arithmetic.** Compute the same exact quantity
   modulo many 31-bit primes, using only 32-bit integer operations. The
   arithmetic is exact, so there is no rounding error at all. The CPU then
   combines the residues (Chinese remaindering plus rational reconstruction),
   which is what `crates/borromean-recurrence-crt` already does on the CPU
   with one process per prime. For a polynomial in q, also sample several q
   values and interpolate. Error bound: none to bound. The CPU check is that
   the reconstructed rational is stable when one more prime is added, and
   that it passes the exact identity at one rational q (e.g. q = 3/2).
2. **Float with a posteriori bounds.** Compute in f32/f64 on the GPU, then
   bound the error on the CPU: either recompute the final residual in exact
   or interval arithmetic, or polish the candidate with a few
   arbitrary-precision steps (Newton, iterative refinement). The bound comes
   from the CPU check, never from trusting the GPU's rounding.

### 10.2 Kernel by kernel

Speedups below are **estimates, not measurements**. Each needs a
pre-registered benchmark before anyone relies on it.

| Kernel | Exactness needed | GPU-shaped part | Arbitrary-precision part (CPU, checker) | Fit | Estimated gain vs risk |
|---|---|---|---|---|---|
| **Temperley–Lieb sweep / mtower trace** (PR #10969, Rust MPFR, the ¹²C–¹⁴C cells) | Values at q₀ to 60 digits; exact identities at rational q | Each generator step maps every TL diagram to at most two diagrams: a sparse gather/scatter over a state vector of up to millions of entries. Run it **mod p** in u32 (route 1) for the exact polynomial, or in f64 (native only) for a quick estimate | MPFR 256/512-bit run at q₀ as now; exact `fmpq` gate at q = 3/2; CRT reconstruction | **Good**, for the largest cells only | Possibly 10–100× on the state-vector steps for ¹³C/¹⁴C-sized vectors, if memory fits on the card. Risk: medium (diagram indexing on the GPU is new code). Worth it only after the Rust CPU engine is measured |
| **Markov-trace products, seminormal / Wedderburn blocks** (`seminormal_*`, `tr_m_*`) | Exact in ℚ(q) or 60+ digits | Many small dense matrix products, one per partition block and word: batched small matmuls mod p, or f64 | MPFR seminormal path as now; exact gate | **Good** when there are thousands of blocks; poor for a single small n | Moderate (5–20×) for big batches; low risk under route 1 |
| **Gröbner basis / normal forms** (`gb_nf_reducer`, the TL₁₆ ¹⁴C state) | Exact | (a) Computing a basis (Buchberger) is sequential and branchy: **poor fit**. (b) The F4 variant turns steps into large sparse matrix row-reductions mod p: a known but hard GPU target. (c) Reducing *many* elements against a *fixed* basis is independent per element: fits a GPU mod p | All basis computation stays on the CPU; reconstruction and exact re-check of each normal form | **Poor** for (a), **hard** for (b), **fair** for (c) | Little gain for (a); (b) is a research project with high risk; (c) helps only if a computation needs very many normal forms. Recommend: do not port Gröbner basis computation |
| **SDP / LP solves** (Clarabel, `qou-clarabel`, MPFR cones) | Certificates must be exact; solutions to 50–80 digits | The standard 64-bit solver's cost is factorising one large sparse system per iteration; GPU versions of this solver family exist for CUDA (for example the Julia CuClarabel work), not for WebGPU. Use a 64-bit GPU solve to find the **warm start and active set** | Arbitrary-precision Clarabel (the litlfred fork) started from that warm start, then the exact dual-certificate and PSD checks (`sdp_verifier`, `sturm_psd`) | **Fair** for the 64-bit stage, native CUDA only | The owner's reading is right: the arbitrary-precision solver cannot go on the GPU, the 64-bit one can. Gain: fewer MPFR iterations, plausibly 2–5× end to end on large SDPs. Risk: CUDA dependency, and none of this is in the browser |
| **Mesh dynamics, subdivision geometry, particle networks** (`qou-mesh`) | Exact in `Z/NZ`; drawn only | Everything: per-vertex step rules mod p, Laplacian sweeps, subdivision expansion | `qou-mesh` on the CPU as the bit-exact oracle | **Excellent** | Large (100× for big meshes); low risk; part of the engine plan (§3.3) |
| **Habiro / colored-Jones towers, recurrence fits** (`borromean-recurrence-crt`) | Exact | Evaluating the tower mod p at many sample points; batched modular row reduction | CRT, rational reconstruction and exact annihilation check, as now | **Good** | Already structured as one process per prime; the GPU could run all primes and samples at once. Moderate gain, low risk |
| **High-precision values** (`qou-values`, 80 digits) | 80 digits | Nothing useful: the work is few, deep MPFR operations | All of it | **None** | Leave on the CPU |

### 10.3 Where this runs

- The cloud containers used here have **no GPU**, and CI has none. Tests of
  GPU kernels run on a software GPU (a CPU implementation of the Vulkan
  interface) for correctness only; speed has to be measured on real hardware
  (the owner's machine, or a GPU runner if one is ever added).
- Compute kernels for the paper's numbers should be **native** (`wgpu` with
  WGSL, or CUDA for the SDP stage), not in the browser. The browser engine
  only needs the drawn-only kernels.
- 64-bit floats: not available in WebGPU, so route 1 (modular, 32-bit
  integers) is the portable exact route.

### 10.4 Staged recommendation

1. **Measure first.** Finish the Rust CPU engine of PR #10969 and record
   time and memory for the ¹²C–¹⁴C cells (its R4 step). Port to the GPU only
   a kernel that takes minutes or more and has at least ~10⁵ independent
   pieces of work.
2. **First GPU compute: the drawn-only kernels** (mesh dynamics, subdivision)
   in the engine (Stage 4 of §7). This builds the `wgpu` compute
   infrastructure at no risk to any proved value.
3. **First exact GPU kernel: the TL sweep mod p** (route 1), checked against
   the exact `fmpq` gate and the MPFR run, behind a flag, with the CPU path
   as the default and the checker.
4. **Then batched seminormal / Markov-trace blocks mod p**, the same way.
5. **SDP warm start on CUDA** only if large SDPs become the bottleneck.
6. **Not recommended:** Gröbner basis computation and `qou-values` on the
   GPU.

### 10.5 "Linearising" Gröbner bases into matrix work

Owner, 2026-12-03: *"can we 'linearize' GB into matrix calculation that are
better fit? like the s-polys on a monomial basis?"*

**Yes, and this is the standard modern method.** The F4 algorithm (and F5)
collects all S-polynomials of one degree, writes them and their reducers as
rows of one large sparse matrix over a monomial basis (the Macaulay matrix),
and replaces many pairwise reductions with one row reduction. Done modulo a
31-bit prime, every entry is a fixed-width integer: exactly the shape a GPU
wants. Over ℚ, it is run modulo many primes and the answer is rebuilt with
Chinese remaindering plus rational reconstruction, then verified exactly.

**What exists (checked 2026-12-03):**

- Faugère–Lachartre style sparse elimination (the GBLA library) and msolve
  do F4 mod p with multi-modular lifting on CPUs with vector instructions.
  This is the mature, fast route.
- [f4ncgb](https://arxiv.org/abs/2505.19304) (Heisinger, Hofstadler, 2025)
  does F4 for **noncommutative** algebras (free algebras), with sparse
  elimination mod p below 2³¹ and multi-modular lifting over ℚ, parallel on
  CPU threads. This is the closest match to our setting, since Hecke and
  Temperley–Lieb relations are noncommutative (Gröbner–Shirshov bases). It
  is open source (MIT).
- On GPUs, the only work found is
  [a 2026 design paper](https://arxiv.org/abs/2601.06765) (Gokavarapu) that
  proposes a GPU layout for building the Macaulay matrix and doing the mod-p
  modular reduction, and states **no measured results**. So GPU F4 is
  research, not an off-the-shelf tool.

**What it buys here, honestly.** For the algebras the paper uses, the
Gröbner–Shirshov basis is **already known and finite**: the Hecke quadratic
and braid relations, and the Temperley–Lieb relations. We do not need to
*compute* a basis; we need *normal forms* of very long words. For a known
basis, the normal-form map is linear: multiplying a normal form by one
generator g_i is a fixed sparse matrix M_i acting on the vector of
coefficients in the basis (each column has at most two nonzeros). So the
"linearised" computation of a word's normal form is a product of sparse
matrix-vector steps, M_{i_k} ⋯ M_{i_1} v. **That is exactly what the
Temperley–Lieb sweep (PR #10969) already does on the CPU.** The GPU version
is that sweep run modulo primes (§10.2, first exact GPU kernel). F4 proper is
only needed when a new quotient's basis is unknown (for example adding extra
nuclear relations), and then f4ncgb on the CPU is the first thing to try,
before any GPU work.

**Memory.** The full Temperley–Lieb algebra TL₁₆ has dimension
C₁₆ = 35,357,670 (Catalan number). One coefficient vector of 32-bit residues
is about 141 MB per prime, which fits on any recent GPU; several primes can be
run at once or in turn. The matrices M_i need not be stored: each thread works
out where its diagram goes. The Hecke algebra H₁₆ has dimension
16! ≈ 2.1 × 10¹³, so no full-basis method, CPU or GPU, works there; that is why
the corpus works in Temperley–Lieb and seminormal (per-block) bases.

**Exactness.** Mod-p arithmetic has no rounding. The CPU rebuilds the
rational coefficients (or, with several sample values of q, the Laurent
polynomials) and checks them: the answer must not change when one more prime
is added, and must match the exact `fmpq` engine at q = 3/2. Only then is it
used.

**Speedup.** Unmeasured. Sparse matrix-vector work is memory-bound, so a GPU
gains through memory bandwidth (often 5–20× a CPU's) rather than arithmetic;
a plausible range for the large cells is 5–50× over a multi-threaded mod-p CPU
sweep, and more over the current MPFR sweep, which is a different and costlier
computation. To be measured before any claim.

**First experiment (pre-register before running).**

1. Pick small cells from PR #10969's witness rows (A = 2..4).
2. Run (a) the existing exact `fmpq` sweep at q = 3/2; (b) a new Rust CPU
   sweep mod p for 4–8 primes, then Chinese remaindering and rational
   reconstruction. Pass: the two rationals are **identical**, byte for byte.
   *Done 2026-12-22, passed:* `computations/probes/tower_mod_p_gate/RESULT.md`.
3. Port step (b)'s kernel to WGSL and run it with `wgpu` on a software GPU
   (no hardware needed). Pass: residues identical to (b) for every prime.
4. Only then time (b) and (c) on real hardware at ¹²C size, and report time
   and memory against the MPFR sweep.

A failure at step 2 or 3 is a bug in the new code, never a change to a
recorded value; the exact CPU path stays the default and the checker.

### 10.6 The Macaulay-matrix idea on the q-tower

Owner, 2026-12-03: *"how [does Faugère's] Macaulay-matrix approach adapt
[to the] q-tower?"*

**Short answer: on the tower, the Macaulay matrix is already solved, and what
is left is a sparse, block-structured, per-column sweep that fits a GPU
well.**

**1. The basis at each level.** In F4 the columns of the Macaulay matrix are
monomials and the rows are relations; row reduction finds the normal-form
monomials. On the tower these are known in closed form:

| Tower | Level | Normal-form basis (the "monomials") | Size |
|---|---|---|---|
| Temperley–Lieb TLₙ | n strands | non-crossing diagrams (reduced words in the Jones normal form) | Catalan Cₙ (C₈ = 1430, C₁₆ = 35,357,670) |
| Hecke Hₙ(q) | n strands | reduced words T_w, w in Sₙ | n! |
| Coloured tower (mtower, `computations/mtower_fusion_engine.py`) | colour k, strands n | fusion paths (k, j₂, …, jₙ = J), each step jᵢ₊₁ ∈ jᵢ ⊗ k | grows with k and n; d ≈ 300 per block at k = 20, n = 4 (engine docstring) |

Because the braid, Hecke and Jones–Wenzl relations give a **known, finite**
Gröbner–Shirshov basis, running F4 to rediscover it would only re-prove what
is known. The useful content of the Macaulay matrix is the **action matrix**
of each generator on the normal-form basis: the matrix that rewrites
"basis element × σ_g" back into the basis. On the tower that matrix is
written down directly: diagonal for σ₀ and, for σ_g (g ≥ 1), a small dense
block (the q-6j recoupling) that changes only the label j_{g+1}, with at most
k + 1 nonzeros per column.

**2. How level n + 1 is built from level n.** The path basis is a Bratteli
diagram: a path of length n + 1 is a path of length n plus one admissible
step. The generators σ₀ … σ_{n-2} act at level n + 1 exactly as at level n,
on the first n labels, and as the identity on the new label (the inclusion
map). Only the new generator σ_{n-1} needs a new local block, and that block
depends only on three labels (j_{n-1}, ·, j_{n+1}) and on k, which is why the
engine already caches it once per block (`_local`). So each level reuses all
of the previous level's operators, and the matrices are block-diagonal over
the final label J with small dense blocks inside. In colour, going from k to
k + 1 changes the blocks themselves (new q-6j values); the tower in k is a
family of new matrices, not an extension of the old ones.

**3. Where the GPU fits.** The trace Σ_J [J+1] tr(ρ(word)) on block M_J is
computed column by column: each basis column is pushed through the letters of
the word independently (`qtrace` already does this on the CPU). Every column,
every block J, every colour k and every word is an independent job. That is
the GPU-shaped part: thousands of independent short sparse sweeps.

**4. Exact arithmetic and multiple primes.** Two obstacles, each with a
standard answer:

- **Square roots.** The engine uses the orthogonal (unitary) normalisation,
  with √([e+1][c+1]) and the square roots inside the quantum Racah formula.
  These square roots come only from a diagonal change of basis on the paths,
  and the trace does not depend on that change of basis. In the
  Kauffman–Lins normalisation the recoupling coefficients are rational in q.
  Step 1 of the experiment below checks this on the engine's own
  matrices before anything relies on it.
- **Fractional powers of q.** The eigenvalues are q^{c(c+2)/4}, so work in the
  variable s = q^{1/4}. Then every matrix entry is a rational function of s
  with integer coefficients.
  *Checked 2026-12-22:* s is not needed. The labels c in V_k ⊗ V_k are even, so
  c(c+2)/4 is an integer and every entry is rational in q itself
  (`computations/probes/tower_mod_p_gate/RESULT.md`).

Then each trace J_k(W) is a Laurent polynomial (or rational function) in s
with integer coefficients. Computed **mod p** at many sample values s ∈ F_p,
over several 31-bit primes, it is rebuilt exactly by interpolation in s,
Chinese remaindering and rational reconstruction. The primes, sample points,
colours and levels are all independent, so they run side by side. The exact
result is then evaluated at q₀ with `arb` on the CPU and compared with the
current `arb` engine. The two must agree within the engine's ball radius.
That comparison is the error bound.

The **cost to watch** is the degree in s. It grows with the word length and
with k² (the eigenvalue exponents), so the number of sample points needed
grows with it. At large k this may be thousands of sweeps per prime. For a
number at q₀ only, the simpler GPU route is f64 (native only) with an `arb`
check, as in §10.1 route 2.

**5. Is it worth it?** The current engine already uses the tower structure
(block-diagonal, cached local blocks, sparse columns). The mod-p route adds two
things: an **exact** polynomial in q for each J_k(W), which the `arb` engine
cannot give, and GPU parallelism over columns, k and words. The speedup is
unmeasured.

**6. First experiment (pre-register before running).**

1. **Gauge check:** for n = 4 and k ≤ 4, rebuild the σ_g matrices in a
   rational (Kauffman–Lins) normalisation. Confirm that every entry is in
   ℚ(s) and that the traces equal the engine's `qtrace` at q₀ within the
   `arb` radius.
2. **TL₈ normal forms both ways:** reduce a fixed set of words in TL₈
   (1430 basis diagrams) with (a) the existing exact reducer and (b) a
   sparse mod-p sweep plus Chinese remaindering, at q = 3/2. Pass: identical
   rationals.
3. **mtower n = 4, k = 1 … 10:** compute J_k(W) for the engine's test words by
   the mod-p route (CPU Rust first), reconstruct the polynomial in s, evaluate
   at q₀ with `arb`. Pass: inside the `arb` engine's ball for every k. Record
   the degree in s and the number of primes needed against k.
4. **Optional F4 sanity check:** build the Macaulay matrix of the TLₙ
   relations mod p for n = 4, 5, 6. Confirm that row reduction leaves exactly
   Cₙ normal-form monomials. This shows that F4 rediscovers the known basis,
   and measures what rediscovering it costs.
5. Only after 1–3 pass: port the column sweep of step 3 to WGSL, check
   identical residues on a software GPU, then time it on real hardware.

A failure is a bug in new code; no recorded value changes. The `arb` engine
stays the default and the checker.
