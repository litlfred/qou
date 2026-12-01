# R-TL step (5): Jones–Wenzl idempotents in Lean (abstract TL algebra)

2026-12-01. Coordinator F20, under the owner front *"prove R-TL as a theorem"*. Pre-registered in
`computations/probes/mtower/rtl_step5_jones_wenzl_preregistration.md`, committed before the Lean.
Library only; no paper content changed.

Module: `folio/quantum-observable-universe/lean/HeckeTemperleyLieb/RTL/JonesWenzl.lean`
(namespace `RTL.JW`).
- Built with `lean -o` into `.lake/build/lib/lean`: no errors.
- `#print axioms` for `jw`, `jw_of_one_lt` and `Δ_qint` gives `propext`, `Classical.choice`,
  `Quot.sound`.
- No sorry.

## Results

| theorem | content | status |
|---|---|---|
| `p_comm` | p_k commutes with e_j for j ≥ k+1 (no genericity) | PROVEN |
| `jw` | if Δⱼ ≠ 0 for j ≤ N, then for every k ≤ N, at index k+1: p² = p; eᵢp = 0 = peᵢ (1 ≤ i ≤ k); e_{k+1} p_{k+1} e_{k+1} = (Δ_{k+1}/Δ_k) p_k e_{k+1}; p_k p_{k+1} = p_{k+1} = p_{k+1} p_k | PROVEN |
| `Δ_qint` | at δ = −(q+q⁻¹): Δₖ(q − q⁻¹) = (−1)^k (q^{k+1} − q^{−(k+1)}), i.e. Δₖ = (−1)^k [k+1]_q | PROVEN |
| `jw_of_one_lt` | for real q > 1, the JW facts hold at every index with no hypothesis | PROVEN |

## Setting and what remains

- **Setting.** Any 𝕜-algebra with generators satisfying the TL relations (`TLRel`), with Wenzl's
  recursion p_{k+2} = p_{k+1} − (Δ_k/Δ_{k+1}) p_{k+1} e_{k+1} p_{k+1}.
- **Applying it to the library ρ** (A = matrices on (Fin n → Fin 2), eᵢ = ρ(Uᵢ)) needs step 2b:
  ρ satisfies the TL relations for all n. That is not on main yet. Once it is, the instantiation
  is a single application of `jw`.
- **Karoubi step.** It can then use the idempotents p_k and the kill property U_i p_k = 0.
