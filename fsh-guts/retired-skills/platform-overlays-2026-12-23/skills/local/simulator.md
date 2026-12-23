---
name: simulator
roles: [collaborator, owner]
input: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/change-set.schema.json
---

# Simulator Skill

## Role

Create, configure, and manage interactive simulator content objects.
Simulators are standalone HTML visualisations integrated into the paper
via the content-object framework, with parameterised views for snapshot
generation and interactive exploration.

## Content-object triple

Each simulator is a content object with three files:

```
content/<paper>/<chapter>/
  <simulator-name>.ts    — manifest (kind, params, views, html ref)
  <simulator-name>.md    — documentation (explains simulator + default view)
  <simulator-name>.html  — NOT here; lives at repo root (served as static file)
```

The `.html` file is a standalone single-page app served at the repo root
(e.g. `q_double_slit.html`). The `.ts` manifest references it via the
`html` field.

## Type system

### SimulatorBlock

```typescript
interface SimulatorBlock extends BlockBase {
  kind: "simulator";
  label: string;       // prefix: "sim:"
  html: string;        // path to HTML file (relative to repo root)
  defaultView: SimulatorView;
  views?: SimulatorView[];
}
```

### SimulatorView

```typescript
interface SimulatorView {
  name: string;        // e.g. "default", "bach-2013"
  title?: string;      // display title
  params: Record<string, number | string | boolean>;
}
```

### SimulatorRef (on other blocks)

Any block can reference a simulator via the optional `simulator` field:

```typescript
interface SimulatorRef {
  ref: string;    // label of the simulator (e.g. "sim:q-double-slit")
  view?: string;  // named view to activate (default: "default")
}
```

Multiple blocks can reference the same simulator with different views.

## Label convention

| Block kind | Label prefix | Example |
|-----------|-------------|---------|
| `simulator` | `sim:` | `sim:q-double-slit` |

## Builder function

```typescript
import { simulator } from "../../schema/builders";

export default simulator({
  label: "sim:q-double-slit",
  title: "q-Deformed Double-Slit Simulator",
  html: "q_double_slit.html",
  uses: ["def:aether-parameter", "prop:local-aether-q"],
  tags: ["double-slit", "q-deformation", "simulation"],
  defaultView: {
    name: "default",
    title: "Default: moderate q-deformation",
    params: { q: 1.1097, D: 0.5, d: 100, lambda: 500 },
  },
  views: [
    {
      name: "classical",
      title: "Classical limit (q = 1)",
      params: { q: 1.0, D: 0.5, d: 100, lambda: 500 },
    },
  ],
});
```

## Attaching simulators to blocks

Add a `simulator` field to any remark, example, definition, etc.:

```typescript
export default remark({
  label: "rem:q-deformed-double-slit",
  title: "Macroscopic scattering and the q-deformed double slit",
  simulator: { ref: "sim:q-double-slit" },
  // Or with a specific view:
  // simulator: { ref: "sim:q-double-slit", view: "bach-2013" },
});
```

The viewer renders a `[simulate]` button in the block header.

## Viewer integration

- **[simulate] button**: Appears in block header actions for any block
  with a `simulator` ref. Opens the simulator overlay.
- **Simulator overlay**: Full-screen iframe (below the control bar)
  loading the HTML simulator with view params as URL query params.
- **View selector**: Dropdown in the overlay header to switch between
  named views without closing the overlay.
- **Hash route**: `#/simulate/sim:q-double-slit` or
  `#/simulate/sim:q-double-slit/bach-2013` deep-links to a simulator.

## LaTeX rendering

Simulators render as `\begin{remark}` environments in LaTeX. If a
`rendered[]` snapshot is available, it is included as
`\includegraphics`. The `.md` documentation is rendered as the
environment body.

## Parameter passing

Parameters are passed to the simulator HTML via URL query string.
Simulator HTML files should read `URLSearchParams` on load:

```javascript
const params = new URLSearchParams(location.search);
const q = parseFloat(params.get('q') || '1.0');
```

## Existing simulators

| Label | HTML file | Description |
|-------|----------|-------------|
| `sim:q-double-slit` | `q_double_slit.html` | Overhead particle diffraction |
| `sim:double-slit-analytical` | `double_slit_simulator.html` | Analytical intensity plotter |
| `sim:brings-surface` | `brings_surface.html` | 3D spectral resolvent |
| `sim:quantum-brings-surface` | `quantum_brings_surface.html` | Chiral tubes + multi-canvas |

## Workflow: Adding a new simulator

1. Create the standalone `.html` simulator at the repo root
2. Create `.ts` manifest with `simulator()` builder in the relevant chapter
3. Create `.md` documentation explaining the simulator and its default view
4. Add the simulator block name to the chapter manifest's section blocks
5. Attach `simulator: { ref: "sim:..." }` to relevant remark/example blocks
6. Optionally add `rendered[]` snapshot for the LaTeX PDF

## Constraint rules

- `simulator-html-exists`: simulators must have an `html` field
- `simulator-ref-resolve`: blocks with `simulator.ref` must reference
  an existing simulator label in the document
- `md-exists`: simulators must have a companion `.md` file
- `uses-resolve`: standard cross-ref validation applies

## Library API for outside users

[`simulators/README.md`](../../simulators/README.md) is the reference for
building on the simulators: the registry `simulators/index.json` (generated by
`bun scripts/simulators-index.ts`, `--check` when stale), the host protocol
(`qou-sim-export`, `qou-sim-data`), the headless driver
`simulators/lib/headless.mjs`, the CLI `node scripts/sim.mjs`, and the qou-mesh
engine `simulators/lib/qou-mesh.mjs`. A page registers `getData` (the values it
draws, exact where it has them) and `mirrors` (the Rust or Python code computing
the same). After adding or renaming a simulator, regenerate the registry.

## Figures made with a simulator (provenance, "Generated with: ...")

A simulator can draw a figure for the paper, and the figure then cites the
simulator as its source, like any other source. Issue #11131 (owner,
2026-12-03). The same record serves a figure made by a script.

**The record.** `figures/<slug>.provenance.json`, schema
`qou-figure-provenance/v1`, typology `typologies/figure-provenance.json`,
directory `figures` in `qou.json`. It is JSON-LD with a W3C PROV-O context, so
it reads as a KG node. The author writes the request half: `id` (`fig:<slug>`),
`title`, `generator` (`kind: "simulator"`, `ref: "sim:..."`, `path`, `title`),
`view` (a named view of the sim: block), `params` (exactly that view's params),
`seed` (integer or null), `select` (the svg or canvas to export), `lean`
(package-qualified refs the drawing depends on), `uses`, `empiricalInputs`
(did any measured value enter the figure), `output.path`, and `pdf: true` for an
SVG that pdflatex must read. The generator fills the receipt half: the commit,
the sha256 of every file the page loaded (page, libraries, wasm), the engine,
the output hash, the date and the `generatedWith` line.

**Steps.**

1. Make the page speak the contract: load `lib/figure-provenance.js` and
   `lib/qou-sim.js` in `<head>`, read its parameters from `QouSim.params`, mark
   controls `data-qou-chrome` (hidden under `?embed=1`), and after the first
   draw call `QouSim.register({ref, title, figure, getParams, lean, uses,
   empiricalInputs})` then `QouSim.ready()`. Randomness goes through
   `QouSim.rng()` so `?seed=` reproduces it. The page then has an **Export
   figure** button that saves the figure and a browser-side record.
2. Add a named view to the sim: block with the figure's parameters.
3. Write the record's request half, **commit the page**, then run
   `node scripts/figure-from-simulator.mjs figures/<slug>.provenance.json`.
   A figure made from uncommitted code names a commit that did not draw it, and
   the checker refuses it.
4. Add the figure block with one call:
   `export default generatedFigure({label: "fig:<slug>", caption: "...", uses: [...]})`
   from `folio/schema/figure-provenance.ts`. It is an ordinary `diagram` with
   `meta.file`; its caption ends with the record's Generated-with line, and its
   `simulator` ref opens the live panel at the same view (the viewer's
   [simulate] button). Never copy the line by hand.
5. Check: `bun scripts/check-figure-provenance.ts` (files, hashes, sim block and
   view, Lean refs, caption) and `node scripts/figure-from-simulator.mjs --check`
   (re-renders in Chromium and compares the output hash).

**Live panel outside the viewer.** `<qou-sim-panel record="figures/<slug>.provenance.json">`
(`simulators/lib/qou-sim-panel.js`) shows the static figure with its line, and
loads the simulator in place at the same parameters only when the reader asks.
`figures/index.html` lists every record this way.

**Rule.** A figure with `empiricalInputs: true` may illustrate a comparison but
may not be cited in `uses[]` by a theorem, lemma, proposition, corollary or
proof; the checker enforces it.
