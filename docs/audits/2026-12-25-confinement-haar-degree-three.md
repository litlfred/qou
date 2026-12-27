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

## 5. Repair done (Dec 25, later)

On branch `claude/confinement-trace-surface-s6-2026-12-25`, which merges this branch, `QuantumHaarGluing` is repaired:
* The channel data are fixed to SU(3) (`chan`, `triv`, `dual`).
* The trace weights `trW` are a **parameter**, the paper's Jimbo–Markov trace of the minimal idempotents. The tie is `qdim_balanced : qdim (chan λ) = qi^{2|λ|} · trW λ`. The free `markov` field is gone.
* Proved:
  * `raw_trace_inconsistent`: without the rescaling, q⁶ = 1 is forced.
  * `balanced_ratio`: block ratios are unchanged at fixed size.
  * `balanced_ne_zero_iff`: nonzero weights stay nonzero, so the confinement level of `def:confinement-level`, which reads only which y_λ χ^λ are nonzero, is unaffected.
  * `paper_trace_triv_consistent`: the paper's degree-three trace satisfies the balanced tie on the trivial channel.
* `free_edge_trivial`, `two_link_eq` and `chain_constant` were re-checked against the corrected class. They use only the count fields and still hold.

**Merged work is unaffected.** PR #19365 and the premises branch never use the Markov weight. They use the twist exponent, abstract weights w_i and the q-degree of the quantum dimension, and none of these identifies blocks of different sizes. The paper defines no lattice plaquette weight (`lattice-qcd-from-qou.md`: "remains open"), so no paper text uses the unrescaled trace as a lattice weight.

## 6. How far degree 3 reaches

* Up to degree 3: every `inv_one` instance (channels (1,0), (0,1), (2,0), (1,1), (3,0), and the trivial channel through (1,1,1)), `inv_two` for (V,V) and (V,V*), `inv_fuse` on {V,V,V}, and `qdim_balanced` on the trivial channel.
* Degrees 4 and 5: every count vanishes by the triality grading (the centre μ₃ acts by ζ^{degree}). This follows from the grading and needs no new Haar data.
* **First field that does not follow from degree 3: degree 6.**
  * `inv` on V^{⊗6} is 5, the number of standard tableaux of shape (2,2,2).
  * `inv_two` for (adjoint, adjoint) is 1, and `inv_fuse` on {adj, adj, …} needs the 6j recoupling.
  * The Haar projection there is the central idempotent of the (2,2,2) block of H₆. It is not generated by embedded copies of Alt₃: their products also meet the (3,2,1) and (3,3) blocks.
  * `qdim_balanced` for (2,2,2) and for (2,1)+(1,1,1)-type shifts needs s_{λ+(1^3)}(q⁻²,1,q²) = s_λ(q⁻²,1,q²). That holds for Schur polynomials (multiply by x₁x₂x₃ = 1) but is not yet in the library.

## 7. Toward degree 6: the balanced tie holds in every degree (Dec 25, later)

`ColourHaarBalancedAllDegrees.lean` (branch `claude/confinement-haar-degree6-s6-2026-12-25`):
* Raw block weight in Weyl's closed form: [2]_t·W(λ) = t^{l₂+2l₃} G(l₁−l₂+1) G(l₂−l₃+1) G(l₁−l₃+2), with t = q².
* `deg3_sym`, `deg3_hook`, `deg3_alt`: in degree 3 this closed form **is** the library's Jimbo–Markov trace, for all three blocks.
* `weylNum_column`: a column multiplies the raw weight by t³ = q⁶. `balanced_column`: the balanced weight is unchanged by a column. So `qdim_balanced` is consistent in **every** degree, (2,2,2) included, once the closed form is the paper's trace there. That identification in degree ≥ 4 is the Jimbo–Wenzl theorem, cited and not yet derived from the library's trace tower.
* Still open in degree 6: the count inv(V^{⊗6}) = 5 with its (adj, adj) recoupling, and the (2,2,2) central idempotent of H₆ as the Haar projection.
