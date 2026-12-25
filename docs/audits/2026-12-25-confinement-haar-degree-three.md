# Link integral for coloured surfaces: consistency check and a degree-three instance

Date: 2026-12-25. Thread: Derive confinement (S6, epic `qou-f2xg`). This follows `docs/audits/2026-12-25-confinement-remaining-gaps.md` (premise 2b). The hypothesis `QuantumHaarGluing` is on branch `claude/confinement-trace-surface-s6-2026-12-25`. Lean for this doc: `QOU/StandardModel/ColourHaarDegreeThree.lean`, sorry-free, standard axioms only.

## 1. Is the hypothesis consistent?

* **As stated, it is consistent but too weak.** `Λ = Unit` with every count equal to 1 and every dimension equal to 1 satisfies every field. Also, `markov` is a free field, so `markov_compat` can always be met by setting `markov λ := d_λ · d_V^{−|λ|}`. As stated, the class does not tie anything to the paper's trace. It must be repaired so that the Markov weights are a **parameter** taken from the paper's trace (the same repair `KnotOperatorEnergy` received, bean `qou-9yt9`), and so that the channel data are those of SU(3).
* **Once repaired, it is inconsistent in the library's trace normalisation.** The trivial channel arises both from the empty diagram (weight 1) and from the column (1,1,1). The degree-three Haar projection has raw Jimbo–Markov trace `q⁶` (`jTrace_haarProj`), so a quantum dimension indexed by channel forces `q⁶ = 1` (`raw_trace_inconsistent`). With colour weights 1, q², q⁴ (`Sl3JimboTower`), the hypothesis has **no instance at generic q**.
* **Repair:** use the balanced normalisation τ' = q^{−2n} τ on n strands, which corresponds to colour weights q⁻², 1, q². Then τ'(haarProj) = 1 (`balanced_trace_haarProj`), which matches the empty diagram. This rescales the trace on each Hecke level H_n and leaves every block ratio unchanged. If it were adopted as the paper's Markov convention, it would be a convention change and would need Carl's tap. Used here, it is only a derived quantity.

## 2. The degree-three instance

Assume [2] and [3] are units in a commutative ring R with q·qi = 1 (`Q_eq`: Q = qi³[2][3], so Q is a unit exactly then).
* `alt3_sq`: Alt₃² = Q·Alt₃ (quasi-idempotent), from the library's `alt3_mul_σ`.
* `haarProj = Q⁻¹·Alt₃` is idempotent (`haarProj_idem`), and every generator acts on it by −qi (`haarProj_mul_σ`). On V^{⊗3} its image is the invariant line Λ³_q V ≅ 𝟙. This is the Haar integral on degree-three matrix coefficients, built from the paper's Hecke algebra.

## 3. Which fields hold up to degree 3, and which need every degree

| Field | Up to degree 3 | Needs every degree |
|---|---|---|
| `inv_zero`, `inv_one` (degree 1: V has no invariant) | holds | no |
| `inv_two` for (V, V*) and (V, V) | holds by the SU(3) count; the Lean statement is at the level of counts only | the full Schur orthogonality needs every pair of channels |
| `inv_fuse` on {V, V, V} | V⊗V = (2,0) ⊕ (0,1), so inv{V,V,V} = 0·inv{(2,0),V} + 1·inv{(0,1),V} = 1. This matches the rank of `haarProj` | every triple; associativity of the whole fusion ring |
| `qdim_unit` | [3] is a unit (quantum dimension of V and V*) | every d_λ = s_λ(q⁻², 1, q²); a product of q-integers, so units when all [k] are |
| `markov_compat` (balanced) | holds for the trivial channel in degrees 0 and 3 (`balanced_trace_haarProj`) | every λ. Possible route: the library's general `ocneanuWeight_conventionD_eq_schurPrincipal_ring` (`OcneanuWeightWenzl.lean`) gives the Markov weight as a principal Schur specialisation over a ring, so the balanced identity reduces to s_λ(q⁻², 1, q²) = d_λ |
| The Haar projection itself | `haarProj` on V^{⊗3} | the central idempotents of the trivial isotypic part of V^{⊗3m} (rectangles (m,m,m)), and mixed V/V* words. Neither is in the library |

## 4. Next steps (open)

1. Repair `QuantumHaarGluing`: make `markov` a parameter taken from the balanced trace, and fix the channel data to SU(3).
2. Extend `markov_compat` to every degree via `OcneanuWeightWenzl`.
3. Rectangle idempotents (m,m,m) for the Haar projection in degree 3m.
