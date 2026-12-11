# Pressure-radius growth: Lean bound vs FCC clusters (preregistered 2026-12-03, before computing)

Graph and ordering as PR #10975 E8 (FCC shell ordering of #10871, unit bonds, missing neighbours
grounded, L_D = 12 I − Adj). Lean: `QOU/Nuclear/PressureRadiusGrowth.lean`.

Quantities, A = 1..40: λ₀(A), R_Q = 1/√λ₀, boundary ∂(A) = Σ (12 − in-cluster degree), and the
Lean lower bound B(A) = A/∂(A) on R_Q².

Expectations:
- P1 (theorem check): R_Q(A)² ≥ A/∂(A) at every A, and R_Q is nondecreasing in A.
- P2: the bound is loose by a bounded factor, R_Q²·∂/A in [1, 3] over A = 3..39.
- P3: the local growth exponent d ln R_Q / d ln A over A = 3..39 lies between 1/6 and 1/3
  (between a surface-dominated and a volume law), consistent with E8's ×1.64 (exponent ≈ 0.19).
No AME value enters this probe.

## Outcome (after computing)
- P1 held. The first run reported FAIL only through rounding: for A ≤ 4 the cluster is a clique,
  the constant amplitude is the exact ground mode, and R_Q² = A/∂ holds with equality. Tolerance 1e-25 added
  after seeing this, recorded here.
- P2 held: slack R_Q²·∂/A runs 1.000 → 1.232 over A = 3..39. The Lean bound is nearly tight.
- P3 held: growth exponent 0.194 (R_Q ×1.643 from 3 to 39); the bound alone gives 0.153.
