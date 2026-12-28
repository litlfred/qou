import BraidKnotOctonion.MatrixDominance
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.RingTheory.Derivation.Basic
import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.StdBasis

/-!
# The highest-weight vectors given by minors

Let `Δ_p` be the minor of the first `p+1` rows and columns of the matrix `(x_{ra})`. For `λ : Fin (m+1) → ℕ` put `ν_i = Σ_{p ≥ i} λ_p`.

**`exists_highest`**: the polynomial `∏_p Δ_p^{λ_p}` is not zero, has degree `ν_i` in the row `i` and in the column `i`, and is killed by the raising
operators of the columns.

*Proof.* The raising operator `x_{ra} ∂_{rb}` summed over `r` is a derivation (`mE_leibniz`). It replaces the column `b` of the minor by the column `a`,
which gives `0`. At the identity matrix every minor is `1`. ∎

Base ring: any commutative ring.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MatrixFock

open QOU.BraidsAndKnots.CasimirFlatness

variable {R : Type*} [CommRing R] {m n : ℕ}

/-- The ring of polynomials in the entries of a matrix. -/
abbrev MPoly (R : Type*) [CommRing R] (m n : ℕ) : Type _ := AddMonoidAlgebra R (Exps m n)

/-- A monomial. -/
noncomputable def mo (R : Type*) [CommRing R] {m n : ℕ} (M : Exps m n) : MPoly R m n := AddMonoidAlgebra.single M 1

theorem mo_mul (M N : Exps m n) : mo R M * mo R N = mo R (M + N) := (AddMonoidAlgebra.single_mul_single _ _ _ _).trans (by rw [mul_one]; rfl)

/-- `E_{ab}` on polynomials. -/
noncomputable def eE (R : Type*) [CommRing R] (m n : ℕ) (a b : Fin (m + 1)) : MPoly R m n →ₗ[R] MPoly R m n :=
  (AddMonoidAlgebra.coeffLinearEquiv R).symm.toLinearMap ∘ₗ mE R m n a b ∘ₗ (AddMonoidAlgebra.coeffLinearEquiv R).toLinearMap

theorem eE_mo (a b : Fin (m + 1)) (M : Exps m n) : eE R m n a b (mo R M) = ∑ p, (M b p : R) • mo R (inc p a (dec p b M)) := by
  refine (congrArg (AddMonoidAlgebra.coeffLinearEquiv R).symm (mE_mon a b M)).trans ?_
  rw [map_sum]
  exact Finset.sum_congr rfl fun p _ => (map_smul (AddMonoidAlgebra.coeffLinearEquiv R).symm _ _)

/-- Linear maps from the ring of polynomials that agree on the monomials are equal. -/
theorem mpoly_ext {V : Type*} [AddCommGroup V] [Module R V] {F G : MPoly R m n →ₗ[R] V} (h : ∀ M, F (mo R M) = G (mo R M)) : F = G := by
  have h1 : F ∘ₗ (AddMonoidAlgebra.coeffLinearEquiv R).symm.toLinearMap = G ∘ₗ (AddMonoidAlgebra.coeffLinearEquiv R).symm.toLinearMap :=
    Finsupp.lhom_ext' fun M => LinearMap.ext_ring (h M)
  exact LinearMap.ext fun f => LinearMap.congr_fun h1 (AddMonoidAlgebra.coeffLinearEquiv R f)

theorem mE_leibniz (a b : Fin (m + 1)) (f g : MPoly R m n) : eE R m n a b (f * g) = f • eE R m n a b g + g • eE R m n a b f := by
  let B : MPoly R m n →ₗ[R] MPoly R m n →ₗ[R] MPoly R m n := LinearMap.mul R (MPoly R m n)
  let D := eE R m n a b
  have h : B.compr₂ D = B.compl₂ D + (B.compl₂ D).flip := mpoly_ext fun M => (mpoly_ext fun N =>
    (by
      change eE R m n a b (mo R M * mo R N) = mo R M * eE R m n a b (mo R N) + mo R N * eE R m n a b (mo R M)
      rw [mo_mul, eE_mo, eE_mo, eE_mo, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun p _ => ?_
      rw [mul_smul_comm, mul_smul_comm, mo_mul, mo_mul]
      have hN : ∀ M N : Exps m n, (N b p : R) • mo R (M + inc p a (dec p b N)) = (N b p : R) • mo R (inc p a (dec p b (M + N))) := fun M N => by
        by_cases h : N b p = 0
        · rw [h, Nat.cast_zero, zero_smul, zero_smul]
        · refine congrArg (fun K => _ • mo R K) (funext fun c => funext fun l => ?_)
          simp only [inc, dec, Pi.add_apply]
          by_cases h1 : c = b ∧ l = p
          · obtain ⟨rfl, rfl⟩ := h1; split_ifs <;> omega
          · split_ifs <;> omega
      rw [hN M N, hN N M, add_comm N M, ← add_smul, Pi.add_apply, Pi.add_apply, Nat.cast_add, add_comm (M b p : R)]))
  exact LinearMap.congr_fun (LinearMap.congr_fun h f) g

/-- The raising operators as derivations. -/
noncomputable def dE (R : Type*) [CommRing R] (m n : ℕ) (a b : Fin (m + 1)) : Derivation R (MPoly R m n) (MPoly R m n) :=
  Derivation.mk' (eE R m n a b) (mE_leibniz a b)

theorem derivation_prod {A ι : Type*} [CommRing A] [Algebra R A] (D : Derivation R A A) (s : Finset ι) (f : ι → A) (h : ∀ i ∈ s, D (f i) = 0) :
    D (∏ i ∈ s, f i) = 0 :=
  Finset.prod_induction f (fun x => D x = 0) (fun x y (hx : D x = 0) (hy : D y = 0) => by change D (x * y) = 0; rw [D.leibniz, hx, hy, smul_zero, smul_zero, add_zero]) D.map_one_eq_zero h

/-- The determinant of the vectors `Y · j`, as an alternating function. -/
noncomputable def dt {A ι : Type*} [CommRing A] [Fintype ι] [DecidableEq ι] (Y : ι → ι → A) : A := (Pi.basisFun A ι).det fun j i => Y i j

theorem dt_apply {A ι : Type*} [CommRing A] [Fintype ι] [DecidableEq ι] (Y : ι → ι → A) :
    dt Y = ∑ σ : Equiv.Perm ι, Equiv.Perm.sign σ • ∏ i, Y (σ i) i := ((Pi.basisFun A ι).toMatrix fun j i => Y i j).det_apply

theorem dt_one {A ι : Type*} [CommRing A] [Fintype ι] [DecidableEq ι] : dt (fun i j : ι => if i = j then (1 : A) else 0) = 1 := by
  refine Eq.trans (congrArg _ (funext fun j => funext fun i => ?_)) (Pi.basisFun A ι).det_self
  rw [Pi.basisFun_apply, Pi.single_apply]

/-- A derivation that changes one column into another column kills the determinant. -/
theorem derivation_det {A ι : Type*} [CommRing A] [Algebra R A] [Fintype ι] [DecidableEq ι] (D : Derivation R A A) (Y : ι → ι → A) (b : ι)
    (h1 : ∀ i j, j ≠ b → D (Y i j) = 0) (h2 : (∃ a, a ≠ b ∧ ∀ i, D (Y i b) = Y i a) ∨ ∀ i, D (Y i b) = 0) : D (dt Y) = 0 := by
  have h3 : ∀ σ : Equiv.Perm ι, D (∏ i, Y (σ i) i) = ∏ i, (Function.update (fun j i => Y i j) b fun i => D (Y i b)) i (σ i) := fun σ => by
    rw [← Finset.mul_prod_erase _ _ (Finset.mem_univ b), D.leibniz, derivation_prod D _ _ fun i hi => h1 _ _ (Finset.ne_of_mem_erase hi),
      smul_zero, zero_add, ← Finset.mul_prod_erase _ _ (Finset.mem_univ b), Function.update_self, smul_eq_mul, mul_comm]
    exact congrArg _ (Finset.prod_congr rfl fun i hi => by rw [Function.update_of_ne (Finset.ne_of_mem_erase hi)])
  have h4 : D (dt Y) = dt (fun i j => (Function.update (fun j i => Y i j) b fun i => D (Y i b)) j i) := by
    rw [dt_apply, dt_apply, map_sum]
    refine Finset.sum_congr rfl fun σ _ => ?_
    rw [Units.smul_def, Units.smul_def, map_zsmul]
    exact congrArg _ (h3 σ)
  rw [h4]
  rcases h2 with ⟨a, ha, h⟩ | h
  · refine (Pi.basisFun A ι).det.map_eq_zero_of_eq _ (funext fun i => ?_) ha
    beta_reduce
    rw [Function.update_of_ne ha, Function.update_self, h]
  · refine (Pi.basisFun A ι).det.map_coord_zero b (funext fun i => ?_)
    beta_reduce
    rw [Function.update_self, h]; rfl

/-- Polynomials with given degrees of the rows and of the columns. -/
noncomputable def bi (R : Type*) [CommRing R] (ν : Fin (n + 1) → ℕ) (c : Fin (m + 1) → ℕ) : Submodule R (MPoly R m n) :=
  AddMonoidAlgebra.supported R R {M | M ∈ rowSet m ν ∧ cdeg M = c}

theorem bi_mul {ν ν' : Fin (n + 1) → ℕ} {c c' : Fin (m + 1) → ℕ} {f g : MPoly R m n} (hf : f ∈ bi R ν c) (hg : g ∈ bi R ν' c') :
    f * g ∈ bi R (ν + ν') (c + c') := AddMonoidAlgebra.mem_supported.2 fun K hK => by
  classical
  obtain ⟨M, hM, N, hN, rfl⟩ := Finset.mem_add.1 (AddMonoidAlgebra.support_coeff_mul_subset f g hK)
  obtain ⟨h1, h2⟩ := AddMonoidAlgebra.mem_supported.1 hf hM
  obtain ⟨h3, h4⟩ := AddMonoidAlgebra.mem_supported.1 hg hN
  refine ⟨fun p => ?_, funext fun a => ?_⟩
  · simp only [Pi.add_apply]; rw [Finset.sum_add_distrib, h1, h3]
  · simp only [cdeg, Pi.add_apply]; rw [Finset.sum_add_distrib, ← h2, ← h4]; rfl

theorem bi_one : (1 : MPoly R m n) ∈ bi R 0 0 := Finsupp.single_mem_supported R 1 ⟨fun _ => Finset.sum_const_zero, funext fun _ => Finset.sum_const_zero⟩

theorem bi_prod {ι : Type*} (s : Finset ι) {ν : ι → Fin (n + 1) → ℕ} {c : ι → Fin (m + 1) → ℕ} {f : ι → MPoly R m n}
    (h : ∀ i ∈ s, f i ∈ bi R (ν i) (c i)) : ∏ i ∈ s, f i ∈ bi R (∑ i ∈ s, ν i) (∑ i ∈ s, c i) := by
  induction s using Finset.cons_induction_on with
  | empty => exact bi_one
  | cons i s hi ih =>
    rw [Finset.prod_cons, Finset.sum_cons, Finset.sum_cons]
    exact bi_mul (h i (Finset.mem_cons_self _ _)) (ih fun j hj => h j (Finset.mem_cons_of_mem hj))

theorem bi_pow {ν : Fin (n + 1) → ℕ} {c : Fin (m + 1) → ℕ} {f : MPoly R m n} (h : f ∈ bi R ν c) (k : ℕ) : f ^ k ∈ bi R (k • ν) (k • c) := by
  induction k with
  | zero => rw [pow_zero, zero_smul, zero_smul]; exact bi_one
  | succ k ih => rw [pow_succ, succ_nsmul, succ_nsmul]; exact bi_mul ih h

/-- The entry `x_{ra}`. -/
noncomputable def xe (R : Type*) [CommRing R] (m n : ℕ) (r : Fin (n + 1)) (a : Fin (m + 1)) : MPoly R m n := mo R (inc r a 0)

theorem xe_mem (r : Fin (n + 1)) (a : Fin (m + 1)) : xe R m n r a ∈ bi R (Pi.single r 1) (Pi.single a 1) :=
  Finsupp.single_mem_supported R 1 ⟨fun p => by
    have : ∀ c, inc r a (0 : Exps m n) c p = if c = a then (if p = r then 1 else 0) else 0 := fun c => by
      simp only [inc]; by_cases h : c = a <;> by_cases h2 : p = r <;> simp [h, h2]
    rw [Finset.sum_congr rfl fun c _ => this c, Finset.sum_ite_eq' Finset.univ a, if_pos (Finset.mem_univ _), Pi.single_apply], funext fun c => by
    have : ∀ p, inc r a (0 : Exps m n) c p = if p = r then (if c = a then 1 else 0) else 0 := fun p => by
      simp only [inc]; by_cases h : c = a <;> by_cases h2 : p = r <;> simp [h, h2]
    rw [cdeg, Finset.sum_congr rfl fun c _ => this c, Finset.sum_ite_eq' Finset.univ r, if_pos (Finset.mem_univ _), Pi.single_apply]⟩

theorem dE_xe (a b : Fin (m + 1)) (r : Fin (n + 1)) (c : Fin (m + 1)) : dE R m n a b (xe R m n r c) = if c = b then xe R m n r a else 0 := by
  refine (eE_mo a b _).trans ?_
  have : ∀ p, ((inc r c (0 : Exps m n) b p : ℕ) : R) = if p = r then (if c = b then 1 else 0) else 0 := fun p => by
    simp only [inc]; by_cases h : c = b <;> by_cases h2 : p = r <;> simp [h, h2, eq_comm (a := b)]
  rw [Finset.sum_eq_single r (fun p _ hp => by rw [this, if_neg hp, zero_smul]) fun h => absurd (Finset.mem_univ _) h, this, if_pos rfl]
  split_ifs with h
  · subst h
    rw [one_smul]
    refine congrArg (mo R) (funext fun x => funext fun l => ?_)
    simp only [inc, dec]; split_ifs <;> simp_all
  · exact zero_smul _ _

/-- The first `p+1` rows and columns of the matrix, completed by the identity. -/
noncomputable def corner (R : Type*) [CommRing R] (m : ℕ) (p i j : Fin (m + 1)) : MPoly R m m :=
  if i ≤ p ∧ j ≤ p then xe R m m i j else if i = j then 1 else 0

/-- The minor `Δ_p`. -/
noncomputable def minor (R : Type*) [CommRing R] (m : ℕ) (p : Fin (m + 1)) : MPoly R m m := dt (corner R m p)

theorem dE_minor {a b : Fin (m + 1)} (hab : a < b) (p : Fin (m + 1)) : dE R m m a b (minor R m p) = 0 := by
  have h0 : ∀ i j : Fin (m + 1), dE R m m a b (if i = j then 1 else 0) = 0 := fun i j => by
    split_ifs
    · exact Derivation.map_one_eq_zero _
    · exact map_zero _
  refine derivation_det _ _ b (fun i j hj => ?_) ?_
  · rw [corner]; split_ifs with h
    · rw [dE_xe, if_neg hj]
    · exact Derivation.map_one_eq_zero _
    · exact map_zero _
  · by_cases hb : b ≤ p
    · refine Or.inl ⟨a, hab.ne, fun i => ?_⟩
      by_cases hi : i ≤ p
      · simp only [corner, hi, hb, hab.le.trans hb, and_self, if_true, dE_xe]
      · simp only [corner, hi, false_and, if_false, h0]
        exact (if_neg (show i ≠ a from fun h => hi (h ▸ hab.le.trans hb))).symm
    · refine Or.inr fun i => ?_
      simp only [corner, hb, and_false, if_false, h0]

/-- The indicator of the first `p+1` indices. -/
def ini (p i : Fin (m + 1)) : ℕ := if i ≤ p then 1 else 0

theorem minor_mem (p : Fin (m + 1)) : minor R m p ∈ bi R (ini p) (ini p) := by
  have h1 : ∀ i j, corner R m p i j ∈ bi R (if i ≤ p then Pi.single i 1 else 0) (if j ≤ p then Pi.single j 1 else 0) := fun i j => by
    by_cases hi : i ≤ p <;> by_cases hj : j ≤ p <;> simp only [corner, hi, hj, and_self, and_true, and_false, if_true, if_false]
    · exact xe_mem i j
    · rw [if_neg (show i ≠ j from fun h => hj (h ▸ hi))]; exact Submodule.zero_mem _
    · rw [if_neg (show i ≠ j from fun h => hi (h ▸ hj))]; exact Submodule.zero_mem _
    · split_ifs
      · exact bi_one
      · exact Submodule.zero_mem _
  have h2 : ∑ i : Fin (m + 1), (if i ≤ p then Pi.single i 1 else 0 : Fin (m + 1) → ℕ) = ini p := funext fun l => by
    rw [Finset.sum_apply, Finset.sum_eq_single l (fun i _ hi => ?_) fun h => absurd (Finset.mem_univ _) h, ini]
    · split_ifs
      · exact Pi.single_eq_same _ _
      · rfl
    · split_ifs
      · exact Pi.single_eq_of_ne (Ne.symm hi) _
      · rfl
  rw [minor, dt_apply]
  refine Submodule.sum_mem _ fun σ _ => ?_
  have h3 := bi_prod Finset.univ fun i _ => h1 (σ i) i
  rw [h2, Equiv.sum_comp σ fun i => (if i ≤ p then Pi.single i 1 else 0 : Fin (m + 1) → ℕ), h2] at h3
  rw [Units.smul_def]
  exact zsmul_mem h3 _

/-- The value at the identity matrix. -/
noncomputable def atOne (R : Type*) [CommRing R] (m : ℕ) : MPoly R m m →ₐ[R] R :=
  AddMonoidAlgebra.lift R R (Exps m m)
    { toFun := fun M => ∏ a, ∏ p, (if a = p then 1 else 0 : R) ^ ((Multiplicative.toAdd M : Exps m m) a p)
      map_one' := by simp
      map_mul' := fun M N => by simp only [toAdd_mul, Pi.add_apply, pow_add, Finset.prod_mul_distrib] }

theorem atOne_xe (i j : Fin (m + 1)) : atOne R m (xe R m m i j) = if i = j then 1 else 0 := by
  refine (AddMonoidAlgebra.lift_single _ _ _).trans ?_
  rw [one_smul]
  change ∏ a, ∏ p, (if a = p then 1 else 0 : R) ^ (inc i j 0 a p) = _
  rw [Finset.prod_eq_single j (fun a _ ha => Finset.prod_eq_one fun p _ => ?_) fun h => absurd (Finset.mem_univ _) h,
    Finset.prod_eq_single i (fun p _ hp => ?_) fun h => absurd (Finset.mem_univ _) h]
  · rw [show inc i j (0 : Exps m m) j i = 1 from if_pos ⟨rfl, rfl⟩, pow_one]
    exact if_congr eq_comm rfl rfl
  · rw [show inc i j (0 : Exps m m) j p = 0 from if_neg fun h => hp h.2, pow_zero]
  · rw [show inc i j (0 : Exps m m) a p = 0 from if_neg fun h => ha h.1, pow_zero]

theorem atOne_minor (p : Fin (m + 1)) : atOne R m (minor R m p) = 1 := by
  have h : ∀ i j, atOne R m (corner R m p i j) = if i = j then 1 else 0 := fun i j => by
    rw [corner]
    split_ifs with h1 h2 h2 <;> first | rw [atOne_xe, if_pos h2] | rw [atOne_xe, if_neg h2] | exact map_one _ | exact map_zero _
  rw [minor, dt_apply, map_sum, ← dt_one (A := R) (ι := Fin (m + 1)), dt_apply]
  refine Finset.sum_congr rfl fun σ _ => ?_
  rw [Units.smul_def, Units.smul_def, map_zsmul, map_prod]
  exact congrArg _ (Finset.prod_congr rfl fun i _ => h _ _)

/-- **The highest-weight vector `∏_p Δ_p^{λ_p}`.** -/
theorem exists_highest [Nontrivial R] (lam : Fin (m + 1) → ℕ) : ∃ f : MFock R m m, f ≠ 0 ∧
    f ∈ rows R m (∑ p, lam p • ini p) ∧ (∀ M, f M ≠ 0 → cdeg M = ∑ p, lam p • ini p) ∧ ∀ a b, a < b → mE R m m a b f = 0 := by
  let g : MPoly R m m := ∏ p, minor R m p ^ lam p
  have hg := bi_prod Finset.univ fun p _ => bi_pow (minor_mem (R := R) (m := m) p) (lam p)
  refine ⟨g.coeff, fun h => ?_, fun M hM => (AddMonoidAlgebra.mem_supported.1 hg hM).1,
    fun M hM => (AddMonoidAlgebra.mem_supported.1 hg (Finsupp.mem_support_iff.2 hM)).2, fun a b hab => ?_⟩
  · have h1 : atOne R m g = 1 := by
      simp only [g, map_prod, map_pow, atOne_minor, one_pow, Finset.prod_const_one]
    rw [AddMonoidAlgebra.coeff_injective (h.trans AddMonoidAlgebra.coeff_zero.symm), map_zero] at h1
    exact zero_ne_one h1
  · refine congrArg AddMonoidAlgebra.coeff (a₁ := eE R m m a b g) (a₂ := 0) ?_
    refine derivation_prod (dE R m m a b) _ _ fun p _ => ?_
    rw [Derivation.leibniz_pow, dE_minor hab, smul_zero, smul_zero]

end QOU.SchurWeyl.MatrixFock
