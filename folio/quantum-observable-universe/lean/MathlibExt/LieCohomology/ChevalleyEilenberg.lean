import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.LinearAlgebra.Alternating.Curry
import Mathlib.Data.Fin.Tuple.Basic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Chevalley–Eilenberg differential

Let `L` be a Lie algebra over a commutative ring `R` and `M` a Lie module. An `n`-cochain is an
alternating map `Lⁿ → M`. No assumption is made on `R`: in particular nothing is divided by `2`
or by `n!`.

* `LieCohomology.lieDer x`: the Lie derivative `θ_x` on cochains.
* `LieCohomology.d n`: the differential, from `n`-cochains to `(n+1)`-cochains. It is built by
  recursion from Cartan's formula `ι_x ∘ d + d ∘ ι_x = θ_x` (`curryLeft_d_succ`).
* `LieCohomology.d_apply`: the usual formula,
  `(d f)(v₀, …, vₙ) = ∑ᵢ (-1)ⁱ [vᵢ, f(…, v̂ᵢ, …)] - ∑ᵢ (-1)ⁱ ∑_{j > i} f(…, v̂ᵢ, …, [vᵢ, vⱼ], …)`,
  where the bracket stands in the place of `vⱼ`.
* `LieCohomology.d_d`: `d ∘ d = 0`.
* `LieCohomology.map_d`: `d` is natural in the pair `(L, M)`.

Reference: C. Chevalley and S. Eilenberg, *Cohomology theory of Lie groups and Lie algebras*,
Trans. AMS 63 (1948), 85–124.
-/

set_option autoImplicit false

namespace LieCohomology

open Function

/-! ## Alternating maps, one variable at a time -/

section Curry

variable {R L M : Type*} [CommRing R] [AddCommGroup L] [Module R L] [AddCommGroup M] [Module R M]
variable {n : ℕ}

theorem ext_curryLeft {f g : L [⋀^Fin (n + 1)]→ₗ[R] M}
    (h : ∀ x, f.curryLeft x = g.curryLeft x) : f = g := by
  ext v
  have := DFunLike.congr_fun (h (v 0)) (Fin.tail v)
  simp only [AlternatingMap.curryLeft_apply_apply] at this
  have e : (Fin.cons (v 0) (Fin.tail v) : Fin (n + 1) → L) = v := Fin.cons_self_tail v
  exact (congrArg f e).symm.trans (this.trans (congrArg g e))

theorem curryLeft_apply_cons (f : L [⋀^Fin (n + 1)]→ₗ[R] M) (x : L) (v : Fin n → L) :
    f.curryLeft x v = f (Fin.cons x v) := rfl

/-- A linear family `φ` of `n`-cochains with `φ x (x, …) = 0` is an `(n+1)`-cochain. -/
def uncurryLeft (φ : L →ₗ[R] L [⋀^Fin n]→ₗ[R] M)
    (h : ∀ (x : L) (v : Fin n → L) (i : Fin n), v i = x → φ x v = 0) :
    L [⋀^Fin (n + 1)]→ₗ[R] M :=
  { LinearMap.uncurryLeft
      ((AlternatingMap.toMultilinearMapLM (R := R) (S := R)).comp φ) with
    map_eq_zero_of_eq' := by
      intro v i j hv hij
      change φ (v 0) (Fin.tail v) = 0
      induction i using Fin.cases with
      | zero =>
        induction j using Fin.cases with
        | zero => exact absurd rfl hij
        | succ j => exact h _ _ j hv.symm
      | succ i =>
        induction j using Fin.cases with
        | zero => exact h _ _ i hv
        | succ j =>
          exact (φ (v 0)).map_eq_zero_of_eq _ hv fun e => hij (congrArg Fin.succ e) }

@[simp]
theorem curryLeft_uncurryLeft (φ : L →ₗ[R] L [⋀^Fin n]→ₗ[R] M)
    (h : ∀ (x : L) (v : Fin n → L) (i : Fin n), v i = x → φ x v = 0) (x : L) :
    (uncurryLeft φ h).curryLeft x = φ x := by
  ext v
  change φ ((Fin.cons x v : Fin (n + 1) → L) 0) (Fin.tail (Fin.cons x v : Fin (n + 1) → L)) = _
  rw [Fin.cons_zero, Fin.tail_cons]

/-- If `φ x` vanishes as soon as its first argument is `x`, it vanishes as soon as any is. -/
theorem apply_eq_zero_of_curryLeft {φ : L →ₗ[R] L [⋀^Fin (n + 1)]→ₗ[R] M}
    (h : ∀ x, (φ x).curryLeft x = 0) (x : L) (v : Fin (n + 1) → L) (i : Fin (n + 1))
    (hi : v i = x) : φ x v = 0 := by
  have key : ∀ w : Fin (n + 1) → L, w 0 = x → φ x w = 0 := by
    intro w hw
    have := DFunLike.congr_fun (h x) (Fin.tail w)
    rw [curryLeft_apply_cons, ← hw, Fin.cons_self_tail, hw] at this
    exact this
  rcases eq_or_ne i 0 with rfl | h0
  · exact key v hi
  · have := (φ x).map_swap v h0
    rw [key _ (by simp [hi])] at this
    exact neg_eq_zero.mp this.symm

/-- `f ↦ ∑ᵢ f(v₁, …, T vᵢ, …, vₙ)`, for an endomorphism `T`. -/
def sumUpdate (T : L →ₗ[R] L) (f : L [⋀^Fin n]→ₗ[R] M) : L [⋀^Fin n]→ₗ[R] M :=
  { ∑ i, f.toMultilinearMap.compLinearMap (Function.update (fun _ => LinearMap.id) i T) with
    map_eq_zero_of_eq' := by
      intro v i j hv hij
      have e : ∀ k, (fun l => (Function.update (fun _ => LinearMap.id) k T :
          Fin n → L →ₗ[R] L) l (v l)) = Function.update v k (T (v k)) := by
        intro k; ext l
        rcases eq_or_ne l k with rfl | h <;> simp [*]
      simp only [MultilinearMap.toFun_eq_coe, MultilinearMap.sum_apply,
        MultilinearMap.compLinearMap_apply, e, AlternatingMap.coe_multilinearMap]
      rw [Fintype.sum_eq_add i j hij]
      · have := f.map_swap (Function.update v i (T (v i))) hij
        have e2 : Function.update v i (T (v i)) ∘ Equiv.swap i j =
            Function.update v j (T (v j)) := by
          ext l
          rcases eq_or_ne l i with rfl | hi
          · simp [hij, hij.symm, hv]
          · rcases eq_or_ne l j with rfl | hj
            · rw [Function.comp_apply, Equiv.swap_apply_right]; simp [hv]
            · simp [Equiv.swap_apply_of_ne_of_ne hi hj, hi, hj]
        rw [e2] at this
        rw [this, add_neg_cancel]
      · rintro k ⟨hi, hj⟩
        exact f.map_eq_zero_of_eq _ (by simp [hi.symm, hj.symm, hv]) hij }

theorem sumUpdate_apply (T : L →ₗ[R] L) (f : L [⋀^Fin n]→ₗ[R] M) (v : Fin n → L) :
    sumUpdate T f v = ∑ i, f (Function.update v i (T (v i))) := by
  change (∑ i, f.toMultilinearMap.compLinearMap
    (Function.update (fun _ => LinearMap.id) i T)) v = _
  rw [MultilinearMap.sum_apply]
  refine Finset.sum_congr rfl fun k _ => ?_
  refine congrArg f ?_
  ext l
  rcases eq_or_ne l k with rfl | h <;> simp [*]

theorem curryLeft_sumUpdate (T : L →ₗ[R] L) (f : L [⋀^Fin (n + 1)]→ₗ[R] M) (x : L) :
    (sumUpdate T f).curryLeft x = f.curryLeft (T x) + sumUpdate T (f.curryLeft x) := by
  ext v
  rw [curryLeft_apply_cons, sumUpdate_apply, Fin.sum_univ_succ, AlternatingMap.add_apply,
    sumUpdate_apply]
  simp only [Fin.cons_zero, Fin.cons_succ, Fin.update_cons_zero, ← Fin.cons_update,
    curryLeft_apply_cons]

end Curry

variable {R L M : Type*} [CommRing R] [LieRing L] [LieAlgebra R L]
variable [AddCommGroup M] [Module R M] [LieRingModule L M] [LieModule R L M]
variable {n : ℕ}

/-! ## The Lie derivative -/

/-- The Lie derivative `(θ_x f)(v) = [x, f(v)] - ∑ᵢ f(v₁, …, [x, vᵢ], …, vₙ)`. -/
def lieDer (n : ℕ) : L →ₗ[R] (L [⋀^Fin n]→ₗ[R] M) →ₗ[R] L [⋀^Fin n]→ₗ[R] M :=
  LinearMap.mk₂ R
    (fun x f => (LieModule.toEnd R L M x).compAlternatingMap f - sumUpdate (LieAlgebra.ad R L x) f)
    (by intro x y f; ext v; simp [sumUpdate_apply, Finset.sum_add_distrib]; abel)
    (by intro c x f; ext v; simp [sumUpdate_apply, Finset.smul_sum, smul_sub])
    (by intro x f g; ext v; simp [sumUpdate_apply, Finset.sum_add_distrib]; abel)
    (by intro c x f; ext v; simp [sumUpdate_apply, Finset.smul_sum, smul_sub])

theorem lieDer_apply (x : L) (f : L [⋀^Fin n]→ₗ[R] M) (v : Fin n → L) :
    lieDer n x f v = ⁅x, f v⁆ - ∑ i, f (Function.update v i ⁅x, v i⁆) := by
  change ⁅x, f v⁆ - sumUpdate (LieAlgebra.ad R L x) f v = _
  rw [sumUpdate_apply]; rfl

/-- `ι_y θ_x = θ_x ι_y - ι_{[x, y]}`. -/
theorem curryLeft_lieDer (x y : L) (f : L [⋀^Fin (n + 1)]→ₗ[R] M) :
    (lieDer (n + 1) x f).curryLeft y = lieDer n x (f.curryLeft y) - f.curryLeft ⁅x, y⁆ := by
  change (LieModule.toEnd R L M x).compAlternatingMap (f.curryLeft y) -
    (sumUpdate (LieAlgebra.ad R L x) f).curryLeft y = _
  rw [curryLeft_sumUpdate, sub_add_eq_sub_sub_swap]
  rfl

/-- `θ` is a representation of `L` on cochains. -/
theorem lieDer_lie (x y : L) (f : L [⋀^Fin n]→ₗ[R] M) :
    lieDer n ⁅x, y⁆ f = lieDer n x (lieDer n y f) - lieDer n y (lieDer n x f) := by
  induction n with
  | zero => ext v; simp [lieDer_apply]
  | succ n ih =>
    refine ext_curryLeft fun z => ?_
    have e : f.curryLeft ⁅⁅x, y⁆, z⁆ =
        f.curryLeft ⁅x, ⁅y, z⁆⁆ - f.curryLeft ⁅y, ⁅x, z⁆⁆ := by
      rw [← map_sub, lie_lie]
    change _ = (lieDer (n + 1) x (lieDer (n + 1) y f)).curryLeft z -
      (lieDer (n + 1) y (lieDer (n + 1) x f)).curryLeft z
    simp only [curryLeft_lieDer, map_sub, ih, e]
    abel

/-! ## The differential -/

/-- The part of Cartan's formula needed to build the next differential: if `f` vanishes as soon as
one of its arguments is `x`, then `ι_x (D f) = θ_x f`. -/
def IsCartan (D : (L [⋀^Fin n]→ₗ[R] M) →ₗ[R] L [⋀^Fin (n + 1)]→ₗ[R] M) : Prop :=
  ∀ (x : L) (f : L [⋀^Fin n]→ₗ[R] M), (∀ (v : Fin n → L) (i : Fin n), v i = x → f v = 0) →
    (D f).curryLeft x = lieDer n x f

/-- The linear family `x ↦ θ_x f - D (ι_x f)`. -/
def stepFamily (D : (L [⋀^Fin n]→ₗ[R] M) →ₗ[R] L [⋀^Fin (n + 1)]→ₗ[R] M)
    (f : L [⋀^Fin (n + 1)]→ₗ[R] M) : L →ₗ[R] L [⋀^Fin (n + 1)]→ₗ[R] M :=
  (lieDer (n + 1)).flip f - D.comp f.curryLeft

theorem stepFamily_apply (D : (L [⋀^Fin n]→ₗ[R] M) →ₗ[R] L [⋀^Fin (n + 1)]→ₗ[R] M)
    (f : L [⋀^Fin (n + 1)]→ₗ[R] M) (x : L) :
    stepFamily D f x = lieDer (n + 1) x f - D (f.curryLeft x) := rfl

theorem stepFamily_alternating
    {D : (L [⋀^Fin n]→ₗ[R] M) →ₗ[R] L [⋀^Fin (n + 1)]→ₗ[R] M} (hD : IsCartan D)
    (f : L [⋀^Fin (n + 1)]→ₗ[R] M) (x : L) (v : Fin (n + 1) → L) (i : Fin (n + 1))
    (hi : v i = x) : stepFamily D f x v = 0 := by
  refine apply_eq_zero_of_curryLeft (fun y => ?_) x v i hi
  have h0 : ∀ (v : Fin n → L) (i : Fin n), v i = y → f.curryLeft y v = 0 := fun v i hv =>
    f.map_eq_zero_of_eq (Fin.cons y v) (i := 0) (j := i.succ) (by simp [hv])
      (Fin.succ_ne_zero i).symm
  change (lieDer (n + 1) y f).curryLeft y - (D (f.curryLeft y)).curryLeft y = 0
  rw [hD y _ h0, curryLeft_lieDer, lie_self, map_zero, sub_zero, sub_self]

/-- The step of the recursion. -/
def dStep (D : (L [⋀^Fin n]→ₗ[R] M) →ₗ[R] L [⋀^Fin (n + 1)]→ₗ[R] M) (hD : IsCartan D) :
    (L [⋀^Fin (n + 1)]→ₗ[R] M) →ₗ[R] L [⋀^Fin (n + 2)]→ₗ[R] M where
  toFun f := uncurryLeft (stepFamily D f) (stepFamily_alternating hD f)
  map_add' f g := ext_curryLeft fun x => by
    rw [AlternatingMap.curryLeft_add, LinearMap.add_apply]
    simp only [curryLeft_uncurryLeft, stepFamily_apply, AlternatingMap.curryLeft_add,
      LinearMap.add_apply, map_add]
    abel
  map_smul' c f := ext_curryLeft fun x => by
    rw [RingHom.id_apply, AlternatingMap.curryLeft_smul, LinearMap.smul_apply]
    simp only [curryLeft_uncurryLeft, stepFamily_apply, AlternatingMap.curryLeft_smul,
      LinearMap.smul_apply, map_smul, smul_sub]

theorem curryLeft_dStep {D : (L [⋀^Fin n]→ₗ[R] M) →ₗ[R] L [⋀^Fin (n + 1)]→ₗ[R] M}
    (hD : IsCartan D) (f : L [⋀^Fin (n + 1)]→ₗ[R] M) (x : L) :
    (dStep D hD f).curryLeft x = lieDer (n + 1) x f - D (f.curryLeft x) :=
  curryLeft_uncurryLeft _ (stepFamily_alternating hD f) x

/-- The differential in degree `0`: `(d m)(x) = [x, m]`. -/
def dZero : (L [⋀^Fin 0]→ₗ[R] M) →ₗ[R] L [⋀^Fin 1]→ₗ[R] M where
  toFun f := uncurryLeft ((lieDer 0).flip f) fun _ _ i => i.elim0
  map_add' f g := ext_curryLeft fun x => by
    rw [AlternatingMap.curryLeft_add, LinearMap.add_apply]
    simp only [curryLeft_uncurryLeft, map_add, LinearMap.add_apply]
  map_smul' c f := ext_curryLeft fun x => by
    rw [RingHom.id_apply, AlternatingMap.curryLeft_smul, LinearMap.smul_apply]
    simp only [curryLeft_uncurryLeft, map_smul, LinearMap.smul_apply]

theorem curryLeft_dZero (f : L [⋀^Fin 0]→ₗ[R] M) (x : L) :
    (dZero f).curryLeft x = lieDer 0 x f :=
  curryLeft_uncurryLeft ((lieDer 0).flip f) (fun _ _ i => i.elim0) x

/-- The recursion for the differential, carrying the part of Cartan's formula it needs. -/
def dAux : (n : ℕ) →
    {D : (L [⋀^Fin n]→ₗ[R] M) →ₗ[R] L [⋀^Fin (n + 1)]→ₗ[R] M // IsCartan D}
  | 0 => ⟨dZero, fun x f _ => curryLeft_dZero f x⟩
  | n + 1 => ⟨dStep (dAux n).1 (dAux n).2, fun x f hf => by
      have : f.curryLeft x = 0 := by
        ext v; exact hf (Fin.cons x v) 0 rfl
      rw [curryLeft_dStep, this, map_zero, sub_zero]⟩

variable (R L M) in
/-- The Chevalley–Eilenberg differential from `n`-cochains to `(n+1)`-cochains. -/
def d (n : ℕ) : (L [⋀^Fin n]→ₗ[R] M) →ₗ[R] L [⋀^Fin (n + 1)]→ₗ[R] M := (dAux n).1

theorem d_zero_eq : d R L M 0 = dZero := rfl

theorem d_succ_eq (n : ℕ) : d R L M (n + 1) = dStep (d R L M n) (dAux n).2 := rfl

/-- `ι_x d = θ_x` in degree `0`. -/
theorem curryLeft_d_zero (f : L [⋀^Fin 0]→ₗ[R] M) (x : L) :
    (d R L M 0 f).curryLeft x = lieDer 0 x f := by
  rw [d_zero_eq, curryLeft_dZero]

/-- **Cartan's formula**, `ι_x d = θ_x - d ι_x`. -/
theorem curryLeft_d_succ (f : L [⋀^Fin (n + 1)]→ₗ[R] M) (x : L) :
    (d R L M (n + 1) f).curryLeft x = lieDer (n + 1) x f - d R L M n (f.curryLeft x) := by
  rw [d_succ_eq, curryLeft_dStep]

/-- The Lie derivative commutes with the differential. -/
theorem lieDer_d (x : L) (f : L [⋀^Fin n]→ₗ[R] M) :
    lieDer (n + 1) x (d R L M n f) = d R L M n (lieDer n x f) := by
  induction n with
  | zero =>
    refine ext_curryLeft fun y => ?_
    rw [curryLeft_lieDer, curryLeft_d_zero, curryLeft_d_zero, curryLeft_d_zero, lieDer_lie]
    abel
  | succ n ih =>
    refine ext_curryLeft fun y => ?_
    rw [curryLeft_lieDer, curryLeft_d_succ, curryLeft_d_succ, curryLeft_d_succ, lieDer_lie,
      curryLeft_lieDer, map_sub, map_sub, ih]
    abel

/-- **`d ∘ d = 0`.** -/
theorem d_d (f : L [⋀^Fin n]→ₗ[R] M) : d R L M (n + 1) (d R L M n f) = 0 := by
  induction n with
  | zero =>
    refine ext_curryLeft fun x => ?_
    rw [curryLeft_d_succ, curryLeft_d_zero, lieDer_d, sub_self]; rfl
  | succ n ih =>
    refine ext_curryLeft fun x => ?_
    rw [curryLeft_d_succ, curryLeft_d_succ, lieDer_d, map_sub, ih, sub_zero, sub_self]; rfl

/-- **The usual formula for the differential.** The second sum runs over the pairs `i < j`: the
argument `vᵢ` is left out and `vⱼ` is replaced by `[vᵢ, vⱼ]`. -/
theorem d_apply (f : L [⋀^Fin n]→ₗ[R] M) (v : Fin (n + 1) → L) :
    d R L M n f v = ∑ i : Fin (n + 1), (-1 : ℤ) ^ (i : ℕ) •
      (⁅v i, f (i.removeNth v)⁆ -
        ∑ j : Fin n, if i ≤ j.castSucc then
          f (Function.update (i.removeNth v) j ⁅v i, v j.succ⁆) else 0) := by
  have hv : (Fin.cons (v 0) (Fin.tail v) : Fin (n + 1) → L) = v := Fin.cons_self_tail v
  induction n with
  | zero =>
    have : d R L M 0 f v = (d R L M 0 f).curryLeft (v 0) (Fin.tail v) :=
      (congrArg (d R L M 0 f) hv).symm
    rw [this, curryLeft_d_zero, lieDer_apply]
    simp [Fin.removeNth_zero]
  | succ n ih =>
    have : d R L M (n + 1) f v = (d R L M (n + 1) f).curryLeft (v 0) (Fin.tail v) :=
      (congrArg (d R L M (n + 1) f) hv).symm
    rw [this, curryLeft_d_succ, AlternatingMap.sub_apply, lieDer_apply,
      ih _ _ (Fin.cons_self_tail _), Fin.sum_univ_succ (n := n + 1), sub_eq_add_neg,
      ← Finset.sum_neg_distrib]
    congr 1
    · simp [Fin.removeNth_zero, Fin.tail]
    · refine Finset.sum_congr rfl fun i _ => ?_
      have hr : i.succ.removeNth v = Fin.cons (v 0) (i.removeNth (Fin.tail v)) := by
        ext j; cases j using Fin.cases <;> simp [Fin.removeNth, Fin.tail]
      rw [Fin.val_succ, pow_succ, mul_neg_one, neg_smul, Fin.sum_univ_succ, hr]
      simp only [← Fin.cons_update, curryLeft_apply_cons, Fin.castSucc_zero, Fin.castSucc_succ,
        Fin.succ_le_succ_iff, Fin.tail]
      rw [if_neg (by (try simp)), zero_add]

/-! ## Naturality -/

variable {L' M' : Type*} [LieRing L'] [LieAlgebra R L']
variable [AddCommGroup M'] [Module R M'] [LieRingModule L' M'] [LieModule R L' M']

/-- The map on cochains given by `φ : L' → L` and `ψ : M → M'`: `f ↦ ψ ∘ f ∘ φ`. -/
def map (φ : L' →ₗ[R] L) (ψ : M →ₗ[R] M') (n : ℕ) :
    (L [⋀^Fin n]→ₗ[R] M) →ₗ[R] L' [⋀^Fin n]→ₗ[R] M' where
  toFun f := ψ.compAlternatingMap (f.compLinearMap φ)
  map_add' f g := by ext v; simp
  map_smul' c f := by ext v; simp

omit [LieRingModule L M] [LieModule R L M] [LieRingModule L' M'] [LieModule R L' M'] in
@[simp]
theorem map_apply (φ : L' →ₗ[R] L) (ψ : M →ₗ[R] M') (f : L [⋀^Fin n]→ₗ[R] M) (v : Fin n → L') :
    map φ ψ n f v = ψ (f fun i => φ (v i)) := rfl

omit [LieRingModule L M] [LieModule R L M] [LieRingModule L' M'] [LieModule R L' M'] in
theorem curryLeft_map (φ : L' →ₗ[R] L) (ψ : M →ₗ[R] M') (f : L [⋀^Fin (n + 1)]→ₗ[R] M) (x : L') :
    (map φ ψ (n + 1) f).curryLeft x = map φ ψ n (f.curryLeft (φ x)) := by
  ext v
  rw [curryLeft_apply_cons, map_apply, map_apply, curryLeft_apply_cons]
  congr 2; ext i; cases i using Fin.cases <;> simp

variable (φ : L' →ₗ⁅R⁆ L) (ψ : M →ₗ[R] M') (h : ∀ (x : L') (m : M), ψ ⁅φ x, m⁆ = ⁅x, ψ m⁆)
include h

theorem lieDer_map (x : L') (f : L [⋀^Fin n]→ₗ[R] M) :
    lieDer n x (map (φ : L' →ₗ[R] L) ψ n f) = map (φ : L' →ₗ[R] L) ψ n (lieDer n (φ x) f) := by
  ext v
  simp only [lieDer_apply, map_apply, map_sub, map_sum, LieHom.coe_toLinearMap, h]
  congr 1
  refine Finset.sum_congr rfl fun i _ => ?_
  congr 2; ext j
  rcases eq_or_ne j i with rfl | hj <;> simp [*]

/-- The differential is natural in `(L, M)`. -/
theorem map_d (f : L [⋀^Fin n]→ₗ[R] M) :
    d R L' M' n (map (φ : L' →ₗ[R] L) ψ n f) = map (φ : L' →ₗ[R] L) ψ (n + 1) (d R L M n f) := by
  induction n with
  | zero =>
    refine ext_curryLeft fun x => ?_
    rw [curryLeft_d_zero, curryLeft_map, lieDer_map φ ψ h]
    exact congrArg _ (curryLeft_d_zero f (φ x)).symm
  | succ n ih =>
    refine ext_curryLeft fun x => ?_
    rw [curryLeft_d_succ, curryLeft_map, curryLeft_map, lieDer_map φ ψ h, ih, ← map_sub]
    exact congrArg _ (curryLeft_d_succ f (φ x)).symm

end LieCohomology
