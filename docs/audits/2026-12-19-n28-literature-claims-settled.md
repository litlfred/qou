# N28: three literature claims settled (2026-12-19)

Lead 2 of the derivation-gap ranking of 2026-12-19 (project file `derivation-gap-ranking-2026-12-19/ranking.md`, rank 2). The 2026-12-18 and 2026-12-19 N28 audits left three literature claims unverified:

1. the Woronowicz `*`-calculus criterion `κ(R)* ⊂ R`, checked there only numerically to degree 4;
2. whether the `SU_q(1,1)` real form needs `|q| = 1`;
3. whether Mukhopadhyay's Levi-Civita connection [M20] equals Heckenberger–Schmüdgen's [HS96].

Results: claims 1 and 2 are settled from the literature, and both confirm the live N28 text. Claim 3 is settled by an exact computation, and the answer is **no**: the two conventions each give exactly one Levi-Civita connection, and the two connections are different. The proposed wording of 2026-12-18 ("the HS compatibility convention is the only one available") is therefore false and should not be used. The Lean file `QOU/PreTranscription/T2HSvsBMLeviCivita.lean` formalises the part of the difference that is pure algebra. No content block, axiom or compute changes in this PR.

## Sources read

TeX fetched from arxiv.org into a scratch directory, light ingest (no full text in the repo).

- **[HS96]** Heckenberger, Schmüdgen, *Levi-Civita connections on the quantum groups SL_q(N), O_q(N) and Sp_q(N)*, q-alg/9512001, Comm. Math. Phys. 185 (1997) 177–196. Used: §6, first paragraph; Lemma `l-sigmamatrix`; the connection equations of Theorem `t-lcza` for N = 2.
- **[Hec00]** Heckenberger, *Classification of left-covariant differential calculi on the quantum group SL_q(2)*, math/0006211, J. Algebra 237 (2001). Used: §1 (the three real forms of `O(SL_q(2))`) and the statement of the `*`-calculus criterion quoted from Klimyk–Schmüdgen.
- **[BM19]** Bhowmick, Mukhopadhyay, *Covariant connections on bicovariant differential calculus*, 1912.04689. Used: the left-connection compatibility (eq. `25thnov20192`) and Prop. `25thnov20191` (agreement with HS for cocycle deformations only).
- **[M20]** Mukhopadhyay, *Levi-Civita connection for SU_q(2)*, 2003.14196. Used: the right-connection compatibility and Thm. `14thfeb20201`.
- Also opened: math/0105251 (Heckenberger, background on the classification).
- **Not read:** Woronowicz's 1989 paper itself, and Klimyk–Schmüdgen's book; the criterion is taken from [Hec00]'s statement of it.

## Claim 1: the `*`-calculus criterion

**Settled from the literature.** [Hec00, §1] quotes [Klimyk–Schmüdgen 1997]: a finite-dimensional left-covariant first-order calculus on a Hopf `*`-algebra is a `*`-calculus exactly when its quantum tangent space `X_Γ` is invariant under the dual involution `f ↦ f*`, `f*(a) = conj f(S(a)*)`. This is equivalent to `κ(R)* ⊂ R` for the right ideal `R` of the calculus, the form recalled in the 2026-12-19 audit. So the criterion was recalled correctly.

For our calculus no criterion check is needed: [HS96, §6, first paragraph] states directly that for real `q` the calculus `Γ` is a `*`-calculus for `SU_q(N)`, with `(u^i_j)* = κ(u^j_i)` and `η_ij* = −η_ji`. The numerical check to degree 4 is superseded by this citation.

## Claim 2: `SU_q(1,1)` and `|q| = 1`

**Settled from the literature: `SU_q(1,1)` does not need `|q| = 1`.** [Hec00, §1] lists exactly three real forms of `O(SL_q(2))`:

| real form | parameter | involution |
|---|---|---|
| `SU_q(2)` | `q` real | `(u_12)* = −q u_21`, `(u_22)* = u_11` |
| `SU_q(1,1)` | `q` real | `(u_12)* = q u_21`, `(u_22)* = u_11` |
| `SL_q(2, ℝ)` | `|q| = 1` | all `u^i_j` hermitian |

So the condition `|q| = 1` belongs to the split form `SL_q(2, ℝ)`, which is excluded at the real `q₀`. `SU_q(1,1)` is available at every real `q`.

**Derived here, not from the literature:** `Γ_+` is also a `*`-calculus for `SU_q(1,1)`. The `SU_q(1,1)` involution is `φ ∘ *_{SU_q(2)}`, where `φ` is the Hopf automorphism `u ↦ JuJ`, `J = diag(1, −1)`. `φ` is conjugation by the character `χ(a) = i`, `χ(d) = −i`, `χ(b) = χ(c) = 0`, so it preserves every `Ad`-invariant right ideal, in particular the one of a bicovariant calculus. This is an elementary argument and is not formalised.

Both results agree with the live N28 text in [`intro-named-choices.md`](../../folio/quantum-observable-universe/introduction/intro-named-choices.md) ("on `SU_q(1,1)` it is again Lorentzian but with `θ` spacelike"), which needs no change on this point.

## Claim 3: HS versus Bhowmick–Mukhopadhyay

**Settled by computation, and the answer is that they differ.**

The two compatibility conditions, for a left connection `∇` and metric `g`:

- HS: `(id⊗g)(∇η_i ⊗ η_j) + (g⊗id)(η_i ⊗ σ∇η_j) = 0` on all of `V ⊗ V`;
- BM, left form [BM19, eq. `25thnov20192`]: `2 (g⊗id)(id⊗σ)(id⊗∇) P_sym = 0`.

[BM19, Prop. `25thnov20191`] proves the two agree for cocycle deformations and says they differ in general. `O(SL_q(2))` is not shown there to be a cocycle deformation of the classical case, so this left the question open.

**Method.** Exact symbolic computation in sympy over `ℚ(q, α, β)`:

- Built Woronowicz's `σ` for `Γ_+` from [HS96, Lemma `l-sigmamatrix`] and checked the cubic `(σ − 1)(σ + q²)(σ + q⁻²) = 0`, `g ∘ σ = g`, and the eigenspace dimensions 10, 3, 3.
- Built HS's six morphisms `A_1 … A_6`; they span a 5-dimensional space of bicovariant left connections (one kernel direction), as [HS96, Lemma `l-zusa`] says.
- Torsion-freeness reproduces [HS96]'s torsion equations exactly. The HS compatibility system reproduces [HS96]'s own solution `λ_1 … λ_6`.
- Solved torsion-free plus BM compatibility, and also [M20]'s right-connection version.

**Results (computed, not formalised):**

- BM: torsion-free plus BM compatibility has a **unique** solution modulo the kernel, for every invariant metric.
- That solution differs from HS's for every invariant metric, including the central one `β = −q⁴α`. The difference is of order `(q − 1)²`, so the two agree at `q = 1`. For example, the `η_12` component of `∇` differs by `α`- and `β`-independent multiples of `(q² − 1)²(q² + 1)/(2q²(q⁴ + 1))`.
- [M20]'s right-connection system also has a unique solution. Right and left connections are not the same kind of map, so it is not compared with HS's directly.
- At the central metric, one BM equation (`bmEq63` below) has residual `α (q − 1)²(q + 1)²` at the HS point. A second (`eq 23`) has residual `α (q² − 1)²/(q² + 1)`.
- Not checked: whether the BM Levi-Civita connection is a bimodule connection, and whether it is cotorsion-free.

**Formalised.** `QOU/PreTranscription/T2HSvsBMLeviCivita.lean`, ring-first, no division, no `sorry`:

- `HSFamily` and `BMFamily`: the two Levi-Civita families at the central metric, each with the kernel parameter `l6` free, with denominators cleared.
- `bmEq63_hs`: on the HS family, `2q⁴ · bmEq63 = q⁶ (q² − 1)²`.
- `bmEq63_bm`: on the BM family, `q⁴ (q⁴ + 1) · bmEq63 = 0`.
- `hs_not_bm`: over a domain with `q ≠ 0`, `q² ≠ 1`, `q⁴ + 1 ≠ 0`, no coefficient vector lies in both families.

What the Lean does not prove: that `bmEq63` is one of BM's equations, that the two families are the full solution sets, or that the kernel direction is `l6`. Those rest on the sympy computation above.

## Consequence for N28

The live N28 text says that "Heckenberger and Schmüdgen's Levi-Civita condition gives exactly one" connection. That is true. But it is not the only non-empty convention: Bhowmick–Mukhopadhyay's condition also gives exactly one, and it is a different connection. So the choice of compatibility convention is still part of what N28 chooses, alongside the soldering. Strict Beggs–Majid (`σ_∇` in place of `σ`) stays excluded (no bicovariant solution, `T2NoBicovariantQLC`).

The 2026-12-18 proposed wording, "the HS compatibility convention is the only one available, not a free choice", is false and should not be adopted.

**Owner decision (not made here).** Whether to add one sentence to the N28 row saying that the compatibility convention is HS's, chosen over Bhowmick–Mukhopadhyay's, which gives a different connection agreeing to order `(q − 1)²`. This is a content change and waits for the owner.

## Scripts

Exact sympy scripts (not in the repo): project files `n28-literature-2026-12-19/scripts/`.

- `hs.py`: `R̂`, `σ`, the invariant metrics.
- `check1.py`: cubic, `g ∘ σ = g`, eigenspaces.
- `check2.py`: rank of `A_1 … A_6`, torsion.
- `conn.py`, `check3.py`: HS and BM systems and their solutions.
- `check4.py`: [M20]'s right-connection version.
- `check5.py`: the single BM equation the HS point violates.
