import MathlibExt.LieCohomology.ChevalleyEilenberg

/-!
# The Casimir homotopy

Let `L` be a Lie algebra over a commutative ring `R` and `M` a Lie module. Let `e` and `e'` be finite
families in `L` with `∑ [x, e_a] ⊗ e'_a + e_a ⊗ [x, e'_a] = 0` for every `x` (`IsInvariantPair`). The
operator `C = ∑ e_a e'_a` on `M` (`casimirOp`) commutes with `L`, and
`(h f)(v₁, …) = ∑ e_a f(e'_a, v₁, …)` satisfies `d h + h d = C` on cochains
(`d_homotopy_add_homotopy_d`). So `C` is zero on the cohomology of `L` with values in `M`, and if
`C` is bijective the cochain complex is exact in every degree (`exists_d_eq`, `eq_zero_of_d_eq_zero`).
Nothing is divided by an integer, and `L` and `M` need not be finite.

Reference: J. H. C. Whitehead, *On the decomposition of an infinitesimal group*,
Proc. Cambridge Philos. Soc. 32 (1936), 229–237.
-/

set_option autoImplicit false

namespace LieCohomology

open Finset Function

variable {R L M : Type*} [CommRing R] [LieRing L] [LieAlgebra R L] [AddCommGroup M] [Module R M]
variable [LieRingModule L M] [LieModule R L M] {n : ℕ}

/-- `x ∈ L` acting on the values of a cochain. -/
def valAct (n : ℕ) : L →ₗ[R] (L [⋀^Fin n]→ₗ[R] M) →ₗ[R] L [⋀^Fin n]→ₗ[R] M :=
  LinearMap.mk₂ R (fun x f => (LieModule.toEnd R L M x).compAlternatingMap f)
    (fun x y f => by ext v; exact add_lie x y (f v)) (fun c x f => by ext v; exact smul_lie c x (f v))
    (fun x f g => by ext v; exact lie_add x (f v) (g v))
    (fun c x f => by ext v; exact lie_smul c x (f v))

omit [LieRingModule L M] [LieModule R L M] in
theorem curryLeft_sub' (f g : L [⋀^Fin (n + 1)]→ₗ[R] M) :
    (f - g).curryLeft = f.curryLeft - g.curryLeft := rfl

theorem valAct_apply (x : L) (f : L [⋀^Fin n]→ₗ[R] M) (v : Fin n → L) :
    valAct n x f v = ⁅x, f v⁆ := rfl

theorem curryLeft_valAct (x y : L) (f : L [⋀^Fin (n + 1)]→ₗ[R] M) :
    (valAct (n + 1) x f).curryLeft y = valAct n x (f.curryLeft y) := rfl

theorem lieDer_eq (x : L) (f : L [⋀^Fin n]→ₗ[R] M) :
    lieDer n x f = valAct n x f - sumUpdate (LieAlgebra.ad R L x) f := rfl

theorem lieDer_valAct (x y : L) (f : L [⋀^Fin n]→ₗ[R] M) :
    lieDer n y (valAct n x f) = valAct n ⁅y, x⁆ f + valAct n x (lieDer n y f) := by
  ext v
  simp only [lieDer_apply, valAct_apply, AlternatingMap.add_apply, lie_sub, lie_sum, lie_lie]
  abel

/-- The failure of the action on values to commute with the differential. -/
def comm (n : ℕ) (x : L) (g : L [⋀^Fin n]→ₗ[R] M) : L [⋀^Fin (n + 1)]→ₗ[R] M :=
  d R L M n (valAct n x g) - valAct (n + 1) x (d R L M n g)

theorem comm_neg (x : L) (g : L [⋀^Fin n]→ₗ[R] M) : comm n x (-g) = -comm n x g := by
  simp only [comm, map_neg]; abel

theorem curryLeft_comm_zero (x y : L) (g : L [⋀^Fin 0]→ₗ[R] M) :
    (comm 0 x g).curryLeft y = valAct 0 ⁅y, x⁆ g := by
  rw [comm, curryLeft_sub', LinearMap.sub_apply, curryLeft_valAct, curryLeft_d_zero,
    curryLeft_d_zero, lieDer_valAct, add_sub_cancel_right]

theorem curryLeft_comm_succ (x y : L) (g : L [⋀^Fin (n + 1)]→ₗ[R] M) :
    (comm (n + 1) x g).curryLeft y = valAct (n + 1) ⁅y, x⁆ g - comm n x (g.curryLeft y) := by
  rw [comm, curryLeft_sub', LinearMap.sub_apply, curryLeft_valAct, curryLeft_d_succ,
    curryLeft_d_succ, lieDer_valAct, curryLeft_valAct, map_sub, comm]
  abel

omit [LieRingModule L M] [LieModule R L M] in
theorem curryLeft_swap (f : L [⋀^Fin (n + 2)]→ₗ[R] M) (x y : L) :
    (f.curryLeft x).curryLeft y = -(f.curryLeft y).curryLeft x := by
  have h := AlternatingMap.curryLeft_same f (x + y)
  simp only [map_add, AlternatingMap.curryLeft_add, LinearMap.add_apply,
    AlternatingMap.curryLeft_same, zero_add, add_zero] at h
  rw [eq_neg_iff_add_eq_zero, add_comm]; exact h

variable {κ : Type*} [Fintype κ]

/-- Two families whose tensor `∑ e_a ⊗ e'_a` is killed by `L`. -/
def IsInvariantPair (R : Type*) {L κ : Type*} [CommRing R] [LieRing L] [LieAlgebra R L] [Fintype κ]
    (e e' : κ → L) : Prop :=
  ∀ x : L, ∑ a, ((⁅x, e a⁆ ⊗ₜ[R] e' a : TensorProduct R L L) + e a ⊗ₜ[R] ⁅x, e' a⁆) = 0

theorem IsInvariantPair.sum_eq {e e' : κ → L} (h : IsInvariantPair R e e') {W : Type*}
    [AddCommGroup W] [Module R W] (β : L →ₗ[R] L →ₗ[R] W) (x : L) :
    ∑ a, β ⁅x, e a⁆ (e' a) = -∑ a, β (e a) ⁅x, e' a⁆ := by
  have := congrArg (TensorProduct.lift β) (h x)
  rw [map_sum, map_zero] at this
  simp only [map_add, TensorProduct.lift.tmul, sum_add_distrib] at this
  exact eq_neg_of_add_eq_zero_left this

/-- The operator `∑ e_a e'_a` on `M`. -/
def casimirOp (R M : Type*) {L κ : Type*} [CommRing R] [LieRing L] [LieAlgebra R L]
    [AddCommGroup M] [Module R M] [LieRingModule L M] [LieModule R L M] [Fintype κ]
    (e e' : κ → L) : Module.End R M :=
  ∑ a, LieModule.toEnd R L M (e a) * LieModule.toEnd R L M (e' a)

theorem casimirOp_apply (e e' : κ → L) (m : M) :
    casimirOp R M e e' m = ∑ a, ⁅e a, ⁅e' a, m⁆⁆ := by
  simp [casimirOp, LinearMap.sum_apply]

/-- `C` commutes with the action of `L`. -/
theorem IsInvariantPair.casimirOp_lie {e e' : κ → L} (h : IsInvariantPair R e e') (x : L) (m : M) :
    casimirOp R M e e' ⁅x, m⁆ = ⁅x, casimirOp R M e e' m⁆ := by
  have := h.sum_eq (LinearMap.mk₂ R (fun u v => ⁅u, ⁅v, m⁆⁆) (by simp) (by simp) (by simp)
    (by simp) : L →ₗ[R] L →ₗ[R] M) x
  simp only [LinearMap.mk₂_apply] at this
  rw [casimirOp_apply, casimirOp_apply, lie_sum]
  have e1 : ∀ a, ⁅x, ⁅e a, ⁅e' a, m⁆⁆⁆ =
      ⁅⁅x, e a⁆, ⁅e' a, m⁆⁆ + (⁅e a, ⁅⁅x, e' a⁆, m⁆⁆ + ⁅e a, ⁅e' a, ⁅x, m⁆⁆⁆) := fun a => by
    rw [leibniz_lie x (e a), leibniz_lie x (e' a), lie_add]
  rw [sum_congr rfl fun a _ => e1 a, sum_add_distrib, sum_add_distrib, this, neg_add_cancel_left]

/-- `C` acting on the values of a cochain. -/
def casimirCochain (e e' : κ → L) (f : L [⋀^Fin n]→ₗ[R] M) : L [⋀^Fin n]→ₗ[R] M :=
  (casimirOp R M e e').compAlternatingMap f

theorem casimirCochain_eq (e e' : κ → L) (f : L [⋀^Fin n]→ₗ[R] M) :
    casimirCochain e e' f = ∑ a, valAct n (e a) (valAct n (e' a) f) := by
  ext v
  change casimirOp R M e e' (f v) = _
  have h : ∀ (s : Finset κ) (g : κ → L [⋀^Fin n]→ₗ[R] M), (∑ a ∈ s, g a) v = ∑ a ∈ s, g a v :=
    fun s g => map_sum (⟨⟨fun f : L [⋀^Fin n]→ₗ[R] M => f v, rfl⟩, fun _ _ => rfl⟩ :
      (L [⋀^Fin n]→ₗ[R] M) →+ M) g s
  rw [casimirOp_apply, h]; rfl

/-- The homotopy `(h f)(v₁, …) = ∑ e_a f(e'_a, v₁, …)`. -/
def homotopy (e e' : κ → L) (f : L [⋀^Fin (n + 1)]→ₗ[R] M) : L [⋀^Fin n]→ₗ[R] M :=
  ∑ a, valAct n (e a) (f.curryLeft (e' a))

theorem sum_commutator {e e' : κ → L} (h : IsInvariantPair R e e') (f : L [⋀^Fin (n + 1)]→ₗ[R] M) :
    ∑ a, comm n (e a) (f.curryLeft (e' a)) =
      ∑ a, valAct (n + 1) (e a) (sumUpdate (LieAlgebra.ad R L (e' a)) f) := by
  have key : ∀ {n : ℕ} (f : L [⋀^Fin (n + 1)]→ₗ[R] M) (y : L),
      ∑ a, valAct n ⁅y, e a⁆ (f.curryLeft (e' a)) =
        ∑ a, valAct n (e a) (f.curryLeft ⁅e' a, y⁆) := fun {n} f y => by
    have := h.sum_eq (((valAct (R := R) (L := L) (M := M) n).flip.comp f.curryLeft).flip) y
    simp only [LinearMap.flip_apply, LinearMap.comp_apply] at this
    rw [this, ← sum_neg_distrib]
    refine sum_congr rfl fun a _ => ?_
    rw [← lie_skew y, map_neg, map_neg, neg_neg]
  induction n with
  | zero =>
    refine ext_curryLeft fun y => ?_
    simp only [← AlternatingMap.curryLeftLinearMap_apply, map_sum, LinearMap.sum_apply]
    simp only [AlternatingMap.curryLeftLinearMap_apply, curryLeft_comm_zero, curryLeft_valAct,
      curryLeft_sumUpdate]
    rw [key f y]
    refine sum_congr rfl fun a _ => ?_
    congr 1
    ext v; simp [sumUpdate_apply, LieAlgebra.ad_apply]
  | succ n ih =>
    refine ext_curryLeft fun y => ?_
    simp only [← AlternatingMap.curryLeftLinearMap_apply, map_sum, LinearMap.sum_apply]
    simp only [AlternatingMap.curryLeftLinearMap_apply, curryLeft_comm_succ, curryLeft_valAct,
      curryLeft_sumUpdate, map_add, sum_add_distrib, sum_sub_distrib]
    rw [key f y, ← ih (f.curryLeft y), sub_eq_add_neg, ← sum_neg_distrib]
    congr 1
    refine sum_congr rfl fun a _ => ?_
    rw [curryLeft_swap, comm_neg, neg_neg]

/-- `h d = C` on `0`-cochains. -/
theorem homotopy_d_zero (e e' : κ → L) (f : L [⋀^Fin 0]→ₗ[R] M) :
    homotopy e e' (d R L M 0 f) = casimirCochain e e' f := by
  rw [homotopy, casimirCochain_eq]
  refine sum_congr rfl fun a _ => ?_
  rw [curryLeft_d_zero]; congr 1; ext v; simp [lieDer_apply, valAct_apply]

/-- **The Casimir homotopy**, `d h + h d = C`. -/
theorem d_homotopy_add_homotopy_d {e e' : κ → L} (h : IsInvariantPair R e e')
    (f : L [⋀^Fin (n + 1)]→ₗ[R] M) :
    d R L M n (homotopy e e' f) + homotopy e e' (d R L M (n + 1) f) = casimirCochain e e' f := by
  have h1 : d R L M n (homotopy e e' f) = ∑ a, comm n (e a) (f.curryLeft (e' a)) +
      ∑ a, valAct (n + 1) (e a) (d R L M n (f.curryLeft (e' a))) := by
    rw [homotopy, map_sum, ← sum_add_distrib]
    exact sum_congr rfl fun a _ => (sub_add_cancel _ _).symm
  rw [h1, sum_commutator h, homotopy, casimirCochain_eq, ← sum_add_distrib, ← sum_add_distrib]
  refine sum_congr rfl fun a _ => ?_
  rw [curryLeft_d_succ, ← map_add, ← map_add, lieDer_eq]
  congr 1; abel

/-- The differential commutes with an endomorphism of the module. -/
theorem d_comp (T : M →ₗ⁅R,L⁆ M) (f : L [⋀^Fin n]→ₗ[R] M) :
    d R L M n ((T : M →ₗ[R] M).compAlternatingMap f) =
      (T : M →ₗ[R] M).compAlternatingMap (d R L M n f) := by
  have := map_d (R := R) (L := L) (L' := L) (M := M) (M' := M) LieHom.id (T : M →ₗ[R] M)
    (fun x m => (T.map_lie x m)) f
  exact this

/-- If `C` is bijective on `M`, every cocycle of positive degree is a coboundary. -/
theorem exists_d_eq {e e' : κ → L} (h : IsInvariantPair R e e')
    (hC : Bijective (casimirOp R M e e')) (f : L [⋀^Fin (n + 1)]→ₗ[R] M)
    (hf : d R L M (n + 1) f = 0) : ∃ g, d R L M n g = f := by
  let E : M ≃ₗ[R] M := LinearEquiv.ofBijective _ hC
  let T : M →ₗ⁅R,L⁆ M :=
    { (E.symm : M →ₗ[R] M) with
      map_lie' := fun {x m} => by
        change E.symm ⁅x, m⁆ = ⁅x, E.symm m⁆
        rw [LinearEquiv.symm_apply_eq]
        change _ = casimirOp R M e e' ⁅x, E.symm m⁆
        rw [h.casimirOp_lie]
        exact congrArg _ (E.apply_symm_apply m).symm }
  refine ⟨(T : M →ₗ[R] M).compAlternatingMap (homotopy e e' f), ?_⟩
  have h1 := d_homotopy_add_homotopy_d h f
  rw [hf] at h1
  have h0 : homotopy e e' (0 : L [⋀^Fin (n + 2)]→ₗ[R] M) = 0 := by
    rw [homotopy]; exact sum_eq_zero fun a _ => map_zero _
  rw [h0, add_zero] at h1
  rw [d_comp, h1]
  ext v
  exact E.symm_apply_apply (f v)

/-- If `C` is injective on `M`, no element of `M` other than `0` is killed by `L`. -/
theorem eq_zero_of_d_eq_zero {e e' : κ → L} (hC : Injective (casimirOp R M e e'))
    (f : L [⋀^Fin 0]→ₗ[R] M) (hf : d R L M 0 f = 0) : f = 0 := by
  have h1 := homotopy_d_zero e e' f
  have h0 : homotopy e e' (0 : L [⋀^Fin 1]→ₗ[R] M) = 0 := by
    rw [homotopy]; exact sum_eq_zero fun a _ => map_zero _
  rw [hf, h0] at h1
  ext v
  exact hC (((DFunLike.congr_fun h1 v).symm).trans (map_zero _).symm)

end LieCohomology
