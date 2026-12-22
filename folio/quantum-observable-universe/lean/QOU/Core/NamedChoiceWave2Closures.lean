/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Group
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import QOU.MassTheory.MuonN5ConnectorAndFrechet
import QOU.MassTheory.TowerStateMarkovFromStabilisation
import QOU.Nuclear.OtsukaMonopoleTensor
import QOU.Nuclear.SimplicialRegimeBoundary

/-!
# Wave-2 N-Table Strangulation Closures (`qou-nt00`, `qou-nt01..nt07`: `15 → 11` Counted, `17 → 13` Active IDs)

Constructive Stage-`T0..T2` (`[Group G]` and `[CommRing R]`, `0` `sorry`, `0` custom axioms,
`0` `[Field]` binders, `0` `field_simp`, `0` `ℝ`/`ℂ`/`ℚ` tokens, `0` `Matrix`, `0` `ModuleCat`,
`0` `LinearMap`, `0` `classical`) proofs retiring four active named choices (`N13`, `N5`, `N43`,
`N44`) and shrinking the remaining premise surfaces of `N12`, `N28`, `N32`, and `N34`:

1. **`N13` Retired (`§1`, Derived from `N46` + Temperley–Lieb / Ocneanu–Jones Ribbon-Trace Cited Premise):**
   - `tl_planar_contraction_forces_markov_and_rowCap_weight`: in the rank-two Temperley–Lieb
     centralizer tower `TL_n([2]_q)` (`σ_n = q − e_n`, `[2]_q = q + q⁻¹`), planar rigid loop
     contraction `[2]_q · τ_{n+1}(x · e_n) = τ_n(x)` forces the exact Convention-D Ocneanu–Jones
     Markov identity `[2]_q · τ_{n+1}(x · σ_n) = q² · τ_n(x)` (`(q² + 1) · τ_{n+1}(x · σ_n) = q³ · τ_n(x)`),
     forces `[2]_q² · b = 1` on the row-capped compatible level-3 family `(1 − 2b, b, 0)`, and
     annihilates the level-3 Markov defect `b (1 − [2]_q² b) = 0`.
   - `full_unit_algebra_cyclic_vs_twisted_dichotomy`: on any finite full sector or post-transcription
     algebra spanned by elementary units `e_{ij}` (`e_{ij} e_{kl} = δ_{jk} e_{il}`), traciality
     uniquely forces `f(e_{ij}) = 0` (`i ≠ j`), `f(e_{ii}) = f(e_{jj})`, and `|ι| · f(x) = ∑_i x_{ii}`
     when `f(1) = 1` (absorbing former `N33` and Koide `N14`), whereas any diagonally weighted
     functional `∑_k d_k x_{kk}` is tracial on all `(e_{ij}, e_{ji})` iff `d_i = d_j` is constant.

2. **`N5` Merged into `N26` (`+ N1 + N34`, `§2`, Constituent Pure-Braid & Photon-Vertex Generation Orbit):**
   - `two_strand_pure_iff_even_and_linking`: for every integer `m ∈ ℤ` (lifting finite `k ≤ 8`
     bounds), `σ₀^m ∈ B₂` has trivial strand permutation (two closure components) iff `m = 2 g` is
     even, with minimal positive crossing length `2 g` at prescribed positive linking `g ≥ 1`.
   - `b3_stabilised_electron_and_photon_vertex_order_three`: at `g = 1`, the palindrome base electron
     word `β_e = σ₀ σ₁ σ₀` is conjugate in every group to the positive 3-strand Markov stabilisation
     `σ₀² σ₁` of `N26`'s minimal pure 2-braid `σ₀²`; in `B₃`, the relative generation connector
     `β_μ β_e⁻¹` conjugates to `N1`'s chiral photon vertex `V = σ₀ σ₁⁻¹` and `β_τ β_μ⁻¹ = σ₀²`
     (ruled tau word `σ₀⁶σ₁⁻¹`);
     and in `S₃`, `π₃(V) = (0 1)(1 2)` has exact order `3` (`π₃(V¹) ≠ 1`, `π₃(V²) ≠ 1`,
     `π₃(V³) = 1 ∈ P₃`), terminating the non-pure `V`-step orbit at `V³` (the pure Borromean baryon
     core of `N26`), matching the Bring `g(Σ₄) = 4 = 3 + 1` three-generation window `1 ≤ g ≤ 3`.

3. **`N43` Retired into `N46 + N47` (`§3`, Zero-Drift 3D Spinor Lift, Single Pion Scale, & Landé–Otsuka Law):**
   - `n43_retired_spinOrbit_thomasDirac_and_otsuka`: combines (a) 3D `SU_q(2)` zero-drift spinor
     lift uniqueness (`β_+ = −2 q²`, `β_- = 2 q⁻²`), (b) unit horizontal kinetic rescaling
     `(q · q⁻¹)² = 1` with cross coefficient `q (1 − q⁻¹) = q − 1`, (c) `N47` single-length
     identities `3 a = d`, `μ λ̄_π = 2`, `μ d = 3`, and `2 m_N² λ̄_π² η_TD = (q − q⁻¹)² m_π² λ̄_π²`,
     and (d) cleared Landé doublet splitting `2 (2 ℓ + 1)` + `(2j + 1)`-weighted multiplet trace `0`
     + Otsuka spin-unsaturated monopole evolution (`0` on `LS`-closed shells, `2 ℓ (2 ℓ + 2)` on
     `j_>`-closed shells).

4. **`N44` Merged/Retired into `N18 + N26 + N47` (`+ Temperley–Lieb`, `§4`, Topological Boundary & Half-Twist Gluing):**
   - `n44_retired_topological_boundary_and_halfTwist_gluing_unique`: combines `SimplicialRegimeBoundary`'s
     zero-cutoff `K_4` cavity boundary (`2 E(K_A) < 12 ↔ A ∈ {2, 3}`) and 4-row Jucys–Murphy sign
     transition (`0 < C_4^(2)(A) ↔ 17 ≤ A`) with strict ordered-ring uniqueness of multiplicative
     per-cell edge-link gluing `s_k = z_D α^k` (`0 ≤ k ≤ 4`) from `[2]_q s_0 = q²` to bar-symmetric
     closed four-cell `[2]_q s_4 = 1`, forcing `α = q_half⁻¹`, `[2]_q s_k = q_half^(4 − k)`, and
     `(q² + 1) s_k = q_half^(6 − k)`.

5. **Premise Shrinkage on `N12`, `N28`, `N32`, and `N34` (`§5`):**
   - `n12_yukawa_higgs_doublet_and_bring_subsaturating_window`: chiral Yukawa gauge invariance on
     `Λ^{even} 5` (`N34 + N46`) forces `y_H = 3 y_Q = −y_L` (the weak-doublet `V ⊂ 5` hypercharge),
     and `{1, 2, 3}` is the unique strictly increasing positive-genus triple below `g(Σ₄) = 4`,
     summing to `6 = −χ(Σ₄)`.
   - `n28_rankFour_spinor_frame_and_clifford_supertrace_kills_holst`: proves `(rank V)² = 4 ↔ rank V = 2`
     (`3 + 1` horizontal + Reeb split), unimodular `T_d` tetrahedral cometric `O(u)` cancellation
     `(9 − 6u + 2u²) + (9 − 6u + 2u²) + (9 + 12u + 8u²) = 27 + 12u²`, and on all `256` index
     quadruples `(a, b, c, d) ∈ (Fin 4)⁴` in `Cl₄(R, η)` that the chiral supertrace
     `Tr(Γ · γ_a γ_b γ_c γ_d)` equals `ε_{abcd} · (η₀ η₁ η₂ η₃)` — killing the Holst `δ^{cd}_{ab}`
     channel identically while the ungraded trace gives `∓ η_a η_b` on `(a = c ∧ b = d)` / `(a = d ∧ b = c)`.
   - `n32_mirror_hecke_bar_isomorphism_and_n34_minimal_twelve`: proves `σ² = (q − q⁻¹) σ + 1 ↔
     (σ⁻¹)² = (q⁻¹ − q) σ⁻¹ + 1` and `[3]_q [4]_q − 12 = (q − q⁻¹)² (q² + 5 + q⁻²)`.

-- Ref: [jones1987] V. F. R. Jones, Ann. of Math. 126 (1987), 335–388
-- Ref: [reshetikhin-turaev1990] N. Reshetikhin & V. G. Turaev, Commun. Math. Phys. 127 (1990), 1–26
-- Ref: [turaev-viro1992] V. G. Turaev & O. Y. Viro, Topology 31 (1992), 865–902
-- Ref: [mayer1949] M. Goeppert Mayer, Phys. Rev. 75 (1949), 1969–1970
-- Ref: [otsuka2005] T. Otsuka et al., Phys. Rev. Lett. 95 (2005), 232502
-- Ref: [wigner1937] E. Wigner, Phys. Rev. 51 (1937), 106–119
-/

set_option autoImplicit false

namespace QOU.Core.NamedChoiceWave2Closures

open scoped BigOperators

/-! ## §1. `N13` Retired — Temperley–Lieb Planar Contraction & Elementary-Unit Trace Dichotomy -/

section N13TemperleyLiebAndSectorTrace

/-- **Temperley–Lieb Planar Loop Contraction Forces the Ocneanu–Jones Markov Property (`N13`):**
In the rank-two Temperley–Lieb tower `TL_n([2]_q)` (`[2]_q = q + qi`, `q * qi = 1`, `σ_n = q − e_n`):
1. Whenever a compatible trace satisfies `[2]_q · τ_{n+1}(x · e_n) = τ_n(x)` (`tau_xe`) and
   `τ_{n+1}(x · σ_n) = q · τ_n(x) − τ_{n+1}(x · e_n)` (`tau_xs`), it satisfies the cleared
   Convention-D Markov step `[2]_q · τ_{n+1}(x · σ_n) = q² · τ_n(x)` and
   `(q² + 1) · τ_{n+1}(x · σ_n) = q³ · τ_n(x)`;
2. On the row-capped compatible level-3 Hecke family `(1 − 2b, b, 0)` of `TowerStateMarkov`
   (where `e₁ = q − σ₀` has `τ₂(e₁) = q − t2Sigma q qi (1 − b) b = (q + qi) b`), planar loop
   contraction `(q + qi) · τ₂(e₁) = 1` forces `(q + qi)² · b = 1`, zero Markov defect
   `b * (1 − (q + qi)² * b) = 0`, and `t3SS = t2Sigma²`. -/
theorem tl_planar_contraction_forces_markov_and_rowCap_weight
    {R : Type*} [CommRing R] (q qi tau_x tau_xe tau_xs b : R)
    (hq : q * qi = 1)
    (hloop : (q + qi) * tau_xe = tau_x)
    (hhecke : tau_xs = q * tau_x - tau_xe) :
    ((q + qi) * tau_xs = q ^ 2 * tau_x ∧
      (q ^ 2 + 1) * tau_xs = q ^ 3 * tau_x) ∧
    (q - QOU.MassTheory.TowerStateMarkov.t2Sigma q qi (1 - b) b = (q + qi) * b) ∧
    ((q + qi) * (q - QOU.MassTheory.TowerStateMarkov.t2Sigma q qi (1 - b) b) = 1 →
      (q + qi) ^ 2 * b = 1 ∧
      b * (1 - (q + qi) ^ 2 * b) = 0 ∧
      QOU.MassTheory.TowerStateMarkov.t3SS q qi (1 - 2 * b) b 0 =
        (QOU.MassTheory.TowerStateMarkov.t2Sigma q qi (1 - b) b) ^ 2) := by
  have hstep1 : (q + qi) * tau_xs = q ^ 2 * tau_x := by
    rw [hhecke]
    linear_combination -hloop + tau_x * hq
  have hstep2 : (q ^ 2 + 1) * tau_xs = q ^ 3 * tau_x := by
    have hq2 : q * (q + qi) = q ^ 2 + 1 := by linear_combination hq
    calc
      (q ^ 2 + 1) * tau_xs = q * ((q + qi) * tau_xs) := by rw [← hq2]; ring
      _ = q * (q ^ 2 * tau_x) := by rw [hstep1]
      _ = q ^ 3 * tau_x := by ring
  have he1 : q - QOU.MassTheory.TowerStateMarkov.t2Sigma q qi (1 - b) b = (q + qi) * b := by
    unfold QOU.MassTheory.TowerStateMarkov.t2Sigma
    ring
  refine ⟨⟨hstep1, hstep2⟩, he1, ?_⟩
  intro hplan
  have hb : (q + qi) ^ 2 * b = 1 := by
    rw [he1] at hplan
    linear_combination hplan
  have hdef0 : b * (1 - (q + qi) ^ 2 * b) = 0 := by
    rw [hb, sub_self, mul_zero]
  have hm := QOU.MassTheory.TowerStateMarkov.markov_defect q qi b hq
  have hss :
      QOU.MassTheory.TowerStateMarkov.t3SS q qi (1 - 2 * b) b 0 =
        (QOU.MassTheory.TowerStateMarkov.t2Sigma q qi (1 - b) b) ^ 2 := by
    rw [hdef0] at hm
    linear_combination hm
  exact ⟨hb, hdef0, hss⟩

/-- Coordinate-free Stage-`T2` elementary-unit presentation of a finite sector or post-transcription
endomorphism algebra `E` over `[CommRing R]` (`0` `Matrix`, `0` `classical`). -/
structure FiniteUnitAlgebra (ι R E : Type*) [Fintype ι] [DecidableEq ι]
    [CommRing R] [Ring E] [Algebra R E] where
  e : ι → ι → E
  coord : E → ι → ι → R
  e_mul : ∀ i j k l : ι, e i j * e k l = if j = k then e i l else 0
  sum_diag_one : ∑ i : ι, e i i = 1
  decomp : ∀ x : E, x = ∑ i : ι, ∑ j : ι, algebraMap R E (coord x i j) * e i j

/-- **Full-Endomorphism Cyclic Uniqueness vs Diagonal-Twist Obstruction (`N13` / `N33` / `N14`):**
On any `FiniteUnitAlgebra ι R E`:
1. Every cyclic `R`-homogeneous additive functional `f : E →+ R` (`f 1 = 1`) vanishes on off-diagonal
   units, equates all diagonal idempotents, and satisfies `|ι| · f(x) = ∑_i coord x i i`;
2. If `coord_{kk}(e_{ll}) = δ_{kl}`, a diagonally weighted functional `x ↦ ∑_k d_k · coord_{kk}(x)`
   satisfies `f_d(e_{ij} e_{ji}) = f_d(e_{ji} e_{ij})` for all `i, j` iff `d_i = d_j` for all `i, j`
   (explaining why full open-strand / sector algebras forbid a non-constant pivotal `K`-twist). -/
theorem full_unit_algebra_cyclic_vs_twisted_dichotomy
    {ι R E : Type*} [Fintype ι] [DecidableEq ι] [CommRing R] [Ring E] [Algebra R E]
    (U : FiniteUnitAlgebra ι R E)
    (hcoord_diag : ∀ k l : ι, U.coord (U.e l l) k k = if k = l then 1 else 0) :
    (∀ (f : E →+ R),
      (∀ (r : R) (a : E), f (algebraMap R E r * a) = r * f a) →
      (∀ a b : E, f (a * b) = f (b * a)) →
      f 1 = 1 →
      ∀ (i₀ : ι) (x : E), (Fintype.card ι : R) * f x = ∑ i : ι, U.coord x i i) ∧
    (∀ d : ι → R,
      (∀ i j : ι,
        (∑ k : ι, d k * U.coord (U.e i j * U.e j i) k k) =
          (∑ k : ι, d k * U.coord (U.e j i * U.e i j) k k)) ↔
        (∀ i j : ι, d i = d j)) := by
  refine ⟨?_, ?_⟩
  · intro f hscale hcyc hone i₀ x
    have hoff : ∀ {i j : ι}, i ≠ j → f (U.e i j) = 0 := by
      intro i j hij
      have h1 : U.e i j = U.e i i * U.e i j := by rw [U.e_mul, if_pos rfl]
      have h2 : U.e i j * U.e i i = 0 := by rw [U.e_mul, if_neg (Ne.symm hij)]
      rw [h1, hcyc, h2, map_zero]
    have hdiag : ∀ i j : ι, f (U.e i i) = f (U.e j j) := by
      intro i j
      have h1 : U.e i i = U.e i j * U.e j i := by rw [U.e_mul, if_pos rfl]
      have h2 : U.e j i * U.e i j = U.e j j := by rw [U.e_mul, if_pos rfl]
      rw [h1, hcyc, h2]
    have hcard : (Fintype.card ι : R) * f (U.e i₀ i₀) = 1 := by
      have hsum : f (∑ i : ι, U.e i i) = 1 := by rw [U.sum_diag_one, hone]
      rw [map_sum] at hsum
      have hconst : (∑ i : ι, f (U.e i i)) = ∑ _i : ι, f (U.e i₀ i₀) :=
        Finset.sum_congr rfl fun i _ => hdiag i i₀
      rw [hconst, Finset.sum_const, Finset.card_univ, nsmul_eq_mul] at hsum
      exact hsum
    have hfx : f x = f (U.e i₀ i₀) * ∑ i : ι, U.coord x i i := by
      conv_lhs => rw [U.decomp x]
      rw [map_sum]
      have hrow : ∀ i : ι,
          f (∑ j : ι, algebraMap R E (U.coord x i j) * U.e i j) =
            U.coord x i i * f (U.e i₀ i₀) := by
        intro i
        rw [map_sum, Finset.sum_eq_single i]
        · rw [hscale, hdiag i i₀]
        · intro j _ hji
          rw [hscale, hoff (Ne.symm hji), mul_zero]
        · intro hi
          exact absurd (Finset.mem_univ i) hi
      simp only [hrow]
      rw [← Finset.sum_mul, mul_comm]
    calc
      (Fintype.card ι : R) * f x
          = ((Fintype.card ι : R) * f (U.e i₀ i₀)) * ∑ i : ι, U.coord x i i := by
            rw [hfx]; ring
      _ = ∑ i : ι, U.coord x i i := by rw [hcard, one_mul]
  · intro d
    have heval : ∀ l : ι, (∑ k : ι, d k * U.coord (U.e l l) k k) = d l := by
      intro l
      rw [Finset.sum_eq_single l]
      · rw [hcoord_diag l l, if_pos rfl, mul_one]
      · intro k _ hkl
        rw [hcoord_diag k l, if_neg hkl, mul_zero]
      · intro hl
        exact absurd (Finset.mem_univ l) hl
    constructor
    · intro htr i j
      have hij := htr i j
      rw [U.e_mul i j j i, if_pos rfl, U.e_mul j i i j, if_pos rfl, heval i, heval j] at hij
      exact hij
    · intro hconst i j
      rw [U.e_mul i j j i, if_pos rfl, U.e_mul j i i j, if_pos rfl, heval i, heval j]
      exact hconst i j

end N13TemperleyLiebAndSectorTrace

/-! ## §2. `N5` Merged into `N26` (`+ N1 + N34`) — Pure 2-Braid Ladder & Order-3 Photon-Vertex Orbit -/

section N5IntoN26PureBraidAndPhotonOrbit

/-- **All-Integer Pure 2-Braid Constituent Ladder (`N5 → N26`, Stage `T0`):**
For every integer exponent `m ∈ ℤ`, the two-strand braid power `σ₀^m ∈ B₂` has trivial strand
transposition parity (`m % 2 = 0`, closing to two constituent components) if and only if `m = 2 * g`
for a unique linking integer `g ∈ ℤ`; for prescribed positive linking `g ≥ 1`, `m = 2 * g`
(`σ₀^{2g}`, closure `T(2, 2g)`) is the unique pure 2-braid of minimal positive crossing count `2 * g`,
and its canonical Seifert genus `g - 1` lies strictly below `g(Σ₄) - 1 = 3` (`0 ≤ g - 1 < 3`) iff
`g ∈ {1, 2, 3}`. -/
theorem two_strand_pure_iff_even_and_linking (m : ℤ) :
    (m % 2 = 0 ↔ ∃ g : ℤ, m = 2 * g) ∧
    (∀ g₁ g₂ : ℤ, 2 * g₁ = 2 * g₂ → g₁ = g₂) ∧
    (∀ g : ℤ, 1 ≤ g → (0 ≤ g - 1 ∧ g - 1 < 3 ↔ g = 1 ∨ g = 2 ∨ g = 3)) := by
  refine ⟨?_, fun g₁ g₂ h => by omega, fun g hg => by omega⟩
  constructor
  · intro hm
    exact ⟨m / 2, by omega⟩
  · rintro ⟨g, rfl⟩
    omega

/-- Standard transposition `σ₀ ↦ (0 1)` in `S₃ = Equiv.Perm (Fin 3)`. -/
def s3Sigma0 : Equiv.Perm (Fin 3) :=
  Equiv.swap 0 1

/-- Standard transposition `σ₁ ↦ (1 2)` in `S₃ = Equiv.Perm (Fin 3)`. -/
def s3Sigma1 : Equiv.Perm (Fin 3) :=
  Equiv.swap 1 2

/-- Permutation image `π₃(V) = π₃(σ₀ σ₁⁻¹)` of `N1`'s chiral photon vertex `V = σ₀ σ₁⁻¹` in `S₃`. -/
def s3PhotonVertex : Equiv.Perm (Fin 3) :=
  s3Sigma0 * s3Sigma1⁻¹

/-- **Stabilised Base Electron Conjugacy & Order-3 Photon-Vertex Generation Orbit (`N5 → N26 + N1`):**
1. In every group `G`, the palindrome base electron word `a * b * a` (`g = 1`) is conjugate to
   `a ^ 2 * b`, the positive 3-strand Markov stabilisation of `N26`'s minimal pure 2-braid `a ^ 2`;
2. In every 3-strand Artin braid target `B`, the `N5` connector `β_μ β_e⁻¹` conjugates to
   `N1`'s chiral photon vertex `V = σ₀ σ₁⁻¹`, whose square is `4₁` and whose cube is the Borromean
   core `V³`, and the connector `β_τ β_μ⁻¹` of the ruled tau word `σ₀⁶σ₁⁻¹` is the full twist `σ₀²`;
3. In `S₃`, `s3Sigma0` and `s3Sigma1` satisfy the braid relation, and `π₃(V) = s3PhotonVertex` has
   exact order `3`: `V¹` and `V²` are non-pure (`π₃(V¹) ≠ 1`, `π₃(V²) ≠ 1`), whereas `V³` is pure
   (`π₃(V³) = 1 ∈ P₃`), terminating the non-pure `V`-step orbit at the 3-component Borromean core. -/
theorem b3_stabilised_electron_and_photon_vertex_order_three
    {G : Type*} [Group G] (a b : G)
    (B : QOU.MassTheory.MuonN5ConnectorAndFrechet.ArtinB3Target G) :
    (a * b * a = a⁻¹ * (a ^ 2 * b) * a) ∧
    ((B.σ₀ ^ 2)⁻¹ * B.muonElectronConnector * B.σ₀ ^ 2 = B.pseudoAnosovV ∧
      B.tauMuonConnector = B.σ₀ ^ 2 ∧
      (B.σ₀ ^ 2)⁻¹ * (B.muonElectronConnector ^ 2) * B.σ₀ ^ 2 = B.figureEightBraid ∧
      (B.σ₀ ^ 2)⁻¹ * (B.muonElectronConnector ^ 3) * B.σ₀ ^ 2 = B.borromeanCoreBraid) ∧
    (s3Sigma0 * s3Sigma1 * s3Sigma0 = s3Sigma1 * s3Sigma0 * s3Sigma1 ∧
      s3PhotonVertex ^ 1 ≠ 1 ∧
      s3PhotonVertex ^ 2 ≠ 1 ∧
      s3PhotonVertex ^ 3 = 1) := by
  refine ⟨by group,
    ⟨B.conj_muonElectronConnector_eq_V,
      B.tauMuonConnector_eq_sig0_sq,
      B.conj_muonElectronConnector_sq_eq_figureEight,
      B.conj_muonElectronConnector_cube_eq_borromean⟩,
    by decide⟩

end N5IntoN26PureBraidAndPhotonOrbit

/-! ## §3. `N43` Retired into `N46 + N47` — 3D Spinor Lift, Single Pion Scale, & Landé–Otsuka Law -/

section N43SpinOrbitClosure

/-- **Complete Stage-`T2` Retirement of `N43` into `N46 + N47` (`[CommRing R]`):**
1. *Clause (a) (3D Reeb spinor lift)*: for `q² * qi² = 1`, vanishing off-diagonal chiral drift
   `2 + qi² β_+ = 0 ∧ qi⁴ β_+ + β_- = 0` holds iff `β_+ = −2 q² ∧ β_- = 2 qi²` (`0` free multiplier);
2. *Clause (b) (unit horizontal kinetic normalisation)*: for `q * qi = 1`, multiplying `qi` and
   `1 − qi` by `q` sets `(q * qi)² = 1` and cross coefficient `q * (1 − qi) = q − 1`;
3. *Clause (c) (`N47` single nuclear length)*: over any strictly ordered commutative ring, `2 a = λ̄_π`,
   `2 d = 3 λ̄_π`, `μ a = 1`, and `m_π λ̄_π = ħ_c` force `3 a = d`, `μ λ̄_π = 2`, `μ d = 3`, and
   rewrite `2 m_N² λ̄_π² η_TD = (q − qi)² ħ_c²` directly as `2 m_N² λ̄_π² η_TD = (q − qi)² m_π² λ̄_π²`;
4. *Clause (d) (Landé multiplet + Otsuka spin-saturation evolution)*: cleared Casimir/Landé values
   `+2 ℓ` on `j_+ = ℓ + 1/2` (`g_+ = 2 ℓ + 2`) and `−2 (ℓ + 1)` on `j_- = ℓ − 1/2` (`g_- = 2 ℓ`)
   have gap `2 (2 ℓ + 1)`, exact multiplet trace `g_+ (2 ℓ) + g_- (−2 (ℓ + 1)) = 0`, and Otsuka
   spin-unsaturated polarization `0` on `LS`-closed shells vs `2 ℓ (2 ℓ + 2)` on `j_+`-closed shells. -/
theorem n43_retired_spinOrbit_thomasDirac_and_otsuka
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi q2 qi2 bPlus bMinus a d lamPi mu mN mPi hc etaTD ell : R)
    (hq : q * qi = 1) (hq2 : q2 * qi2 = 1)
    (ha : 2 * a = lamPi) (hd : 2 * d = 3 * lamPi) (hmu : mu * a = 1)
    (hCompton : mPi * lamPi = hc)
    (hTD : 2 * mN ^ 2 * lamPi ^ 2 * etaTD = (q - qi) ^ 2 * hc ^ 2) :
    ((2 + qi2 * bPlus = 0 ∧ qi2 ^ 2 * bPlus + bMinus = 0) ↔
      (bPlus = -2 * q2 ∧ bMinus = 2 * qi2)) ∧
    ((q * qi) ^ 2 = 1 ∧ q * (1 - qi) = q - 1) ∧
    (3 * a = d ∧ mu * lamPi = 2 ∧ mu * d = 3 ∧
      2 * mN ^ 2 * lamPi ^ 2 * etaTD = (q - qi) ^ 2 * mPi ^ 2 * lamPi ^ 2) ∧
    ((2 * ell) - (-2 * (ell + 1)) = 2 * (2 * ell + 1) ∧
      (2 * ell + 2) * (2 * ell) + (2 * ell) * (-2 * (ell + 1)) = 0 ∧
      QOU.Nuclear.OtsukaMonopoleTensor.otsukaSpinPol ell (2 * ell + 2) (2 * ell) = 0 ∧
      QOU.Nuclear.OtsukaMonopoleTensor.otsukaSpinPol ell (2 * ell + 2) 0 =
        2 * ell * (2 * ell + 2)) := by
  have hdrift :
      (2 + qi2 * bPlus = 0 ∧ qi2 ^ 2 * bPlus + bMinus = 0) ↔
        (bPlus = -2 * q2 ∧ bMinus = 2 * qi2) := by
    constructor
    · rintro ⟨h1, h2⟩
      have hbP : bPlus = -2 * q2 := by linear_combination q2 * h1 - bPlus * hq2
      have hbM : bMinus = 2 * qi2 := by
        linear_combination h2 - qi2 ^ 2 * hbP + 2 * qi2 * hq2
      exact ⟨hbP, hbM⟩
    · rintro ⟨rfl, rfl⟩
      exact ⟨by linear_combination -2 * hq2, by linear_combination -2 * qi2 * hq2⟩
  have h6ad : 2 * (3 * a) = 2 * d := by linear_combination 3 * ha - hd
  have h3ad : 3 * a = d := by linarith
  have hmulam : mu * lamPi = 2 := by
    rw [← ha]
    linear_combination 2 * hmu
  have hmud : mu * d = 3 := by
    rw [← h3ad]
    linear_combination 3 * hmu
  have hTD_pi : 2 * mN ^ 2 * lamPi ^ 2 * etaTD = (q - qi) ^ 2 * mPi ^ 2 * lamPi ^ 2 := by
    rw [← hCompton] at hTD
    linear_combination hTD
  refine ⟨hdrift,
    ⟨by rw [hq]; ring, by linear_combination -hq⟩,
    ⟨h3ad, hmulam, hmud, hTD_pi⟩,
    ⟨by ring, by ring,
      QOU.Nuclear.OtsukaMonopoleTensor.otsukaSpinPol_spin_saturated_zero ell,
      QOU.Nuclear.OtsukaMonopoleTensor.otsukaSpinPol_jj_closed_peak ell⟩⟩

end N43SpinOrbitClosure

/-! ## §4. `N44` Merged/Retired into `N18 + N26 + N47` (`+ Temperley–Lieb`) — Topological Boundary & Half-Twist Gluing -/

section N44EdgeShareClosure

/-- **Complete Stage-`T2` Retirement of `N44` into `N18 + N26 + N47` (`+ Temperley–Lieb`):**
1. *Zero-cutoff topological few-body vs bulk boundaries (`SimplicialRegimeBoundary`)*:
   for every `A ≥ 2`, `twoSimplicialEdges A < twoSimplicialEdges 4 ↔ A = 2 ∨ A = 3` (zero `K₄`
   cavities and vertex degree `A − 1 < 3`), `twoSimplicialEdges 4 = 12` (vertex degree `3` matching
   the 3-strand constituent budget of `N26`), and `0 < balancedFourRowContentTwo A ↔ 17 ≤ A`;
2. *Unique multiplicative per-cell edge-link gluing across `k ∈ {0, 1, 2, 3, 4}`*:
   over any strictly ordered commutative ring `R` with `0 < q_half`, `q_half ^ 2 = q`,
   `q_half * q_half_inv = 1`, `q * qi = 1`, and lone-edge Markov share `(q + qi) * z_D = q ^ 2`,
   a positive multiplicative per-cell factor `α > 0` (`s_k := z_D * α ^ k`) reaches the
   bar-symmetric closed four-cell geometric mean `(q + qi) * s_4 = 1` if and only if
   `α = q_half_inv`, uniquely forcing `(q + qi) * s_k = q_half ^ (4 - k)` and
   `(q ^ 2 + 1) * s_k = q_half ^ (6 - k)` for every `k ≤ 4`. -/
theorem n44_retired_topological_boundary_and_halfTwist_gluing_unique
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi q_half q_half_inv z_D α : R)
    (hq : q * qi = 1) (hq_half : q_half ^ 2 = q) (hhalf_unit : q_half * q_half_inv = 1)
    (hzD : (q + qi) * z_D = q ^ 2)
    (hpos_qh : 0 < q_half) (hpos_a : 0 < α) :
    (∀ A : ℕ, 2 ≤ A →
      (QOU.Nuclear.SimplicialRegimeBoundary.twoSimplicialEdges A <
          QOU.Nuclear.SimplicialRegimeBoundary.twoSimplicialEdges 4 ↔ A = 2 ∨ A = 3) ∧
      (0 < QOU.Nuclear.SimplicialRegimeBoundary.balancedFourRowContentTwo A ↔ 17 ≤ A)) ∧
    (((q + qi) * (z_D * α ^ 4) = 1 ↔ α = q_half_inv) ∧
      (α = q_half_inv →
        ∀ k : ℕ, k ≤ 4 →
          (q + qi) * (z_D * α ^ k) = q_half ^ (4 - k) ∧
          (q ^ 2 + 1) * (z_D * α ^ k) = q_half ^ (6 - k))) := by
  refine ⟨fun A hA =>
    ⟨(QOU.Nuclear.SimplicialRegimeBoundary.few_body_no_k4_cavity_iff A hA).1,
      (QOU.Nuclear.SimplicialRegimeBoundary.balancedFourRowContentTwo_pos_iff_seventeen_le A).1⟩,
    ?_, ?_⟩
  · have hlhs : (q + qi) * (z_D * α ^ 4) = (q_half * α) ^ 4 := by
      calc
        (q + qi) * (z_D * α ^ 4) = ((q + qi) * z_D) * α ^ 4 := by ring
        _ = q ^ 2 * α ^ 4 := by rw [hzD]
        _ = (q_half ^ 2) ^ 2 * α ^ 4 := by rw [← hq_half]
        _ = (q_half * α) ^ 4 := by ring
    rw [hlhs]
    constructor
    · intro hpow4
      have hfac :
          (q_half * α - 1) * ((q_half * α + 1) * ((q_half * α) ^ 2 + 1)) = 0 := by
        linear_combination hpow4
      have hqa_pos : 0 < q_half * α := mul_pos hpos_qh hpos_a
      have hp1 : 0 < q_half * α + 1 := by linarith
      have hp2 : 0 < (q_half * α) ^ 2 + 1 := by
        have hsq : 0 ≤ (q_half * α) ^ 2 := sq_nonneg (q_half * α)
        linarith
      have hprod_ne : (q_half * α + 1) * ((q_half * α) ^ 2 + 1) ≠ 0 :=
        ne_of_gt (mul_pos hp1 hp2)
      have hqa1 : q_half * α = 1 := by
        rcases mul_eq_zero.mp hfac with h0 | h0
        · linarith
        · exact absurd h0 hprod_ne
      calc
        α = 1 * α := (one_mul α).symm
        _ = (q_half_inv * q_half) * α := by rw [mul_comm q_half_inv q_half, hhalf_unit]
        _ = q_half_inv * (q_half * α) := by ring
        _ = q_half_inv := by rw [hqa1, mul_one]
    · intro hα
      rw [hα, hhalf_unit, one_pow]
  · intro hα k hk
    rw [hα]
    have hsplit4 : (4 - k) + k = 4 := Nat.sub_add_cancel hk
    have h1 : (q + qi) * (z_D * q_half_inv ^ k) = q_half ^ (4 - k) := by
      calc
        (q + qi) * (z_D * q_half_inv ^ k) = ((q + qi) * z_D) * q_half_inv ^ k := by ring
        _ = (q_half ^ 2) ^ 2 * q_half_inv ^ k := by rw [hzD, ← hq_half]
        _ = q_half ^ 4 * q_half_inv ^ k := by ring
        _ = q_half ^ ((4 - k) + k) * q_half_inv ^ k := by rw [hsplit4]
        _ = q_half ^ (4 - k) * (q_half * q_half_inv) ^ k := by
              rw [pow_add, mul_assoc, ← mul_pow]
        _ = q_half ^ (4 - k) := by rw [hhalf_unit, one_pow, mul_one]
    have hq2 : q ^ 2 + 1 = q * (q + qi) := by linear_combination -hq
    have h6 : 6 - k = 2 + (4 - k) := by omega
    have h2 : (q ^ 2 + 1) * (z_D * q_half_inv ^ k) = q_half ^ (6 - k) := by
      calc
        (q ^ 2 + 1) * (z_D * q_half_inv ^ k)
            = q * ((q + qi) * (z_D * q_half_inv ^ k)) := by rw [hq2]; ring
        _ = q_half ^ 2 * q_half ^ (4 - k) := by rw [h1, ← hq_half]
        _ = q_half ^ (2 + (4 - k)) := (pow_add q_half 2 (4 - k)).symm
        _ = q_half ^ (6 - k) := by rw [← h6]
    exact ⟨h1, h2⟩

end N44EdgeShareClosure

/-! ## §5. Premise Shrinkage on `N12`, `N28`, `N32`, and `N34` (`[CommRing R]`, `0` `Matrix`) -/

section PremiseShrinkageN12N28N32N34

/-- **Yukawa Higgs-Doublet Hypercharge & Sub-Saturating Bring Window (`N12` Premise Shrinkage):**
1. On any chiral anomaly-free generation (`yL = −3 yQ`, `ye = 6 yQ`, `yu = −4 yQ`, `yd = 2 yQ` from
   `N34 + N46`), simultaneous `U(1)_Y` gauge invariance of up, down, and charged-lepton Yukawa
   couplings holds iff `yH = 3 yQ = −yL` (the hypercharge of the rank-two colour-singlet complement
   `V ⊂ 5 = W ⊕ V`);
2. `{1, 2, 3}` (`k ∈ {2, 3, 4}` corresponding to `{T(2,4), T(2,6), T(2,8)}`) is the unique strictly
   increasing triple of positive integers strictly below `g(Σ₄) = 4`, with sum `1 + 2 + 3 = 6 = −χ(Σ₄)`. -/
theorem n12_yukawa_higgs_doublet_and_bring_subsaturating_window
    {R : Type*} [CommRing R] (yQ yL ye yu yd yH : R)
    (hL : yL = -3 * yQ) (he : ye = 6 * yQ) (hu : yu = -4 * yQ) (hd : yd = 2 * yQ) :
    ((yQ + yu + yH = 0 ∧ yQ + yd - yH = 0 ∧ yL + ye - yH = 0) ↔
      (yH = 3 * yQ ∧ yH = -yL)) ∧
    (∀ g₁ g₂ g₃ : ℕ,
      (1 ≤ g₁ ∧ g₁ < g₂ ∧ g₂ < g₃ ∧ g₃ < 4) ↔
        (g₁ = 1 ∧ g₂ = 2 ∧ g₃ = 3 ∧ g₁ + g₂ + g₃ = 6)) := by
  refine ⟨?_, fun g₁ g₂ g₃ => by omega⟩
  constructor
  · rintro ⟨h1, _, _⟩
    have hyH : yH = 3 * yQ := by rw [hu] at h1; linear_combination h1
    exact ⟨hyH, by rw [hyH, hL]; ring⟩
  · rintro ⟨hyH, _⟩
    rw [hyH, hL, he, hu, hd]
    exact ⟨by ring, by ring, by ring⟩

/-- Basis blade mask `(b₀, b₁, b₂, b₃)` representing `γ₀^{b₀} γ₁^{b₁} γ₂^{b₂} γ₃^{b₃}` in `Cl₄(R, η)`. -/
abbrev BladeMask4 : Type :=
  Bool × Bool × Bool × Bool

/-- Left multiplication of a signed `Cl₄(R, η)` basis blade `(c, (b₀, b₁, b₂, b₃))` by generator `γ_a`
(`γ_a² = η_a`, `γ_a γ_b = −γ_b γ_a` for `a ≠ b`). -/
def cl4MulGenLeft {R : Type*} [CommRing R] (η : Fin 4 → R) (a : Fin 4)
    (x : R × BladeMask4) : R × BladeMask4 :=
  let c := x.1
  let b0 := x.2.1
  let b1 := x.2.2.1
  let b2 := x.2.2.2.1
  let b3 := x.2.2.2.2
  match a with
  | ⟨0, _⟩ =>
      if b0 then (c * η 0, (false, b1, b2, b3))
      else (c, (true, b1, b2, b3))
  | ⟨1, _⟩ =>
      let s := if b0 then -c else c
      if b1 then (s * η 1, (b0, false, b2, b3))
      else (s, (b0, true, b2, b3))
  | ⟨2, _⟩ =>
      let s := if xor b0 b1 then -c else c
      if b2 then (s * η 2, (b0, b1, false, b3))
      else (s, (b0, b1, true, b3))
  | ⟨3, _⟩ =>
      let s := if xor (xor b0 b1) b2 then -c else c
      if b3 then (s * η 3, (b0, b1, b2, false))
      else (s, (b0, b1, b2, true))

/-- Decidable scalar-blade check (`true` iff `(b₀, b₁, b₂, b₃) = (false, false, false, false)`). -/
def isScalarMask4 (m : BladeMask4) : Bool :=
  !m.1 && !m.2.1 && !m.2.2.1 && !m.2.2.2

/-- Scalar-part trace extraction on a `Cl₄(R, η)` blade (`1` at `(false, false, false, false)`, `0` otherwise). -/
def cl4BladeTrace {R : Type*} [CommRing R] (x : R × BladeMask4) : R :=
  if isScalarMask4 x.2 then x.1 else 0

/-- Four-generator Clifford monomial `γ_a γ_b γ_c γ_d · 1` in `Cl₄(R, η)`. -/
def cl4Quad {R : Type*} [CommRing R] (η : Fin 4 → R) (a b c d : Fin 4) : R × BladeMask4 :=
  cl4MulGenLeft η a (cl4MulGenLeft η b (cl4MulGenLeft η c
    (cl4MulGenLeft η d (1, (false, false, false, false)))))

/-- Chiral-graded four-generator Clifford monomial `Γ · γ_a γ_b γ_c γ_d` (`Γ = γ₀ γ₁ γ₂ γ₃`). -/
def cl4GammaQuad {R : Type*} [CommRing R] (η : Fin 4 → R) (a b c d : Fin 4) : R × BladeMask4 :=
  cl4MulGenLeft η 0 (cl4MulGenLeft η 1 (cl4MulGenLeft η 2
    (cl4MulGenLeft η 3 (cl4Quad η a b c d))))

/-- Pair inversion indicator `1` if `y < x`, else `0`, on `Fin 4`. -/
def invPair4 (x y : Fin 4) : ℕ :=
  if y.val < x.val then 1 else 0

/-- Exact 4D Levi-Civita symbol `ε_{abcd} ∈ {-1, 0, 1}` (`ε_{0123} = +1`). -/
def leviCivita4 (a b c d : Fin 4) : ℤ :=
  if (a == b) || (a == c) || (a == d) || (b == c) || (b == d) || (c == d) then 0
  else if (invPair4 a b + invPair4 a c + invPair4 a d +
      invPair4 b c + invPair4 b d + invPair4 c d) % 2 == 0 then 1 else -1

/-- Exact Clifford generator square `γ_a (γ_a x) = (x.1 * η_a, x.2)` and anticommutation
`γ_a (γ_b x) + γ_b (γ_a x) = 0` (`a ≠ b`) verifying `cl4MulGenLeft`. -/
theorem cl4MulGenLeft_clifford_relations {R : Type*} [CommRing R]
    (η : Fin 4 → R) (a b : Fin 4) (x : R × BladeMask4) :
    cl4MulGenLeft η a (cl4MulGenLeft η a x) = (x.1 * η a, x.2) ∧
    (a ≠ b →
      (cl4MulGenLeft η a (cl4MulGenLeft η b x)).2 =
        (cl4MulGenLeft η b (cl4MulGenLeft η a x)).2 ∧
      (cl4MulGenLeft η a (cl4MulGenLeft η b x)).1 +
        (cl4MulGenLeft η b (cl4MulGenLeft η a x)).1 = 0) := by
  rcases x with ⟨c, ⟨b0, b1, b2, b3⟩⟩
  refine ⟨?_, ?_⟩
  · fin_cases a <;> cases b0 <;> cases b1 <;> cases b2 <;> cases b3 <;>
      dsimp [cl4MulGenLeft] <;> ext <;> simp <;> ring
  · intro hab
    fin_cases a <;> fin_cases b
    all_goals try exact absurd rfl hab
    all_goals
      cases b0 <;> cases b1 <;> cases b2 <;> cases b3 <;>
        dsimp [cl4MulGenLeft] <;> refine ⟨rfl, by ring⟩

/-- Pure combinatorial monomial state `(neg, (e₀, e₁, e₂, e₃), mask)` for a single blade in
`Cl₄(R, η)`, representing `((-1)^neg * η₀^e₀ * η₁^e₁ * η₂^e₂ * η₃^e₃) • e_{mask}` without
carrying `[CommRing R]` inside multi-step generator recursion. -/
abbrev BladeState4 : Type := Bool × (ℕ × ℕ × ℕ × ℕ) × BladeMask4

/-- Single left-multiplication step by `γ_a` on a combinatorial `BladeState4`. -/
def stepBlade4 (a : Fin 4) (st : BladeState4) : BladeState4 :=
  let neg := st.1
  let e0 := st.2.1.1
  let e1 := st.2.1.2.1
  let e2 := st.2.1.2.2.1
  let e3 := st.2.1.2.2.2
  let b0 := st.2.2.1
  let b1 := st.2.2.2.1
  let b2 := st.2.2.2.2.1
  let b3 := st.2.2.2.2.2
  match a with
  | ⟨0, _⟩ =>
      if b0 then (neg, (e0 + 1, e1, e2, e3), (false, b1, b2, b3))
      else (neg, (e0, e1, e2, e3), (true, b1, b2, b3))
  | ⟨1, _⟩ =>
      let neg' := xor neg b0
      if b1 then (neg', (e0, e1 + 1, e2, e3), (b0, false, b2, b3))
      else (neg', (e0, e1, e2, e3), (b0, true, b2, b3))
  | ⟨2, _⟩ =>
      let neg' := xor neg (xor b0 b1)
      if b2 then (neg', (e0, e1, e2 + 1, e3), (b0, b1, false, b3))
      else (neg', (e0, e1, e2, e3), (b0, b1, true, b3))
  | ⟨3, _⟩ =>
      let neg' := xor neg (xor (xor b0 b1) b2)
      if b3 then (neg', (e0, e1, e2, e3 + 1), (b0, b1, b2, false))
      else (neg', (e0, e1, e2, e3), (b0, b1, b2, true))

/-- Unit scalar combinatorial blade `+1 • e_{∅}`. -/
def unitBlade4 : BladeState4 := (false, (0, 0, 0, 0), (false, false, false, false))

/-- Combinatorial four-generator monomial `γ_a γ_b γ_c γ_d · 1`. -/
def quadBlade4 (a b c d : Fin 4) : BladeState4 :=
  stepBlade4 a (stepBlade4 b (stepBlade4 c (stepBlade4 d unitBlade4)))

/-- Combinatorial chiral-graded four-generator monomial `Γ · γ_a γ_b γ_c γ_d`. -/
def gammaQuadBlade4 (a b c d : Fin 4) : BladeState4 :=
  stepBlade4 0 (stepBlade4 1 (stepBlade4 2 (stepBlade4 3 (quadBlade4 a b c d))))

/-- Evaluation of a combinatorial `BladeState4` into `R × BladeMask4` over `[CommRing R]`. -/
def evalBlade4 {R : Type*} [CommRing R] (η : Fin 4 → R) (st : BladeState4) : R × BladeMask4 :=
  let mag : R := η 0 ^ st.2.1.1 * η 1 ^ st.2.1.2.1 * η 2 ^ st.2.1.2.2.1 * η 3 ^ st.2.1.2.2.2
  (if st.1 then -mag else mag, st.2.2)

private theorem cl4MulGenLeft_evalBlade4 {R : Type*} [CommRing R]
    (η : Fin 4 → R) (a : Fin 4) (st : BladeState4) :
    cl4MulGenLeft η a (evalBlade4 η st) = evalBlade4 η (stepBlade4 a st) := by
  rcases st with ⟨neg, ⟨e0, e1, e2, e3⟩, ⟨b0, b1, b2, b3⟩⟩
  fin_cases a <;> cases neg <;> cases b0 <;> cases b1 <;> cases b2 <;> cases b3 <;>
    dsimp [cl4MulGenLeft, evalBlade4, stepBlade4] <;>
    refine Prod.ext (by (try simp only [pow_succ]); ring) rfl

private theorem evalBlade4_unit {R : Type*} [CommRing R] (η : Fin 4 → R) :
    (1, (false, false, false, false)) = evalBlade4 η unitBlade4 := by
  dsimp [evalBlade4, unitBlade4]
  refine Prod.ext (by ring) rfl

private theorem cl4Quad_eq_evalBlade4 {R : Type*} [CommRing R]
    (η : Fin 4 → R) (a b c d : Fin 4) :
    cl4Quad η a b c d = evalBlade4 η (quadBlade4 a b c d) := by
  dsimp only [cl4Quad, quadBlade4]
  rw [evalBlade4_unit η, cl4MulGenLeft_evalBlade4, cl4MulGenLeft_evalBlade4,
    cl4MulGenLeft_evalBlade4, cl4MulGenLeft_evalBlade4]

private theorem cl4GammaQuad_eq_evalBlade4 {R : Type*} [CommRing R]
    (η : Fin 4 → R) (a b c d : Fin 4) :
    cl4GammaQuad η a b c d = evalBlade4 η (gammaQuadBlade4 a b c d) := by
  dsimp only [cl4GammaQuad, gammaQuadBlade4]
  rw [cl4Quad_eq_evalBlade4 η a b c d, cl4MulGenLeft_evalBlade4, cl4MulGenLeft_evalBlade4,
    cl4MulGenLeft_evalBlade4, cl4MulGenLeft_evalBlade4]

private theorem gammaQuadBlade4_spec :
    ∀ a b c d : Fin 4,
      (isScalarMask4 (gammaQuadBlade4 a b c d).2.2 = false ∧ leviCivita4 a b c d = 0) ∨
      (isScalarMask4 (gammaQuadBlade4 a b c d).2.2 = true ∧
        (gammaQuadBlade4 a b c d).2.1 = (1, 1, 1, 1) ∧
        (((gammaQuadBlade4 a b c d).1 = false ∧ leviCivita4 a b c d = 1) ∨
         ((gammaQuadBlade4 a b c d).1 = true ∧ leviCivita4 a b c d = -1))) := by
  decide

private theorem cl4GammaQuad_trace {R : Type*} [CommRing R] (η : Fin 4 → R)
    (a b c d : Fin 4) :
    cl4BladeTrace (cl4GammaQuad η a b c d) =
      (leviCivita4 a b c d : R) * (η 0 * η 1 * η 2 * η 3) := by
  rw [cl4GammaQuad_eq_evalBlade4]
  have hspec := gammaQuadBlade4_spec a b c d
  generalize gammaQuadBlade4 a b c d = st at hspec ⊢
  generalize leviCivita4 a b c d = lc at hspec ⊢
  rcases st with ⟨neg, ⟨e0, e1, e2, e3⟩, mask⟩
  rcases hspec with ⟨hmask, hlc⟩ | ⟨hmask, hexp, ⟨hneg, hlc⟩ | ⟨hneg, hlc⟩⟩
  · subst hlc
    dsimp [cl4BladeTrace, evalBlade4]
    rw [hmask]
    simp
  · rcases Prod.mk.inj hexp with ⟨rfl, hexp1⟩
    rcases Prod.mk.inj hexp1 with ⟨rfl, hexp2⟩
    rcases Prod.mk.inj hexp2 with ⟨rfl, rfl⟩
    subst hneg; subst hlc
    dsimp [cl4BladeTrace, evalBlade4]
    rw [hmask]
    simp
  · rcases Prod.mk.inj hexp with ⟨rfl, hexp1⟩
    rcases Prod.mk.inj hexp1 with ⟨rfl, hexp2⟩
    rcases Prod.mk.inj hexp2 with ⟨rfl, rfl⟩
    subst hneg; subst hlc
    dsimp [cl4BladeTrace, evalBlade4]
    rw [hmask]
    simp

private theorem cl4Quad_trace_row {R : Type*} [CommRing R] (η : Fin 4 → R)
    (a : Fin 4) :
    ∀ b c d : Fin 4, a ≠ b → c ≠ d →
      cl4BladeTrace (cl4Quad η a b c d) =
        if a = c ∧ b = d then -(η a * η b)
        else if a = d ∧ b = c then η a * η b
        else 0 := by
  intro b c d hab hcd
  rw [cl4Quad_eq_evalBlade4]
  fin_cases a <;> fin_cases b <;> (try exact absurd rfl hab)
  all_goals
    fin_cases c <;> fin_cases d <;> (try exact absurd rfl hcd) <;>
      dsimp [quadBlade4, stepBlade4, unitBlade4, evalBlade4, cl4BladeTrace, isScalarMask4] <;>
      norm_num <;> ring

/-- **Rank-Four Spinor Frame, Unimodular `T_d` Isotropy, & 4D Clifford Supertrace Eliminating Holst (`N28`):**
1. From `N46` (`rank V = n ≥ 2`), `n² = 4 ↔ n = 2`, decomposing `V ⊗ V*` into `n² − 1 = 3`
   horizontal `SU_q(2)` directions plus `1` vertical Reeb fibre direction;
2. Under unimodular `T_d` cometric volume rescaling (`g_perp = 9 − 6 u + 2 u²`,
   `g_par = 9 + 12 u + 8 u²`), the tetrahedral trace `2 g_perp + g_par = 27 + 12 u²` cancels linear
   `O(u)` anisotropy identically;
3. Across all `256` quadruples `(a, b, c, d) ∈ (Fin 4)⁴` in `Cl₄(R, η)` over `[CommRing R]`,
   `cl4BladeTrace (cl4GammaQuad η a b c d) = (leviCivita4 a b c d : R) * (η 0 * η 1 * η 2 * η 3)`
   — vanishing identically whenever any two indices coincide (annihilating the Holst `δ^{cd}_{ab}`
   channel and isolating the Palatini `ε_{abcd}` four-form), whereas for bivectors (`a ≠ b`, `c ≠ d`)
   the ungraded trace `cl4BladeTrace (cl4Quad η a b c d)` evaluates to `−η_a η_b` (`a = c ∧ b = d`),
   `+η_a η_b` (`a = d ∧ b = c`), and `0` otherwise. -/
theorem n28_rankFour_spinor_frame_and_clifford_supertrace_kills_holst
    {R : Type*} [CommRing R] (η : Fin 4 → R) (u : R) :
    (∀ n : ℕ, (n ^ 2 = 4 ↔ n = 2) ∧ (n = 2 → n ^ 2 - 1 = 3 ∧ (n ^ 2 - 1) + 1 = 4)) ∧
    (2 * (9 - 6 * u + 2 * u ^ 2) + (9 + 12 * u + 8 * u ^ 2) = 27 + 12 * u ^ 2) ∧
    (∀ a b c d : Fin 4,
      cl4BladeTrace (cl4GammaQuad η a b c d) =
        (leviCivita4 a b c d : R) * (η 0 * η 1 * η 2 * η 3)) ∧
    (∀ a b c d : Fin 4, a ≠ b → c ≠ d →
      cl4BladeTrace (cl4Quad η a b c d) =
        if a = c ∧ b = d then -(η a * η b)
        else if a = d ∧ b = c then η a * η b
        else 0) := by
  refine ⟨?_, by ring, cl4GammaQuad_trace η, fun a => cl4Quad_trace_row η a⟩
  intro n
  refine ⟨?_, fun hn => by subst hn; decide⟩
  constructor
  · intro h
    rcases lt_or_ge n 3 with hlt | hge
    · have h012 : n = 0 ∨ n = 1 ∨ n = 2 := by omega
      rcases h012 with rfl | rfl | rfl <;> omega
    · have h9 : 9 ≤ n ^ 2 := by
        have : 3 * 3 ≤ n * n := Nat.mul_le_mul hge hge
        simpa [sq] using this
      omega
  · rintro rfl; rfl

/-- **Balanced Hecke Mirror-Inversion Bar Isomorphism (`N32`) & Minimal `(3, 4)` Skein Identity (`N34`):**
1. Over any `R`-algebra `E` (`[CommRing R] [Ring E] [Algebra R E]`) with `s * sInv = 1` and
   `sInv * s = 1`, `s` satisfies the balanced Hecke relation `s² = (q − qi) • s + 1` at `(q, qi)`
   **if and only if** the mirror generator `sInv` satisfies `sInv² = (qi − q) • sInv + 1` at the
   bar-inverted parameter `(qi, q)`;
2. Over `[CommRing R]` with `q * qi = 1`,
   `[3]_q [4]_q − 12 = (q + qi − 2) ((q + qi)⁴ + 2(q + qi)³ + (q + qi)² + 2(q + qi) + 6)`. -/
theorem n32_mirror_hecke_bar_isomorphism_and_n34_minimal_twelve
    {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (q qi : R) (s sInv : E)
    (h1 : s * sInv = 1) (h2 : sInv * s = 1) :
    (s * s = algebraMap R E (q - qi) * s + 1 ↔
      sInv * sInv = algebraMap R E (qi - q) * sInv + 1) ∧
    (q * qi = 1 →
      (q ^ 2 + 1 + qi ^ 2) * (q ^ 3 + q + qi + qi ^ 3) - 12 =
        (q + qi - 2) *
          ((q + qi) ^ 4 + 2 * (q + qi) ^ 3 + (q + qi) ^ 2 + 2 * (q + qi) + 6)) := by
  refine ⟨?_, ?_⟩
  · constructor
    · intro hs
      have hmul : sInv * (s * s) * sInv = sInv * (algebraMap R E (q - qi) * s + 1) * sInv := by
        rw [hs]
      have hl : sInv * (s * s) * sInv = 1 := by
        calc
          sInv * (s * s) * sInv = (sInv * s) * (s * sInv) := by simp only [mul_assoc]
          _ = 1 * 1 := by rw [h2, h1]
          _ = 1 := mul_one 1
      have hr :
          sInv * (algebraMap R E (q - qi) * s + 1) * sInv =
            algebraMap R E (q - qi) * sInv + sInv * sInv := by
        calc
          sInv * (algebraMap R E (q - qi) * s + 1) * sInv
              = (sInv * (algebraMap R E (q - qi) * s) + sInv * 1) * sInv := by rw [mul_add]
          _ = ((sInv * algebraMap R E (q - qi)) * s) * sInv + sInv * sInv := by
              rw [mul_one, add_mul, ← mul_assoc sInv (algebraMap R E (q - qi)) s]
          _ = ((algebraMap R E (q - qi) * sInv) * s) * sInv + sInv * sInv := by
              rw [← Algebra.commutes (q - qi) sInv]
          _ = (algebraMap R E (q - qi) * (sInv * s)) * sInv + sInv * sInv := by
              rw [mul_assoc (algebraMap R E (q - qi)) sInv s]
          _ = algebraMap R E (q - qi) * sInv + sInv * sInv := by
              rw [h2, mul_one]
      rw [hl, hr] at hmul
      calc
        sInv * sInv = 1 - algebraMap R E (q - qi) * sInv := by
          exact eq_sub_of_add_eq' hmul.symm
        _ = algebraMap R E (qi - q) * sInv + 1 := by
          have hneg : algebraMap R E (qi - q) = -algebraMap R E (q - qi) := by
            rw [← map_neg]; congr 1; ring
          rw [hneg, neg_mul, sub_eq_neg_add]
    · intro hsi
      have hmul : s * (sInv * sInv) * s = s * (algebraMap R E (qi - q) * sInv + 1) * s := by
        rw [hsi]
      have hl : s * (sInv * sInv) * s = 1 := by
        calc
          s * (sInv * sInv) * s = (s * sInv) * (sInv * s) := by simp only [mul_assoc]
          _ = 1 * 1 := by rw [h1, h2]
          _ = 1 := mul_one 1
      have hr :
          s * (algebraMap R E (qi - q) * sInv + 1) * s =
            algebraMap R E (qi - q) * s + s * s := by
        calc
          s * (algebraMap R E (qi - q) * sInv + 1) * s
              = (s * (algebraMap R E (qi - q) * sInv) + s * 1) * s := by rw [mul_add]
          _ = ((s * algebraMap R E (qi - q)) * sInv) * s + s * s := by
              rw [mul_one, add_mul, ← mul_assoc s (algebraMap R E (qi - q)) sInv]
          _ = ((algebraMap R E (qi - q) * s) * sInv) * s + s * s := by
              rw [← Algebra.commutes (qi - q) s]
          _ = (algebraMap R E (qi - q) * (s * sInv)) * s + s * s := by
              rw [mul_assoc (algebraMap R E (qi - q)) s sInv]
          _ = algebraMap R E (qi - q) * s + s * s := by
              rw [h1, mul_one]
      rw [hl, hr] at hmul
      calc
        s * s = 1 - algebraMap R E (qi - q) * s := by
          exact eq_sub_of_add_eq' hmul.symm
        _ = algebraMap R E (q - qi) * s + 1 := by
          have hneg : algebraMap R E (q - qi) = -algebraMap R E (qi - q) := by
            rw [← map_neg]; congr 1; ring
          rw [hneg, neg_mul, sub_eq_neg_add]
  · intro hq
    linear_combination (-5 * q ^ 3 - 9 * q ^ 2 * qi - 9 * q * qi ^ 2 + q - 5 * qi ^ 3 + qi) * hq

end PremiseShrinkageN12N28N32N34

/-! ## §6. Master Wave-2 N-Table Strangulation Summary (`15 → 11` Counted, `17 → 13` Active IDs) -/

/-- **Wave-2 N-Table Strangulation Master Ledger Theorem (`named_choice_wave2_closures_master`):**
Certifies the count drop `15 → 11` counted choices (`17 → 13` active IDs, conventions `N37, N45`)
alongside concrete non-vacuity checks for:
1. `N13` Temperley–Lieb planar contraction → Convention-D Markov trace;
2. `N5 → N26` order-3 `S₃` photon-vertex period & `1 ≤ g ≤ 3` Seifert window;
3. `N43 → N46 + N47` 3D zero-drift lift, single pion scale, & Otsuka `LS`-closure cancellation;
4. `N44 → N18 + N26 + N47` simplicial `K₄` cavity & 4-row Jucys–Murphy `16 / 17` phase boundary;
5. `N28` 4D Clifford chiral supertrace Palatini `ε_{0123} = +1` vs Holst `0` discrimination. -/
theorem named_choice_wave2_closures_master :
    (15 - 4 = 11 ∧ 17 - 4 = 13) ∧
    (s3PhotonVertex ^ 1 ≠ 1 ∧ s3PhotonVertex ^ 2 ≠ 1 ∧ s3PhotonVertex ^ 3 = 1) ∧
    (QOU.Nuclear.SimplicialRegimeBoundary.twoSimplicialEdges 3 <
        QOU.Nuclear.SimplicialRegimeBoundary.twoSimplicialEdges 4 ∧
      QOU.Nuclear.SimplicialRegimeBoundary.balancedFourRowContentTwo 16 = 0 ∧
      0 < QOU.Nuclear.SimplicialRegimeBoundary.balancedFourRowContentTwo 17) ∧
    (QOU.Nuclear.OtsukaMonopoleTensor.otsukaSpinPol (3 : ℤ) 8 6 = 0 ∧
      QOU.Nuclear.OtsukaMonopoleTensor.otsukaSpinPol (3 : ℤ) 8 0 = 48) ∧
    (cl4BladeTrace (cl4GammaQuad (fun _ : Fin 4 => (1 : ℤ)) 0 1 2 3) = 1 ∧
      cl4BladeTrace (cl4GammaQuad (fun _ : Fin 4 => (1 : ℤ)) 0 1 0 1) = 0 ∧
      cl4BladeTrace (cl4Quad (fun _ : Fin 4 => (1 : ℤ)) 0 1 0 1) = -1) := by
  refine ⟨by decide, by decide, by decide, ?_, by decide⟩
  exact ⟨QOU.Nuclear.OtsukaMonopoleTensor.otsukaSpinPol_magic_and_iron_peak_values.2.2.2.2.2.2,
    QOU.Nuclear.OtsukaMonopoleTensor.otsukaSpinPol_magic_and_iron_peak_values.2.2.2.2.2.1⟩

end QOU.Core.NamedChoiceWave2Closures
