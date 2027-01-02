# Two inputs of the production binding, and the cause of the larger half-life errors

Thread "Derive the selected choices", 2027-01-02. No computed value changes here. The accuracy page now names both inputs as choices (owner card 2027-01-02 15:11Z).

**Answer.**

1. The octahedron weight `b ρ⁴` is not derived. The smallest missing premise is an energy law for three, four and six mutually bonded nucleons that is not a sum over pairs.
2. The spin-orbit strength `C = ρ (q₀ - 1)/2` is not derived. Two premises are missing: what multiplies by `ρ`, and what gives the `1/2`.
3. The larger Davies–Nix half-life errors come from the decay energies, not from the barrier.

Production uses both inputs, so both are now in the list of choices (`scripts/selected_choices.py`). The cell weights count once, for the rule in section 1. The spin-orbit strength is named on the rows that solve for pairing on these levels or read an alpha half-life from them.

Lean: `folio/quantum-observable-universe/lean/QOU/Nuclear/SmallestMissingPremises.lean`. The cell part is over any commutative ring, the spin-orbit identity over `ℚ[X]`, and the window over any ordered commutative ring.

Notation: `b` is the bond energy and `ρ² = [2][3]/[4] = (q⁴ + q² + 1)/(q⁴ + 1)`.

## 1. The cell weights

Production gives a bond `b`, a closed triangle `b ρ`, a tetrahedron `b ρ²` and an octahedron `b ρ⁴`. Earlier audits (`2026-12-07-octahedral-weight-derivation.md`, `2026-12-27-cell-weight-shelling.md`) tested rules that build a cell vertex by vertex, and one braid word. They found no derivation.

Here we ask what a cell weight is a statement about. Write the energy of a set `S` of nucleons as `E(S) = Σ w(c)`, the sum over the cells `c` inside `S`.

- **The energies fix the weights** (`energy_injective`). The weight of `S` is `E(S)` minus the weights of its proper parts, so two weight systems with the same energies agree, by induction on the size of `S`. A cell weight is therefore never a convention once the energies are known.
- **Pairs give nothing** (`weight_eq_zero_of_pairwise`). If `E` is a sum over pairs, the same induction gives weight `0` to every cell of three or more nucleons. So `b ρ`, `b ρ²` and `b ρ⁴` each say that the energy is not a sum over pairs.
- **Separate parts give nothing** (`weight_eq_zero_of_apart`). If two parts of a cell have no energy between them, for every choice of subsets, no cell that meets both parts has weight. This is why a cell must be connected, and it is all that separation says.
- **Smaller sets do not see the octahedron** (`energy_update`). Adding `t` to the weight of one cell `c` changes the energy by `t` for the sets that contain all of `c`, and for no others. So the energies of up to five nucleons, and the separation rule, leave the octahedron weight free.

**Smallest missing premise.** The energies of three, four and six mutually bonded nucleons, from an operator that is not a sum over pairs. Production replaces this by one rule, "each nucleon beyond the bond brings one factor `ρ`", which gives all three weights. That rule is one choice, not three.

## 2. The spin-orbit strength

Production takes `C = ρ (q₀ - 1)/2` and the `l²` strength `D = (q₀ - 1)/(4 q₀²)` for the levels that enter the pairing.

- **It is not a braiding, twist or trace eigenvalue** (`strength_not_rational`). From the definition, `4 (q⁴ + 1) C² = (q⁴ + q² + 1)(q - 1)²`. If `C` were a rational function of `s = q^(1/2)`, then `(s⁸ + s⁴ + 1)/(s⁸ + 1)` would be a square of rational functions. At `s = 2` that would make `273/257` the square of a rational number, which it is not; a common zero at `s = 2` is divided out and the argument repeated. The eigenvalues of the spin-1/2 braiding, its twist and its closed traces are all rational in `s`.
- **The closed shells do not fix it** (`strength_window`). For `1.107 ≤ q ≤ 1.115` and production's `D`, every `C` from `0.0625` to `0.0725` satisfies the seven inequalities for the closures 2, 8, 20, 28, 50, 82, 126. Production's value, about `0.0671`, is one of them.

**Smallest missing premises.** Two, and they are independent of each other:

1. a rule that multiplies the strength by the conductance factor `ρ`. Since `ρ` is not rational in `s`, it must come from outside the braid representation;
2. the `1/2`, which `2026-12-13-n43-lorentz-channel.md` shows to be equivalent to how the well splits into its scalar and vector parts.

## 3. Why the Davies–Nix half-life errors grew

With the proved sign of the deformation cost, the median error of these rows rises from 0.98 to 6.86 powers of ten (PR 22903). This is a diagnosis; nothing was retuned.

**The barrier is not the cause.** With the measured decay energies put into the same barrier formula, the errors of the six emitters are 0.04, 0.16, 0.16, 0.24, 0.12 and -0.03 powers of ten. A spherical barrier in place of the deformed one changes the results by at most about 0.7.

**The decay energies are.** In MeV:

| Emitter | Spherical | Prolate | Lower-energy shape | Measured |
|---|---|---|---|---|
| ²¹⁰Po | 2.936 | 2.936 | 2.936 | 5.408 |
| ²¹²Po | 7.136 | 8.236 | 7.136 | 8.954 |
| ²¹⁴Po | 6.730 | 8.654 | 6.730 | 7.834 |
| ²²²Rn | 6.189 | 6.477 | 6.189 | 5.590 |
| ²²⁶Ra | 6.474 | 5.860 | 6.474 | 4.871 |
| ²³⁸U | 6.325 | 4.969 | 6.053 | 4.270 |

**It is not a few nuclides.** Five of the six move; ²¹⁰Po has the same error, 21.07, before and after. With the wrong sign, deformation was a gain, and that gain supplied most of the missing energy. With the proved cost every parent and daughter is spherical except ²³⁸U, where the prolate shape wins by 0.27 MeV. So the remaining error is that of the spherical energies, whose slope from polonium to uranium is too flat.

## Literature

- The expansion of an energy over subsets, and its inversion, is the many-body expansion: J. E. Mayer and M. G. Mayer, *Statistical Mechanics* (1940); a recent account is [arXiv:2411.12467](https://arxiv.org/abs/2411.12467). It defines the many-body terms from the energies and does not predict them, as in section 1.
- [nucl-th/0502014](https://arxiv.org/abs/nucl-th/0502014) obtains the two strengths of the Nilsson model from relativistic mean-field models, so there they depend on the scalar and vector potentials. This matches the second missing premise of section 2.
- R. Kenyon, *The Laplacian and Dirac operators on critical planar graphs*, Invent. Math. 150 (2002), is the source of the conductance form of `ρ`. We know of no statement there about a spin-orbit term.

Only the titles and search summaries of the two arXiv papers were read for this note.
