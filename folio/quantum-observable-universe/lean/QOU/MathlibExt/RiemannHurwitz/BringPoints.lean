import QOU.MathlibExt.RiemannHurwitz.QuarticPoints
import QOU.MathlibExt.RiemannHurwitz.TransitiveCurves
import QOU.MathlibExt.BringGenus.PermutationAutomorphisms
import QOU.MathlibExt.BringGenus.WeierstrassCanonical

/-! # The points of Bring's curve are the places of its function field

For a function field `E` with homogeneous coordinates `z₀, …, z₄` as in `IsBring`:
* `IsBring.embeds`: the `zᵢ` separate points and tangents;
* `IsBring.exists_place`: every solution of `Σ vᵢ = Σ vᵢ² = Σ vᵢ³ = 0` in `ℙ⁴(k)` is the value of
  the `zᵢ` at some place.

For the second, `y = t x (x - 1)` satisfies `y⁵ + (x + 1) x³ (x - 1)⁴ = 0`, a monic equation over
`k[x]`, so `exists_place_over` gives the places over all points with nonzero eigen-coordinates.
The other four points are moved there by a transposition of the coordinates. -/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial IsDedekindDomain nonZeroDivisors

namespace RiemannRoch

variable {k : Type*} [Field k] [IsAlgClosed k] [CharZero k] {E : Type*} [Field E] [Algebra k E]

theorem exists_model_of_isBring {z : Fin 5 → E} (h : IsBring k z) {ζ : k}
    (hζ : IsPrimitiveRoot ζ 5) : ∃ x t c : E, IsBringModel k x t ∧ c ≠ 0 ∧
      z = fun i => c * bl (algebraMap k E ζ) (eig x t) i := by
  obtain ⟨x, t, hm, hr⟩ := h.exists_model hζ (by norm_num) (by norm_num)
  obtain ⟨i₀, j₀, htr⟩ := h.trans
  have hz : z j₀ ≠ 0 := fun h0 => htr (by rw [h0, div_zero]; exact isAlgebraic_zero)
  have hb : bringLin (algebraMap k E ζ) x t j₀ ≠ 0 := fun h0 => by
    have := hr j₀ j₀
    rw [div_self hz, h0, div_zero] at this
    exact one_ne_zero this
  refine ⟨x, t, z j₀ / bringLin (algebraMap k E ζ) x t j₀, hm, div_ne_zero hz hb, ?_⟩
  funext i
  have := hr i j₀
  rw [← bringLin_eq, div_mul_eq_mul_div, eq_div_iff hb]
  rw [div_eq_div_iff hz hb] at this
  linear_combination this

/-- The five coordinates and the four eigen-coordinates span the same space. -/
theorem span_bl {ζ : k} (hζ : IsPrimitiveRoot ζ 5) (e : Fin 4 → E) :
    Submodule.span k (Set.range e) =
      Submodule.span k (Set.range fun i => bl (algebraMap k E ζ) e i) := by
  have hs : 1 + algebraMap k E ζ + algebraMap k E ζ ^ 2 + algebraMap k E ζ ^ 3 +
      algebraMap k E ζ ^ 4 = 0 := by
    have := congrArg (algebraMap k E) (cyclo_five hζ)
    simpa only [map_add, map_pow, map_one, map_zero] using this
  apply le_antisymm <;> rw [Submodule.span_le]
  · rintro _ ⟨j, rfl⟩
    have h5 : (5 : k) ≠ 0 := by norm_num
    have e1 : e j = ∑ i, (5⁻¹ * cf ζ j i) • bl (algebraMap k E ζ) e i := by
      have h1 := sum_cf hs e j
      have h2 : ∀ i, cf (algebraMap k E ζ) j i = algebraMap k E (cf ζ j i) := fun i => by
        fin_cases j <;> simp [cf]
      simp only [Algebra.smul_def, map_mul, mul_assoc, ← Finset.mul_sum, ← h2]
      rw [h1, map_inv₀, map_ofNat, inv_mul_cancel_left₀]
      exact (map_ofNat (algebraMap k E) 5) ▸ (_root_.map_ne_zero (algebraMap k E)).2 h5
    rw [e1]
    exact Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨i, rfl⟩)
  · rintro _ ⟨i, rfl⟩
    have hmem : ∀ j, e j ∈ Submodule.span k (Set.range e) := fun j => Submodule.subset_span ⟨j, rfl⟩
    have e1 : bl (algebraMap k E ζ) e i = (ζ ^ (4 * (i : ℕ))) • e 3 + (ζ ^ (3 * (i : ℕ))) • e 2 -
        (ζ ^ (2 * (i : ℕ))) • e 1 + (ζ ^ (i : ℕ)) • e 0 := by
      simp only [bl, Algebra.smul_def, map_pow]
    change bl (algebraMap k E ζ) e i ∈ Submodule.span k (Set.range e)
    rw [e1]
    exact Submodule.add_mem _ (Submodule.sub_mem _ (Submodule.add_mem _
      (Submodule.smul_mem _ _ (hmem 3)) (Submodule.smul_mem _ _ (hmem 2)))
      (Submodule.smul_mem _ _ (hmem 1))) (Submodule.smul_mem _ _ (hmem 0))

theorem bringLin_scale {x t c : E} {s : E} {z : Fin 5 → E} (hc : c ≠ 0)
    (hz : z = fun i => c * bl s (eig x t) i) :
    (fun p : Fin 5 × Fin 5 => bl s (eig x t) p.1 / bl s (eig x t) p.2) =
      fun p => z p.1 / z p.2 := by
  funext p
  rw [hz]
  exact (mul_div_mul_left _ _ hc).symm

/-- **The coordinates of Bring's curve separate points and tangents.** -/
theorem IsBring.embeds {z : Fin 5 → E} (h : IsBring k z) : Embeds k z := by
  obtain ⟨ζ, hζ⟩ := exists_primitiveRoot (k := k) (by norm_num : 5 ≠ 0)
  obtain ⟨x, t, c, hm, hc, hz⟩ := exists_model_of_isBring h hζ
  have hgen := h.gen
  rw [← bringLin_scale hc hz] at hgen
  obtain ⟨i₀, j₀, htr⟩ := h.trans
  have hz0 : z j₀ ≠ 0 := fun h0 => htr (by rw [h0, div_zero]; exact isAlgebraic_zero)
  rw [hz] at hz0 ⊢
  refine Embeds.smul ?_ hc
  have hb : bl (algebraMap k E ζ) (eig x t) j₀ ≠ 0 := right_ne_zero_of_mul hz0
  have h2 : (2 : k) ≠ 0 := by norm_num
  have h5 : (5 : k) ≠ 0 := by norm_num
  clear hz0 hz htr
  obtain ⟨_, _, _, _, _, _, _, rfl, -, -⟩ := hm.exists_functionField hζ h2 h5
  obtain ⟨W, hRR, -, hW, hL, -⟩ := model_canonical hm hζ h2 h5
  exact embeds_of_canonical W hRR hW (hL.trans (span_bl hζ _)) hb hgen

/-- The monic equation of `y = t x (x - 1)`. -/
noncomputable def bringXY : k[X][X] := X ^ 5 + C ((X + 1) * X ^ 3 * (X - 1) ^ 4)

/-- A place over a point of the model. -/
theorem IsBringModel.exists_place {x t : E} (hm : IsBringModel k x t) {a b : k}
    (hab : b ^ 5 * (a ^ 2 * (a - 1)) = -(a + 1)) :
    ∃ ν ∈ curvePoints k E, Near ν 1 (x - algebraMap k E a) ∧ Near ν 1 (t - algebraMap k E b) := by
  have h2 : (2 : k) ≠ 0 := by norm_num
  have h5 : (5 : k) ≠ 0 := by norm_num
  have ha0 : a ≠ 0 := by
    rintro rfl
    exact one_ne_zero (α := k) (by linear_combination hab)
  have ha1 : a - 1 ≠ 0 := fun h => h2 (by
    rw [h] at hab; linear_combination hab - h)
  obtain ⟨ζ, hζ⟩ := exists_primitiveRoot (k := k) (by norm_num : 5 ≠ 0)
  obtain ⟨_, _, _, _, _, _, _, rfl, -, -⟩ := hm.exists_functionField hζ h2 h5
  obtain ⟨hx, hx₁, hx₂, ht⟩ := hm.ne_zero h2
  set x := algebraMap k[X] E X with hxdef
  have hr : x = algebraMap (RatFunc k) E RatFunc.X := by
    rw [hxdef, ← RatFunc.algebraMap_X, ← IsScalarTower.algebraMap_apply]
  have hrel : (t * (x * (x - 1))) ^ 5 + (x + 1) * x ^ 3 * (x - 1) ^ 4 = 0 := by
    linear_combination x ^ 3 * (x - 1) ^ 4 * hm.rel
  -- the degree of `y`
  have hu0 : (RatFunc.X * (RatFunc.X - 1) : RatFunc k) ≠ 0 := fun h0 => by
    have := congrArg (algebraMap (RatFunc k) E) h0
    rw [map_mul, map_sub, map_one, map_zero, ← hr] at this
    exact mul_ne_zero hx hx₂ this
  have hy : t * (x * (x - 1)) = algebraMap (RatFunc k) E (RatFunc.X * (RatFunc.X - 1)) * t := by
    rw [map_mul, map_sub, map_one, ← hr]; ring
  have htop : IntermediateField.adjoin (RatFunc k) {t * (x * (x - 1))} = ⊤ := by
    rw [eq_top_iff, ← model_adjoin hm, IntermediateField.adjoin_le_iff, Set.singleton_subset_iff]
    have h1 := IntermediateField.mem_adjoin_simple_self (RatFunc k) (t * (x * (x - 1)))
    have h3 := mul_mem (IntermediateField.algebraMap_mem (IntermediateField.adjoin (RatFunc k)
      {t * (x * (x - 1))}) (RatFunc.X * (RatFunc.X - 1))⁻¹) h1
    have h4 : (algebraMap (RatFunc k) E) (RatFunc.X * (RatFunc.X - 1))⁻¹ * (t * (x * (x - 1))) =
        t := by rw [hy, map_inv₀, inv_mul_cancel_left₀ ((_root_.map_ne_zero _).2 hu0)]
    rwa [h4] at h3
  have hq : (bringXY (k := k)).Monic := by rw [bringXY]; monicity!
  have hqy : eval₂ (algebraMap k[X] E) (t * (x * (x - 1))) (bringXY (k := k)) = 0 := by
    rw [bringXY, eval₂_add, eval₂_pow, eval₂_X, eval₂_C]
    simp only [map_add, map_mul, map_sub, map_pow, map_one]
    exact hrel
  have hmin : minpoly (RatFunc k) (t * (x * (x - 1))) =
      (bringXY (k := k)).map (algebraMap k[X] (RatFunc k)) := by
    have hint : IsIntegral (RatFunc k) (t * (x * (x - 1))) := Algebra.IsIntegral.isIntegral _
    refine (eq_of_monic_of_dvd_of_natDegree_le (minpoly.monic hint) (hq.map _)
      (minpoly.dvd _ _ ?_) ?_).symm
    · rw [aeval_def, eval₂_map, ← IsScalarTower.algebraMap_eq]; exact hqy
    · obtain ⟨pb, -, hd⟩ := model_powerBasis hm
      rw [← IntermediateField.adjoin.finrank hint, htop, IntermediateField.finrank_top', pb.finrank,
        hd, hq.natDegree_map]
      refine le_of_eq ?_
      rw [bringXY]; compute_degree!
  obtain ⟨ν, hν, e1, e2⟩ := exists_place_over (a := a) (b := b * (a * (a - 1))) hq hqy hmin (by
    simp only [bringXY, eval₂_add, eval₂_pow, eval₂_X, eval₂_C, coe_evalRingHom, eval_add, eval_mul,
      eval_sub, eval_pow, eval_X, eval_one]
    linear_combination a ^ 3 * (a - 1) ^ 4 * hab)
  refine ⟨ν, hν, e1, ?_⟩
  obtain ⟨hn, -, hk⟩ := hν
  -- divide by `x (x - 1)`
  have e3 : Near ν 1 (x - 1 - algebraMap k E (a - 1)) := by
    rwa [map_sub, map_one, sub_sub_sub_cancel_right]
  have e4 := KleinFourQuartic.value_mul hn hk e1 e3
  have hne : a * (a - 1) ≠ 0 := mul_ne_zero ha0 ha1
  obtain ⟨h6, h7⟩ := Near.ord_eq_zero hn hk hne e4
  refine Near.of_mul hn h6 h7 ?_
  have e5 := Near.sub hn e2 (Near.mul_left hn (Near.const hn hk b) e4)
  have e6 : x * (x - 1) * (t - algebraMap k E b) = t * (x * (x - 1)) -
      algebraMap k E (b * (a * (a - 1))) - algebraMap k E b * (x * (x - 1) -
        algebraMap k E (a * (a - 1))) := by
    rw [map_mul]; ring
  rw [e6]; exact e5

/-- The eigen-coordinates of a solution: a point of the model, or a power sequence. -/
theorem bring_cases {ζ : k} (hζ : IsPrimitiveRoot ζ 5) {v : Fin 5 → k} (h : BringEq v) :
    (∃ x t c : k, t ^ 5 * (x ^ 2 * (x - 1)) = -(x + 1) ∧ ∀ i, v i = c * bl ζ (eig x t) i) ∨
      ∃ η : k, η ^ 5 = 1 ∧ η ≠ 1 ∧ ∀ i, v i = η ^ (i : ℕ) * v 0 := by
  have hs := cyclo_five hζ
  have h5 : (5 : k) ≠ 0 := by norm_num
  have hq := bring_quadric hs h
  have hc := bring_cubic hs h
  have hinv := bring_invert hs h.e1
  generalize bringU1 ζ v = a at hq hc hinv
  generalize bringU2 ζ v = b at hq hc hinv
  generalize bringU3 ζ v = c at hq hc hinv
  generalize bringU4 ζ v = d at hq hc hinv
  by_cases h0 : a * b * c * d = 0
  · right
    have key : ∀ (n : ℕ) (u : k), 0 < n → n < 5 → (∀ i : Fin 5, 5 * v i = ζ ^ (n * (i : ℕ)) * u) →
        ∃ η : k, η ^ 5 = 1 ∧ η ≠ 1 ∧ ∀ i, v i = η ^ (i : ℕ) * v 0 := by
      intro n u hn hn5 hu
      refine ⟨ζ ^ n, by rw [← pow_mul, mul_comm, pow_mul, hζ.pow_eq_one, one_pow],
        hζ.pow_ne_one_of_pos_of_lt hn.ne' hn5, fun i => ?_⟩
      refine mul_left_cancel₀ h5 ?_
      have h1 := hu 0
      rw [Fin.val_zero, mul_zero, pow_zero, one_mul] at h1
      rw [hu i, ← pow_mul, mul_left_comm, h1]
    rcases bring_degenerate hq hc h0 with ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ |
      ⟨rfl, rfl, rfl⟩
    · exact key 4 a (by norm_num) (by norm_num) fun i => by rw [hinv i]; ring
    · exact key 3 b (by norm_num) (by norm_num) fun i => by rw [hinv i]; ring
    · exact key 2 c (by norm_num) (by norm_num) fun i => by rw [hinv i]; ring
    · exact key 1 d (by norm_num) (by norm_num) fun i => by rw [hinv i, one_mul]; ring
  · left
    simp only [mul_eq_zero, not_or] at h0
    obtain ⟨⟨⟨ha, hb⟩, hc0⟩, hd⟩ := h0
    have key : a * b ^ 4 - a ^ 3 * b * d + b ^ 3 * d ^ 2 + a ^ 2 * d ^ 3 = 0 := by
      linear_combination b ^ 2 * hc - a ^ 2 * b * hq - d * (b * c - a * d) * hq
    have ea := mul_inv_cancel₀ ha
    have eb := mul_inv_cancel₀ hb
    have ed := mul_inv_cancel₀ hd
    refine ⟨b ^ 3 / (d * a ^ 2), a / b, d / 5, ?_, fun i => ?_⟩
    · simp only [div_eq_mul_inv, mul_inv, mul_pow, ← inv_pow]
      · linear_combination (-a^4*b^5*b⁻¹^5*d⁻¹^3*a⁻¹^6*(a^2*b - a*d^2 + d*b*c)) * hq
          + (a^4*b^7*b⁻¹^5*d⁻¹^3*a⁻¹^6) * hc + (-(a*a⁻¹
          + 1)*(a^9*d*b^6*b⁻¹^5*d⁻¹^3*a⁻¹^8 - a^9*b^6*b⁻¹^5*d⁻¹^2*a⁻¹^8
          + a^7*d*b^6*b⁻¹^5*d⁻¹^3*a⁻¹^6 - a^7*b^6*b⁻¹^5*d⁻¹^2*a⁻¹^6 - a^5*b^6*b⁻¹^5*d⁻¹^2*a⁻¹^4
          - a^4*d^2*b^8*b⁻¹^5*d⁻¹^3*a⁻¹^6 + a^4*b^3*d⁻¹*a⁻¹^6 + a^4*a⁻¹^4 + a^2*b^3*d⁻¹*a⁻¹^4
          + a^2*a⁻¹^2 + b^3*d⁻¹*a⁻¹^2 + 1)) * ea
          + (-a^6*a⁻¹^6*(a^5*d*b^6*b⁻¹^5*d⁻¹^3*a⁻¹^4 - a^5*b^6*b⁻¹^5*d⁻¹^2*a⁻¹^4 + b^3*d⁻¹*a⁻¹^2
          + 1)*(b^4*b⁻¹^4 + b^3*b⁻¹^3 + b^2*b⁻¹^2 + b*b⁻¹ + 1)) * eb
          + (a^6*b^5*b⁻¹^5*a⁻¹^6*(a^5*b^6*b⁻¹^5*d⁻¹^2*a⁻¹^4 - d^2*d⁻¹^2 - d*b^3*d⁻¹^2*a⁻¹^2
          - d*d⁻¹ - b^3*d⁻¹*a⁻¹^2 - 1)) * ed
    · have hw : b ^ 3 / (d * a ^ 2) * (a / b) ^ 2 = b / d := by
        simp only [div_eq_mul_inv, mul_inv, mul_pow, ← inv_pow]
        linear_combination b * d⁻¹ * (a * a⁻¹ + 1) * (b * b⁻¹) ^ 2 * ea + b * d⁻¹ * (b * b⁻¹ + 1) * eb
      have hcd : c = -(a / b * d) := by
        rw [div_eq_mul_inv]
        · linear_combination (b⁻¹) * hq + (-c) * eb
      have e5 := mul_inv_cancel₀ h5
      refine mul_left_cancel₀ h5 ?_
      rw [hinv i, ← bringLin_eq, bringLin, hw, hcd]; simp only [div_eq_mul_inv]
      · linear_combination (5*ζ^(i:ℕ)*5⁻¹*(-ζ^(3*(i:ℕ))*a + 5*ζ^(2*(i:ℕ))*d*b*5⁻¹*d⁻¹ - ζ^(2*(i:ℕ))*b
          + 5*ζ^(i:ℕ)*a*d^2*5⁻¹*b⁻¹*d⁻¹ - ζ^(i:ℕ)*a*d^2*b⁻¹*d⁻¹ - 5*ζ^(i:ℕ)*a*d*5⁻¹*b⁻¹ + ζ^(i:ℕ)*a*d*b⁻¹
          + 5*d*5⁻¹ - d)) * eb + (-5*ζ^(i:ℕ)*b*5⁻¹*b⁻¹*(ζ^(3*(i:ℕ))*a + ζ^(2*(i:ℕ))*b
          + 5*ζ^(i:ℕ)*a*d*5⁻¹*b⁻¹ - ζ^(i:ℕ)*a*d*b⁻¹ - 5*d*5⁻¹ + d)) * ed
          + (ζ^(i:ℕ)*(-ζ^(3*(i:ℕ))*a - 5*ζ^(2*(i:ℕ))*d*b^2*5⁻¹*b⁻¹*d⁻¹ + 5*ζ^(2*(i:ℕ))*d*b*5⁻¹*d⁻¹ - ζ^(2*(i:ℕ))*b
          + 5*ζ^(i:ℕ)*a*d^2*5⁻¹*b⁻¹*d⁻¹ - 5*ζ^(i:ℕ)*a*d*5⁻¹*b⁻¹ + ζ^(i:ℕ)*a*d*b⁻¹ - 5*d^2*b*5⁻¹*b⁻¹*d⁻¹
          + 5*d*5⁻¹ - d)) * e5

/-- The values of the coordinates from those of the eigen-coordinates. -/
theorem value_bl {ν : E → ℤ} (hn : IsNormVal ν)
    (hk : ∀ c : k, c ≠ 0 → ν (algebraMap k E c) = 0) (ζ : k) {e : Fin 4 → E} {f : Fin 4 → k}
    (h : ∀ i, Near ν 1 (e i - algebraMap k E (f i))) (i : Fin 5) :
    Near ν 1 (bl (algebraMap k E ζ) e i - algebraMap k E (bl ζ f i)) := by
  have hm : ∀ (n : ℕ) j, Near ν 1 (algebraMap k E ζ ^ n * (e j - algebraMap k E (f j))) :=
    fun n j => Near.mul_left hn (by rw [← map_pow]; exact Near.const hn hk _) (h j)
  have e1 : bl (algebraMap k E ζ) e i - algebraMap k E (bl ζ f i) =
      algebraMap k E ζ ^ (4 * (i : ℕ)) * (e 3 - algebraMap k E (f 3)) +
        algebraMap k E ζ ^ (3 * (i : ℕ)) * (e 2 - algebraMap k E (f 2)) -
        algebraMap k E ζ ^ (2 * (i : ℕ)) * (e 1 - algebraMap k E (f 1)) +
        algebraMap k E ζ ^ (i : ℕ) * (e 0 - algebraMap k E (f 0)) := by
    simp only [bl, map_add, map_sub, map_mul, map_pow]; ring
  rw [e1]
  exact Near.add hn (Near.sub hn (Near.add hn (hm _ _) (hm _ _)) (hm _ _)) (hm _ _)

/-- Values of homogeneous coordinates give the ratios. -/
theorem hasRatios_of_values {ι : Type*} {ν : E → ℤ} (hn : IsNormVal ν)
    (hk : ∀ c : k, c ≠ 0 → ν (algebraMap k E c) = 0) {z : ι → E} {v : ι → k}
    (h : ∀ i, Near ν 1 (z i - algebraMap k E (v i))) {c : E} (hc : c ≠ 0) {d : k} (hd : d ≠ 0)
    (hv : (fun i => d * v i) ≠ 0) : HasRatios k ν (fun i => c * z i) fun i => d * v i := by
  obtain ⟨j, hj⟩ := Function.ne_iff.1 hv
  have hvj : v j ≠ 0 := right_ne_zero_of_mul hj
  obtain ⟨h0, h1⟩ := Near.ord_eq_zero hn hk hvj (h j)
  refine ⟨j, hj, mul_ne_zero hc h0, fun i => ?_⟩
  rw [mul_div_mul_left _ _ hc, mul_div_mul_left _ _ hd]
  refine Near.of_mul hn h0 h1 ?_
  have e1 : z j * (z i / z j - algebraMap k E (v i / v j)) = z i - algebraMap k E (v i) -
      algebraMap k E (v i / v j) * (z j - algebraMap k E (v j)) := by
    rw [mul_sub, mul_div_cancel₀ _ h0, mul_sub, ← map_mul, div_mul_cancel₀ _ hvj]; ring
  rw [e1]
  exact Near.sub hn (h i) (Near.mul_left hn (Near.const hn hk _) (h j))

/-- **Every solution of the equations of Bring's curve comes from a place.** -/
theorem IsBring.exists_place {z : Fin 5 → E} (h : IsBring k z) {v : Fin 5 → k} (hv : v ≠ 0)
    (hB : BringEq v) : ∃ ν ∈ curvePoints k E, HasRatios k ν z v := by
  obtain ⟨ζ, hζ⟩ := exists_primitiveRoot (k := k) (by norm_num : 5 ≠ 0)
  have model : ∀ {z : Fin 5 → E}, IsBring k z → ∀ {v : Fin 5 → k}, v ≠ 0 →
      (∃ x t c : k, t ^ 5 * (x ^ 2 * (x - 1)) = -(x + 1) ∧ ∀ i, v i = c * bl ζ (eig x t) i) →
      ∃ ν ∈ curvePoints k E, HasRatios k ν z v := by
    rintro z h v hv ⟨a, b, d, hab, hv'⟩
    obtain rfl : v = fun i => d * bl ζ (eig a b) i := funext hv'
    have hd : d ≠ 0 := by
      rintro rfl
      exact hv (funext fun i => zero_mul _)
    obtain ⟨x, t, c, hm, hc, hz⟩ := exists_model_of_isBring h hζ
    obtain ⟨ν, hν, e1, e2⟩ := hm.exists_place hab
    rw [hz]
    exact ⟨ν, hν, hasRatios_of_values hν.1 hν.2.2 (value_bl hν.1 hν.2.2 ζ
      (Near.eig_value hν.1 hν.2.2 e1 e2)) hc hd hv⟩
  rcases bring_cases hζ hB with h1 | ⟨η, h5, h1, h2⟩
  · exact model h hv h1
  · set π := Equiv.swap (0 : Fin 5) 1 with hπ
    have hB' : BringEq (v ∘ π) := ⟨by rw [← hB.e1]; exact Equiv.sum_comp π v,
      by rw [Hyperelliptic.bringE2_perm, hB.e2], by rw [Hyperelliptic.bringE3_perm, hB.e3]⟩
    have hv0 : v 0 ≠ 0 := fun h0 => hv (funext fun i => by rw [h2 i, h0, mul_zero]; rfl)
    have hv' : v ∘ π ≠ 0 := fun h0 => hv0 (congrFun h0 1)
    rcases bring_cases hζ hB' with h3 | ⟨η', h5', h1', h2'⟩
    · obtain ⟨ν, hν, j, hj, hj', h4⟩ := model (Hyperelliptic.IsBring.perm h π) hv' h3
      refine ⟨ν, hν, π j, hj, hj', fun i => ?_⟩
      have := h4 (π.symm i)
      simpa using this
    · exfalso
      have e1 : v 1 = η * v 0 := by rw [h2 1]; simp
      have e2 : v 2 = η ^ 2 * v 0 := h2 2
      have e3 : v 0 = η' * v 1 := by have := h2' 1; simpa [hπ] using this
      have e4 : v 2 = η' ^ 2 * v 1 := h2' 2
      have f1 : η' * η = 1 := mul_right_cancel₀ hv0 (by rw [mul_assoc, ← e1, ← e3, one_mul])
      have hη : η ≠ 0 := right_ne_zero_of_mul (f1 ▸ one_ne_zero)
      have f2 : η' ^ 2 = η := by
        refine mul_right_cancel₀ (mul_ne_zero hη hv0) ?_
        rw [← e1, ← e4, e2, e1]; ring
      have f3 : η' ^ 3 = 1 := by rw [pow_succ, f2, mul_comm]; exact f1
      apply h1'
      linear_combination (η' ^ 3 + 1) * f3 - η' * h5'

end RiemannRoch
