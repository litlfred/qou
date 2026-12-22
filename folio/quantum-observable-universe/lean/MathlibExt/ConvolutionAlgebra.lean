import Mathlib.RingTheory.Coalgebra.Basic
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.Algebra.BigOperators.Finprod
import MathlibExt.TruncatedLog
import MathlibExt.TruncatedExpLog

/-!
# The convolution algebra of a filtered coalgebra

`Convolution k C A` is the algebra of linear maps from a coalgebra `C` to an algebra `A`.
For an exhaustive filtration of `C` that is compatible with the comultiplication, the maps that
vanish below level `m` form two-sided ideals `Convolution.vanish F m` that multiply like powers of an
ideal. So power series can be evaluated on maps that vanish on `F 0`, over any base ring.

* `Convolution.series`: locally finite sums.
* `Convolution.exp`, `Convolution.log`, with `Convolution.exp_log`.
* `Convolution.log_mul`: the logarithm turns products of commuting maps into sums.
-/

open TensorProduct

/-- Linear maps from a coalgebra to an algebra, with the convolution product. -/
def Convolution (k C A : Type*) [CommSemiring k] [AddCommMonoid C] [Module k C]
    [AddCommMonoid A] [Module k A] : Type _ := C →ₗ[k] A

namespace Convolution

variable {k C A B : Type*} [CommRing k] [AddCommGroup C] [Module k C]
  [Ring A] [Algebra k A] [Ring B] [Algebra k B]

instance : AddCommGroup (Convolution k C A) := inferInstanceAs (AddCommGroup (C →ₗ[k] A))
instance : Module k (Convolution k C A) := inferInstanceAs (Module k (C →ₗ[k] A))
instance : FunLike (Convolution k C A) C A := inferInstanceAs (FunLike (C →ₗ[k] A) C A)
instance : LinearMapClass (Convolution k C A) k C A :=
  inferInstanceAs (LinearMapClass (C →ₗ[k] A) k C A)

/-- A linear map, seen in the convolution algebra. -/
def of (f : C →ₗ[k] A) : Convolution k C A := f

/-- The underlying linear map. -/
def lin (f : Convolution k C A) : C →ₗ[k] A := f

@[simp] theorem of_apply (f : C →ₗ[k] A) (x : C) : of f x = f x := rfl
@[simp] theorem lin_apply (f : Convolution k C A) (x : C) : lin f x = f x := rfl
@[simp] theorem add_apply (f g : Convolution k C A) (x : C) : (f + g) x = f x + g x := rfl
@[simp] theorem sub_apply (f g : Convolution k C A) (x : C) : (f - g) x = f x - g x := rfl
@[simp] theorem neg_apply (f : Convolution k C A) (x : C) : (-f) x = -f x := rfl
@[simp] theorem zero_apply (x : C) : (0 : Convolution k C A) x = 0 := rfl
@[simp] theorem smul_apply (c : k) (f : Convolution k C A) (x : C) : (c • f) x = c • f x := rfl

@[ext] theorem ext {f g : Convolution k C A} (h : ∀ x, f x = g x) : f = g := LinearMap.ext h

/-- Evaluation at a point. -/
def evalHom (x : C) : Convolution k C A →ₗ[k] A := LinearMap.applyₗ x

@[simp] theorem evalHom_apply (x : C) (f : Convolution k C A) : evalHom x f = f x := rfl

@[simp] theorem sum_apply {ι : Type*} (s : Finset ι) (f : ι → Convolution k C A) (x : C) :
    (∑ i ∈ s, f i) x = ∑ i ∈ s, f i x := map_sum (evalHom x) f s

/-- `f ⊗ g` followed by the multiplication. -/
def mulMap (f g : C →ₗ[k] A) : C ⊗[k] C →ₗ[k] A := LinearMap.mul' k A ∘ₗ TensorProduct.map f g

@[simp] theorem mulMap_tmul (f g : C →ₗ[k] A) (x y : C) : mulMap f g (x ⊗ₜ y) = f x * g y := rfl

/-- The span of the `a ⊗ b` with `a ∈ F i`, `b ∈ F j` and `i + j = n`. -/
def tensorDegree {ι : Type*} [Add ι] (F : ι → Submodule k C) (n : ι) : Submodule k (C ⊗[k] C) :=
  ⨆ (p : ι × ι) (_ : p.1 + p.2 = n), Submodule.map₂ (TensorProduct.mk k C C) (F p.1) (F p.2)

theorem tensorDegree_le {ι : Type*} [Add ι] {F : ι → Submodule k C} {n : ι}
    {S : Submodule k (C ⊗[k] C)}
    (h : ∀ i j, i + j = n → ∀ a ∈ F i, ∀ b ∈ F j, a ⊗ₜ b ∈ S) : tensorDegree F n ≤ S :=
  iSup₂_le fun p hp => Submodule.map₂_le.2 fun a ha b hb => h p.1 p.2 hp a ha b hb

theorem tmul_mem_tensorDegree {ι : Type*} [Add ι] {F : ι → Submodule k C} {i j : ι} {a b : C}
    (ha : a ∈ F i) (hb : b ∈ F j) : a ⊗ₜ[k] b ∈ tensorDegree F (i + j) :=
  Submodule.mem_iSup_of_mem (i, j) (Submodule.mem_iSup_of_mem rfl (Submodule.apply_mem_map₂ _ ha hb))

variable (F : ℕ → Submodule k C)

/-- The maps that vanish on `F n` for all `n < m`. For a coalgebra filtration these are two-sided
ideals of the convolution algebra, and they multiply like the powers of an ideal. -/
def vanish (m : ℕ) : Submodule k (Convolution k C A) where
  carrier := {f | ∀ n < m, ∀ x ∈ F n, f x = 0}
  add_mem' hf hg n hn x hx := by rw [add_apply, hf n hn x hx, hg n hn x hx, add_zero]
  zero_mem' _ _ _ _ := rfl
  smul_mem' c f hf n hn x hx := by rw [smul_apply, hf n hn x hx, smul_zero]

variable {F}

theorem mem_vanish {m : ℕ} {f : Convolution k C A} :
    f ∈ vanish F m ↔ ∀ n < m, ∀ x ∈ F n, f x = 0 := Iff.rfl

theorem vanish_zero (f : Convolution k C A) : f ∈ vanish F 0 := fun _ h => absurd h (Nat.not_lt_zero _)

theorem vanish_anti {m n : ℕ} (h : m ≤ n) : vanish F n ≤ vanish (A := A) F m :=
  fun _ hf i hi x hx => hf i (hi.trans_le h) x hx

/-- A locally finite sum of maps. -/
theorem exists_series (hex : ∀ x, ∃ n, x ∈ F n) (t : ℕ → Convolution k C A)
    (ht : ∀ n, t n ∈ vanish F n) : ∃ u : Convolution k C A,
      ∀ x N, (∀ n, N ≤ n → t n x = 0) → u x = ∑ n ∈ Finset.range N, t n x := by
  have fin : ∀ x, (Function.support fun n => t n x).Finite := by
    intro x
    obtain ⟨n, hn⟩ := hex x
    refine (Set.finite_le_nat n).subset fun i hi => ?_
    by_contra h
    exact hi (ht i n (not_le.1 h) x hn)
  refine ⟨of { toFun := fun x => ∑ᶠ n, t n x, map_add' := fun x y => ?_, map_smul' := fun c x => ?_ },
    fun x N h => ?_⟩
  · simp only [map_add]; exact finsum_add_distrib (fin x) (fin y)
  · simp only [map_smul, RingHom.id_apply]; exact (smul_finsum' c (fin x)).symm
  · refine finsum_eq_sum_of_support_subset _ fun i hi => ?_
    by_contra h'
    exact hi (h i (by simpa using h'))

variable [Coalgebra k C]

instance : Mul (Convolution k C A) := ⟨fun f g => of (mulMap (lin f) (lin g) ∘ₗ Coalgebra.comul)⟩
instance : One (Convolution k C A) := ⟨of (Algebra.linearMap k A ∘ₗ Coalgebra.counit)⟩

theorem mul_apply (f g : Convolution k C A) (x : C) :
    (f * g) x = mulMap (lin f) (lin g) (Coalgebra.comul x) := rfl

@[simp] theorem one_apply (x : C) :
    (1 : Convolution k C A) x = algebraMap k A (Coalgebra.counit x) := rfl

theorem mul_apply_eq (f g : Convolution k C A) {x : C} (r : Coalgebra.Repr k x) :
    (f * g) x = ∑ i ∈ r.index, f (r.left i) * g (r.right i) := by
  rw [mul_apply, ← r.eq, map_sum]; rfl

instance : Ring (Convolution k C A) where
  __ := (inferInstance : AddCommGroup (Convolution k C A))
  left_distrib f g h := by
    ext x
    have : mulMap (lin f) (lin (g + h)) = mulMap (lin f) (lin g) + mulMap (lin f) (lin h) := by
      ext a b; exact mul_add _ _ _
    rw [add_apply, mul_apply, this]; rfl
  right_distrib f g h := by
    ext x
    have : mulMap (lin (f + g)) (lin h) = mulMap (lin f) (lin h) + mulMap (lin g) (lin h) := by
      ext a b; exact add_mul _ _ _
    rw [add_apply, mul_apply, this]; rfl
  zero_mul f := by
    ext x
    have : mulMap (lin (0 : Convolution k C A)) (lin f) = 0 := by ext a b; exact zero_mul _
    rw [mul_apply, this]; rfl
  mul_zero f := by
    ext x
    have : mulMap (lin f) (lin (0 : Convolution k C A)) = 0 := by ext a b; exact mul_zero _
    rw [mul_apply, this]; rfl
  one_mul f := by
    ext x
    have : mulMap (lin (1 : Convolution k C A)) (lin f) =
        lin f ∘ₗ (TensorProduct.lid k C).toLinearMap ∘ₗ Coalgebra.counit.rTensor C := by
      ext a b; simp [Algebra.smul_def]
    rw [mul_apply, this]; simp
  mul_one f := by
    ext x
    have : mulMap (lin f) (lin (1 : Convolution k C A)) =
        lin f ∘ₗ (TensorProduct.rid k C).toLinearMap ∘ₗ Coalgebra.counit.lTensor C := by
      ext a b; simp [Algebra.smul_def, Algebra.commutes]
    rw [mul_apply, this]; simp
  mul_assoc f g h := by
    ext x
    have h1 : mulMap (lin (f * g)) (lin h) =
        (LinearMap.mul' k A ∘ₗ TensorProduct.map (mulMap (lin f) (lin g)) (lin h)) ∘ₗ
          Coalgebra.comul.rTensor C := by
      ext a b; rfl
    have h2 : mulMap (lin f) (lin (g * h)) =
        (LinearMap.mul' k A ∘ₗ TensorProduct.map (lin f) (mulMap (lin g) (lin h))) ∘ₗ
          Coalgebra.comul.lTensor C := by
      ext a b; rfl
    have h3 : LinearMap.mul' k A ∘ₗ TensorProduct.map (mulMap (lin f) (lin g)) (lin h) =
        (LinearMap.mul' k A ∘ₗ TensorProduct.map (lin f) (mulMap (lin g) (lin h))) ∘ₗ
          (TensorProduct.assoc k C C C).toLinearMap := by
      ext a b c; simp [mul_assoc]
    rw [mul_apply, mul_apply, h1, h2, h3]
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe]
    rw [Coalgebra.coassoc_apply]
  neg_add_cancel := neg_add_cancel
  zsmul := (· • ·)
  zsmul_zero' := zero_smul ℤ
  zsmul_succ' n a := SubNegMonoid.zsmul_succ' n a
  zsmul_neg' n a := SubNegMonoid.zsmul_neg' n a

instance : Algebra k (Convolution k C A) := Algebra.ofModule
  (fun r f g => by
    ext x
    have : mulMap (lin (r • f)) (lin g) = r • mulMap (lin f) (lin g) := by
      ext a b; exact smul_mul_assoc _ _ _
    rw [mul_apply, this]; rfl)
  (fun r f g => by
    ext x
    have : mulMap (lin f) (lin (r • g)) = r • mulMap (lin f) (lin g) := by
      ext a b; exact mul_smul_comm _ _ _
    rw [mul_apply, this]; rfl)

/-- Composition with an algebra map is a ring map. -/
def postcomp (φ : A →ₐ[k] B) : Convolution k C A →ₐ[k] Convolution k C B where
  toFun f := of (φ.toLinearMap ∘ₗ lin f)
  map_zero' := by ext x; exact map_zero φ
  map_add' f g := by ext x; exact map_add φ _ _
  map_one' := by ext x; exact φ.commutes _
  map_mul' f g := by
    ext x
    have : mulMap (φ.toLinearMap ∘ₗ lin f) (φ.toLinearMap ∘ₗ lin g) =
        φ.toLinearMap ∘ₗ mulMap (lin f) (lin g) := by
      ext a b; exact (map_mul φ _ _).symm
    exact (LinearMap.congr_fun this (Coalgebra.comul x)).symm
  commutes' r := by
    ext x
    rw [Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one]
    change φ (r • algebraMap k A _) = r • algebraMap k B _
    rw [map_smul, φ.commutes]

@[simp] theorem postcomp_apply (φ : A →ₐ[k] B) (f : Convolution k C A) (x : C) :
    postcomp φ f x = φ (f x) := rfl

/-- Products of maps with values in a subalgebra have values in it. -/
theorem mul_mem (S : Subalgebra k A) {f g : Convolution k C A} (hf : ∀ x, f x ∈ S)
    (hg : ∀ x, g x ∈ S) (x : C) : (f * g) x ∈ S := by
  rw [mul_apply_eq f g (Coalgebra.Repr.arbitrary k x)]
  exact S.sum_mem fun i _ => S.mul_mem (hf _) (hg _)

theorem pow_mem (S : Subalgebra k A) {f : Convolution k C A} (hf : ∀ x, f x ∈ S) (n : ℕ) (x : C) :
    (f ^ n) x ∈ S := by
  induction n generalizing x with
  | zero => rw [pow_zero, one_apply]; exact S.algebraMap_mem _
  | succ n ih => rw [pow_succ]; exact mul_mem S ih hf x


/-- An exhaustive increasing filtration of a coalgebra, compatible with the comultiplication. -/
structure IsCoalgebraFiltration (F : ℕ → Submodule k C) : Prop where
  mono : Monotone F
  exhaustive : ∀ x, ∃ n, x ∈ F n
  comul_mem : ∀ n, ∀ x ∈ F n, Coalgebra.comul (R := k) x ∈ tensorDegree F n

section Order

variable (hF : IsCoalgebraFiltration F)
include hF

theorem eq_of_vanish {f g : Convolution k C A} (h : ∀ m, f - g ∈ vanish F m) : f = g := by
  ext x
  obtain ⟨n, hn⟩ := hF.exhaustive x
  exact sub_eq_zero.1 (h (n + 1) n (Nat.lt_succ_self n) x hn)

theorem mul_mem_vanish {m n : ℕ} {f g : Convolution k C A} (hf : f ∈ vanish F m)
    (hg : g ∈ vanish F n) : f * g ∈ vanish F (m + n) := by
  intro r hr x hx
  have : tensorDegree F r ≤ LinearMap.ker (mulMap (lin f) (lin g)) := by
    refine tensorDegree_le fun i j hij a ha b hb => ?_
    rw [LinearMap.mem_ker, mulMap_tmul, lin_apply, lin_apply]
    rcases lt_or_ge i m with h | h
    · rw [hf i h a ha, zero_mul]
    · rw [hg j (by omega) b hb, mul_zero]
  exact this (hF.comul_mem r x hx)

theorem mul_mem_vanish_left {m : ℕ} {f : Convolution k C A} (hf : f ∈ vanish F m)
    (g : Convolution k C A) : f * g ∈ vanish F m :=
  mul_mem_vanish hF hf (vanish_zero g)

theorem mul_mem_vanish_right {m : ℕ} {f : Convolution k C A} (hf : f ∈ vanish F m)
    (g : Convolution k C A) : g * f ∈ vanish F m := by
  simpa using mul_mem_vanish hF (vanish_zero g) hf

theorem pow_mem_vanish {f : Convolution k C A} (hf : f ∈ vanish F 1) (n : ℕ) :
    f ^ n ∈ vanish F n := by
  induction n with
  | zero => exact vanish_zero _
  | succ n ih => rw [pow_succ]; exact mul_mem_vanish hF ih hf

theorem pow_sub_pow_mem_vanish {m : ℕ} {f g : Convolution k C A} (h : f - g ∈ vanish F m) (n : ℕ) :
    f ^ n - g ^ n ∈ vanish F m := by
  induction n with
  | zero => simp
  | succ n ih =>
    have : f ^ (n + 1) - g ^ (n + 1) = (f ^ n - g ^ n) * f + g ^ n * (f - g) := by
      rw [pow_succ, pow_succ, sub_mul, mul_sub]; abel
    rw [this]
    exact add_mem (mul_mem_vanish_left hF ih _) (mul_mem_vanish_right hF h _)

/-- The sum `∑ t n` of maps with `t n` vanishing on `F i` for `i < n`. -/
noncomputable def series (t : ℕ → Convolution k C A) (ht : ∀ n, t n ∈ vanish F n) :
    Convolution k C A := (exists_series hF.exhaustive t ht).choose

theorem series_apply (t : ℕ → Convolution k C A) (ht : ∀ n, t n ∈ vanish F n) (x : C) (N : ℕ)
    (h : ∀ n, N ≤ n → t n x = 0) : series hF t ht x = ∑ n ∈ Finset.range N, t n x :=
  (exists_series hF.exhaustive t ht).choose_spec x N h

/-- After composition with any linear map `φ`, the sum agrees to order `m` with its partial sums,
as soon as the terms `t n ∘ φ` vanish to order `n - 1`. -/
theorem series_comp_sub_mem {D : Type*} [AddCommGroup D] [Module k D] {G : ℕ → Submodule k D}
    (t : ℕ → Convolution k C A) (ht : ∀ n, t n ∈ vanish F n) (φ : D →ₗ[k] C) {r m N : ℕ}
    (hφ : ∀ n, (of (lin (t n) ∘ₗ φ) : Convolution k D A) ∈ vanish G (n - r)) (hN : m + r ≤ N) :
    (of (lin (series hF t ht) ∘ₗ φ) : Convolution k D A) -
      ∑ n ∈ Finset.range N, of (lin (t n) ∘ₗ φ) ∈ vanish G m := by
  intro i hi x hx
  rw [sub_apply, sum_apply, sub_eq_zero]
  exact series_apply hF t ht (φ x) N fun n hn => hφ n i (by omega) x hx

theorem series_sub_mem (t : ℕ → Convolution k C A) (ht : ∀ n, t n ∈ vanish F n) {m N : ℕ}
    (hN : m ≤ N) : series hF t ht - ∑ n ∈ Finset.range N, t n ∈ vanish F m :=
  series_comp_sub_mem hF t ht LinearMap.id (r := 0) (by simpa using ht) (by simpa using hN)

end Order

end Convolution

open Finset TensorProduct

namespace Convolution

open TruncExpLog

variable {k C A : Type*} [CommRing k] [Algebra ℚ k] [AddCommGroup C] [Module k C] [Coalgebra k C]
  [Ring A] [Algebra k A] {F : ℕ → Submodule k C}

section
variable (hF : IsCoalgebraFiltration F)
include hF

omit [Algebra ℚ k] in
/-- The square partial sums and the triangular partial sums of a product agree to order `M`. -/
theorem sum_mul_sum_sub_mem (c e : ℕ → Convolution k C A) (hc : ∀ n, c n ∈ vanish F n)
    (he : ∀ n, e n ∈ vanish F n) (M : ℕ) :
    (∑ n ∈ range M, ∑ p ∈ antidiagonal n, c p.1 * e p.2) -
      (∑ i ∈ range M, c i) * (∑ j ∈ range (M + 1), e j) ∈ vanish F M := by
  have h1 : ∑ n ∈ range M, ∑ p ∈ antidiagonal n, c p.1 * e p.2 =
      ∑ p ∈ (range M ×ˢ range (M + 1)).filter (fun p => p.1 + p.2 < M), c p.1 * e p.2 := by
    rw [← sum_fiberwise_of_maps_to (t := range M) (g := fun p : ℕ × ℕ => p.1 + p.2)
      (fun p hp => mem_range.2 (mem_filter.1 hp).2)]
    refine sum_congr rfl fun n hn => sum_congr ?_ fun _ _ => rfl
    have := mem_range.1 hn
    ext p
    simp only [mem_antidiagonal, mem_filter, mem_product, mem_range]
    omega
  rw [h1, sum_mul_sum, ← sum_product', ← sum_filter_add_sum_filter_not
    (range M ×ˢ range (M + 1)) (fun p => p.1 + p.2 < M), sub_add_cancel_left]
  refine neg_mem (sum_mem fun p hp => ?_)
  exact vanish_anti (not_lt.1 (mem_filter.1 hp).2) (mul_mem_vanish hF (hc _) (he _))

omit [Algebra ℚ k] in
/-- `ad ^ j m` vanishes to order `j`. -/
theorem tad_pow_mem {s y : Convolution k C A} (hs : s ∈ vanish F 1) (hy : y ∈ vanish F 1)
    (m : Convolution k C A) (j : ℕ) : (tad (k := k) s y ^ j) m ∈ vanish F j := by
  induction j with
  | zero => exact vanish_zero _
  | succ j ih =>
    rw [pow_succ', Module.End.mul_apply, tad_apply]
    exact sub_mem (add_comm j 1 ▸ mul_mem_vanish hF hs ih) (mul_mem_vanish hF ih hy)

/-- The derivative of the exponential, to order `M`. -/
theorem twisted_expSum_sub_mem (σ : Convolution k C A →+* Convolution k C A)
    (d : Convolution k C A →ₗ[k] Convolution k C A) (h1 : d 1 = 0)
    (hd : ∀ a b, d (a * b) = d a * b + σ a * d b) {y : Convolution k C A}
    (hy : y ∈ vanish F 1) (hs : σ y ∈ vanish F 1) (M : ℕ) :
    d (expSum k (M + 1) y) - tadSum k M (σ y) y (d y) * expSum k (M + 1) y ∈ vanish F M := by
  rw [twisted_expSum σ d h1 hd]
  exact sum_mul_sum_sub_mem hF
    (fun j => q k (1 / (j + 1).factorial) • (tad (k := k) (σ y) y ^ j) (d y))
    (fun n => q k (1 / n.factorial) • y ^ n)
    (fun n => Submodule.smul_mem _ _ (tad_pow_mem hF hs hy _ n))
    (fun n => Submodule.smul_mem _ _ (pow_mem_vanish hF hy n)) M

omit [Algebra ℚ k] in
/-- A twisted derivation lowers the order of vanishing of a power by at most one. -/
theorem twisted_pow_mem (σ : Convolution k C A →+* Convolution k C A)
    (d : Convolution k C A →ₗ[k] Convolution k C A) 
    (hd : ∀ a b, d (a * b) = d a * b + σ a * d b) {y : Convolution k C A}
    (hy : y ∈ vanish F 1) (hs : σ y ∈ vanish F 1) (n : ℕ) : d (y ^ n) ∈ vanish F (n - 1) := by
  induction n with
  | zero => exact vanish_zero _
  | succ n ih =>
    rw [pow_succ, hd, map_pow σ]
    have h := mul_mem_vanish hF ih hy
    refine add_mem ?_ (mul_mem_vanish_left hF (by simpa using pow_mem_vanish hF hs n) _)
    exact vanish_anti (by omega) h

omit [Algebra ℚ k] in
theorem tad_pow_sub_mem {s y m s' y' m' : Convolution k C A} {M : ℕ}
    (hs : s - s' ∈ vanish F M) (hy : y - y' ∈ vanish F M) (hm : m - m' ∈ vanish F M) (j : ℕ) :
    (tad (k := k) s y ^ j) m - (tad (k := k) s' y' ^ j) m' ∈ vanish F M := by
  induction j with
  | zero => exact hm
  | succ j ih =>
    rw [pow_succ', pow_succ', Module.End.mul_apply, Module.End.mul_apply, tad_apply, tad_apply]
    set a := (tad (k := k) s y ^ j) m
    set b := (tad (k := k) s' y' ^ j) m'
    have : s * a - a * y - (s' * b - b * y') =
        (s - s') * a + s' * (a - b) - ((a - b) * y + b * (y - y')) := by noncomm_ring
    rw [this]
    exact sub_mem (add_mem (mul_mem_vanish_left hF hs _) (mul_mem_vanish_right hF ih _))
      (add_mem (mul_mem_vanish_left hF ih _) (mul_mem_vanish_right hF hy _))

theorem tadSum_sub_mem {s y m s' y' m' : Convolution k C A} {M : ℕ}
    (hs : s - s' ∈ vanish F M) (hy : y - y' ∈ vanish F M) (hm : m - m' ∈ vanish F M) (N : ℕ) :
    tadSum k N s y m - tadSum k N s' y' m' ∈ vanish F M := by
  rw [tadSum, tadSum, ← sum_sub_distrib]
  refine sum_mem fun j _ => ?_
  rw [← smul_sub]
  exact Submodule.smul_mem _ _ (tad_pow_sub_mem hF hs hy hm j)

theorem expSum_sub_mem {y y' : Convolution k C A} {M : ℕ} (hy : y - y' ∈ vanish F M) (N : ℕ) :
    expSum k N y - expSum k N y' ∈ vanish F M := by
  rw [expSum, expSum, ← sum_sub_distrib]
  refine sum_mem fun j _ => ?_
  rw [← smul_sub]
  exact Submodule.smul_mem _ _ (pow_sub_pow_mem_vanish hF hy j)

/-- The convolution exponential of a map that vanishes on `F 0`. -/
noncomputable def exp (y : Convolution k C A) (hy : y ∈ vanish F 1) : Convolution k C A :=
  series hF (fun n => q k (1 / n.factorial) • y ^ n)
    fun n => Submodule.smul_mem _ _ (pow_mem_vanish hF hy n)

/-- The convolution logarithm of `1 + y`, for a map `y` that vanishes on `F 0`. -/
noncomputable def log (y : Convolution k C A) (hy : y ∈ vanish F 1) : Convolution k C A :=
  series hF (fun n => q k ((-1) ^ n / (n + 1)) • y ^ (n + 1))
    fun n => Submodule.smul_mem _ _ (vanish_anti (Nat.le_succ n) (pow_mem_vanish hF hy _))

variable (k) in
omit hF [Coalgebra k C] in
/-- The first `M` terms of `log (1 + y)`. -/
noncomputable def _root_.TruncExpLog.logSum {R : Type*} [Ring R] [Algebra k R] (M : ℕ) (y : R) : R :=
  ∑ n ∈ range M, q k ((-1) ^ n / (n + 1)) • y ^ (n + 1)

theorem exp_sub_mem {y : Convolution k C A} (hy : y ∈ vanish F 1) {m N : ℕ} (h : m ≤ N) :
    exp hF y hy - expSum k N y ∈ vanish F m := series_sub_mem hF _ _ h

theorem log_sub_mem {y : Convolution k C A} (hy : y ∈ vanish F 1) (N : ℕ) :
    log hF y hy - logSum k N y ∈ vanish F (N + 1) := by
  have := series_sub_mem hF (fun n => q k ((-1) ^ n / (n + 1)) • y ^ (n + 1))
    (fun n => Submodule.smul_mem _ _ (vanish_anti (Nat.le_succ n) (pow_mem_vanish hF hy _)))
    (le_refl (N + 1))
  rw [sum_range_succ, ← sub_sub] at this
  have h2 := add_mem this (Submodule.smul_mem _ (q k ((-1) ^ N / (N + 1))) (pow_mem_vanish hF hy (N + 1)))
  rwa [sub_add_cancel] at h2

theorem log_mem {y : Convolution k C A} (hy : y ∈ vanish F 1) : log hF y hy ∈ vanish F 1 := by
  have := log_sub_mem hF hy 0
  simpa [logSum] using this

end

section Poly

open Polynomial

omit [Coalgebra k C] in
theorem aeval_map_q {R : Type*} [Ring R] [Algebra k R] (y : R) (N : ℕ) :
    aeval y ((expP N).map (q k)) = expSum k (N + 1) y ∧
      aeval y ((logP N).map (q k)) = logSum k N y := by
  constructor
  · simp [expP, expSum, Polynomial.map_sum, map_sum, Algebra.smul_def]
  · simp [logP, logSum, Polynomial.map_sum, map_sum, Algebra.smul_def]

/-- `exp (log (1 + y)) = 1 + y`, up to a multiple of `y ^ (N + 1)` commuting with `y`. -/
theorem _root_.TruncExpLog.expSum_logSum {R : Type*} [Ring R] [Algebra k R] (y : R) (N : ℕ) :
    ∃ c : k[X], expSum k (N + 1) (logSum k N y) = 1 + y + y ^ (N + 1) * aeval y c := by
  obtain ⟨c, hc⟩ := exp_log N
  refine ⟨c.map (q k), ?_⟩
  have h := congrArg (fun p => aeval y (p.map (q k))) (sub_eq_iff_eq_add'.1 hc)
  simp only [Polynomial.map_comp, aeval_comp, Polynomial.map_add, Polynomial.map_mul,
    Polynomial.map_pow, Polynomial.map_X, Polynomial.map_one, map_add, map_mul, map_pow, aeval_X,
    map_one] at h
  rw [(aeval_map_q y N).2, (aeval_map_q _ N).1] at h
  exact h

end Poly

/-- The exponential inverts the logarithm. -/
theorem exp_log (hF : IsCoalgebraFiltration F) {y : Convolution k C A} (hy : y ∈ vanish F 1) :
    exp hF (log hF y hy) (log_mem hF hy) = 1 + y := by
  refine eq_of_vanish hF fun m => ?_
  obtain ⟨c, hc⟩ := expSum_logSum (k := k) y m
  have h1 := exp_sub_mem hF (log_mem hF hy) (Nat.le_succ m)
  have h2 := expSum_sub_mem hF (vanish_anti (Nat.le_succ m) (log_sub_mem hF hy m)) (m + 1)
  have h3 := vanish_anti (Nat.le_succ m) (mul_mem_vanish_left hF (pow_mem_vanish hF hy (m + 1))
    (Polynomial.aeval y c))
  have := add_mem (add_mem h1 h2) h3
  rw [hc] at this
  convert this using 1
  abel

end Convolution

open Finset TensorProduct

namespace Convolution

open TruncExpLog TruncLog

variable {k C A B : Type*} [CommRing k] [Algebra ℚ k] [AddCommGroup C] [Module k C] [Coalgebra k C]
  [Ring A] [Algebra k A] [Ring B] [Algebra k B] {F : ℕ → Submodule k C}

omit [Coalgebra k C] in
theorem _root_.TruncExpLog.logSum_eq_truncLog {R : Type*} [Ring R] [Algebra k R] (N : ℕ) (y : R) :
    logSum k N y = q k (1 / N.factorial) • truncLog N.factorial N y := by
  rw [logSum, truncLog, smul_sum]
  refine sum_congr rfl fun n hn => ?_
  have hn := mem_range.1 hn
  obtain ⟨c, hc⟩ := Nat.dvd_factorial (Nat.succ_pos n) hn
  have e : N.factorial / (n + 1) = c := by
    rw [hc]; exact Nat.mul_div_cancel_left _ (Nat.succ_pos n)
  rw [e, ← Int.cast_smul_eq_zsmul k, smul_smul, ← map_intCast (q k), ← map_mul]
  congr 2
  have hN := Nat.cast_ne_zero (R := ℚ).2 (Nat.factorial_ne_zero N)
  have : (N.factorial : ℚ) = (n + 1) * c := by rw [hc]; push_cast; ring
  rw [this] at hN ⊢
  have h1 := left_ne_zero_of_mul hN
  have h2 := right_ne_zero_of_mul hN
  push_cast
  field_simp

/-- The logarithm turns products of commuting maps into sums. -/
theorem log_mul (hF : IsCoalgebraFiltration F) {a b c : Convolution k C A} (ha : a ∈ vanish F 1)
    (hb : b ∈ vanish F 1) (hc : c ∈ vanish F 1) (hab : Commute a b) (h : 1 + c = (1 + a) * (1 + b)) :
    log hF c hc = log hF a ha + log hF b hb := by
  have h : c = a + b + a * b := by
    have : c = (1 + a) * (1 + b) - 1 := by rw [← h]; abel
    rw [this]; noncomm_ring
  subst h
  refine eq_of_vanish hF fun N => ?_
  have h1 := sub_mem (log_sub_mem hF hc N)
    (add_mem (log_sub_mem hF ha N) (log_sub_mem hF hb N))
  have h2 : logSum k N (a + b + a * b) - (logSum k N a + logSum k N b) ∈ vanish F (N + 1) := by
    intro n hn x hx
    rw [logSum_eq_truncLog, logSum_eq_truncLog, logSum_eq_truncLog, ← smul_add, ← smul_sub,
      smul_apply, sub_apply, add_apply]
    have := map_truncLog_mul (evalHom (A := A) x).toAddMonoidHom (D := N.factorial) (M := N)
      (fun j h1 h2 => Nat.dvd_factorial h1 h2) hab
      (fun i j hij => mul_mem_vanish hF (pow_mem_vanish hF ha i) (pow_mem_vanish hF hb j) n
        (by omega) x hx)
    simp only [LinearMap.toAddMonoidHom_coe, evalHom_apply] at this
    rw [this, sub_self, smul_zero]
  refine vanish_anti (Nat.le_succ N) ?_
  convert add_mem h1 h2 using 1
  abel

omit [Algebra ℚ k] in
theorem postcomp_mem (φ : A →ₐ[k] B) {y : Convolution k C A} {m : ℕ} (hy : y ∈ vanish F m) :
    postcomp φ y ∈ vanish F m := fun n hn x hx => by rw [postcomp_apply, hy n hn x hx, map_zero]

theorem postcomp_log (hF : IsCoalgebraFiltration F) (φ : A →ₐ[k] B) {y : Convolution k C A}
    (hy : y ∈ vanish F 1) : postcomp φ (log hF y hy) = log hF (postcomp φ y) (postcomp_mem φ hy) := by
  refine eq_of_vanish hF fun N => vanish_anti (Nat.le_succ N) ?_
  have h1 := postcomp_mem φ (log_sub_mem hF hy N)
  have h2 := log_sub_mem hF (postcomp_mem φ hy) N
  have e : postcomp φ (logSum k N y) = logSum k N (postcomp φ y) := by simp [logSum, map_sum]
  rw [map_sub, e] at h1
  convert sub_mem h1 h2 using 1
  abel

theorem postcomp_exp (hF : IsCoalgebraFiltration F) (φ : A →ₐ[k] B) {y : Convolution k C A}
    (hy : y ∈ vanish F 1) : postcomp φ (exp hF y hy) = exp hF (postcomp φ y) (postcomp_mem φ hy) := by
  refine eq_of_vanish hF fun N => ?_
  have h1 := postcomp_mem φ (exp_sub_mem hF hy (le_refl N))
  have h2 := exp_sub_mem hF (postcomp_mem φ hy) (le_refl N)
  have e : postcomp φ (expSum k N y) = expSum k N (postcomp φ y) := by simp [expSum, map_sum]
  rw [map_sub, e] at h1
  convert sub_mem h1 h2 using 1
  abel

end Convolution
