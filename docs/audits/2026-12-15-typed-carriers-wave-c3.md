# Typed conjecture carriers, wave C3 (2026-12-15)

Owner card 2026-12-14 23:54Z, option *"Typed Prop + non-vacuity witness"* (row in
[`owner-rulings.md`](../coordination/owner-rulings.md)). Bean `qou-cj03`; issue #14518. Waves C1 and C2:
[`…-wave-c1.md`](2026-12-15-typed-carriers-wave-c1.md),
[`…-wave-c2.md`](2026-12-15-typed-carriers-wave-c2.md).

**Outcome: no carrier in this wave can yet be stated on corpus objects.** Every C3 carrier
compares two things, and in each case at least one of them is not defined in Lean. Writing a
`def … : Prop` over caller parameters again would repeat the defect this card retires, so this
wave records the missing object for each carrier and changes no Lean.

The Markov trace itself is **not** the gap. A concrete Ocneanu trace exists on main:
`heckeMarkovTrace s h z` on `QOU.Hecke.IwahoriHecke K q n`
(`mass-endomorphism/markov-trace-hecke-functional.lean`, cyclic and normalised, built on the
tower trace `towerTr`). What is missing is (a) the Gröbner–Shirshov filtration `J^ℓ(q)` on that
algebra, which every graded trace and residue below is defined through, and (b) a link from
the `opaque` `markovTrace` on the other presentation, `IwahoriHeckeOfSn R q n`
(`HeckeTemperleyLieb/IwahoriHecke/MarkovTrace.lean`), to `heckeMarkovTrace`. The first five
rows below wait on (a).

## Literature

The Markov trace exists and is unique once normalised (Jones 1987; Ocneanu, in Freyd et al.
1985; Wenzl 1988, the blocks' own citations), and the corpus has it. The filtration is the
blocks' own construction (`prop:graded-markov-trace-from-gs-filtration`); no external
reference defines it.

## Carriers that cannot yet be stated on corpus objects

| block | carrier | what must exist first |
|---|---|---|
| `conj:gs-graded-markov-trace-existence` | `GradedMarkovTraceExistence R q n`: already on the corpus algebra `IwahoriHeckeOfSn` | the filtration `J^ℓ(q)`; and the class names the `opaque` `markovTrace` on `IwahoriHeckeOfSn`, not the concrete `heckeMarkovTrace` on `QOU.Hecke.IwahoriHecke` |
| `conj:gs-residue-at-root-existence` | `ResidueAtRoot R`: the projection part is proved on main (`QHabiro.instResidueAtRoot`, `BraidKnotOctonion/QHabiroCompletion.lean`) | the open part, `Φ_q · tr_{M,ℓ} ∈` Habiro ring, needs the graded trace `tr_{M,ℓ}` |
| `conj:gs-spectral-decomposition-existence` | field `spectral_decomposition` of `GBResidueSpectralSum R` (all data caller-supplied) | the descended trace, the graded traces and the residues as definitions |
| `conj:gs-archimedean-agreement-trace`, `conj:gs-archimedean-agreement-residue` | `archimedean_agreement habiroTraceEval gbMass ε` (caller reals) | the degree-48 Markov-normalised Habiro trace of the proton braid evaluated at `u₀`, and the Gröbner–Shirshov mass, as definitions |
| `conj:brane-tower-z-habiro` | `BraneTowerZHabiro n₀ q`, with a caller-chosen `recoversBinding : Prop` | as written the target is the measured binding energy, which may not enter a formal statement; it needs the cyclotomic projection at `n*` and a *derived* binding to compare it with |
| `conj:jet-convergence-classical-limit` | `jet_convergence_classical_limit R` (caller `a`, `aInfty`); `SeqOrderConverges` is defined | the per-level invariant `a_k(β)` for every `k` (only level 3 is built, `jetNumerator3`) and the limit `a_∞(β)` |
| `conj:jet-filtered-knot-factor` | `jet_filtered_knot_factor R` (caller `knotFactor`, `jonesQuotient`) | the canonical nuclear quotient braid and its Jones invariant. The Bethe–Weizsäcker factor carries fitted coefficients, so that side cannot enter a formal statement without a derived replacement |
| `conj:jet-tower-uniform-delta-max` | `JetTowerUniformDeltaMax ρ` (caller `delta`, `delta_max`) | the per-level binding contribution `δ_n` as a definition |
| `conj:archimedean-remainder-exponential-decay` | `ArchimedeanRemainderExponentialDecay remainder`: already a predicate on a sequence | the truncation remainder the block means, as a definition |
| `conj:two-filtration-bridge` | `TwoFiltrationBridge` (caller `dII`, `isChiralPair`); `gbDepth` is defined and computed | the iterated-integral depth lift `d_II(λ)` of `e_λ`, and the chiral-pair predicate |
| `conj:qdifference-kernel-prolongation-symbol` | `QDifferenceKernelIsProlongationSymbol R` (caller `kernel`, `prolongationSymbol`) | the `q`-difference kernel coefficients from `R(q, x)` and the jet-prolongation symbol |
| `conj:tau-all-orders-bridge` | `tau_all_orders_bridge α κ` (caller sequences); proved through its right disjunct when `α` has finite support and `κ` does not | `α` (the `h^{2k}` crossed-module curvature traces along the Borromean braid) and `κ` (the `h^{2k}` Jones coefficients of the same braid) as sequences |

## Out of scope in this wave

- `conj:gs-spectral-sum-finite`, `conj:c1-ggm-bar-parity-faces`: the `lean.ref` is a theorem.
- `conj:qou-motivic-galois-instance`: no `lean.ref`.
