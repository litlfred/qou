/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.CurveKnot.CrossingNumberLeGauss
import QOU.Transcendental.BraidKnotOctonion.CurveKnot.RegularLoopInscribed
import QOU.Transcendental.BraidKnotOctonion.CurveKnot.RegularLoopChordArc
import QOU.Transcendental.MathlibExt.TaylorLipschitz
import QOU.Transcendental.MathlibExt.InterpSlope
import QOU.Transcendental.MathlibExt.TripleProductChordBound
import Mathlib.MeasureTheory.Group.Prod
import Mathlib.Data.ZMod.Defs


/-!
# The crossing number of a smooth knot is at most its average crossing number

For a regular closed curve `γ` of period `1` whose derivative is Lipschitz, the Gauss integral

`∫∫_{[0,1)²} |det(γ'(s), γ'(t), γ(t) - γ(s))| / ‖γ(t) - γ(s)‖³ ds dt`

is at least `4π` times the crossing number of the knot type of `γ`
(`crossingNumber_mul_le_lintegral_gauss_curve`; `4π` is `volume.toSphere univ`). This is the
smooth form of the bound of Freedman, He and Wang (Annals of Mathematics 139, 1994, the
average-crossing-number inequality), here with a complete proof.

The proof goes through the equally spaced inscribed polygons `P_N` (`N` vertices
`γ(i/N)`). Once `N` is large they are simple and have the knot type of `γ`
(`IsRegularLoop.exists_knotType_inscribed`), so the polygon bound
(`crossingNumber_mul_le_lintegral_gauss`) holds for each of them. Rescaled to `[0,1)²` the
polygon integrand is the same triple product, built from the edge slope `A_N` in place of `γ'`
and from the polygon point `Y_N` in place of `γ`. The two pass to the limit:

* pointwise, off the diagonal and off the rational lines (a null set), `A_N → γ'` and
  `Y_N → γ` at rates `3L/N` and `2L/N²` (`norm_interp_sub_le`), and the integrand is continuous
  where the chord is nonzero;
* uniformly, the polygon integrand is at most `8 C/κ³`: two equal or adjacent edges give a zero
  determinant, and on edges further apart the chord-arc constant `κ`
  (`IsRegularLoop.exists_chordArc`) and the cubic bound `chord_tripleProduct_bound` apply.

Dominated convergence on `[0,1)²` then carries the bound to the curve.

Archimedean step: T3 crossingNumber_mul_le_lintegral_gauss_curve

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open MeasureTheory Set Filter Topology Fin.CommRing
open scoped ENNReal

set_option maxHeartbeats 1600000 in
theorem crossingNumber_mul_le_lintegral_gauss_curve {γ : ℝ → EuclideanSpace ℝ (Fin 3)}
    (hγ : IsRegularLoop γ) {L : NNReal} (hL : LipschitzWith L (deriv γ))
    {K : Quotient (deltaSetoid (𝕜 := ℝ) (E := Fin 3 → ℝ))}
    (hK : IsKnotTypeOf (fun t => WithLp.ofLp (γ t)) K) :
    (crossingNumber K : ℝ≥0∞) * (volume : Measure (EuclideanSpace ℝ (Fin 3))).toSphere univ ≤
      ∫⁻ q in Ico (0 : ℝ) 1 ×ˢ Ico (0 : ℝ) 1,
        ENNReal.ofReal (|(EuclideanSpace.basisFun (Fin 3) ℝ).toBasis.det
          ![deriv γ q.1, deriv γ q.2, γ q.2 - γ q.1]| / ‖γ q.2 - γ q.1‖ ^ 3) := by
  set bd := (EuclideanSpace.basisFun (Fin 3) ℝ).toBasis.det
  set S : Set (ℝ × ℝ) := Ico (0 : ℝ) 1 ×ˢ Ico (0 : ℝ) 1
  let Γ : ℝ → (Fin 3 → ℝ) := fun t => WithLp.ofLp (γ t)
  -- the curve read in `Fin 3 → ℝ` is a regular loop
  let eL : EuclideanSpace ℝ (Fin 3) →L[ℝ] (Fin 3 → ℝ) :=
    (EuclideanSpace.equiv (Fin 3) ℝ).toContinuousLinearMap
  have heL : ∀ x, eL x = WithLp.ofLp x := fun x => rfl
  have hdΓ : ∀ t, HasDerivAt Γ (WithLp.ofLp (deriv γ t)) t := fun t => by
    have := eL.hasFDerivAt.comp_hasDerivAt t (hγ.differentiable t).hasDerivAt
    simpa [heL] using this
  have hΓ : IsRegularLoop Γ := by
    refine ⟨fun t => by simp only [Γ, hγ.periodic t], fun t => (hdΓ t).differentiableAt, ?_,
      fun t => ?_, fun s hs t ht hst => hγ.injOn hs ht (WithLp.ofLp_injective 2 hst)⟩
    · have : deriv Γ = fun t => eL (deriv γ t) := funext fun t => (hdΓ t).deriv
      rw [this]; exact eL.continuous.comp hγ.continuous_deriv
    · rw [(hdΓ t).deriv]; intro h
      exact hγ.deriv_ne_zero t (WithLp.ofLp_injective 2 (by simpa using h))
  -- the equally spaced inscribed polygons
  let Nr : ℕ → ℝ := fun n => ((n + 2 : ℕ) : ℝ) + 1
  have hNr : ∀ n, 0 < Nr n := fun n => by positivity
  let P : ℕ → Polygon ℝ (Fin 3 → ℝ) := fun n =>
    inscribed Γ (show 2 ≤ n + 2 by omega) (fun i : Fin (n + 2 + 1) => ((i : ℕ) : ℝ) / Nr n)
  let U : ℕ → Set (ℝ × ℝ) := fun n => {q : ℝ × ℝ | q.1 ∈ Ico (0 : ℝ) (((P n).n + 1 : ℕ) : ℝ) ∧
      q.2 ∈ Ico (0 : ℝ) (((P n).n + 1 : ℕ) : ℝ) ∧ Int.fract q.1 ≠ 0 ∧ Int.fract q.2 ≠ 0 ∧
      (P n).idx q.1 ≠ (P n).idx q.2}
  let J : ℕ → ℝ × ℝ → ℝ≥0∞ := fun n q => ENNReal.ofReal (|bd
      ![WithLp.toLp 2 ((P n).v ((P n).next ((P n).idx q.1)) - (P n).v ((P n).idx q.1)),
        WithLp.toLp 2 ((P n).v ((P n).next ((P n).idx q.2)) - (P n).v ((P n).idx q.2)),
        WithLp.toLp 2 ((P n).param q.2) - WithLp.toLp 2 ((P n).param q.1)]| /
      ‖WithLp.toLp 2 ((P n).param q.2) - WithLp.toLp 2 ((P n).param q.1)‖ ^ 3)
  let F : ℕ → ℝ × ℝ → ℝ≥0∞ := fun n q =>
    ENNReal.ofReal (Nr n ^ 2) * (U n).indicator (J n) (Nr n • q)
  let Jγ : ℝ × ℝ → ℝ≥0∞ := fun q => ENNReal.ofReal (|bd ![deriv γ q.1, deriv γ q.2,
    γ q.2 - γ q.1]| / ‖γ q.2 - γ q.1‖ ^ 3)
  -- vertices and the parametrization of `P n`, read on the curve
  have hNz : ∀ n, (((n + 2 + 1 : ℕ) : ℤ) : ℝ) = Nr n := fun n => by simp only [Nr]; push_cast; ring
  have hpv : ∀ n (z : ℤ), WithLp.toLp 2 ((P n).v (z : Fin (n + 2 + 1))) = γ ((z : ℝ) / Nr n) := by
    intro n z
    simp only [P, inscribed, Γ, WithLp.toLp_ofLp]
    have hv : (((z : Fin (n + 2 + 1)) : ℕ) : ℤ) = z % ((n + 2 + 1 : ℕ) : ℤ) := by
      rw [Fin.val_intCast]; exact Int.toNat_of_nonneg (Int.emod_nonneg _ (by omega))
    have h2 := Int.emod_add_mul_ediv z ((n + 2 + 1 : ℕ) : ℤ)
    have h3 : (z : ℝ) = (((((z : Fin (n + 2 + 1)) : ℕ) : ℤ)) : ℝ) +
        ((((n + 2 + 1 : ℕ) : ℤ)) : ℝ) * ((z / ((n + 2 + 1 : ℕ) : ℤ) : ℤ) : ℝ) := by
      rw [hv]; exact_mod_cast h2.symm
    rw [hNz, Int.cast_natCast] at h3
    have hz : (z : ℝ) / Nr n = (((z : Fin (n + 2 + 1)) : ℕ) : ℝ) / Nr n +
        ((z / ((n + 2 + 1 : ℕ) : ℤ) : ℤ) : ℝ) := by
      rw [h3]; field_simp [(hNr n).ne']
    rw [hz]
    have := hγ.periodic.int_mul (z / ((n + 2 + 1 : ℕ) : ℤ))
      ((((z : Fin (n + 2 + 1)) : ℕ) : ℝ) / Nr n)
    rw [mul_one] at this
    exact this.symm
  have hidxz : ∀ n (s : ℝ), (P n).idx s = ((⌊s⌋ : ℤ) : Fin (n + 2 + 1)) := fun n s => rfl
  have hnextz : ∀ n (s : ℝ), (P n).next ((P n).idx s) = ((⌊s⌋ + 1 : ℤ) : Fin (n + 2 + 1)) :=
    fun n s => by rw [← Polygon.idx_add_one, hidxz, Int.floor_add_one]
  have hparam : ∀ n (s : ℝ), WithLp.toLp 2 ((P n).param s) = γ ((⌊s⌋ : ℝ) / Nr n) +
      Int.fract s • (γ (((⌊s⌋ + 1 : ℤ) : ℝ) / Nr n) - γ ((⌊s⌋ : ℝ) / Nr n)) := fun n s => by
    simp only [Polygon.param, WithLp.toLp_add, WithLp.toLp_smul, WithLp.toLp_sub]
    rw [hnextz, hidxz, hpv, hpv]
  have hedge : ∀ n (s : ℝ), WithLp.toLp 2 ((P n).v ((P n).next ((P n).idx s)) -
      (P n).v ((P n).idx s)) =
      γ (((⌊s⌋ + 1 : ℤ) : ℝ) / Nr n) - γ ((⌊s⌋ : ℝ) / Nr n) := fun n s => by
    rw [WithLp.toLp_sub, hnextz, hidxz, hpv, hpv]
  -- the rescaled polygon objects on the curve
  let aS : ℕ → ℝ → ℝ := fun n σ => (⌊Nr n * σ⌋ : ℝ) / Nr n
  let A : ℕ → ℝ → EuclideanSpace ℝ (Fin 3) := fun n σ =>
    (1 / Nr n)⁻¹ • (γ (aS n σ + 1 / Nr n) - γ (aS n σ))
  let Y : ℕ → ℝ → EuclideanSpace ℝ (Fin 3) := fun n σ =>
    γ (aS n σ) + ((σ - aS n σ) / (1 / Nr n)) • (γ (aS n σ + 1 / Nr n) - γ (aS n σ))
  have haS1 : ∀ n σ, (((⌊Nr n * σ⌋ + 1 : ℤ) : ℝ)) / Nr n = aS n σ + 1 / Nr n := fun n σ => by
    simp only [aS]; push_cast; field_simp [(hNr n).ne']
  have hfr : ∀ n σ, Int.fract (Nr n * σ) = (σ - aS n σ) / (1 / Nr n) := fun n σ => by
    simp only [aS, Int.fract]; field_simp [(hNr n).ne']
  have hF : ∀ n (q : ℝ × ℝ), Nr n • q ∈ U n → F n q = ENNReal.ofReal
      (|bd ![A n q.1, A n q.2, Y n q.2 - Y n q.1]| / ‖Y n q.2 - Y n q.1‖ ^ 3) := by
    intro n q hq
    simp only [F, Set.indicator_of_mem hq, J, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
    rw [hedge, hedge, hparam, hparam, haS1, haS1, hfr, hfr]
    have hsm := QOU.MathlibExt.alternatingThree_smul bd (Nr n) (Nr n) 1
      (γ (aS n q.1 + 1 / Nr n) - γ (aS n q.1)) (γ (aS n q.2 + 1 / Nr n) - γ (aS n q.2))
      (Y n q.2 - Y n q.1)
    rw [one_smul] at hsm
    simp only [A, one_div, inv_inv]
    simp only [one_div] at hsm
    rw [hsm, ← ENNReal.ofReal_mul (by positivity)]
    congr 1
    simp only [Y, aS, one_div]
    rw [abs_mul, abs_mul, abs_mul, abs_of_pos (hNr n), abs_one]
    ring
  -- (a) the polygon bound for all fine polygons
  have hcr : ∀ᶠ n in atTop, (crossingNumber K : ℝ≥0∞) *
      (volume : Measure (EuclideanSpace ℝ (Fin 3))).toSphere univ ≤ ∫⁻ q in U n, J n q := by
    obtain ⟨_, _, h₀, hh₀, hfine⟩ := hΓ.exists_knotType_inscribed
    obtain ⟨h', hh', hK'⟩ := hK
    obtain ⟨n₀, hn₀⟩ := exists_nat_gt (1 / min h₀ h')
    filter_upwards [eventually_ge_atTop n₀] with n hn
    have hpos := hNr n
    have hstep : 1 / Nr n ≤ min h₀ h' := by
      rw [div_le_iff₀ hpos]
      have := (div_lt_iff₀ (lt_min hh₀ hh')).mp hn₀
      have : (n₀ : ℝ) ≤ Nr n := by
        simp only [Nr]; push_cast; linarith [(Nat.cast_le (α := ℝ)).mpr hn]
      nlinarith [lt_min hh₀ hh']
    have hS : IsFineSample (fun i : Fin (n + 2 + 1) => ((i : ℕ) : ℝ) / Nr n) (min h₀ h') := by
      refine ⟨?_, ?_, ?_, ?_⟩
      · intro i j hij
        exact div_lt_div_of_pos_right (by exact_mod_cast hij) hpos
      · intro i hi
        have hv := Fin.val_add_one_of_lt (lt_of_le_of_ne (Fin.le_last i) hi)
        simp only [hv, Nat.cast_add, Nat.cast_one]
        rw [← sub_div, add_sub_cancel_left]; exact hstep
      · simp only [Fin.val_last, Fin.val_zero, Nat.cast_zero, zero_div, zero_add]
        rw [div_lt_one hpos]; simp only [Nr]; push_cast; linarith
      · simp only [Fin.val_last, Fin.val_zero, Nat.cast_zero, zero_div, zero_add]
        rw [show (1 : ℝ) - ((n + 2 : ℕ) : ℝ) / Nr n = 1 / Nr n by
          simp only [Nr]; field_simp; ring]
        exact hstep
    obtain ⟨hP, -⟩ := hfine (n + 2) (by omega) _ (hS.of_le (min_le_left _ _))
    have hcls := hK' (n + 2) (by omega) _ (hS.of_le (min_le_right _ _)) hP
    have := crossingNumber_mul_le_lintegral_gauss hP
    rw [hcls] at this
    exact this
  -- (b) rescaling to one period
  have hNcast : ∀ n, ((((P n).n + 1 : ℕ) : ℝ)) = Nr n := fun n => by
    simp only [P, inscribed, Nr]; push_cast; ring
  have hU : ∀ n, MeasurableSet (U n) := fun n => by
    have hidx : Measurable fun s : ℝ => (P n).idx s :=
      (measurable_of_countable (fun z : ℤ => (z : Fin ((P n).n + 1)))).comp Int.measurable_floor
    exact (measurableSet_Ico.preimage measurable_fst).inter
      ((measurableSet_Ico.preimage measurable_snd).inter
      (((measurableSet_eq_fun (measurable_fract.comp measurable_fst) measurable_const).compl).inter
      (((measurableSet_eq_fun (measurable_fract.comp measurable_snd) measurable_const).compl).inter
      (measurableSet_eq_fun_of_countable (hidx.comp measurable_fst)
        (hidx.comp measurable_snd)).compl)))
  have heq : ∀ n, ∫⁻ q in U n, J n q = ∫⁻ q in S, F n q := by
    intro n
    have hN0 : Nr n ≠ 0 := (hNr n).ne'
    have hsupp : Function.support (F n) ⊆ S := by
      intro q hq
      have hq' : Nr n • q ∈ U n := by
        by_contra h
        exact hq (by simp only [F, Set.indicator_of_notMem h, mul_zero])
      obtain ⟨h1, h2, -⟩ := hq'
      rw [hNcast] at h1 h2
      simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul, mem_Ico] at h1 h2
      refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
      · exact nonneg_of_mul_nonneg_right (by linarith) (hNr n) |> fun h => by
          nlinarith [hNr n]
      · nlinarith [hNr n]
      · nlinarith [hNr n]
      · nlinarith [hNr n]
    rw [setLIntegral_eq_of_support_subset hsupp, ← lintegral_indicator (hU n)]
    have hmap : Measure.map (fun q : ℝ × ℝ => Nr n • q) volume =
        ENNReal.ofReal (|(Nr n ^ 2)⁻¹|) • (volume : Measure (ℝ × ℝ)) := by
      rw [Measure.volume_eq_prod, Measure.map_addHaar_smul _ hN0]
      simp
    have hcv := lintegral_map_equiv (μ := (volume : Measure (ℝ × ℝ))) ((U n).indicator (J n))
      (MeasurableEquiv.smul₀ (α := ℝ × ℝ) (Nr n) hN0)
    rw [MeasurableEquiv.coe_smul₀, hmap, lintegral_smul_measure] at hcv
    simp only [F]
    rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top, ← hcv, smul_eq_mul, ← mul_assoc,
      ← ENNReal.ofReal_mul (by positivity), abs_of_pos (by positivity),
      mul_inv_cancel₀ (by positivity), ENNReal.ofReal_one, one_mul]
  -- (c) dominated convergence
  -- the triple product in coordinates: continuity and a bound
  have hx : ∀ x : EuclideanSpace ℝ (Fin 3), x = ∑ j, x j • EuclideanSpace.single j (1 : ℝ) := by
    intro x
    conv_lhs => rw [← (EuclideanSpace.basisFun (Fin 3) ℝ).toBasis.sum_repr x]
    simp
  have hexp : ∀ a b c : EuclideanSpace ℝ (Fin 3), bd ![a, b, c] =
      ∑ r : Fin 3 → Fin 3, (a (r 0) * b (r 1) * c (r 2)) *
        bd (fun i => EuclideanSpace.single (r i) (1 : ℝ)) := by
    intro a b c
    have hv : (![a, b, c] : Fin 3 → EuclideanSpace ℝ (Fin 3)) =
        fun i => ∑ j ∈ Finset.univ, (![a, b, c] i) j • EuclideanSpace.single j (1 : ℝ) := by
      funext i; exact hx _
    rw [hv]
    change bd.toMultilinearMap _ = _
    rw [bd.toMultilinearMap.map_sum_finset]
    refine Finset.sum_congr (by simp) fun r _ => ?_
    rw [MultilinearMap.map_smul_univ]
    simp only [Fin.prod_univ_three, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
    rfl
  have hbdc : Continuous fun p : EuclideanSpace ℝ (Fin 3) × EuclideanSpace ℝ (Fin 3) ×
      EuclideanSpace ℝ (Fin 3) => bd ![p.1, p.2.1, p.2.2] := by
    have hc : ∀ i : Fin 3, Continuous fun x : EuclideanSpace ℝ (Fin 3) => x i :=
      fun i => (EuclideanSpace.proj i).continuous
    simp only [hexp]
    refine continuous_finset_sum _ fun r _ => ?_
    exact ((((hc _).comp continuous_fst).mul ((hc _).comp (continuous_fst.comp continuous_snd))).mul
      ((hc _).comp (continuous_snd.comp continuous_snd))).mul continuous_const
  set Bd : ℝ := ∑ r : Fin 3 → Fin 3, |bd (fun i => EuclideanSpace.single (r i) (1 : ℝ))|
  have hBd0 : 0 ≤ Bd := Finset.sum_nonneg fun r _ => abs_nonneg _
  have hBd : ∀ a b c : EuclideanSpace ℝ (Fin 3), |bd ![a, b, c]| ≤ Bd * (‖a‖ * ‖b‖ * ‖c‖) := by
    intro a b c
    rw [hexp]
    show _ ≤ (∑ r : Fin 3 → Fin 3, |bd (fun i => EuclideanSpace.single (r i) (1 : ℝ))|) * _
    rw [Finset.sum_mul]
    refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun r _ => ?_)
    rw [abs_mul, abs_mul, abs_mul, mul_comm]
    have h1 : |a (r 0)| ≤ ‖a‖ := by simpa using PiLp.norm_apply_le a (r 0)
    have h2 : |b (r 1)| ≤ ‖b‖ := by simpa using PiLp.norm_apply_le b (r 1)
    have h3 : |c (r 2)| ≤ ‖c‖ := by simpa using PiLp.norm_apply_le c (r 2)
    gcongr
  have hJgen : ∀ Q : Polygon ℝ (Fin 3 → ℝ), Measurable fun q : ℝ × ℝ => ENNReal.ofReal (|bd
      ![WithLp.toLp 2 (Q.v (Q.next (Q.idx q.1)) - Q.v (Q.idx q.1)),
        WithLp.toLp 2 (Q.v (Q.next (Q.idx q.2)) - Q.v (Q.idx q.2)),
        WithLp.toLp 2 (Q.param q.2) - WithLp.toLp 2 (Q.param q.1)]| /
      ‖WithLp.toLp 2 (Q.param q.2) - WithLp.toLp 2 (Q.param q.1)‖ ^ 3) := by
    intro Q
    have hidx : Measurable fun s : ℝ => Q.idx s :=
      (measurable_of_countable (fun z : ℤ => (z : Fin (Q.n + 1)))).comp Int.measurable_floor
    have htoLp : Measurable (WithLp.toLp 2 : (Fin 3 → ℝ) → EuclideanSpace ℝ (Fin 3)) :=
      (EuclideanSpace.equiv (Fin 3) ℝ).symm.continuous.measurable
    let E : ℝ → EuclideanSpace ℝ (Fin 3) := fun s =>
      WithLp.toLp 2 (Q.v (Q.next (Q.idx s)) - Q.v (Q.idx s))
    let X : ℝ → EuclideanSpace ℝ (Fin 3) := fun s => WithLp.toLp 2 (Q.param s)
    have hE : Measurable E :=
      htoLp.comp ((measurable_of_countable (fun i => Q.v (Q.next i) - Q.v i)).comp hidx)
    have hX : Measurable X := by
      refine htoLp.comp ?_
      exact ((measurable_of_countable Q.v).comp hidx).add (measurable_fract.smul
        ((measurable_of_countable (fun i => Q.v (Q.next i) - Q.v i)).comp hidx))
    have hT : Measurable fun q : ℝ × ℝ => (E q.1, E q.2, X q.2 - X q.1) :=
      (hE.comp measurable_fst).prodMk ((hE.comp measurable_snd).prodMk
        ((hX.comp measurable_snd).sub (hX.comp measurable_fst)))
    have hG : Measurable fun p : EuclideanSpace ℝ (Fin 3) × EuclideanSpace ℝ (Fin 3) ×
        EuclideanSpace ℝ (Fin 3) => ENNReal.ofReal (|bd ![p.1, p.2.1, p.2.2]| / ‖p.2.2‖ ^ 3) :=
      ENNReal.measurable_ofReal.comp ((continuous_abs.measurable.comp hbdc.measurable).div
        ((continuous_norm.pow 3).measurable.comp (measurable_snd.comp measurable_snd)))
    have := hG.comp hT
    simp only [Function.comp_def] at this
    exact this
  have hT' : ∀ a b, ‖γ b - γ a - (b - a) • deriv γ a‖ ≤ 2 * (L : ℝ) * (b - a) ^ 2 :=
    _root_.MathlibExt.norm_sub_sub_smul_deriv_le hγ.differentiable hL
  have hLip : ∀ x y, ‖deriv γ x - deriv γ y‖ ≤ L * |x - y| := fun x y => by
    have := hL.dist_le_mul x y; rwa [dist_eq_norm, Real.dist_eq] at this
  -- the limit integrand
  have hlim : Tendsto (fun n => ∫⁻ q in S, F n q) atTop (𝓝 (∫⁻ q in S, Jγ q)) := by
    have hmeas : ∀ n, Measurable (F n) := fun n =>
      measurable_const.mul (((hJgen (P n)).indicator (hU n)).comp (measurable_const_smul _))
    obtain ⟨C, hbound⟩ : ∃ C : ℝ, ∀ᶠ n in atTop, ∀ q ∈ S, F n q ≤ ENNReal.ofReal C := by
      obtain ⟨κ, hκ, hκC⟩ := hγ.exists_chordArc (L := L) L.2 hT'
      set M : ℝ := ‖deriv γ 0‖ + L
      have hM : 0 ≤ M := by positivity
      have hdsM : ∀ σ ∈ Ico (0 : ℝ) 1, ‖deriv γ σ‖ ≤ M := fun σ hσ => by
        have a1 := hLip σ 0
        rw [sub_zero, abs_of_nonneg hσ.1] at a1
        have a2 : ‖deriv γ σ‖ ≤ ‖deriv γ σ - deriv γ 0‖ + ‖deriv γ 0‖ := by
          calc ‖deriv γ σ‖ = ‖(deriv γ σ - deriv γ 0) + deriv γ 0‖ := by abel_nf
            _ ≤ _ := norm_add_le _ _
        have a3 : (L : ℝ) * σ ≤ L := mul_le_of_le_one_right L.2 hσ.2.le
        show _ ≤ ‖deriv γ 0‖ + L
        linarith
      set C' : ℝ := Bd * ((M + 3 * L) * (7 * L) * (9 * L))
      have hC' : 0 ≤ C' := by positivity
      refine ⟨8 * C' / κ ^ 3, ?_⟩
      obtain ⟨n₀, hn₀⟩ := exists_nat_gt (8 * L / κ)
      filter_upwards [eventually_ge_atTop n₀] with n hn q hqS
      have hN := hNr n
      have hNn : (n₀ : ℝ) ≤ Nr n := by
        simp only [Nr]; push_cast; linarith [(Nat.cast_le (α := ℝ)).mpr hn]
      have h8 : 8 * L * (1 / Nr n) ≤ κ := by
        rw [mul_one_div, div_le_iff₀ hN]
        have := (div_lt_iff₀ hκ).mp hn₀
        nlinarith
      by_cases hq : Nr n • q ∈ U n
      swap
      · simp only [F, Set.indicator_of_notMem hq, mul_zero]; exact zero_le _
      rw [hF n q hq]
      refine ENNReal.ofReal_le_ofReal ?_
      obtain ⟨σ, τ⟩ := q
      obtain ⟨⟨hσ0, hσ1⟩, ⟨hτ0, hτ1⟩⟩ := hqS
      have hidxne : (P n).idx (Nr n * σ) ≠ (P n).idx (Nr n * τ) := hq.2.2.2.2
      simp only at hidxne ⊢
      set i := ⌊Nr n * σ⌋
      set j := ⌊Nr n * τ⌋
      set z := round (τ - σ)
      set w : ℤ := j - i - ((n + 2 + 1 : ℕ) : ℤ) * z with hw
      have hNi : (((n + 2 + 1 : ℕ) : ℤ) : ℝ) = Nr n := hNz n
      have hfi : Nr n * σ = i + Int.fract (Nr n * σ) := (Int.floor_add_fract _).symm
      have hfj : Nr n * τ = j + Int.fract (Nr n * τ) := (Int.floor_add_fract _).symm
      have hwr : (w : ℝ) = j - i - Nr n * z := by rw [hw]; push_cast; rw [← hNi]; push_cast; ring
      have hC0 : 0 ≤ 8 * C' / κ ^ 3 := by positivity
      -- the edge vectors and the chord in terms of the curve
      set Eσ := γ (aS n σ + 1 / Nr n) - γ (aS n σ)
      set Eτ := γ (aS n τ + 1 / Nr n) - γ (aS n τ)
      set fσ := (σ - aS n σ) / (1 / Nr n)
      set fτ := (τ - aS n τ) / (1 / Nr n)
      have hAσ : A n σ = Nr n • Eσ + (0 : ℝ) • Eτ := by simp [A, Eσ]
      have hAτ : A n τ = (0 : ℝ) • Eσ + Nr n • Eτ := by simp [A, Eτ]
      have hzero : ∀ x₁ x₂ : ℝ, Y n τ - Y n σ = x₁ • Eσ + x₂ • Eτ →
          |bd ![A n σ, A n τ, Y n τ - Y n σ]| / ‖Y n τ - Y n σ‖ ^ 3 ≤ 8 * C' / κ ^ 3 := by
        intro x₁ x₂ hc
        rw [hAσ, hAτ, hc, QOU.MathlibExt.alternatingThree_span_two, abs_zero, zero_div]
        exact hC0
      have hper : ∀ (x : ℝ) (k : ℤ), γ (x + k) = γ x := fun x k => by
        simpa using hγ.periodic.int_mul k x
      have haS : ∀ x, aS n x = (⌊Nr n * x⌋ : ℝ) / Nr n := fun x => rfl
      by_cases hw0 : w = 0
      · exfalso; apply hidxne
        rw [hidxz, hidxz]
        have hj : j = i + ((n + 2 + 1 : ℕ) : ℤ) * z := by omega
        have hj' : ⌊Nr n * τ⌋ = ⌊Nr n * σ⌋ + ((n + 2 + 1 : ℕ) : ℤ) * z := hj
        rw [hj', Int.cast_add, Int.cast_mul, Int.cast_natCast, Fin.natCast_self, zero_mul, add_zero]
      by_cases hw1 : w = 1
      · -- consecutive edges
        refine hzero (1 - fσ) fτ ?_
        have hγa : γ (aS n τ) = γ (aS n σ + 1 / Nr n) := by
          have : aS n τ = aS n σ + 1 / Nr n + z := by
            rw [haS, haS]
            have hj : (j : ℝ) = i + 1 + Nr n * z := by
              have := hwr; rw [hw1] at this; push_cast at this; linarith
            rw [hj]; field_simp [hN.ne']; try rfl
          rw [this, hper]
        simp only [Y, Eσ, Eτ, fσ, fτ]
        rw [hγa]
        simp only [sub_smul, one_smul]
        abel
      by_cases hwm : w = -1
      · refine hzero (-fσ) (fτ - 1) ?_
        have hγa : γ (aS n σ) = γ (aS n τ + 1 / Nr n) := by
          have : aS n σ = aS n τ + 1 / Nr n + (-z : ℤ) := by
            rw [haS, haS]
            have hi : (i : ℝ) = j + 1 - Nr n * z := by
              have := hwr; rw [hwm] at this; push_cast at this; linarith
            rw [hi]; push_cast; field_simp [hN.ne']; ring
          rw [this, hper]
        simp only [Y, Eσ, Eτ, fσ, fτ]
        rw [hγa]
        simp only [sub_smul, one_smul, neg_smul]
        abel
      -- distant edges: the cubic bound
      have hw2 : 2 ≤ |w| := by
        rcases le_or_gt 2 |w| with h | h
        · exact h
        · exfalso; rw [abs_lt] at h; omega
      set h := 1 / Nr n with hh_def
      have hh : 0 < h := by positivity
      set l : ℝ := τ - σ - (z : ℝ) with hl_def
      have hl2 : |l| ≤ 1 / 2 := abs_sub_round (τ - σ)
      have hl1 : |l| ≤ 1 := hl2.trans (by norm_num)
      have hhl : h ≤ |l| := by
        have hNl : Nr n * l = w + Int.fract (Nr n * τ) - Int.fract (Nr n * σ) := by
          rw [hwr, hl_def]; linarith [hfi, hfj]
        have hw2r : (2 : ℝ) ≤ |(w : ℝ)| := by exact_mod_cast hw2
        have hf1 := Int.fract_nonneg (Nr n * τ)
        have hf2 := Int.fract_lt_one (Nr n * τ)
        have hf3 := Int.fract_nonneg (Nr n * σ)
        have hf4 := Int.fract_lt_one (Nr n * σ)
        have h1 : 1 ≤ |Nr n * l| := by
          rw [hNl]
          rcases le_abs'.mp hw2r with hw' | hw'
          · rw [abs_of_neg (by linarith)]; linarith
          · rw [abs_of_pos (by linarith)]; linarith
        rw [abs_mul, abs_of_pos hN] at h1
        rw [hh_def, div_le_iff₀ hN]; linarith
      have hτl : τ = σ + l + (z : ℝ) := by rw [hl_def]; ring
      have hgτ : γ τ = γ (σ + l) := by rw [hτl, hper]
      have hdτ : deriv γ τ = deriv γ (σ + l) := by
        rw [hτl]; simpa using hγ.periodic_deriv.int_mul z (σ + l)
      have haσ := Int.floor_le (Nr n * σ)
      have haσ' := Int.lt_floor_add_one (Nr n * σ)
      have haτ := Int.floor_le (Nr n * τ)
      have haτ' := Int.lt_floor_add_one (Nr n * τ)
      have hbd1 : ∀ x : ℝ, aS n x ≤ x ∧ x ≤ aS n x + h := fun x => by
        have e1 := Int.floor_le (Nr n * x)
        have e2 := Int.lt_floor_add_one (Nr n * x)
        simp only [aS, hh_def]
        constructor
        · rw [div_le_iff₀ hN]; linarith
        · rw [← add_div, le_div_iff₀ hN]; linarith
      obtain ⟨hYσ, hAσ'⟩ := _root_.MathlibExt.norm_interp_sub_le L.2 hT' hLip hh
        (hbd1 σ).1 (hbd1 σ).2
      obtain ⟨hYτ, hAτ'⟩ := _root_.MathlibExt.norm_interp_sub_le L.2 hT' hLip hh
        (hbd1 τ).1 (hbd1 τ).2
      have hT2 : ‖γ τ - γ σ - l • deriv γ σ‖ ≤ 2 * L * l ^ 2 := by
        have := hT' σ (σ + l); rwa [add_sub_cancel_left, ← hgτ] at this
      have hD2 : ‖deriv γ τ - deriv γ σ‖ ≤ L * |l| := by
        have := hLip (σ + l) σ; rwa [add_sub_cancel_left, ← hdτ] at this
      have hC2 : κ * |l| ≤ ‖γ τ - γ σ‖ := by rw [hgτ]; exact hκC σ l hl2
      obtain ⟨hb1, hb2⟩ := _root_.MathlibExt.chord_tripleProduct_bound Bd hBd0 hBd L.2 hM hκ hh
        hhl hl1 (by simpa [hh_def] using h8) (gs := γ σ) (gt := γ τ) (Y := Y n σ) (Z := Y n τ)
        (A := A n σ) (B := A n τ) hYσ hYτ hAσ' hAτ' (hdsM σ ⟨hσ0, hσ1⟩) hT2 hD2 hC2
      have hl0 : 0 < |l| := hh.trans_le hhl
      have hpos : 0 < κ / 2 * |l| := by positivity
      have hZY : 0 < ‖Y n τ - Y n σ‖ := hpos.trans_le hb1
      rw [div_le_iff₀ (by positivity)]
      calc |bd ![A n σ, A n τ, Y n τ - Y n σ]| ≤ C' * |l| ^ 3 := hb2
        _ = 8 * C' / κ ^ 3 * (κ / 2 * |l|) ^ 3 := by field_simp; ring
        _ ≤ 8 * C' / κ ^ 3 * ‖Y n τ - Y n σ‖ ^ 3 := by
          gcongr
    have hpt : ∀ᵐ q ∂(volume.restrict S), Tendsto (fun n => F n q) atTop (𝓝 (Jγ q)) := by
      have hirr : ∀ᵐ x : ℝ, Irrational x :=
        (Set.countable_range ((↑) : ℚ → ℝ)).ae_notMem volume
      have hirr1 : ∀ᵐ q : ℝ × ℝ, Irrational q.1 := by
        rw [Measure.volume_eq_prod]; exact Measure.quasiMeasurePreserving_fst.ae hirr
      have hirr2 : ∀ᵐ q : ℝ × ℝ, Irrational q.2 := by
        rw [Measure.volume_eq_prod]; exact Measure.quasiMeasurePreserving_snd.ae hirr
      have hdiag : ∀ᵐ q : ℝ × ℝ, q.1 ≠ q.2 := by
        have h0 := _root_.MathlibExt.volume_setOf_affineBilinear_eq_zero (K₀ := 0) (K₁ := 1)
          (K₂ := -1) (K₃ := 0) (by norm_num)
        filter_upwards [measure_eq_zero_iff_ae_notMem.mp h0] with q hq heq
        apply hq; show _ = _; rw [heq]; ring
      refine (ae_restrict_iff' (measurableSet_Ico.prod measurableSet_Ico)).mpr ?_
      filter_upwards [hdiag, hirr1, hirr2] with q hne h1 h2 hqS
      obtain ⟨σ, τ⟩ := q
      obtain ⟨⟨hσ0, hσ1⟩, ⟨hτ0, hτ1⟩⟩ := hqS
      have hNnat : ∀ n, Nr n = ((n + 2 + 1 : ℕ) : ℝ) := fun n => by
        simp only [Nr]; push_cast; ring
      have hirrN : ∀ n x, Irrational x → Int.fract (Nr n * x) ≠ 0 := fun n x hx h0 => by
        have hx' : Irrational (Nr n * x) := by rw [hNnat]; exact hx.natCast_mul (by omega)
        apply hx'.ne_int ⌊Nr n * x⌋
        have := Int.floor_add_fract (Nr n * x); rw [h0, add_zero] at this; exact this.symm
      have hev : ∀ᶠ n in atTop, Nr n • (σ, τ) ∈ U n := by
        have hd : 0 < |τ - σ| := abs_pos.mpr (sub_ne_zero.mpr (Ne.symm hne))
        obtain ⟨n₀, hn₀⟩ := exists_nat_gt (1 / |τ - σ|)
        filter_upwards [eventually_ge_atTop n₀] with n hn
        have hN := hNr n
        have hNn : (n₀ : ℝ) ≤ Nr n := by
          simp only [Nr]; push_cast; linarith [(Nat.cast_le (α := ℝ)).mpr hn]
        have hbig : 1 < Nr n * |τ - σ| := by
          have := (div_lt_iff₀ hd).mp hn₀; nlinarith
        have hPn : (((P n).n + 1 : ℕ) : ℝ) = Nr n := (hNnat n).symm
        have hIco : ∀ x ∈ Ico (0 : ℝ) 1, Nr n * x ∈ Ico (0 : ℝ) (((P n).n + 1 : ℕ) : ℝ) :=
          fun x hx => by
            rw [hPn]; exact ⟨by nlinarith [hx.1], by nlinarith [hx.2]⟩
        have hfl : ∀ x ∈ Ico (0 : ℝ) 1, 0 ≤ ⌊Nr n * x⌋ ∧ ⌊Nr n * x⌋ < ((n + 2 + 1 : ℕ) : ℤ) :=
          fun x hx => by
            refine ⟨Int.floor_nonneg.mpr (by nlinarith [hx.1]), Int.floor_lt.mpr ?_⟩
            rw [hNz]; nlinarith [hx.2]
        simp only [U, Set.mem_setOf_eq, Prod.smul_mk, smul_eq_mul]
        refine ⟨hIco σ ⟨hσ0, hσ1⟩, hIco τ ⟨hτ0, hτ1⟩, hirrN n σ h1, hirrN n τ h2, ?_⟩
        rw [hidxz, hidxz]
        intro heq
        have hv := congrArg (fun x : Fin (n + 2 + 1) => (x : ℕ)) heq
        simp only [Fin.val_intCast] at hv
        rw [Int.emod_eq_of_lt (hfl σ ⟨hσ0, hσ1⟩).1 (hfl σ ⟨hσ0, hσ1⟩).2,
          Int.emod_eq_of_lt (hfl τ ⟨hτ0, hτ1⟩).1 (hfl τ ⟨hτ0, hτ1⟩).2] at hv
        have hfeq : ⌊Nr n * σ⌋ = ⌊Nr n * τ⌋ := by
          have := (hfl σ ⟨hσ0, hσ1⟩).1; have := (hfl τ ⟨hτ0, hτ1⟩).1; omega
        have := Int.abs_sub_lt_one_of_floor_eq_floor hfeq
        rw [← mul_sub, abs_mul, abs_of_pos hN, abs_sub_comm] at this
        linarith
      have hbdx : ∀ n x, aS n x ≤ x ∧ x ≤ aS n x + 1 / Nr n := fun n x => by
        have hN := hNr n
        have e1 := Int.floor_le (Nr n * x)
        have e2 := Int.lt_floor_add_one (Nr n * x)
        simp only [aS]
        constructor
        · rw [div_le_iff₀ hN]; linarith
        · rw [← add_div, le_div_iff₀ hN]; linarith
      have hh0 : Tendsto (fun n => 1 / Nr n) atTop (𝓝 0) := by
        have := tendsto_one_div_add_atTop_nhds_zero_nat.comp (tendsto_add_atTop_nat 2)
        refine this.congr fun n => ?_
        simp only [Function.comp_apply, Nr]
      have hcA : ∀ x, Tendsto (fun n => A n x) atTop (𝓝 (deriv γ x)) := fun x => by
        rw [tendsto_iff_norm_sub_tendsto_zero]
        refine squeeze_zero (fun _ => norm_nonneg _) (fun n =>
          (_root_.MathlibExt.norm_interp_sub_le L.2 hT' hLip (by have := hNr n; positivity)
            (hbdx n x).1 (hbdx n x).2).2) ?_
        simpa using hh0.const_mul (3 * (L : ℝ))
      have hcY : ∀ x, Tendsto (fun n => Y n x) atTop (𝓝 (γ x)) := fun x => by
        rw [tendsto_iff_norm_sub_tendsto_zero]
        refine squeeze_zero (fun _ => norm_nonneg _) (fun n =>
          (_root_.MathlibExt.norm_interp_sub_le L.2 hT' hLip (by have := hNr n; positivity)
            (hbdx n x).1 (hbdx n x).2).1) ?_
        simpa using (hh0.pow 2).const_mul (2 * (L : ℝ))
      have hc0 : γ τ - γ σ ≠ 0 :=
        sub_ne_zero.mpr fun h => hne (hγ.injOn ⟨hσ0, hσ1⟩ ⟨hτ0, hτ1⟩ h.symm)
      have hG : ContinuousAt (fun p : EuclideanSpace ℝ (Fin 3) × EuclideanSpace ℝ (Fin 3) ×
          EuclideanSpace ℝ (Fin 3) => |bd ![p.1, p.2.1, p.2.2]| / ‖p.2.2‖ ^ 3)
          (deriv γ σ, deriv γ τ, γ τ - γ σ) :=
        (continuous_abs.comp hbdc).continuousAt.div
          (continuous_snd.snd.norm.pow 3).continuousAt
          (pow_ne_zero 3 (norm_ne_zero_iff.mpr hc0))
      have hlimR := hG.tendsto.comp
        ((hcA σ).prodMk_nhds ((hcA τ).prodMk_nhds ((hcY τ).sub (hcY σ))))
      have hlimF := ENNReal.tendsto_ofReal hlimR
      exact (tendsto_congr' (hev.mono fun n hn => (hF n _ hn).symm)).mp hlimF
    have hS : MeasurableSet S := measurableSet_Ico.prod measurableSet_Ico
    refine tendsto_lintegral_filter_of_dominated_convergence (fun _ => ENNReal.ofReal C)
      (Eventually.of_forall hmeas) (hbound.mono fun n hn => (ae_restrict_iff' hS).mpr
        (Eventually.of_forall hn)) ?_ hpt
    rw [lintegral_const, Measure.restrict_apply MeasurableSet.univ, univ_inter,
      Measure.volume_eq_prod, Measure.prod_prod, Real.volume_Ico]
    simp
  exact ge_of_tendsto hlim (hcr.mono fun n hn => (heq n) ▸ hn)

end QOU.MathlibExt.PL
