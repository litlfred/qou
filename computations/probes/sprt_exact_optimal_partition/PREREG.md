# Preregistration: exact optimal partitions for T and ³He at A = 3 (bean qou-sprt)

Frozen before any exact computation was run. Written 2026-12-15.

## Question
`computations/probes/positive_sector_operator_selection_probe.py` reports that the
positive-sector covering LP

    min t·x   s.t.   G x ≥ u,   x ≥ 0,     G = G₃^{⊗3},  t = TR_M^{⊗3},  u = G x_free

gives different supports for T (pnn) and ³He (ppn). That was f64 (HiGHS) and a
vertex support, which is not an invariant: G₃ is singular under convention D, so
the optimal face is not a point. Owner ruling 2026-12-11 (*"Optimal partition"*,
*"Mark conjectural"*): decide the question on the optimal partition, in exact
arithmetic.

## Method (fixed now)
1. Every input exact in ℚ at a rational q: the H₃(q) Gram G₃ and the trace TR_M
   (z = q³/(q²+1), h = q − q⁻¹), the nucleon normal forms (built with the same
   factors as `nucleon_nf`, including h/2), x_free = NF ⊗ NF ⊗ NF, u = G x_free.
2. A float interior-point run (HiGHS IPM, no crossover) only PROPOSES a partition:
   columns B (x_i > 0 somewhere on the optimal face) and N, rows R (dual y_j > 0) and S.
3. The proposal is accepted only if exact rational vectors exist with
   x_N = 0, x_B > 0, (Gx)_R = u_R, (Gx)_S > u_S, and
   y_S = 0, y_R > 0, (Gy)_B = t_B, (Gy)_N < t_N.
   Such a pair is optimal and strictly complementary, so (B, N) is THE optimal
   partition (Goldman–Tucker). Vectors are found by rationalising the float point and
   projecting it exactly onto the affine conditions (python-flint fmpq); every
   inequality is then checked in ℚ.
4. The optimal value is t·x = u·y, exact.

## q values (fixed now)
- q = 111/100, the repo's exact proxy for q₀ (`pyhecke.gram._Q_FRAC`).
- q = 11099/10000 and q = 11100/10000, which bracket q₀ = 1.10997858…
q₀ itself is not rational; a statement at q₀ needs the same certificate as
rational functions on an interval containing q₀. That is a stage-2 step, attempted
only if the three rational points agree.

## Decision rule (fixed now)
- SEPARATED at q: the certified optimal values differ, or the certified column
  partitions B_T ≠ B_³He.
- NOT SEPARATED at q: certified values equal and B_T = B_³He.
- UNDECIDED at q: no exact certificate for one of the two nuclei.
No comparison with any measured value is made. Nothing is fitted or wired.
