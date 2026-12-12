# qou-particles

The particles, nuclei, atoms and molecules of the paper, as data, for Rust
(this crate) and Python (`qou_substrate.particles`). Both are generated from
[`catalogue.json`](catalogue.json) by `scripts/gen-particle-catalogue.py`
(`--check` in CI-free QA).

Each entry gives the content block that defines it, the Lean declaration that
block points at, and the Lean declarations that fix its data: braid word,
exact charge, strand weight `2T₃`, generation, quark content, `(Z, N)`.

```rust
use qou_particles::{particle, Nuclide};
let mu = particle("muon").unwrap();
assert_eq!(mu.word.unwrap().writhe(), 3);
let fe56 = Nuclide { z: 26, n: 30 };
let ame = fe56.ame2020(); // comparison data only
```

```python
from qou_substrate import particles as P
P.get("proton").content          # ('up-quark', 'up-quark', 'down-quark')
P.get("electron").comparison_values()   # measured, comparison only
```

**Measured values never enter a definition.** `comparison` lists data-refs
into `library/` (CODATA 2022, PDG 2024, AME 2020); they are labelled
comparison data, never an input to a derivation or a proof.

To add a definition: add the entry to `catalogue.json` (its `label` must be a
`def:` block; the Lean ref is copied from the block), run the generator, and
add a test that mirrors the Lean theorem the data comes from.
