# Audit & Formalization Report — `qou-5zl1` (Atomic Braid Trace Factorization) & `qou-qvpl` (Framed-Braid Ribbon Twist, $\mathbb{Z}_6$ Spectrum, & Geng–Marshak Hypercharge Uniqueness)

## 1. Bean `qou-5zl1` — `QOU/Molecular/AtomicBraidTraceFactorization.lean` (`0 sorry`, `0 Real.*`, `[CommRing K]`)

### Scope Extension Over `QOU.Mass.AtomTraceFactorisation`
`QOU.Mass.AtomTraceFactorisation` proved trace factorization only for equal-stride 3-strand nuclear chains (`cabledOffset = 3k`) with **monic** bond letters `g_{3k+2} + d_k` (`c_k = 1`) and two nucleon species (`P_p^Z P_n^N`, zero cabled electron blocks).

`QOU.Molecular.AtomicBraidTraceFactorization` generalizes all three axes purely over `[CommRing K]`:
1. **Variable-width cabled blocks (`cabledOffset`, `bridgeIdx`, `tr_cabledBlockProd_words`):**
   Allocates block `k` `numGen k + 1` strands (`[off_k, off_k + numGen k]`) separated by unique bridge generators `bridgeIdx numGen k = off_k + numGen k` (recovering `3k` and `3k+2` at `numGen ≡ 2` via `cabledOffset_const_two`), proves `wordVal_mem_avoiding_bridge` across **all** bridge indices `m : ℕ`, and establishes variable-width disjoint-block multiplicativity + offset erasure.
2. **Arbitrary spanning-tree two-parameter affine bonds (`TreeBondExpr`, `tr_treeBondExpr`):**
   Proves by contextual induction (`tr_mul_eval_mul`) via `MarkovBondLetter.tr_bond_letter` that any binary/spanning tree joining subtrees across duplicate-free bridge generators `c_k • g_{i_k} + d_k • 1` factors as $\prod (c_k z + d_k) \cdot \mathrm{tr}_z(\mathrm{freeEval}\;e)$.
3. **Three-species closed form (`tr_cabledAtomTree`, `tr_cabledAtomTree_colimit`):**
   $$\mathrm{tr}_z(W_{\mathrm{atom}}) \;=\; \left(\prod_{(c_k, d_k) \in \mathrm{bonds}} (c_k z + d_k)\right) \cdot P_p(z)^Z \cdot P_n(z)^N \cdot P_e(z)^E$$
   with `Z + N + E = M` (`speciesCount_sum_eq`), concrete Schur–Weyl `HeckeLim` instantiation (`tr_cabledAtomTree_colimit`), `z = 0` specialization + bare-bond vanishing (`tr_cabledAtomTree_of_z_eq_zero`, `tr_cabledAtomTree_eq_zero_of_bare_bond`), and `[CommRing K]` Convention-D cleared-denominator identity (`tr_cabledAtomTree_conventionD_cleared`).

---

## 2. Bean `qou-qvpl` — `QOU/StandardModel/FramedBraidRibbonTwistHypercharge.lean` (`0 sorry`, `0 Real.*`)

1. **Framed 3-Strand Braid Călugăreanu Self-Linking (`§1`):**
   Formalizes `framedBar` (`(w, τ) ↦ (mirrorWord w, -τ)`) and `calugareanuSelfLinking x = x.word.writhe + totalTwist x` on `FramedBraidWord n`, proving semidirect additivity (`calugareanuSelfLinking_mul`), Markov-I framing-slide invariance (`calugareanuSelfLinking_framingSlide`), mirror negation (`calugareanuSelfLinking_bar`), and complete independence of `totalTwist` from `writhe` (`writhe_and_totalTwist_independent`).
2. **Open Item C Closed (`§2` — `(⅓ℤ)/2ℤ ≅ ZMod 6` & `addOrderOf = 6`):**
   Proves `doublet_twist_gap_iff_three` (`T_up - T_dn = 3`), `thirdInt_mem_twoZ_iff_six_dvd` (`k/3 ∈ 2ℤ ↔ 6 ∣ k`), exact orders `addOrderOf = 6, 6, 3, 2, 1` (`z6Hypercharge_orders`), and `AddSubgroup.zmultiples (z6Hypercharge .uL) = ⊤` (`firstGen_generates_ZMod6`).
3. **Open Item A Without Coulomb Fitting (`§3` — Geng–Marshak 1989 over `[CommRing R] [IsDomain R] [CharZero R]`):**
   Proves `gmCubic_factor_commRing` (`-18 y_Q (y_u - 4 y_Q)(y_u + 2 y_Q)`), `geng_marshak_uniqueness_domain` (`GMChiralSMBranch ∨ GMVectorlikeBranch` with **zero `[Field]` assumption**), and `chiral_twist_excludes_vectorlike_and_derives_gmn` (showing `3 y_e = T(e_R) = -3` excludes the vectorlike branch and uniquely forces `(6 y_Q, 6 y_u, 6 y_d, 6 y_L, 6 y_e) = (1, 4, -2, -3, -6)`, deriving `6 Y(s) = 2 T(s) - 3(2 I_3(s))` and Gell-Mann–Nishijima `3(2 I_3(s)) + 6 Y(s) = 2 T(s)` across all 8 chiral states without fitting to Coulomb charge, while preserving Rule-13a openness of deriving the multiplet representation content and chiral anomaly cancellation from raw braid axioms).
4. **Open Item B Complement (`§4`):**
   Proves `quarkSurvivor_not_even_spinFraming` (characteristic spin$^c$ vs even spin framings) and `hirzebruchDefect_eq_neg_twist_iff_sig_zero` (`3σ - T = -T ↔ σ = 0`).
