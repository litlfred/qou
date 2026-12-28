import Mathlib.Algebra.Star.BigOperators
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Complex.BigOperators
import Mathlib.LinearAlgebra.StdBasis
import Mathlib.LinearAlgebra.Pi
import Mathlib.Analysis.Complex.Norm
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# The positive dagger on unitary representations, and `SU(2)`

Over a commutative ring `R` with an involution, the free module `R^ι` has the form
`⟨v, w⟩ = ∑ v̄ᵢ wᵢ`, and a map `f : R^ι → R^κ` has the conjugate transpose `f†`. Then
(`positive_dagger_algebra`):

* `f†` is the unique map with `⟨f v, w⟩ = ⟨v, f† w⟩`. The dagger is involutive, reverses products, fixes
  identities, is conjugate-linear and is compatible with tensor products;
* if `U` and `U'` are unitary and `f U = U' f`, then `f† U' = U f†`. So the dagger of a morphism of unitary
  representations is a morphism;
* over `ℂ`, `⟨f† f v, v⟩ = ∑ |(f v)ᵢ|² ≥ 0`, the eigenvalues of `f† f` are real and non-negative,
  `f† f = 0` only for `f = 0`, and the `C*`-identity holds: `M²` bounds `f† f` exactly when `M` bounds `f`;
* `SU(2)` preserves the form on `ℂ²`; a map that commutes with `SU(2)` is a scalar `λ`, and then
  `f† f = |λ|²`. A general `f` is not a scalar;
* `SL₂(ℂ)` preserves no positive form on `ℂ²`: no function `N` with `N(c v) = |c|² N(v)` that is non-zero on
  non-zero vectors is invariant under it.

No measured value enters.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.PositiveDaggerSU2

section Ring

variable {R : Type*} [CommRing R] [StarRing R]
variable {ι κ μ : Type*} [Fintype ι] [Fintype κ] [Fintype μ] [DecidableEq ι] [DecidableEq κ] [DecidableEq μ]

/-- The form `⟨v, w⟩ = ∑ v̄ᵢ wᵢ`. -/
def herm (v w : ι → R) : R := ∑ i, star (v i) * w i

/-- The conjugate transpose. -/
def dag (f : (ι → R) →ₗ[R] (κ → R)) : (κ → R) →ₗ[R] (ι → R) where
  toFun w j := herm (f (Pi.single j 1)) w
  map_add' u v := by ext j; simp [herm, mul_add, Finset.sum_add_distrib]
  map_smul' c v := by ext j; simp [herm, Finset.mul_sum, mul_left_comm]

theorem dag_apply (f : (ι → R) →ₗ[R] (κ → R)) (w : κ → R) (j : ι) :
    dag f w j = ∑ i, star (f (Pi.single j 1) i) * w i := rfl

omit [StarRing R] in
theorem map_eq (f : (ι → R) →ₗ[R] (κ → R)) (v : ι → R) (k : κ) :
    f v k = ∑ j, v j * f (Pi.single j 1) k := by
  conv_lhs => rw [← Finset.univ_sum_single v, map_sum, Finset.sum_apply]
  refine Finset.sum_congr rfl fun j _ => ?_
  have : Pi.single j (v j) = v j • (Pi.single j 1 : ι → R) := by
    rw [← Pi.single_smul, smul_eq_mul, mul_one]
  rw [this, map_smul, Pi.smul_apply, smul_eq_mul]

omit [DecidableEq ι] in
theorem herm_star (v w : ι → R) : star (herm v w) = herm w v := by
  simp [herm, star_sum, mul_comm]

/-- **The adjoint equation.** -/
theorem herm_dag (f : (ι → R) →ₗ[R] (κ → R)) (v : ι → R) (w : κ → R) : herm (f v) w = herm v (dag f w) := by
  simp only [herm, dag_apply, Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [map_eq, star_sum, Finset.sum_mul]
  exact Finset.sum_congr rfl fun j _ => by rw [star_mul']; ring

theorem herm_single (v : ι → R) (j : ι) : herm (Pi.single j 1) v = v j := by
  rw [herm, Finset.sum_eq_single j (fun i _ h => by rw [Pi.single_eq_of_ne h, star_zero, zero_mul]) (by simp)]
  simp

theorem herm_ext {v w : ι → R} (h : ∀ u, herm u v = herm u w) : v = w :=
  funext fun j => by rw [← herm_single v j, h, herm_single]

theorem dag_unique (f : (ι → R) →ₗ[R] (κ → R)) (g : (κ → R) →ₗ[R] (ι → R))
    (h : ∀ v w, herm (f v) w = herm v (g w)) : g = dag f :=
  LinearMap.ext fun w => herm_ext fun u => by rw [← h, herm_dag]

theorem dag_dag (f : (ι → R) →ₗ[R] (κ → R)) : dag (dag f) = f :=
  (dag_unique _ _ fun w v => by rw [← herm_star, ← herm_dag, herm_star]).symm

theorem dag_comp (f : (ι → R) →ₗ[R] (κ → R)) (g : (κ → R) →ₗ[R] (μ → R)) : dag (g ∘ₗ f) = dag f ∘ₗ dag g :=
  (dag_unique _ _ fun v w => by simp only [LinearMap.comp_apply]; rw [herm_dag, herm_dag]).symm

theorem dag_id : dag (LinearMap.id : (ι → R) →ₗ[R] (ι → R)) = LinearMap.id :=
  (dag_unique _ _ fun _ _ => rfl).symm

theorem dag_add_smul (c : R) (f g : (ι → R) →ₗ[R] (κ → R)) : dag (c • f + g) = star c • dag f + dag g := by
  refine LinearMap.ext fun w => funext fun j => ?_
  simp only [dag_apply, LinearMap.add_apply, LinearMap.smul_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul,
    star_add, star_mul', add_mul, Finset.sum_add_distrib, Finset.mul_sum, mul_assoc]

theorem dag_single (f : (ι → R) →ₗ[R] (κ → R)) (i : κ) (j : ι) :
    dag f (Pi.single i 1) j = star (f (Pi.single j 1) i) := by
  rw [dag_apply, Finset.sum_eq_single i (fun k _ h => by rw [Pi.single_eq_of_ne h, mul_zero]) (by simp),
    Pi.single_eq_same, mul_one]

/-- The tensor product of two maps, in the basis of pairs. -/
def tens {ι' κ' : Type*} [Fintype ι'] [DecidableEq ι'] (f : (ι → R) →ₗ[R] (κ → R)) (g : (ι' → R) →ₗ[R] (κ' → R)) :
    (ι × ι' → R) →ₗ[R] (κ × κ' → R) where
  toFun v k := ∑ j, v j * (f (Pi.single j.1 1) k.1 * g (Pi.single j.2 1) k.2)
  map_add' u v := by ext k; simp [add_mul, Finset.sum_add_distrib]
  map_smul' c v := by ext k; simp [Finset.mul_sum, mul_assoc]

theorem dag_tens {ι' κ' : Type*} [Fintype ι'] [DecidableEq ι'] [Fintype κ'] [DecidableEq κ']
    (f : (ι → R) →ₗ[R] (κ → R)) (g : (ι' → R) →ₗ[R] (κ' → R)) : dag (tens f g) = tens (dag f) (dag g) := by
  refine LinearMap.ext fun w => funext fun j => ?_
  have h1 : ∀ k, tens f g (Pi.single j 1) k = f (Pi.single j.1 1) k.1 * g (Pi.single j.2 1) k.2 := fun k => by
    change ∑ i, (Pi.single j 1 : ι × ι' → R) i * _ = _
    rw [Finset.sum_eq_single j (fun i _ h => by rw [Pi.single_eq_of_ne h, zero_mul]) (by simp), Pi.single_eq_same, one_mul]
  change _ = ∑ i, w i * _
  rw [dag_apply]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [h1, dag_single, dag_single, star_mul', mul_comm]

/-- **The dagger of a morphism of unitary representations is a morphism.** -/
theorem dag_intertwines (f : (ι → R) →ₗ[R] (κ → R)) (U : (ι → R) →ₗ[R] (ι → R)) (U' : (κ → R) →ₗ[R] (κ → R))
    (hU : U ∘ₗ dag U = LinearMap.id) (hU' : dag U' ∘ₗ U' = LinearMap.id) (h : f ∘ₗ U = U' ∘ₗ f) :
    dag f ∘ₗ U' = U ∘ₗ dag f := by
  have h1 : dag U ∘ₗ dag f = dag f ∘ₗ dag U' := by rw [← dag_comp, ← dag_comp, h]
  calc dag f ∘ₗ U' = (U ∘ₗ dag U) ∘ₗ dag f ∘ₗ U' := by rw [hU, LinearMap.id_comp]
    _ = U ∘ₗ (dag U ∘ₗ dag f) ∘ₗ U' := by simp only [LinearMap.comp_assoc]
    _ = U ∘ₗ dag f ∘ₗ (dag U' ∘ₗ U') := by rw [h1]; simp only [LinearMap.comp_assoc]
    _ = U ∘ₗ dag f := by rw [hU', LinearMap.comp_id]

end Ring

section Complex

variable {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq ι] [DecidableEq κ]

/-- The squared length `∑ |vᵢ|²`. -/
def sq (v : ι → ℂ) : ℝ := ∑ i, Complex.normSq (v i)

omit [DecidableEq ι] in
theorem sq_nonneg' (v : ι → ℂ) : 0 ≤ sq v := Finset.sum_nonneg fun i _ => Complex.normSq_nonneg _

omit [DecidableEq ι] in
theorem herm_self (v : ι → ℂ) : herm v v = (sq v : ℂ) := by
  rw [herm, sq, Complex.ofReal_sum]
  exact Finset.sum_congr rfl fun i _ => by rw [Complex.star_def, Complex.normSq_eq_conj_mul_self]

omit [DecidableEq ι] in
theorem sq_eq_zero {v : ι → ℂ} (h : sq v = 0) : v = 0 := funext fun i =>
  Complex.normSq_eq_zero.1 ((Finset.sum_eq_zero_iff_of_nonneg fun i _ => Complex.normSq_nonneg _).1 h i (Finset.mem_univ i))

omit [DecidableEq ι] in
/-- Cauchy–Schwarz. -/
theorem cauchy (v w : ι → ℂ) : Complex.normSq (herm v w) ≤ sq v * sq w := by
  have h0 : ∀ z : ℂ, Complex.normSq z = ‖z‖ ^ 2 := fun z => Complex.normSq_eq_norm_sq z
  have h1 : ‖herm v w‖ ≤ ∑ i, ‖v i‖ * ‖w i‖ := (norm_sum_le _ _).trans (le_of_eq (Finset.sum_congr rfl fun i _ => by
    rw [Complex.norm_mul, Complex.star_def, Complex.norm_conj]))
  calc Complex.normSq (herm v w) = ‖herm v w‖ ^ 2 := h0 _
    _ ≤ (∑ i, ‖v i‖ * ‖w i‖) ^ 2 := pow_le_pow_left₀ (norm_nonneg _) h1 2
    _ ≤ (∑ i, ‖v i‖ ^ 2) * ∑ i, ‖w i‖ ^ 2 := Finset.sum_mul_sq_le_sq_mul_sq _ _ _
    _ = sq v * sq w := by simp only [sq, h0]

theorem dag_self (f : (ι → ℂ) →ₗ[ℂ] (κ → ℂ)) (v : ι → ℂ) : herm (dag f (f v)) v = (sq (f v) : ℂ) := by
  rw [← herm_star, ← herm_dag, herm_self, Complex.star_def, Complex.conj_ofReal]

theorem sq_map (f : (ι → ℂ) →ₗ[ℂ] (κ → ℂ)) (v : ι → ℂ) : sq (f v) ^ 2 ≤ sq (dag f (f v)) * sq v := by
  have h := cauchy (dag f (f v)) v
  rw [dag_self, Complex.normSq_ofReal, ← pow_two] at h
  exact h

/-- **The `C*`-identity**, on squared lengths: `M` bounds `‖f‖²` exactly when `M²` bounds `‖f† f‖²`. -/
theorem cstar (f : (ι → ℂ) →ₗ[ℂ] (κ → ℂ)) (M : ℝ) (hM : 0 ≤ M) :
    (∀ v, sq (f v) ≤ M * sq v) ↔ ∀ v, sq (dag f (f v)) ≤ M ^ 2 * sq v := by
  constructor
  · intro h v
    have hd : ∀ w, sq (dag f w) ≤ M * sq w := by
      intro w
      have h1 := sq_map (dag f) w
      rw [dag_dag] at h1
      have h2 := h (dag f w)
      rcases (sq_nonneg' (dag f w)).eq_or_lt with h0 | h0
      · rw [← h0]; exact mul_nonneg hM (sq_nonneg' w)
      · refine le_of_mul_le_mul_left ?_ h0
        nlinarith [mul_le_mul_of_nonneg_right h2 (sq_nonneg' w)]
    calc sq (dag f (f v)) ≤ M * sq (f v) := hd _
      _ ≤ M * (M * sq v) := mul_le_mul_of_nonneg_left (h v) hM
      _ = M ^ 2 * sq v := by ring
  · intro h v
    have h1 := (sq_map f v).trans (mul_le_mul_of_nonneg_right (h v) (sq_nonneg' v))
    refine (abs_le_of_sq_le_sq' (a := sq (f v)) (b := M * sq v) (by nlinarith) (mul_nonneg hM (sq_nonneg' v))).2

/-- The action of the array with rows `(a, b)`, `(c, d)` on `ℂ²`. -/
def act (a b c d : ℂ) : (Fin 2 → ℂ) →ₗ[ℂ] (Fin 2 → ℂ) where
  toFun v := ![a * v 0 + b * v 1, c * v 0 + d * v 1]
  map_add' u v := by ext i; fin_cases i <;> simp <;> ring
  map_smul' r v := by ext i; fin_cases i <;> simp <;> ring

/-- An element of `SU(2)`. -/
def su (a b : ℂ) : (Fin 2 → ℂ) →ₗ[ℂ] (Fin 2 → ℂ) := act a b (-star b) (star a)

theorem su_preserves {a b : ℂ} (h : a * star a + b * star b = 1) (v w : Fin 2 → ℂ) :
    herm (su a b v) (su a b w) = herm v w := by
  simp only [herm, su, act, Fin.sum_univ_two, LinearMap.coe_mk, AddHom.coe_mk, Matrix.cons_val_zero,
    Matrix.cons_val_one, star_add, star_mul', star_neg, star_star]
  linear_combination (star (v 0) * w 0 + star (v 1) * w 1) * h

/-- **Schur's lemma for `ℂ²`**: a map that commutes with `SU(2)` is a scalar. -/
theorem su_schur (f : (Fin 2 → ℂ) →ₗ[ℂ] (Fin 2 → ℂ))
    (h : ∀ a b : ℂ, a * star a + b * star b = 1 → f ∘ₗ su a b = su a b ∘ₗ f) : ∃ c : ℂ, f = c • LinearMap.id := by
  have hI := h Complex.I 0 (by simp)
  have hJ := h 0 1 (by simp)
  have e1 := congrFun (LinearMap.congr_fun hI (Pi.single 0 1)) 1
  have e2 := congrFun (LinearMap.congr_fun hI (Pi.single 1 1)) 0
  have e3 := congrFun (LinearMap.congr_fun hJ (Pi.single 1 1)) 0
  simp only [LinearMap.comp_apply, su, act, LinearMap.coe_mk, AddHom.coe_mk] at e1 e2 e3
  rw [map_eq f] at e1 e2 e3
  simp [Fin.sum_univ_two] at e1 e2 e3
  have two : ∀ z : ℂ, Complex.I * z = -(Complex.I * z) → z = 0 := fun z hz => by
    have h2 : (2 * Complex.I) * z = 0 := by linear_combination hz
    exact (mul_eq_zero.1 h2).resolve_left (mul_ne_zero two_ne_zero Complex.I_ne_zero)
  have o1 : f (Pi.single 0 1) 1 = 0 := two _ e1
  have o2 : f (Pi.single 1 1) 0 = 0 := two _ e2.symm
  refine ⟨f (Pi.single 0 1) 0, LinearMap.ext fun v => funext fun i => ?_⟩
  rw [map_eq f v i, Fin.sum_univ_two]
  fin_cases i
  · simp [o2, mul_comm]
  · simp [o1, e3, mul_comm]

/-- **The algebra of the positive dagger.** -/
theorem positive_dagger_algebra.{u, v} :
    -- the dagger over a commutative ring with involution
    (∀ (R : Type u) [CommRing R] [StarRing R] (ι κ μ : Type v) [Fintype ι] [Fintype κ] [Fintype μ] [DecidableEq ι]
      [DecidableEq κ] [DecidableEq μ] (f : (ι → R) →ₗ[R] (κ → R)),
      (∀ i j, dag f (Pi.single i 1) j = star (f (Pi.single j 1) i)) ∧
      (∀ v w, herm (f v) w = herm v (dag f w)) ∧
      (∀ g : (κ → R) →ₗ[R] (ι → R), (∀ v w, herm (f v) w = herm v (g w)) → g = dag f) ∧
      dag (dag f) = f ∧ (∀ g : (κ → R) →ₗ[R] (μ → R), dag (g ∘ₗ f) = dag f ∘ₗ dag g) ∧
      dag (LinearMap.id : (ι → R) →ₗ[R] (ι → R)) = LinearMap.id ∧
      (∀ (c : R) (g : (ι → R) →ₗ[R] (κ → R)), dag (c • f + g) = star c • dag f + dag g) ∧
      (∀ (ν : Type v) [Fintype ν] [DecidableEq ν] (g : (μ → R) →ₗ[R] (ν → R)), dag (tens f g) = tens (dag f) (dag g)) ∧
      (∀ (U : (ι → R) →ₗ[R] (ι → R)) (U' : (κ → R) →ₗ[R] (κ → R)), U ∘ₗ dag U = LinearMap.id →
        dag U' ∘ₗ U' = LinearMap.id → f ∘ₗ U = U' ∘ₗ f → dag f ∘ₗ U' = U ∘ₗ dag f)) ∧
    -- positivity over `ℂ`
    (∀ (ι κ : Type v) [Fintype ι] [Fintype κ] [DecidableEq ι] [DecidableEq κ] (f : (ι → ℂ) →ₗ[ℂ] (κ → ℂ)),
      (∀ v, herm (dag f (f v)) v = (sq (f v) : ℂ) ∧ 0 ≤ sq (f v)) ∧
      (∀ (c : ℂ) (v : ι → ℂ), v ≠ 0 → dag f (f v) = c • v → ∃ r : ℝ, 0 ≤ r ∧ c = r) ∧
      (dag f ∘ₗ f = 0 → f = 0) ∧
      (∀ M : ℝ, 0 ≤ M → ((∀ v, sq (f v) ≤ M * sq v) ↔ ∀ v, sq (dag f (f v)) ≤ M ^ 2 * sq v))) ∧
    -- `SU(2)` on `ℂ²`
    (∀ a b : ℂ, a * star a + b * star b = 1 → ∀ v w, herm (su a b v) (su a b w) = herm v w) ∧
    (∀ f : (Fin 2 → ℂ) →ₗ[ℂ] (Fin 2 → ℂ),
      (∀ a b : ℂ, a * star a + b * star b = 1 → f ∘ₗ su a b = su a b ∘ₗ f) →
      ∃ c : ℂ, f = c • LinearMap.id ∧ dag f ∘ₗ f = (Complex.normSq c : ℂ) • LinearMap.id) ∧
    (∃ f : (Fin 2 → ℂ) →ₗ[ℂ] (Fin 2 → ℂ), ∀ c : ℂ, f ≠ c • LinearMap.id) ∧
    -- `SL₂(ℂ)` preserves no positive form
    (¬∃ N : (Fin 2 → ℂ) → ℝ, (∀ (c : ℂ) v, N (c • v) = Complex.normSq c * N v) ∧ (∀ v, v ≠ 0 → 0 < N v) ∧
      ∀ a b c d : ℂ, a * d - b * c = 1 → ∀ v, N (act a b c d v) = N v) := by
  refine ⟨fun R _ _ ι κ μ _ _ _ _ _ _ f => ⟨dag_single f, herm_dag f, dag_unique f, dag_dag f, fun g => dag_comp f g, dag_id,
      fun c g => dag_add_smul c f g, fun ν _ _ g => dag_tens f g, fun U U' => dag_intertwines f U U'⟩,
    fun ι κ _ _ _ _ f => ⟨fun v => ⟨dag_self f v, sq_nonneg' _⟩, fun c v hv hc => ?_, fun h => ?_, cstar f⟩,
    fun a b h => su_preserves h, fun f h => ?_, ⟨act 1 0 0 0, fun c h => ?_⟩, ?_⟩
  · have h1 := dag_self f v
    have h2 : herm (c • v) v = star c * (sq v : ℂ) := by
      rw [← herm_self, herm, herm, Finset.mul_sum]
      exact Finset.sum_congr rfl fun i _ => by simp [mul_assoc]
    rw [hc, h2] at h1
    have hs : 0 < sq v := lt_of_le_of_ne (sq_nonneg' v) fun h => hv (sq_eq_zero h.symm)
    refine ⟨sq (f v) / sq v, div_nonneg (sq_nonneg' _) hs.le, ?_⟩
    have h3 : star c = ((sq (f v) / sq v : ℝ) : ℂ) := by
      rw [Complex.ofReal_div, ← h1, mul_div_cancel_right₀ _ (Complex.ofReal_ne_zero.2 hs.ne')]
    rw [← star_star c, h3, Complex.star_def, Complex.conj_ofReal]
  · refine LinearMap.ext fun v => sq_eq_zero ?_
    have h1 := dag_self f v
    rw [show dag f (f v) = 0 from LinearMap.congr_fun h v] at h1
    rw [← Complex.ofReal_inj, ← h1]; simp [herm]
  · obtain ⟨c, rfl⟩ := su_schur f h
    refine ⟨c, rfl, ?_⟩
    have := dag_add_smul c (LinearMap.id : (Fin 2 → ℂ) →ₗ[ℂ] _) 0
    have h0 : dag (0 : (Fin 2 → ℂ) →ₗ[ℂ] (Fin 2 → ℂ)) = 0 := (dag_unique _ _ fun v w => by simp [herm]).symm
    rw [add_zero, h0, add_zero, dag_id] at this
    rw [this, LinearMap.smul_comp, LinearMap.id_comp, smul_smul, Complex.normSq_eq_conj_mul_self]; rfl
  · have h1 := congrFun (LinearMap.congr_fun h (Pi.single 0 1)) 0
    have h2 := congrFun (LinearMap.congr_fun h (Pi.single 1 1)) 1
    simp [act] at h1 h2
    exact one_ne_zero (h1.trans h2.symm)
  · rintro ⟨N, h1, h2, h3⟩
    have hv : (Pi.single 0 1 : Fin 2 → ℂ) ≠ 0 := fun h => one_ne_zero (α := ℂ) (by simpa using congrFun h 0)
    have e := h3 2 0 0 2⁻¹ (by norm_num) (Pi.single 0 1)
    have e' : act 2 0 0 2⁻¹ (Pi.single 0 1) = (2 : ℂ) • (Pi.single 0 1 : Fin 2 → ℂ) := by
      ext i; fin_cases i <;> simp [act]
    rw [e', h1] at e
    have := h2 _ hv
    norm_num at e
    linarith

end Complex

end QOU.BraidKnot.PositiveDaggerSU2
