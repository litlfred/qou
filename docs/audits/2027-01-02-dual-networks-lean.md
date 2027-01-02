# Light as a network: the mathematics, proved

Owner, verbatim, relayed by swarm manager #2 (2027-01-02):
- *"keep pushing on FSC with the dual networks.   formalize and lean prove all."*
- *"does an edge cost exactly one twist of L per tick"*
- *"T"*

Roles: swarm manager #2 coordinates; this note and its Lean prove the mathematics; the all-strands worker (session_01EucfRm6QEdDzqJjxFoTDu5) writes the note that tests the premises; the checker reads.

Setting, given by the manager and not read from a page: light is a network whose edge with charge n is the strand L^n, and each such edge turns once per tick under the time operator T.

## 1. Rules, fixed before the proofs

- **D1.** General statements first, with the line L as one instance. The proofs are over a commutative ring or a commutative group where possible. Order, fields and π are used only where a statement needs them, in a separate archimedean file.
- **D2.** Search first and reuse. Nearby results already in the corpus:
  - `twist_tpow` (T2TwistTensorPower), `turn_line` and `Time.balance` (MathlibExt/CategoryTheory/LineCrossing);
  - `parallel_two_channel_completion_of_squares` (TopologicalFoldingRebound), `returns_are_parallel` (Electromagnetism/LastTick);
  - `star_plaquette_coulomb`, `static_star_coulomb`.
- **D3.** Nothing about 137, no definition for a page, no new choice. Which statements are proved and which are cited is said for each.
- **D4.** Numbers for small networks are given as exact integer potentials (cleared), checked in Lean and by a script. They are not compared with any measured value.
