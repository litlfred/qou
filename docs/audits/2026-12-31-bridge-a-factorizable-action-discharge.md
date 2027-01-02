# Audit: Field-by-Field Discharge & Minimal-Leaf Factorization of `BridgeAFactorizableAction`

**Date:** 2026-12-31
**Target:** `QOU.MassTheory.BridgeAAssembly.BridgeAFactorizableAction` (`conj:bridge-a-factorizable-action`)
**Lean Module:** `folio/quantum-observable-universe/lean/QOU/MassTheory/BridgeAFactorizableDischarge.lean`
**Paper Block:** `folio/meqou-standard-model/mass-archimedean-realisation/bridge-a-factorizable-action.{md,ts}`
**Honesty Policy:** `fake_retirements = 0` (`ActionSectorIdentificationLeaf` is intentionally NOT registered as a global `instance`, and `ACCURACY.md` is untouched).

---

## 1. Executive Summary

`BridgeAFactorizableAction` is a 7-field class on `(T : MarkovTrace K A) (q : Kˣ) (Γ : Type*) [Group Γ] (s : ℕ → Γ) (A₂ : Type*) [Ring A₂] [Algebra K A₂]`, paired with two named inputs (`ArtinBraidRelations s` and `LeveltDeligneNormalForm F.twoBody F.scalar q`) in `heckeMonodromy_of_factorizable`.

Previous Bridge A work instantiated `BridgeAFactorizableAction` on the Temperley–Lieb aether colimit `TLInf q` (`BridgeAAetherInstance.aetherFactorizable`), proved `n`-strand braiding locality (`BridgeAHeckeNStrand`, `BridgeACupCapTL`), proved independence of the Hecke relation from the `QuantumObservableUniverse` axioms at `δ = -2` (`BridgeAHeckeIndependence`), and derived the two-strand Kauffman span from `δ² - 4 ∈ nonZeroDivisors R` (`BridgeALoopValue`).

This module closes every algebraic and categorical gap between those pieces, leaving **zero unexamined fields** and isolating the exact remaining open content to **two provably irreducible leaves**:

1. **Exact Universal Equivalence (`bridge_a_factorizable_iff_hecke_monodromy`):** Over any commutative ring `K` with `[2]_q = q + q⁻¹` invertible (`u * δq q = 1`), for any `MarkovTrace K A` and shadow `ε : A →+* B` with `ε(q) = 1`, `HeckeMonodromy T q ε` holds **if and only if** there exists `F : BridgeAFactorizableAction T q BraidInf sInf (K × K)` satisfying `LeveltDeligneNormalForm F.twoBody F.scalar q`.
2. **Single-Leaf Factorization (`ActionSectorIdentificationLeaf`):** All `7/7` fields of `BridgeAFactorizableAction` plus both named inputs (`ArtinBraidRelations`, `LeveltDeligneNormalForm`) discharge cleanly from one minimal algebra homomorphism `towerHom : TLInf q →ₐ[K] A` with `towerHom (gInf q i) = T.g i` (`bridge_a_factorizable_of_action_sector_leaf`, `hecke_monodromy_of_action_sector_leaf`).
3. **Purely Algebraic Chiral-QOU Discharge (`qou_levelt_deligne_normal_form`, `qou_tl_rep_n`, `qou_tl_rep_n_hecke_gen`, `qou_n_strand_hecke_quad`):** On **every** two-strand chiral `QuantumObservableUniverse Q` with free fibre and `Q.loopScalar ^ 2 - 4 ∈ nonZeroDivisors R`:
   - `Q.fundamentalObj` is canonically self-dual (`qou_exact_pairing : ExactPairing V V`),
   - whenever `u * Q.loopScalar = 1`, Cited Input 2 (`LeveltDeligneNormalForm (braidEnd V) xU⁻¹ (xU ^ 2)`) is **proved purely algebraically** inside `End (V ⊗ V)` — completely eliminating `exp` and Deligne (1970) on `V ⊗ V`,
   - for **every `n : ℕ`** (even without `u * Q.loopScalar = 1`!), negated cup-caps `-cupCapNE V n i` define a canonical `R`-algebra homomorphism `qou_tl_rep_n : TLFin R (δq (xU ^ 2)) (n + 1) →ₐ[R] End (V^{⊗(n+2)})` sending `heckeGen (xU ^ 2) ((xU ^ 2)⁻¹) i` **identically** to `(xU : R) • crossE V n i`, discharging the `n`-strand Hecke quadratic on every tensor power `V^{⊗(n+2)}`.
4. **Constructive Irreducibility Certificate (`qou_bridge_a_irreducible_obstructions`):** Certifies in Lean why neither remaining leaf can be dropped without adding an axiom.

---

## 2. Field-by-Field Discharge Ledger

| # | Field / Obligation | On `TLInf q` (`aetherTrace`) | Via `ActionSectorIdentificationLeaf` | On Chiral `QOU` (`δ² - 4` regular, every `n`) | Status |
|---|---|---|---|---|---|
| 1 | `monodromy : Γ →* Aˣ` | `monodromyInf q` (discharged) | `(Units.map L.towerHom) ∘ monodromyInf q` (discharged) | `monodromyN V n : BraidGroup (n+1) →* Aut(V^{⊗(n+2)})` (discharged) | **Discharged** |
| 2 | `pairEmbed : ℕ → (A₂ →ₐ[K] A)` | `pairInf q` (discharged) | `L.towerHom ∘ pairInf q` (discharged) | `localAlg V n i : End(V⊗V) →ₐ End(V^{⊗(n+2)})` (discharged) | **Discharged** |
| 3 | `twoBody : A₂` | `heckeGen q q⁻¹ 0` (discharged) | `heckeGen q q⁻¹ 0` (discharged) | `braidEnd V` (discharged) | **Discharged** |
| 4 | `transport : ℕ → Aˣ` | `1` (discharged) | `1` (discharged) | `1` (discharged) | **Discharged** |
| 5 | `local_factor` | `aetherFactorizable.local_factor` (discharged) | `bridge_a_factorizable_of_action_sector_leaf.local_factor` (discharged) | `crossE_eq_skein` + `localN_eq_localAlg` (discharged) | **Discharged** |
| 6 | `scalar : Kˣ` | `1` (discharged) | `1` (discharged) | `xU⁻¹` where `q_Q = xU²`, `δ = -δq(xU²)` (discharged) | **Discharged** |
| 7 | `tower_gen` | `aetherFactorizable.tower_gen` (discharged) | `L.map_gen` (single leaf) | `qou_tl_rep_n_hecke_gen` intertwines `heckeGen ↔ xU • crossE` (discharged at every finite `n`) | **Factored to Leaf 2** |
| C1 | `ArtinBraidRelations s` | `braidInf_artin` (discharged) | `braidInf_artin` (discharged) | `BraidGroup (n+1)` presentation (discharged) | **Discharged** |
| C2 | `LeveltDeligneNormalForm` | `aether_levelt` (discharged when `u * δq q = 1`) | `action_sector_leaf_levelt` (discharged when `u * δq q = 1`) | `qou_levelt_deligne_normal_form` (discharged purely algebraically when `u * δ = 1`, no `exp`/Deligne 1970!) | **Discharged** |

---

## 3. Exact Minimal Irreducible Leaves (Proved Independent)

1. **Leaf 1 — Scalar Non-Degeneracy (`Q.loopScalar ^ 2 - 4 ∈ nonZeroDivisors R`, plus `u * Q.loopScalar = 1` for the idempotent normal form):**
   - Necessary and sufficient for a regular Hecke crossing (`BridgeALoopValue.heckeCrossing_iff_loopScalar`).
   - Provably independent of `QuantumObservableUniverse + TwoStrandChiral`: `QOU.QFaithfulWitness.qFaithfulQOU` over `ℚ` at `q = 2` satisfies all universe axioms and two-strand chirality, yet has `δ = -2` (`δ² = 4`), admits no `HeckeCrossing`, and admits no `LeveltDeligneNormalForm` (`qou_bridge_a_irreducible_obstructions`).
2. **Leaf 2 — Action-Sector Tower Identification (`ActionSectorIdentificationLeaf T q`):**
   - One algebra homomorphism `towerHom : TLInf q →ₐ[K] A` sending `gInf q i ↦ T.g i`.
   - Provably irreducible from one-body categorical Lagrangian data alone: in `qFaithfulQOU`, the braiding on the action's object `A` is involutive (`β_{A,A}² = 1`) even while `V`'s is not (`braiding_objA_sq`), and commuting one-body insertions force neighbouring braid half-twists to coincide (`BridgeAActionSector.halfTwists_eq_of_adjoin_commuting`).

---

## Literature

- **Artin (1925):** E. Artin, *Theorie der Zöpfe*, Abh. Math. Sem. Univ. Hamburg 4 (1925), 47–72 — presentation of the braid group `B_n` (`ArtinBraidRelations`).
- **Deligne (1970):** P. Deligne, *Équations différentielles à points singuliers réguliers*, Lecture Notes in Mathematics 163, Springer (1970), II.1 & II.5 — analytic logarithmic-pole normal form (`LeveltDeligneNormalForm`), here bypassed algebraically via the cup-cap loop relation (`qou_levelt_deligne_normal_form`).
- **Drinfeld (1990):** V. G. Drinfeld, *Quasi-Hopf algebras*, Leningrad Math. J. 1 (1990), 1419–1457 — factorizable KZ monodromy and braided monoidal categories.
- **Jones (1983, 1987):** V. F. R. Jones, *Index for subfactors*, Invent. Math. 72 (1983), 1–25; *Hecke algebra representations of braid groups and link polynomials*, Ann. of Math. 126 (1987), 335–388 — Temperley–Lieb / Hecke tower and Ocneanu Markov traces.
- **Kassel (1995):** C. Kassel, *Quantum Groups*, Graduate Texts in Mathematics 155, Springer (1995), Ch. XIII — braided monoidal categories and braid-group representations on tensor powers.
- **Kauffman (1987):** L. H. Kauffman, *State models and the Jones polynomial*, Topology 26 (1987), 395–407 — Kauffman skein `β = x · 1 + x⁻¹ E` and loop value `δ = -(x² + x⁻²)`.
- **Kohno (1987):** T. Kohno, *Monodromy representations of braid groups and Yang–Baxter equations*, Ann. Inst. Fourier 37 (1987), 139–160 — model factorizable local system whose monodromy factors through the Hecke algebra.
- **Prior QOU Audits:** `docs/audits/2026-12-07-bridge-a-one-postulate.md`, `docs/audits/2026-12-08-bridge-a-p1-from-aether.md`, `docs/audits/2026-12-23-bridge-a-locality-and-independence.md`.
