# The unbonded-contact weight is a trace weight; the N44 split is not fixed by trace weights (2026-12-19)

Bean `qou-h1e0` (stays open). Builds on PR 15917 (z_D Wenzl weights `[n−2k+1]/[2]^n`) and PR 15928
(lead 10, contact weight `1/[2]²`). Preregistration and results:
`computations/probes/contact_weight_tv_trace/`. Lean: `QOU/Nuclear/ContactWeightWenzlTrace.lean`.
Scope (a) for the energy reading; the split exclusion in T2a is scope (b) (proved from monotonicity).

## Literature first
- Turaev–Viro (1992): edge weight `d_j = [2j+1]`; Kirillov–Reshetikhin (1989): q-6j, `d_j`.
- Jones (1983): `τ(f) = [2]⁻²` for the Jones projection at the index point; Wenzl (1988): weights of
  the two-row shapes. The identification `y_j = d_j/d_{1/2}^n` is the standard quantum-Plancherel
  reading of these weights at `z_D`.
- Corpus: `2026-12-07-tf-arc-factor.md` (Turaev–Viro gives no per-cell factor; link-locality is the
  Conditional class `EdgeLinkLocal`), `2026-12-18-bonded-octahedron-edge-label.md` (bond = label 0),
  N44 row of the named-choices table.

## Result 1 (positive rewrite): the contact weight is a trace weight
On `H₂(q)` at `z_D`, the Markov trace has Wedderburn weights `y₍₂₎ = [3]/[2]²` and
`y₍₁,₁₎ = 1/[2]²`, i.e. `d₁/d_{1/2}²` and `d₀/d_{1/2}²`. Proved as ring identities: the two weights
sum to 1; `τ(σ) = z₂ = s₀`; `τ(e) = 1/[2] = s₄`; `τ(σ) = q² τ(e)`; and the Jones projection
`f = e/[2]` has `τ(f) = y₍₁,₁₎ = 1/[2]²`. So lead 10's weight is the trace of the Jones projection:
the weight of label `j = 0` for a pair of strands that carry no bond. The label is the channel the
cup–cap projects onto (`e = [2]P₀`), so no spin is chosen. N44's two endpoints and the contact
weight are one `n = 2` trace.

## Result 2 (negative): trace weights do not fix the N44 split
N44: `s = s₀ T^t O^o`, `q T O = 1`, split `κ = T/O` chosen. Monotonicity (`T, O < 1`) gives the window
`q⁻² < κ < q²`. (a) The contact reading `κ = 1/[2]²` is excluded for every `q > 1`
(`contact_split_excluded`): it would make an octahedron raise the share. (b) The preregistered
prediction that only `κ = 1` survives among trace ratios with at most four strands **failed**: at
`q₀` seven of 75 ratios lie inside, and `[2]²/[4] = τ(e)/y₍₃₎` (0.984 at `q₀`) and `q²[2]²/[4]`
lie inside for every `q > 1` (`second_trace_ratio_in_window`). The probe is exact: it classifies
each ratio on all of `q > 1` by exact roots, and `q₀` enters only as a five-digit rational bracket. So trace weights admit link-locality
but do not select it. N44 stays a choice.

## Result 3 (negative, proved invariant): the cell factors are not bar-graded trace weights
Preregistered as T3. Every ratio of the trace weights above satisfies `x(q⁻¹) = q^{4k} x(q)`
(Wenzl weights are bar-invariant; `τ(σ^{±1}) = q^{±2}/[2]`). Barring `q·T·O = 1` gives
`q^{4m+2} = q^{4n}`, impossible for `q > 1` (`cell_factors_not_bar_graded`). So no pair of such
trace weights realises N44; the exact search over the 75 ratios with at most four strands found none.
The factor `q` in `q·T·O = 1` needs a half power of `q`, as link-locality `T = O = q^{-1/2}` does.
Scope: coefficient-free traces only. `τ(q·e) = q/[2]`, which is N44's own balanced share `s₁₁`, has
bar-grade 2, so traces with odd Laurent coefficients are outside the argument and untested.

## Result 4 (positive within a preregistered class): one pair once coefficients are allowed
Preregistered as T4, with the prediction that several pairs would survive. That prediction failed.
With a coefficient `q^k` (`|k| ≤ 2`, then `|k| ≤ 4` and up to six strands as an unregistered
robustness check), exactly one unordered pair satisfies `q·T·O = 1` and `0 < T, O < 1` on all
`q > 1`: `{[2]²/[4], [4]/(q[2]²)}`, that is `{d_{1/2}²/d_{3/2}, d_{3/2}/(q d_{1/2}²)}`
(`coefficient_pair_product`, `coefficient_pair_below_one`). Which factor is the tetrahedron's is not
decided, so N44 shrinks from one real number to a binary choice inside this class, `κ ≈ 0.932` or
`1.073` at `q₀`, and link-locality is excluded from it. The class itself is an assumption.

## Result 5 (negative, preregistered T5): the classical limit does not orient the pair
`1 − [2]²/[4]` vanishes to second order at `q = 1`, `1 − [4]/(q[2]²)` to first order
(`pair_first_numerator`, `pair_second_numerator`). So one cell type is invisible at first order
under the pair, and a classical rule where both lower the share at first order is incompatible with
it in both orientations. The orientation stays open.

## Result 6 (2026-12-27): bar invariance orients the pair, given one premise

Turaev–Viro local weights in the symmetric normalisation (edge weights, the Kirillov–Reshetikhin
6j symbols) are ratios of quantum integers and so are fixed by `q ↦ q⁻¹` (Turaev–Viro 1992;
Kirillov–Reshetikhin 1989). Of the T4 pair, `[2]²/[4]` is fixed and `[4]/(q[2]²)` is not: its bar
image is `q²` times itself (exact, `bar_orientation_probe.py`; Lean section BarOrientation). So if
the tetrahedron's factor is a Turaev–Viro weight, it is `[2]²/[4]`. Neither member is a single 6j
symbol with spins up to 3/2. Preregistered as Addendum T6; prediction held.

## Result 7 (2026-12-27): [2]²/[4] is the spin-1/2 S-matrix ratio

Preregistered (Addendum T7). Exactly, [2]²/[4] = S₀,½² / (S₀₀ S½,½) = ⟨unknot⟩²/⟨Hopf⟩ for spin ½, the inverse of the normalised spin-½ linking factor of the SU(2)_q modular data. The partner [4]/(q[2]²) is q⁻¹ times the inverse ratio, and q⁻¹ is not a power of the spin-½ twist, so no framing change accounts for it. This gives the bar-invariant member a natural place in Reshetikhin–Turaev data (and so in Turaev–Viro = |RT|²). It is an identification, not a derivation: why N44's tetrahedron should carry this factor is still open.

## What is not derived
The energy reading (binding proportional to a trace weight). Why the cell factors should be single trace weights; which of the two T4 orientations N44 takes, beyond Result 6 (that settles it only if the tetrahedron factor must be a Turaev–Viro weight). A Turaev–Viro cell
amplitude with mixed bonded and unbonded labels. Nothing is wired; no measured value is used.
