The numerical results of the paper are computed by a set of Rust libraries kept in the repository's top-level Cargo workspace, under `crates/`. They play the same role for computation that the Lean libraries of [Annex E](#app:formalisation-notes) play for proof. The design choices behind them are summarised in [Compute infrastructure](#sec:authors-note-compute), and the algorithms they implement are stated in [Annex B](#app:mass-binding-algorithms).

The libraries fall into four layers.

1. **Algebra.** Gröbner–Shirshov normal forms for non-commutative algebras in general, and for the Hecke algebras $H_n(q)$ and Temperley–Lieb algebras in particular. Markov traces of braid words are computed on these normal forms, one crossing at a time, without building a matrix representation.
2. **Certified optimisation.** A fork of the Clarabel interior-point solver that works in multiple-precision arithmetic, so the linear and semidefinite programs behind the confinement and shadow-price computations return dual variables to 80 digits rather than to double precision.
3. **Model evaluation.** Evaluators for photon words, hadron and light-nucleus braids, and the atomic chart, all at the proton-pinned $q_0$ and at 80 or more digits. These produce the committed witnesses that tables such as the γγ hadron table and the accuracy scorecard read.
4. **Bindings and visualisation.** Bindings to Python, WebAssembly, Node.js, C and the JVM, and a small physics library compiled to WebAssembly for the interactive simulators.

The table below lists each crate and what it does. A crate is a computational tool, and agreement between its output and a closed form is evidence about the arithmetic, not a proof; the proofs are the Lean statements cited from each block.
