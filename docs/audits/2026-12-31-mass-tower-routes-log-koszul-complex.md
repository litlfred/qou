# Stage B: three routes from the multiplicative trace to an additive functional (2026-12-31)

**Owner, verbatim:** "for mass tower, can we pruse all A B C". Swarm manager #2 read the letters as the three routes of the owner's earlier "could be log, or probably Koszul determininat or so from complex?":

- **A.** Log of the closed trace.
- **B.** Koszul determinant (Huynh–Lê).
- **C.** Torsion of a complex.

This audit pursues each route separately, with its own criteria and its own negative result. Nothing is compared with a measured mass. Companion audit: `2026-12-31-mass-tower-extensivity-stage-b.md`, which holds the bounded-functional no-go (Lean) and the log classification. No content block changes.

## Preregistration

These criteria were fixed before the checks below were written up. The two trefoil sign values in A were computed in the same session, just before this file. They are reported, not used to choose anything.

For each route, a pass needs all four requirements of `rem:mtower-derivation-gap` to hold on a stated domain:

- (R1) invariance under framed Markov moves and conjugation;
- (R2) additivity under connected sum (extensivity);
- (R3) value 0 on the unknot;
- (R4) a derived slot functional, here the passage from multiplicative to additive.

Each route also gets three cross-checks:

- (X1) Do A, B and C agree at q = 1, or in the Melvin–Morton–Rozansky (MMR) limit, where they should reduce to 1/Δ?
- (X2) Is M2 (`def:mass-tower-colour-fidelity`) equal to the route, up to stated choices?
- (X3) Which choices does the route leave free?

## Route A: the logarithm of the closed trace

**Homomorphism.** The normalised closed trace (unknot 1) is multiplicative under connected sum. The continuous homomorphisms from the multiplicative group of non-zero reals to the additive reals are λ·log|·|. The sign is a separate ℤ/2-valued invariant, also multiplicative. This is Aczél's result and is not formalised here. On the positive reals, `log_extensive` in `ExtensiveSlotFunctional.lean` is the existence half.

**Domain.**
- *h-adic domain: always defined.* With q = e^h, the normalised coloured trace is 1 + O(h) in ℚ[[h]], so log is defined there and is a ring-level homomorphism from (1 + hℚ[[h]], ·) to (hℚ[[h]], +). Computed exactly:

  | knot | log J₂(e^h) |
  |---|---|
  | 3₁ | −3h² − 6h³ + O(h⁴) |
  | 4₁ | 3h² + O(h⁴) |

  This matches the owner ruling of 2026-11-27 ("KZ-h-adic approach is bettetr").
- *At a real q: not uniform.* The trefoil's J₂ = q + q³ − q⁴ vanishes exactly at the real root q ≈ 1.46557123 of 1 + q² − q³, and is negative beyond it.

  | value at q₀ = 1.1099785827513808 | |
  |---|---|
  | J₂(3₁) | ≈ 0.95958 |
  | J₃(3₁) | ≈ 0.89987 (no real root above 1) |
  | J₂(4₁) | ≈ 1.03281 (positive for every real q > 0) |

  So at real q, log|J| exists only away from the zeros, and the zeros depend on the knot. `prop:braid-trace-never-zero` gives non-vanishing in its own setting; whether it rules out real zeros of the normalised coloured traces at q₀ for the production words is not checked here.

**Requirements.**
- R1: passes (coloured traces are Markov invariants).
- R2: passes (log of a multiplicative invariant).
- R3: passes (log 1 = 0).
- R4: passes. Extensivity forces the logarithm (companion audit §2), so log is derived once R2 is required, not chosen.

**Verdict: PASS on the h-adic domain; conditional at a real q (away from zeros, with the sign carried separately).**

## Route B: the Koszul determinant (Huynh–Lê, math/0503296, Theorem 1)

**Source.** For a braid whose closure is a knot, J_N is the evaluation E_N of 1/det_q(I − qρ′(β)), where ρ′ is the deformed reduced Burau matrix in a q-Weyl algebra. Part (b): the ordinary determinant gives the Alexander polynomial. The paper could not be fetched here (arxiv.org is outside this session's network), and it is not in `folio/references/` or `library/`. Swarm manager #2 checked the trefoil from the paper's operators: N = 2 gives q + q³ − q⁴, and N = 3 gives q² + q⁵ − q⁷ + q⁸ − q⁹ − q¹⁰ + q¹¹, the standard values.

**Additivity.** −log of the evaluated invariant, −log J_N, is route A at colour N, with the sign convention reversed. An operator log −log det_q, taken before E_N, would need E_N to be multiplicative on the q-Weyl algebra. E_N is defined as a linear evaluation, and whether it is multiplicative cannot be settled without the paper's text. Until then, B adds an operator formula for the chart of route A and no new additive functional.

**The shared Verma module.** The paper reportedly says the Kashaev values come from the Verma module of highest weight −1. For sl₂, ρ = 1, so this is M(−ρ), the module of our slot functional. One exact relation holds. The slot functional is h times the log of the exterior (fermionic) graded character of M(−1),

  f(x) = h ln ∏_{m≥0} (1 + x q^{−(2m+1)}) = −h ln χ_Sym(−x),  where χ_Sym(y) = ∏_m 1/(1 − y q^{−(2m+1)}),

that is, minus h times the log of its symmetric (bosonic) Koszul partner at −x. The Huynh–Lê side is a symmetric-power (bosonic) character, 1/det. So the two use the same module and the two halves of one Koszul pair. **Whether the two traces are related beyond sharing the module is NOT established.** Our trace is of the weight operator K = q^H on M(−1); theirs is of a Burau-type operator through E_N. Settling it needs the definition of E_N, and it is listed as open.

**Requirements.**
- For knots, R1–R3 pass through A.
- Links are not covered by the theorem, so B fails on multi-component words.
- R4 is not derived by B itself.

**Verdict: B reduces to A on knots. The Verma link is real at the level of the module, unproved at the level of the trace.**

## Route C: torsion of a complex

**Classical (q = 1).** The reduced Burau / Fox-calculus complex of the knot complement has Reidemeister–Milnor torsion Δ_K(t)/(t − 1) (Milnor 1962 and 1966; Turaev 1986). Torsion is multiplicative on short exact sequences of acyclic complexes, which is a theorem. For K₁ # K₂, the complement is the union of the two complements along an annulus, whose torsion is trivial. Mayer–Vietoris gives a short exact sequence, so the torsions multiply, recovering Δ(K₁ # K₂) = Δ(K₁)Δ(K₂). So −log|τ| passes R1, R2 and R3, on t-values where Δ ≠ 0, with log forced as in A.

**q-deformed.** I found no theorem, in the corpus or in the literature I could reach, that the Koszul complex of the quantum plane, or a q-deformed Fox complex, attached to a braid has a torsion that is multiplicative on the sequence of a connected sum. Recorded as **open**, not refuted.

**Verdict: PASS classically (it is the Alexander chart of A); OPEN when q-deformed.**

## Table

| route | R1 Markov | R2 extensive | R3 unknot 0 | R4 derived | domain | at q = 1 / MMR limit |
|---|---|---|---|---|---|---|
| A: λ log J_N | yes | yes | yes | yes (log forced by R2) | h-adic everywhere; real q away from zeros (3₁ J₂ vanishes at q ≈ 1.46557) | J_N → 1 at h = 0. In the MMR limit (Nh fixed), log J_N → −log Δ(e^{Nh}) |
| B: −log E_N(1/det_q) | yes (knots) | through A only | yes | no (an operator log needs E_N multiplicative; unknown) | knots only | part (b): ordinary det gives Δ, the same limit as A |
| C: −log τ | yes | yes classically (Mayer–Vietoris); open when q-deformed | yes | yes (log forced by R2) | t with Δ(t) ≠ 0 | it is the Alexander side: τ = Δ/(t − 1) |
| M2: colour–fidelity tower | no (not a Markov invariant) | no on whole words (companion §1, Lean); only by piece-locality | yes | f derived within one slot only | prime pieces | not equal to A, B or C |

**X1, agreement.** In the MMR limit all three reduce to −log Δ (Melvin–Morton–Rozansky, proved by Bar-Natan–Garoufalidis 1996): A by MMR, B by its part (b), C by definition. At q = 1 itself all three are 0 on the normalisation (J_N(1) = 1 and Δ(1) = 1). They agree.

**X2, M2.** M2 is equal to none of them up to choices. It is not a Markov invariant, and it is not extensive on whole words. Its only shared ingredient is the slot functional, the fermionic log-character of M(−1), which is the Koszul partner of the bosonic character in B.

## Free choices (for a card; none picked)

1. **Which chart:** the coloured traces J_N (A, or B on knots), or the Alexander/torsion chart (C, or the MMR limit of A).
2. **Which colours, with which weights:** keep the derived w_k = [k+1]/[2]^k for a colour sum Σ_k w_k log|J_k|, or use one colour. Convergence of the colour sum at a real q is not checked.
3. **Scale and sign λ:** one real number; its sign is one bit.
4. **Domain:** h-adic, where log is always defined, or archimedean at q₀, where zeros must be excluded word by word.
5. **Whether to pursue the B Verma link:** it needs the paper's E_N definition, through an ingestion request (arxiv.org is blocked here).

Default if the owner says nothing: nothing in the paper changes, and this audit stands as a record.

## Stage A constraints (draft #22267, received 2026-12-31 ~22:20Z)

Stage A (the vacuum-strata session, `QOU/LiftingDescent/UnifiedMassFormulaNotMass.lean`) shows the following, with an arbitrary function in place of Li₂^q:
- On one strand the unified formula forces m_e = 0 at the unknot.
- On two strands it forces |z| + 2m_e ≤ 1 whenever the dilogarithm term is ≤ 0.
- With the number of strands and the trace fixed, its value is constant exactly when the tower term is (`unifiedRHS_eq_iff_tower_eq`).

So a replacement may not add a strand-dependent term to a trace normalised to 1 on the unknot. Any tower term must vanish on B₁ and be fixed by stabilisation, not left free.

All three routes meet these constraints: each is a Markov invariant, so it is fixed by stabilisation, and each vanishes on the unknot (R1, R3). The one unresolved item is Stage A's request for an exact conjugate pair with different towers, which would refute the formula without normalisation. It concerns the V̂_i chart of `conj:knot-mass-formula-unified`, not these routes.
