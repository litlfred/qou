# R-TL step (5): Jones–Wenzl idempotents in Lean, on every number of strands

2026-12-01. Coordinator F20, under the owner front *"prove R-TL as a theorem"*. Pre-registered in
`computations/probes/mtower/rtl_step5_jones_wenzl_preregistration.md`, committed before the Lean.
Library only; no paper content changed.

## Modules (`folio/quantum-observable-universe/lean/HeckeTemperleyLieb/RTL/`)

- `JonesWenzl.lean` (namespace `RTL.JW`): the abstract theorem.
- `JonesWenzlTL.lean`: the binding to the corpus TL generators.

Both are built with `lean -o`, with no errors. The corpus `FramedTangleAndReshetikhinTuraevFunctor`
olean was built the same way, also with no errors. `#print axioms` for `jw`, `tlRel_TL` and
`jw_TL_real` gives `propext`, `Classical.choice`, `Quot.sound`. No sorry.

## Results

| theorem | content | status |
|---|---|---|
| `TLRelUpTo δ e M` | the finite TL relations on e 1, …, e M (n = M + 1 strands); F20 pointed out that the earlier all-ℕ version is unsatisfiable for finitely many strands | definition |
| `p_comm` | p_k commutes with e_j for k + 1 ≤ j ≤ M (no genericity) | PROVEN |
| `jw` | if Δⱼ ≠ 0 for j ≤ M: `JWCore` at every index ≤ M + 1 (p² = p; eᵢp = 0 = peᵢ; p_k p_{k+1} = p_{k+1} = p_{k+1} p_k), including p_n on all n strands; `JWSand` (e_{k+1} p_{k+1} e_{k+1} = (Δ_{k+1}/Δ_k) p_k e_{k+1}) at every index ≤ M | PROVEN |
| `Δ_qint` | at δ = −(q + q⁻¹): Δₖ = (−1)^k [k+1]_q | PROVEN |
| `jw_of_one_lt` | real q > 1: no hypothesis | PROVEN |
| `tlRel_TL` | the corpus `temperleyLiebOp 𝕜 A (m+1)` generators on (𝕜²)^{⊗(m+3)} satisfy `TLRelUpTo (kauffmanLoop 𝕜 A) · (m+2)` | PROVEN |
| `jw_TL`, `jw_TL_real` | JW idempotents p_1, …, p_{m+3} on (𝕜²)^{⊗(m+3)} for the corpus generators; over ℝ with A² = q > 1, with no hypothesis | PROVEN |

## Notes

- The proof never uses the eᵢeᵢ₊₁eᵢ = eᵢ relation; it uses only eᵢ₊₁eᵢeᵢ₊₁ = eᵢ₊₁.
- The kill property eᵢp = 0 (Uᵢpₖ = 0) is what the Karoubi step needs.
- F20 checked the gauge: with A² = q the corpus cup–cap operator is the library ρ's U = cupX·capE,
  with loop −(q + q⁻¹). The formal lemma ρ(Uᵢ) = temperleyLiebOp i is F20's step 2b.
