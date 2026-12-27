# Preregistration: is a q = 1 subtraction forced by a principle? (2026-12-26, bean qou-694w)

Written and committed before the script. Scope (a). Nothing is wired. No measured value is used.
The question "why is the multiple 2·θ(1)" belongs to another thread and is not touched.

Laws, with `p = 1/q`, `ħ = 1 − p`, `v = Vol(4₁)`, `s = (1+p²)(1+p²+p⁴)`, `ρ = tr_M(V³)`:
muon `v/ħ²`, proton `2 v s ρ/ħ² − 12`, electron 1, no constant for the leptons. A principle must turn the
constant-free proton expression into the law, that is, subtract a nonzero integer **free of `v`**, keep the pole term, and
leave the muon and the leptons without a constant. The value 12 is not required; whatever comes out is reported.

## Linear principles (they act on the pole term)

| Id | Principle | Operation |
|---|---|---|
| A | Normalise against the unlinked state | `ρ → ρ − 1` |
| B | Augmentation ideal of the braid group ring, or of `ℤ[q^±1]` at `q = 1` | `C → C − C(1)`, for `C = 2sρ` and `C = 1` |
| C1 | The mass vanishes in the classical limit | remove the whole principal part and the constant at `q = 1` |
| C2 | Minimal subtraction | remove only the constant term at `q = 1`, in the coordinate `ħ`, `q − 1` or `log q` |

**Expected by an existing theorem.** `ProtonConstantNoGo.twelve_eq_zero_of_rule`: a rule that is additive in the volume readout
has value 0 at zero volume, so it cannot give a constant free of `v`. A, B, C1 and C2 are all additive. I expect all
four to fail. The script only records what they subtract.

## Affine principles (a contribution that exists at zero volume)

| Id | Principle | Constant |
|---|---|---|
| D1 | Removal of zero modes: `Tr′ = Tr − Tr(β | ker)`, the kernel being an S₃-representation `K` | `−χ_K(β)` |
| D2 | Index with boundary (Atiyah–Patodi–Singer): the correction is half the kernel | `−χ_K(β)/2` |
| E | The unlinked state has a mass `κ` per closed component | `−κ·c(β)`, `c` = number of components |

For D the kernels tested are the trivial representation, the permutation representation ℂ³, the strand space (ℂ²)^⊗3, the
colour space (ℂ³)^⊗3 and the regular representation. For E also `c − 1`.

**Expected.** At `q = 1`, proton: identity; `V²`: 3-cycle; leptons: transpositions. By result 5 of the audit only
multiples of the regular representation pass, so D1 gives 6 or a multiple and D2 gives 3 or a multiple. E fails.

D is a real theorem only if there is an operator whose heat trace is the law. So for D the write-up must also check the
**shape**: a pole `ħ⁻²` with a volume coefficient, no other power of `ħ`, and an integer constant.
A "yes" needs the principle to produce the pole term and the constant from one operator that is already in the corpus.
