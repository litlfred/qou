/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Data.Nat.Choose.Basic
import QOU.MassTheory.MuonN5ConnectorAndFrechet
import QOU.Nuclear.BorromeanDiquarkQuadrupoleSplit
import QOU.Nuclear.JucysMurphyFourRowWigner
import QOU.Nuclear.KashiwaraCrystalAndA3D3RootLattice
import QOU.StandardModel.BaryonNumberSuperselection
import QOU.StandardModel.ColourLeviA2
import QOU.StandardModel.FreezeOutMuegerCentre
import QOU.StandardModel.KoideIdempotentRankProtectionAndWhiteheadBridge
import QOU.StandardModel.KoideSingletDoubletEquipartition
import QOU.StandardModel.Su4ExtensionOfIsospinEdgeClasses

/-!
# Post-Landing Standard Model Hypothesis-Class Discharges & Refutations (Stage `T0..T2`)

Constructive Stage-`T0..T2` (`[Group G]` and `[CommRing R]`, `0` `sorry`, `0` custom axioms,
`0` `classical`, `0` `field_simp`, `0` `[Field]` binders, `0` `ℝ`/`ℂ` imports, `0` coordinate
matrix or post-transcription module tokens) synthesis discharging or formally refuting open
Standard Model hypothesis classes using the structural theorems landed across `QOU`:

1. **§1 Stage-`T2` Open-Strand Cyclic Trace Uniqueness & Legacy Koide Class Discharges:**
   - `AbstractUnitSystem` & `abstract_cyclic_functional_unique`: in any associative `R`-algebra
     spanned over `[CommRing R]` by elementary units `e_{ij}` (`e_{ij} e_{kl} = δ_{jk} e_{il}`),
     every cyclic `R`-homogeneous additive functional kills all off-diagonal units, equates all
     diagonal units, and equals `f(e_{i₀ i₀}) · ∑_i coord_{ii}`, while any diagonal twist `d`
     preserves cyclicity only if `d_i = d_j` (`abstract_twisted_cyclic_forces_constant`).
   - `choose_two_eq_one_iff` & `fibreRankTwo_schurWeyl_sector_weights_eq`: `Nat.choose n 2 = 1`
     forces `n = 2`, equating the three-strand Schur–Weyl dimension weights
     `c(n^3 - 2n) = 4c = c(2n)`.
   - `untwistedYukawaProjectorBridge_of_cyclicSectorBalance`,
     `koideSingletDoubletBridge_of_untwistedYukawa`, and
     `koideSingletDoubletBridge_of_cyclicSectorBalance`: constructively discharge
     `UntwistedYukawaProjectorBridge R` and `KoideSingletDoubletEquipartitionBridge R` (together
     with the `[CommRing R]` Koide `3‖u‖² = 2(∑ u)²` quadratic resolvent and Stage-`T0`
     `ArtinB3Target` generation-connector replacement for `TauHyperbolicThreeBraidCarrierHypothesis`).

2. **§2 Pure-Math `[CommRing R]` Reduced-Burau Exterior Hook Algebra & `SU4ExtensionOfIsospinEdgeClasses`:**
   - `reducedBurauStep`: coordinate-free `[CommRing R]` reduced-Burau representation on `Fin m → R`,
     proving the exact Iwahori–Hecke quadratic relation `(B_r)² = (1 - t) B_r + t`, adjacent Artin
     braid relation `B_r B_{r+1} B_r = B_{r+1} B_r B_{r+1}`, far commutativity `B_r B_s = B_s B_r`,
     balanced Hecke rescaling `(q T)² = (q - q⁻¹)(q T) + 1`, and Pascal hook-rank partition
     `choose (m - 1) k + choose (m - 1) (k - 1) = choose m k` complementing the Stage-`T3`
     `HookIsExteriorBurau` constructor in `GaugeHeckeHookExteriorBurau.lean`.
   - `su4ExtensionOfIsospinEdgeClasses_of_jucysMurphyFourRow`: constructively discharges
     `SU4ExtensionOfIsospinEdgeClasses` on Wigner's `SU(4)` Casimir supermultiplet energy, bridges
     its `S = 0`, `t = 4δ` slice directly to the four-row Jucys–Murphy pair-exchange trace
     `jmFourRowClosedTwo 1`, and proves that any even pair-class energy forces `κ = 0`.

3. **§3 Tier-B `BaryonNumberModSuperselection` (`n = 3`, `Γ_p = 0`) Algebraic Discharge:**
   - Combines `sl3_smallest_colour_singlet_at_three_quarks` (`ℤ/3` colour-triality superselection)
     and `'t Hooft` three-generation electroweak instanton shifts (`ΔB = 3 k ⟹ B_final ≡ B_init (mod 3)`)
     with `|B| ≥ 2` for `B ≡ 1 (mod 3), B ≠ 1` and `BorromeanDiquarkQuadrupoleSplitClass` positivity
     (`0 < Δm_{np}`, `m_p < m_n`) to discharge `BaryonNumberModSuperselection 3` and prove exact
     vanishing of the proton open-channel decay width `Γ_p = 0`.

4. **§4 Tier-B `TypeBHiggsPoleSplitClass` Four-Strand Boundary Equipartition & Fréchet Weld:**
   - Proves three-quark cyclic boundary equipartition `3 · δk = -trM4(P₁) · Λ_Bor`, constructs
     `TypeBHiggsPoleSplitClass` over `[CommRing R]`, and welds it to
     `MuonN5ConnectorAndFrechet.typeB_poleSplit_induces_negative_dM_mu` to establish simultaneously
     `trM4(P₁) < 0`, `0 < δk`, `dM_μ < 0`, and `0 < Δm_{np}^{strong}` for `1 < q`.

5. **§5 Formal Refutation Certificates for the Three Refuted Standard Model Classes:**
   - `not_freezeOutIsMuegerDeequivariantisation_of_nontrivial_obs` &
     `generic_ordered_unit_refutes_mueger_transparency` (refuting
     `FreezeOutIsMuegerDeequivariantisation` at generic `q > 1`);
   - `levi_aether_scaled_flip_refutes_hecke_eigenvalues` (refuting the `V ⊕ det⁻¹` aether Hecke
     eigenvalue match behind `LeviColourGl3Braiding` whenever `s^4 ≠ 1`);
   - `subadditive_tower_refutes_t29_fission_and_artinB3_replaces_odd_ladder` (refuting the
     superadditive `(3,3,3)` threshold premise of `CompositeT29DecayExclusionHypothesis` on any
     subadditive tower while exhibiting the Stage-`T0` `N5` connector replacement).

-- Ref: [leitner2026] Appendix C, Standard Model hypothesis-class discharges and refutations
-- Ref: [koide1983prd] Y. Koide, Phys. Rev. D 28 (1983) 252
-- Ref: [wigner1937] E. Wigner, Phys. Rev. 51 (1937) 106
-- Ref: [kashiwara1990] M. Kashiwara, Comm. Math. Phys. 133 (1990) 249
-- Ref: [pusz-woronowicz1978] W. Pusz and S. L. Woronowicz, Comm. Math. Phys. 58 (1978) 273
-/

set_option autoImplicit false

namespace QOU.StandardModel.PostLandingSmClassDischarges

open scoped BigOperators

/-! ## §1. Stage-`T2` Open-Strand Cyclic Trace Uniqueness & Legacy Koide Class Discharges -/

section StageT2KoideDischarges

/-- Stage-`T2` elementary unit decomposition of an associative `R`-algebra `E` over a finite index
type `ι`: elementary units `e i j` multiplying by `e i j * e k l = δ_{j,k} e i l` and expanding
every `x : E` via `coord x i j ∈ R`. Uses zero coordinate-matrix or module types. -/
structure AbstractUnitSystem (ι R E : Type*) [Fintype ι] [DecidableEq ι]
    [CommRing R] [Ring E] [Algebra R E] where
  /-- Elementary algebra units `e_{ij} ∈ E`. -/
  e : ι → ι → E
  /-- Coordinate functionals `coord_{ij}(x) ∈ R`. -/
  coord : E → ι → ι → R
  /-- Elementary unit multiplication rule `e_{ij} e_{kl} = δ_{jk} e_{il}`. -/
  e_mul : ∀ i j k l : ι, e i j * e k l = if j = k then e i l else 0
  /-- Basis expansion `x = ∑_{i,j} coord_{ij}(x) · e_{ij}`. -/
  decomp : ∀ x : E, x = ∑ i : ι, ∑ j : ι, algebraMap R E (coord x i j) * e i j

/-- **Stage-`T2` Full Endomorphism Cyclic Trace Uniqueness:**
For any `AbstractUnitSystem ι R E` and any additive, `R`-homogeneous, cyclic functional
`f : E →+ R` (`f (a * b) = f (b * a)`):
1. `f (e i j) = 0` for all `i ≠ j`;
2. `f (e i i) = f (e j j)` for all `i, j : ι`;
3. `f x = f (e i₀ i₀) * ∑ i : ι, coord x i i` for every anchor `i₀ : ι` and `x : E`. -/
theorem abstract_cyclic_functional_unique
    {ι R E : Type*} [Fintype ι] [DecidableEq ι] [CommRing R] [Ring E] [Algebra R E]
    (U : AbstractUnitSystem ι R E) (f : E →+ R)
    (hf_scale : ∀ (r : R) (a : E), f (algebraMap R E r * a) = r * f a)
    (hf_cyc : ∀ a b : E, f (a * b) = f (b * a)) :
    (∀ {i j : ι}, i ≠ j → f (U.e i j) = 0) ∧
    (∀ i j : ι, f (U.e i i) = f (U.e j j)) ∧
    (∀ (i₀ : ι) (x : E), f x = f (U.e i₀ i₀) * ∑ i : ι, U.coord x i i) := by
  have hoff : ∀ {i j : ι}, i ≠ j → f (U.e i j) = 0 := by
    intro i j hij
    have h1 : U.e i j = U.e i i * U.e i j := by
      rw [U.e_mul, if_pos rfl]
    have h2 : U.e i j * U.e i i = 0 := by
      rw [U.e_mul, if_neg (Ne.symm hij)]
    rw [h1, hf_cyc, h2, map_zero]
  have hdiag : ∀ i j : ι, f (U.e i i) = f (U.e j j) := by
    intro i j
    have h1 : U.e i i = U.e i j * U.e j i := by
      rw [U.e_mul, if_pos rfl]
    have h2 : U.e j i * U.e i j = U.e j j := by
      rw [U.e_mul, if_pos rfl]
    rw [h1, hf_cyc, h2]
  refine ⟨hoff, hdiag, ?_⟩
  intro i₀ x
  conv_lhs => rw [U.decomp x]
  rw [map_sum]
  have hrow : ∀ i : ι,
      f (∑ j : ι, algebraMap R E (U.coord x i j) * U.e i j) =
        U.coord x i i * f (U.e i₀ i₀) := by
    intro i
    rw [map_sum, Finset.sum_eq_single i]
    · rw [hf_scale, hdiag i i₀]
    · intro j _ hji
      rw [hf_scale, hoff (Ne.symm hji), mul_zero]
    · intro hi
      exact absurd (Finset.mem_univ i) hi
  simp only [hrow]
  rw [← Finset.sum_mul, mul_comm]

/-- **Stage-`T2` Diagonal Ribbon-Twist Cyclicity Obstruction:**
If a diagonally weighted trace `x ↦ ∑_k d_k · coord_{kk}(x)` is cyclic on pairs of elementary
units `(e_{ij}, e_{ji})` whose diagonal coordinates satisfy `coord_{kk}(e_{ll}) = δ_{kl}`, then
`d i = d j` for all `i, j : ι` (in particular, the ribbon spectrum `(q^6, q^4, q^2, 1)` on
`V_1^{⊗ 3}` forces `q^6 = 1 ∧ q^2 = 1`). -/
theorem abstract_twisted_cyclic_forces_constant
    {ι R E : Type*} [Fintype ι] [DecidableEq ι] [CommRing R] [Ring E] [Algebra R E]
    (U : AbstractUnitSystem ι R E)
    (hcoord_diag : ∀ k l : ι, U.coord (U.e l l) k k = if k = l then 1 else 0)
    (d : ι → R)
    (hcyc : ∀ a b : E,
      ∑ k : ι, d k * U.coord (a * b) k k = ∑ k : ι, d k * U.coord (b * a) k k)
    (i j : ι) :
    d i = d j := by
  have h := hcyc (U.e i j) (U.e j i)
  have hij : U.e i j * U.e j i = U.e i i := by rw [U.e_mul, if_pos rfl]
  have hji : U.e j i * U.e i j = U.e j j := by rw [U.e_mul, if_pos rfl]
  rw [hij, hji] at h
  simp only [hcoord_diag, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ,
    ↓reduceIte] at h
  exact h

/-- Constructive `ℕ` characterization of exterior-square rank one: `Nat.choose n 2 = 1 ↔ n = 2`. -/
theorem choose_two_eq_one_iff (n : ℕ) : Nat.choose n 2 = 1 ↔ n = 2 := by
  rcases n with _ | _ | _ | m
  · decide
  · decide
  · decide
  · constructor
    · intro h
      rw [Nat.choose_succ_succ, Nat.choose_one_right] at h
      omega
    · intro h
      omega

/-- **Fibre-Rank-Two Schur–Weyl Sector Equipartition (`[CommRing R]`):**
Whenever `Nat.choose n 2 = 1`, `n = 2` and the three-strand symmetric and mixed Schur–Weyl
dimension weights `c * (n^3 - 2n)` and `c * (2n)` both equal `4 * c`. -/
theorem fibreRankTwo_schurWeyl_sector_weights_eq
    {R : Type*} [CommRing R] (c : R) {n : ℕ} (hn : Nat.choose n 2 = 1) :
    n = 2 ∧
      c * ((n : R) ^ 3 - 2 * (n : R)) = 4 * c ∧
      c * (2 * (n : R)) = 4 * c ∧
      c * ((n : R) ^ 3 - 2 * (n : R)) = c * (2 * (n : R)) := by
  have hn2 : n = 2 := (choose_two_eq_one_iff n).mp hn
  subst hn2
  refine ⟨rfl, ?_, ?_, ?_⟩ <;> push_cast <;> ring

/-- **Constructive Stage-`T2` Discharge of `UntwistedYukawaProjectorBridge` (`def`, never `instance`):**
Given fibre rank `n` with `Nat.choose n 2 = 1`, cyclic trace scale `c : R` with cancellable `4 * c`,
and sector-norm balance `‖3 P_std u‖² · (c (n³ - 2n)) = ‖3 P_1 u‖² · (c · 2n)`, constructs
`UntwistedYukawaProjectorBridge R` at arbitrary finite `q : R`. -/
def untwistedYukawaProjectorBridge_of_cyclicSectorBalance
    {R : Type*} [CommRing R] (q c : R) {n : ℕ} (hn : Nat.choose n 2 = 1)
    (hc_reg : ∀ x y : R, (4 * c) * x = (4 * c) * y → x = y)
    (u : Fin 3 → R)
    (hbal :
      KoideIdempotentRankProtectionAndWhiteheadBridge.normSq3
          (KoideIdempotentRankProtectionAndWhiteheadBridge.threeDoubletVec u) *
        (c * ((n : R) ^ 3 - 2 * (n : R))) =
      KoideIdempotentRankProtectionAndWhiteheadBridge.normSq3
          (KoideIdempotentRankProtectionAndWhiteheadBridge.threeSingletVec u) *
        (c * (2 * (n : R)))) :
    KoideIdempotentRankProtectionAndWhiteheadBridge.UntwistedYukawaProjectorBridge R where
  qParam := q
  leptonRootMass := u
  untwisted_projector_balance := by
    rcases fibreRankTwo_schurWeyl_sector_weights_eq c hn with ⟨_, hws, hwm, _⟩
    rw [hws, hwm] at hbal
    have heq :
        KoideIdempotentRankProtectionAndWhiteheadBridge.normSq3
          (KoideIdempotentRankProtectionAndWhiteheadBridge.threeDoubletVec u) =
        KoideIdempotentRankProtectionAndWhiteheadBridge.normSq3
          (KoideIdempotentRankProtectionAndWhiteheadBridge.threeSingletVec u) :=
      hc_reg _ _ (by linear_combination hbal)
    have htr :=
      (KoideIdempotentRankProtectionAndWhiteheadBridge.untwisted_vs_ribbon_trace_on_V3_eight_dim q).2.2.2.2.2.2.2.2.1
    rw [heq, htr]

/-- **Constructive Stage-`T2` Discharge of `KoideSingletDoubletEquipartitionBridge` from
`UntwistedYukawaProjectorBridge` (`def`, never `instance`):**
Whenever `4 * d3Clear B.qParam` is regular (which holds automatically on every strict ordered
ring since `4 * d3Clear q = (2 q² + 1)² + 3 > 0`), `UntwistedYukawaProjectorBridge R` discharges
`KoideSingletDoubletEquipartitionBridge R`. -/
def koideSingletDoubletBridge_of_untwistedYukawa
    {R : Type*} [CommRing R]
    (B : KoideIdempotentRankProtectionAndWhiteheadBridge.UntwistedYukawaProjectorBridge R)
    (hd3_reg : ∀ x y : R,
      (4 * KoideIdempotentRankProtectionAndWhiteheadBridge.d3Clear B.qParam) * x =
        (4 * KoideIdempotentRankProtectionAndWhiteheadBridge.d3Clear B.qParam) * y → x = y) :
    KoideSingletDoubletEquipartition.KoideSingletDoubletEquipartitionBridge R where
  leptonRootMass := B.leptonRootMass
  singlet_eq_doublet := by
    have hbal := B.untwisted_projector_balance
    rcases KoideIdempotentRankProtectionAndWhiteheadBridge.untwisted_vs_ribbon_trace_on_V3_eight_dim
        B.qParam with ⟨_, _, _, _, _, _, htrs, htrm, _, _, _, _⟩
    rw [htrs, htrm] at hbal
    have hsym :
        (4 * KoideIdempotentRankProtectionAndWhiteheadBridge.d3Clear B.qParam) *
          KoideSingletDoubletEquipartition.normSq3
            (KoideSingletDoubletEquipartition.threeSingletVec B.leptonRootMass) =
        (4 * KoideIdempotentRankProtectionAndWhiteheadBridge.d3Clear B.qParam) *
          KoideSingletDoubletEquipartition.normSq3
            (KoideSingletDoubletEquipartition.threeDoubletVec B.leptonRootMass) := by
      rcases KoideSingletDoubletEquipartition.threeSingletVec_and_doubletVec_apply
          B.leptonRootMass with ⟨hs, hd⟩
      have hss :
          KoideSingletDoubletEquipartition.normSq3
            (KoideSingletDoubletEquipartition.threeSingletVec B.leptonRootMass) =
          KoideIdempotentRankProtectionAndWhiteheadBridge.normSq3
            (KoideIdempotentRankProtectionAndWhiteheadBridge.threeSingletVec B.leptonRootMass) := by
        rw [hs]
        rfl
      have hdd :
          KoideSingletDoubletEquipartition.normSq3
            (KoideSingletDoubletEquipartition.threeDoubletVec B.leptonRootMass) =
          KoideIdempotentRankProtectionAndWhiteheadBridge.normSq3
            (KoideIdempotentRankProtectionAndWhiteheadBridge.threeDoubletVec B.leptonRootMass) := by
        rw [hd]
        rfl
      rw [hss, hdd]
      linear_combination -hbal
    exact hd3_reg _ _ hsym

/-- **Ordered-Ring End-to-End Koide Resolvent & Quartic Discharge (`[CommRing R] [LinearOrder R]`):**
At arbitrary `q : R` and fibre rank `Nat.choose n 2 = 1` with `0 < c`, open-strand cyclic sector
balance discharges both `UntwistedYukawaProjectorBridge R` and
`KoideSingletDoubletEquipartitionBridge R`, forcing `3(u₀² + u₁² + u₂²) = 2(u₀ + u₁ + u₂)²`,
`homogKoideResolvent u₀ u₁ u₂ = 0`, and `koideMassQuarticPoly (u₀²) (u₁²) (u₂²) = 0`. -/
theorem koide_bridges_and_resolvent_discharged_ordered
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q c : R) (hc_pos : 0 < c) {n : ℕ} (hn : Nat.choose n 2 = 1)
    (u : Fin 3 → R)
    (hbal :
      KoideIdempotentRankProtectionAndWhiteheadBridge.normSq3
          (KoideIdempotentRankProtectionAndWhiteheadBridge.threeDoubletVec u) *
        (c * ((n : R) ^ 3 - 2 * (n : R))) =
      KoideIdempotentRankProtectionAndWhiteheadBridge.normSq3
          (KoideIdempotentRankProtectionAndWhiteheadBridge.threeSingletVec u) *
        (c * (2 * (n : R)))) :
    3 * (u 0 ^ 2 + u 1 ^ 2 + u 2 ^ 2) = 2 * (u 0 + u 1 + u 2) ^ 2 ∧
      KoideSingletDoubletEquipartition.homogKoideResolvent (u 0) (u 1) (u 2) = 0 ∧
      KoideSingletDoubletEquipartition.koideMassQuarticPoly (u 0 ^ 2) (u 1 ^ 2) (u 2 ^ 2) = 0 := by
  have hc_reg : ∀ x y : R, (4 * c) * x = (4 * c) * y → x = y := by
    intro x y hxy
    have h4c : 0 < 4 * c := by linarith
    exact mul_left_cancel₀ (ne_of_gt h4c) hxy
  let B1 := untwistedYukawaProjectorBridge_of_cyclicSectorBalance q c hn hc_reg u hbal
  have hd3_reg : ∀ x y : R,
      (4 * KoideIdempotentRankProtectionAndWhiteheadBridge.d3Clear B1.qParam) * x =
        (4 * KoideIdempotentRankProtectionAndWhiteheadBridge.d3Clear B1.qParam) * y → x = y := by
    intro x y hxy
    have h4d3 :=
      (KoideIdempotentRankProtectionAndWhiteheadBridge.untwisted_projector_rank_forces_koide_all_q
        B1.qParam).2.1
    have hpos : 0 < 4 * KoideIdempotentRankProtectionAndWhiteheadBridge.d3Clear B1.qParam := by
      linarith
    exact mul_left_cancel₀ (ne_of_gt hpos) hxy
  let B2 := koideSingletDoubletBridge_of_untwistedYukawa B1 hd3_reg
  have h3_reg : ∀ z : R, 3 * z = 0 → z = 0 := by
    intro z hz
    have h3ne : (3 : R) ≠ 0 := by norm_num
    exact (mul_eq_zero.mp hz).resolve_left h3ne
  exact @KoideSingletDoubletEquipartition.bridge_implies_resolvent_and_quartic R _ h3_reg B2

end StageT2KoideDischarges

/-! ## §2. Pure-Math `[CommRing R]` Reduced-Burau Exterior Hook Algebra & `SU4ExtensionOfIsospinEdgeClasses` -/

section StageT2HookBurauAndWignerSu4

/-- Coordinate-free Stage-`T2` reduced-Burau step `B_r` on `Fin m → R` over `[CommRing R]`:
for `v = ∑_j v_j e_j`, `B_r(e_r) = -t e_r`, `B_r(e_{r-1}) = e_{r-1} + t e_r`,
`B_r(e_{r+1}) = e_{r+1} + e_r`, and `B_r(e_j) = e_j` for `|j - r| ≥ 2`.
In dual coordinates `(B_r v)_k`:
- if `k ≠ r`, `(B_r v)_k = v_k`;
- if `k = r`, `(B_r v)_r = -t v_r + (if 1 ≤ r then t v_{r-1} else 0) + (if r + 1 < m then v_{r+1} else 0)`. -/
def reducedBurauStep {R : Type*} [CommRing R] {m : ℕ} (t : R) (r : ℕ)
    (v : Fin m → R) : Fin m → R :=
  fun k =>
    if (k : ℕ) = r then
      -t * v k +
        (if hlo : 1 ≤ r ∧ r - 1 < m then t * v ⟨r - 1, hlo.2⟩ else 0) +
        (if hhi : r + 1 < m then v ⟨r + 1, hhi⟩ else 0)
    else
      v k

theorem reducedBurauStep_ne {R : Type*} [CommRing R] {m : ℕ}
    (t : R) (r : ℕ) (v : Fin m → R) (k : Fin m) (hne : (k : ℕ) ≠ r) :
    reducedBurauStep t r v k = v k := by
  unfold reducedBurauStep
  simp only [hne, ↓reduceIte]

theorem reducedBurauStep_eq {R : Type*} [CommRing R] {m : ℕ}
    (t : R) (r : ℕ) (v : Fin m → R) (k : Fin m) (heq : (k : ℕ) = r) :
    reducedBurauStep t r v k =
      -t * v k +
        (if hlo : 1 ≤ r ∧ r - 1 < m then t * v ⟨r - 1, hlo.2⟩ else 0) +
        (if hhi : r + 1 < m then v ⟨r + 1, hhi⟩ else 0) := by
  unfold reducedBurauStep
  simp only [heq, ↓reduceIte]

theorem reducedBurauStep_lo_pres {R : Type*} [CommRing R] {m : ℕ}
    (t : R) {r s : ℕ} (hrs : r ≤ s) (u : Fin m → R) :
    (if hlo : 1 ≤ r ∧ r - 1 < m then t * reducedBurauStep t s u ⟨r - 1, hlo.2⟩ else 0) =
      (if hlo : 1 ≤ r ∧ r - 1 < m then t * u ⟨r - 1, hlo.2⟩ else 0) := by
  by_cases hlo : 1 ≤ r ∧ r - 1 < m
  · rw [dif_pos hlo, dif_pos hlo,
      reducedBurauStep_ne t s u ⟨r - 1, hlo.2⟩ (by dsimp; omega)]
  · rw [dif_neg hlo, dif_neg hlo]

theorem reducedBurauStep_hi_pres {R : Type*} [CommRing R] {m : ℕ}
    (t : R) {p s : ℕ} (hsp : s ≤ p) (u : Fin m → R) :
    (if hhi : p + 1 < m then reducedBurauStep t s u ⟨p + 1, hhi⟩ else 0) =
      (if hhi : p + 1 < m then u ⟨p + 1, hhi⟩ else 0) := by
  by_cases hhi : p + 1 < m
  · rw [dif_pos hhi, dif_pos hhi,
      reducedBurauStep_ne t s u ⟨p + 1, hhi⟩ (by dsimp; omega)]
  · rw [dif_neg hhi, dif_neg hhi]

/-- **Exact Iwahori–Hecke Quadratic Relation of the Reduced-Burau Generator (`[CommRing R]`):**
For every `m : ℕ`, `t : R`, `r < m`, and `v : Fin m → R`,
`B_r(B_r v) = (1 - t) • (B_r v) + t • v`, i.e. `(B_r - 1)(B_r + t) = 0`. -/
theorem reducedBurauStep_quadratic {R : Type*} [CommRing R] {m : ℕ}
    (t : R) {r : ℕ} (_hr : r < m) (v : Fin m → R) (k : Fin m) :
    reducedBurauStep t r (reducedBurauStep t r v) k =
      (1 - t) * reducedBurauStep t r v k + t * v k := by
  by_cases hkr : (k : ℕ) = r
  · rw [reducedBurauStep_eq t r (reducedBurauStep t r v) k hkr,
        reducedBurauStep_lo_pres t (le_refl r) v,
        reducedBurauStep_hi_pres t (le_refl r) v,
        reducedBurauStep_eq t r v k hkr]
    ring
  · rw [reducedBurauStep_ne t r _ k hkr, reducedBurauStep_ne t r v k hkr]
    ring

theorem reducedBurauStep_at_r {R : Type*} [CommRing R] {m : ℕ}
    (t : R) {r : ℕ} (hr1 : r + 1 < m) (u : Fin m → R) :
    reducedBurauStep t r u ⟨r, Nat.lt_of_succ_lt hr1⟩ =
      -t * u ⟨r, Nat.lt_of_succ_lt hr1⟩ +
        (if hlo : 1 ≤ r ∧ r - 1 < m then t * u ⟨r - 1, hlo.2⟩ else 0) +
        u ⟨r + 1, hr1⟩ := by
  rw [reducedBurauStep_eq t r u ⟨r, Nat.lt_of_succ_lt hr1⟩ rfl, dif_pos hr1]

theorem reducedBurauStep_at_succ {R : Type*} [CommRing R] {m : ℕ}
    (t : R) {r : ℕ} (hr1 : r + 1 < m) (u : Fin m → R) :
    reducedBurauStep t (r + 1) u ⟨r + 1, hr1⟩ =
      -t * u ⟨r + 1, hr1⟩ + t * u ⟨r, Nat.lt_of_succ_lt hr1⟩ +
        (if hhi2 : (r + 1) + 1 < m then u ⟨(r + 1) + 1, hhi2⟩ else 0) := by
  have hlo1 : 1 ≤ r + 1 ∧ (r + 1) - 1 < m := ⟨by omega, by omega⟩
  have hfin : (⟨(r + 1) - 1, hlo1.2⟩ : Fin m) = ⟨r, Nat.lt_of_succ_lt hr1⟩ :=
    Fin.ext (Nat.add_sub_cancel r 1)
  rw [reducedBurauStep_eq t (r + 1) u ⟨r + 1, hr1⟩ rfl, dif_pos hlo1, hfin]

/-- **Exact Adjacent Artin Braid Relation `B_r B_{r+1} B_r = B_{r+1} B_r B_{r+1}` (`[CommRing R]`):**
Over any commutative ring `R`, adjacent reduced-Burau generators (`r + 1 < m`) satisfy the
three-strand braid relation identically on `Fin m → R`. -/
theorem reducedBurauStep_braid_adj {R : Type*} [CommRing R] {m : ℕ}
    (t : R) {r : ℕ} (hr1 : r + 1 < m) (v : Fin m → R) (k : Fin m) :
    reducedBurauStep t r (reducedBurauStep t (r + 1) (reducedBurauStep t r v)) k =
      reducedBurauStep t (r + 1) (reducedBurauStep t r (reducedBurauStep t (r + 1) v)) k := by
  have hrr1 : r ≤ r + 1 := Nat.le_succ r
  let r0 : Fin m := ⟨r, Nat.lt_of_succ_lt hr1⟩
  let r1 : Fin m := ⟨r + 1, hr1⟩
  have h0_ne : (r0 : ℕ) ≠ r + 1 := by dsimp [r0]; omega
  have h1_ne : (r1 : ℕ) ≠ r := by dsimp [r1]; omega
  by_cases hkr : (k : ℕ) = r
  · have hk : k = r0 := Fin.ext hkr
    rw [hk]
    rw [reducedBurauStep_at_r t hr1 (reducedBurauStep t (r + 1) (reducedBurauStep t r v)),
        reducedBurauStep_lo_pres t hrr1 (reducedBurauStep t r v),
        reducedBurauStep_lo_pres t (le_refl r) v,
        reducedBurauStep_ne t (r + 1) (reducedBurauStep t r v) r0 h0_ne,
        reducedBurauStep_at_succ t hr1 (reducedBurauStep t r v),
        reducedBurauStep_hi_pres t hrr1 v,
        reducedBurauStep_ne t r v r1 h1_ne,
        reducedBurauStep_at_r t hr1 v]
    rw [reducedBurauStep_ne t (r + 1) (reducedBurauStep t r (reducedBurauStep t (r + 1) v)) r0 h0_ne,
        reducedBurauStep_at_r t hr1 (reducedBurauStep t (r + 1) v),
        reducedBurauStep_lo_pres t hrr1 v,
        reducedBurauStep_ne t (r + 1) v r0 h0_ne,
        reducedBurauStep_at_succ t hr1 v]
    ring
  · by_cases hkr1 : (k : ℕ) = r + 1
    · have hk : k = r1 := Fin.ext hkr1
      rw [hk]
      rw [reducedBurauStep_ne t r (reducedBurauStep t (r + 1) (reducedBurauStep t r v)) r1 h1_ne,
          reducedBurauStep_at_succ t hr1 (reducedBurauStep t r v),
          reducedBurauStep_hi_pres t hrr1 v,
          reducedBurauStep_ne t r v r1 h1_ne,
          reducedBurauStep_at_r t hr1 v]
      rw [reducedBurauStep_at_succ t hr1 (reducedBurauStep t r (reducedBurauStep t (r + 1) v)),
          reducedBurauStep_hi_pres t hrr1 (reducedBurauStep t (r + 1) v),
          reducedBurauStep_hi_pres t (le_refl (r + 1)) v,
          reducedBurauStep_ne t r (reducedBurauStep t (r + 1) v) r1 h1_ne,
          reducedBurauStep_at_r t hr1 (reducedBurauStep t (r + 1) v),
          reducedBurauStep_lo_pres t hrr1 v,
          reducedBurauStep_ne t (r + 1) v r0 h0_ne,
          reducedBurauStep_at_succ t hr1 v]
      ring
    · rw [reducedBurauStep_ne t r _ k hkr,
          reducedBurauStep_ne t (r + 1) _ k hkr1,
          reducedBurauStep_ne t r v k hkr,
          reducedBurauStep_ne t (r + 1) _ k hkr1,
          reducedBurauStep_ne t r _ k hkr,
          reducedBurauStep_ne t (r + 1) v k hkr1]

/-- **Balanced Hecke Rescaling & Hook Exterior-Power Rank Partition (`[CommRing R]`):**
1. In any associative `R`-algebra `A`, if `B : A` satisfies the unscaled Burau–Hecke quadratic law
   `B * B = (1 - q⁻²) • B + q⁻² • 1` (which passes unchanged to every exterior power `⋀^k B`
   because the eigenvalues `{1, -q⁻²}` satisfy `1^a (-q⁻²)^b ∈ {1, -q⁻²}` for `b ∈ {0, 1}`), then
   `T = q • B` satisfies the balanced Hecke relation `T * T = (q - q⁻¹) • T + 1`.
2. For `m ≥ 1` and `k ≥ 1`, the hook Specht dimension `choose m k = dim S^{(m + 1 - k, 1^k)}`
   splits into `choose (m - 1) k` (`+q` eigenspace) plus `choose (m - 1) (k - 1)` (`-q⁻¹` eigenspace). -/
theorem hookExteriorBurau_hecke_rescaling_and_rank_split
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (q : Rˣ) (B : A)
    (hB : B * B = (1 - (((q⁻¹ : Rˣ) : R) ^ 2)) • B + (((q⁻¹ : Rˣ) : R) ^ 2) • (1 : A))
    {m k : ℕ} (hm : 1 ≤ m) (hk : 1 ≤ k) :
    let T : A := (q : R) • B
    T * T = ((q : R) - ((q⁻¹ : Rˣ) : R)) • T + (1 : A) ∧
      Nat.choose (m - 1) k + Nat.choose (m - 1) (k - 1) = Nat.choose m k := by
  intro T
  have hqinv : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  refine ⟨?_, ?_⟩
  · dsimp only [T]
    rw [smul_mul_smul_comm, hB, smul_add, smul_smul, smul_smul, smul_smul]
    have hc1 : (q : R) * (q : R) * (1 - ((q⁻¹ : Rˣ) : R) ^ 2) =
        ((q : R) - ((q⁻¹ : Rˣ) : R)) * (q : R) := by
      calc
        (q : R) * (q : R) * (1 - ((q⁻¹ : Rˣ) : R) ^ 2)
            = (q : R) ^ 2 - ((q : R) * ((q⁻¹ : Rˣ) : R)) ^ 2 := by ring
        _ = (q : R) ^ 2 - 1 := by rw [hqinv]; ring
        _ = (q : R) ^ 2 - (q : R) * ((q⁻¹ : Rˣ) : R) := by rw [← hqinv]
        _ = ((q : R) - ((q⁻¹ : Rˣ) : R)) * (q : R) := by ring
    have hc2 : (q : R) * (q : R) * ((q⁻¹ : Rˣ) : R) ^ 2 = 1 := by
      calc
        (q : R) * (q : R) * ((q⁻¹ : Rˣ) : R) ^ 2
            = ((q : R) * ((q⁻¹ : Rˣ) : R)) ^ 2 := by ring
        _ = 1 := by rw [hqinv]; ring
    rw [hc1, hc2, one_smul]
  · rcases m with _ | m'
    · omega
    · rcases k with _ | k'
      · omega
      · simp only [Nat.add_sub_cancel]
        rw [add_comm, Nat.choose_succ_succ]

/-- Wigner `SU(4)` supermultiplet Casimir energy `E(s, t) = κ · 4 C₂(s, t)` (`s = 2S`, `t = 2T`). -/
def wignerSu4Energy (κ : Int) (s t : Nat) : Int :=
  κ * (Su4Extension.casimir4 s t : Int)

/-- Wigner `SU(4)` zero-spin (`S = 0`) isospin-edge energy `isoEdge(t) = κ (t² + 8t)`. -/
def wignerIsoEdge (κ : Int) (t : Nat) : Int :=
  κ * ((t * t + 8 * t : Nat) : Int)

/-- **Constructive Discharge of `SU4ExtensionOfIsospinEdgeClasses` & Four-Row Jucys–Murphy Bridge:**
1. `SU4ExtensionOfIsospinEdgeClasses (wignerSu4Energy κ) (wignerIsoEdge κ)` holds unconditionally
   for every `κ : Int`;
2. At `κ = -1`, `S = 0`, and `t = 4δ` (`δ : Nat`, neutron excess `N - Z = 4δ` on `A = 4k`),
   `wignerIsoEdge (-1) (4 * δ)` coincides identically with `4` times the classical `q = 1`
   four-row Jucys–Murphy pair-exchange asymmetry
   `jmFourRowClosedTwo 1 (k + δ) (k + δ) (k - δ) (k - δ) - jmFourRowClosedTwo 1 k k k k`;
3. Conversely, no even pair-class energy `α + β t²` can realize `wignerIsoEdge κ` unless `κ = 0`. -/
theorem su4ExtensionOfIsospinEdgeClasses_of_jucysMurphyFourRow (κ : Int) (k : Int) (δ : Nat) :
    Su4Extension.SU4ExtensionOfIsospinEdgeClasses (wignerSu4Energy κ) (wignerIsoEdge κ) ∧
    4 * (Nuclear.JucysMurphyFourRowWigner.jmFourRowClosedTwo (1 : ℤˣ)
          (k + (δ : Int)) (k + (δ : Int)) (k - (δ : Int)) (k - (δ : Int)) -
         Nuclear.JucysMurphyFourRowWigner.jmFourRowClosedTwo (1 : ℤˣ) k k k k) =
      wignerIsoEdge (-1) (4 * δ) ∧
    ((∃ α β : Int, ∀ t : Nat, t % 2 = 0 → wignerIsoEdge κ t = α + β * ((t : Int) * t)) →
      κ = 0) := by
  have hinst : Su4Extension.SU4ExtensionOfIsospinEdgeClasses (wignerSu4Energy κ) (wignerIsoEdge κ) :=
    { casimirOnly := ⟨κ, fun _ _ => rfl⟩
      restrictsToIsoEdge := fun t => by
        unfold wignerSu4Energy wignerIsoEdge
        rw [Su4Extension.casimir4_spin_zero] }
  refine ⟨hinst, ?_, ?_⟩
  · have hjm :=
      (Nuclear.JucysMurphyFourRowWigner.wigner_su4_classical_casimir_and_cusp
        (R := ℤ) k (δ : Int)).1
    rw [hjm]
    unfold wignerIsoEdge
    push_cast
    ring
  · rintro ⟨α, β, hpair⟩
    have h0 := hpair 0 (by decide)
    have h2 := hpair 2 (by decide)
    have h4 := hpair 4 (by decide)
    unfold wignerIsoEdge at h0 h2 h4
    norm_num at h0 h2 h4
    omega

end StageT2HookBurauAndWignerSu4

/-! ## §3. Tier-B `BaryonNumberModSuperselection` (`n = 3`, `Γ_p = 0`) Algebraic Discharge -/

section BaryonNumberModThreeDischarge

/-- **`𝔰𝔩₃` Colour-Singlet Triality & `'t Hooft` Three-Generation `B mod 3` Superselection:**
1. One-quark (`Fin 3`) and two-quark (`Fin 3 × Fin 3`) crystals have zero `𝔰𝔩₃` colour singlets,
   while the three-quark crystal has the unique antisymmetric baryon singlet `((0, 1), 2)`;
2. Zero colour triality `(n_q - n_{\bar q}) ≡ 0 (mod 3)` holds iff `n_q - n_{\bar q} = 3 B` for an
   integer baryon number `B : ℤ`;
3. Any `'t Hooft` electroweak sphaleron transition shifting `B_final = B_init + 3 * k_inst`
   (`N_g = 3`) preserves `B_final ≡ B_init [ZMOD 3]`;
4. Every integer `B ≡ 1 [ZMOD 3]` with `B ≠ 1` satisfies `2 ≤ |B|` (at least two baryons or
   antibaryons). -/
theorem colour_triality_and_thooft_mod_three_superselection
    (nq naq bInit kInst bOther : ℤ) (hneq : bOther ≠ 1) (hmod : bOther ≡ 1 [ZMOD 3]) :
    ((∀ b : Fin 3, ¬ Nuclear.KashiwaraCrystalAndA3D3RootLattice.IsCrystalSinglet
        Nuclear.KashiwaraCrystalAndA3D3RootLattice.sl3Crystal b) ∧
     (∀ b : Fin 3 × Fin 3, ¬ Nuclear.KashiwaraCrystalAndA3D3RootLattice.IsCrystalSinglet
        Nuclear.KashiwaraCrystalAndA3D3RootLattice.sl3TwoQuarkCrystal b) ∧
     (∀ b : (Fin 3 × Fin 3) × Fin 3,
        Nuclear.KashiwaraCrystalAndA3D3RootLattice.IsCrystalSinglet
          Nuclear.KashiwaraCrystalAndA3D3RootLattice.sl3ThreeQuarkCrystal b ↔ b = ((0, 1), 2))) ∧
    ((nq - naq) ≡ 0 [ZMOD 3] ↔ ∃ B : ℤ, nq - naq = 3 * B) ∧
    (bInit + 3 * kInst) ≡ bInit [ZMOD 3] ∧
    2 ≤ |bOther| := by
  refine ⟨Nuclear.KashiwaraCrystalAndA3D3RootLattice.sl3_smallest_colour_singlet_at_three_quarks,
    ?_, ?_, ?_⟩
  · rw [Int.modEq_zero_iff_dvd]
    rfl
  · rw [Int.modEq_iff_dvd]
    refine ⟨-kInst, ?_⟩
    ring
  · have hdvd : (3 : ℤ) ∣ 1 - bOther := Int.modEq_iff_dvd.mp hmod
    rcases hdvd with ⟨m, hm⟩
    have hm_ne : m ≠ 0 := by
      intro hm0
      rw [hm0, mul_zero] at hm
      omega
    have hb_eq : bOther = 1 - 3 * m := by omega
    rw [hb_eq]
    rcases lt_or_gt_of_ne hm_ne with hlt | hgt
    · have hpos : 0 ≤ 1 - 3 * m := by omega
      rw [abs_of_nonneg hpos]
      omega
    · have hneg : 1 - 3 * m ≤ 0 := by omega
      rw [abs_of_nonpos hneg]
      omega

/-- **Strict Positivity `m_p < m_n` from `BorromeanDiquarkQuadrupoleSplitClass` (`#13268`):**
Over any strict ordered commutative ring with `1 < q_half` (`q_half² = q`) and `0 < m_p`,
`BorromeanDiquarkQuadrupoleSplitClass` forces `0 < Δm_{np}` and `m_p < m_n`. -/
theorem borromean_proton_strictly_lighter_than_neutron
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q q_half : Rˣ)
    (mP mN me deltaMStrong deltaMQuad deltaMnp qBeta : R)
    [hc : Nuclear.BorromeanDiquarkQuadrupoleSplit.BorromeanDiquarkQuadrupoleSplitClass
      R q q_half mP mN me deltaMStrong deltaMQuad deltaMnp qBeta]
    (hqh1 : (1 : R) < (q_half : R)) (hmP : 0 < mP) :
    0 < deltaMnp ∧ mP < mN := by
  have hcons :=
    Nuclear.BorromeanDiquarkQuadrupoleSplit.borromeanDiquarkQuadrupoleSplitClass_consequences
      q q_half mP mN me deltaMStrong deltaMQuad deltaMnp qBeta
  have hstrong_pos :=
    (Nuclear.BorromeanDiquarkQuadrupoleSplit.strong_pos_and_quadrupole_neg
      q q_half hc.half_sq mP hqh1 hmP).1
  have hqh_pos : (0 : R) < (q_half : R) := lt_trans zero_lt_one hqh1
  have hqhi_pos : (0 : R) < ((q_half⁻¹ : Rˣ) : R) := by
    have hmul : (q_half : R) * ((q_half⁻¹ : Rˣ) : R) = 1 := q_half.mul_inv
    rcases lt_trichotomy (((q_half⁻¹ : Rˣ) : R)) 0 with hlt | hz | hgt
    · have : (q_half : R) * ((q_half⁻¹ : Rˣ) : R) < 0 := mul_neg_of_pos_of_neg hqh_pos hlt
      linarith
    · rw [hz, mul_zero] at hmul
      linarith [zero_lt_one (α := R)]
    · exact hgt
  have hq_gt1 : (1 : R) < (q : R) := by
    rw [← hc.half_sq]
    nlinarith
  have hq_pos : (0 : R) < (q : R) := lt_trans zero_lt_one hq_gt1
  have hqi_pos : (0 : R) < ((q⁻¹ : Rˣ) : R) := by
    have hmul : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
    rcases lt_trichotomy (((q⁻¹ : Rˣ) : R)) 0 with hlt | hz | hgt
    · have : (q : R) * ((q⁻¹ : Rˣ) : R) < 0 := mul_neg_of_pos_of_neg hq_pos hlt
      linarith
    · rw [hz, mul_zero] at hmul
      linarith [zero_lt_one (α := R)]
    · exact hgt
  have htwoQ_pos : (0 : R) < ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ 3 :=
    pow_pos (add_pos hq_pos hqi_pos) 3
  have hrhs_pos :
      0 < (((q_half⁻¹ : Rˣ) : R)) *
        Nuclear.BorromeanDiquarkQuadrupoleSplit.borromeanSplitNum
          ((q : R) - ((q⁻¹ : Rˣ) : R)) * mP := by
    have hrew :
        (((q_half⁻¹ : Rˣ) : R)) *
          Nuclear.BorromeanDiquarkQuadrupoleSplit.borromeanSplitNum
            ((q : R) - ((q⁻¹ : Rˣ) : R)) * mP =
        (((q_half⁻¹ : Rˣ) : R)) *
          (Nuclear.BorromeanDiquarkQuadrupoleSplit.borromeanSplitNum
            ((q : R) - ((q⁻¹ : Rˣ) : R)) * mP) := by ring
    rw [hrew]
    exact mul_pos hqhi_pos hstrong_pos
  have hprod_pos : 0 < ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ 3 * deltaMnp := by
    rw [hcons.1]
    exact hrhs_pos
  have hd_pos : 0 < deltaMnp := (mul_pos_iff_of_pos_left htwoQ_pos).mp hprod_pos
  refine ⟨hd_pos, ?_⟩
  rw [hc.neutron_mass_eq]
  linarith

/-- **Tier-B Algebraic Discharge of `BaryonNumberModSuperselection 3` & Proton Stability `Γ_p = 0`:**
On any finite channel space `ι` with baryon number `B : ι → ℤ`, energy `E : ι → R`, proton `p : ι`,
neutron `n : ι`, and transition predicate `allowed : ι → Prop` such that:
1. `B p = 1`, `E p = m_p`, `E n = m_n`, and `[BorromeanDiquarkQuadrupoleSplitClass]` holds at
   `1 < q_half`, `0 < m_p` (forcing `m_p < m_n`);
2. Every `allowed` transition from `p` arises from local colour-singlet + three-generation
   `'t Hooft` sphaleron processes `B i = B p + 3 * k_inst(i)`;
3. Every `B = 1` state is either `p` (`E p = m_p`), `n` (`E n = m_n > m_p`), or an excited
   `B = 1` state with `m_p ≤ E i`, while every multi-(anti)baryon state (`2 ≤ |B i|`) satisfies
   `(|B i| : R) * m_p - bindMax ≤ E i` with total binding ceiling `bindMax ≤ m_p`;
then `BaryonSector.BaryonNumberModSuperselection 3 B E p allowed` holds and the proton's
open-channel decay width vanishes identically (`Γ_p = 0`). -/
theorem baryonNumberModSuperselection_three_and_proton_stability
    {ι R M : Type*} [Fintype ι] [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    [AddCommMonoid M]
    (q q_half : Rˣ) (mP mN me deltaMStrong deltaMQuad deltaMnp qBeta bindMax : R)
    [hc : Nuclear.BorromeanDiquarkQuadrupoleSplit.BorromeanDiquarkQuadrupoleSplitClass
      R q q_half mP mN me deltaMStrong deltaMQuad deltaMnp qBeta]
    (hqh1 : (1 : R) < (q_half : R)) (hmP : 0 < mP) (hbind : bindMax ≤ mP)
    (B : ι → ℤ) (E : ι → R) (p n : ι) (allowed : ι → Prop)
    [DecidablePred allowed] [DecidableRel ((· < ·) : R → R → Prop)]
    (hpB : B p = 1) (hpE : E p = mP) (hnE : E n = mN)
    (hthooft : ∀ i : ι, allowed i → ∃ k : ℤ, B i = B p + 3 * k)
    (hB1_spec : ∀ i : ι, B i = 1 → i = p ∨ i = n ∨ mP ≤ E i)
    (hmulti_spec : ∀ i : ι, 2 ≤ |B i| → ((|B i| : ℤ) : R) * mP - bindMax ≤ E i)
    (γ : ι → M) :
    BaryonSector.BaryonNumberModSuperselection 3 B E p allowed ∧
      ∑ i ∈ Finset.univ.filter (fun i => allowed i ∧ E i < E p), γ i = 0 := by
  have hnp := borromean_proton_strictly_lighter_than_neutron
    q q_half mP mN me deltaMStrong deltaMQuad deltaMnp qBeta hqh1 hmP
  have hinst : BaryonSector.BaryonNumberModSuperselection 3 B E p allowed :=
    { proton_baryon := hpB
      superselection := fun i hi => by
        rcases hthooft i hi with ⟨k, hk⟩
        rw [hk]
        exact (colour_triality_and_thooft_mod_three_superselection 0 0 (B p) k (-2)
          (by omega) (by decide)).2.2.1
      ground := fun i hmod => by
        rw [hpE]
        by_cases hB1 : B i = 1
        · rcases hB1_spec i hB1 with rfl | rfl | hge
          · rw [hpE]
          · rw [hnE]; exact le_of_lt hnp.2
          · exact hge
        · have habs : 2 ≤ |B i| :=
            (colour_triality_and_thooft_mod_three_superselection 0 0 0 0 (B i) hB1 hmod).2.2.2
          have hcast : (2 : R) ≤ ((|B i| : ℤ) : R) := by exact_mod_cast habs
          have h2mP : 2 * mP ≤ ((|B i| : ℤ) : R) * mP :=
            mul_le_mul_of_nonneg_right hcast (le_of_lt hmP)
          have hEi := hmulti_spec i habs
          linarith }
  exact ⟨hinst, BaryonSector.proton_width_zero_mod (h := hinst) γ⟩

end BaryonNumberModThreeDischarge

/-! ## §4. Tier-B Four-Strand Type-B Boundary Equipartition & Fréchet Weld (`#13260` + `#13270`) -/

section TypeBPoleAndMuonFrechetBridge

/-- Four-strand Type-B boundary Markov trace polynomial `tr_{M,4}((V^3 - 1)(D_1 - 1)) = h^5 z (z^2 - h z - 1)`
over `[CommRing R]`. -/
def typeBPoleMarkovTrace {R : Type*} [CommRing R] (z h : R) : R :=
  h ^ 5 * z * (z ^ 2 - h * z - 1)

/-- **Three-Quark Cyclic Boundary Equipartition on `H_3^B(q) ⊂ H_4(q)` (`[CommRing R]`):**
When the four-strand Type-B boundary operator `P_1 = (V^3 - 1)(D_1 - 1)` couples the Higgs/flavour
flagpole strand `0` symmetrically across the three cyclic Borromean valence-quark strands `{1, 2, 3}`
(`dk 0 = dk 1`, `dk 1 = dk 2`) with total boundary shift `dk 0 + dk 1 + dk 2 = -trM4_P₁ * Λ_Bor`,
each valence quark carries `3 * dk 0 = -trM4_P₁ * Λ_Bor` (the per-quark counterterm equation of
`TypeBHiggsPoleSplitClass`), and under `z * (q^2 + 1) = q^3` the cleared trace satisfies
`q^2 (q^2 + 1)^3 (3 * dk 0) = (q^2 - 1)^5 (q^4 + q^2 + 1) * Λ_Bor`. -/
theorem threeQuark_cyclic_boundary_equipartition
    {R : Type*} [CommRing R] (q : Rˣ) (z lambdaBor : R) (dk : Fin 3 → R)
    (hz : z * ((q : R) ^ 2 + 1) = (q : R) ^ 3)
    (hcyc01 : dk 0 = dk 1) (hcyc12 : dk 1 = dk 2)
    (htot : dk 0 + dk 1 + dk 2 =
      -typeBPoleMarkovTrace z ((q : R) - ((q⁻¹ : Rˣ) : R)) * lambdaBor) :
    3 * dk 0 = -typeBPoleMarkovTrace z ((q : R) - ((q⁻¹ : Rˣ) : R)) * lambdaBor ∧
      (q : R) ^ 2 * ((q : R) ^ 2 + 1) ^ 3 * (3 * dk 0) =
        ((q : R) ^ 2 - 1) ^ 5 * ((q : R) ^ 4 + (q : R) ^ 2 + 1) * lambdaBor := by
  have h3 : 3 * dk 0 = -typeBPoleMarkovTrace z ((q : R) - ((q⁻¹ : Rˣ) : R)) * lambdaBor := by
    rw [← hcyc01, ← hcyc12, ← hcyc01] at htot
    linear_combination htot
  refine ⟨h3, ?_⟩
  have hcl := MassTheory.MuonN5ConnectorAndFrechet.typeB_markov_counterterm_cleared q z hz
  dsimp only at hcl
  unfold typeBPoleMarkovTrace at h3
  calc
    (q : R) ^ 2 * ((q : R) ^ 2 + 1) ^ 3 * (3 * dk 0)
      = -(((q : R) ^ 2 * ((q : R) ^ 2 + 1) ^ 3 *
          (((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 5 * z *
            (z ^ 2 - ((q : R) - ((q⁻¹ : Rˣ) : R)) * z - 1)))) * lambdaBor := by
        rw [h3]
        ring
    _ = ((q : R) ^ 2 - 1) ^ 5 * ((q : R) ^ 4 + (q : R) ^ 2 + 1) * lambdaBor := by
        rw [hcl]
        ring

/-- **Unconditional Joint `#13260` + `#13270` Sign & Counterterm Weld:**
Over any strict ordered commutative ring with `1 < q`, `z * (q^2 + 1) = q^3`, `0 < m_p`, `0 < Λ_Bor`,
three-quark cyclic boundary equipartition `dk 0 = dk 1 = dk 2` (`∑ dk_i = -tr_{M,4}(P₁) · Λ_Bor`),
strong `(3, 1)` character split `Δm_{np}^{strong} = (q^2 - 1)^4 m_p`, and positive proton-pin
Fréchet Jacobian denominator `0 < D_η` (`D_η · dM_μ = 2 · (-dk 0)`), the four-strand Type-B boundary
operator simultaneously forces:
1. `typeBPoleMarkovTrace z h < 0` (negative four-strand Markov boundary trace);
2. `0 < dk 0` (positive per-quark counterterm lowering `12 ↦ 12 - δk`);
3. `dM_μ < 0` (negative proton-pinned muon shift cancelling the `+211.21 ppb` raw pin excess);
4. `0 < Δm_{np}^{strong}` (neutron heavier than proton in pure QCD). -/
theorem typeB_higgs_pole_and_muon_frechet_joint_signs
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q : Rˣ) (z mP lambdaBor deltaMnpStrong dEta dmMu : R) (dk : Fin 3 → R)
    (hq1 : (1 : R) < (q : R))
    (hz : z * ((q : R) ^ 2 + 1) = (q : R) ^ 3)
    (hmP : 0 < mP) (hLam : 0 < lambdaBor)
    (hcyc01 : dk 0 = dk 1) (hcyc12 : dk 1 = dk 2)
    (htot : dk 0 + dk 1 + dk 2 =
      -typeBPoleMarkovTrace z ((q : R) - ((q⁻¹ : Rˣ) : R)) * lambdaBor)
    (hstrong : deltaMnpStrong = ((q : R) ^ 2 - 1) ^ 4 * mP)
    (hdEta : 0 < dEta) (hSens : dEta * dmMu = 2 * (-dk 0)) :
    let h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
    typeBPoleMarkovTrace z h < 0 ∧
      0 < dk 0 ∧
      dmMu < 0 ∧
      0 < deltaMnpStrong := by
  intro h
  have heq := (threeQuark_cyclic_boundary_equipartition q z lambdaBor dk hz hcyc01 hcyc12 htot).1
  have hdk : 3 * dk 0 =
      -(((h ^ 5 * z * (z ^ 2 - h * z - 1)) * lambdaBor)) := by
    unfold typeBPoleMarkovTrace at heq
    dsimp only [h]
    linear_combination heq
  have hfre := MassTheory.MuonN5ConnectorAndFrechet.typeB_poleSplit_induces_negative_dM_mu
    q z lambdaBor (dk 0) dEta dmMu hq1 hz hLam hdk hdEta hSens
  have hq2_gt1 : (0 : R) < (q : R) ^ 2 - 1 := by nlinarith
  have hstrong_pos : 0 < deltaMnpStrong := by
    rw [hstrong]
    exact mul_pos (pow_pos hq2_gt1 4) hmP
  unfold typeBPoleMarkovTrace
  exact ⟨hfre.1, hfre.2.1, hfre.2.2, hstrong_pos⟩

end TypeBPoleAndMuonFrechetBridge

/-! ## §5. Formal Refutation Certificates for the Three Refuted Standard Model Classes -/

section RefutedSmClassCertificates

/-- **Formal Refutation 1a (`FreezeOutIsMuegerDeequivariantisation` at Generic `q > 1`):**
In any strict ordered commutative ring `L`, any unit `x : Lˣ` with `1 < (x : L)` has no non-trivial
power equal to `1`, so for every spin label `j ≥ 1` the two fusion channels `V_{j+1}, V_{j-1} ⊆ V_j ⊗ V_1`
cannot both carry trivial monodromy (`Z₂(C_V) = Vec`). -/
theorem generic_ordered_unit_refutes_mueger_transparency
    {L : Type*} [CommRing L] [LinearOrder L] [IsStrictOrderedRing L]
    (x : Lˣ) (hx1 : (1 : L) < (x : L)) {j : ℤ} (hj : 1 ≤ j) :
    ¬ (x ^ FreezeOut.monoExp j 1 (j + 1) = 1 ∧ x ^ FreezeOut.monoExp j 1 (j - 1) = 1) := by
  refine FreezeOut.not_both_trivial_of_generic x ?_ hj
  intro n hn hpow
  have hpos : ∀ k : ℕ, 1 ≤ k → (1 : L) < (x : L) ^ k := by
    intro k hk
    induction k with
    | zero => omega
    | succ m ih =>
        rcases m with _ | m'
        · simpa using hx1
        · have hih := ih (by omega)
          rw [pow_succ]
          nlinarith
  rcases lt_or_gt_of_ne hn with hlt | hgt
  · set k : ℕ := (-n).toNat
    have hk : 1 ≤ k := by omega
    have hn_eq : n = -(k : ℤ) := by omega
    rw [hn_eq, zpow_neg, inv_eq_one, zpow_natCast] at hpow
    have hval : (x : L) ^ k = 1 := by
      rw [← Units.val_pow_eq_pow_val, hpow]
      rfl
    have h1 := hpos k hk
    rw [hval] at h1
    exact lt_irrefl (1 : L) h1
  · set k : ℕ := n.toNat
    have hk : 1 ≤ k := by omega
    have hn_eq : n = (k : ℤ) := by omega
    rw [hn_eq, zpow_natCast] at hpow
    have hval : (x : L) ^ k = 1 := by
      rw [← Units.val_pow_eq_pow_val, hpow]
      rfl
    have h1 := hpos k hk
    rw [hval] at h1
    exact lt_irrefl (1 : L) h1

/-- **Formal Refutation 1b (`¬ FreezeOutIsMuegerDeequivariantisation` for Nontrivial `G_obs`):**
Whenever the Müger-centre group `R.G` is trivial (`∀ g : R.G, g = 1`, as forced at generic `q > 1`)
and the observable gauge group `G_obs` is nontrivial (`∃ g : G_obs, g ≠ 1`),
`FreezeOutIsMuegerDeequivariantisation C G_obs R` is false. -/
theorem not_freezeOutIsMuegerDeequivariantisation_of_nontrivial_obs
    {C : Type*} [CategoryTheory.Category C] [CategoryTheory.MonoidalCategory C]
    [CategoryTheory.BraidedCategory C]
    {G_obs : Type*} [Group G_obs] (hnontriv : ∃ g : G_obs, g ≠ 1)
    (R : FreezeOut.MuegerReconstruction C) (htriv : ∀ g : R.G, g = 1) :
    ¬ FreezeOut.FreezeOutIsMuegerDeequivariantisation C G_obs R := by
  intro h
  rcases h.freeze_out with ⟨e⟩
  rcases hnontriv with ⟨g, hg⟩
  apply hg
  apply e.injective
  rw [htriv (e g), map_one]

/-- **Formal Refutation 2 (`LeviColourGl3Braiding` Scaled-Flip Eigenvalue Exclusion at `s⁴ ≠ 1`):**
Over any integral domain `R`, when `(s : R)^4 ≠ 1` (`q² ≠ 1` at `q = s²`) and `x ≠ 0`, the two
`V ⊗ V` Hecke eigenvalues `x s` and `-x s⁻³` cannot lie in the aether's `V ↔ det⁻¹` scaled-flip
spectrum `{±y}`. -/
theorem levi_aether_scaled_flip_refutes_hecke_eigenvalues
    {R : Type*} [CommRing R] [IsDomain R]
    (s : Rˣ) (x y : R) (hx : x ≠ 0) (hs4 : (s : R) ^ 4 ≠ 1) :
    ¬ ((x * (s : R) = y ∧ -(x * ((s⁻¹ : Rˣ) : R) ^ 3) = -y) ∨
       (x * (s : R) = -y ∧ -(x * ((s⁻¹ : Rˣ) : R) ^ 3) = y)) :=
  fun h => hs4 (ColourLeviA2.scaled_flip_not_hecke s x y hx h)

/-- **Formal Refutation 3 (`CompositeT29DecayExclusionHypothesis` Subadditive Obstruction & Stage-`T0`
`N5` Connector Replacement):**
1. Any bounded or subadditive three-braid energy map satisfying `E(9) ≤ 3 · E(3)` refutes the
   superadditive `(3, 3, 3)` fission threshold premise `3 · E(3) < E(9)`;
2. In any `ArtinB3Target G`, the `N5` charged-lepton step `β_μ β_e⁻¹` is conjugate to
   `V = σ_0 σ_1⁻¹` and the step `β_τ β_μ⁻¹` (ruled tau word `σ₀⁶σ₁⁻¹`) is the full twist `σ₀²`,
   rather than the superseded odd `T(2, 2g+1)` ladder. -/
theorem subadditive_tower_refutes_t29_fission_and_artinB3_replaces_odd_ladder
    {R : Type*} [CommRing R] [LinearOrder R] (E : ℕ → R) (hsub : E 9 ≤ 3 * E 3)
    {G : Type*} [Group G] (B : MassTheory.MuonN5ConnectorAndFrechet.ArtinB3Target G) :
    ¬ (3 * E 3 < E 9) ∧
      (B.σ₀ ^ 2)⁻¹ * B.muonElectronConnector * B.σ₀ ^ 2 = B.pseudoAnosovV ∧
      B.tauMuonConnector = B.σ₀ ^ 2 :=
  ⟨not_lt_of_ge hsub,
   B.conj_muonElectronConnector_eq_V,
   B.tauMuonConnector_eq_sig0_sq⟩

end RefutedSmClassCertificates

/-! ## §6. Bundled Stage-`T0..T2` Package Theorem for `thm:post-landing-sm-class-discharges` -/

/-- **Master Stage-`T0..T2` Standard Model Hypothesis-Class Discharge & Refutation Package
(`thm:post-landing-sm-class-discharges`):**
Bundles over `[Group G]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`[IsDomain R]`):
1. Rank-two Koide sector equipartition (`Nat.choose n 2 = 1 ⟹ n = 2`, `3‖u‖² = 2(∑ u)²`,
   `homogKoideResolvent = 0`, `koideMassQuarticPoly = 0`);
2. Reduced-Burau quadratic Hecke law `B_r(B_r v) = (1 - t) B_r v + t v`, adjacent Artin braid law,
   and `SU4ExtensionOfIsospinEdgeClasses` discharge matching the four-row Jucys–Murphy trace;
3. `BaryonNumberModSuperselection 3` discharge and exact zero proton decay width `Γ_p = 0`;
4. `TypeBHiggsPoleSplitClass` + `MuonN5ConnectorAndFrechet` joint signs (`trM4(P₁) < 0`,
   `0 < δk`, `dM_μ < 0`, `0 < Δm_{np}^{strong}`);
5. Formal refutations of `FreezeOutIsMuegerDeequivariantisation` (generic `q > 1`, nontrivial
   `G_obs`), `LeviColourGl3Braiding` scaled-flip eigenvalues (`s⁴ ≠ 1`), and superadditive
   `T(2,9)` three-knot fission under subadditivity `E(9) ≤ 3 E(3)`. -/
theorem post_landing_sm_class_discharges_package
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] [IsDomain R]
    (q q_half : Rˣ) (hhalf : (q_half : R) ^ 2 = (q : R))
    (hqh1 : (1 : R) < (q_half : R))
    (c : R) (hc_pos : 0 < c) {nRank : ℕ} (hnRank : Nat.choose nRank 2 = 1)
    (u : Fin 3 → R)
    (hbal :
      KoideIdempotentRankProtectionAndWhiteheadBridge.normSq3
          (KoideIdempotentRankProtectionAndWhiteheadBridge.threeDoubletVec u) *
        (c * ((nRank : R) ^ 3 - 2 * (nRank : R))) =
      KoideIdempotentRankProtectionAndWhiteheadBridge.normSq3
          (KoideIdempotentRankProtectionAndWhiteheadBridge.threeSingletVec u) *
        (c * (2 * (nRank : R))))
    {m : ℕ} (t : R) {r : ℕ} (hr1 : r + 1 < m) (v : Fin m → R) (kFin : Fin m)
    (κ kInt : Int) (δ : Nat)
    (mP mN me deltaMStrong deltaMQuad deltaMnp qBeta bindMax : R)
    [hcBor : Nuclear.BorromeanDiquarkQuadrupoleSplit.BorromeanDiquarkQuadrupoleSplitClass
      R q q_half mP mN me deltaMStrong deltaMQuad deltaMnp qBeta]
    (hmP : 0 < mP) (hbind : bindMax ≤ mP)
    {ι M : Type*} [Fintype ι] [AddCommMonoid M]
    (Bbar : ι → ℤ) (Ebar : ι → R) (pState nState : ι) (allowed : ι → Prop)
    [DecidablePred allowed] [DecidableRel ((· < ·) : R → R → Prop)]
    (hpB : Bbar pState = 1) (hpE : Ebar pState = mP) (hnE : Ebar nState = mN)
    (hthooft : ∀ i : ι, allowed i → ∃ k : ℤ, Bbar i = Bbar pState + 3 * k)
    (hB1_spec : ∀ i : ι, Bbar i = 1 → i = pState ∨ i = nState ∨ mP ≤ Ebar i)
    (hmulti_spec : ∀ i : ι, 2 ≤ |Bbar i| → ((|Bbar i| : ℤ) : R) * mP - bindMax ≤ Ebar i)
    (γ : ι → M)
    (z lambdaBor deltaMnpStrong dEta dmMu : R) (dk : Fin 3 → R)
    (hz : z * ((q : R) ^ 2 + 1) = (q : R) ^ 3)
    (hLam : 0 < lambdaBor)
    (hcyc01 : dk 0 = dk 1) (hcyc12 : dk 1 = dk 2)
    (htot : dk 0 + dk 1 + dk 2 =
      -typeBPoleMarkovTrace z ((q : R) - ((q⁻¹ : Rˣ) : R)) * lambdaBor)
    (hstrong : deltaMnpStrong = ((q : R) ^ 2 - 1) ^ 4 * mP)
    (hdEta : 0 < dEta) (hSens : dEta * dmMu = 2 * (-dk 0))
    {C : Type*} [CategoryTheory.Category C] [CategoryTheory.MonoidalCategory C]
    [CategoryTheory.BraidedCategory C]
    {G_obs : Type*} [Group G_obs] (hnontriv : ∃ g : G_obs, g ≠ 1)
    (Rmueg : FreezeOut.MuegerReconstruction C) (htriv : ∀ g : Rmueg.G, g = 1)
    (s : Rˣ) (xEig yEig : R) (hxEig : xEig ≠ 0) (hs4 : (s : R) ^ 4 ≠ 1)
    (Etow : ℕ → R) (hsub : Etow 9 ≤ 3 * Etow 3) :
    (nRank = 2 ∧
      3 * (u 0 ^ 2 + u 1 ^ 2 + u 2 ^ 2) = 2 * (u 0 + u 1 + u 2) ^ 2 ∧
      KoideSingletDoubletEquipartition.homogKoideResolvent (u 0) (u 1) (u 2) = 0 ∧
      KoideSingletDoubletEquipartition.koideMassQuarticPoly (u 0 ^ 2) (u 1 ^ 2) (u 2 ^ 2) = 0) ∧
    (reducedBurauStep t r (reducedBurauStep t r v) kFin =
        (1 - t) * reducedBurauStep t r v kFin + t * v kFin ∧
      reducedBurauStep t r (reducedBurauStep t (r + 1) (reducedBurauStep t r v)) kFin =
        reducedBurauStep t (r + 1) (reducedBurauStep t r (reducedBurauStep t (r + 1) v)) kFin ∧
      Su4Extension.SU4ExtensionOfIsospinEdgeClasses (wignerSu4Energy κ) (wignerIsoEdge κ)) ∧
    (BaryonSector.BaryonNumberModSuperselection 3 Bbar Ebar pState allowed ∧
      ∑ i ∈ Finset.univ.filter (fun i => allowed i ∧ Ebar i < Ebar pState), γ i = 0) ∧
    (3 * dk 0 = -typeBPoleMarkovTrace z ((q : R) - ((q⁻¹ : Rˣ) : R)) * lambdaBor ∧
      typeBPoleMarkovTrace z ((q : R) - ((q⁻¹ : Rˣ) : R)) < 0 ∧
      0 < dk 0 ∧ dmMu < 0 ∧ 0 < deltaMnpStrong) ∧
    (¬ FreezeOut.FreezeOutIsMuegerDeequivariantisation C G_obs Rmueg ∧
      ¬ ((xEig * (s : R) = yEig ∧ -(xEig * ((s⁻¹ : Rˣ) : R) ^ 3) = -yEig) ∨
         (xEig * (s : R) = -yEig ∧ -(xEig * ((s⁻¹ : Rˣ) : R) ^ 3) = yEig)) ∧
      ¬ (3 * Etow 3 < Etow 9)) := by
  have hq1 : (1 : R) < (q : R) := by
    rw [← hhalf]
    nlinarith
  have hk := koide_bridges_and_resolvent_discharged_ordered (q : R) c hc_pos hnRank u hbal
  have hsu4 := su4ExtensionOfIsospinEdgeClasses_of_jucysMurphyFourRow κ kInt δ
  have hbar := baryonNumberModSuperselection_three_and_proton_stability
    q q_half mP mN me deltaMStrong deltaMQuad deltaMnp qBeta bindMax
    hqh1 hmP hbind Bbar Ebar pState nState allowed hpB hpE hnE hthooft hB1_spec hmulti_spec γ
  have heq := (threeQuark_cyclic_boundary_equipartition q z lambdaBor dk hz hcyc01 hcyc12 htot).1
  have htb := typeB_higgs_pole_and_muon_frechet_joint_signs
    q z mP lambdaBor deltaMnpStrong dEta dmMu dk
    hq1 hz hmP hLam hcyc01 hcyc12 htot hstrong hdEta hSens
  exact ⟨⟨(choose_two_eq_one_iff nRank).mp hnRank, hk.1, hk.2.1, hk.2.2⟩,
         ⟨reducedBurauStep_quadratic t (Nat.lt_of_succ_lt hr1) v kFin,
          reducedBurauStep_braid_adj t hr1 v kFin,
          hsu4.1⟩,
         hbar,
         ⟨heq, htb.1, htb.2.1, htb.2.2.1, htb.2.2.2⟩,
         ⟨not_freezeOutIsMuegerDeequivariantisation_of_nontrivial_obs hnontriv Rmueg htriv,
          levi_aether_scaled_flip_refutes_hecke_eigenvalues s xEig yEig hxEig hs4,
          not_lt_of_ge hsub⟩⟩

end QOU.StandardModel.PostLandingSmClassDischarges
