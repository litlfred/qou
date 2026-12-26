import MathlibExt.PositiveSubspaceCount
import QOU.StandardModel.FluxFieldCertificate
import QOU.StandardModel.TorusWilsonKernel

set_option autoImplicit false

/-!
# A constant-flux field with nonzero charge on the `2⁴` lattice (S6, `qou-f2xg`)

`V` has an orthonormal basis `b 0, b 1, b 2`, and the links act on it by the phases of
`FluxFieldCertificate.phase`: `diag (z, z̄, 1)` with one unit of flux through the plane `(0, 1)` and
one through `(2, 3)`. For the mass parameter `3 / 2` the charge is at most `-2` (`charge_le`), so it
is not zero. The certificate gives a space of dimension `98` on which the Hermitian Wilson operator is
positive, out of `192`.
-/

namespace QOU.StandardModel.FluxFieldCharge

open Finset Module QOU.StandardModel.TorusPlaquetteCharge QOU.StandardModel.TorusWilsonKernel
open QOU.StandardModel.FluxFieldCertificate

/-- A pair of integers as a complex number. -/
def toC (z : GI) : ℂ := z.1 + z.2 * Complex.I

theorem toC_add (z w : GI) : toC (add z w) = toC z + toC w := by
  simp only [toC, add]; push_cast; ring
theorem toC_mul (z w : GI) : toC (mul z w) = toC z * toC w := by
  simp only [toC, mul]; push_cast
  linear_combination (-(z.2 : ℂ) * w.2) * Complex.I_mul_I
theorem toC_neg (z : GI) : toC (neg z) = -toC z := by simp only [toC, neg]; push_cast; ring
theorem toC_conj (z : GI) : toC (conj z) = (starRingEnd ℂ) (toC z) := by
  simp only [toC, conj, map_add, map_mul, Complex.conj_I]; simp
theorem toC_zero : toC (0, 0) = 0 := by simp [toC]
theorem norm_toC_le (z : GI) : ‖toC z‖ ≤ size z := by
  refine (norm_add_le _ _).trans (le_of_eq ?_)
  rw [norm_mul, Complex.norm_I, mul_one, Complex.norm_intCast, Complex.norm_intCast, size,
    Nat.cast_add, Nat.cast_natAbs, Nat.cast_natAbs, Int.cast_abs, Int.cast_abs]
theorem re_toC (z : GI) : (toC z).re = z.1 := by simp [toC]

/-- The site with the code `x`. -/
def site (x : ℕ) : Site 2 := fun k => ((x / (8 / 2 ^ (k : ℕ)) % 2 : ℕ) : ZMod 2)
/-- The site and spin with the code `i`. -/
def dec (i : ℕ) : Site 2 × Fin 4 := (site (i / 4), ⟨i % 4, Nat.mod_lt _ (by norm_num)⟩)

theorem site_add (x y : Fin 16) (μ : Fin 4) :
    site x + e 2 μ = site y ↔ Nat.xor x y = 8 / 2 ^ (μ : ℕ) := by
  revert x y μ; decide +kernel
theorem site_inj (x y : Fin 16) : site x = site y ↔ x = y := by revert x y; decide +kernel
theorem sub_e (x : Site 2) (μ : Fin 4) : x - e 2 μ = x + e 2 μ := by
  have : e 2 μ + e 2 μ = 0 := by revert μ; decide
  rw [sub_eq_iff_eq_add, add_assoc, this, add_zero]

theorem gam_eq (μ s t : Fin 4) : gam μ s t = toC (gamma μ s t) := by
  fin_cases μ <;> fin_cases s <;> fin_cases t <;> simp [gam, gamma, toC]
theorem one_eq (s t : Fin 4) : one s t = toC (FluxFieldCertificate.unit s t) := by
  simp only [one, FluxFieldCertificate.unit, Fin.ext_iff]; split_ifs <;> simp [toC]
theorem g5_eq (s : Fin 4) : g5 s = toC (chir s) := by fin_cases s <;> simp [g5, chir, toC]

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [FiniteDimensional ℂ V]
  (b : OrthonormalBasis (Fin 3) ℂ V)

/-- The field that is `b k` at one site and spin. -/
noncomputable def unitField (q : Site 2 × Fin 4) (k : Fin 3) : Field V 2 :=
  WithLp.toLp 2 fun p => if p = q then b k else 0

omit [FiniteDimensional ℂ V] in
theorem unitField_apply (q p : Site 2 × Fin 4) (k : Fin 3) :
    unitField b q k p = if p = q then b k else 0 := rfl

omit [FiniteDimensional ℂ V] in
theorem inner_unitField (q : Site 2 × Fin 4) (k : Fin 3) (ψ : Field V 2) :
    inner ℂ (unitField b q k) ψ = inner ℂ (b k) (ψ q) := by
  rw [PiLp.inner_apply, sum_eq_single q (fun p _ hp => by
    rw [unitField_apply, if_neg hp, inner_zero_left]) (by simp), unitField_apply, if_pos rfl]

/-- The links act by the phases of the certificate. -/
structure IsFluxField (u : Link 2 → V →ₗ[ℂ] V) : Prop where
  apply : ∀ (x : Fin 16) (μ : Fin 4) (k : Fin 3),
    u (site x, μ) (b k) = toC (phase k x μ) • b k
  adj : ∀ (x : Fin 16) (μ : Fin 4) (k : Fin 3),
    LinearMap.adjoint (u (site x, μ)) (b k) = (starRingEnd ℂ) (toC (phase k x μ)) • b k

variable {b} {u : Link 2 → V →ₗ[ℂ] V} (hu : IsFluxField b u)
include hu

/-- **The matrix entries of the operator.** -/
theorem op_unitField {i j : ℕ} (hi : i < 64) (hj : j < 64) (k : Fin 3) :
    (wilsonKernel V 2 (3 / 2)).op u (unitField b (dec j) k) (dec i) =
      (toC (entry k i j) / 2) • b k := by
  let x : Fin 16 := ⟨i / 4, by omega⟩
  let y : Fin 16 := ⟨j / 4, by omega⟩
  let s : Fin 4 := ⟨i % 4, by omega⟩
  let t : Fin 4 := ⟨j % 4, by omega⟩
  have hop : ∀ μ : Fin 4, ∑ r, ((one s r - gam μ s r) •
        u (site x, μ) (unitField b (dec j) k (site x + e 2 μ, r)) + (one s r + gam μ s r) •
        LinearMap.adjoint (u (site x - e 2 μ, μ)) (unitField b (dec j) k (site x - e 2 μ, r))) =
      toC (hopTerm k (i / 4) (i % 4) (j / 4) (j % 4) μ) • b k := by
    intro μ
    have hp : ∀ r, ((site x + e 2 μ, r) = dec j) ↔ (site x + e 2 μ = site y ∧ r = t) := fun r =>
      Prod.ext_iff
    simp only [sub_e, unitField_apply, hp]
    by_cases h : site x + e 2 μ = site y
    · have h' : Nat.xor (i / 4) (j / 4) = 8 / 2 ^ (μ : ℕ) := (site_add x y μ).1 h
      simp only [h, true_and]
      rw [sum_eq_single t (fun r _ hr => by simp [hr]) (by simp), if_pos rfl, hu.apply, hu.adj,
        smul_smul, smul_smul, ← add_smul, one_eq, gam_eq, hopTerm, if_pos h']
      simp only [toC_add, toC_mul, toC_neg, toC_conj, ← sub_eq_add_neg]
      rfl
    · have h' : ¬Nat.xor (i / 4) (j / 4) = 8 / 2 ^ (μ : ℕ) := fun h1 => h ((site_add x y μ).2 h1)
      simp only [h, false_and, if_false, map_zero, smul_zero, add_zero, sum_const_zero]
      rw [hopTerm, if_neg h', toC_zero, zero_smul]
  have hdiag : unitField b (dec j) k (site x, s) = if i = j then b k else 0 := by
    rw [unitField_apply]
    refine if_congr ⟨fun h => ?_, fun h => by subst h; rfl⟩ rfl rfl
    have h1 : i / 4 = j / 4 := congrArg Fin.val ((site_inj x y).1 (congrArg Prod.fst h))
    have h2 : i % 4 = j % 4 := congrArg (fun p => (p.2 : ℕ)) h
    omega
  have hdec : dec i = (site x, s) := rfl
  rw [hdec, wilsonKernel_apply]
  simp only [hop]
  rw [hdiag, Fin.sum_univ_four, g5_eq, entry]
  have h5 : toC (if i = j then (5, 0) else (0, 0)) • b k = (5 : ℂ) • (if i = j then b k else 0) := by
    split_ifs <;> simp [toC]
  have h6 : ((4 - 3 / 2 : ℝ) : ℂ) = 5 / 2 := by push_cast; norm_num
  rw [toC_mul, toC_add, toC_neg, toC_add, toC_add, toC_add, h6, mul_div_assoc]
  have h7 : ∀ (g F A B C D : ℂ) (w : V), F • b k = (5 : ℂ) • w →
      (5 / 2 * g : ℂ) • w - (1 / 2 : ℂ) • g • (A • b k + B • b k + C • b k + D • b k) =
        (g * ((F + -(A + (B + (C + D)))) / 2)) • b k := by
    intro g F A B C D w h
    have e : w = (1 / 5 : ℂ) • F • b k := by rw [h, smul_smul]; norm_num
    rw [e]; module
  exact h7 _ _ _ _ _ _ _ h5

omit hu in
variable (b) in
/-- The field of a sparse vector. -/
noncomputable def vecField (k : Fin 3) (v : Vec) : Field V 2 :=
  v.foldr (fun q r => toC q.2 • unitField b (dec q.1) k + r) 0

theorem op_vecField {i : ℕ} (hi : i < 64) (k : Fin 3) (v : Vec) (hv : ∀ p ∈ v, p.1 < 64) :
    (wilsonKernel V 2 (3 / 2)).op u (vecField b k v) (dec i) = (toC (row k i v) / 2) • b k := by
  induction v with
  | nil => simp [vecField, row, toC]
  | cons q v ih =>
    have h1 := ih fun p hp => hv p (List.mem_cons_of_mem _ hp)
    have h2 := op_unitField hu hi (hv q (List.mem_cons_self ..)) k
    have h3 : vecField b k (q :: v) = toC q.2 • unitField b (dec q.1) k + vecField b k v := rfl
    have h4 : row k i (q :: v) = add (mul (entry k i q.1) q.2) (row k i v) := rfl
    rw [h3, h4, map_add, map_smul, PiLp.add_apply, PiLp.smul_apply, h1, h2, toC_add, toC_mul]
    module

omit hu [FiniteDimensional ℂ V] in
theorem inner_vecField (k k' : Fin 3) (v : Vec) (hv : ∀ p ∈ v, p.1 < 64) (h : ℕ × ℕ)
    (ψ : Field V 2) (hψ : ∀ i, i < 64 → ψ (dec i) = (toC (image h i) / 2) • b k') :
    inner ℂ (vecField b k v) ψ = if k = k' then toC (pair v h) / 2 else 0 := by
  induction v with
  | nil => simp [vecField, pair, toC]
  | cons q v ih =>
    have h1 := ih fun p hp => hv p (List.mem_cons_of_mem _ hp)
    change inner ℂ (toC q.2 • unitField b (dec q.1) k + vecField b k v) ψ =
      if k = k' then toC (add (mul (conj q.2) (image h q.1)) (pair v h)) / 2 else 0
    rw [inner_add_left, inner_smul_left, h1, inner_unitField, hψ _ (hv q (List.mem_cons_self ..)),
      inner_smul_right, orthonormal_iff_ite.1 b.orthonormal]
    split_ifs
    · rw [toC_add, toC_mul, toC_conj]; ring
    · simp

omit hu in
/-- The certificates of the three colours. -/
def tab : Fin 3 → List (Vec × ℕ × ℕ) := ![table0, table1, table2]

omit hu in
theorem tab_rows (k : Fin 3) : rowsOk k (tab k) = true := by
  fin_cases k <;> [exact rows_ok0; exact rows_ok1; exact rows_ok2]
omit hu in
theorem tab_gram (k : Fin 3) : gramOk (tab k) = true := by
  fin_cases k <;> [exact gram_ok0; exact gram_ok1; exact gram_ok2]

omit hu in
theorem foldr_eq_sum {α : Type*} (f : α → ℕ) (l : List α) :
    l.foldr (fun w r => f w + r) 0 = ∑ a : Fin l.length, f (l.get a) := by
  induction l with
  | nil => rfl
  | cons a l ih => rw [List.foldr_cons, ih]; exact (Fin.sum_univ_succ (fun i => f ((a :: l).get i))).symm

omit hu [FiniteDimensional ℂ V] in
/-- A dominant family can be indexed by `Fin n`. -/
theorem reindex {ι : Type*} [Fintype ι] {n : ℕ} (A : Field V 2 →ₗ[ℂ] Field V 2) (w : ι → Field V 2)
    (hn : Fintype.card ι = n)
    (h : ∀ a, ∑ c, ‖inner ℂ (w a) (A (w c))‖ < 2 * (inner ℂ (w a) (A (w a))).re) :
    ∃ w : Fin n → Field V 2, ∀ a,
      ∑ c, ‖inner ℂ (w a) (A (w c))‖ < 2 * (inner ℂ (w a) (A (w a))).re := by
  let f : Fin n ≃ ι := (Fintype.equivFinOfCardEq hn).symm
  refine ⟨w ∘ f, fun a => ?_⟩
  have h1 := h (f a)
  rwa [← f.sum_comp] at h1

/-- **A strictly diagonally dominant family of `98` fields for the flux field.** -/
theorem exists_dominant : ∃ w : Fin 98 → Field V 2, ∀ a,
    ∑ c, ‖inner ℂ (w a) ((wilsonKernel V 2 (3 / 2)).op u (w c))‖ <
      2 * (inner ℂ (w a) ((wilsonKernel V 2 (3 / 2)).op u (w a))).re := by
  let ι := Σ k : Fin 3, Fin (tab k).length
  let w : ι → Field V 2 := fun a => vecField b a.1 ((tab a.1).get a.2).1
  have hr : ∀ a : ι, (∀ p ∈ ((tab a.1).get a.2).1, p.1 < 64) ∧ ∀ i, i < 64 →
      row a.1 i ((tab a.1).get a.2).1 = image ((tab a.1).get a.2).2 i := fun a => by
    have h := List.all_eq_true.1 (tab_rows a.1) _ (List.get_mem (tab a.1) a.2)
    rw [Bool.and_eq_true, List.all_eq_true, List.all_eq_true] at h
    exact ⟨fun p hp => of_decide_eq_true (h.1 p hp),
      fun i hi => of_decide_eq_true (h.2 i (List.mem_range.2 hi))⟩
  have hG : ∀ a c : ι, inner ℂ (w a) ((wilsonKernel V 2 (3 / 2)).op u (w c)) =
      if a.1 = c.1 then toC (pair ((tab a.1).get a.2).1 ((tab c.1).get c.2).2) / 2 else 0 :=
    fun a c => inner_vecField a.1 c.1 _ (hr a).1 _ _ fun i hi => by
      rw [op_vecField hu hi _ _ (hr c).1, (hr c).2 i hi]
  have hcard : Fintype.card ι = 98 := by
    rw [Fintype.card_sigma, Fin.sum_univ_three]; simp only [Fintype.card_fin]; rfl
  have h : ∀ a, ∑ c, ‖inner ℂ (w a) ((wilsonKernel V 2 (3 / 2)).op u (w c))‖ <
      2 * (inner ℂ (w a) ((wilsonKernel V 2 (3 / 2)).op u (w a))).re := fun a => by
    simp only [hG]
    obtain ⟨k, a⟩ := a
    rw [Fintype.sum_sigma, sum_eq_single k (fun k' _ hk => sum_eq_zero fun c _ => by
      simp [Ne.symm hk]) (by simp)]
    simp only [if_true]
    have h1 := of_decide_eq_true (List.all_eq_true.1 (tab_gram k) _ (List.get_mem (tab k) a))
    rw [foldr_eq_sum (fun w : Vec × ℕ × ℕ => size (pair ((tab k).get a).1 w.2))] at h1
    have h2 : ((∑ c, size (pair ((tab k).get a).1 ((tab k).get c).2) : ℕ) : ℝ) <
        2 * ((pair ((tab k).get a).1 ((tab k).get a).2).1 : ℝ) := by exact_mod_cast h1
    have h4 : (toC (pair ((tab k).get a).1 ((tab k).get a).2) / 2).re =
        ((pair ((tab k).get a).1 ((tab k).get a).2).1 : ℝ) / 2 := by
      rw [← re_toC]; exact Complex.div_ofNat_re _ 2
    rw [h4]
    calc _ ≤ ∑ c, (size (pair ((tab k).get a).1 ((tab k).get c).2) : ℝ) / 2 := by
          refine sum_le_sum fun c _ => ?_
          rw [norm_div, Complex.norm_ofNat]
          exact div_le_div_of_nonneg_right (norm_toC_le _) (by norm_num)
      _ < _ := by rw [← sum_div, ← Nat.cast_sum]; linarith
  exact reindex _ w hcard h

omit hu in
/-- Such a family forces the charge to be at most `-2`, for any links. -/
theorem charge_le_of_dominant (h3 : finrank ℂ V = 3) {w : Fin 98 → Field V 2} (hw : ∀ a,
    ∑ c, ‖inner ℂ (w a) ((wilsonKernel V 2 (3 / 2)).op u (w c))‖ <
      2 * (inner ℂ (w a) ((wilsonKernel V 2 (3 / 2)).op u (w a))).re) :
    (wilsonKernel V 2 (3 / 2)).charge Real.sign u ≤ -2 := by
  refine (SpectralAsymmetry.asym_sign_le ((wilsonKernel V 2 (3 / 2)).isSymmetric u) w hw).trans
    (le_of_eq ?_)
  rw [finrank_field, h3, Fintype.card_fin]
  norm_num

/-- **The charge of the flux field is at most `-2`.** -/
theorem charge_le : (wilsonKernel V 2 (3 / 2)).charge Real.sign u ≤ -2 := by
  obtain ⟨w, hw⟩ := exists_dominant hu
  exact charge_le_of_dominant (by simpa using finrank_eq_card_basis b.toBasis) hw

end QOU.StandardModel.FluxFieldCharge
