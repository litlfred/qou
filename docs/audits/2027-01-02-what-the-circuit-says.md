# What the circuit says: α as a ratio of two resistances, in the objects of the network of the line

Date: 2027-01-02. Status: research note. Work item `qou-vwl3`. No page text.

Owner, verbatim, relayed by swarm manager #2 (2027-01-02), on the gap "α is a force between two charges, with 4π": *"what does electric circuit say"*.

Roles: swarm manager #2 coordinates; this note and its Lean do items 1 to 4; session_01EucfRqUgHj8WssG2gQj3in tests the Hall sheet on Bring's surface; the checker reads.

Known physics (textbook, not derived here): α = (Z₀/2)/(h/e²), the impedance of the vacuum seen from both sides over the quantum of resistance. No distance and no 4π appear.

## 1. Rules, fixed before any result is written

*Known to me beforehand:* the manager's four items and their formulas; the network note `2027-01-02-light-as-a-network-of-the-line.md` (§3: α = √(a·a_s)/2π, speed √(a/a_s) edges per tick, a = c ln q per inverse turn); the chain note `2027-01-02-chain-response.md`; `2027-01-02-where-a-length-enters.md` §12–13 (vacuum conductance K = 1/(4πα) in units e²/ħ, the gyrator page, `no_gyrator_of_one_state`, the duality fixed point α = 1/2). No formula of items 1 to 4 had been derived.

- **E1. Item 1 (Z₀ and h/e²).** I identify Z₀ by the impedance of a plane wave, the ratio of the electric to the magnetic field, computed from the two costs a (edge in time) and a_s (face in space) of the network note, and h/e² by one unit of charge with one turn of phase. Then I ask whether (Z₀/2)/(h/e²) equals √(a·a_s)/2π exactly, and whether Z₀ depends on the edge length. The identification is *by hand* and marked so. No number.
- **E2. Item 2 (parallel wires).** Lean over a commutative ring, with q·q′ = 1, for every n: the sum of the conductances q^{n+1−2i}, the shares, and 1/(q[n][n+1]) = p₁(n)·p_{n+1}(n+1) = p₁(n) − p₁(n+1), in cleared form. I reuse `ChainResponse.qnum`. For the chain V + t·Vᵀ I ask which circuit has it as its law, and whether a circulator or a Hall element is needed.
- **E3. Item 3 (a sheet between two vacua).** Algebra only, Lean over a commutative ring: reflected amplitude −a/(1+a) for an ordinary sheet and rotation with tan θ = a for a Hall sheet, both for conductance 2a in units 1/Z₀.
- **E4. Item 4 (forms).** I compare the form of item 1 with the form of item 2 for all f and q. If they never agree as functions of q, that is the result. Choosing f at one q to make them agree is a choice, and is named as such.
- **E5.** Nothing is compared with a measured value, no choice is made because of a number, and nothing derives q. Each step is marked *proved* (Lean), *script*, *by hand*, *cited* or *chosen*.

## 2. Results in short

1. **Z₀ and h/e² in the network of the line (by hand).** The electric cost of an edge in time is a = 1/(2ε), and the magnetic cost of a face in space is a_s = μ/2 (units ħ = 1, one charge = 1). Then Z₀ = √(μ/ε) = 2√(a·a_s), h/e² = 2π, and (Z₀/2)/(h/e²) = √(a·a_s)/2π exactly. That is the α of the network note. Z₀ depends on neither the edge length nor the tick, like a resistance per square. With the page's objects: α = f·c·ln q/(2π·v), where v is the speed in edges per tick.
2. **Parallel wires (Lean, every n).** The wires q^{n+1−2i} add to [n]. The shares obey 1/(q[n][n+1]) = p₁(n)·p_{n+1}(n+1) = p₁(n) − p₁(n+1). The end response of the chain of n curves is exactly 1 − p₁(n+1): the share of all wires but the strongest among n + 1 parallel wires.
3. **The chain as a circuit (script; invariant in Lean).** V + t·Vᵀ is a ladder with directed conductances. Rescaling the potentials by q^{−i} turns it into an ordinary reciprocal ladder, and the self responses agree. The transfer responses do not: (A⁻¹)ᵢⱼ/(A⁻¹)ⱼᵢ = q^{2(i−j)}. That needs a non-reciprocal element, a gyrator, which is a Hall element; an ordinary resistor network cannot give it. On a loop, the product of the ratios cannot be rescaled away (`loop_ratio_invariant`).
4. **A sheet between two vacua (Lean).** An ordinary sheet of conductance 2a/Z₀ reflects −a/(1+a). A Hall sheet of Hall conductance 2a/Z₀ turns the field by θ with tan θ = a, the same for every polarization.
5. **The forms of 1 and 2 never agree as functions of q.** As q → 1 the first goes to 0 and the second to 1/90. Under q → 1/q the first changes sign and the second does not. At one q they agree only if f is chosen for it. With f, c and v rational and q algebraic, they never agree (Gelfond–Schneider).

## 3. Item 1: Z₀ and h/e² in the objects of the page

**Costs (by hand, standard electromagnetism).** Take an edge Δx and a tick Δt, units ħ = 1, one charge = 1.
- Flux n through a face of side Δx has D = n/Δx². Its energy over one tick is D²/(2ε)·Δx³·Δt = n²·Δt/(2εΔx). So a = Δt/(2εΔx).
- A change of charge n across a face in one tick is a current n/Δt, with H = n/(Δt·Δx). Its energy over one tick is μH²/2·Δx³·Δt = n²·μΔx/(2Δt). So a_s = μΔx/(2Δt).
- *Check against the page:* the note's Coulomb line, a cost 2a·Q₁Q₂/(4πr) per tick, is Q₁Q₂/(4πεr) with a = 1/(2ε) at Δt = Δx. Its speed √(a/a_s) edges per tick is (cΔt/Δx) with c = 1/√(εμ). Both agree (script).

**The two resistances.**
- Z₀ = √(μ/ε) = 2√(a·a_s). Here Δx and Δt cancel: Z₀ is the same for every edge length and tick. This is the 3 + 1 dimensional analogue of a resistance per square in two dimensions, where a square of any size has the same resistance.
- h/e² = 2π: one unit of charge carried once round one full turn of phase.
- So (Z₀/2)/(h/e²) = √(a·a_s)/2π. This is **exactly** the α of `2027-01-02-light-as-a-network-of-the-line.md` §3, and also e²/(4πεħc) (script). The identification is not circular: a comes from the Coulomb law of the page, and a_s from its speed.

**In the page's objects.** With a = f·c·ln q (f inverse turns per face, as in the page's §9) and a_s = a/v² (v edges per tick):
- Z₀e²/ħ = 2f·c·ln q/v, and α = f·c·ln q/(2π·v).
- At v = 1 this gives 1/α = 2π/(f·c·ln q) = X/f, the hypercubic row of the page's table.
- The 2π is h/e², the one turn of phase. The 4π of the Coulomb law comes from Z₀/2 = √(a·a_s) over h/e² = 2π.
- The choices are those of the page: f, v, the lattice and the premise that an edge with charge n is Lⁿ. No new one enters, and none is removed.

## 4. Item 2: parallel wires and the chain

Lean: `QOU/Electromagnetism/CircuitShares.lean`, over a commutative ring, with q·q′ = 1 where needed. [n] is `ChainResponse.qnum`.

| statement | Lean |
|---|---|
| [n+1] = qⁿ + q′[n] and [n+1] = q[n] + q′ⁿ | `qnum_succ_left`, `qnum_succ_right` |
| n wires q^{n−1−i}q′^i add to [n] | `wires_sum` |
| qⁿ·q′^{n+1} = q′ (numerators of p₁(n+1) and p_{n+2}(n+2)) | `share_product` |
| qⁿ[n+2] − q^{n+1}[n+1] = q′ | `share_difference` |
| with x[n+1] = qⁿ, y[n+2] = q^{n+1}, z[n+2] = q′^{n+1}: (x − y)[n+1][n+2] = q′ = x·z·[n+1][n+2] | `share_difference_eq_product` |
| with x[n+1] = qⁿ: q[n+1](1 − x) = [n] | `chain_response_is_share` |

So, over a field with the brackets nonzero and for every n: 1/(q[n][n+1]) = p₁(n)·p_{n+1}(n+1) = p₁(n) − p₁(n+1). The script checks the quotient forms for n ≤ 12.

**Which circuit has the chain as its law.**
- *Parallel wires, for the end response.* The response of the chain of n curves at its free end is R_n = [n]/(q[n+1]) (`ChainResponse.response_q`). It equals 1 − p₁(n+1): of n + 1 parallel wires with conductances qⁿ, q^{n−2}, …, q^{−n}, it is the share of all but the strongest (`chain_response_is_share`). So the step from 8 to 9 curves, 1/(q[9][10]), is p₁(9) − p₁(10): the loss of share of the strongest wire when a tenth wire is added.
- *A ladder, as a circuit.* A = V + t·Vᵀ at t = q² is a ladder: node i is joined to i + 1 with conductance 1 seen from i and t seen from i + 1. Rescaling the potentials and currents by q^{−i} gives the symmetric ladder with conductance q between neighbours and shunts to ground (q − 1)² at the inner nodes and q² − q + 1 at the two ends (script, n ≤ 9). All are positive for q > 0, so it is an ordinary passive ladder. The self responses, including the end response, agree.
- *Not a bridge:* the curves of the chain form no loop among themselves; the only loops close through the ground.

**Directed conductances.**
- The chain's transfer responses are not reciprocal: (A⁻¹)ᵢⱼ/(A⁻¹)ⱼᵢ = q^{2(i−j)} (script, n ≤ 9). An ordinary resistor network is reciprocal (its matrix is symmetric), so it cannot give this. The rescaling of the previous paragraph changes the transfer responses and is not a passive element.
- Split each link into symmetric and antisymmetric parts: a resistor of conductance (1 + q²)/2 and a gyrator of strength (q² − 1)/2. A gyrator is the two-port form of a Hall element; a circulator is a three-port built from gyrators. So the chain law is a resistor ladder plus a Hall element on every link.
- The self responses of A are those of the reciprocal ladder with conductance q = √(1·t) between neighbours, the geometric mean of the two directed values, and not those of its symmetric part (1 + q²)/2 alone. So on a tree the gyrators act only through that mean, and the rescaling removes them. On a network with a loop, the product of the directed ratios round the loop cannot be changed by rescaling (`loop_ratio_invariant`). If it is not 1, no rescaling makes the network reciprocal (the criterion of Kolmogorov for reversible chains, cited, not proved here), and the Hall element is essential.
- This fits `where-a-length-enters` §12: the book's gyrator is the antisymmetric part of a cap on two states, and `L` alone has none (`no_gyrator_of_one_state`).

## 5. Item 3: a sheet between two vacua

Normal incidence, the same vacuum on both sides, sheet conductance g in units 1/Z₀.
- *Ordinary sheet* (`sheet_reflection`). The field is continuous, t = 1 + r, and the magnetic field jumps by the sheet current, (1 − r) − t = g·t. Then (2 + g)·t = 2 and (2 + g)·r = −g. For g = 2a: r = −a/(1+a), t = 1/(1+a).
- *Hall sheet* (`hall_sheet`). The sheet current is g·J·E with J(u, v) = (−v, u). Then 2x = 2u − gv and 2y = 2v + gu, and
  - 4·(x v − y u) = −g·2·(x u + y v): the transmitted field is turned by θ with tan θ = −g/2 = −a (clockwise for g > 0), the same for every incident polarization;
  - (4 + g²)(u² + v²) = 4(x² + y²): its square length is 1/(1 + a²) of the incident one.
- *The textbook reading, cited:* a sheet with Hall conductance e²/h has a = Z₀e²/(2h) = α, so tan θ = α. This is the known quantized Faraday rotation of a thin topological-insulator film (Tse and MacDonald 2010; Maciejko, Qi, Drew and Zhang 2010). Here it is only the algebra: a = Z₀σ_xy/2.

## 6. Item 4: the two forms

Form 1: α₁ = f·c·ln q/(2π·v). Form 2: α₂ = 1/(q[9][10]), or q^{1/5}/([9][10]) at the scale of Z (see #23017 §3(g)).
- *Never equal as functions of q, for constant f, c, v* (script). As q → 1, α₁ → 0 and α₂ → 1/90. Under q → 1/q, α₁ changes sign and α₂ becomes q²·α₂. The first is a logarithm of q over 2π; the second is a Laurent polynomial of q inverted and has no π.
- *At one q they agree only by a choice:* f = 2πv/(c·ln q·q[9][10]). Choosing f so is choosing by the target, and is not done here.
- *With f, c and v rational and q algebraic, q ≠ 1, they never agree* (cited). α₂ is algebraic. If ln q/π were an algebraic β, then q = e^{πβ} = (−1)^{−iβ} with −iβ algebraic and not rational, and Gelfond–Schneider (1934) makes q transcendental. So α₁ is transcendental. Whether the book's q is algebraic is not known here, and nothing here derives q.
- *Structure.* Form 1 is a geometric mean of two costs: it is symmetric under exchanging the time cost and the space cost at v = 1, a reciprocal and self-dual circuit. Form 2 is a share of discrete parallel wires, and as a network law it comes from a non-reciprocal chain. So one circuit is reciprocal and the other is not.
- So the circuit does not join the two forms. It replaces "a force with 4π" by "a ratio of two resistances" in the network form, and there the 4π is exactly Z₀/2 over h/e². In the chain form it gives parallel wires and a Hall element, and no Z₀.

## 7. Verdicts

| step | verdict |
|---|---|
| a = 1/(2ε), a_s = μ/2 from the page's Coulomb law and speed | by hand |
| Z₀ = 2√(a·a_s), independent of edge and tick; (Z₀/2)/(h/e²) = the page's α | by hand, script |
| parallel-wire shares and 1/(q[n][n+1]), every n | proved |
| chain end response = 1 − p₁(n+1) | proved |
| chain = reciprocal ladder after rescaling; transfer ratio q^{2(i−j)} | script, n ≤ 9 |
| non-reciprocal part is a gyrator (Hall element) on each link | by hand |
| loop product of directed ratios is invariant | proved |
| sheet reflection −a/(1+a); Hall angle tan θ = a | proved |
| forms 1 and 2 never agree as functions of q | script |
| with rational f, c, v and algebraic q they never agree | cited (Gelfond–Schneider) |

## 8. Files

- `folio/quantum-observable-universe/lean/QOU/Electromagnetism/CircuitShares.lean`: 10 theorems over a commutative ring. lean-direct (`-DautoImplicit=false -s 65536`) exits 0 with no warnings; axioms at most `propext`, `Classical.choice`, `Quot.sound`; no `sorry`.
- `docs/audits/scripts/what_the_circuit_says_check.py`: exact (sympy), 36/36.

## 9. Part two: rules, fixed before its results

Owner, verbatim, relayed by swarm manager #2: *"keep pushing on the electric circuit for FSC"*. Two additions from the manager, both with the target known.
- **M (mirror ways).** A charge leaves place i in the row of nine (weight q^{10−2i}) and lands on place j in the row of ten (weight q^{11−2j}). The 90 weights add to [9][10]. The ways of weight 1/q are i → 11 − i and those of weight q are i → 10 − i, for every n. Test: (1) a page operation that sends a place to its mirror, and on how many strands it acts when one strand is added; (2) whether "one channel" is a mirror way and the vacuum all ways; (3) whether weights above 1 kill the Landauer reading; (4) why one mirror way and not nine; (5) Lean for the two families for all n.
- **C (cable).** A = V + q²Vᵀ is diagonally similar to q·K with K symmetric, [2] on the diagonal and −1 beside it: a cable with both ends grounded and a leak [2] − 2 at every node. Test: (1) Lean for every n, the similarity and the equal corner; (2) whether the share a·(A⁻¹)₁₁ has a two-way reading or needs the one-way part for its q; (3) whether a page gives the leak and the grounded ends; (4) whether a Hall term of the twisted Dirac that survives at q = 1 is on a page.

*Known to me beforehand:* the manager's two messages with their formulas; §§1–8 above, including the rescaled ladder of §4, which is q·K. While reading the messages I reasoned, without computing, that the ratio all/one does not change when all weights are scaled, and I estimated that about half of the 90 ways weigh more than a mirror way. Corpus read before these rules: `prop:colour-ladder-massive-kenyon-chain` (the ladder T = Δ + m² with m² = [2] − 2 and Dirichlet ends) and `full-turn-reversal-proof` (the half twist Δ_{k+1} = Δ_k·(σ_k ⋯ σ₁)).

- **E6.** Every operation or object is taken from a page and cited. A reading that no page states is marked *reading*.
- **E7.** Which row the mirror is taken in, and whether one way or nine is the unit, are each a choice unless a page decides them. I count the choices at the end and do not prefer one because of the number it gives.
- **E8.** Lean over a commutative ring for every n, with q·q′ = 1. I reuse `ChainShare.IsShare` and `ChainResponse.qnum`, and I avoid `Matrix`: the similarity is stated on the equations.
- **E9.** Rules E5 still hold: no measured value, no derivation of q, and each step is marked.
