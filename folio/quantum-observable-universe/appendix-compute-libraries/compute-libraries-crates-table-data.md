| Crate | Layer | What it computes |
|---|---|---|
| `gs-basis` | Algebra | General non-commutative Gröbner–Shirshov bases over free associative algebras and Laurent rings, with Hecke and Temperley–Lieb normal-form and layer-peeling engines |
| `hecke-engine` | Algebra | Gröbner–Shirshov reduction in $H_n(q)$, Gram matrices and Markov traces of braid words |
| `borromean-recurrence-crt` | Algebra | Modular sampling and multi-prime Chinese-remainder lifting for the Borromean coloured-Jones recurrence |
| `qou-clarabel` | Certified optimisation | Multiple-precision Clarabel solver returning certified LP duals and Frobenius-cone certificates |
| `qou-gg-core` | Model evaluation | Exact algebra of the four-term photon, photon collisions up to four photons, linking-neutral cuts and the atomic chart for $Z = 0, \dots, 118$ |
| `qou-gg-eval` | Model evaluation | 80-digit evaluation at the proton-pinned $q_0$ of γγ hadrons, four-photon products, flavoured nucleons, lepton pairs and $A = 1, \dots, 4$ nuclear braids |
| `qou-gg-cli` | Model evaluation | Command-line emitter that combines `qou-gg-eval` and `qou-clarabel` into the γγ hadron table's witness |
| `qou-values` | Model evaluation | Witnessed-value evaluator with Fréchet-Jacobian uncertainty propagation, used for the accuracy scorecard and for values quoted in the text |
| `pyhecke-native` | Bindings | Python bindings to `hecke-engine` |
| `hecke-engine-wasm`, `hecke-engine-node`, `hecke-engine-c`, `hecke-engine-jvm` | Bindings | WebAssembly, Node.js, C and JVM bindings to `hecke-engine` |
| `qou-visualizer-core`, `qou-visualizer-wasm` | Visualisation | Physics and interferometry routines for the interactive simulators, and their WebAssembly build |
