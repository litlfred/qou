import MathlibExt.DGBimodule.Balanced
import MathlibExt.DGBimodule.Dehomogenize
import MathlibExt.RigidDual.ReesFibres

/-!
# The Rees algebra as a graded algebra with a central element of degree one

`Φ` is an exhaustive filtration of the `R`-algebra `A`. Its Rees algebra is graded by the integers, `t` is central of
degree one, and evaluation at `t = 1` makes `A` the quotient by `t - 1`.
-/

set_option autoImplicit false

open DirectSum Polynomial MulOpposite

noncomputable section

namespace MathlibExt.RigidDual.RingFiltration

open DGBimodule

universe u

variable {R A : Type u} [CommRing R] [Ring A] [Algebra R A] (Φ : RingFiltration R A)

/-- Degree `n` of the Rees algebra: the elements `a t^n` with `a` in `F n`. It is zero for `n < 0`. -/
def reesGr (n : ℤ) : Submodule R Φ.Rees where
  carrier := {x | ∀ m : ℕ, (m : ℤ) ≠ n → Φ.cf x m = 0}
  add_mem' {x y} hx hy m hm := by rw [cf_add, hx m hm, hy m hm, add_zero]
  zero_mem' m _ := Φ.cf_zero m
  smul_mem' r x hx m hm := by rw [cf_smul, hx m hm, smul_zero]

variable {Φ}

theorem mem_reesGr_iff {n : ℕ} {x : Φ.Rees} : x ∈ Φ.reesGr n ↔ ∃ a : Φ.F n, x = Φ.mon n a := by
  constructor
  · intro hx
    refine ⟨⟨Φ.cf x n, Φ.cf_mem x n⟩, ext_cf fun m => ?_⟩
    rw [cf_mon]
    split_ifs with h
    · rw [h]
    · exact hx m fun e => h (by exact_mod_cast e.symm)
  · rintro ⟨a, rfl⟩ m hm
    rw [cf_mon, if_neg fun e => hm (by rw [e])]

theorem reesGr_neg {n : ℤ} (hn : n < 0) : Φ.reesGr n = ⊥ := by
  rw [eq_bot_iff]
  intro x hx
  exact (Submodule.mem_bot R).2 (ext_cf fun m => by rw [cf_zero]; exact hx m (by omega))

variable (Φ) in
/-- The projection to degree `n`. -/
def reesProj (n : ℤ) : Φ.Rees →ₗ[R] Φ.Rees where
  toFun x := if h : 0 ≤ n then Φ.mon n.toNat ⟨Φ.cf x n.toNat, Φ.cf_mem x _⟩ else 0
  map_add' x y := by
    split_ifs
    · exact ext_cf fun m => by
        refine (Φ.cf_mon _ _ m).trans (Eq.trans ?_ (Φ.cf_add _ _ m).symm)
        rw [cf_mon, cf_mon]; split_ifs
        · exact Φ.cf_add x y _
        · rw [add_zero]
    · rw [add_zero]
  map_smul' r x := by
    rw [RingHom.id_apply]
    split_ifs
    · exact ext_cf fun m => by
        refine (Φ.cf_mon _ _ m).trans (Eq.trans ?_ (Φ.cf_smul _ _ m).symm)
        rw [cf_mon]; split_ifs
        · exact Φ.cf_smul r x _
        · rw [smul_zero]
    · rw [smul_zero]

theorem cf_reesProj (n : ℤ) (x : Φ.Rees) (m : ℕ) : Φ.cf (Φ.reesProj n x) m = if (m : ℤ) = n then Φ.cf x m else 0 := by
  change Φ.cf (if h : 0 ≤ n then Φ.mon n.toNat ⟨Φ.cf x n.toNat, Φ.cf_mem x _⟩ else 0) m = _
  split_ifs with h1 h2 h2
  · subst h2; rw [cf_mon, if_pos (by omega)]; rfl
  · rw [cf_mon, if_neg (by omega)]
  · omega
  · exact Φ.cf_zero m

theorem rees_graded : IsGradedAlg Φ.reesGr where
  internal := by
    refine isInternal_of_proj ?_ Φ.reesProj (fun n x hx => ext_cf fun m => ?_) fun n n' hn x hx => ext_cf fun m => ?_
    · rw [eq_top_iff]
      rintro x -
      have : x = ∑ n ∈ Finset.range ((Φ.poly x).natDegree + 1), Φ.mon n ⟨Φ.cf x n, Φ.cf_mem x n⟩ := ext_cf fun m => by
        simp only [cf_sum, cf_mon, Finset.sum_ite_eq', Finset.mem_range]
        split_ifs with h
        · rfl
        · exact Φ.cf_eq_zero (by omega)
      rw [this]
      exact Submodule.sum_mem _ fun n _ => Submodule.mem_iSup_of_mem (n : ℤ) (mem_reesGr_iff.2 ⟨_, rfl⟩)
    · rw [cf_reesProj]; split_ifs with h
      · rfl
      · exact (hx m h).symm
    · rw [cf_reesProj, cf_zero]; split_ifs with h
      · exact hx m fun e => hn (e.symm.trans h)
      · rfl
  one_mem m hm := by
    rw [cf, map_one, coeff_one, if_neg fun e => hm (by rw [e]; rfl)]
  mul_mem {g h x y} hx hy m hm := by
    rw [cf, map_mul, coeff_mul]
    refine Finset.sum_eq_zero fun ij hij => ?_
    rw [Finset.mem_antidiagonal] at hij
    by_cases h1 : (ij.1 : ℤ) = g
    · have h2 : (ij.2 : ℤ) ≠ h := fun e => hm (by rw [← hij, ← h1, ← e]; push_cast; rfl)
      exact mul_eq_zero_of_right _ (hy _ h2)
    · exact mul_eq_zero_of_left (hx _ h1) _

/-- `A` is the Rees algebra at `t = 1`. -/
theorem rees_pointOne (hΦ : ∀ a : A, ∃ n, a ∈ Φ.F n) : IsPointOne Φ.reesGr Φ.T (Φ.evalAt 1) where
  graded := rees_graded
  nonneg _ hn := reesGr_neg hn
  mem := mem_reesGr_iff (n := 1).2 ⟨_, rfl⟩
  central x := Φ.commute_T x
  surjective := evalAt_surjective hΦ (1 : Rˣ)
  ker x := by
    constructor
    · intro hx
      obtain ⟨y, rfl⟩ := exists_eq_of_evalAt_eq_zero (1 : Rˣ) hx
      exact ⟨y, by rw [Units.val_one, C_1, sub_smul, X_smul, one_smul]⟩
    · rintro ⟨y, rfl⟩
      rw [← X_smul, map_sub, evalAt_smul, eval_X, one_smul, sub_self]

/-- **The complex over `A` attached to a complex over the Rees algebra**: invert `t` on both sides, take internal degree
zero, and shift by `-1`. The formula `(A ⊗ X ⊗ A)[-1]` of the source has this meaning: its proof uses the internal degree
zero part of `X` with `t` inverted. -/
def specialize (hΦ : ∀ a : A, ∃ n, a ∈ Φ.F n) (X : Bi Φ.reesGr) : Bi (triv R A) :=
  (dehom X (rees_pointOne hΦ) (rees_pointOne hΦ).op).shift (-1)

variable (Φ) in
/-- A connected filtration over a commutative ring: exhaustive, `F 0 = R`, with every step finitely generated and projective
over `R`. Over a field a finitely generated module is projective. -/
structure IsConnected : Prop where
  exhaustive : ∀ a : A, ∃ n, a ∈ Φ.F n
  injective : Function.Injective (algebraMap R A)
  zero : ∀ a ∈ Φ.F 0, ∃ r, a = algebraMap R A r
  finite : ∀ n, Module.Finite R (Φ.F n)
  projective : ∀ n, Module.Projective R (Φ.F n)

end MathlibExt.RigidDual.RingFiltration
