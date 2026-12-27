# Is the quantum dilogarithm volume a binding energy?

Bean `qou-mfv6`, block `conj:quantum-dilogarithm-binding-energy`: `E_bind = Φ_q / ℏ_q²`, with `ℏ_q = 1 - 1/q`.

**Answer: no.** The conjecture is refuted in three ways. The first two are proved, up to one fact from experiment in the second. The third is a comparison with measured values.

1. It has the wrong behaviour at `q = 1`. `Φ_1` is not 0 for any nucleus, so `Φ_q / ℏ_q²` has no finite limit.
2. It cannot single out the deuteron. The deuteron always lies strictly between two neutrons and two protons, for every `q > 1` and either sign of the energy.
3. The ratios for light nuclei are wrong, and they do not depend on a unit.

Lean: `folio/quantum-observable-universe/lean/QOU/MassTheory/DilogVolumeNotBinding.lean`, over an (ordered) commutative ring. No paper text and no scored value was changed.

## 1. What `Φ_q` is

By its definition `Φ_q` is the logarithm of the Markov trace of the nuclear word, `Φ_q = Σ log |V̂_i|`. The word has one strand for each nucleon. At the generator `σ_i`, nucleon `i` meets each later nucleon once. A crossing is

| Pair | Crossing | Factor `V̂` of a single crossing |
|---|---|---|
| two protons | `σ` | `z` |
| two neutrons | `σ⁻¹ = σ - h` | `z - h` |
| mixed | mean of the two, `σ - h/2` | `z - h/2` |

with `h = q - 1/q` and `z = q³/(q² + 1)`.

It is not a dilogarithm. The function in `conj:quantum-dilogarithm` is `Σ (-1)^(n+1) zⁿ / (n [n])`, which is a different function with the same symbol. The step from one to the other is taken as an assumption in the paper's argument.

## 2. At `q = 1`

There `h = 0` and `z = 1/2`, and every crossing is `σ` with `σ² = 1`. A chain of `k` crossings has the factor 1 for even `k` and 1/2 for odd `k` (`chain_even`, `chain_odd`). The last generator always has one crossing. So `Φ_1 ≤ -log 2` for every nucleus with two or more nucleons (`last_factor`).

The block expects `V̂_i(1) = 1` and `Φ_1 = 0`. Both are false. As `q` tends to 1, `Φ_q / ℏ_q²` tends to minus infinity.

## 3. The deuteron lies between the other two pairs

The factor of the mixed pair is the mean of the other two (`pair_mean`). For `q > 1` the order is

    two neutrons < deuteron < two protons.

So every strictly increasing or decreasing function of the factor keeps the deuteron strictly between them (`reading_between`, `reading_between_anti`). `log V / ℏ_q²` is such a function, and so is its negative. Whatever threshold one sets, if the deuteron is bound, then so is one of the other pairs. In nature only the deuteron is bound. That fact comes from experiment, so it is not in the Lean statement.

The reason is the averaged crossing of the mixed pair. No choice of `z`, `h` or unit changes it, as long as the factors are positive. They are, for every `q > 0` (`neutron_pair_pos`).

With the sign as printed, the deuteron's energy is also negative for `1 < q ≤ 2`: its factor `(q⁴ + 1)/(2q(q² + 1))` is less than 1 (`deuteron_lt_one`).

## 4. Comparison with measured values

This is not part of any proof. The value of `q` is the one from the proton mass, 1.10998. The table gives `Φ_q` divided by that of the deuteron, for the order of nucleons that makes `Φ_q` lowest, as the paper prescribes.

| Nucleus | Formula | Measured |
|---|---|---|
| tritium | 1.32 | 3.81 |
| helium-3 | 0.91 | 3.47 |
| helium-4 | 2.23 | 12.72 |

By this formula, helium-3 would be bound less than the deuteron. For the highest order the numbers are lower still (1.06, 0.71, 1.77).

## 5. Proposed change, for the owner's approval

- Retire `conj:quantum-dilogarithm-binding-energy` and `prf:quantum-dilogarithm-volume` (the argument for it) to fsh-guts. The remark on its consequences goes too, or keeps only the parts that do not use the conjecture.
- Keep `def:quantum-dilogarithm-volume`. The logarithm of the trace is well defined.
- In the introduction to the atomic shells, drop the sentence that announces the conjecture.
- Optional: put a short proposition in its place, "the mixed pair is the mean of the other two", with section 3 as its proof. It tells a reader why a trace with an averaged mixed crossing cannot bind the deuteron alone.

`conj:topological-mass-formula`, on which the conjecture rests, was already marked "not a conjecture" in the audit of 28 November.

## 6. Literature

No outside result is used. The factorisation of the trace is the paper's `thm:markov-trace-factorization` (Lean `tr_chainWord`). No search was made for this item.
