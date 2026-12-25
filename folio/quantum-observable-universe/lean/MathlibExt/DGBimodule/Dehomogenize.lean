import Mathlib.Algebra.Algebra.Bilinear
import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.RingTheory.Ideal.Maps
import MathlibExt.DGBimodule.Regular

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Setting `t = 1` in a complex of graded bimodules

`S` is a graded algebra in nonnegative degrees with a central element `s` of degree one, and `A = S / (s - 1)`; for
example `S` is the Rees algebra of a filtered algebra `A`. In the same way `B = T / (t - 1)`. For a complex `X` of graded
modules with commuting actions of `S` and `T`, `dehom X` is the internal degree zero part of the complex obtained from `X`
by inverting both `s` and `t`, with the actions of `A` and `B`.

The class of `x`, of even internal degree `2 n`, stands for `s^(-n) t^(-n) x`. So the module is the quotient of the even
part of `X` by the elements `s t x - x`; the odd part is set to zero. An element of `A` that is the image of `u` of degree
`n` acts by `x ↦ u t^n x`, and in the same way for `B`.

This is not the derived tensor product `A ⊗ X ⊗ B` over `S` and `T`. If `S = T = X = R[t]`, then `dehom X` is `R` in degree
zero, but the derived tensor product `R ⊗ R[t] ⊗ R` has cohomology `R` in degrees `0` and `-1`.
-/

set_option autoImplicit false

open DirectSum

noncomputable section

namespace MathlibExt.DGBimodule

universe u

variable {R S T A B : Type u} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [Ring A] [Algebra R A]
  [Ring B] [Algebra R B] {𝒮 : ℤ → Submodule R S} {𝒯 : ℤ → Submodule R T}

/-- `A` is the quotient of the graded algebra `S` by `s - 1`, where `s` is central of degree one. -/
structure IsPointOne (𝒮 : ℤ → Submodule R S) (s : S) (π : S →ₐ[R] A) : Prop where
  graded : IsGradedAlg 𝒮
  nonneg : ∀ n < 0, 𝒮 n = ⊥
  mem : s ∈ 𝒮 1
  central : ∀ x, s * x = x * s
  surjective : Function.Surjective π
  ker : ∀ x, π x = 0 ↔ ∃ y, x = s * y - y

theorem IsPointOne.pow_mem {s : S} {π : S →ₐ[R] A} (hS : IsPointOne 𝒮 s π) (n : ℕ) : s ^ n ∈ 𝒮 n := by
  induction n with
  | zero => rw [pow_zero]; exact hS.graded.one_mem
  | succ n ih => rw [pow_succ, Nat.cast_succ]; exact hS.graded.mul_mem ih hS.mem

theorem IsPointOne.pow_central {s : S} {π : S →ₐ[R] A} (hS : IsPointOne 𝒮 s π) (n : ℕ) (x : S) :
    s ^ n * x = x * s ^ n := (Commute.pow_left (show Commute s x from hS.central x) n)

/-- The opposite algebras. -/
theorem IsPointOne.op {s : S} {π : S →ₐ[R] A} (hS : IsPointOne 𝒮 s π) :
    IsPointOne (opGr 𝒮) (MulOpposite.op s) (AlgHom.op π) where
  graded := ⟨opGr_internal hS.graded.internal, hS.graded.one_mem, fun {g h a b} ha hb => by
    rw [mem_opGr] at ha hb ⊢; rw [add_comm]; exact hS.graded.mul_mem hb ha⟩
  nonneg n hn := by
    rw [eq_bot_iff]; intro x hx
    rw [mem_opGr, hS.nonneg n hn, Submodule.mem_bot] at hx
    exact (Submodule.mem_bot R).2 (MulOpposite.unop_injective hx)
  mem := hS.mem
  central x := MulOpposite.unop_injective (hS.central x.unop).symm
  surjective a := by
    obtain ⟨x, hx⟩ := hS.surjective a.unop
    exact ⟨MulOpposite.op x, MulOpposite.unop_injective hx⟩
  ker x := by
    refine Iff.trans ⟨fun h => congrArg MulOpposite.unop h, fun h => MulOpposite.unop_injective h⟩
      ((hS.ker x.unop).trans ⟨?_, ?_⟩)
    · rintro ⟨y, hy⟩
      exact ⟨MulOpposite.op y, MulOpposite.unop_injective (hy.trans (congrArg (· - y) (hS.central y)))⟩
    · rintro ⟨y, rfl⟩
      exact ⟨y.unop, (congrArg (· - y.unop) (hS.central y.unop)).symm⟩

/-- The trivial grading, by a group with one element. -/
def triv (R A : Type u) [CommRing R] [Ring A] [Algebra R A] : Unit → Submodule R A := fun _ => ⊤

theorem triv_graded : IsGradedAlg (triv R A) where
  internal := isInternal_of_proj (eq_top_iff.2 (le_iSup (triv R A) ())) (fun _ => LinearMap.id) (fun _ _ _ => rfl)
    fun _ _ h => (h rfl).elim
  one_mem := Submodule.mem_top
  mul_mem _ _ := Submodule.mem_top

namespace Dehom

variable (X : BiCpx 𝒮 𝒯) {s : S} {t : T} {πS : S →ₐ[R] A} {πT : T →ₐ[R] B}

/-- The action of `S` on `X` that raises the degree in both gradings by the same amount: `u` of degree `n` acts by
`x ↦ u t^n x`. -/
def lam (hS : IsPointOne 𝒮 s πS) (t : T) : S →ₗ[R] Module.End R X.X :=
  glue hS.graded.internal fun n => LinearMap.lcomp R X.X (Algebra.lsmul R R X.X (t ^ n.toNat)) ∘ₗ
    (Algebra.lsmul R R X.X).toLinearMap ∘ₗ (𝒮 n).subtype

variable {X}

theorem lam_apply (hS : IsPointOne 𝒮 s πS) {n : ℕ} {u : S} (hu : u ∈ 𝒮 n) (x : X.X) : lam X hS t u x = u • t ^ n • x := by
  rw [lam, glue_apply _ _ hu]; rfl

theorem hom_induction (hS : IsPointOne 𝒮 s πS) {p : S → Prop} (h0 : p 0) (hadd : ∀ x y, p x → p y → p (x + y))
    (hmem : ∀ n : ℕ, ∀ u ∈ 𝒮 n, p u) (u : S) : p u := by
  refine induction hS.graded.internal h0 hadd (fun n u hu => ?_) u
  obtain ⟨n, rfl⟩ | hn := (le_or_gt 0 n).imp_left Int.eq_ofNat_of_zero_le
  · exact hmem n u hu
  · rw [hS.nonneg n hn, Submodule.mem_bot] at hu; rw [hu]; exact h0

theorem lam_mul (hS : IsPointOne 𝒮 s πS) (u v : S) (x : X.X) : lam X hS t (u * v) x = lam X hS t u (lam X hS t v x) := by
  refine hom_induction hS (p := fun u => lam X hS t (u * v) x = lam X hS t u (lam X hS t v x))
    (by simp only [zero_mul, map_zero, LinearMap.zero_apply])
    (fun a b ha hb => by simp only [add_mul, map_add, LinearMap.add_apply, ha, hb]) (fun m u hu => ?_) u
  refine hom_induction hS (p := fun v => lam X hS t (u * v) x = lam X hS t u (lam X hS t v x))
    (by simp only [mul_zero, map_zero, LinearMap.zero_apply])
    (fun a b ha hb => by simp only [mul_add, map_add, LinearMap.add_apply, ha, hb]) (fun n v hv => ?_) v
  change lam X hS t (u * v) x = lam X hS t u (lam X hS t v x)
  have h := hS.graded.mul_mem hu hv
  rw [← Nat.cast_add] at h
  rw [lam_apply hS h, lam_apply hS hu, lam_apply hS hv, ← smul_comm v (t ^ m) (t ^ n • x), mul_smul, pow_add, mul_smul]

theorem lam_one (hS : IsPointOne 𝒮 s πS) (x : X.X) : lam X hS t 1 x = x := by
  rw [lam_apply hS (n := 0) hS.graded.one_mem, pow_zero, one_smul, one_smul]

theorem lam_s (hS : IsPointOne 𝒮 s πS) (x : X.X) : lam X hS t s x = s • t • x := by
  rw [lam_apply hS (n := 1) hS.mem, pow_one]

variable (X) (s t) in
/-- The elements set to zero: `s t x - x`, and the elements of odd internal degree. -/
def rel : Submodule R X.X :=
  LinearMap.range (Algebra.lsmul R R X.X s ∘ₗ Algebra.lsmul R R X.X t - LinearMap.id) ⊔ ⨆ (p : ℤ) (n : ℤ), X.gr (p, 2 * n + 1)

theorem rel_le {N : Submodule R X.X} (h1 : ∀ x : X.X, s • t • x - x ∈ N) (h2 : ∀ p n : ℤ, X.gr (p, 2 * n + 1) ≤ N) :
    rel X s t ≤ N := by
  refine sup_le ?_ (iSup_le fun p => iSup_le fun n => h2 p n)
  rintro _ ⟨x, rfl⟩
  exact h1 x

theorem sub_mem_rel (x : X.X) : s • t • x - x ∈ rel X s t := Submodule.mem_sup_left ⟨x, rfl⟩

theorem odd_mem_rel {p n : ℤ} {x : X.X} (hx : x ∈ X.gr (p, 2 * n + 1)) : x ∈ rel X s t :=
  Submodule.mem_sup_right (Submodule.mem_iSup_of_mem p (Submodule.mem_iSup_of_mem n hx))

theorem lam_mem_gr (hS : IsPointOne 𝒮 s πS) (hT : IsPointOne 𝒯 t πT) {n : ℕ} {u : S} (hu : u ∈ 𝒮 n) {p m : ℤ} {x : X.X}
    (hx : x ∈ X.gr (p, m)) : lam X hS t u x ∈ X.gr (p, m + 2 * n) := by
  rw [lam_apply hS hu]
  have := X.left_mem hu (X.right_mem (hT.pow_mem n) hx)
  rwa [show (n : ℤ) + (n + m) = m + 2 * n by ring] at this

theorem lam_rel (hS : IsPointOne 𝒮 s πS) (hT : IsPointOne 𝒯 t πT) (u : S) :
    rel X s t ≤ (rel X s t).comap (lam X hS t u) := by
  refine hom_induction hS (p := fun u => rel X s t ≤ (rel X s t).comap (lam X hS t u))
    (fun x _ => by rw [Submodule.mem_comap, map_zero]; exact zero_mem _)
    (fun a b ha hb x hx => by rw [Submodule.mem_comap, map_add]; exact add_mem (ha hx) (hb hx)) (fun n u hu => ?_) u
  refine rel_le (fun x => ?_) fun p m x hx => ?_
  · rw [Submodule.mem_comap, map_sub, ← lam_s hS, ← lam_mul, ← hS.central, lam_mul, lam_s hS]
    exact sub_mem_rel _
  · have := lam_mem_gr hS hT hu hx
    rw [show 2 * m + 1 + 2 * (n : ℤ) = 2 * (m + n) + 1 by ring] at this
    exact odd_mem_rel this

variable (X) (s t) in
/-- The module underlying the complex at `s = 1`, `t = 1`. -/
def Carrier : Type u := X.X ⧸ rel X s t

instance : AddCommGroup (Carrier X s t) := inferInstanceAs (AddCommGroup (X.X ⧸ rel X s t))
instance : Module R (Carrier X s t) := inferInstanceAs (Module R (X.X ⧸ rel X s t))

variable (X) (s t) in
/-- The class of an element. -/
def cls : X.X →ₗ[R] Carrier X s t := (rel X s t).mkQ

theorem cls_surjective : Function.Surjective (cls X s t) := Submodule.mkQ_surjective _
theorem cls_eq_zero {x : X.X} : cls X s t x = 0 ↔ x ∈ rel X s t := Submodule.Quotient.mk_eq_zero _

theorem carrier_ext {N : Type*} [AddCommGroup N] [Module R N] {f g : Carrier X s t →ₗ[R] N}
    (h : ∀ x, f (cls X s t x) = g (cls X s t x)) : f = g :=
  LinearMap.ext fun z => by obtain ⟨x, rfl⟩ := cls_surjective z; exact h x

/-- A linear map that preserves the relations acts on the quotient. -/
def onCls (f : X.X →ₗ[R] X.X) (hf : rel X s t ≤ (rel X s t).comap f) : Carrier X s t →ₗ[R] Carrier X s t :=
  (rel X s t).mapQ (rel X s t) f hf

@[simp] theorem onCls_cls (f : X.X →ₗ[R] X.X) (hf : rel X s t ≤ (rel X s t).comap f) (x : X.X) :
    onCls f hf (cls X s t x) = cls X s t (f x) := rfl

/-- If `S` acts on `X` by an algebra homomorphism that preserves the relations and in which `s - 1` goes to zero on the
quotient, then `A = S / (s - 1)` acts on the quotient. -/
theorem exists_act {S : Type u} [Ring S] [Algebra R S] {s' : S} {π : S →ₐ[R] A} (hπ : Function.Surjective π)
    (hk : ∀ x, π x = 0 → ∃ y, x = s' * y - y) (l : S →ₗ[R] Module.End R X.X) (h1 : ∀ x, l 1 x = x)
    (hmul : ∀ u v x, l (u * v) x = l u (l v x)) (hrel : ∀ u, rel X s t ≤ (rel X s t).comap (l u))
    (hs : ∀ x, l s' x - x ∈ rel X s t) :
    ∃ f : A →ₐ[R] Module.End R (Carrier X s t), ∀ u x, f (π u) (cls X s t x) = cls X s t (l u x) := by
  let L : S →ₐ[R] Module.End R (Carrier X s t) := AlgHom.ofLinearMap
    { toFun := fun u => onCls (l u) (hrel u)
      map_add' := fun u v => carrier_ext fun x => by
        rw [LinearMap.add_apply, onCls_cls, onCls_cls, onCls_cls, map_add, LinearMap.add_apply, map_add]
      map_smul' := fun r u => carrier_ext fun x => by
        rw [RingHom.id_apply, LinearMap.smul_apply, onCls_cls, onCls_cls, map_smul, LinearMap.smul_apply, map_smul] }
    (carrier_ext fun x => congrArg (cls X s t) (h1 x)) fun u v => carrier_ext fun x => congrArg (cls X s t) (hmul u v x)
  have hL : ∀ u x, L u (cls X s t x) = cls X s t (l u x) := fun _ _ => rfl
  have hker : ∀ u, π u = 0 → L u = 0 := fun u hu => by
    obtain ⟨y, rfl⟩ := hk u hu
    refine carrier_ext fun x => ?_
    rw [map_sub, LinearMap.sub_apply, map_mul, Module.End.mul_apply, hL, hL, LinearMap.zero_apply, ← map_sub, cls_eq_zero]
    exact hs _
  let g : A →+* Module.End R (Carrier X s t) := RingHom.liftOfSurjective (π : S →+* A) hπ ⟨(L : S →+* _), fun u hu =>
    RingHom.mem_ker.2 (hker u (RingHom.mem_ker.1 hu))⟩
  have hg : ∀ u, g (π u) = L u := fun u => RingHom.liftOfRightInverse_comp_apply (π : S →+* A) _ _ _ u
  refine ⟨{ g with commutes' := fun r => ?_ }, fun u x => (LinearMap.congr_fun (hg u) _).trans (hL u x)⟩
  change g (algebraMap R A r) = _
  rw [← AlgHom.commutes π, hg, AlgHom.commutes]

theorem exists_left (hS : IsPointOne 𝒮 s πS) (hT : IsPointOne 𝒯 t πT) :
    ∃ f : A →ₐ[R] Module.End R (Carrier X s t), ∀ u x, f (πS u) (cls X s t x) = cls X s t (lam X hS t u x) :=
  exists_act hS.surjective (fun x hx => (hS.ker x).1 hx) (lam X hS t) (lam_one hS) (lam_mul hS) (lam_rel hS hT)
    fun x => by rw [lam_s]; exact sub_mem_rel x

variable (X) (s t) in
theorem rel_swap : rel X.swap t s = rel X s t :=
  le_antisymm (rel_le (X := X.swap) (fun x => by
    have := sub_mem_rel (X := X) (s := s) (t := t) x
    rwa [smul_comm] at this) fun _ _ _ hx => odd_mem_rel (X := X) hx)
    (rel_le (fun x => by
    have := sub_mem_rel (X := X.swap) (s := t) (t := s) x
    exact (congrArg (· - x) (smul_comm s t x)).symm ▸ this) fun _ _ _ hx => odd_mem_rel (X := X.swap) hx)

/-- The action of `T` on `X`: `u` of degree `n` acts by `x ↦ s^n u x`. -/
def lamR (hT : IsPointOne 𝒯 t πT) (s : S) : T →ₗ[R] Module.End R X.X := lam X.swap hT s

theorem lamR_apply (hT : IsPointOne 𝒯 t πT) {n : ℕ} {u : T} (hu : u ∈ 𝒯 n) (x : X.X) :
    lamR hT s u x = u • s ^ n • x := lam_apply (X := X.swap) hT hu x
theorem lamR_one (hT : IsPointOne 𝒯 t πT) (x : X.X) : lamR hT s 1 x = x := lam_one (X := X.swap) hT x
theorem lamR_mul (hT : IsPointOne 𝒯 t πT) (u v : T) (x : X.X) : lamR hT s (u * v) x = lamR hT s u (lamR hT s v x) :=
  lam_mul (X := X.swap) hT u v x
theorem lamR_t (hT : IsPointOne 𝒯 t πT) (x : X.X) : lamR hT s t x = s • t • x :=
  (lam_s (X := X.swap) hT x).trans (smul_comm s t x).symm
theorem lamR_rel (hS : IsPointOne 𝒮 s πS) (hT : IsPointOne 𝒯 t πT) (u : T) :
    rel X s t ≤ (rel X s t).comap (lamR hT s u) := fun x hx => by
  have h : x ∈ rel X.swap t s := by rw [rel_swap]; exact hx
  have h' : lamR hT s u x ∈ rel X.swap t s := lam_rel (X := X.swap) hT hS u h
  rw [rel_swap] at h'
  exact h'

theorem exists_right (hS : IsPointOne 𝒮 s πS) (hT : IsPointOne 𝒯 t πT) :
    ∃ f : B →ₐ[R] Module.End R (Carrier X s t), ∀ u x, f (πT u) (cls X s t x) = cls X s t (lamR hT s u x) :=
  exists_act hT.surjective (fun x hx => (hT.ker x).1 hx) (lamR hT s) (lamR_one hT) (lamR_mul hT) (lamR_rel hS hT)
    fun x => by rw [lamR_t]; exact sub_mem_rel x

theorem lam_comm (hS : IsPointOne 𝒮 s πS) (hT : IsPointOne 𝒯 t πT) (u : S) (v : T) (x : X.X) :
    lam X hS t u (lamR hT s v x) = lamR hT s v (lam X hS t u x) := by
  refine hom_induction hS (p := fun u => lam X hS t u (lamR hT s v x) = lamR hT s v (lam X hS t u x))
    (by simp only [map_zero, LinearMap.zero_apply])
    (fun a b ha hb => by simp only [map_add, LinearMap.add_apply, ha, hb]) (fun m u hu => ?_) u
  refine hom_induction hT (p := fun v => lam X hS t u (lamR hT s v x) = lamR hT s v (lam X hS t u x))
    (by simp only [map_zero, LinearMap.zero_apply])
    (fun a b ha hb => by simp only [map_add, LinearMap.add_apply, ha, hb]) (fun n v hv => ?_) v
  change lam X hS t u (lamR hT s v x) = lamR hT s v (lam X hS t u x)
  rw [lam_apply hS hu, lam_apply hS hu, lamR_apply hT hv, lamR_apply hT hv, ← mul_smul (t ^ m) v, hT.pow_central,
    mul_smul, ← smul_comm (s ^ n) (t ^ m), smul_comm u v, ← mul_smul u, ← hS.pow_central, mul_smul]

variable (X) in
/-- The projection to cohomological degree `p`. -/
def cproj (p : ℤ) : X.X →ₗ[R] X.X := diag X.internal fun i => if i.1 = p then 1 else 0

theorem cproj_same {i : ℤ × ℤ} {x : X.X} (hx : x ∈ X.gr i) : cproj X i.1 x = x := by
  rw [cproj, diag_apply _ _ hx, if_pos rfl, one_smul]

theorem cproj_ne {p : ℤ} {i : ℤ × ℤ} (hi : i.1 ≠ p) {x : X.X} (hx : x ∈ X.gr i) : cproj X p x = 0 := by
  rw [cproj, diag_apply _ _ hx, if_neg hi, zero_smul]

theorem cproj_st (hs : s ∈ 𝒮 1) (ht : t ∈ 𝒯 1) (p : ℤ) (x : X.X) : cproj X p (s • t • x) = s • t • cproj X p x := by
  refine LinearMap.congr_fun (hom_ext X.internal
    (f := cproj X p ∘ₗ Algebra.lsmul R R X.X s ∘ₗ Algebra.lsmul R R X.X t)
    (g := (Algebra.lsmul R R X.X s ∘ₗ Algebra.lsmul R R X.X t) ∘ₗ cproj X p) fun i x hx => ?_) x
  change cproj X p (s • t • x) = s • t • cproj X p x
  have h : s • t • x ∈ X.gr (i.1, 1 + (1 + i.2)) := X.left_mem hs (X.right_mem ht hx)
  by_cases hi : i.1 = p
  · subst hi; rw [cproj_same h, cproj_same hx]
  · rw [cproj_ne (i := (i.1, 1 + (1 + i.2))) hi h, cproj_ne hi hx, smul_zero, smul_zero]

theorem cproj_rel (hs : s ∈ 𝒮 1) (ht : t ∈ 𝒯 1) (p : ℤ) : rel X s t ≤ (rel X s t).comap (cproj X p) := by
  refine rel_le (fun x => ?_) fun q n x hx => ?_
  · rw [Submodule.mem_comap, map_sub, cproj_st hs ht]; exact sub_mem_rel _
  · rw [Submodule.mem_comap]
    by_cases hq : q = p
    · subst hq; rw [cproj_same hx]; exact odd_mem_rel hx
    · rw [cproj_ne hq hx]; exact zero_mem _

theorem d_rel (ht : ∀ x : X.X, X.d (s • t • x) = s • t • X.d x) : rel X s t ≤ (rel X s t).comap X.d := by
  refine rel_le (fun x => ?_) fun q n x hx => odd_mem_rel (X.d_mem hx)
  rw [Submodule.mem_comap, map_sub, ht]; exact sub_mem_rel _

variable (X) (s t) in
/-- The part of cohomological degree `p`: the classes of the elements of cohomological degree `p`. -/
def dehomGr (i : ℤ × Unit) : Submodule R (Carrier X s t) := (⨆ n : ℤ, X.gr (i.1, n)).map (cls X s t)

theorem mem_dehomGr_induction {i : ℤ × Unit} {p : Carrier X s t → Prop} (h0 : p 0) (hadd : ∀ x y, p x → p y → p (x + y))
    (h : ∀ n, ∀ x ∈ X.gr (i.1, n), p (cls X s t x)) {z : Carrier X s t} (hz : z ∈ dehomGr X s t i) : p z := by
  obtain ⟨x, hx, rfl⟩ := hz
  exact Submodule.iSup_induction _ (motive := fun x => p (cls X s t x)) hx h (by simp only [map_zero]; exact h0)
    fun x y hx hy => by simp only [map_add]; exact hadd _ _ hx hy

theorem cls_mem {p n : ℤ} {x : X.X} (hx : x ∈ X.gr (p, n)) : cls X s t x ∈ dehomGr X s t (p, ()) :=
  ⟨x, Submodule.mem_iSup_of_mem n hx, rfl⟩

/-- The projection to cohomological degree `p`, on the quotient. -/
def cprojQ (hs : s ∈ 𝒮 1) (ht : t ∈ 𝒯 1) (p : ℤ) : Carrier X s t →ₗ[R] Carrier X s t :=
  onCls (cproj X p) (cproj_rel hs ht p)

theorem cprojQ_same (hs : s ∈ 𝒮 1) (ht : t ∈ 𝒯 1) {i : ℤ × Unit} {z : Carrier X s t} (hz : z ∈ dehomGr X s t i) :
    cprojQ hs ht i.1 z = z := by
  refine mem_dehomGr_induction (p := fun z => cprojQ hs ht i.1 z = z) (map_zero _) (fun x y hx hy => ?_)
    (fun n x hx => congrArg (cls X s t) (cproj_same (i := (i.1, n)) hx)) hz
  exact (map_add _ x y).trans (congrArg₂ (· + ·) hx hy)

theorem cprojQ_ne (hs : s ∈ 𝒮 1) (ht : t ∈ 𝒯 1) {p : ℤ} {i : ℤ × Unit} (hi : i.1 ≠ p) {z : Carrier X s t}
    (hz : z ∈ dehomGr X s t i) : cprojQ hs ht p z = 0 := by
  refine mem_dehomGr_induction (p := fun z => cprojQ hs ht p z = 0) (map_zero _) (fun x y hx hy => ?_)
    (fun n x hx => (congrArg (cls X s t) (cproj_ne (i := (i.1, n)) hi hx)).trans (map_zero _)) hz
  exact (map_add _ x y).trans ((congrArg₂ (· + ·) hx hy).trans (add_zero 0))

theorem dehomGr_internal (hs : s ∈ 𝒮 1) (ht : t ∈ 𝒯 1) : IsInternal (dehomGr X s t) := by
  refine isInternal_of_proj ?_ (fun i => cprojQ hs ht i.1) (fun i z hz => cprojQ_same hs ht hz)
    fun i j hij z hz => cprojQ_ne hs ht (fun e => hij (Prod.ext e rfl)) hz
  rw [eq_top_iff]
  rintro z -
  obtain ⟨x, rfl⟩ := cls_surjective z
  refine induction X.internal (p := fun x => cls X s t x ∈ ⨆ i, dehomGr X s t i) (by simp only [map_zero]; exact zero_mem _)
    (fun x y hx hy => by simp only [map_add]; exact add_mem hx hy)
    (fun i x hx => Submodule.mem_iSup_of_mem (i.1, ()) (cls_mem hx)) x

theorem lam_mem (hS : IsPointOne 𝒮 s πS) (hT : IsPointOne 𝒯 t πT) (u : S) {p n : ℤ} {x : X.X} (hx : x ∈ X.gr (p, n)) :
    cls X s t (lam X hS t u x) ∈ dehomGr X s t (p, ()) :=
  hom_induction hS (p := fun u => cls X s t (lam X hS t u x) ∈ dehomGr X s t (p, ()))
    (by simp only [map_zero, LinearMap.zero_apply]; exact zero_mem _)
    (fun a b ha hb => by simp only [map_add, LinearMap.add_apply]; exact add_mem ha hb)
    (fun _ _ hu => cls_mem (lam_mem_gr hS hT hu hx)) u

theorem lamR_mem (hS : IsPointOne 𝒮 s πS) (hT : IsPointOne 𝒯 t πT) (u : T) {p n : ℤ} {x : X.X} (hx : x ∈ X.gr (p, n)) :
    cls X s t (lamR hT s u x) ∈ dehomGr X s t (p, ()) :=
  hom_induction hT (p := fun u => cls X s t (lamR hT s u x) ∈ dehomGr X s t (p, ()))
    (by simp only [map_zero, LinearMap.zero_apply]; exact zero_mem _)
    (fun a b ha hb => by simp only [map_add, LinearMap.add_apply]; exact add_mem ha hb)
    (fun _ _ hu => cls_mem (lam_mem_gr (X := X.swap) hT hS hu hx)) u

theorem lam_d (hS : IsPointOne 𝒮 s πS) (u : S) (x : X.X) : lam X hS t u (X.d x) = X.d (lam X hS t u x) :=
  hom_induction hS (p := fun u => lam X hS t u (X.d x) = X.d (lam X hS t u x)) (by simp only [map_zero, LinearMap.zero_apply])
    (fun a b ha hb => by simp only [map_add, LinearMap.add_apply, ha, hb])
    (fun n u hu => by simp only [lam_apply hS hu, X.d_left, X.d_right]) u

theorem lamR_d (hT : IsPointOne 𝒯 t πT) (u : T) (x : X.X) : lamR hT s u (X.d x) = X.d (lamR hT s u x) :=
  lam_d (X := X.swap) hT u x

end Dehom

open Dehom in
/-- **The complex at `s = 1`, `t = 1`**: the internal degree zero part of `X` with `s` and `t` inverted, as a complex of
modules with commuting actions of `A = S / (s - 1)` and `B = T / (t - 1)`. The gradings `𝒜` and `ℬ` are by a group with one
element, so they carry no information. -/
def dehom {𝒜 : Unit → Submodule R A} {ℬ : Unit → Submodule R B} (X : BiCpx 𝒮 𝒯) {s : S} {t : T} {πS : S →ₐ[R] A} {πT : T →ₐ[R] B} (hS : IsPointOne 𝒮 s πS)
    (hT : IsPointOne 𝒯 t πT) : BiCpx 𝒜 ℬ :=
  let f := (exists_left (X := X) hS hT).choose
  have hf : ∀ u x, f (πS u) (cls X s t x) = cls X s t (lam X hS t u x) := (exists_left hS hT).choose_spec
  let f' := (exists_right (X := X) hS hT).choose
  have hf' : ∀ u x, f' (πT u) (cls X s t x) = cls X s t (lamR hT s u x) := (exists_right hS hT).choose_spec
  letI : Module A (Carrier X s t) := Module.compHom _ (f : A →+* Module.End R (Carrier X s t))
  letI : Module B (Carrier X s t) := Module.compHom _ (f' : B →+* Module.End R (Carrier X s t))
  haveI : IsScalarTower R A (Carrier X s t) := ⟨fun r a z => by
    change f (r • a) z = r • f a z; rw [map_smul, LinearMap.smul_apply]⟩
  haveI : IsScalarTower R B (Carrier X s t) := ⟨fun r a z => by
    change f' (r • a) z = r • f' a z; rw [map_smul, LinearMap.smul_apply]⟩
  haveI : SMulCommClass A B (Carrier X s t) := ⟨fun a b z => by
    change f a (f' b z) = f' b (f a z)
    obtain ⟨u, rfl⟩ := hS.surjective a
    obtain ⟨v, rfl⟩ := hT.surjective b
    obtain ⟨x, rfl⟩ := cls_surjective z
    rw [hf, hf', hf, hf', lam_comm]⟩
  have hd : rel X s t ≤ (rel X s t).comap X.d := d_rel fun x => by rw [X.d_left, X.d_right]
  { X := Carrier X s t
    gr := dehomGr X s t
    internal := dehomGr_internal hS.mem hT.mem
    left_mem := fun {p _ _ a z} _ hz => by
      change f a z ∈ dehomGr X s t (p, ())
      obtain ⟨u, rfl⟩ := hS.surjective a
      refine mem_dehomGr_induction (p := fun z => f (πS u) z ∈ dehomGr X s t (p, ()))
        (by simp only [map_zero]; exact zero_mem _) (fun x y hx hy => by simp only [map_add]; exact add_mem hx hy)
        (fun n x hx => by simp only [hf]; exact lam_mem hS hT u hx) hz
    right_mem := fun {p _ _ a z} _ hz => by
      change f' a z ∈ dehomGr X s t (p, ())
      obtain ⟨u, rfl⟩ := hT.surjective a
      refine mem_dehomGr_induction (p := fun z => f' (πT u) z ∈ dehomGr X s t (p, ()))
        (by simp only [map_zero]; exact zero_mem _) (fun x y hx hy => by simp only [map_add]; exact add_mem hx hy)
        (fun n x hx => by simp only [hf']; exact lamR_mem hS hT u hx) hz
    d := onCls X.d hd
    d_left := fun a z => by
      change onCls X.d hd (f a z) = f a (onCls X.d hd z)
      obtain ⟨u, rfl⟩ := hS.surjective a
      obtain ⟨x, rfl⟩ := cls_surjective z
      rw [hf, onCls_cls, onCls_cls, hf, lam_d]
    d_right := fun a z => by
      change onCls X.d hd (f' a z) = f' a (onCls X.d hd z)
      obtain ⟨u, rfl⟩ := hT.surjective a
      obtain ⟨x, rfl⟩ := cls_surjective z
      rw [hf', onCls_cls, onCls_cls, hf', lamR_d]
    d_mem := fun {p _ z} hz => mem_dehomGr_induction (p := fun z => onCls X.d hd z ∈ dehomGr X s t (p + 1, ()))
      (by simp only [map_zero]; exact zero_mem _) (fun x y hx hy => by simp only [map_add]; exact add_mem hx hy)
      (fun n x hx => cls_mem (X.d_mem hx)) hz
    d_d := fun z => by
      obtain ⟨x, rfl⟩ := cls_surjective z
      rw [onCls_cls, onCls_cls, X.d_d, map_zero] }

end MathlibExt.DGBimodule
