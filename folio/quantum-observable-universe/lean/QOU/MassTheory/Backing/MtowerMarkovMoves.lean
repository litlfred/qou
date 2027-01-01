import QOU.MassTheory.MTower.Links12
import QOU.MassTheory.MTower.MarkovRatio
import QOU.MassTheory.MTower.CumulantH3
import QCalculus.BraidKnot.TowerUrsellConnected
import QOU.MassTheory.MTower.MassTowerExact

/-!
# Markov moves, two-slot cumulant, Ursell regrouping (`prop:mtower-markov-moves`)

**(1) Markov moves.** In the slot-ratio setting (`QOU.MTowerF3e.MarkovTower`, a real star algebra
with trace and conditional expectations, here of length `n + 1`), let `s` be a self-adjoint
letter with `s² = 1 + h s` whose expectation obeys the Markov rule `E_n(a s) = w a` for
`a ∈ S_n`, and let the expectations satisfy the tower property `E_k ∘ E_n = E_k` (`k ≤ n`).
Then for `x ∈ S_n`:
* every earlier slot ratio is unchanged, `R_k(x s) = R_k(x)` for `k < n` (when `w ≠ 0`);
* the appended ratio is `R_n(x s) = (1 + h w)/w²`, independent of `x` (when `N x ≠ 0`, `w ≠ 0`).
The inverse letter `s − h` satisfies the same hypotheses with `h ↦ −h`, `w ↦ w − h`
(`move_neg`). At convention D (`h = q − q⁻¹`, `w = q³/(q²+1)`, `w − h = 1/(q(q²+1))`) the two
appended ratios are `ratioPos q = [4] q⁻³` and `ratioNeg q = [4] q³` (`MarkovRatio`), with
`R₊R₋ = [4]²`, `R₊/[4] = (R₋/[4])⁻¹` and equality of `g`-terms for inversion-symmetric `g`.

**(2)** `τ((a + b t₀)(c + d t₁)) = τ(a + b t₀) τ(c + d t₁)` on `H₃` with the Markov weights.

**(3)** Ursell regrouping, the identity-slot and vacuum-shift invariances, and the Möbius pair
coefficient `1` (`TowerUrsellConnected`, `MassTowerExact`).

-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/mtower-markov-moves.md
-/

set_option autoImplicit false

universe u

namespace QOU.MassTheory.Backing.MtowerMarkovMoves

open QOU.MTowerF3e

section Moves

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A] {n : ℕ}
  (T : MarkovTower A (n + 1))

/-- **The Markov move `x ↦ x s`.** -/
theorem move (htower : ∀ k ≤ n, ∀ y, T.E k (T.E n y) = T.E k y)
    (s : A) (h w : ℝ) (hstar : star s = s) (hsq : s * s = 1 + h • s)
    (hmark : ∀ a ∈ T.S n, T.E n (a * s) = w • a) {x : A} (hx : x ∈ T.S n) :
    T.N (x * s) = (1 + h * w) * T.N x ∧
    (w ≠ 0 → ∀ k < n, T.ratio k (x * s) = T.ratio k x) ∧
    (w ≠ 0 → T.N x ≠ 0 → T.ratio n (x * s) = (1 + h * w) / w ^ 2) := by
  have hEk : ∀ k ≤ n, T.E k (x * s) = w • T.E k x := by
    intro k hk
    rw [← htower k hk, hmark x hx, map_smul]
  have hxx : star x * x ∈ T.S n := mul_mem (T.star_mem n hx) hx
  have hN : T.N (x * s) = (1 + h * w) * T.N x := by
    unfold MarkovTower.N MarkovTower.P
    have e1 : star (x * s) * (x * s) = s * ((star x * x) * s) := by
      rw [star_mul, hstar]; simp only [mul_assoc]
    have e2 : T.τ ((star x * x) * s) = w * T.τ (star x * x) := by
      rw [← T.tau_E n, hmark _ hxx, map_smul, smul_eq_mul]
    rw [e1, T.tau_comm, mul_assoc, hsq, mul_add, mul_one, map_add, mul_smul_comm, map_smul,
      smul_eq_mul, e2]
    ring
  refine ⟨hN, fun hw k hk => ?_, fun hw hNx => ?_⟩
  · unfold MarkovTower.ratio
    rw [hEk k (by omega), hEk (k + 1) (by omega), T.N_smul, T.N_smul]
    exact mul_div_mul_left _ _ (pow_ne_zero 2 hw)
  · unfold MarkovTower.ratio
    rw [T.E_top, hEk n le_rfl, T.N_smul, T.E_fix n x hx, hN]
    exact mul_div_mul_right _ _ hNx

/-- **The inverse move `x ↦ x (s − h)`.** The letter `s − h` is self-adjoint, satisfies
`(s − h)² = 1 − h (s − h)` and the Markov rule with constant `w − h`. -/
theorem move_neg (htower : ∀ k ≤ n, ∀ y, T.E k (T.E n y) = T.E k y)
    (s : A) (h w : ℝ) (hstar : star s = s) (hsq : s * s = 1 + h • s)
    (hmark : ∀ a ∈ T.S n, T.E n (a * s) = w • a) {x : A} (hx : x ∈ T.S n) :
    T.N (x * (s - h • 1)) = (1 + (-h) * (w - h)) * T.N x ∧
    (w - h ≠ 0 → ∀ k < n, T.ratio k (x * (s - h • 1)) = T.ratio k x) ∧
    (w - h ≠ 0 → T.N x ≠ 0 →
      T.ratio n (x * (s - h • 1)) = (1 + (-h) * (w - h)) / (w - h) ^ 2) := by
  refine move T htower (s - h • 1) (-h) (w - h) ?_ ?_ ?_ hx
  · rw [star_sub, hstar, star_smul, star_trivial, star_one]
  · rw [sub_mul, mul_sub, mul_sub, hsq]
    simp only [smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_smul]
    module
  · intro a ha
    rw [mul_sub, map_sub, hmark a ha, mul_smul_comm, mul_one, map_smul, T.E_fix n a ha,
      sub_smul]

end Moves

section ConventionD

open QOU.SchurWeyl.MTowerF6 QOU.Observations.ElectronRingMassReading

/-- At convention D the positive move appends `(1 + h z)/z² = ratioPos q` and the negative move
`(1 − h z̄)/z̄² = ratioNeg q`, with `z = q³/(q²+1)` and `z̄ = z − h = 1/(q(q²+1))`. -/
theorem convD_appended (q : ℝ) (hq : 0 < q) :
    q ^ 3 / (q ^ 2 + 1) - (q - q⁻¹) = 1 / (q * (q ^ 2 + 1)) ∧
    (1 + (q - q⁻¹) * (q ^ 3 / (q ^ 2 + 1))) / (q ^ 3 / (q ^ 2 + 1)) ^ 2 = ratioPos q ∧
    (1 + (-(q - q⁻¹)) * (q ^ 3 / (q ^ 2 + 1) - (q - q⁻¹))) /
      (q ^ 3 / (q ^ 2 + 1) - (q - q⁻¹)) ^ 2 = ratioNeg q := by
  have hq0 : q ≠ 0 := hq.ne'
  have h2 : q ^ 2 + 1 ≠ 0 := by positivity
  have hzb : q ^ 3 / (q ^ 2 + 1) - (q - q⁻¹) = 1 / (q * (q ^ 2 + 1)) := by
    rw [eq_div_iff (mul_ne_zero hq0 h2)]
    linear_combination q ^ 4 * mul_inv_cancel₀ h2 + (q ^ 2 + 1) * mul_inv_cancel₀ hq0
  refine ⟨hzb, ?_, ?_⟩
  · unfold ratioPos; simp only [Ring.inverse_eq_inv', div_eq_mul_inv]
  · rw [hzb]; unfold ratioNeg; simp only [Ring.inverse_eq_inv', div_eq_mul_inv, one_mul]
    ring

/-- For `q > 0`, `[4]_q = q³ + q + q⁻¹ + q⁻³` is positive, hence a unit. -/
theorem qInt4_pos (q : ℝ) (hq : 0 < q) : 0 < qInt4 q := by
  unfold qInt4
  rw [Ring.inverse_eq_inv']
  positivity

theorem isUnit_qInt4 (q : ℝ) (hq : 0 < q) : IsUnit (qInt4 q) :=
  isUnit_iff_ne_zero.mpr (qInt4_pos q hq).ne'

/-- The closed forms and the `[4]` duality (item 1, second sentence). The duality needs
`[4]_q` to be a unit, which holds since `[4]_q > 0` for `q > 0` (`isUnit_qInt4`). -/
theorem convD_closed_forms (q : ℝ) (hq : 0 < q) :
    ratioPos q = qInt4 q * Ring.inverse (q ^ 3) ∧ ratioNeg q = qInt4 q * q ^ 3 ∧
    ratioPos q = massE q ∧ ratioPos q * ratioNeg q = qInt4 q ^ 2 ∧
    ratioPos q * Ring.inverse (qInt4 q) = Ring.inverse (ratioNeg q * Ring.inverse (qInt4 q)) ∧
    ∀ g : ℝ → ℝ, (∀ t, g t = g (Ring.inverse t)) →
      g (ratioPos q * Ring.inverse (qInt4 q)) = g (ratioNeg q * Ring.inverse (qInt4 q)) := by
  have hu : IsUnit q := isUnit_iff_ne_zero.mpr hq.ne'
  have h2 : IsUnit (q ^ 2 + 1) := isUnit_iff_ne_zero.mpr (by positivity)
  have h4 : IsUnit (qInt4 q) := isUnit_qInt4 q hq
  exact ⟨ratio_pos q hu h2, ratio_neg q hu h2, ratio_pos_eq_massE q hu h2, ratio_mul q hu h2,
    ratio_dual q hu h2 h4, fun g hg => symm_invariant g hg q hu h2 h4⟩

end ConventionD

section Cumulant

open QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.MTowerF2

/-- **Item (2).** The grouped two-slot cumulant vanishes under the Markov weights, over any commutative
ring in which `q`, `q² + 1` and `q⁴ + q² + 1` are units. -/
theorem two_slot_cumulant {R : Type*} [CommRing R] (q qi : R)
    (hq : q * qi = 1) (h2 : IsUnit (q ^ 2 + 1)) (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) (z a b c d : R) :
    markovTrace3 q qi hq h2 (markovWeight0 q z) (markovWeight1 q z) (markovWeight2 q z)
        ((a • (1 : Hecke R q qi 2) + b • σ R q qi 2 0) * (c • 1 + d • σ R q qi 2 1))
      = markovTrace3 q qi hq h2 (markovWeight0 q z) (markovWeight1 q z) (markovWeight2 q z)
          (a • (1 : Hecke R q qi 2) + b • σ R q qi 2 0) *
        markovTrace3 q qi hq h2 (markovWeight0 q z) (markovWeight1 q z) (markovWeight2 q z)
          (c • (1 : Hecke R q qi 2) + d • σ R q qi 2 1) := by
  have hr : markovTrace3 q qi hq h2 (markovWeight0 q z) (markovWeight1 q z) (markovWeight2 q z)
      (c • (1 : Hecke R q qi 2) + d • σ R q qi 2 1) = c + d * z := by
    rw [markovTrace3_add, markovTrace3_smul, markovTrace3_smul,
      markovWeights_markov_σ1 q qi hq h2 h3, markovWeights_one q qi hq h2 h3]
    ring
  rw [markovWeights_two_slot_factor q qi hq h2 h3 z a b c d, hr]

theorem isUnit_sq_add_one (q : ℝ) : IsUnit (q ^ 2 + 1) :=
  isUnit_iff_ne_zero.mpr (by positivity)

theorem isUnit_pow_four_add (q : ℝ) : IsUnit (q ^ 4 + q ^ 2 + 1) :=
  isUnit_iff_ne_zero.mpr (by positivity)

end Cumulant

open QOU.BraidKnot.TowerUrsellConnected in
/-- **Item (3).** Ursell regrouping, identity-slot invariance, vacuum-shift blindness of the
binding, and the Möbius pair coefficient. -/
theorem ursell_regrouping {R : Type*} [CommRing R] :
    (∀ (g : R → R) (V : List R),
      pairSum (fun x y => g (x * y)) V
        = ((V.length : R) - 1) * (V.map g).sum + pairSum (ursell g) V) ∧
    (∀ (f : R → R) (w : R) (V : List R), towerConn f w (1 :: V) = towerConn f w V) ∧
    (∀ (f : R → R) (w c : R) (Vf Va : List R), Vf.length = Va.length →
      tower (fun x => f x - c) w Vf - tower (fun x => f x - c) w Va
        = tower f w Vf - tower f w Va) ∧
    (∀ {ι : Type} [DecidableEq ι] (G : Finset ι → R) (i j : ι),
      G {i, j} = G ∅ + (G {i} - G ∅) + (G {j} - G ∅)
        + 1 * (G {i, j} - G {i} - G {j} + G ∅)) :=
  ⟨pairSum_regroup, towerConn_cons_one, binding_vacuum_blind,
    fun G i j => QOU.MTower.F2Exact.ursell_pair_coefficient_one G i j⟩

open QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.MTowerF2 QOU.SchurWeyl.MTowerF6
  QOU.Observations.ElectronRingMassReading QOU.BraidKnot in
/-- **`prop:mtower-markov-moves`.** At convention D (`h = q − q⁻¹`, `z = q³/(q²+1)`), for a
self-adjoint letter `s` with `s² = 1 + h s` and Markov rule `E_n(a s) = z a`, and `x ∈ S_n`
with `N x ≠ 0`: both moves `x ↦ x s`, `x ↦ x (s − h)` leave `R_k`, `k < n`, unchanged and append
`ratioPos q = [4] q⁻³` and `ratioNeg q = [4] q³` respectively; `R₊ = massE q`, `R₊R₋ = [4]²`,
`R₊/[4]` and `R₋/[4]` are mutually inverse (unconditionally: `[4]_q > 0` for `q > 0`, so it is a
unit, `isUnit_qInt4`), and every inversion-symmetric `g` takes the same value on them; (2) the
two-slot cumulant vanishes; (3) the Ursell identities hold for lists in any commutative ring. -/
theorem mtower_markov_moves {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
    {n : ℕ} (T : MarkovTower A (n + 1)) (htower : ∀ k ≤ n, ∀ y, T.E k (T.E n y) = T.E k y)
    (q : ℝ) (hq : 0 < q) (s : A) (hstar : star s = s) (hsq : s * s = 1 + (q - q⁻¹) • s)
    (hmark : ∀ a ∈ T.S n, T.E n (a * s) = (q ^ 3 / (q ^ 2 + 1)) • a)
    {x : A} (hx : x ∈ T.S n) (hNx : T.N x ≠ 0) :
    (∀ k < n, T.ratio k (x * s) = T.ratio k x ∧
      T.ratio k (x * (s - (q - q⁻¹) • 1)) = T.ratio k x) ∧
    T.ratio n (x * s) = ratioPos q ∧
    T.ratio n (x * (s - (q - q⁻¹) • 1)) = ratioNeg q ∧
    ratioPos q = qInt4 q * Ring.inverse (q ^ 3) ∧ ratioNeg q = qInt4 q * q ^ 3 ∧
    ratioPos q = massE q ∧ ratioPos q * ratioNeg q = qInt4 q ^ 2 ∧
    ratioPos q * Ring.inverse (qInt4 q) = Ring.inverse (ratioNeg q * Ring.inverse (qInt4 q)) ∧
    (∀ g : ℝ → ℝ, (∀ t, g t = g (Ring.inverse t)) →
      g (ratioPos q * Ring.inverse (qInt4 q)) = g (ratioNeg q * Ring.inverse (qInt4 q))) ∧
    (∀ (hq' : q ≠ 0) (z a b c d : ℝ),
      markovTrace3 q q⁻¹ (mul_inv_cancel₀ hq') (isUnit_sq_add_one q)
            (markovWeight0 q z) (markovWeight1 q z) (markovWeight2 q z)
          ((a • (1 : Hecke ℝ q q⁻¹ 2) + b • σ ℝ q q⁻¹ 2 0) * (c • 1 + d • σ ℝ q q⁻¹ 2 1))
        = markovTrace3 q q⁻¹ (mul_inv_cancel₀ hq') (isUnit_sq_add_one q)
            (markovWeight0 q z) (markovWeight1 q z) (markovWeight2 q z)
            (a • (1 : Hecke ℝ q q⁻¹ 2) + b • σ ℝ q q⁻¹ 2 0) *
          markovTrace3 q q⁻¹ (mul_inv_cancel₀ hq') (isUnit_sq_add_one q)
            (markovWeight0 q z) (markovWeight1 q z) (markovWeight2 q z)
            (c • (1 : Hecke ℝ q q⁻¹ 2) + d • σ ℝ q q⁻¹ 2 1)) ∧
    (∀ (R : Type u) [CommRing R],
    (∀ (g : R → R) (V : List R),
      TowerUrsellConnected.pairSum (fun x y => g (x * y)) V
        = ((V.length : R) - 1) * (V.map g).sum + TowerUrsellConnected.pairSum
          (TowerUrsellConnected.ursell g) V) ∧
    (∀ (f : R → R) (w : R) (V : List R),
      TowerUrsellConnected.towerConn f w (1 :: V) = TowerUrsellConnected.towerConn f w V) ∧
    (∀ (f : R → R) (w c : R) (Vf Va : List R), Vf.length = Va.length →
      TowerUrsellConnected.tower (fun x => f x - c) w Vf
          - TowerUrsellConnected.tower (fun x => f x - c) w Va
        = TowerUrsellConnected.tower f w Vf - TowerUrsellConnected.tower f w Va) ∧
    (∀ {ι : Type} [DecidableEq ι] (G : Finset ι → R) (i j : ι),
      G {i, j} = G ∅ + (G {i} - G ∅) + (G {j} - G ∅)
        + 1 * (G {i, j} - G {i} - G {j} + G ∅))) := by
  have hz : q ^ 3 / (q ^ 2 + 1) ≠ 0 := by positivity
  obtain ⟨hzb, hpos, hneg⟩ := convD_appended q hq
  have hzb0 : q ^ 3 / (q ^ 2 + 1) - (q - q⁻¹) ≠ 0 := by rw [hzb]; positivity
  obtain ⟨_, hP1, hP2⟩ := move T htower s _ _ hstar hsq hmark hx
  obtain ⟨_, hN1, hN2⟩ := move_neg T htower s _ _ hstar hsq hmark hx
  refine ⟨fun k hk => ⟨hP1 hz k hk, hN1 hzb0 k hk⟩, by rw [hP2 hz hNx, hpos],
    by rw [hN2 hzb0 hNx, hneg], ?_⟩
  obtain ⟨c1, c2, c3, c4, c5, c6⟩ := convD_closed_forms q hq
  exact ⟨c1, c2, c3, c4, c5, c6, fun hq' => two_slot_cumulant q q⁻¹ (mul_inv_cancel₀ hq')
      (isUnit_sq_add_one q) (isUnit_pow_four_add q), fun _ _ => ursell_regrouping⟩

open QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.MTowerF2 QOU.SchurWeyl.MTowerF6
  QOU.Observations.ElectronRingMassReading QOU.BraidKnot in
/-- **Statement of `prop:mtower-markov-moves`.** The Markov moves `x ↦ x s` and `x ↦ x (s − h)`
leave the slot ratios `R_k`, `k < n`, unchanged and append `ratioPos q = [4] q⁻³` and
`ratioNeg q = [4] q³`; `R₊ = massE q`, `R₊R₋ = [4]²`, `R₊/[4]` and `R₋/[4]` are mutually inverse,
and every inversion-symmetric `g` takes the same value on them. -/
theorem mtower_markov_moves_slot_ratios {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A]
    [StarModule ℝ A]
    {n : ℕ} (T : MarkovTower A (n + 1)) (htower : ∀ k ≤ n, ∀ y, T.E k (T.E n y) = T.E k y)
    (q : ℝ) (hq : 0 < q) (s : A) (hstar : star s = s) (hsq : s * s = 1 + (q - q⁻¹) • s)
    (hmark : ∀ a ∈ T.S n, T.E n (a * s) = (q ^ 3 / (q ^ 2 + 1)) • a)
    {x : A} (hx : x ∈ T.S n) (hNx : T.N x ≠ 0) :
    (∀ k < n, T.ratio k (x * s) = T.ratio k x ∧
      T.ratio k (x * (s - (q - q⁻¹) • 1)) = T.ratio k x) ∧
    T.ratio n (x * s) = ratioPos q ∧
    T.ratio n (x * (s - (q - q⁻¹) • 1)) = ratioNeg q ∧
    ratioPos q = qInt4 q * Ring.inverse (q ^ 3) ∧ ratioNeg q = qInt4 q * q ^ 3 ∧
    ratioPos q = massE q ∧ ratioPos q * ratioNeg q = qInt4 q ^ 2 ∧
    ratioPos q * Ring.inverse (qInt4 q) = Ring.inverse (ratioNeg q * Ring.inverse (qInt4 q)) ∧
    (∀ g : ℝ → ℝ, (∀ t, g t = g (Ring.inverse t)) →
      g (ratioPos q * Ring.inverse (qInt4 q)) = g (ratioNeg q * Ring.inverse (qInt4 q))) := by
  have hz : q ^ 3 / (q ^ 2 + 1) ≠ 0 := by positivity
  obtain ⟨hzb, hpos, hneg⟩ := convD_appended q hq
  have hzb0 : q ^ 3 / (q ^ 2 + 1) - (q - q⁻¹) ≠ 0 := by rw [hzb]; positivity
  obtain ⟨_, hP1, hP2⟩ := move T htower s _ _ hstar hsq hmark hx
  obtain ⟨_, hN1, hN2⟩ := move_neg T htower s _ _ hstar hsq hmark hx
  refine ⟨fun k hk => ⟨hP1 hz k hk, hN1 hzb0 k hk⟩, by rw [hP2 hz hNx, hpos],
    by rw [hN2 hzb0 hNx, hneg], ?_⟩
  exact convD_closed_forms q hq

end QOU.MassTheory.Backing.MtowerMarkovMoves
