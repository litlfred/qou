import MathlibExt.HochschildCochainCupAndGerstenhaber
import Mathlib.LinearAlgebra.Multilinear.Curry
import Mathlib.LinearAlgebra.TensorProduct.Basic
import Mathlib.LinearAlgebra.TensorProduct.Map

/-!
# Hochschild cohomology of a separable algebra

For a commutative ring `R` and an `R`-algebra `A` with a separability element
`e = ∑ᵢ aᵢ ⊗ bᵢ ∈ A ⊗[R] A` (so `∑ᵢ aᵢ bᵢ = 1` and `x e = e x` for every `x : A`),
the Hochschild cohomology with coefficients in `A` vanishes in every positive degree,
and `HH⁰(A, A)` is the centre of `A` (Weibel, *An Introduction to Homological Algebra*,
§9.1–§9.2).

The proof is the standard contracting homotopy: `s f (x₁, …, xₙ) = ∑ᵢ aᵢ f(bᵢ, x₁, …, xₙ)`
satisfies `δ (s f) + s (δ f) = f` on `C^{n+1}(A, A)`, so every positive-degree cocycle
is a coboundary. Everything is over a commutative ring; no field hypothesis is used.

Main results:

* `IsSeparabilityFamily` — the separability element, given by a finite family of pairs.
* `coboundary_sepHomotopy_add` — `δ ∘ s + s ∘ δ = id` in positive degree.
* `hochschildCocycles_succ_eq_coboundaries` — `Zⁿ⁺¹ = Bⁿ⁺¹`.
* `hhCohom_succ_subsingleton` — `HHⁿ⁺¹(A, A) = 0`.
* `exists_isSeparabilityFamily_of_algEquiv` — finite products of `End_R(Rᵐ)` are separable;
* `separable_hochschild` — vanishing in positive degree together with `HH⁰ ≃ Z(A)`.
* `end_isSeparabilityFamily` — `End_R(Rᵐ)` is separable, so the theorem is not vacuous.
-/

namespace MathlibExt.HochschildSeparableVanishing

open scoped BigOperators TensorProduct
open MathlibExt.HochschildCochainCupAndGerstenhaber

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-! ## Streams -/

/-- Prepend `c` to a stream. -/
def consS (c : A) (y : ℕ → A) : ℕ → A
  | 0 => c
  | k + 1 => y k

/-- The stream with slots `r` and `r + 1` multiplied together. -/
def mulAt (r : ℕ) (y : ℕ → A) : ℕ → A :=
  fun k =>
    if k < r then y k
    else if k = r then y r * y (r + 1)
    else y (k + 1)

omit [Ring A] in
@[simp] theorem consS_zero (c : A) (y : ℕ → A) : consS c y 0 = c := rfl

theorem mulAt_zero_consS (c : A) (y : ℕ → A) :
    mulAt 0 (consS c y) = consS (c * y 0) (fun t => y (t + 1)) := by
  funext k
  cases k with
  | zero => rfl
  | succ k => rfl

theorem mulAt_succ_consS (r : ℕ) (c : A) (y : ℕ → A) :
    mulAt (r + 1) (consS c y) = consS c (mulAt r y) := by
  funext k
  cases k with
  | zero => simp [mulAt, consS]
  | succ k =>
    simp only [mulAt, consS, Nat.add_lt_add_iff_right, Nat.add_right_cancel_iff]

/-! ## The coboundary on streams -/

theorem evalNat_coface_zero (n : ℕ) (i : Fin (n + 2)) (hi0 : i.val = 0)
    (f : HochschildCochain R A n) (y : ℕ → A) :
    evalNat (hochschildCoface R A n i f) y = y 0 * evalNat f (fun t => y (t + 1)) := by
  unfold hochschildCoface
  rw [dif_pos hi0]
  rfl

theorem evalNat_coface_inner (n : ℕ) (i : Fin (n + 2)) (hi0 : 0 < i.val) (hin : i.val ≤ n)
    (f : HochschildCochain R A n) (y : ℕ → A) :
    evalNat (hochschildCoface R A n i f) y = evalNat f (mulAt (i.val - 1) y) := by
  unfold hochschildCoface
  rw [dif_neg (by omega), dif_pos hin]
  unfold evalNat innerCoface
  dsimp only [LinearMap.coe_mk, AddHom.coe_mk, MultilinearMap.coe_mk]
  rfl

theorem evalNat_coface_last (n : ℕ) (i : Fin (n + 2)) (hilast : i.val = n + 1)
    (f : HochschildCochain R A n) (y : ℕ → A) :
    evalNat (hochschildCoface R A n i f) y = evalNat f y * y n := by
  unfold hochschildCoface
  rw [dif_neg (by omega), dif_neg (by omega)]
  rfl

/-- The Hochschild coboundary evaluated on a stream:
`δf(y) = y₀ f(y₁, …) + ∑ⱼ (-1)^{j+1} f(…, yⱼ yⱼ₊₁, …) + (-1)^{n+1} f(y₀, …, yₙ₋₁) yₙ`. -/
theorem evalNat_coboundary (n : ℕ) (f : HochschildCochain R A n) (y : ℕ → A) :
    evalNat (hochschildCoboundary R A n f) y =
      y 0 * evalNat f (fun t => y (t + 1)) +
        ∑ j : Fin n, (-1 : R) ^ (j.val + 1) • evalNat f (mulAt j.val y) +
        (-1 : R) ^ (n + 1) • (evalNat f y * y n) := by
  have hsum : hochschildCoboundary R A n f =
      ∑ i : Fin (n + 2), ((-1 : R) ^ (i : ℕ)) • hochschildCoface R A n i f := by
    simp only [hochschildCoboundary, LinearMap.sum_apply, FunLike.coe_sum, Finset.sum_apply,
      LinearMap.smul_apply]
  rw [hsum, evalNat_sum (R := R)]
  simp only [evalNat_smul]
  rw [Fin.sum_univ_succ, Fin.sum_univ_castSucc]
  rw [evalNat_coface_zero n 0 rfl, evalNat_coface_last n _ (by simp)]
  simp only [Fin.val_zero, pow_zero, one_smul, Fin.val_succ, Fin.coe_castSucc, Fin.val_last]
  rw [add_assoc]
  congr 2
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [evalNat_coface_inner n _ (by simp) (by simp only [Fin.val_succ, Fin.coe_castSucc]; omega)]
  simp only [Fin.val_succ, Fin.coe_castSucc, Nat.add_sub_cancel]

/-! ## Separability and the contracting homotopy -/

/-- A finite family `(aᵢ, bᵢ)` whose element `e = ∑ᵢ aᵢ ⊗ bᵢ ∈ A ⊗[R] A` is a separability
element: `∑ᵢ aᵢ bᵢ = 1` and `x e = e x` for every `x : A`. -/
structure IsSeparabilityFamily {ι : Type*} [Fintype ι] (a b : ι → A) : Prop where
  sum_mul : ∑ i, a i * b i = 1
  comm : ∀ x : A, ∑ i, (x * a i) ⊗ₜ[R] b i = ∑ i, a i ⊗ₜ[R] (b i * x)

variable {ι : Type*} [Fintype ι] {a b : ι → A}

/-- The separability identity, pushed through a linear map `φ`:
`∑ᵢ x aᵢ φ(bᵢ) = ∑ᵢ aᵢ φ(bᵢ x)`. -/
theorem IsSeparabilityFamily.sum_mul_map (h : IsSeparabilityFamily (R := R) a b)
    (φ : A →ₗ[R] A) (x : A) :
    ∑ i, x * (a i * φ (b i)) = ∑ i, a i * φ (b i * x) := by
  have := congrArg (TensorProduct.lift ((LinearMap.mul R A).compl₂ φ)) (h.comm x)
  simpa only [map_sum, TensorProduct.lift.tmul, LinearMap.compl₂_apply, LinearMap.mul_apply',
    mul_assoc] using this

/-- `v ↦ f(v, z₀, z₁, …)` as a linear map. -/
def slotZero (n : ℕ) (f : HochschildCochain R A (n + 1)) (z : ℕ → A) : A →ₗ[R] A where
  toFun v := evalNat f (consS v z)
  map_add' u v := by
    simp only [evalNat]
    have hc : ∀ w : A, (fun k : Fin (n + 1) => consS w z k.val) =
        Fin.cons w (fun k : Fin n => z k.val) := fun w => by
      funext k
      refine Fin.cases rfl (fun k => rfl) k
    rw [hc, hc, hc]
    exact f.cons_add _ u v
  map_smul' r v := by
    simp only [evalNat, RingHom.id_apply]
    have hc : ∀ w : A, (fun k : Fin (n + 1) => consS w z k.val) =
        Fin.cons w (fun k : Fin n => z k.val) := fun w => by
      funext k
      refine Fin.cases rfl (fun k => rfl) k
    rw [hc, hc]
    exact f.cons_smul _ r v

/-- The contracting homotopy `s f (x₁, …, xₙ) = ∑ᵢ aᵢ f(bᵢ, x₁, …, xₙ)`. -/
def sepHomotopy (a b : ι → A) (n : ℕ) :
    HochschildCochain R A (n + 1) →ₗ[R] HochschildCochain R A n where
  toFun f := ∑ i, (LinearMap.mulLeft R (a i)).compMultilinearMap (f.curryLeft (b i))
  map_add' f g := by
    ext x
    simp [Finset.sum_add_distrib, mul_add]
  map_smul' r f := by
    ext x
    simp [Finset.smul_sum]

theorem evalNat_sepHomotopy (n : ℕ) (f : HochschildCochain R A (n + 1)) (z : ℕ → A) :
    evalNat (sepHomotopy a b n f) z = ∑ i, a i * evalNat f (consS (b i) z) := by
  simp only [sepHomotopy, LinearMap.coe_mk, AddHom.coe_mk, evalNat_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  simp only [evalNat, LinearMap.compMultilinearMap_apply, MultilinearMap.curryLeft_apply,
    LinearMap.mulLeft_apply]
  congr 2
  funext k
  exact Fin.cases rfl (fun k => rfl) k

/-- **Contracting homotopy.** On `C^{n+1}(A, A)`, `δ (s f) + s (δ f) = f`. -/
theorem coboundary_sepHomotopy_add (h : IsSeparabilityFamily (R := R) a b) (n : ℕ)
    (f : HochschildCochain R A (n + 1)) :
    hochschildCoboundary R A n (sepHomotopy a b n f) +
      sepHomotopy a b (n + 1) (hochschildCoboundary R A (n + 1) f) = f := by
  apply cochain_ext_evalNat
  intro y
  rw [evalNat_add, evalNat_coboundary, evalNat_sepHomotopy]
  simp only [evalNat_sepHomotopy, evalNat_coboundary]
  -- the stream `consS (b i) y`, unfolded
  have hshift : ∀ c : A, (fun t => consS c y (t + 1)) = y := fun c => rfl
  have hlast : ∀ c : A, consS c y (n + 1) = y n := fun c => rfl
  simp only [hshift, hlast, Fin.sum_univ_succ (n := n), Fin.val_zero, Fin.val_succ,
    mulAt_zero_consS, mulAt_succ_consS]
  set F : (ℕ → A) → A := evalNat f with hF
  set z : ℕ → A := fun t => y (t + 1) with hz
  simp only [consS_zero]
  have h1 : ∑ i, a i * (b i * F y) = F y := by
    simp only [← mul_assoc, ← Finset.sum_mul, h.sum_mul, one_mul]
  have e1 : y 0 * ∑ i, a i * F (consS (b i) z) = ∑ i, a i * F (consS (b i * y 0) z) := by
    rw [Finset.mul_sum]
    exact h.sum_mul_map (slotZero n f z) (y 0)
  rw [e1]
  simp only [mul_add, Finset.mul_sum, mul_smul_comm, Finset.sum_add_distrib]
  have e2 : ∑ i, (-1 : R) ^ (0 + 1) • (a i * F (consS (b i * y 0) z)) =
      -∑ i, a i * F (consS (b i * y 0) z) := by
    simp only [zero_add, pow_one, neg_smul, one_smul, Finset.sum_neg_distrib]
  have e3 : ∑ i, ∑ j : Fin n, (-1 : R) ^ (j.val + 1 + 1) • (a i * F (consS (b i) (mulAt j.val y))) =
      -∑ j : Fin n, (-1 : R) ^ (j.val + 1) • ∑ i, a i * F (consS (b i) (mulAt j.val y)) := by
    rw [Finset.sum_comm, ← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [Finset.smul_sum, ← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [pow_succ _ (j.val + 1), mul_neg_one, neg_smul]
  have e4 : ∑ i, (-1 : R) ^ (n + 1 + 1) • (a i * (F (consS (b i) y) * y n)) =
      -((-1 : R) ^ (n + 1) • ((∑ i, a i * F (consS (b i) y)) * y n)) := by
    rw [Finset.sum_mul, Finset.smul_sum, ← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [pow_succ _ (n + 1), mul_neg_one, neg_smul, mul_assoc]
  rw [e2, e3, e4, h1]
  abel

/-! ## Vanishing -/

theorem hochschildCocycles_succ_eq_coboundaries (h : IsSeparabilityFamily (R := R) a b)
    (n : ℕ) : hochschildCocycles R A (n + 1) = hochschildCoboundaries R A (n + 1) := by
  refine le_antisymm (fun f hf => ?_) (hochschildCoboundaries_le_cocycles R A (n + 1))
  refine ⟨sepHomotopy a b n f, ?_⟩
  have hδ : hochschildCoboundary R A (n + 1) f = 0 := hf
  have := coboundary_sepHomotopy_add h n f
  rwa [hδ, map_zero, add_zero] at this

/-- **Hochschild vanishing.** `HH^{n+1}(A, A) = 0` for a separable algebra. -/
theorem hhCohom_succ_subsingleton (h : IsSeparabilityFamily (R := R) a b) (n : ℕ) :
    Subsingleton (HHCohom R A (n + 1)) := by
  refine ⟨fun α β => ?_⟩
  have hz : ∀ γ : HHCohom R A (n + 1), γ = 0 := by
    rintro ⟨_, f, hf, rfl⟩
    apply Subtype.ext
    simp only [Submodule.mkQ_apply, ZeroMemClass.coe_zero, Submodule.Quotient.mk_eq_zero]
    rwa [← hochschildCocycles_succ_eq_coboundaries h n]
  rw [hz α, hz β]

/-- **Hochschild's theorem for separable algebras** (Weibel §9.1–§9.2): every positive-degree
Hochschild cohomology group of `A` with coefficients in `A` vanishes, and `HH⁰(A, A)` is the
centre of `A`. -/
theorem separable_hochschild (h : IsSeparabilityFamily (R := R) a b) :
    (∀ n : ℕ, Subsingleton (HHCohom R A (n + 1))) ∧
      Nonempty (HHCohom R A 0 ≃ₗ[R] Subalgebra.center R A) :=
  ⟨hhCohom_succ_subsingleton h, ⟨hh0CohomEquivCenter R A⟩⟩

/-! ## Endomorphism algebras of `Rᵐ` are separable -/

/-- The elementary endomorphism `E j k : v ↦ v k · e_j` of `m → R`. -/
def elemEnd {m : Type*} [DecidableEq m] (j k : m) : Module.End R (m → R) :=
  LinearMap.single R (fun _ : m => R) j ∘ₗ LinearMap.proj k

omit [Ring A] [Algebra R A] in
theorem elemEnd_apply {m : Type*} [DecidableEq m] (j k : m) (v : m → R) :
    elemEnd (R := R) j k v = Pi.single j (v k) := rfl

omit [Ring A] [Algebra R A] in
/-- `x = ∑ₗ vₗ · x(e_l)`: an endomorphism of `m → R` is determined by its columns. -/
theorem end_apply_eq_sum {m : Type*} [Fintype m] [DecidableEq m]
    (x : Module.End R (m → R)) (v : m → R) :
    x v = ∑ l, v l • x (Pi.single l 1) := by
  conv_lhs => rw [← Finset.univ_sum_single v]
  rw [map_sum]
  refine Finset.sum_congr rfl fun l _ => ?_
  rw [← map_smul]
  congr 1
  ext p
  by_cases hp : p = l
  · subst hp
    simp
  · simp [hp]

omit [Ring A] [Algebra R A] in
/-- `e = ∑ⱼ E_{j i₀} ⊗ E_{i₀ j}` is a separability element of `End_R(Rᵐ)`, so the
separable algebras of `separable_hochschild` include every split full endomorphism algebra. -/
theorem end_isSeparabilityFamily {m : Type*} [Fintype m] [DecidableEq m] (i₀ : m) :
    IsSeparabilityFamily (R := R) (A := Module.End R (m → R))
      (fun j => elemEnd j i₀) (fun j => elemEnd i₀ j) := by
  constructor
  · apply LinearMap.ext
    intro v
    simp only [LinearMap.sum_apply, FunLike.coe_sum, Finset.sum_apply, Module.End.mul_apply, elemEnd_apply,
      Pi.single_eq_same, Module.End.one_apply]
    exact Finset.univ_sum_single v
  · intro x
    have hL : ∀ j, x * elemEnd j i₀ = ∑ k, x (Pi.single j 1) k • elemEnd k i₀ := by
      intro j
      apply LinearMap.ext
      intro v
      have hs : (Pi.single j (v i₀) : m → R) = v i₀ • (Pi.single j 1 : m → R) := by
        ext p
        by_cases hp : p = j
        · subst hp
          simp
        · simp [hp]
      rw [Module.End.mul_apply, elemEnd_apply, hs, map_smul]
      ext p
      simp [Finset.sum_apply, Pi.single_apply, elemEnd_apply, mul_comm]
    have hR : ∀ j, elemEnd i₀ j * x = ∑ l, x (Pi.single l 1) j • elemEnd i₀ l := by
      intro j
      apply LinearMap.ext
      intro v
      rw [Module.End.mul_apply, elemEnd_apply, end_apply_eq_sum x v]
      ext p
      by_cases hp : p = i₀
      · subst hp
        simp [Finset.sum_apply, elemEnd_apply, mul_comm]
      · simp [Finset.sum_apply, elemEnd_apply, hp]
    simp only [hL, hR, TensorProduct.sum_tmul, TensorProduct.tmul_sum, TensorProduct.smul_tmul',
      TensorProduct.tmul_smul]
    rw [Finset.sum_comm]

/-! ## Transport, products, and split semisimple algebras -/

/-- A separability family is carried by an algebra isomorphism. -/
theorem IsSeparabilityFamily.map_algEquiv {B : Type*} [Ring B] [Algebra R B]
    (h : IsSeparabilityFamily (R := R) a b) (φ : A ≃ₐ[R] B) :
    IsSeparabilityFamily (R := R) (fun i => φ (a i)) (fun i => φ (b i)) := by
  refine ⟨?_, fun x => ?_⟩
  · rw [← map_one φ, ← h.sum_mul, map_sum]
    simp only [map_mul]
  · have := congrArg (TensorProduct.map φ.toLinearMap φ.toLinearMap) (h.comm (φ.symm x))
    simpa only [map_sum, TensorProduct.map_tmul, AlgEquiv.toLinearMap_apply, map_mul,
      AlgEquiv.apply_symm_apply] using this

omit [Ring A] [Algebra R A] in
/-- A finite product of separable algebras is separable. -/
theorem isSeparabilityFamily_pi {J : Type*} [Fintype J] [DecidableEq J] {B : J → Type*}
    [∀ j, Ring (B j)] [∀ j, Algebra R (B j)] {κ : J → Type*} [∀ j, Fintype (κ j)]
    {a b : ∀ j, κ j → B j} (h : ∀ j, IsSeparabilityFamily (R := R) (a j) (b j)) :
    IsSeparabilityFamily (R := R) (A := ∀ j, B j)
      (fun s : Σ j, κ j => Pi.single s.1 (a s.1 s.2))
      (fun s : Σ j, κ j => Pi.single s.1 (b s.1 s.2)) := by
  refine ⟨?_, fun x => ?_⟩
  · rw [Fintype.sum_sigma]
    simp only [← Pi.single_mul]
    have h1 : ∀ j, ∑ i, (Pi.single j (a j i * b j i) : ∀ j, B j) = Pi.single j 1 := by
      intro j
      rw [← (h j).sum_mul]
      exact (map_sum (AddMonoidHom.single B j) _ _).symm
    simp only [h1]
    exact Finset.univ_sum_single (1 : ∀ j, B j)
  · rw [Fintype.sum_sigma, Fintype.sum_sigma]
    refine Finset.sum_congr rfl fun j _ => ?_
    have := congrArg (TensorProduct.map (LinearMap.single R B j) (LinearMap.single R B j))
      ((h j).comm (x j))
    simpa only [map_sum, TensorProduct.map_tmul, LinearMap.single_apply, Pi.single_mul_left,
      Pi.single_mul_right] using this

omit [Ring A] [Algebra R A] in
/-- `End_R(Rᵐ)` is separable for every finite `m`; for empty `m` it is the zero ring. -/
theorem exists_isSeparabilityFamily_end (m : Type*) [Fintype m] [DecidableEq m] :
    ∃ a b : m → Module.End R (m → R), IsSeparabilityFamily (R := R) a b := by
  rcases isEmpty_or_nonempty m with hm | ⟨⟨i₀⟩⟩
  · refine ⟨fun _ => 0, fun _ => 0, ⟨?_, fun x => by simp⟩⟩
    exact LinearMap.ext fun v => Subsingleton.elim _ _
  · exact ⟨_, _, end_isSeparabilityFamily i₀⟩

/-- **A split semisimple algebra is separable**: any algebra isomorphic to a finite product of
endomorphism algebras `End_R(R^{m_j})`, over any commutative ring `R`. -/
theorem exists_isSeparabilityFamily_of_algEquiv {J : Type*} [Fintype J] [DecidableEq J]
    {m : J → Type*} [∀ j, Fintype (m j)] [∀ j, DecidableEq (m j)]
    (φ : (∀ j, Module.End R (m j → R)) ≃ₐ[R] A) :
    ∃ a b : (Σ j, m j) → A, IsSeparabilityFamily (R := R) a b := by
  choose a b h using fun j => exists_isSeparabilityFamily_end (R := R) (m j)
  exact ⟨_, _, (isSeparabilityFamily_pi h).map_algEquiv φ⟩

end MathlibExt.HochschildSeparableVanishing
