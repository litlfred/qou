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
3. **The chain as a circuit (script; invariant in Lean).** V + t·Vᵀ is a ladder with directed conductances. Rescaling the potentials by q^{−i} turns it into an ordinary reciprocal ladder, and the self responses agree. So the end response, and with it 1/(q[9][10]), is the same in an ordinary reciprocal ladder and in plain parallel wires: **the Hall element plays no part in this number**. Only the transfer responses, (A⁻¹)ᵢⱼ/(A⁻¹)ⱼᵢ = q^{2(i−j)}, need a non-reciprocal element, a gyrator (a Hall element). On a loop, the product of the directed ratios cannot be rescaled away (`loop_ratio_invariant`). The divider and gyrator split is also in #23027 (§5), found independently.
4. **A sheet between two vacua (Lean).** An ordinary sheet of conductance 2a/Z₀ reflects −a/(1+a). A Hall sheet of Hall conductance 2a/Z₀ turns the field by θ with |tan θ| = a, the same for every polarization; the sign (−a in the Lean) is the sense of the turn.
5. **The forms of 1 and 2 are different functions of q.** As q → 1 the first goes to 0 and the second to 1/90. Under q → 1/q the first changes sign and the second does not. Setting them equal would be an extra condition on q; this work does not use it and does not solve it (owner ruling 2026-08-02: nothing derives q). With f, c and v rational and q algebraic, they are never equal (Gelfond–Schneider).

## 3. Item 1: Z₀ and h/e² in the objects of the page

**Costs (by hand, standard electromagnetism).** Take an edge Δx and a tick Δt, units ħ = 1, one charge = 1.
- Flux n through a face of side Δx has D = n/Δx². Its energy over one tick is D²/(2ε)·Δx³·Δt = n²·Δt/(2εΔx). So a = Δt/(2εΔx).
- A change of charge n across a face in one tick is a current n/Δt, with H = n/(Δt·Δx). Its energy over one tick is μH²/2·Δx³·Δt = n²·μΔx/(2Δt). So a_s = μΔx/(2Δt).
- *Check against the page:* the note's Coulomb line, a cost 2a·Q₁Q₂/(4πr) per tick, is Q₁Q₂/(4πεr) with a = 1/(2ε) at Δt = Δx. Its speed √(a/a_s) edges per tick is (cΔt/Δx) with c = 1/√(εμ). Both agree (script).

**The two resistances.**
- Z₀ = √(μ/ε) = 2√(a·a_s). Here Δx and Δt cancel: Z₀ is the same for every edge length and tick. This is the 3 + 1 dimensional analogue of a resistance per square in two dimensions, where a square of any size has the same resistance.
- h/e² = 2π: one unit of charge carried once round one full turn of phase.
- So (Z₀/2)/(h/e²) = √(a·a_s)/2π. This is **exactly** the α of `2027-01-02-light-as-a-network-of-the-line.md` §3, and also e²/(4πεħc) (script). The identification is not circular: a comes from the Coulomb law of the page, and a_s from its speed. *Limit:* this holds for the costs as they enter, that is for real currents or at long distance. For whole charges the network note (its §3) has corrections to the costs, so "exactly" belongs to the costs and not to the strength measured far away.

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
- Split each link into symmetric and antisymmetric parts: a resistor of conductance (1 + q²)/2 and a gyrator of strength (q² − 1)/2. In this form there are no shunts at the inner nodes, because the inner rows of V + t·Vᵀ sum to 0; the symmetric part has shunts (1 + q²)/2 at the two ends only, and the gyrators are grounded two-ports. The shunts (q − 1)² and q² − q + 1 belong to the rescaled ladder. A gyrator is the two-port form of a Hall element; a circulator is a three-port built from gyrators. This split is also in #23027 §5.1, found independently; there the gyrator is shown to vanish at q = 1 while the step stays 1/90.
- The self responses of A are those of the reciprocal ladder with conductance q = √(1·t) between neighbours, the geometric mean of the two directed values, and not those of its symmetric part (1 + q²)/2 alone. So on a tree the gyrators act only through that mean, and the rescaling removes them. On a network with a loop, the product of the directed ratios round the loop cannot be changed by rescaling (`loop_ratio_invariant`). If it is not 1, no rescaling makes the network reciprocal: a symmetric matrix has all ratios 1, so its product is 1, and the Lean says rescaling does not change the product. The converse, that a product 1 round every loop lets a rescaling make the network reciprocal, is the criterion of Kolmogorov for reversible chains (cited, not proved here).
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
- *Setting them equal is an extra condition.* For fixed f, c and v, equality of the two forms would be a condition on q. This work does not use it and does not solve it: the owner ruled on 2026-08-02 that nothing derives q. Equally, choosing f so that they agree at a given q would be choosing by the target, and is not done.
- *With f, c and v rational and q algebraic, q ≠ 1, they are never equal* (cited). α₂ is algebraic. If ln q/π were an algebraic β, then q = e^{πβ} = (−1)^{−iβ} with −iβ algebraic and not rational, and Gelfond–Schneider (1934) makes q transcendental. So α₁ is transcendental. Whether the book's q is algebraic is not known here, and nothing here derives q.
- *Structure.* Form 1 is a geometric mean of two costs, symmetric under exchanging the time cost and the space cost for every v. It is not self-dual: electric–magnetic duality sends the strength α to 1/(4α), and only α = 1/2 is fixed (`where-a-length-enters` §13). Form 2 is a share of discrete parallel wires; as shown in §4 its number is the same in a reciprocal ladder, so the non-reciprocal part of the chain does not enter it.
- So the circuit does not join the two forms. It replaces "a force with 4π" by "a ratio of two resistances" in the network form, and there the 4π is exactly Z₀/2 over h/e². In the chain form it gives parallel wires, or an ordinary reciprocal ladder, and no Z₀.
- *What the circuit gives for the gap, in one sentence:* the missing statement is now "the number of the chain is the ratio of half the impedance of the vacuum to one quantum of resistance". It has no length and no 4π, but it is still a statement that no page makes.

## 7. Verdicts

| step | verdict |
|---|---|
| a = 1/(2ε), a_s = μ/2 from the page's Coulomb law and speed | by hand |
| Z₀ = 2√(a·a_s), independent of edge and tick; (Z₀/2)/(h/e²) = the page's α | by hand, script |
| parallel-wire shares and 1/(q[n][n+1]), every n | proved |
| chain end response = 1 − p₁(n+1) | proved |
| chain = reciprocal ladder after rescaling; transfer ratio q^{2(i−j)} | script, n ≤ 9 |
| non-reciprocal part is a gyrator (Hall element) on each link; it does not enter the end response | by hand; also #23027 |
| loop product of directed ratios is invariant | proved |
| sheet reflection −a/(1+a); Hall angle \|tan θ\| = a, sign = sense of the turn | proved |
| forms 1 and 2 are different functions of q; equating them would be an extra condition on q, not used | script |
| with rational f, c, v and algebraic q they are never equal | cited (Gelfond–Schneider) |

## 8. Files

- `folio/quantum-observable-universe/lean/QOU/Electromagnetism/CircuitShares.lean`: 15 theorems (10 in part one) over a commutative ring. lean-direct (`-DautoImplicit=false -s 65536`) exits 0 with no warnings; axioms at most `propext`, `Classical.choice`, `Quot.sound`; no `sorry`.
- `docs/audits/scripts/what_the_circuit_says_check.py`: exact (sympy), 57/57 (36 in part one).

## 9. Part two: rules, fixed before its results

Owner, verbatim, relayed by swarm manager #2: *"keep pushing on the electric circuit for FSC"*. Two additions from the manager, both with the target known.
- **M (mirror ways).** A charge leaves place i in the row of nine (weight q^{10−2i}) and lands on place j in the row of ten (weight q^{11−2j}). The 90 weights add to [9][10]. The ways of weight 1/q are i → 11 − i and those of weight q are i → 10 − i, for every n. Test: (1) a page operation that sends a place to its mirror, and on how many strands it acts when one strand is added; (2) whether "one channel" is a mirror way and the vacuum all ways; (3) whether weights above 1 kill the Landauer reading; (4) why one mirror way and not nine; (5) Lean for the two families for all n.
- **C (cable).** A = V + q²Vᵀ is diagonally similar to q·K with K symmetric, [2] on the diagonal and −1 beside it: a cable with both ends grounded and a leak [2] − 2 at every node. Test: (1) Lean for every n, the similarity and the equal corner; (2) whether the share a·(A⁻¹)₁₁ has a two-way reading or needs the one-way part for its q; (3) whether a page gives the leak and the grounded ends; (4) whether a Hall term of the twisted Dirac that survives at q = 1 is on a page.

*Known to me beforehand:* the manager's two messages with their formulas; §§1–8 above, including the rescaled ladder of §4, which is q·K. While reading the messages I reasoned, without computing, that the ratio all/one does not change when all weights are scaled, and I estimated that about half of the 90 ways weigh more than a mirror way. Corpus read before these rules: `prop:colour-ladder-massive-kenyon-chain` (the ladder T = Δ + m² with m² = [2] − 2 and Dirichlet ends) and `full-turn-reversal-proof` (the half twist Δ_{k+1} = Δ_k·(σ_k ⋯ σ₁)).

- **E6.** Every operation or object is taken from a page and cited. A reading that no page states is marked *reading*.
- **E7.** Which row the mirror is taken in, and whether one way or nine is the unit, are each a choice unless a page decides them. I count the choices at the end and do not prefer one because of the number it gives.
- **E8.** Lean over a commutative ring for every n, with q·q′ = 1. I reuse `ChainShare.IsShare` and `ChainResponse.qnum`, and I avoid `Matrix`: the similarity is stated on the equations.
- **E9.** Rules E5 still hold: no measured value, no derivation of q, and each step is marked.

## 10. Part two (M): the mirror ways

Lean (`CircuitShares.lean`, for every n, q·q′ = 1): `all_ways` (the n(n+1) ways add to [n][n+1]), `mirror_landing` (place i to place n + 2 − i of the row of n + 1, counted from 1: weight q′ = 1/q), `mirror_leaving` (place i to place n + 1 − i: weight q). Script: n = 2..12.

**(1) The operation that sends a place to its mirror.**
- The half twist Δ_n of `full-turn-reversal-proof` permutes the n strands by i ↦ n + 1 − i; that is the longest permutation w₀ (Garside; Kassel and Turaev, cited for the permutation). Adding one strand, the page builds Δ_{k+1} = Δ_k·(σ_k ⋯ σ₁): the last strand is carried across the k others.
- The mirror in the row of ten (i ↦ 11 − i) is the permutation of Δ₁₀, read on the nine places the charge can leave. The mirror in the row of nine (i ↦ 10 − i) is that of Δ₉. So both families come from a half twist on a page: Δ₁₀ acts on the ten strands after the strand is added, and Δ₉ on the nine before.
- *Why the weight is q^{∓1} and not 1.* The weight of a place is q^m with m = n + 1 − 2i, and the mirror sends m to −m in its own row. The cap of `suq2-kirchhoff-gyrator-right-hand-rule` pairs a weight with its negative in the same row. Between a row of nine (m even) and a row of ten (m odd) the weights cannot cancel: the best is m + m′ = ±1. The two mirror families are exactly these two nearest pairings (script). So the q^{∓1} is the parity of the two rows, and the cap does not pick one sign.

**(2) One channel and the vacuum.** No page says that the vacuum conducts as the sum over all 90 ways, or that one way is one channel (reading). The sum [9][10] is the quantum dimension of a row of nine times a row of ten, a quantum trace of the identity. A count of channels is the classical dimension 90, which it becomes only at q = 1.

**(3) Weights above 1 and Landauer.** In the Landauer reading a channel transmits T with 0 ≤ T ≤ 1, and 1/α counts channels with T = 1 in the units of one open channel.
- The ratio (all ways)/(one way) does not change when all weights are scaled, so the overall size is not the problem. The relative sizes are.
- Take a mirror way as the open channel, T = 1. For q > 1, n(n+1)/2 of the ways weigh more than it (45 for n = 9), n weigh the same (9), and n(n−1)/2 weigh less (36), up to q^{2n} more than it (script). So 45 ways would have T > 1. That is not a Landauer count. (For q < 1 the heavier and the lighter ways change places.)
- Making the heaviest way, i = j = 1 with weight q^{2n−1}, the open channel gives T_ij = q^{−2(i+j−2)} ≤ 1 for every way: each place moved costs a factor q^{−2}, a step of 2 ln q in the exponent, as for a potential barrier. But T ≤ 1 for each way is necessary and not enough. If the ways i → j are the parts of the transmission out of place i, what leaves one place is at most 1: Σ_j T_ij ≤ 1, and all 90 together carry at most 9. With T = q^{−2(i+j−2)} the first place alone gives 1 + q^{−2} + … > 1, and at q = 1 the 90 ways would each have T = 1 against the bound 9 (the checker's point). So this set of transmissions is consistent only if the 90 ways are 90 separate channels, which is one more premise.
- So the Landauer reading with a mirror way as the unit is refuted by T ≤ 1. With the heaviest way as the unit it is refuted by the bound on what leaves one place, unless the 90 ways are 90 separate channels, a premise no page gives; it would then give [9][10]/q^{17}. Neither version is on a page.

**(4) One mirror way or nine.** All nine mirror ways have the same weight. In a Landauer count nine equal channels conduct nine units, so the ratio would be q[9][10]/9. I found no page that selects one of them; choosing one is a choice.

**(5)** Lean for both families and for the total, every n: done.

## 11. Part two (C): the cable

**(1) Lean, every n** (`share_iff_cable`). x solves the equations of A = V + q²Vᵀ for n + 1 curves (the first column of A⁻¹V, `ChainShare.IsShare 1 (q²)`) exactly when yᵢ = q′ⁱ xᵢ solves those of q·K: q([2]y₀ − y₁) = 1, [2]y_{i+1} − y_{i+2} − yᵢ = 0, y_{n+1} = 0. The corner value is the same, y₀ = x₀. The similarity is stated on the equations, without `Matrix`. This agrees with §4, where the rescaled ladder is q·K.

**(2) Is the share's q scale, direction or neither?** With weights a on V and b on Vᵀ, put q = √(b/a). Script, n ≤ 9:
- K⁻¹₁₁ = [n]/[n+1], a two-way cable.
- a·(A⁻¹)₁₁ = q⁻¹·[n]/[n+1] (the share of `ChainShare`), √(ab)·(A⁻¹)₁₁ = [n]/[n+1], and b·(A⁻¹)₁₁ = q·[n]/[n+1].
- So the brackets are two-way, and the factor q^{∓1} is √(a/b) or √(b/a): which of the two directed weights the share is measured in. It is not a scale: a common factor of a and b drops out (`share_scale`). It is the direction. The factor 1/q of 1/(q[9][10]) measures the share in the weight of V, the forward direction.
- Both the leak [2] − 2 and this factor come from b/a alone. At a = b (q = 1) the leak vanishes and the factor becomes 1, and the step from 9 to 10 links is 1/90 (W-FSC's test, relayed by the manager): an ordinary divider, no Hall rotation.
- This corrects the wording of §2 item 3 only in emphasis: the end response is two-way, as §4 already says. The transfer responses stay one-way, (A⁻¹)ᵢⱼ/(A⁻¹)ⱼᵢ = q^{2(i−j)}.

**(3) The leak and the grounded ends on a page.** `prop:colour-ladder-massive-kenyon-chain` item 1 has exactly K = Δ + m² with m² = [2] − 2 = (q − 1)²/q, Dirichlet ends, and Green function G_N(i, j) = [min(i,j)][N + 1 − max(i,j)]/[N + 1], so G_N(1,1) = [N]/[N+1]. The page calls m² the mass of the chain of the unknot colour ladder. It does not say that the leak is the mass of a charged pair, or that the grounded ends are the boundary of the surface; those are readings.

**(4) A Hall term that survives at q = 1.** I found none on a page. `dolbeault-twist-cancellation` has a twist by a line bundle L that changes the index of the Dirac operator by deg L, which does not depend on q. It is not identified with a Hall conductance on any page, and it is not this chain. Such a term would be separate from the chain; the chain's one-way part vanishes at q = 1.

## 12. The choices, counted (E7)

The two readings need different choices, so they are listed apart. With the network of §3 fixed:

**The cable reading** (1/(q[9][10]) as the step of the end response):
1. the chain of eight and nine curves (the genus-4 reading of `chain-response`);
2. the response at the free end, not at the second curve;
3. the share measured in the forward weight a (factor 1/q), not in b (q) or √(ab) (1);
4. missing, and on no page: that this number is the ratio of half the impedance of the vacuum to one quantum of resistance.

**The mirror reading** (1/α as all ways over one way):
1. the chain of eight and nine curves, as above;
2. the row where the charge lands (Δ₁₀) rather than the row it leaves (Δ₉); this is choice 3 of the cable seen again, q^{−1} against q;
3. one mirror way and not nine;
4. a mirror way as the unit channel, which the Landauer bound T ≤ 1 forbids (§10 (3));
5. missing, and on no page: that the vacuum conducts as the sum over all ways with these weights.

None of these choices is made here.

## 13. Verdicts, part two

| step | verdict |
|---|---|
| mirror families weigh 1/q (landing row) and q (leaving row), every n; all ways [n][n+1] | proved |
| mirrors are the permutations of the half twists Δ₁₀ and Δ₉ | cited (page + Garside) |
| q^{∓1} is the parity of the rows; the cap picks no sign | by hand, script |
| vacuum = all ways, channel = one way | reading, no page |
| Landauer with a mirror way as unit | refuted (for q > 1, 45 ways would have T > 1) |
| Landauer with the heaviest way as unit | refuted by Σ_j T_ij ≤ 1, unless the 90 ways are 90 separate channels (a premise no page gives) |
| one mirror way rather than nine | choice |
| chain ⇔ cable q·K after rescaling, equal corner, every n | proved |
| share's q is the direction (√(a/b)), not scale | script, with `share_scale` |
| leak m² = [2] − 2 and grounded ends | cited (`prop:colour-ladder-massive-kenyon-chain`) |
| Hall term surviving at q = 1 | none found on a page |

Files now: `CircuitShares.lean` has 15 theorems (lean-direct exit 0, standard axioms, no `sorry`); the script is 57/57.
