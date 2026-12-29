# Is the atom-word formula a derivation of binding energies?

Bean `qou-twjt`, block `conj:atom-word-mass-derivation`:

    B = m_e · ν · [tr(T_w) + tower(T_w) + tr(C)]   at the physical q.

**Answer: no.** As a formula for binding energies it is refuted: it contradicts the additivity of energy, which the paper takes as a named choice (N18). It also gives a single proton a binding energy. The Lean in the block proves only that recorded numbers are not negative.

Lean: `folio/quantum-observable-universe/lean/QOU/MassTheory/TraceLinearNotAdditive.lean`, over a commutative ring (polynomials over the integers for the Borromean word). No paper text and no scored value was changed.

## 1. What each symbol is

| Symbol | Status |
|---|---|
| `tr(T_w)` | Defined: the Markov trace of the word. |
| `T_w` for a nucleus | Not given. The table in the block marks the step that finds it as "not implemented". |
| `ν` | Not defined. The block calls it a multiplicity of the solution of a semidefinite program. The audits of June 2026 tried six definitions, and none gives the values used (1, 2, 2). Those were put in by hand (bean `qou-kyh5`). |
| `tower`, `tr(C)` | Defined in `conj:knot-mass-formula-unified`. The block's argument says that it does not derive them. |

The title of the block has the trace term alone. The statement has three terms. These are two different formulas.

With `ν` undefined, the formula predicts nothing for a nucleus. For the proton, the neutron and the electron the block fixes `ν = 1`.

## 2. The trace term is not additive

Two separate systems have the sum of their energies. The Markov trace of separate words is the product of their traces. For two copies of a word with trace `t`, an energy `m_e ν t` then needs an integer `ν₂` with

    ν₂ t² = 2 ν t,   so   ν₂ t = 2 ν      (`mult_two`; for more copies, `copies`).

For the nucleon's Borromean word, `t (h² + 4) = 4 + h² - 3h⁴ - h⁶` with `h = q - 1/q`. As an identity in `q` this forces `ν = ν₂ = 0` (`borromean_forces_zero`). So **no positive integers make the trace term additive for all `q`**. At a single `q` where `t < 1`, `ν₂` would have to be larger than `2 ν` (`two_ge`), so the multiplicity would have to change to undo the trace.

N18 says that the mass is additive over separate parts and that the unknot has mass zero. For a multiplicative trace this leads to a logarithm. The paper uses that form elsewhere: `B = -E₀ log(tr(bound)/tr(free))`. It is zero for free nucleons, and it is additive. A formula linear in the trace is neither.

## 3. The whole formula

By hand, at `q = 1`. A word without crossings stands for `n` free strands. There all `V̂_i = 1`, `z = 1/2`, and with `L = π²/12` the bracket is

    1 + (n-1) L - (n-1)(n-2) L/8 + Σ 1/f_λ,

where `f_λ` are the dimensions of the representations of the symmetric group. For `n = 1, 2, 3, 4` this is 2, 3.82, 4.94, 6.02. Free strands should have energy zero, or at least `n` times the same number. They have neither. The tower even brings in a term that falls like `n²`.

## 4. A single particle

With `ν = 1` the trace term gives a proton the binding energy 0.510 MeV, and an electron 0.353 MeV (at the proton value of `q`). A single proton has nothing to be bound to, so its binding energy is 0. If the formula is read as a mass instead, the author note in the block already records that it is too small by a factor of 173.

## 5. What the Lean and the computation show

- The theorem `atom_word_mass_derivation` proves `MassIdentity`, and `MassIdentity` is the statement `B ≥ 0`. Its three hypotheses are `m_e ≥ 0`, `M ≥ 0` and `B = m_e M`. The ten "validated atoms" prove that ten recorded numbers are not negative. The sentence in the block that they "satisfy the identity directly" says more than this.
- The block cites two witnesses. In one, `unified-low-isotope-predictor`, the predicted binding energy of the deuteron is **-160,055 MeV** (measured: 2.22 MeV), and tritium has -286,108 MeV. The other, `d-from-scratch`, gives 2.41 MeV for the deuteron, but it uses other terms, among them a shell term that is not in the block.

The numbers in this section and in section 4 are comparisons. They are not part of any proof.

## 6. Proposed change, for the owner's approval

- Retire `conj:atom-word-mass-derivation`, its argument and its three tables to fsh-guts, with the Lean file.
- `conj:kashaev-density-equals-sdp-multiplicity` rests on the same undefined `ν`. Its evidence is two values that were put in by hand. It should be retired with it.
- `conj:joint-tower-sdp-confinement` and the antiquark ledger cite the block. They need the reference removed, and a look at what is left of them.
- Where the paper needs a formula for binding from the trace, point to the logarithm of the ratio of traces, which N18 supports. That formula is not derived either: the word of each nucleus and the scale `E₀` are still open.

## 7. Literature

Multiplicativity of the Markov trace on separate words is standard (Ocneanu; Jones 1987) and is on main as `tr_chainWord_add` for grouped words. No search was made for this item.
