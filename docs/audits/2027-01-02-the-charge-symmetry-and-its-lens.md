# The charge symmetry, and what observing with it does

2027-01-02. Work item qou-vwl3. Research note: no page, number or definition changes. Follows
`2027-01-02-all-strands-one-photon-loop.md`.

**Name.** This note is about the unbroken symmetry group whose value on a state is its electric charge. It is called the *charge symmetry* here. It is not the photon: by the owner's ruling of
2026-12-15 the photon is the class of `1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹`. An earlier version of this note mixed the two words; the checker found it.

**Question.** For a general QOU: what fixes the charge, if it is not a line? And what does an observation by a photon, as a cap and a cup, do to a strand?
Owner, 2027-01-02, as relayed by the swarm manager: "like a lens on the strnads... hence the tangent"; it does not cut strands.

## The rules, committed before anything is proved

The text is left as committed. Its word "photon" means the charge symmetry.

- **Rule P.** Let `τ` be the transcription and `v` a vector of `τ(H)`, the vacuum. The photon is the group of tensor automorphisms `g` of `τ` with `g_H v = v`, that are
  the identity on every strand that `H` does not contain.
- **Rule O.** An observation by `g` takes an operator `f : τ(X) → τ(Y)` to `g_Y f g_X⁻¹`.

**Tests they must pass.**
1. Rule P gives one parameter for one weight and one line, and its action on a state is the determinant with the vacuum's charge.
2. The neutrino is neutral, charges add over composites, and an antiparticle gets the opposite charge. Nothing may be chosen for this.
3. Rule O changes no process of the universe, cuts no strand, and is the first-order commutator at the tangent.
4. Bending a strand with a cup must give the same answer.

## Answer in short

1. **The charge symmetry is a symmetry of the transcription, not a strand or a process.** It is the group of tensor automorphisms that fix the vacuum. For one weight
   and one line it is one parameter `s`, and it acts on a state of charge `x` by `s^det(h, x)`. So the determinant rule is derived, if `V`, `W` and
   `L` can be rescaled independently, which is taken as given.
2. **Additivity and the neutral neutrino come with it.** An automorphism of a tensor functor multiplies over composites and is inverse on duals. It fixes the vacuum by
   definition. Rule B of the earlier note had to assume both. What is left as input is the choice of the vacuum.
3. **Observing by it is conjugation.** It changes no process, cuts no strand, and sees only the change of charge between what comes in and what goes out. To first order it
   is a commutator. This is the book's `def:observation` with a direction from outside the processes.
4. **It is not the photon.** The photon is made of crossings, which are processes, and the two kinds of observation commute. So the photon, like every braid, moves no charge. This does not give the photon the charge 0: the same holds for the word of the electron.
5. **No coupling follows.** The rules give the charge and not the size of `s`.

## The charge symmetry of a general QOU

Lean: `QOU/Electromagnetism/ChargeSymmetry.lean`.

Let a QOU have strands with trivial determinant, of degrees `k₁, …, k_p`, and `m` lines. The diagonal automorphisms form a torus of rank `r = Σ (kᵢ - 1) + m`. The states have
charges in `Λ = ℤ^r`.

| Statement | Status |
|---|---|
| The diagonal automorphisms that fix vacuum states of charges `h₁, …, h_n` (and a vacuum that is a sum of several charges must have each of them fixed) are the characters of `Λ / ⟨h₁, …, h_n⟩`. Their number of parameters is `r` minus the rank of the `h`'s, times a finite group if the quotient has torsion | by hand (a unit times a state is the state only if the unit is 1) |
| One weight, one line, one vacuum with coprime charges: one parameter `s`, with `(t, z) = (s^(-h₂), s^(h₁))` | Lean, `one_parameter` |
| It acts on a state `x` by `s^(h₁x₂ - h₂x₁)` | Lean, `acts_by_det` |
| An automorphism fixes the vacuum exactly if it is natural for the vacuum as a new process `1 → H`, and then for everything composed of it and the old processes | Lean, `fixes_iff_natural`, `natural_comp`, `natural_tensor` |

So breaking the symmetry is adding one process, from the vacuum into `H`. The charge symmetry is what is left. With two weights
and one line in the vacuum's object there are two parameters. With two independent vacua on one weight and one line there is no parameter, and at most a finite group: `(-1, 3)` and `(1, 3)` leave one of order 6.
One parameter is special to the count `1 + 1 - 1`.

**The Standard Model.** The torus has rank `1 + 2 + 1`, and the vacuum `(-1, 3k)` takes one away. Three are left: the two of colour and the charge symmetry. The vacuum contains no `W`, so the
colour symmetry stays whole. The charge symmetry is the part that is the identity on `W`.

- **Charge counts letters.** A state with `i` strands `W` and `m` strands `V` on the upper letter has `det = -2k (3m - i)` (Lean, `det_matter`), so `Q = m - i/3`. The lower letter of
  `V` with its line is what the vacuum is made of, and does not count.
- On these states `s` acts through `s^(2k)`. A root of 1 of order `2k` acts trivially on all matter.

**Not only the diagonal part.** Does anything else fix the vacuum?

| `q` | What fixes the lower letter times its line | Status |
|---|---|---|
| `1 - q` a unit | The charge symmetry only: in the quantum group of `V` the relations force `b = c = 0` and `a = w`, where `w` is the action on the line and commutes with the rest | Lean, `quantum_stabiliser`, with the relation `αγ = q γα` and the quantum determinant of the corpus |
| `q = 1` | Also the shifts that add any multiple of the lower letter to the upper one. They go away if the dual vacuum is fixed too | Lean, `classical_extra` |

So at `q = 1` rule P needs the vacuum and the antivacuum. For `1 - q` a unit it needs only the vacuum. On the corpus side, `prop:quantum-gauge-group-maximal-torus` says that for
`q² - 1` a unit the points of the quantum group are already diagonal.

## Observing as conjugation

An observation by `g` takes `f : τ(X) → τ(Y)` to `g_Y f g_X⁻¹`.

| Statement | Status |
|---|---|
| A process of the universe is unchanged | Lean, `lens_process` |
| The image passes through the vacuum exactly if `f` did. So it cuts nothing, and joins nothing that was cut | Lean, `lens_through_vacuum` |
| Bend the operator with a cup. Acting on the bent strand, on `Y` and on the dual of `X`, is the conjugation | Lean, `lens_bent`, with `cup_fixed` |
| From charge `m` to charge `n` the operator is multiplied by `s^(n - m)` | Lean, `lens_charge` |
| With `g = 1 + εD`, `ε² = 0`, the change is `ε (Df - fD)` | Lean, `lens_tangent` |
| Closing a strand with a cap gives the same number before and after | on the page `rem:observation-closure-reading` |

- **Why a lens.** Nothing is absorbed: the operation has an inverse, and only the view of `f` changes. The cup makes the pair, the cap closes it, and what stays between them is the
  conjugation. The tangent is its first order.
- **What it does not see.** An operator that keeps the charge is unchanged. So the charge of a state is not read from the state alone, but from a difference. The vacuum has charge 0, so a state
  taken as an operator out of the vacuum shows its own charge.
- **Second order.** The double commutator gives `(n - m)²` (by applying `lens_tangent` twice, by hand). So it gives a square of a charge. That this is the square in a
  coupling is not shown.

**Two different observations.** In `def:observation` the direction `w` is made of crossings, and for the photon of `def:photon` of `σ₀`, `σ₁`, `σ₀σ₁⁻¹`. These are processes. By `lens_process`
the charge symmetry leaves them unchanged, so the two conjugations commute. The first changes the state and keeps every charge. The second reads the charge and keeps every process. The next section
says how they are related.

## How the charge symmetry and the photon are related

- **Neither is a part of the other.** The photon reorders strands: it is built from crossings. The charge symmetry multiplies each state on the strands by a number and keeps their order. So it is not the abelian part of the photon.
- **One acts on the other, trivially.** Conjugating the photon by the charge symmetry gives the photon back. This holds for every process, so it says only that a process moves no charge. It is not a proof that the photon is neutral: the electron is read as a word as well, `σ₀σ₁σ₀`, and is charged.
- **What is missing first** is how the charge of a state belongs to a particle that is read as a word.
- **What is missing second** is the step that makes the photon the carrier of this symmetry, as in the usual theory. It is not in the corpus that I have read, and it is not shown here.

**Wording for the owner to compare, if a page should name both** (a remark after `def:photon`; proposed only):

> *The photon and the charge.* The photon is a process: it is built from crossings of strands. The electric charge comes from a symmetry of the transcription, the one that fixes the vacuum and multiplies a state of charge $Q$ by
> a power of one parameter. Such a symmetry commutes with every process, so the photon, like every braid, moves no charge. This does not by itself give the photon the charge $0$: it holds for the word of the electron as well. The two are different objects. That the photon carries the
> interaction between charges is not derived here.

## The charge symmetry and the clock

The clock of `def:categorical-time` is `n ↦ Tⁿ`, with the time operator `T_X` of every object.

| Question | Answer | Status |
|---|---|---|
| Do they commute? | Yes. `T_X` is a process, and the charge symmetry leaves every process alone | Lean, `lens_process` |
| Is the parameter `s` a turn of the clock? | No. A charge symmetry multiplies over composites. The clock does so only if the meeting of the two takes no time, and `L` meets itself by `u² ≠ 1`, also after `n` turns | Lean, `clock_tensor_iff`; for `n` turns by hand |
| Is it a turn of the line around a state? | No. That turn does multiply over composites, but it moves the vacuum by a factor that is not 1, for every `n ≠ 0`, if no power of `u` but the zeroth is 1 | Lean, `line_turn_moves_vacuum` |
| How do they compare on a state of line charge `c`? | The line's part of the clock is `u^(c²)`, if `L` itself turns by `u`; the charge symmetry is a power linear in the charge. The turn of the line is the cross term of the clock, `u^(2c)` | by hand |

So the clock is quadratic in the charge and the charge symmetry is linear. Time adds the meetings; the charge does not see them.

## Against the tests

| Test | Result |
|---|---|
| 1. One parameter, acting by the determinant | Passed (Lean) |
| 2. Neutral neutrino, additive, opposite on antiparticles, nothing chosen | Passed. The neutrino `(1, -3k)` has the charge of the vacuum with the opposite sign. The choice of the vacuum is the datum |
| 3. No process changed, no strand cut, commutator at first order | Passed (Lean) |
| 4. The bent strand gives the same | Passed (Lean) |

Rule P as first written is short by one clause at `q = 1`: it needs the antivacuum as well. The rule above is left as committed.

## What is not shown

- The transcription is taken to have the automorphisms of `V`, `W` and `L` independently, with the action on the line commuting with the rest. This is so if the strands are independent and the
  universe is generated by them; it was not derived from the axioms here.
- After the vacuum is added as a process, the crossings do not pass to the new universe, since `L` goes around the vacuum by a factor that is not 1 (earlier note, `no_charge_quotient`). The charge
  symmetry is a symmetry of the fibres. It is not shown to be a line of a new braided universe.
- The size of `s`, so any coupling.

## Literature

From search summaries and not from the full texts.

- That tensor automorphisms of a fibre functor give the symmetry group, and subgroups fix tensors, is standard: Deligne and Milne, *Tannakian categories*; Milne, arXiv:math/0508479, arXiv:2502.10945.
- Bais, Schroers and Slingerland, *Hopf symmetry breaking and confinement in (2+1)-dimensional gauge theory*, arXiv:hep-th/0205114, and the letter arXiv:hep-th/0205117: a condensate is a vector of a
  representation of a Hopf algebra, and the symmetry left is the largest Hopf subalgebra that fixes it. This is rule P for quantum groups, so the rule is not new. They also say that what goes around the condensate
  nontrivially is confined. Here `L` does so. What this means for the Standard Model was not studied.
- The unbroken charge as the stabiliser of the Higgs vacuum is textbook, and in the corpus: `ewVacuumOrbit_kernel_iff_photon`, `n12_photon_stabilizer`, `NucleonChargeFromStabiliser`.

**New here:** the statement for any strands and lines with the determinant as the action, the vacuum as an added process, the case `q ≠ 1` against `q = 1`, the charge as a count of letters, and the lens through the cup.
