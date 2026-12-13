# Vacuum loop extension, the mirror, the transpose and the half-twist: what the owner's reviews claimed and what checks

Thread: "Solve global inverse problem on aether filtrations". Issue #14116, PR #14117.
These are the checks on the owner's two reviews (13 Dec 2026), which came with 15 uploaded PDFs.

## 1. Proved in Lean (sorry-free; axioms at most propext, Classical.choice, Quot.sound)

`QOU/Core/VacuumLoopExtension.lean` works over any commutative ring `R` and divides by nothing.

- `S = R[X]/(X² + dX + 1)` is free of rank 2, with basis `1, q`.
  - Its unit is `q⁻¹ = −q − d`.
  - The mirror `q ↦ q⁻¹` is an `R`-algebra involution.
- `h = q − q⁻¹ = 2q + d` satisfies `h² = d² − 4` and `σ(h) = −h`.
- `q ∈ span_R{1, h}` holds if and only if 2 is a unit in `R`.
  - So without ½ the ring `R[h]/(h² − (d² − 4))` sits in `S` with index 2.
- `h = (q + 1)·ħ_q` holds exactly, where `ħ_q = 1 − q⁻¹`.
  - The mirror maps `ħ_q` to `−q·ħ_q`.
  - The review's "h = q ħ_q up to a q^{1/2} shift" is wrong; no half power of `q` enters.
- When `d² − 4 = r²` and `2r` is a unit, `e = (r + h)/(2r)` is an idempotent and the mirror exchanges `e` with `1 − e`.
  - This is the only place a division appears, and it is a hypothesis.
- The Kauffman step: adjoin `A` with `A² = −q`.
  - Then `A⁻¹ = −A q⁻¹`, and Kauffman's loop `−A² − A⁻²` equals `q + q⁻¹ = −d`.
  - So the tower `ℤ[d] ⊂ ℤ[q^±] ⊂ ℤ[A^±]` is two free rank-2 steps.

`QOU/Core/HeckeTranspose.lean` (new):

- `σ ↦ h − σ = −σ⁻¹` preserves the Hecke relation `(σ − q)(σ + q⁻¹) = 0` at the same `q`.
- It is an involution, and it exchanges the two characters `q` and `−q⁻¹`.

Already in the corpus and not repeated:

- `T2HeckeEigenvalues.character_eigenvalue`: the eigenvalues of `σ` are `q` and `−q⁻¹`.
- `n32_mirror_hecke_bar_isomorphism…`: `σ ↦ σ⁻¹` carries the relation at `(q, q⁻¹)` to the relation at `(q⁻¹, q)`.
- `T2LoopParameterLift.loop_parameter_lift` already gives `q⁻¹ = −(q + d)` and `(2q + d)² = d² − 4` for a root given inside `S`.
  - The new file adds the ring's existence, its freeness, the involution and the index-2 fact.

**Three different maps, kept apart.**

1. The mirror `σ ↦ σ⁻¹` is an isomorphism `H_n(q) → H_n(q⁻¹)`. It changes the parameter and does not swap `σ`'s eigenvalues.
2. The transpose `σ ↦ −σ⁻¹` is an automorphism of `H_n(q)`. It does swap the eigenvalues `q` and `−q⁻¹`, and it exchanges the trivial and sign representations.
3. The Galois involution of `S` is the mirror restricted to scalars.

Jones 1987, Note 4.6 (checked in the uploaded scan) is map 2, the Young-diagram transpose, written `g_i ↦ −q g_i⁻¹` in Jones's convention `g² = (q−1)g + q`. It is not the mirror. A citation of Note 4.6 for "mirror = Galois" is wrong.

## 2. Literature claims, checked against the PDFs

| Claim in review | Verdict |
|---|---|
| Snyder–Tingley 0810.0084: half-twist gives `Ξ_X : X → X*` | Wrong. The half-twist maps `V → V^{Ct}`, where `Ct: x ↦ t x t⁻¹` is a coalgebra anti-automorphism; `R = (t⁻¹⊗t⁻¹)Δ(t)` and the ribbon element is `t⁻²`. |
| Snyder–Tingley: obstruction is cohomological, Z/2 on simples | Inaccurate. Ribbon elements of `U_q(g)` are `s(φ) X⁻²` with `φ` a character of `P/Q` of order ≤ 2 (Thm 5.11). For `U_q(sl2)` no half-ribbon element has `t⁻²` equal to the standard ribbon element (Thm 5.17). |
| Morrison–Peters–Snyder 0808.0764: `A² = q`, so a fourth root is needed | Wrong. The crossing is `i q^{1/2} id − i q^{−1/2}(cup–cap)`, so `A = i q^{1/2}` and `A² = −q`. The loop is `[2]_q = q + q⁻¹`. |
| Etingof–Kazhdan q-alg/9506005 | Correct as cited: a field of characteristic 0, `k[[h]]`. |
| Kauffman 1987: loop `−A² − A⁻²` | Correct (Prop. 2.5, curl factor `−A³`). |
| Jones 1987, Note 4.6 = mirror/Galois | Wrong. It is the transpose automorphism (map 2 above). |

**Wrong arXiv ids in the first review.**

| id given | actual paper |
|---|---|
| math/9907034 (as Blanchet) | Hitchin, Lectures on special Lagrangian submanifolds |
| 1610.08174 (as Bruillard et al.) | an SKA radio-astronomy paper on AGN |
| 1305.7368 | "Why MgFeGe is not a superconductor" |

The second batch has the intended papers:

- Beliakova–Blanchet math/0006227 (modular categories of types B, C, D);
- Beliakova–Blanchet–Contreras 1411.4232 (spin modular categories);
- Bruillard–Galindo–Hagge–Ng–Plavnik–Rowell–Wang 1603.09294 (fermionic modular categories, 16-fold way).

## 3. Notation audit (report only)

- The register already names the Hecke amplitude `q − q⁻¹` as `h_A` and fixes `ħ_q = (q − 1)/q`.
- Bare `h = q − q⁻¹` appears in 215 `.md` files, against 40 that write `h_A`.
- 25 `.md` files use both bare `h` and `ħ_q`.
- In Lean, 109 files write `h` for `q − q⁻¹`.
- No bare Planck `h` was found.

The loop-value rename `d → δ` collides with three existing uses of `δ`:

- the first-order variation `d + δε` in `prop:loop-parameter-lift`;
- the coaction in the new comodule files;
- the Kronecker delta.

The sweep waits until PR #14160 merges; that PR uses `d` in four Higgs/EW blocks and five Lean docstrings, and its thread agreed to this order.
