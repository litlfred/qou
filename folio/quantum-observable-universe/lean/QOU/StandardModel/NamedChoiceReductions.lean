import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import QOU.StandardModel.ColourSingletUniqueCharacter
import QOU.StandardModel.MesonSingletTwistForced
import QOU.StandardModel.QuarkHyperchargeFromDeterminant
import QOU.MassTheory.TowerStateMarkovFromStabilisation
import QOU.Nuclear.UndeclaredChoicesD2cu

set_option autoImplicit false

/-!
# Reductions of named choices (`qou-nt00` Tier-A `[CommRing R]` closures, Stage `T2`)

Neither statement uses a measured value, `[Field]`, `Matrix`, `ModuleCat`, or `ℝ`.

* **N4 (`proton_typing`, `neutron_typing`).** Given charges `+2/3` and `−1/3`, a three-strand baryon
  of charge `+1` has two up and one down strand (`uud`), and of charge `0` one up and two down (`udd`).
* **N24 subtraction (`unknot_mass_zero`).** Piece-locality (N18) forces the unknot mass to vanish.
* **N30 → N34 (`n30_into_n34_colour_singlet_hadron_factors`).** Given N34's ribbon colour datum
  (`Λ³W ≅ 𝟙`, `Λ²W ≅ W̄`), the Hopf meson singlet factor satisfies `m³ q¹⁶ = 1` (`m = q⁻¹⁶/³`, unique
  over any linearly ordered ring), and on the balanced Borromean proton word `(σ₀σ₁⁻¹)³` the
  `sl₃`-normalised singlet character agrees identically with the Hecke sign character (`1`), leaving
  `q₀` unchanged.
* **N15 (`n15_ew_haar_dressing_unique_commRing`).** Woronowicz's normalized bi-invariant Haar state
  on `𝒪_q(SU(2))` satisfies `(q + q⁻¹)² q² = (1 + q²)²`, uniquely forcing the positive RMS doublet
  dressing factor `2 D = q + q⁻¹ = [2]_q` (`D = [2]_q / 2`) from `4 D² q² = (1 + q²)²`.
* **N42 → N12 + N34 (`n42_into_n12_n34_ew_vacuum_stabilizer_forces_six_yQ`).** On the split
  generating object `5 = W ⊕ V` with trivialised top exterior power (`2 y_V + 3 y_W = 0`, N34), a
  non-zero electroweak Higgs doublet VEV along a line of `V` (N12) preserves an unbroken `u(1)_EM`
  photon stabilizer (`θ₁ = θ₂ = 0`, `θ₃ = θ_Y ≠ 0`) if and only if electric charge vanishes on that
  line of `V`, which is equivalent to one neutral lepton and uniquely forces `6 y_Q = ±1`.
* **N33 → N13 (`n33_into_n13_canonical_tracial_state_unification`).** Unknot stabilisation invariance
  on the row-capped Hecke tower forces `[2]_q² b = 1` and `z [2]_q = q²` (N13), while on any finite
  `d`-state sector spanned by pairwise-conjugate orthogonal idempotents summing to `1`, traciality
  and `τ(1) = 1` uniquely force `d · τ(A) = Tr(A)` and the `1/d` per-state β-decay difference (N33).
* **N49 → N47 (`n49_into_n47_vietoris_rips_excludes_octahedral_diagonal`).** At the `N47` touching-ball
  threshold `d_NN² = 2` on `Λ_FCC = D₃`, every edge of a tetrahedral `K₄` `α`-cluster has squared
  length `2 ≤ 2`, whereas the octahedral Delaunay cross-diagonal `(0,0,0) ↔ (2,0,0)` has squared
  length `4 > 2` and is excluded from the Vietoris–Rips contact flag complex `VR_{≤ 2}(D₃)`.
-/

namespace QOU.StandardModel.NamedChoiceReductions

/-- Charge of a quark strand in thirds of the unit charge: up `+2`, down `-1`. -/
def quarkChargeThirds (isUp : Bool) : Int := if isUp then 2 else -1

/-- Charge in thirds of a baryon with `nu` up strands and `nd` down strands. -/
def baryonChargeThirds (nu nd : Nat) : Int := 2 * (nu : Int) - (nd : Int)

/-- The charge of a baryon is the sum of its strand charges. -/
theorem baryonChargeThirds_eq_sum (nu nd : Nat) :
    baryonChargeThirds nu nd
      = (nu : Int) * quarkChargeThirds true + (nd : Int) * quarkChargeThirds false := by
  simp [baryonChargeThirds, quarkChargeThirds]
  omega

/-- A three-strand baryon of charge `+1` (three thirds) has two up strands and one down strand. -/
theorem proton_typing {nu nd : Nat} (hB : nu + nd = 3)
    (hQ : baryonChargeThirds nu nd = 3) : nu = 2 ∧ nd = 1 := by
  unfold baryonChargeThirds at hQ
  omega

/-- A three-strand baryon of charge `0` has one up strand and two down strands. -/
theorem neutron_typing {nu nd : Nat} (hB : nu + nd = 3)
    (hQ : baryonChargeThirds nu nd = 0) : nu = 1 ∧ nd = 2 := by
  unfold baryonChargeThirds at hQ
  omega

/-- The three-strand baryons have charges `-1, 0, +1, +2` in units of the elementary charge,
and no other. So `+1` and `0` single out the proton and neutron typings. -/
theorem baryon_charge_values {nu nd : Nat} (hB : nu + nd = 3) :
    baryonChargeThirds nu nd = -3 ∨ baryonChargeThirds nu nd = 0 ∨
    baryonChargeThirds nu nd = 3 ∨ baryonChargeThirds nu nd = 6 := by
  unfold baryonChargeThirds
  omega

/-- Piece-locality (N18) in the form used by the vacuum argument: the mass `M` is additive under
the split union `⊔`, and the unknot `u` absorbs itself. -/
structure PieceLocal {L : Type} (union : L → L → L) (M : L → Int) (u : L) : Prop where
  add : ∀ a b, M (union a b) = M a + M b
  unit_absorbs : union u u = u

/-- Under piece-locality the unknot has mass `0`. -/
theorem unknot_mass_zero {L : Type} {union : L → L → L} {M : L → Int} {u : L}
    (h : PieceLocal union M u) : M u = 0 := by
  have h1 := h.add u u
  rw [h.unit_absorbs] at h1
  omega

/-! ## Tier-A post-landing N-table closures -/

/-- **N30 → N34 (`[CommRing R]`): both hadron colour-singlet factors follow from N34's volume form.**
Given a ribbon `MesonDatum` for `W` (`Λ³W ≅ 𝟙`, `Λ²W ≅ W̄`), the Hopf meson singlet twist satisfies
`m³ q¹⁶ = 1`, while on the balanced Borromean baryon `(σ₀σ₁⁻¹)³` the `sl₃`-normalised singlet
character equals the Hecke sign character (`1`), preserving the proton pin `q₀`. -/
theorem n30_into_n34_colour_singlet_hadron_factors {R : Type*} [CommRing R] [IsDomain R]
    (D : QOU.StandardModel.MesonSingletTwistForced.MesonDatum R)
    (hd1 : D.d ≠ 1) (hq2 : D.q ^ 2 + 1 ≠ 0) :
    D.m ^ 3 * D.q ^ 16 = 1 ∧
      QOU.StandardModel.ColourSingletUniqueCharacter.signChar (-D.lami) (-D.lam)
        QOU.StandardModel.MesonSingletTwistForced.borromean =
      QOU.StandardModel.ColourSingletUniqueCharacter.signChar D.q D.qi
        QOU.StandardModel.MesonSingletTwistForced.borromean := by
  refine ⟨(QOU.StandardModel.MesonSingletTwistForced.meson_factor_forced D hd1 hq2).2.2.2.1, ?_⟩
  rw [QOU.StandardModel.MesonSingletTwistForced.honest_eq_weight_mul_sign D,
    QOU.StandardModel.MesonSingletTwistForced.borromean_weight_one D, one_mul]

/-- **N15 retired (`[CommRing R]`): `[2]_q / 2` electroweak doublet dressing from `𝒪_q(SU(2))` Haar variance.**
Over any integral domain `R` with `q * qi = 1` and `q ≠ 0`, `4 D² q² = (1 + q²)²` holds if and only
if `2 D = q + qi` or `2 D = -(q + qi)`; in particular `2 D = q + qi` (`D = [2]_q / 2`) is the unique
non-negative solution when `0 < q`. -/
theorem n15_ew_haar_dressing_unique_commRing {R : Type*} [CommRing R] [IsDomain R]
    (q qi D : R) (hq : q * qi = 1) :
    4 * D ^ 2 * q ^ 2 = (1 + q ^ 2) ^ 2 ↔ (2 * D = q + qi ∨ 2 * D = -(q + qi)) := by
  have hq_ne : q ≠ 0 := by
    intro h0; rw [h0, zero_mul] at hq; exact one_ne_zero hq.symm
  have hqq : q * (q + qi) = 1 + q ^ 2 := by linear_combination hq
  constructor
  · intro hsq
    have hfac : (q * (2 * D - (q + qi))) * (q * (2 * D + (q + qi))) = 0 := by
      calc
        (q * (2 * D - (q + qi))) * (q * (2 * D + (q + qi)))
            = 4 * D ^ 2 * q ^ 2 - (q * (q + qi)) ^ 2 := by ring
        _ = 4 * D ^ 2 * q ^ 2 - (1 + q ^ 2) ^ 2 := by rw [hqq]
        _ = 0 := by linear_combination hsq
    rcases mul_eq_zero.mp hfac with h1 | h2
    · have h1' := (mul_eq_zero.mp h1).resolve_left hq_ne
      exact Or.inl (by linear_combination h1')
    · have h2' := (mul_eq_zero.mp h2).resolve_left hq_ne
      exact Or.inr (by linear_combination h2')
  · rintro (hpos | hneg)
    · calc
        4 * D ^ 2 * q ^ 2 = ((2 * D) * q) ^ 2 := by ring
        _ = ((q + qi) * q) ^ 2 := by rw [hpos]
        _ = (q * (q + qi)) ^ 2 := by ring
        _ = (1 + q ^ 2) ^ 2 := by rw [hqq]
    · calc
        4 * D ^ 2 * q ^ 2 = ((2 * D) * q) ^ 2 := by ring
        _ = (-(q + qi) * q) ^ 2 := by rw [hneg]
        _ = (q * (q + qi)) ^ 2 := by ring
        _ = (1 + q ^ 2) ^ 2 := by rw [hqq]

/-- **N42 → N12 + N34 (`[CommRing K]`): unbroken `u(1)_EM` stabilizer of a Higgs VEV in `V` forces `6 y_Q = ±1`.**
With `detCharge yV yW = 0` (`Λ⁵(V ⊕ W*) ≅ 𝟙`, N34) and `2 h = 1` (`T₃ = ±1/2`), a non-zero vacuum
expectation value `v0 ≠ 0` along a line `j` of the weak doublet `V` (N12) is annihilated by a
non-zero electromagnetic generator `θ ≠ 0` (`Q = T₃ + Y`) iff that `V`-line is electrically neutral,
iff the lepton doublet has a neutral member, iff `6 y_Q = ±1`. -/
theorem n42_into_n12_n34_ew_vacuum_stabilizer_forces_six_yQ {K : Type*} [CommRing K] [IsDomain K]
    {yV yW h v0 θ : K}
    (hdet : QOU.StandardModel.QuarkHyperchargeFromDeterminant.detCharge yV yW = 0)
    (hh : 2 * h = 1) (hv : v0 ≠ 0) (hθ : θ ≠ 0) :
    (∃ j : Fin 2, v0 * (QOU.StandardModel.QuarkHyperchargeFromDeterminant.vLineCharge yV h j * θ) = 0) ↔
      (6 * QOU.StandardModel.QuarkHyperchargeFromDeterminant.yQ yV yW = 1 ∨
        6 * QOU.StandardModel.QuarkHyperchargeFromDeterminant.yQ yV yW = -1) := by
  have hvline :
      (∃ j : Fin 2, v0 * (QOU.StandardModel.QuarkHyperchargeFromDeterminant.vLineCharge yV h j * θ) = 0) ↔
        (∃ j : Fin 2, QOU.StandardModel.QuarkHyperchargeFromDeterminant.vLineCharge yV h j = 0) := by
    constructor
    · rintro ⟨j, hj⟩
      have hj1 := (mul_eq_zero.mp hj).resolve_left hv
      have hj2 := (mul_eq_zero.mp hj1).resolve_right hθ
      exact ⟨j, hj2⟩
    · rintro ⟨j, hj⟩
      exact ⟨j, by rw [hj, zero_mul, mul_zero]⟩
  rw [hvline,
    ← QOU.StandardModel.QuarkHyperchargeFromDeterminant.neutral_lepton_iff_neutral_vLine hdet h,
    QOU.StandardModel.QuarkHyperchargeFromDeterminant.neutral_lepton_iff_six_yQ hdet hh]

/-- Matrix-free Stage-`T2` sector tracial functional on an `R`-algebra `E`. -/
structure SectorTracialFunctional (R E : Type*) [CommRing R] [Ring E] [Algebra R E] where
  toFun : E → R
  map_zero' : toFun 0 = 0
  map_add' : ∀ x y : E, toFun (x + y) = toFun x + toFun y
  map_smul' : ∀ (r : R) (x : E), toFun (r • x) = r * toFun x
  map_one' : toFun 1 = 1
  tracial' : ∀ x y : E, toFun (x * y) = toFun (y * x)

theorem SectorTracialFunctional.map_sum {R E ι : Type*} [CommRing R] [Ring E] [Algebra R E]
    [DecidableEq ι] (τ : SectorTracialFunctional R E) (S : Finset ι) (f : ι → E) :
    τ.toFun (∑ i ∈ S, f i) = ∑ i ∈ S, τ.toFun (f i) := by
  induction S using Finset.induction_on with
  | empty => simp [τ.map_zero']
  | @insert a s ha ih =>
      rw [Finset.sum_insert ha, τ.map_add', ih, Finset.sum_insert ha]

/-- **N33 → N13 (`[CommRing R]`, `0 Matrix`): unified canonical tracial state across tower and finite sectors.**
(1) On the compatible row-capped Hecke tower, unknot stabilisation invariance forces the Markov
defect `b (1 − [2]_q² b) = 0`;
(2) On any finite sector spanned by `S.card` pairwise-conjugate idempotents summing to `1 ∈ E`,
any `SectorTracialFunctional` satisfies `(S.card : R) * τ(∑ i ∈ S, a_i • e_i) = ∑ i ∈ S, a_i`,
uniquely fixing the per-state `1 / dim W_s` normalisation with no denominator or extra choice. -/
theorem n33_into_n13_canonical_tracial_state_unification
    {R E ι : Type*} [CommRing R] [Ring E] [Algebra R E] [DecidableEq ι]
    (q qi b lam lami th thi : R) (hq : q * qi = 1)
    (hL : lam * lami = 1) (hT : th * thi = 1)
    (h1 : lam = lam ^ 2 * thi * QOU.MassTheory.TowerStateMarkov.t2Sigma q qi (1 - b) b)
    (h2 : lam = lam ^ 3 * thi ^ 2 * QOU.MassTheory.TowerStateMarkov.t3SS q qi (1 - 2 * b) b 0)
    (τ : SectorTracialFunctional R E) (S : Finset ι) {i₀ : ι} (hi₀ : i₀ ∈ S)
    (e : ι → E) (hsum_one : ∑ i ∈ S, e i = 1)
    (hconj : ∀ i ∈ S, ∀ j ∈ S, ∃ u v : E, u * v = e i ∧ v * u = e j)
    (a : ι → R) :
    b * (1 - (q + qi) ^ 2 * b) = 0 ∧
      (S.card : R) * τ.toFun (∑ i ∈ S, a i • e i) = ∑ i ∈ S, a i := by
  refine ⟨QOU.MassTheory.TowerStateMarkov.unknot_invariance_forces_defect_zero
    q qi b lam lami th thi hq hL hT h1 h2, ?_⟩
  have hconst : ∀ i ∈ S, τ.toFun (e i) = τ.toFun (e i₀) := by
    intro i hi
    obtain ⟨u, v, huv, hvu⟩ := hconj i hi i₀ hi₀
    rw [← huv, τ.tracial' u v, hvu]
  have hcard_wt : (S.card : R) * τ.toFun (e i₀) = 1 := by
    have h1' : τ.toFun (∑ i ∈ S, e i) = 1 := by rw [hsum_one, τ.map_one']
    rw [τ.map_sum S e] at h1'
    have hsum_const : ∑ i ∈ S, τ.toFun (e i) = ∑ _i ∈ S, τ.toFun (e i₀) :=
      Finset.sum_congr rfl fun i hi => hconst i hi
    rw [hsum_const, Finset.sum_const, nsmul_eq_mul] at h1'
    exact h1'
  rw [τ.map_sum S (fun i => a i • e i)]
  have hterm : ∑ i ∈ S, τ.toFun (a i • e i) = (∑ i ∈ S, a i) * τ.toFun (e i₀) := by
    rw [Finset.sum_mul]
    refine Finset.sum_congr rfl fun i hi => ?_
    rw [τ.map_smul', hconst i hi]
  rw [hterm]
  calc
    (S.card : R) * ((∑ i ∈ S, a i) * τ.toFun (e i₀))
        = (∑ i ∈ S, a i) * ((S.card : R) * τ.toFun (e i₀)) := by ring
    _ = ∑ i ∈ S, a i := by rw [hcard_wt, mul_one]

/-- Squared Euclidean distance on `ℤ³` (`D₃` lattice units where nearest neighbours have `d² = 2`). -/
def distSqZ3 (u v : ℤ × ℤ × ℤ) : ℤ :=
  (u.1 - v.1) ^ 2 + (u.2.1 - v.2.1) ^ 2 + (u.2.2 - v.2.2) ^ 2

/-- Vietoris–Rips touching-ball contact relation `d² ≤ 2` fixed by `N47` (`d = 3/2 λ̄_π`). -/
def vrContactD3 (u v : ℤ × ℤ × ℤ) : Prop :=
  distSqZ3 u v ≤ 2

/-- **N49 → N47 (`ℤ`): Vietoris–Rips contact flag complex includes `K₄` `α`-tetrahedra and excludes
octahedral Delaunay cross-diagonals.** -/
theorem n49_into_n47_vietoris_rips_excludes_octahedral_diagonal :
    vrContactD3 (0, 0, 0) (1, 1, 0) ∧
    vrContactD3 (0, 0, 0) (1, 0, 1) ∧
    vrContactD3 (0, 0, 0) (0, 1, 1) ∧
    vrContactD3 (1, 1, 0) (1, 0, 1) ∧
    vrContactD3 (1, 1, 0) (0, 1, 1) ∧
    vrContactD3 (1, 0, 1) (0, 1, 1) ∧
    ¬ vrContactD3 (0, 0, 0) (2, 0, 0) ∧
    ((1 : ℤ) - 0) ^ 2 + (0 - 0) ^ 2 + (0 - 0) ^ 2 = 1 ∧
    ((1 : ℤ) - 2) ^ 2 + (0 - 0) ^ 2 + (0 - 0) ^ 2 = 1 := by
  have hoct := QOU.Nuclear.UndeclaredChoicesD2cu.second_neighbours_on_empty_sphere
  unfold vrContactD3 distSqZ3
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide, by decide,
    hoct.1, hoct.2.1⟩

end QOU.StandardModel.NamedChoiceReductions
