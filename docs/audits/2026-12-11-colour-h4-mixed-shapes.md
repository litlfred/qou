
## Update: Lean certificates (same day)

The H₄ unit identities are now proved in Lean. Each one is checked by the kernel on integer
coefficient lists, using `decide +kernel` (no `native_decide`, so no extra axiom), and
`CableH4Certs.map_mul24L` transfers the result to any commutative ring.

- `CableH4Certs`: list arithmetic, the evaluation homomorphism, and the bridge `elt_congr`.
- `CableH4Cert22` and `CableH4Cert31`: the unit data and the checks. These cover the unit laws,
  the block element `Σ l_k r_k` being central (it commutes with `G₀, G₁, G₂`), and minimality on
  all 24 words.
- `CableH4Shape22.cut22` and `CableH4Shape31.cut31`: on any braided Markov tower with an Ocneanu
  expectation, `κ¹² tr(x E y) tr(E) = κ¹² Σ_k tr(x r_k) tr(l_k y)` with the explicit units, where
  κ is `[2]³[3]·q²` for (2,2) and `[2][3][4]·q^7` (up to sign) for (3,1). Both depend only on
  `propext`, `Classical.choice` and `Quot.sound`.

Build cost: the kernel checks take about 2 min for (2,2) and about 4 min for (3,1), with a peak
of about 9 GB of memory.
