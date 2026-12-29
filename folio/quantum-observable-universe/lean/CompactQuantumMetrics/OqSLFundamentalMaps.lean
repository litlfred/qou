import CompactQuantumMetrics.OqMatLeibniz
import CompactQuantumMetrics.OqSL
import Mathlib.Algebra.Algebra.Bilinear
import Mathlib.LinearAlgebra.Prod

/-!
# Algebra maps of `O_q(SL_n)` that preserve the fundamental comodule

`R` is a commutative ring, `q` a unit of `R` with `q² − 1` a unit, `u = (x_ij)` the
coefficients of the fundamental comodule `R^n` of `O_q(SL_n)`.

* `frt_offDiag`: every character sends `x_ij` to zero for `i ≠ j`.
* `fundamental_offDiag`: if an algebra map `φ` satisfies `u g = g φ(u)` for an automorphism `g` of
  `R^n`, then `g` is diagonal.
* `diagChar`: units `t_i` with product one give a character `x_ii ↦ t_i`.

The proof composes `φ` with characters, and with representations of `O_q(SL_n)` on `R²`. No basis of
`O_q(SL_n)` is used.
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqMat

open Finset

variable {R : Type*} [CommRing R] {q : Rˣ} {n : ℕ}

theorem isUnit_q_sub (hq : IsUnit ((q : R) ^ 2 - 1)) : IsUnit ((q : R) - ((q⁻¹ : Rˣ) : R)) := by
  have h : (q : R) - ((q⁻¹ : Rˣ) : R) = ((q⁻¹ : Rˣ) : R) * ((q : R) ^ 2 - 1) := by
    linear_combination (-(q : R)) * q.inv_mul
  rw [h]; exact q⁻¹.isUnit.mul hq

theorem isUnit_q_one (hq : IsUnit ((q : R) ^ 2 - 1)) : IsUnit ((q : R) - 1) :=
  isUnit_of_mul_isUnit_left (y := (q : R) + 1) (by convert hq using 1; ring)

theorem inversions_one : inversions (id : Fin n → Fin n) = 0 := by
  rw [inversions, card_eq_zero, filter_eq_empty_iff]
  exact fun x _ h => lt_asymm h.1 h.2

/-- A permutation other than the identity has an inversion of neighbours. -/
theorem exists_descent {σ : Equiv.Perm (Fin n)} (h : σ ≠ 1) :
    ∃ c b : Fin n, (b : ℕ) = c + 1 ∧ σ b < σ c := by
  by_contra hc
  push_neg at hc
  refine h (Equiv.ext fun i => ?_)
  cases n with
  | zero => exact i.elim0
  | succ m =>
    have hm : StrictMono σ := Fin.strictMono_iff_lt_succ.mpr fun i =>
      lt_of_le_of_ne (hc i.castSucc i.succ (by simp)) fun e => by
        have := σ.injective e
        exact absurd this (Fin.castSucc_lt_succ (i := i)).ne
    have := congrArg (fun e : Fin (m + 1) ≃o Fin (m + 1) => e i)
      (Subsingleton.elim (hm.orderIsoOfSurjective σ σ.surjective) (OrderIso.refl _))
    simpa using this

section Char

variable {y : Fin n → Fin n → R}

/-- **Every character is diagonal.** -/
theorem frt_offDiag (hq : IsUnit ((q : R) ^ 2 - 1)) (hy : IsFRT (R := R) (q := q) y)
    (hd : minor q y univ univ = 1) {i j : Fin n} (hij : i ≠ j) : y i j = 0 := by
  have hrow : ∀ i j l, j < l → y i j * y i l = 0 := fun i j l h => by
    have := hy.row (i := i) h
    refine ((isUnit_q_one hq).mul_right_eq_zero).mp ?_
    rw [smul_eq_mul] at this
    linear_combination -this
  have hanti : ∀ i k j l, i < k → j < l → y i l * y k j = 0 := fun i k j l h h' => by
    have := hy.diag h h'
    refine ((isUnit_q_sub hq).mul_right_eq_zero).mp ?_
    rw [smul_eq_mul] at this
    linear_combination -this
  have h1 : ∏ a, y a a = 1 := by
    rw [det_eq_sum_perm, sum_eq_single 1] at hd
    · simpa [List.prod_ofFn, inversions_one] using hd
    · intro σ _ hσ
      obtain ⟨c, b, hcb, hlt⟩ := exists_descent hσ
      have hlt' : c < b := by rw [Fin.lt_def]; omega
      rw [List.prod_ofFn, ← mul_prod_erase _ _ (mem_univ c),
        ← mul_prod_erase _ _ (mem_erase.mpr ⟨hlt'.ne', mem_univ b⟩), ← mul_assoc,
        hanti c b (σ b) (σ c) hlt' hlt, zero_mul, smul_zero]
    · simp
  have hu : IsUnit (y i i) := isUnit_of_dvd_one (h1 ▸ dvd_prod_of_mem _ (mem_univ i))
  refine (hu.mul_right_eq_zero).mp ?_
  rcases lt_or_gt_of_ne hij with h | h
  · exact hrow i i j h
  · rw [mul_comm]; exact hrow i j i h

theorem isFRT_diag (t : Fin n → R) :
    IsFRT (R := R) (q := q) fun i j => if i = j then t i else 0 where
  row {i j l} h := by
    by_cases h1 : i = j
    · subst h1; simp [h.ne]
    · simp [h1]
  col {i k j} h := by
    by_cases h1 : i = j
    · subst h1; simp [h.ne']
    · simp [h1]
  anti _ _ := mul_comm _ _
  diag {i k j l} h h' := by
    have : ¬ (i = l ∧ k = j) := by rintro ⟨rfl, rfl⟩; exact lt_asymm h h'
    by_cases h1 : i = l
    · have h2 : k ≠ j := fun e => this ⟨h1, e⟩
      simp [h2, mul_comm]
    · simp [h1, mul_comm]

/-- The character with values `t` on the diagonal. -/
noncomputable def diagChar (t : Fin n → R) (ht : ∏ i, t i = 1) : OqSL R q n →ₐ[R] R :=
  slLift (lift _ (isFRT_diag t)) (by
    rw [qdet_eq_sum_perm, map_sum, sum_eq_single 1]
    · simp [map_list_prod, List.map_ofFn, Function.comp_def, lift_x, List.prod_ofFn, inversions_one, ht]
    · intro σ _ hσ
      obtain ⟨i, hi⟩ : ∃ i, σ i ≠ i := by
        by_contra hc; push_neg at hc; exact hσ (Equiv.ext hc)
      rw [map_smul, map_list_prod, List.map_ofFn, List.prod_ofFn,
        prod_eq_zero (mem_univ i) (by simp [lift_x, hi.symm]), smul_zero]
    · simp)

theorem diagChar_slx (t : Fin n → R) (ht : ∏ i, t i = 1) (i j : Fin n) :
    diagChar (q := q) t ht (slx R q n i j) = if i = j then t i else 0 := by
  rw [diagChar, slx, slLift_toSL, lift_x]

end Char

/-! ### Representations on `R²` -/

section Rep

/-- The endomorphism `(x, y) ↦ (y, 0)` of `R²`. -/
def shift : Module.End R (R × R) := LinearMap.inl R R R ∘ₗ LinearMap.snd R R R

theorem lmul_mul_shift (w : R × R) : Algebra.lmul R (R × R) w * shift = w.1 • shift :=
  LinearMap.ext fun p => by ext <;> simp [shift]

theorem shift_mul_lmul (w : R × R) : shift * Algebra.lmul R (R × R) w = w.2 • shift :=
  LinearMap.ext fun p => by ext <;> simp [shift]

/-- The diagonal weights of the representation below. -/
def repWt (q s : Rˣ) (c b i : Fin n) : R × R :=
  if i = c then (((s⁻¹ : Rˣ) : R), ((q⁻¹ : Rˣ) : R) * ((s⁻¹ : Rˣ) : R))
  else if i = b then ((s : R), (q : R) * s) else 1

/-- The array on `R²` attached to neighbours `c`, `b = c + 1`: `x_cc` acts with the weights
`s⁻¹, (qs)⁻¹`, `x_bb` with the weights `s, qs`, `x_bc` is `(x, y) ↦ (y, 0)`, the other diagonal generators
act by `1`, the rest by `0`. -/
def repArray (q s : Rˣ) (c b i j : Fin n) : Module.End R (R × R) :=
  if i = j then Algebra.lmul R (R × R) (repWt q s c b i)
  else if i = b ∧ j = c then shift else 0

theorem isFRT_repArray (q s : Rˣ) {c b : Fin n} (hcb : (b : ℕ) = c + 1) :
    IsFRT (R := R) (q := q) (repArray q s c b) := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hne : b ≠ c := fun h => by subst h; omega
  have hc : (repWt q s c b c).1 = (q : R) * (repWt q s c b c).2 := by
    simp only [repWt, if_true]
    linear_combination (-((s⁻¹ : Rˣ) : R)) * hq
  have hb : (repWt q s c b b).2 = (q : R) * (repWt q s c b b).1 := by
    simp [repWt, hne]
  have off : ∀ {i j : Fin n}, i ≠ j → ¬ (i = b ∧ j = c) → repArray q s c b i j = 0 :=
    fun h1 h2 => by rw [repArray, if_neg h1, if_neg h2]
  have dg : ∀ i, repArray q s c b i i = Algebra.lmul R (R × R) (repWt q s c b i) := fun i => if_pos rfl
  have od : repArray q s c b b c = shift := by
    rw [repArray, if_neg hne, if_pos ⟨rfl, rfl⟩]
  constructor
  · intro i j l h
    by_cases h1 : i = b ∧ j = c
    · obtain ⟨rfl, rfl⟩ := h1
      by_cases h2 : i = l
      · subst h2
        rw [od, dg, lmul_mul_shift, shift_mul_lmul, hb, smul_smul]
      · rw [off h2 fun e => h.ne e.2.symm]; simp
    · by_cases h2 : i = j
      · subst h2
        rw [off (i := i) (j := l) h.ne fun e => by
          obtain ⟨rfl, rfl⟩ := e; rw [Fin.lt_def] at h; omega]
        simp
      · rw [off h2 h1]; simp
  · intro i k j h
    by_cases h1 : k = b ∧ j = c
    · obtain ⟨rfl, rfl⟩ := h1
      by_cases h2 : i = j
      · subst h2
        rw [od, dg, lmul_mul_shift, shift_mul_lmul, hc, smul_smul]
      · rw [off h2 fun e => h.ne e.1]; simp
    · by_cases h2 : k = j
      · subst h2
        rw [off (i := i) (j := k) h.ne fun e => by
          obtain ⟨rfl, rfl⟩ := e; rw [Fin.lt_def] at h; omega]
        simp
      · rw [off h2 h1]; simp
  · intro i k j l h h'
    rw [Fin.lt_def] at h h'
    by_cases h1 : i = j
    · subst h1
      rw [off (i := k) (j := l) (fun e => by subst e; omega) fun e => by
        obtain ⟨rfl, rfl⟩ := e; omega]
      simp
    · by_cases h2 : k = l
      · subst h2
        rw [off h1 fun e => by obtain ⟨rfl, rfl⟩ := e; omega]; simp
      · by_cases h3 : i = b ∧ j = c
        · rw [off h2 fun e => by obtain ⟨rfl, rfl⟩ := e; exact absurd h3.1 (by rintro rfl; omega)]
          simp
        · rw [off h1 h3]; simp
  · intro i k j l h h'
    rw [Fin.lt_def] at h h'
    have hz : repArray q s c b i l * repArray q s c b k j = 0 := by
      by_cases h1 : i = l
      · subst h1
        rw [off (i := k) (j := j) (fun e => by subst e; omega) fun e => by
          obtain ⟨rfl, rfl⟩ := e; omega, mul_zero]
      · by_cases h2 : i = b ∧ l = c
        · obtain ⟨rfl, rfl⟩ := h2
          rw [off (i := k) (j := j) (fun e => by subst e; omega) fun e => by
            obtain ⟨rfl, -⟩ := e; omega, mul_zero]
        · rw [off h1 h2, zero_mul]
    rw [hz, smul_zero, add_zero]
    by_cases h1 : i = j
    · subst h1
      by_cases h2 : k = l
      · subst h2
        rw [dg, dg, ← map_mul, ← map_mul, mul_comm]
      · by_cases h3 : k = b ∧ l = c
        · obtain ⟨rfl, rfl⟩ := h3
          have hi : repWt q s l k i = 1 := by
            rw [repWt, if_neg (fun e => by subst e; omega), if_neg (fun e => by subst e; omega)]
          rw [od, dg, lmul_mul_shift, shift_mul_lmul, hi]; rfl
        · rw [off h2 h3]; simp
    · by_cases h3 : i = b ∧ j = c
      · obtain ⟨rfl, rfl⟩ := h3
        by_cases h2 : k = l
        · subst h2
          have hk : repWt q s j i k = 1 := by
            rw [repWt, if_neg (fun e => by subst e; omega), if_neg (fun e => by subst e; omega)]
          rw [od, dg, lmul_mul_shift, shift_mul_lmul, hk]; rfl
        · rw [off h2 fun e => by obtain ⟨rfl, -⟩ := e; omega]; simp
      · rw [off h1 h3]; simp

theorem prod_repWt (q s : Rˣ) {c b : Fin n} (hne : b ≠ c) : ∏ i, repWt q s c b i = 1 := by
  rw [Fintype.prod_eq_mul c b hne.symm fun i hi => by simp [repWt, hi.1, hi.2]]
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hs : (s : R) * ((s⁻¹ : Rˣ) : R) = 1 := s.mul_inv
  simp only [repWt, hne, if_true, if_false]
  refine Prod.ext ?_ ?_
  · change ((s⁻¹ : Rˣ) : R) * (s : R) = 1
    linear_combination hs
  · change ((q⁻¹ : Rˣ) : R) * ((s⁻¹ : Rˣ) : R) * ((q : R) * s) = 1
    linear_combination ((q : R) * ((q⁻¹ : Rˣ) : R)) * hs + hq

/-- The representation on `R²`. -/
noncomputable def rep (q s : Rˣ) {c b : Fin n} (hcb : (b : ℕ) = c + 1) :
    OqSL R q n →ₐ[R] Module.End R (R × R) :=
  slLift (lift _ (isFRT_repArray q s hcb)) (by
    have hne : b ≠ c := fun h => by subst h; omega
    rw [qdet_eq_sum_perm, map_sum, sum_eq_single 1]
    · rw [map_smul, map_list_prod, List.map_ofFn]
      have h1 : (List.ofFn ((lift _ (isFRT_repArray q s hcb)) ∘ fun i =>
          x R q n i ((1 : Equiv.Perm (Fin n)) i))) =
          List.ofFn (Algebra.lmul R (R × R) ∘ repWt q s c b) := by
        congr 1; funext i
        simp [lift_x, repArray]
      rw [h1, ← List.map_ofFn, ← map_list_prod, List.prod_ofFn, prod_repWt q s hne, map_one]
      simp [inversions_one]
    · intro σ _ hσ
      obtain ⟨i, hi⟩ : ∃ i, σ i ≠ i := by
        by_contra hc; push_neg at hc; exact hσ (Equiv.ext hc)
      obtain ⟨k, hk, hk'⟩ : ∃ k, σ k ≠ k ∧ ¬ (k = b ∧ σ k = c) := by
        by_cases h : i = b ∧ σ i = c
        · refine ⟨σ i, fun e => hi (σ.injective e), fun e => ?_⟩
          exact hne (e.1.symm.trans h.2)
        · exact ⟨i, hi, h⟩
      rw [map_smul, map_list_prod, List.map_ofFn, List.prod_eq_zero, smul_zero]
      rw [List.mem_ofFn]
      refine ⟨k, ?_⟩
      simp [lift_x, repArray, hk.symm, hk']
    · simp)

theorem rep_slx (q s : Rˣ) {c b : Fin n} (hcb : (b : ℕ) = c + 1) (i j : Fin n) :
    rep q s hcb (slx R q n i j) = repArray q s c b i j := by
  rw [rep, slx, slLift_toSL, lift_x]

end Rep

/-! ### Maps that preserve the fundamental comodule -/

section Main

variable (hq : IsUnit ((q : R) ^ 2 - 1)) (φ : OqSL R q n →ₐ[R] OqSL R q n)
  (h g : Fin n → Fin n → R)
  (hhg : ∀ i j, ∑ k, h i k * g k j = if i = j then 1 else 0)
  (hgh : ∀ i j, ∑ k, g i k * h k j = if i = j then 1 else 0)
  (hφ : ∀ i j, φ (slx R q n i j) = ∑ a, ∑ b, (h i a * g b j) • slx R q n a b)

include hφ in
theorem comp_isFRT {B : Type*} [Ring B] [Algebra R B] (ψ : OqSL R q n →ₐ[R] B) :
    IsFRT (R := R) (q := q) fun i j => ∑ a, ∑ b, (h i a * g b j) • ψ (slx R q n a b) := by
  have := (isFRT_slx (R := R) (q := q) (n := n)).map (ψ.comp φ)
  simpa [hφ, map_sum, map_smul] using this

include hq hhg hφ in
/-- The torus step: `h_ia g_aj = 0` for `i ≠ j`. -/
theorem torus_step {i j : Fin n} (hij : i ≠ j) (a : Fin n) : h i a * g a j = 0 := by
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have h0 : ∑ k, h i k * g k j = 0 := by rw [hhg, if_neg hij]
  have step : ∀ a b : Fin n, a ≠ b → h i a * g a j = ((q⁻¹ : Rˣ) : R) * (h i b * g b j) := by
    intro a b hab
    let t : Fin n → R := fun k => if k = a then (q : R) else if k = b then ((q⁻¹ : Rˣ) : R) else 1
    have ht : ∏ k, t k = 1 := by
      rw [Fintype.prod_eq_mul a b hab fun k hk => by simp [t, hk.1, hk.2]]
      simp [t, hab.symm]
    have h1 := frt_offDiag hq (comp_isFRT φ h g hφ (diagChar t ht)) (by
      have := congrArg ((diagChar t ht).comp φ) (det_slx (R := R) (q := q) (n := n))
      rw [minor_map, map_one] at this
      simpa [hφ, map_sum, map_smul] using this) hij
    simp only [diagChar_slx, smul_eq_mul, mul_ite, mul_zero, sum_ite_eq, mem_univ, if_true] at h1
    have h2 : ∑ k, h i k * g k j * (t k - 1) = 0 := by
      simp only [mul_sub, mul_one, sum_sub_distrib, h1, h0, sub_zero]
    rw [Fintype.sum_eq_add a b hab fun k hk => by simp [t, hk.1, hk.2]] at h2
    simp only [t, if_true, hab.symm, if_false] at h2
    have h3 : ((q : R) - 1) * (h i a * g a j - ((q⁻¹ : Rˣ) : R) * (h i b * g b j)) = 0 := by
      linear_combination h2 - (h i b * g b j) * hqi
    exact sub_eq_zero.mp ((isUnit_q_one hq).mul_right_eq_zero.mp h3)
  obtain ⟨b, hb⟩ : ∃ b, a ≠ b := by
    by_cases h' : a = i
    · exact ⟨j, h' ▸ hij⟩
    · exact ⟨i, h'⟩
  have e1 := step a b hb
  have e2 := step b a hb.symm
  refine (hq.mul_right_eq_zero).mp ?_
  linear_combination ((q : R) ^ 2) * e1 + ((q : R) ^ 2 * ((q⁻¹ : Rˣ) : R)) * e2 +
    (h i a * g a j) * ((q : R) * ((q⁻¹ : Rˣ) : R) + 1) * hqi

include hq hhg hφ in
/-- The order step, for neighbours `c`, `b = c + 1` and `j < k`. -/
theorem order_step {j k c b : Fin n} (hjk : j < k) (hcb : (b : ℕ) = c + 1) :
    h j b * g c k * (h j b * g b j) = 0 := by
  have hne : b ≠ c := fun h => by subst h; omega
  have key : ∀ s : Rˣ, h j b * g c k *
      ∑ a, h j a * g a j * ((repWt q s c b a).1 - (q : R) * (repWt q s c b a).2) = 0 := by
    intro s
    have hF := comp_isFRT φ h g hφ (rep q s hcb)
    -- the coordinates of the operators
    have h1 : ∀ p : R × R, _ := fun p => LinearMap.congr_fun (hF.row (i := j) hjk) p
    simp only [rep_slx] at h1
    have e : ∀ m (p : R × R), (∑ a, ∑ b', (h j a * g b' m) • repArray q s c b a b') p =
        ((∑ a, h j a * g a m * (repWt q s c b a).1) * p.1 + h j b * g c m * p.2,
          (∑ a, h j a * g a m * (repWt q s c b a).2) * p.2) := by
      intro m p
      have e1 : ∀ a, (∑ b', (h j a * g b' m) • repArray q s c b a b') p =
          (h j a * g a m) • (repWt q s c b a * p) +
            if a = b then (h j b * g c m) • ((p.2, 0) : R × R) else 0 := by
        intro a
        rw [LinearMap.sum_apply]
        by_cases hab : a = b
        · subst hab
          rw [Fintype.sum_eq_add a c hne fun b' hb' => by simp [repArray, hb'.1.symm, hb'.2]]
          simp [repArray, hne, shift]
        · rw [Fintype.sum_eq_single a fun b' hb' => by simp [repArray, hb'.symm, hab]]
          simp [repArray, hab]
      rw [LinearMap.sum_apply]
      simp only [e1, sum_add_distrib, sum_ite_eq', mem_univ, if_true]
      refine Prod.ext ?_ ?_
      · simp [Prod.fst_sum, sum_mul, mul_assoc]
      · simp [Prod.snd_sum, sum_mul, mul_assoc]
    have z1 : ∑ a, h j a * g a k * (repWt q s c b a).1 = 0 :=
      sum_eq_zero fun a _ => by rw [torus_step hq φ h g hhg hφ hjk.ne a, zero_mul]
    have z2 : ∑ a, h j a * g a k * (repWt q s c b a).2 = 0 :=
      sum_eq_zero fun a _ => by rw [torus_step hq φ h g hhg hφ hjk.ne a, zero_mul]
    have h2 := congrArg Prod.fst (h1 (0, 1))
    simp only [LinearMap.smul_apply, Module.End.mul_apply, e, z1, z2, Prod.smul_fst, smul_eq_mul,
      zero_mul, mul_zero, mul_one, zero_add, add_zero] at h2
    simp only [mul_sub, sum_sub_distrib]
    rw [show ∑ a, h j a * g a j * ((q : R) * (repWt q s c b a).2) =
      (q : R) * ∑ a, h j a * g a j * (repWt q s c b a).2 by
        rw [mul_sum]; exact sum_congr rfl fun a _ => by ring]
    linear_combination h2
  have h1 := key 1
  have h2 := key q
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have h3 : ∑ a, h j a * g a j * ((repWt q q c b a).1 - (q : R) * (repWt q q c b a).2) -
      ∑ a, h j a * g a j * ((repWt q 1 c b a).1 - (q : R) * (repWt q 1 c b a).2) =
      h j b * g b j * (((q : R) - 1) * (1 - (q : R) ^ 2)) := by
    rw [← sum_sub_distrib, Fintype.sum_eq_single b fun a ha => ?_]
    · simp [repWt, hne]; ring
    · by_cases hac : a = c
      · subst hac
        simp only [repWt, if_true, inv_one, Units.val_one]
        linear_combination (h j a * g a j) * (1 - ((q⁻¹ : Rˣ) : R)) * hqi
      · simp [repWt, hac, ha]
  have h4 : ((q : R) - 1) * (((q : R) ^ 2 - 1) * (h j b * g c k * (h j b * g b j))) = 0 := by
    linear_combination h1 - h2 + (h j b * g c k) * h3
  exact hq.mul_right_eq_zero.mp ((isUnit_q_one hq).mul_right_eq_zero.mp h4)

include hq hhg hgh hφ in
theorem isUnit_diag (a : Fin n) : IsUnit (h a a * g a a) := by
  have ht : ∀ {i j : Fin n}, i ≠ j → ∀ a, h i a * g a j = 0 := fun hij =>
    torus_step hq φ h g hhg hφ hij
  -- `e_jb = h_jb g_bj` is idempotent
  have hid : ∀ j b, h j b * g b j * (h j b * g b j) = h j b * g b j := by
    intro j b
    have h1 : ∑ k, g b k * h k b = 1 := by rw [hgh, if_pos rfl]
    calc h j b * g b j * (h j b * g b j)
        = ∑ k, h j b * g b j * (g b k * h k b) := by
          rw [Fintype.sum_eq_single j fun k hk => ?_]
          · ring
          · linear_combination (g b j * h k b) * ht hk.symm b
      _ = h j b * g b j := by rw [← mul_sum, h1, mul_one]
  have hzero : ∀ {j k c b : Fin n}, j < k → (b : ℕ) = c + 1 →
      h j b * g b j * (h k c * g c k) = 0 := by
    intro j k c b hjk hcb
    rw [← hid j b]
    linear_combination (g b j * h k c) * order_step hq φ h g hhg hφ hjk hcb
  -- expand `1 = ∏_b ∑_j e_jb`; only the identity contributes
  have hprod : ∏ a, (h a a * g a a) = 1 := by
    have h1 : ∏ b, ∑ j, h j b * g b j = 1 := prod_eq_one fun b _ => by
      have := hgh b b
      rw [if_pos rfl] at this
      rw [← this]; exact sum_congr rfl fun j _ => mul_comm _ _
    rw [Finset.prod_univ_sum, sum_eq_single (id : Fin n → Fin n)] at h1
    · exact h1
    · intro f _ hf
      by_cases hs : Function.Surjective f
      · let σ : Equiv.Perm (Fin n) := Equiv.ofBijective f (Finite.injective_iff_bijective.mp
          (Finite.injective_iff_surjective.mpr hs))
        obtain ⟨c, b, hcb, hlt⟩ := exists_descent (σ := σ) fun e => hf (funext fun i =>
          congrArg (fun τ : Equiv.Perm (Fin n) => τ i) e)
        have hne : b ≠ c := fun h => by subst h; omega
        rw [← mul_prod_erase _ _ (mem_univ b),
          ← mul_prod_erase _ _ (mem_erase.mpr ⟨hne.symm, mem_univ c⟩), ← mul_assoc]
        have h2 : h (f b) b * g b (f b) * (h (f c) c * g c (f c)) = 0 := hzero hlt hcb
        rw [h2, zero_mul]
      · obtain ⟨j, hj⟩ : ∃ j, ∀ b, f b ≠ j := by simpa [Function.Surjective] using hs
        have h2 : ∑ b, h j b * g b j = 1 := by rw [hhg, if_pos rfl]
        rw [← one_mul (∏ b, _), ← h2, sum_mul]
        refine sum_eq_zero fun b _ => ?_
        rw [← mul_prod_erase _ _ (mem_univ b)]
        linear_combination (g b j * h (f b) b * ∏ x ∈ univ.erase b, h (f x) x * g x (f x)) *
          ht (hj b).symm b
    · simp
  exact isUnit_of_dvd_one (hprod ▸ dvd_prod_of_mem _ (mem_univ a))

include hq hhg hgh hφ in
/-- **The automorphism of `R^n` under a map that preserves the fundamental comodule is diagonal.** -/
theorem fundamental_offDiag {i j : Fin n} (hij : i ≠ j) : g i j = 0 := by
  have h1 := isUnit_diag hq φ h g hhg hgh hφ i
  refine (isUnit_of_mul_isUnit_left h1).mul_right_eq_zero.mp ?_
  exact torus_step hq φ h g hhg hφ hij i

end Main

end QOU.AlgebraicSubstrate.OqMat
