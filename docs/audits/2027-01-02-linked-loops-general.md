# Linked loops in a general model: Σ[mk], the splitting, and the premise in the vacuum ring

Date: 2027-01-02. Status: research note. Work item `qou-vwl3`. No page text.

Owner, verbatim, relayed by swarm manager #2: *"prove for general model in QOU, not just SM"*. Items:
1. Lean for all m, n: Σ_{k=1..n} [mk] = {mn}{m(n+1)}/({m}{2}), with {x} the bracket at half steps, written without division. m = 2 gives [n][n+1] and the telescope.
2. For a general Hecke strand of degree d: the value of the Hopf link of two colours, whether the vacuum loop is allowed in every colour, and what weight 1 for each colour means against the Kirby weight [k].
3. Where a last colour comes from in a general model. The manager reports (exact, not read) that for two edges with n − 1 and n strands the triangle inequalities allow exactly the loops with 2, 4, …, 2n states on the third edge, with values adding to [n][n+1]; that is cited here as the case m = 2, and the 6j side is left to session_01EucfRm6QEdDzqJjxFoTDu5.
4. Which strand has two states in general: a strand of degree 2, or any pair "charge and its opposite".
5. The open premise `CoulombChargeVacuum` ([9][10]·e₀² = ħc in the vacuum ring, `QOU.Observations.CoulombVacuumRing`): is the sum a natural reading of it, and what is its general form?

Roles: session_01EucfRqUgHj8WssG2gQj3in does the number of steps between letters and the vacuum-ring page's reading (its A and B); I keep the linked loops and their Lean (C). The checker reads.

## 1. Rules, fixed before the results are written

*Known to me beforehand:* the manager's two messages; my `2027-01-02-the-vacuum-strip.md` §10 (#23033, not merged: `VacuumStrip.hopf_sum`, [2] + … + [2n] = [n][n+1], and the splitting page at N = 2); `products-of-two-quantum-symmetric-powers` (the splitting of S^{μ₁} ⊗ S^{μ₂} for 𝔤𝔩_N, one part for each i ≤ min(μ₁, μ₂)); `em-coupling-ring-levels` (the vacuum ring k, the aether ring k[q], the half-step ring with s² = q); `CoulombVacuumRing.lean` (`CoulombChargeVacuum`, `kappa_of_charge`, `alpha_not_vacuum`). While reading, I checked by hand, without a script, that the half-step formula gives [n][n+1] at m = 2 and that its induction step is a product of two brackets.

- **L1.** Lean over a commutative ring with a half step s, s·s′ = 1, q = s², and no division: {x} = s^x − s′^x. Every m and n.
- **L2.** A Hopf value, a set of allowed colours or a last colour counts as given only if a page gives it, stated for general degree where the page does. Textbook values (Reshetikhin–Turaev) are cited as such.
- **L3.** The premise `CoulombChargeVacuum` is not changed and not assumed. I only ask whether the sum is a natural reading of its left side, and what a general form would be.
- **L4.** Where a number is put in by hand, I say so. No value of q, no comparison with a measured value.
