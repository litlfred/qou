# Preregistration: lepton number under the CP-image antiparticle (bean qou-8are), 2026-12-18

Written before any probe runs. Research only; no content block changes. No measured value enters.

Setting: `def:antiparticle` (CP image: mirror word, every strand weight dualised) on main at
9ea593ba68c; `prop:even-strand-generation` (states of `Λ•K⁵` labelled by `S ⊆ {0..4}`,
dualisation `S ↦ Sᶜ` negating every traceless charge); the left-handed one-generation table of
`weyl-fermion-count-mod-sixteen` (`B−L`, `Y` with `Y_Q = 1/6`, `X = 5(B−L) − 4Y`).

Probes (Lean, `decide`/`norm_num`/`ring`, exact over ℤ/ℚ; one new file
`QOU/StandardModel/NeutrinoCPSelfConjugacy.lean`):

| # | Claim | Predicted | Fails if |
|---|---|---|---|
| P1 | `S ↦ Sᶜ` on subsets of `Fin 5` has no fixed point | holds | `decide` finds a fixed `S` |
| P2 | `X = 5 − 2|S|` gives the table's `X` on the even part, and `X(Sᶜ) = −X(S)` | holds | any row differs |
| P3a | `L = B − (X + 4Y)/5` gives `L` on all 16 states | holds | any row differs |
| P3b | no `a,b,c ∈ ℚ` with `L = aB + bY + cT₃` on the 15 states without `ν^c` | holds (no solution) | a solution exists |
| P3c | on the two left-handed doublets `L = B − 2Y` (`Y_Q = 1/6`) | holds | fails |
| P4 | a `ν^c ν^c` pairing has total weight `0` iff `X` is dropped from the weight | holds | otherwise |
| P5 | CP commutes with Markov stabilisation (letter sign flipped), so CP-self-conjugacy is stabilisation invariant | holds | otherwise |
| P6 | `ℏ_{q⁻¹} = −q ℏ_q` when `q·qi = 1` | holds | `ring` fails |
| P7 | the neutrino word `σ₁` is not its own mirror; destabilised to `B₁` both are the empty word | holds | otherwise |

Outcome is reported whether or not the predictions hold.
