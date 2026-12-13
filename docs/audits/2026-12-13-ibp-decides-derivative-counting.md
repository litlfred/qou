# Integration by parts decides how a derivative counts (bean qou-wlkl)

Follows PR 14168, which left open whether a derivative D adds one order of
h = q − q⁻¹ ("factor" reading: D inserts the departure J_m − 1) or none
("dressing" reading: D inserts the Jucys–Murphy word J_m itself).

Status: **Reading**, not Derived. Exact arithmetic only; no measured value.
Preregistered in `computations/probes/dim6_ibp/PREREGISTRATION.md`, committed
before the run. All claims passed.

## Literature

- Jucys (1974), Murphy (1981): the additive JM elements generate a maximal
  commutative subalgebra, and symmetric functions in them are central. Their
  sum, which is all the transpositions, acts on the irreducible λ by the content
  sum c(λ).
- Dipper–James (1987), Mathas (1999): the multiplicative JM elements of the
  Hecke algebra commute, and their product is the full twist Δ², which is central.
- In EFT, the Warsaw basis (Grzadkowski–Iskrzyński–Misiak–Rosiek 2010) is the
  dimension-6 basis left after removing total derivatives (IBP) and
  equation-of-motion redundancies.

## Results (n = 2..5 strands, exact Z[h])

| Claim | Result |
|---|---|
| C1. Δ²ₙ = J₂J₃⋯Jₙ | holds; Lean `full_twist_three` uses the braid relation only |
| C2. Σ(J_m − 1) and Δ² − 1 have h-order 1, with leading symbol = sum of all transpositions | holds; Lean `prod_departure` gives the order-h part as the plain sum |
| C3. At h = 0, the factor reading gives total derivative 0; the dressing reading gives (n−1)·1 | holds |
| C4. The transposition sum has eigenvalues c(λ) with multiplicity (dim λ)² | holds, n = 2, 3, 4, by exact characteristic polynomial |

## What this decides

**The dressing reading contradicts classical IBP.** A total derivative must
vanish classically. Under the dressing reading it equals n − 1 times the vertex
at h = 0. Only the factor reading gives 0 there. So a derivative counts as one
power of h, and the orders from PR 14168 stand: **H⁴D² at h⁴, ψ²H²D at h³.**

**New consequence, a Reading:** under the factor reading, IBP holds only
classically. A total derivative on a vertex in channel λ is h·c(λ) times the
vertex, plus O(h²).
- In the symmetric (bosonic) channel, c = C(n,2) > 0.
- In the antisymmetric channel, c = −C(n,2).
- Lean proves both signs for every n: `sum_swaps_mul_sym` and `sum_swaps_mul_antisym`.

So operators that the Warsaw reduction drops as total derivatives come back one
order of h higher. That is one order above the class they were reduced against.
Only the channels with c(λ) = 0, such as (2,1), (2,2), (3,1,1) and (3,2,1),
keep IBP at order h.

## Open

- Whether the equation-of-motion reductions also hold only classically. That
  needs a braid form of the field equations, which the model does not yet have.
- Which channel each Warsaw operator's vertex sits in. Its c(λ) sets the size
  of the IBP defect.

## Files

- `computations/probes/dim6_ibp/` (preregistration, probe, results)
- `folio/quantum-observable-universe/lean/QOU/StandardModel/TotalDerivativeIBP.lean`
  (sorry-free; axioms propext, Classical.choice, Quot.sound)
