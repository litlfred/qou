# Kirillov–Ostrik ADE algebras in QOU (Dec 4 2026)

Owner request (Carl, Dec 4 2026 6:46 PM ET): "Pursue Kirillov–Ostrik". Item 7 of the braided-literature
survey (`/mnt/project-files/braided-literature-gaps-2026-12-04/survey.md`); before this PR the paper was
cited in two docs and had 0 Lean.

## Literature (read first)

- Kirillov–Ostrik, *On a q-analogue of the McKay correspondence and the ADE classification of sl̂₂
  conformal field theories*, Adv. Math. 171 (2002) 183–227, arXiv math/0101219 (`kirillov-ostrik2002`).
  Thm. 6.1: connected commutative (étale) algebras in the level-k category are A, D_{2n} (k = 4n−4),
  E₆ (k = 10), E₈ (k = 28); their module categories have the Dynkin graph as fusion graph, Coxeter
  number k + 2. D_odd and E₇ are module categories only (type II).
- Simple-current extensions (Fröhlich–Fuchs–Runkel–Schweigert; Kirillov–Ostrik §5): 1 ⊕ g with g
  invertible is an étale algebra iff g ⊗ g ≅ 1, dim g = 1, θ_g = 1.
- McKay (1980): dimension vectors of Irr(2T, 2O, 2I) are the null vectors of the affine Ẽ₆, Ẽ₇, Ẽ₈
  Cartan matrices.
- Corpus: `docs/audits/2026-12-04-bring-su2-weyl-deformation-duality.md` R11 (A₅ survives q-deformation
  only at q = −1 and, as a module category, at q = e^{πi/30}, E₈ at level 28);
  `QOU/BringsSurface/FibonacciAtRootOfUnity.lean` (Fibonacci at a primitive 5th root);
  `HeckeTemperleyLieb/TLRootOfUnitySMatrixNondegenerate.lean` (S, T at level k);
  PR 11641 `TLSignTwist.lean` (sign twist, odd-level obstruction).

## Results (all Lean sorry-free; no empirical value anywhere)

| # | Statement | Lean | Label |
|---|---|---|---|
| K1 | f_k has quantum dimension [k+1] = 1 at every level; its S-row is (−1)^j times the vacuum row; f_k ⊗ f_k = f_0; θ_j = 1 iff 4(k+2) ∣ j(j+2); θ_k = 1 iff 4 ∣ k. So f_0 ⊕ f_k is the D_{2n} algebra exactly at k ≡ 0 mod 4, and its local modules are the even labels. Over a commutative domain, ζ a primitive 2(k+2)-th root. | `HeckeTemperleyLieb/KirillovOstrikDEven.lean`: `qdim_top`, `sMatrix_top_row`, `fuses_top_top`, `ribbonTwist_eq_one_iff`, `ribbonTwist_top_eq_one_iff` | Derived (algebra structure from the cited simple-current criterion) |
| K2 | Trivial-twist labels: {0,6} at k = 10, {0,10,18,28} at k = 28, {0,16} at k = 16 (no E₇-shaped algebra at the E₇ level). | `KirillovOstrikADE.lean`: `trivialTwist_E6/_E8/_level16` | Derived |
| K3 | The twist test is necessary, not sufficient: at k = 13 the label 10 has trivial twist but L₁₀ ⊗ L₁₀ ∌ L₁₀. KO remove such candidates with the S-matrix (cited). | `trivialTwist_13`, `fusion_13_10_10_10` | Derived (counterexample to the naive filter) |
| K4 | E₈ at level 28: the second local block L₆ ⊕ L₁₂ ⊕ L₁₆ ⊕ L₂₂ has every weight ≡ 2/5, and c = 14/5: Fibonacci (G₂)₁ data. Level 3 has the same Fibonacci weight 2/5 for L₂ and c(3) + 1 = c(28). | `E8_local_twist`, `centralCharge_28`, `confWeight_3_2`, `centralCharge_3_add_one` | Derived (the block list itself is KO, cited) |
| K5 | E₆ at level 10: local blocks with weights ≡ 5/16 and 1/2, c = 5/2 (so(5)₁, Ising type). | `E6_local_twist`, `centralCharge_10` | Derived (block list cited) |
| K6 | Over any commutative ring with q·q⁻¹ = 1: q⁴P_{E₆}(q+q⁻¹) = Φ₂₄(q), q⁶P_{E₇}(q+q⁻¹) = Φ₃₆(q), q⁸P_{E₈}(q+q⁻¹) = Φ₆₀(q); and the Dynkin matrices satisfy P_{E₈}(E₈) = 0, E₇·P_{E₇}(E₇) = 0, (E₆²−1)P_{E₆}(E₆) = 0. So at a root of Φ₆₀, [2]_q is a root of the E₈ characteristic polynomial. | `coxeter_cyclotomic_E6/E7/E8`, `qint2_root_E8`, `E8_adj_annihilated`, … | Derived |
| K8 | S-positivity (KO's modular-invariance step, cited: SZ = ZS with Z ≥ 0 forces (S a)_l ≥ 0). For a = e₀ + e_j the sum factors by sum-to-product into two sines at rational multiples of π, so its sign is combinatorial (`sinSign`, read off m mod 2M). Up to level 120, L₀ ⊕ L_j passes twist + S-positivity iff it is D_{2n} or E₆; every twist-only candidate (k = 13, 18, 19, 22, …) is removed. Numerically the same holds to level 399, also for all multi-label subsets (E₈ the only one). | `KirillovOstrikADE.lean` §5: `pairAlgebraLabels_13`, `pairAlgebraLabels_upto_120` | Derived (combinatorial) |
| K9 | The one archimedean step: `sinSign M m` is the sign of the real sin(πm/M), and `PairPositive k j` ⟺ sin(πn/N) + sin(πn(j+1)/N) ≥ 0 for n = 1..k+1. | `QOU/Transcendental/HeckeTemperleyLieb/KirillovOstrikSPositivityReal.lean`: `kirillovOstrik_archimedean_step` (one theorem: sign bridge + PairPositive ⟺ real sums ≥ 0) | Derived (analytic, inside Transcendental/) |
| K10 | E₈ at level 28 passes S-positivity: the row sum factors as 4 sin(πn/2) cos(3πn/10) cos(πn/6), a product of three combinatorial signs, ≥ 0 for n = 1..29. Each three-label sub-object {0,18,28}, {0,10,28}, {0,10,18} fails, at n = 2, 4, 3, where the E₈ sum vanishes and the dropped term is positive. With pairAlgebraLabels 28 = {28}, the twist + S-positivity list at k = 28 is exactly L₀, D₁₆, E₈. | `QOU/Transcendental/HeckeTemperleyLieb/KirillovOstrikE8PositivityReal.lean`: `e8_level28_positivity` (one theorem) | Derived |
| K11 | **Classification to level 120.** For k ≤ 120 and S a nonempty set of nonzero trivial-twist labels, L₀ ⊕ ⨁_{j∈S} L_j has every S-row sum ≥ 0 iff it is D_{2n} (S = {k}, 4 ∣ k), E₆ (k = 10, S = {6}) or E₈ (k = 28, S = {10,18,28}): exactly KO's list. Candidates with ≥ 2 nonzero labels (51 of them, at k = 28, 40, 58, 64, 68, 76, 82, 88, 100, 103, 108, 112, 118) are refuted by sign certificates: group the sines into singletons and sum-to-product pairs, and exhibit an n where every group sign is ≤ 0 and one is < 0. Such a certificate exists for every candidate to level 399 (checked numerically). | `QOU/BringsSurface/KirillovOstrikHigherLevels.lean`: `higherCerts_valid`, `higherCerts_cover`; `QOU/Transcendental/HeckeTemperleyLieb/KirillovOstrikClassificationReal.lean`: `kirillovOstrik_classification_upto_120` (one theorem) | Derived |
| K7 | McKay: Ẽ d = 2d with d the irrep dimensions of 2T, 2O, 2I; Σd² = 24, 48, 120; Σd = 12, 18, 30 = k + 2. | `mcKay_E6/E7/E8` | Derived |

## Links between unknowns

1. **Bring ↔ E₈ ↔ Fibonacci.** Bring's A₅ double-covers to 2I (K7, `IcosahedralBringIndexTwo`), whose
   McKay graph fixes the level k = 28 (Σd = 30). There the E₈ algebra's local modules carry the
   Fibonacci twist 2/5 (K4), the same twist as the level-3 Fibonacci in `FibonacciAtRootOfUnity`.
   So R11's "A₅ survives only at q = e^{πi/30}" and the "Fibonacci only at a root of unity" verdict
   (#11371) are two faces of one conformal embedding SU(2)₂₈ ⊂ (G₂)₁ (cited, not formalised).
2. **Which A fits in (C, A, τ) at a root of unity.** For the TL/Hecke C at level k, the only
   commutative choices are the list above; K1 settles the D series exactly. This does not change the
   core definition; it constrains candidates if A is ever specialised to a root of unity.
3. **Sign bits.** The simple current has θ_k = e^{2πi k/4} (K1): +1 at k ≡ 0, −1 at k ≡ 2 mod 4. This is the even-level
   counterpart of PR 11641's odd-level obstruction (transparent f_k with dim −1 after the sign twist).

## Not done (open)

- Levels above 120 in Lean (K11 covers k ≤ 120; certificates exist to 399 numerically). An all-k
  argument would need a uniform choice of grouping and n. The existence of Z for an
  étale A (KO / Böckenhauer–Evans) is cited.
- A proof for all k (not just k ≤ 120) of the two-label statement: a number-theoretic argument on
  the sign pattern; not attempted.
- The algebra structures on the E₆, E₈ objects (associativity) and the module-category graphs:
  cited only.
- Nothing is wired into compute; no content block yet (adding one is a paper change: owner card).
