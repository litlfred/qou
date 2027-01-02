# Cap and cup energy away from q = 1

Date: 2027-01-02. Thread "Derive the 12 in the proton mass formula".
Follows `2027-01-02-cap-cup-energy-one-nucleon.md` (PR 23042, which is stated
at `q = 1`). The readings of a turn as an energy are those of the bond
thread's note `2027-01-02-what-tells-two-neutrons-from-the-deuteron.md`
(on the bond thread's branch `claude/energy-from-the-vacuum-2027-01-02`, not in
this tree). None is picked here. In this note A1 is `|log_q t|`, A2 is
`φ(t) = |t - 1|`, A3 is `|t⁻¹ - 1|`, A4 is `t + t⁻¹ - 2`, and A5 is one turn for
the whole nucleon.

Lean: `QOU/MassTheory/ArcEnergyGenericQ.lean` (standard axioms only). Exact
scripts: `computations/probes/cap_cup_energy_generic_q/`.

## Answer in short

The `q = 1` no-go extends to every `q` for one kind of reading and fails for
the other.

- **It extends** to every reading that gives the two labels of an arc the same
  energy. On the two-dimensional strand the two labels have the turns `q⁻¹` and
  `q`. So this covers every reading that does not change under `q ↦ q⁻¹`, such
  as A1 (the size of the exponent) and A4 (`t + t⁻¹ - 2`). Such an energy adds
  `n` times one number to every state of every closure on `n` strands, at every
  `q`. The electron, muon, tau and proton get the same amount per state.
- **It fails** for readings that see the direction of a turn, such as A2
  (`|t - 1|`) and A3 (the same with the clock reversed). Then the energy per
  state has a part that depends on the word, and the proton differs from each
  lepton at every `q > 1` except at most finitely many (the roots of `P` and of the proton's `Z`).
- **It still gives no 12.** That part is a function of `q` that vanishes at
  `q = 1`. It is not a constant. It can equal `-12 m_e` only at a chosen `q`
  with a chosen unit and strength, and choosing those to get 12 would be
  fitting.

## 1. Every arc energy splits in two

On two labels, `2 f(a) = (f(0) + f(1)) + (f(1) - f(0)) w(a)` with `w = ∓1` the
label weight (`two_mul_arc_energy`). Summed over the `n` arcs of a state:
`2 Σ_i f(s_i) = n (f(0) + f(1)) + (f(1) - f(0)) H(s)`, where `H(s)` is the total
weight of the state (`two_mul_state_energy`).

- The first part is the same for every state of every closure on `n` strands.
- The second part is `(f(1) - f(0))/2` times the weight `H`. It is zero exactly
  when the two labels get the same energy (`state_energy_of_symmetric`).

For a reading `φ` of the arc's turn `t`, we have `f(0) = φ(q⁻¹)` and
`f(1) = φ(q)`. The second part vanishes when `φ(q) = φ(q⁻¹)`.

| Reading (bond note) | per arc: `f(0)`, `f(1)` (`q > 1`) | weight part |
|---|---|---|
| A1, size of the exponent | 1, 1 | none |
| A4, `t + t⁻¹ - 2` | `q + q⁻¹ - 2` twice | none |
| A2, `|t - 1|` | `1 - q⁻¹`, `q - 1` | `(q + q⁻¹ - 2)/2` times `H` |
| A3, clock reversed, `φ(t) = |t⁻¹ - 1|` | `q - 1`, `1 - q⁻¹` | `-(q + q⁻¹ - 2)/2` times `H` |
| A5, one turn for the whole nucleon | not an arc energy | — |
| C1, C2, colour | a nucleon's colour turn is 1 (bond note) | — |

## 2. The mean weight of a closure

The weight operator `H` on `V^⊗n` commutes with the braiding, and the arc
weights are `q^H` (`thm:braid-closure-quantum-trace`). So the mean weight over
the states of a closure is `dZ/Z` at `t = q`. This is a mean with the
state-sum weights, which can be negative (a `σ⁻¹` brings in `-(q - q⁻¹)`), and it
is defined where `Z ≠ 0`. Here with `Z(t) = Tr(t^H ρ(β))` and
`dZ = t ∂_t Z`.

On three strands, quantum Schur–Weyl duality (Jimbo 1986) gives
`Z = A s₃ + B s₂₁`, where `s₃ = t³ + t + t⁻¹ + t⁻³`, `s₂₁ = t + t⁻¹`,
`A = q^(exponent sum)` and `B` is the trace of the word in the two-dimensional
representation of `H₃`. This split is checked exactly for the four words by
`arc.py`. It is not proved in Lean.

- Where `Z₁ Z₂ ≠ 0`, two words have the same mean weight exactly when
  `(A₁B₂ - A₂B₁)(s₃' s₂₁ - s₃ s₂₁') = 0` (`mean_cross`).
- The second factor is `2 (q² - 1)(q² + 1)³ / q⁴` (`W_eq`). It is zero only at
  `q² = 1`, which is why everything agrees at `q = 1`.
- So the mean weight sees the word only through the ratio `B/A`.

The traces `B` (`trace_e`, `trace_mu`, `trace_tau`, `trace_p`; the
representation satisfies the Hecke and braid relations, `S0_hecke`,
`S1_hecke`, `braid`) are:

| word | `A` | `B` |
|---|---|---|
| electron `σ₀σ₁σ₀` | `q³` | `0` |
| muon `σ₀⁴σ₁⁻¹` | `q³` | `-(q¹⁰ - q⁸ + q⁶ - q⁴ + q² - 1)/q⁵` |
| tau `σ₀⁶σ₁⁻¹` | `q⁵` | `-(q¹⁴ - q¹² + … - 1)/q⁷` |
| proton `(σ₀σ₁⁻¹)³` | `1` | `-(q¹² - 3q¹⁰ + 3q⁸ - 4q⁶ + 3q⁴ - 3q² + 1)/q⁶` |

- **The proton differs** (`proton_differs_e`, `_mu`, `_tau`). Over a domain
  with `2 ≠ 0` and `q² ≠ ±1`, `dZ_p Z_l ≠ dZ_l Z_p` unless `P(q) = 0`. Where
  both `Z` are nonzero this says that the mean weights differ. The proton's `Z`
  has a root near 1.659, where its mean weight has a pole. The polynomial `P`
  is explicit, for an explicit polynomial `P` with `P(1) = -2`
  (`P_at_one`).
- The only roots of `P` above 1 are near 1.515 (electron), 1.613 (muon) and
  1.613 (tau), found numerically outside the proof. So for
  `1 < q < 1.515` the proton differs from all three.
- The exact mean weights are printed by `arc.py`. For example, the electron's
  is `(q² - 1)(3q⁴ + 4q² + 3)/((q² + 1)(q⁴ + 1))`.

## 3. Why this still gives no 12

- The weight part is `(φ(q) - φ(q⁻¹))/2` times `dZ/Z`. Both factors are rational
  functions of `q`, and both vanish at `q = 1`. For A2 the first factor is
  `(q + q⁻¹ - 2)/2`, of order `h²` with `h = ln q`, and the mean weight is of
  order `h`. So the difference between proton and lepton is of order `h³`.
- Its size in units of `m_e` is not fixed by the model. It needs a unit and a
  strength, and as `q → 1` it vanishes like `h³`. A fixed `-12 m_e` would need
  those chosen from the target, which is fitting.
- It could equal `-12 m_e` at one `q`, in a unit chosen for that purpose. With
  A2 at `q` near 1.11 the proton's total is lower than the muon's by about
  `0.0018` units, computed numerically outside the proof. Matching that to
  `12 m_e` would fix the unit from the target, which is fitting. The sign also
  depends on the reading: A3 reverses it.

## 4. What is proved, read, or chosen

- **Proved** (Lean):
  - the split of an arc energy into a label-free part and a weight part;
  - the symmetric readings are universal;
  - the cross identity and `W`;
  - the four traces `B`;
  - the proton differs from each lepton outside the roots of `P`.
- **Checked exactly by script, not in Lean:** the Schur–Weyl split
  `Z = A s₃ + B s₂₁` for the four words.
- **Readings:** which reading of a turn is an energy (A1 to A5). None is
  chosen here.
- **Choices that a 12 would need:**
  - a direction-seeing reading;
  - its unit and strength;
  - the point `q` at which it is compared.

## For the bond thread

The readings that do not see the direction of a turn (A1, A4) give every
three-strand closure the same cap and cup energy per state, at every `q`. The
readings that see it (A2, A3) separate the closures by `B/A`, a quantity of
order `h`, and they disagree on the sign. This matches the bond note's finding
that A2 and A3 favour opposite nuclei.

## Literature

- M. Jimbo, A q-analogue of U(gl(N+1)), Hecke algebra, and the Yang-Baxter
  equation, Lett. Math. Phys. 11 (1986) 247-252: the Schur–Weyl duality used
  in section 2.
- V. G. Turaev, Invent. Math. 92 (1988) 527-553: arc weights `q^H` in the state
  sum.

No source was found that reads cap or cup weights as additive energies.
