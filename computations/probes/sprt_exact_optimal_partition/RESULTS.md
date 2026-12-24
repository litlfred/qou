# Results: exact optimal partitions for T and ³He at A = 3 (bean qou-sprt)

Preregistration: `PREREG.md` (commit 967aa8fb790, pushed before the first run).
Scripts: `sprt_exact_optimal_partition.py` (stage 1, ℚ at rational q),
`sprt_interval_q0.py` (stage 2, ℚ(q) on an interval containing q₀).
Outputs: `exact.out`, `results.json`, `interval.out`.

## Answer
**The optimal partitions of T and ³He are the same.** For both nuclei the optimal
column set is B = {σ₁, L₊, L₋}^{⊗3} (27 words), the only binding row is
σ₁⊗σ₁⊗σ₁, and the optimal values differ only by a scalar:

    value(N) = u_{σ₁⊗σ₁⊗σ₁}(N) · r³,     r = z/(1 + h z) = q³/(q⁴ + 1),
    u_{σ₁⊗σ₁⊗σ₁}(T) = a_p a_n²,   u_{σ₁⊗σ₁⊗σ₁}(³He) = a_p² a_n,   a_x = (G₃ · NF_x)_{σ₁},

    value(³He) / value(T) = a_p / a_n
      = (q¹⁴ + q¹² + 5q¹⁰ + 2q⁸ + 5q⁶ + 3q² − 1) / (q² (q² + 1)³ (q⁴ + 1))
      ≈ 1.1205617 at q₀.

So the optimal faces are disjoint (different optimal values), but the
"different supports" reported by `positive_sector_operator_selection_probe.py`
(6 words for T, 9 for ³He) are two vertices of the same 27-word face. They are
artefacts of a degenerate LP, as the q-stability probe's drifting support sizes
already suggested. The sub-alphabet {σ₁, L₊, L₋} is confirmed, and now has a
reason: in ℚ(q),

    tr(σ₁)/tr(σ₁·σ₁) = tr(L₊)/tr(σ₁·L₊) = tr(L₋)/tr(σ₁·L₋) = q³/(q⁴ + 1),

and the other three letters give a strictly larger ratio on the interval.

## Certificates
- **Stage 1** (exact in ℚ, python-flint): at q = 11099/10000 and q = 111/100,
  for each nucleus a strictly complementary pair (x, y) with x_B > 0, y_R > 0,
  every slack strictly positive and t·x = u·y. By Goldman–Tucker this fixes the
  optimal partition. (The preregistered third point 11100/10000 is 111/100.)
- **Stage 2** (exact in ℚ(q), sympy): on I = [11099/10000, 111/100] ∋ q₀, the
  per-letter tie above is an identity; t_i and G₃[σ₁, i] are positive; the three
  other ratios exceed r; the average of the 27 vertices x^{(k)}, k ∈ B, is
  feasible with every row except σ₁⊗σ₁⊗σ₁ strictly slack; y = r³ e_{σ₁⊗σ₁⊗σ₁}.
  Each sign is checked by an exact root count of numerator and denominator on I
  plus one rational evaluation.

## Decision rule outcome
The preregistered rule counts "values differ" as SEPARATED, and the values do
differ. Read with the owner's "optimal partition" ruling, the result is
**not separated**: the partitions coincide, and the only difference is the
demand scalar u_{σ₁⊗σ₁⊗σ₁}, which is a_p a_n² against a_p² a_n by construction.
Both readings are reported; the choice of reading is the owner's.

No measured value, no fit; nothing is wired.
