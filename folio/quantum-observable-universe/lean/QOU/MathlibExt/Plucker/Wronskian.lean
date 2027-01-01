import QOU.MathlibExt.Plucker.Local
import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.Alternating.Curry
import Mathlib.Algebra.BigOperators.Fin

/-!
# Wronskians

For a map `E : K → K` and a family `f : Fin n → K`, `wronskianMap E f` is the endomorphism of
`Fin n → K` that sends the `j`-th basis vector to the column `(E^[i] (f j))ᵢ`, and
`wronskian E f` is its determinant. The algebraic statements hold over any commutative ring `K`;
only `ord_wronskian` divides, so it asks for a field.

* `det_triangular`: an alternating map takes a triangular combination of arguments to the product
  of the diagonal times its value.
* `wronskian_of_expand`: if `E^[i] (φ y) = Σ_{l ≤ i} T i l · D^[l] y`, then the Wronskian of
  `φ ∘ f` for `E` is `Π T i i` times the Wronskian of `f` for `D`.
* `iterate_smul_mul`, `coef_diag`: for a derivation `D`, `(c • D)^[i] (h y)` is such an
  expansion, with diagonal `c ^ i h`.
* `wronskian_smul_mul`: `W_{c D}(h f) = c ^ (n choose 2) h ^ n W_D(f)`.
* `wronskian_linearCombination`: a change of basis with constant coefficients multiplies the
  Wronskian by a constant.
* `wronskian_cons_one`: `W(1, y) = W(E y)` when `E 1 = 0`.
* `ord_wronskian`: if `E` lowers the order of every element of nonzero order by exactly one,
  the Wronskian of nonzero elements of pairwise different orders is nonzero, of order
  `Σ ν (f j) - (n choose 2)`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Finset

namespace RiemannRoch

section triangular

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- An injective self-map of `Fin n` that does not decrease is the identity. -/
theorem eq_id_of_le {n : ℕ} {r : Fin n → Fin n} (hr : Function.Injective r)
    (h : ∀ l, l ≤ r l) : r = id := by
  have hb := Finite.injective_iff_bijective.1 hr
  have hs : ∑ l, (r l : ℕ) = ∑ l : Fin n, (l : ℕ) :=
    Equiv.sum_comp (Equiv.ofBijective r hb) (fun i : Fin n => (i : ℕ))
  funext l
  have := (Finset.sum_eq_sum_iff_of_le (s := univ) (f := fun l : Fin n => (l : ℕ))
    (g := fun l => (r l : ℕ)) fun l _ => h l).1 hs.symm l (mem_univ l)
  exact Fin.ext this.symm

/-- An injective self-map of `Fin n` that does not increase is the identity. -/
theorem eq_id_of_ge {n : ℕ} {r : Fin n → Fin n} (hr : Function.Injective r)
    (h : ∀ l, r l ≤ l) : r = id := by
  have hb := Finite.injective_iff_bijective.1 hr
  have hs : ∑ l, (r l : ℕ) = ∑ l : Fin n, (l : ℕ) :=
    Equiv.sum_comp (Equiv.ofBijective r hb) (fun i : Fin n => (i : ℕ))
  funext l
  exact Fin.ext ((Finset.sum_eq_sum_iff_of_le (s := univ) (f := fun l => (r l : ℕ))
    (g := fun l : Fin n => (l : ℕ)) fun l _ => h l).1 hs l (mem_univ l))

/-- **Triangular combinations.** If the `l`-th argument is a combination of the `g i` with
`i ∈ s l`, and the only injective choice `r l ∈ s l` is the identity, the alternating map is the
product of the diagonal coefficients times its value at `g`. -/
theorem det_triangular {n : ℕ} (A : M [⋀^Fin n]→ₗ[R] R) (g : Fin n → M)
    (s : Fin n → Finset (Fin n)) (T : Fin n → Fin n → R) (hs : ∀ l, l ∈ s l)
    (hid : ∀ r : Fin n → Fin n, Function.Injective r → (∀ l, r l ∈ s l) → r = id) :
    A (fun l => ∑ i ∈ s l, T i l • g i) = (∏ l, T l l) * A g := by
  change A.toMultilinearMap (fun l => ∑ i ∈ s l, (fun l i => T i l • g i) l i) = _
  rw [MultilinearMap.map_sum_finset]
  rw [Finset.sum_eq_single (id : Fin n → Fin n)]
  · rw [MultilinearMap.map_smul_univ, smul_eq_mul]
    rfl
  · intro r hr hne
    rw [MultilinearMap.map_smul_univ]
    have hinj : ¬ Function.Injective (fun l => g (r l)) := fun h =>
      hne (hid r (Function.Injective.of_comp h) fun l => Fintype.mem_piFinset.1 hr l)
    rw [AlternatingMap.coe_multilinearMap, A.map_eq_zero_of_not_injective _ hinj, smul_zero]
  · intro h
    exact (h (Fintype.mem_piFinset.2 fun l => hs l)).elim

end triangular

variable {K : Type*} [CommRing K]

/-- The column `(E^[i] (f j))ᵢ`. -/
def column (E : K → K) {n : ℕ} (f : Fin n → K) (j : Fin n) : Fin n → K := fun i => E^[i] (f j)

/-- The endomorphism with the columns `(E^[i] (f j))ᵢ`. -/
def wronskianMap (E : K → K) {n : ℕ} (f : Fin n → K) : (Fin n → K) →ₗ[K] (Fin n → K) :=
  ∑ j, (LinearMap.proj j : (Fin n → K) →ₗ[K] K).smulRight (column E f j)

/-- The Wronskian, the determinant of `wronskianMap E f`. -/
noncomputable def wronskian (E : K → K) {n : ℕ} (f : Fin n → K) : K :=
  LinearMap.det (wronskianMap E f)

theorem wronskianMap_single (E : K → K) {n : ℕ} (f : Fin n → K) (j : Fin n) :
    wronskianMap E f (Pi.basisFun K (Fin n) j) = column E f j := by
  simp only [wronskianMap, FunLike.coe_sum, Finset.sum_apply, LinearMap.smulRight_apply,
    LinearMap.proj_apply, Pi.basisFun_apply, Pi.single_apply]
  simp

/-- The Wronskian is the determinant of the columns. -/
theorem wronskian_eq (E : K → K) {n : ℕ} (f : Fin n → K) :
    wronskian E f = (Pi.basisFun K (Fin n)).det (column E f) := by
  have h := (Pi.basisFun K (Fin n)).det_comp (wronskianMap E f) (Pi.basisFun K (Fin n))
  rw [Module.Basis.det_self, mul_one] at h
  rw [wronskian, ← h]
  congr 1
  funext j
  exact wronskianMap_single E f j

/-- The endomorphism `u ↦ (Σ_{l ≤ i} T i l u l)ᵢ`. -/
noncomputable def lowerMap {n : ℕ} (T : ℕ → ℕ → K) : (Fin n → K) →ₗ[K] (Fin n → K) :=
  LinearMap.pi fun i => ∑ l : Fin n, (if (l : ℕ) ≤ i then T i l else 0) •
    (LinearMap.proj l : (Fin n → K) →ₗ[K] K)

theorem lowerMap_apply {n : ℕ} (T : ℕ → ℕ → K) (u : Fin n → K) (i : Fin n) :
    lowerMap T u i = ∑ l : Fin n, (if (l : ℕ) ≤ i then T i l else 0) * u l := by
  simp only [lowerMap, LinearMap.pi_apply, FunLike.coe_sum, Finset.sum_apply,
    LinearMap.smul_apply, LinearMap.proj_apply, smul_eq_mul]
  rw [LinearMap.sum_apply]; simp only [LinearMap.smul_apply, LinearMap.proj_apply, smul_eq_mul]

theorem det_lowerMap {n : ℕ} (T : ℕ → ℕ → K) :
    LinearMap.det (lowerMap (n := n) T) = ∏ i : Fin n, T i i := by
  have h := (Pi.basisFun K (Fin n)).det_comp (lowerMap T) (Pi.basisFun K (Fin n))
  rw [Module.Basis.det_self, mul_one] at h
  rw [← h]
  have e : (lowerMap T ∘ Pi.basisFun K (Fin n)) = fun l => ∑ i ∈ univ.filter (l ≤ ·),
      (fun i l : Fin n => (T i l : K)) i l • Pi.basisFun K (Fin n) i := by
    funext l m
    rw [Function.comp_apply, lowerMap_apply, Finset.sum_apply]
    rw [Finset.sum_eq_single l (fun b _ hb => by
      rw [Pi.basisFun_apply, Pi.single_apply, if_neg hb, mul_zero]) (by simp)]
    rw [Pi.basisFun_apply, Pi.single_eq_same, mul_one]
    by_cases hl : l ≤ m
    · rw [Finset.sum_eq_single m (fun b _ hb => by
        rw [Pi.smul_apply, Pi.basisFun_apply, Pi.single_apply, if_neg (Ne.symm hb), smul_zero])
        (by simp [hl]), Pi.smul_apply, Pi.basisFun_apply, Pi.single_eq_same, smul_eq_mul,
        mul_one, if_pos (Fin.le_def.1 hl)]
    · rw [if_neg (fun h => hl (Fin.le_def.2 h)), Finset.sum_eq_zero fun b hb => by
        have hb' : l ≤ b := (Finset.mem_filter.1 hb).2
        have hbm : b ≠ m := fun h => hl (h ▸ hb')
        rw [Pi.smul_apply, Pi.basisFun_apply, Pi.single_apply, if_neg (Ne.symm hbm), smul_zero]]
  rw [e, det_triangular _ _ _ _ (fun l => by simp)
    (fun r hr h => eq_id_of_le hr fun l => by simpa using h l), Module.Basis.det_self, mul_one]

/-- **A triangular change of rows.** -/
theorem wronskian_of_expand (E D φ : K → K) (T : ℕ → ℕ → K)
    (hT : ∀ i y, E^[i] (φ y) = ∑ l ∈ range (i + 1), T i l * D^[l] y) {n : ℕ} (f : Fin n → K) :
    wronskian E (fun j => φ (f j)) = (∏ i : Fin n, T i i) * wronskian D f := by
  have hM : column E (fun j => φ (f j)) = lowerMap T ∘ column D f := by
    funext j i
    simp only [column, Function.comp_apply, lowerMap_apply, hT]
    rw [Fin.sum_univ_eq_sum_range (fun l => (if l ≤ (i : ℕ) then T i l else 0) * D^[l] (f j)) n]
    have hsub : range ((i : ℕ) + 1) ⊆ range n := fun x hx => by
      rw [mem_range] at hx ⊢; omega
    rw [← sum_subset hsub fun l _ hl => by
      rw [mem_range, not_lt] at hl; rw [if_neg (by omega), zero_mul]]
    refine sum_congr rfl fun l hl => ?_
    rw [if_pos (Nat.lt_succ_iff.1 (mem_range.1 hl))]
  rw [wronskian_eq, wronskian_eq, hM, Module.Basis.det_comp, det_lowerMap]

section derivation

variable {k : Type*} [CommRing k] [Algebra k K] (D : Derivation k K K) (c h : K)
/-- The coefficients of `(c • D)^[i] (h y)` in the `D^[l] y`. -/
def coef : ℕ → ℕ → K
  | 0, l => if l = 0 then h else 0
  | i + 1, l => c * (D (coef i l) + if l = 0 then 0 else coef i (l - 1))

theorem coef_eq_zero_of_lt : ∀ i l, i < l → coef D c h i l = 0
  | 0, l, hl => by simp [coef, Nat.pos_iff_ne_zero.1 hl]
  | i + 1, l, hl => by
    rw [coef, coef_eq_zero_of_lt i l (by omega), map_zero, zero_add, if_neg (by omega),
      coef_eq_zero_of_lt i (l - 1) (by omega), mul_zero]

theorem coef_diag : ∀ i, coef D c h i i = c ^ i * h
  | 0 => by simp [coef]
  | i + 1 => by
    rw [coef, coef_eq_zero_of_lt D c h i (i + 1) (by omega), map_zero, zero_add, if_neg (by omega),
      Nat.add_sub_cancel, coef_diag i, pow_succ]
    ring

theorem iterate_smul_mul : ∀ (i : ℕ) (y : K),
    (⇑(c • D))^[i] (h * y) = ∑ l ∈ range (i + 1), coef D c h i l * (⇑D)^[l] y
  | 0, y => by simp [coef]
  | i + 1, y => by
    rw [Function.iterate_succ_apply', iterate_smul_mul i y, Derivation.smul_apply, map_sum,
      smul_eq_mul, mul_sum]
    have e1 : ∀ l ∈ range (i + 1), c * D (coef D c h i l * (⇑D)^[l] y) =
        c * D (coef D c h i l) * (⇑D)^[l] y + c * coef D c h i l * (⇑D)^[l + 1] y := by
      intro l _
      rw [D.leibniz, smul_eq_mul, smul_eq_mul, Function.iterate_succ_apply']
      ring
    rw [sum_congr rfl e1, sum_add_distrib]
    have e2 : ∀ l, coef D c h (i + 1) l * (⇑D)^[l] y =
        c * D (coef D c h i l) * (⇑D)^[l] y +
          (if l = 0 then 0 else c * coef D c h i (l - 1) * (⇑D)^[l] y) := by
      intro l
      rw [coef]
      split_ifs <;> ring
    rw [sum_congr rfl fun l _ => e2 l, sum_add_distrib, sum_range_succ _ (i + 1),
      coef_eq_zero_of_lt D c h i (i + 1) (by omega), map_zero, mul_zero, zero_mul, add_zero,
      sum_range_succ' _ (i + 1)]
    simp

/-- **`W_{c D}(h f) = c ^ (n choose 2) h ^ n W_D(f)`.** -/
theorem wronskian_smul_mul {n : ℕ} (f : Fin n → K) :
    wronskian (⇑(c • D)) (fun j => h * f j) = c ^ n.choose 2 * h ^ n * wronskian D f := by
  rw [wronskian_of_expand (⇑(c • D)) D (h * ·) (coef D c h) (iterate_smul_mul D c h)]
  congr 1
  simp only [coef_diag]
  rw [prod_mul_distrib, prod_const, card_univ, Fintype.card_fin, Finset.prod_pow_eq_pow_sum,
    Fin.sum_univ_eq_sum_range (fun i => i) n, Nat.choose_two_right, ← sum_range_id_mul_two,
    Nat.mul_div_cancel _ (by norm_num)]

theorem wronskian_mul {n : ℕ} (f : Fin n → K) :
    wronskian D (fun j => h * f j) = h ^ n * wronskian D f := by
  have := wronskian_smul_mul D 1 h f
  rwa [one_smul, one_pow, one_mul] at this

theorem wronskian_smul {n : ℕ} (f : Fin n → K) :
    wronskian (⇑(c • D)) f = c ^ n.choose 2 * wronskian D f := by
  have := wronskian_smul_mul D c 1 f
  simp only [one_mul, one_pow, mul_one] at this
  exact this

/-- The values of the `k`-valued determinant in `K`. -/
theorem det_map {n : ℕ} (v : Fin n → Fin n → k) :
    (Pi.basisFun K (Fin n)).det (fun j l => algebraMap k K (v j l)) =
      algebraMap k K ((Pi.basisFun k (Fin n)).det v) := by
  let L : (Fin n → k) →ₗ[k] (Fin n → K) := (Algebra.linearMap k K).compLeft (Fin n)
  let Φ : (Fin n → k) [⋀^Fin n]→ₗ[k] K :=
    { toMultilinearMap :=
        ((Pi.basisFun K (Fin n)).det.toMultilinearMap.restrictScalars k).compLinearMap
          fun _ => L
      map_eq_zero_of_eq' := fun v i j hv hij =>
        (Pi.basisFun K (Fin n)).det.map_eq_zero_of_eq (fun m => L (v m)) (by
          change L (v i) = L (v j); rw [hv]) hij }
  let Ψ : (Fin n → k) [⋀^Fin n]→ₗ[k] K :=
    (Algebra.linearMap k K).compAlternatingMap (Pi.basisFun k (Fin n)).det
  have hL : ∀ i, L (Pi.basisFun k (Fin n) i) = Pi.basisFun K (Fin n) i := fun i => by
    funext m
    simp [L, Pi.single_apply]
  have key : Φ = Ψ := by
    refine (Pi.basisFun k (Fin n)).ext_alternating fun v hv => ?_
    obtain σ : Equiv.Perm (Fin n) := Equiv.ofBijective v (Finite.injective_iff_bijective.1 hv)
    have hσ : v = (Equiv.ofBijective v (Finite.injective_iff_bijective.1 hv) : Fin n → Fin n) :=
      rfl
    change (Pi.basisFun K (Fin n)).det (fun m => L (Pi.basisFun k (Fin n) (v m))) =
      algebraMap k K ((Pi.basisFun k (Fin n)).det fun m => Pi.basisFun k (Fin n) (v m))
    simp only [hL]
    rw [hσ]
    have e1 := (Pi.basisFun K (Fin n)).det.map_perm (Pi.basisFun K (Fin n))
      (Equiv.ofBijective v (Finite.injective_iff_bijective.1 hv))
    have e2 := (Pi.basisFun k (Fin n)).det.map_perm (Pi.basisFun k (Fin n))
      (Equiv.ofBijective v (Finite.injective_iff_bijective.1 hv))
    rw [Module.Basis.det_self] at e1 e2
    change (Pi.basisFun K (Fin n)).det ((Pi.basisFun K (Fin n)) ∘ _) =
      algebraMap k K ((Pi.basisFun k (Fin n)).det ((Pi.basisFun k (Fin n)) ∘ _))
    rw [e1, e2, Units.smul_def, Units.smul_def, map_zsmul, map_one]
  have := congrArg (fun F => F v) key
  (try simp only at this)
  first | exact this | (convert this using 2 <;> rfl)

/-- **A change of basis with constant coefficients multiplies the Wronskian by a constant.** -/
theorem wronskian_linearCombination {n : ℕ} (v : Fin n → Fin n → k) (f : Fin n → K) :
    wronskian D (fun j => ∑ l, v j l • f l) =
      wronskian D f * algebraMap k K ((Pi.basisFun k (Fin n)).det v) := by
  have hlin : ∀ (m : ℕ) (y : K), (⇑D)^[m] y = ((D : K →ₗ[k] K) ^ m) y := by
    intro m y; rw [Module.End.pow_apply]; rfl
  have hM : column D (fun j => ∑ l, v j l • f l) =
      wronskianMap D f ∘ fun j l => algebraMap k K (v j l) := by
    funext j i
    simp only [column, Function.comp_apply, wronskianMap, FunLike.coe_sum, Finset.sum_apply,
      LinearMap.smulRight_apply, LinearMap.proj_apply, Pi.smul_apply, smul_eq_mul]
    rw [hlin, map_sum]
    rw [LinearMap.sum_apply, Finset.sum_apply]
    refine Finset.sum_congr rfl fun l _ => ?_
    simp only [LinearMap.smulRight_apply, LinearMap.proj_apply, Pi.smul_apply, smul_eq_mul,
      column, map_smul, hlin]
    rw [Algebra.smul_def]
  rw [wronskian_eq D, hM, Module.Basis.det_comp, ← wronskian, det_map]

/-- `b.det (e₀, (0, w j)ⱼ) = b.det w`. -/
theorem det_cons_zero {n : ℕ} (w : Fin n → Fin n → K) :
    (Pi.basisFun K (Fin (n + 1))).det
      (Fin.cons (Pi.basisFun K (Fin (n + 1)) 0) fun j => Fin.cons 0 (w j)) =
      (Pi.basisFun K (Fin n)).det w := by
  let L : (Fin n → K) →ₗ[K] (Fin (n + 1) → K) :=
    { toFun := fun u => Fin.cons 0 u
      map_add' := fun u u' => by
        funext i; refine Fin.cases ?_ (fun i => ?_) i <;> simp
      map_smul' := fun a u => by
        funext i; refine Fin.cases ?_ (fun i => ?_) i <;> simp }
  let Φ : (Fin n → K) [⋀^Fin n]→ₗ[K] K :=
    (((Pi.basisFun K (Fin (n + 1))).det.curryLeft) (Pi.basisFun K (Fin (n + 1)) 0)).compLinearMap L
  have h1 : Φ (Pi.basisFun K (Fin n)) = 1 := by
    change (Pi.basisFun K (Fin (n + 1))).det
      (Fin.cons (Pi.basisFun K (Fin (n + 1)) 0) fun j => L (Pi.basisFun K (Fin n) j)) = 1
    have e : (Fin.cons (Pi.basisFun K (Fin (n + 1)) 0) fun j => L (Pi.basisFun K (Fin n) j) :
        Fin (n + 1) → Fin (n + 1) → K) = Pi.basisFun K (Fin (n + 1)) := by
      funext j m
      refine Fin.cases ?_ (fun j => ?_) j
      · rfl
      · refine Fin.cases ?_ (fun m => ?_) m
        · simp [L]
        · simp [L, Pi.single_apply, Fin.succ_inj]
    rw [e, Module.Basis.det_self]
  have := congrArg (fun F => F w) (AlternatingMap.eq_smul_basis_det (Pi.basisFun K (Fin n)) Φ)
  simp only [h1, one_smul] at this
  exact this

/-- **`W(1, y) = W(D y)`.** -/
theorem wronskian_cons_one {n : ℕ} (y : Fin n → K) :
    wronskian D (Fin.cons 1 y : Fin (n + 1) → K) = wronskian D (fun j => D (y j)) := by
  have h1 : ∀ i : ℕ, (⇑D)^[i + 1] 1 = 0 := by
    intro i
    rw [Function.iterate_succ_apply, Derivation.map_one_eq_zero]
    induction i with
    | zero => rfl
    | succ i ih => rw [Function.iterate_succ_apply', ih, map_zero]
  set b := Pi.basisFun K (Fin (n + 1))
  set w : Fin n → Fin n → K := column D (fun j => D (y j))
  set g : Fin (n + 1) → Fin (n + 1) → K := Fin.cons (b 0) fun j => Fin.cons 0 (w j)
  set s : Fin (n + 1) → Finset (Fin (n + 1)) := fun l => {0, l}
  set T : Fin (n + 1) → Fin (n + 1) → K := fun i l =>
    if i = l then 1 else Fin.cases 0 (fun j => y j) l
  have hcol : column D (Fin.cons 1 y : Fin (n + 1) → K) = fun l => ∑ i ∈ s l, T i l • g i := by
    funext l m
    refine Fin.cases ?_ (fun j => ?_) l
    · rw [show s 0 = {0} from Finset.insert_eq_of_mem (Finset.mem_singleton_self 0),
        Finset.sum_singleton]
      simp only [T, if_true, one_smul, g, Fin.cons_zero, column]
      refine Fin.cases ?_ (fun m => ?_) m
      · simp [b]
      · simp [b, h1]
    · rw [Finset.sum_pair (Fin.succ_ne_zero j).symm]
      simp only [T, column, g, Fin.cons_zero, Fin.cons_succ, Fin.cases_succ,
        if_neg (Fin.succ_ne_zero j).symm, if_true, one_smul, Pi.add_apply, Pi.smul_apply,
        smul_eq_mul]
      refine Fin.cases ?_ (fun m => ?_) m
      · simp [b, w]
      · simp [b, w, column, Fin.succ_ne_zero, Function.iterate_succ_apply]
  rw [wronskian_eq, wronskian_eq, hcol, det_triangular _ _ _ _ (fun l => by simp [s])
    (fun r hr h => eq_id_of_ge hr fun l => by
      have := h l
      simp only [s, Finset.mem_insert, Finset.mem_singleton] at this
      rcases this with h0 | h0 <;> rw [h0]; exact Fin.zero_le _)]
  rw [show (∏ l, T l l) = 1 by simp [T], one_mul, det_cons_zero]

end derivation

section order

variable {K : Type*} [Field K] {k : Type*} [CommRing k] [IsDomain k] [Algebra k K] {ν : K → ℤ}
    (hν : IsNormVal ν)
  (E : Derivation k K K)

include hν in
/-- **The order of a Wronskian.** If `E` lowers by exactly one the order of every element of
nonzero order, the Wronskian of nonzero elements of pairwise different orders is nonzero, of order
`Σ ν (f j) - (n choose 2)`. -/
theorem ord_wronskian (hE : ∀ t : K, t ≠ 0 → ν t ≠ 0 → E t ≠ 0 ∧ ν (E t) = ν t - 1) :
    ∀ (n : ℕ) (f : Fin n → K), (∀ j, f j ≠ 0) → (∀ i j, i ≠ j → ν (f i) ≠ ν (f j)) →
      wronskian E f ≠ 0 ∧ ν (wronskian E f) = ∑ j, ν (f j) - n.choose 2
  | 0, f, _, _ => by
    simp only [wronskian_eq, Module.Basis.det_isEmpty, AlternatingMap.constOfIsEmpty_apply,
      Function.const_apply, ne_eq, one_ne_zero, not_false_eq_true, univ_eq_empty, sum_empty,
      Nat.choose_zero_succ, Nat.cast_zero, sub_zero, true_and]
    exact hν.one
  | n + 1, f, hf, hd => by
    set y : Fin n → K := fun j => E (f j.succ / (f 0))
    have hf0 : (f 0) ≠ 0 := hf 0
    have hy : ∀ j, y j ≠ 0 ∧ ν (y j) = ν (f j.succ) - ν (f 0) - 1 := by
      intro j
      have hq : f j.succ / (f 0) ≠ 0 := div_ne_zero (hf _) hf0
      have hνq : ν (f j.succ / (f 0)) = ν (f j.succ) - ν (f 0) := by
        rw [div_eq_mul_inv, hν.mul _ _ (hf _) (inv_ne_zero hf0), hν.inv hf0]; ring
      have hne : ν (f j.succ / (f 0)) ≠ 0 := by
        rw [hνq]; have := hd j.succ 0 (Fin.succ_ne_zero j); omega
      obtain ⟨h1, h2⟩ := hE _ hq hne
      exact ⟨h1, by rw [h2, hνq]⟩
    have hyd : ∀ i j, i ≠ j → ν (y i) ≠ ν (y j) := by
      intro i j hij
      rw [(hy i).2, (hy j).2]
      have := hd i.succ j.succ (fun h => hij (Fin.succ_injective _ h))
      omega
    obtain ⟨hW0, hW⟩ := ord_wronskian hE n y (fun j => (hy j).1) hyd
    have hf' : f = fun j => (f 0) * (Fin.cons 1 (fun j => f j.succ / (f 0)) : Fin (n + 1) → K) j := by
      ext j
      refine Fin.cases ?_ (fun j => ?_) j
      · simp
      · simp only [Fin.cons_succ, div_eq_mul_inv]
        linear_combination (-(f j.succ)) * mul_inv_cancel₀ hf0
    have key : wronskian E f = (f 0) ^ (n + 1) * wronskian E y := by
      conv_lhs => rw [hf']
      rw [wronskian_mul, wronskian_cons_one]
    refine ⟨by rw [key]; exact mul_ne_zero (pow_ne_zero _ hf0) hW0, ?_⟩
    rw [key, hν.mul _ _ (pow_ne_zero _ hf0) hW0, hν.pow hf0, hW, Fin.sum_univ_succ]
    simp only [(hy _).2, sum_sub_distrib, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul]
    rw [Nat.choose_succ_succ, Nat.choose_one_right]
    push_cast
    ring

end order

end RiemannRoch
