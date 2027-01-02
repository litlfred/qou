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

## 2. Results in short

1. **The general sum is proved for every m and n** (`linked_loop_sum`): {m}{2}·Σ_{k=1}^{n}[mk] = {mn}{m(n+1)}, with {x} = s^x − s^{−x} in the half-step ring and no division. At m = 2 it is [2] + [4] + … + [2n] = [n][n+1] (`linked_loop_sum_two`). The same sum holds in the vacuum ring itself, with [n] = chebU δ n as in `CoulombVacuumRing` (`vacuum_sum`, telescoping step `vacuum_step`).
2. **m = 2 is the case the splitting page explains.** For general m the sum is the Hopf sum of colour m, written with half-step brackets. Only at m = 2 is the right side the product [n][n+1] of the loop values of two neighbouring rows, which is what the splitting page decomposes. I do not claim that no other m gives a product of two loop values.
3. **The general last colour is on a page, for every degree N.** `products-of-two-quantum-symmetric-powers` splits S^a ⊗ S^b for 𝔤𝔩_N into one part (a + b − i, i) for each i = 0, …, min(a, b). So the product of two loop values is the sum of the loop values of these parts, each with multiplicity 1, and the last part is i = min(a, b) (Pieri). At N = 2 with a = 8, b = 9 the parts have 18, 16, …, 2 states: the manager's triangle inequality, as the case N = 2.
4. **Two states in general.** A strand of degree 2 has loop value [2]. A pair "charge and its opposite" has loop value d + d⁻¹, with d the loop value of the charge. This is [2] exactly when d = q^{±1}. Its Hopf link with a loop of k states is [2k] exactly when the charge turns round that loop by q^{±k} (`pair_hopf`). No page I found gives the charge's loop value or this turn. So the pair reading is general but needs one more statement; the strand of degree 2 needs none.
5. **The premise.** The left side [9][10] of `CoulombChargeVacuum` is, in the vacuum ring, the sum of nine vacuum scalars u₂ + u₄ + … + u₁₈ (`vacuum_sum` at n = 9). By the splitting page, that is the value of two separate vacuum loops with 9 and 10 states, split into its parts. So the sum is a natural reading of the left side. The premise itself stays open, and 9 and 10 are put in by hand.

## 3. Item 1: Lean for all m and n

`QOU/Electromagnetism/LinkedLoops.lean`, over a commutative ring. The half step is s with s·s′ = 1, and q = s².

| statement | Lean |
|---|---|
| {m(n+2)} − {mn} = (s^{m(n+1)} + s′^{m(n+1)})·{m} | `bracket_gap` |
| {m}·Σ_{k<n} {2m(k+1)} = {mn}{m(n+1)} | `bracket_sum` |
| {2}·[j] = {2j} at q = s² (a telescoped Stokes sum, as `FoldStokesCount.telescope_stokes`) | `bracket_qnum` |
| {m}{2}·Σ_{k=1}^{n} [mk] = {mn}{m(n+1)} | `linked_loop_sum` |
| m = 2: {2}²Σ[2k] = ({2}[n])({2}[n+1]) | `linked_loop_sum_two` |
| u_{n+m+1} = u_{m+1}u_{n+1} − u_m u_n (vacuum ring, chebU) | `chebU_add` |
| u_{2(n+1)} = u_{n+1}u_{n+2} − u_n u_{n+1} | `vacuum_step` |
| u₂ + u₄ + … + u_{2n} = u_n u_{n+1} | `vacuum_sum` |
| [k](q^k + q′^k) = [2k] | `pair_hopf` |

The script checks the general formula for m ≤ 6, n ≤ 8. The m = 2 sum is also `VacuumStrip.hopf_sum` (#23033). `chebU_add` repeats the content of `T2VacuumRingChebyshevDoubleCover.chebU_add_succ` on main; I proved it again only to avoid importing that file's cone, whose oleans are not in the cache.

## 4. Items 2 and 3: Hopf values, colours, weights and the last colour in a general model

**Hopf values.** I found no page that gives the value of the Hopf link of two colours for a general strand of degree d. `kirby-moves-chain-surgery` has the S-matrix only for SU(2)_k at a root of unity. The textbook value, cited (Reshetikhin–Turaev), is S_{λμ}/S_{∅∅}. For degree 2 and colours with a and b states it is [ab], which is the value used in #23033 §10.

**Is the vacuum loop allowed in every colour?** For generic q, yes. Its value in colour λ is the quantum dimension of λ. For degree 2, `rem:colour-tower-ladder` has all the values [k + 1]. The script uses the hook–content formula for general N. At a root of unity the colours are cut off (`kirby-moves-chain-surgery`, SU(2)_k). Here q is not a root of unity.

**Weight 1 against the Kirby weight [k].**
- "Weight 1 for each colour" means multiplicity 1 in the splitting of a product: each part comes once, with its own loop value.
- The Kirby colour weights each colour by its own loop value, so its loop value is Σ[k]², a different element (script).
- So the sum [2] + … + [2n] is not a Kirby-type sum over all colours. It is the splitting of one product.

**The last colour, general degree.**
- On the splitting page, for 𝔤𝔩_N and every N, S^a ⊗ S^b has the parts (a + b − i, i) with 0 ≤ i ≤ min(a, b), each once (Pieri).
- So the product of two loop values is the sum of the loop values of the parts (script, N = 2, 3, 4), and the last part is fixed by min(a, b).
- At N = 2 the parts have a + b + 1 − 2i states, and with a = n − 1, b = n these are 2n, 2n − 2, …, 2. This is the manager's triangle-inequality result, as the case N = 2; the 6j side is session_01EucfRm6QEdDzqJjxFoTDu5's.
- Other sources of a cut: a number of bound like strands gives colours of one parity (#23033 §10 (b)); the strip's ends give none (#23033 §5); a finite sum in the coloured Jones polynomial is a root-of-unity effect, not used here.
- What stays open is why the two rows carry 8 and 9 strands (9 and 10 states).

## 5. Item 4: which strand has two states in general

- *A strand of degree 2* (for the Standard Model, V) has loop value [2] and Hopf value [2k] with a loop of k states. Nothing else is needed.
- *A pair, a charge and its opposite.* Let the charge line have loop value d (its opposite then has d⁻¹, the line being invertible), and let its full turn round a loop with k states be λ_k. The pair has loop value d + d⁻¹, which is [2] exactly when d = q^{±1} (script). Its Hopf link with the loop of k states is [k](dλ_k + (dλ_k)⁻¹). This is [2k] exactly when dλ_k = q^{±k}, by `pair_hopf`: [k](q^k + q^{−k}) = [2k]. With no turn (dλ_k = 1) it is 2[k], not [2k] (script).
- So the pair reading is general, not special to V, but it needs the statement "the charge turns round a loop with k states by q^{±k}". I found no page that gives it.
- Neither reading fixes the two rows.

## 6. Item 5: the premise `CoulombChargeVacuum`

- The premise reads [9]_q[10]_q·e₀² = ħc in the vacuum ring, with [n]_q = chebU δ n (`QOU.Observations.CoulombVacuumRing`).
- By `vacuum_sum` at n = 9, [9][10] = u₂ + u₄ + … + u₁₈, a sum of nine vacuum scalars, each a Chebyshev polynomial in δ.
- By the splitting page at N = 2, this is the value of two separate vacuum loops with 9 and 10 states, read part by part.
- So the sum is a natural reading of the left side: the squared charge times the loop value of the product of two vacuum loops. It fits the level structure of `em-coupling-ring-levels`: the sum lies in the vacuum ring, while the chiral factor q⁻¹ of α does not (`alpha_not_vacuum`).
- *General form (a reading, not a page):* qdim(S^a)·qdim(S^b)·e₀² = ħc for 𝔤𝔩_N, with the left side the sum over the Pieri parts. The premise is the case N = 2, a = 8, b = 9.
- The premise is not changed or assumed here (L3). 9 and 10, or a and b in the general form, are put in by hand.

## 7. Verdicts

| step | verdict |
|---|---|
| {m}{2}Σ_{k=1}^{n}[mk] = {mn}{m(n+1)}, every m, n | proved |
| m = 2: Σ[2k] = [n][n+1], also in the vacuum ring | proved |
| m = 2 is the case with the product of two neighbouring rows, [n][n+1] | proved (`linked_loop_sum_two`) |
| Hopf value for general degree | no page; textbook S_{λμ}/S_{∅∅} cited; [ab] for degree 2 |
| vacuum loop in every colour for generic q | cited (`rem:colour-tower-ladder` for degree 2); hook–content for general N, script |
| weight 1 = multiplicity in a splitting; Kirby weight gives Σ[k]² | script |
| last colour from the Pieri splitting, every N | cited (`products-of-two-quantum-symmetric-powers`), script |
| two states: degree-2 strand | cited (the rank-2 fibre on the gyrator page) |
| two states: a charge and its opposite | needs d·λ_k = q^{±k}; no page |
| [9][10] in the premise = sum of nine vacuum scalars | proved (`vacuum_sum`); reading as two split loops cited |
| 8 and 9 strands (9 and 10 states) | by hand |

## 8. Files

- `folio/quantum-observable-universe/lean/QOU/Electromagnetism/LinkedLoops.lean`: 10 theorems over a commutative ring. lean-direct (`-DautoImplicit=false -s 65536`) exits 0 with no warnings; axioms at most `propext`, `Classical.choice`, `Quot.sound`; no `sorry`.
- `docs/audits/scripts/linked_loops_general_check.py`: exact (sympy), 65/65.
