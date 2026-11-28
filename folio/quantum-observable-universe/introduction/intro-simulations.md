Several constructions in the paper come with an interactive simulator in the online edition, where the reader can vary $q$ and other parameters and watch the result change.

- **Interference.** The [analytical double slit](#sim:double-slit-analytical) and its [$q$-deformed version](#sim:q-double-slit) draw the fringe pattern of particles passing two slits, with the phase governed by the categorical Dirac operator.
- **Bring's surface.** The [basic](#sim:brings-surface) and [extended](#sim:quantum-brings-surface) simulators plot spectral resolvent coordinates and related charts on Bring's surface.
- **Decay.** The [half-life simulator](#sim:beta-decay-halflife) and the [braid visualiser](#sim:beta-decay-braid) show β-decay as an insertion into the nuclear braid word.
- **Atoms as knots.** The [knot diagrams of light atoms](#sim:knot-atom-diagrams) and the [knot periodic table](#sim:knot-periodic-table) display the knots and links assigned to atoms.

The simulators are illustrations. The results the paper relies on are the committed numerical witnesses, computed on the stack described in [Compute infrastructure](#sec:authors-note-compute): a Rust library for Hecke algebras with Python and WebAssembly bindings, and a higher-precision semidefinite solver. Each Rust library is listed in [Annex G](#app:compute-libraries), and the algorithms they implement are given in [Annex B](#app:mass-binding-algorithms).
