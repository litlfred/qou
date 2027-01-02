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
