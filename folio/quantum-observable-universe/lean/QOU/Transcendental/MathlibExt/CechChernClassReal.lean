import QOU.Transcendental.MathlibExt.CechChernClassReal.ExistsRealCocycleIff

/-!

The earlier steps of this file are a chain of modules under `CechChernClassReal/`, one
archimedean step each (issue #12834).

This file keeps the definitions, the algebraic and analytic-proof lemmas and the archimedean steps
they use (`circle_exp_pow`, `continuous_rootHom`, `rootHom_pow`, `kappa_val`, `kappa_eq_one_iff`,
`kappa_surjective`). The Kummer steps that follow (`continuous_kappa` through `exists_nthRoot_iff`)
are one per module, continuing the `CechChernClassReal/` chain after this file; import
`QOU.Transcendental.MathlibExt.CechChernClassReal.ExistsNthRootIff` for all of them.
-/

set_option autoImplicit false
universe w' w v u
open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension

/-! ### The Kummer sequence `μₙ → U(1) →ⁿ U(1)` -/

namespace Cech

variable (n : ℕ)

/-- The `n`-th roots of unity in `U(1)`, as the kernel of `z ↦ zⁿ`. -/
noncomputable abbrev rootsOfUnityCircle : Subgroup Circle := (powMonoidHom n : Circle →* Circle).ker

theorem mem_rootsOfUnityCircle (z : Circle) : z ∈ rootsOfUnityCircle n ↔ z ^ n = 1 :=
  MonoidHom.mem_ker

variable (X : Type) [TopologicalSpace X]

/-- **The Kummer sequence** `1 → C(-, μₙ) → C(-, U(1)) →ⁿ C(-, U(1))` of presheaves
on the opens of `X`, exact on every open set. -/
noncomputable def kummerExtension :
    PresheafCentralExtension (contPresheaf X (rootsOfUnityCircle n))
      (contPresheaf X Circle) (contPresheaf X Circle) where
  ι := postcomp X (rootsOfUnityCircle n).subtype continuous_subtype_val
  π := postcomp X (powMonoidHom n) (continuous_pow n)
  injective T f g h := by
    apply ContinuousMap.ext
    intro x
    exact Subtype.ext (congrArg (fun F : C(T.unop, Circle) => F x) h)
  exact T e := by
    constructor
    · intro he
      have hx : ∀ x : T.unop, sec e x ∈ rootsOfUnityCircle n := fun x =>
        (mem_rootsOfUnityCircle n _).2 (congrArg (fun F : C(T.unop, Circle) => F x) he)
      exact ⟨(⟨fun x => ⟨sec e x, hx x⟩, (sec e).continuous.subtype_mk _⟩ :
        C(T.unop, rootsOfUnityCircle n)), ContinuousMap.ext fun x => rfl⟩
    · rintro ⟨a, rfl⟩
      apply ContinuousMap.ext
      intro x
      exact (mem_rootsOfUnityCircle n _).1 (sec a x).2
  central T a e := contPresheaf_comm T _ _
  comm T x y := contPresheaf_comm T x y

theorem circle_exp_pow (s : ℝ) (m : ℕ) : Circle.exp s ^ m = Circle.exp (m * s) := by
  induction m with
  | zero => simp
  | succ m ih => rw [pow_succ, ih, ← Circle.exp_add]; push_cast; ring_nf

/-- `t ↦ exp(it/n)`, the `n`-th root of `exp(it)`. -/
noncomputable def rootHom : Multiplicative ℝ →* Circle where
  toFun t := Circle.exp (Multiplicative.toAdd t / n)
  map_one' := by simp
  map_mul' a b := by simp [add_div, Circle.exp_add]

theorem continuous_rootHom : Continuous (rootHom n) :=
  Circle.exp.continuous.comp (continuous_toAdd.div_const _)

variable [NeZero n]

theorem rootHom_pow (t : Multiplicative ℝ) : rootHom n t ^ n = realToCircle t := by
  change Circle.exp (Multiplicative.toAdd t / n) ^ n = Circle.exp (Multiplicative.toAdd t)
  rw [circle_exp_pow, mul_div_cancel₀ _ (Nat.cast_ne_zero.2 (NeZero.ne n))]

/-- `k ↦ exp(2πik/n)`, the reduction `ℤ → ℤ/n ≅ μₙ`. -/
noncomputable def kappa : Multiplicative ℤ →* rootsOfUnityCircle n where
  toFun k := ⟨rootHom n (intToReal k), by
    rw [mem_rootsOfUnityCircle, rootHom_pow, realToCircle_apply, toAdd_intToReal]
    exact Circle.exp_int_mul_two_pi _⟩
  map_one' := by ext1; simp
  map_mul' a b := by ext1; simp

theorem kappa_val (k : Multiplicative ℤ) :
    ((kappa n k : rootsOfUnityCircle n) : Circle) = rootHom n (intToReal k) := rfl

/-- `κ(k) = 1` iff `n ∣ k`: `κ` is reduction mod `n`. -/
theorem kappa_eq_one_iff (k : Multiplicative ℤ) :
    kappa n k = 1 ↔ (n : ℤ) ∣ Multiplicative.toAdd k := by
  have hn : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.2 (NeZero.ne n)
  have hpi : (2 * Real.pi) ≠ 0 := by positivity
  rw [← Subtype.coe_inj, kappa_val, OneMemClass.coe_one]
  change Circle.exp (Multiplicative.toAdd (intToReal k) / n) = 1 ↔ _
  rw [toAdd_intToReal, Circle.exp_eq_one]
  constructor
  · rintro ⟨m, hm⟩
    refine ⟨m, ?_⟩
    have : ((Multiplicative.toAdd k : ℤ) : ℝ) = n * m := by
      field_simp at hm; linarith [hm]
    exact_mod_cast this
  · rintro ⟨m, hm⟩
    refine ⟨m, ?_⟩
    rw [hm]; push_cast; field_simp

variable {X} {I : Type} {U : I → Opens X}
  (γ : PresheafOfGroups.OneCocycle (contPresheaf X Circle) U)
  (ξ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) U)
  (hξ : IsRealLift γ ξ)

/-- The local `n`-th root `exp(iξ/n)` of a real lift `ξ` of `γ`. -/
noncomputable def localRoot : PresheafOfGroups.OneCochain (contPresheaf X Circle) U :=
  mapOneCochain (postcomp X (rootHom n) (continuous_rootHom n)) ξ

omit [NeZero n] in
theorem roots_pow_eq_one (V : (Opens X)ᵒᵖ) (w : (contPresheaf X (rootsOfUnityCircle n)).obj V) :
    w ^ n = 1 :=
  ContinuousMap.ext fun x => Subtype.ext ((mem_rootsOfUnityCircle n _).1 (sec w x).2)

/-- Every `n`-th root of unity in `U(1)` is `exp(2πik/n)` for some integer `k`. -/
theorem kappa_surjective : Function.Surjective (kappa n) := by
  intro z
  have hn : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.2 (NeZero.ne n)
  have hz : (z : Circle) ^ n = 1 := (mem_rootsOfUnityCircle n _).1 z.2
  set t := Complex.arg (z : Circle)
  have hzt : Circle.exp t = z := Circle.exp_arg z
  rw [← hzt, circle_exp_pow, Circle.exp_eq_one] at hz
  obtain ⟨m, hm⟩ := hz
  refine ⟨Multiplicative.ofAdd m, Subtype.ext ?_⟩
  rw [kappa_val, ← hzt]
  change Circle.exp (Multiplicative.toAdd (intToReal (Multiplicative.ofAdd m)) / n) = _
  rw [toAdd_intToReal, toAdd_ofAdd]
  congr 1
  field_simp
  linarith [hm]

instance : Finite (rootsOfUnityCircle n) := by
  refine Finite.of_surjective (fun r : Fin n => kappa n (Multiplicative.ofAdd (r : ℤ))) ?_
  intro z
  obtain ⟨k, rfl⟩ := kappa_surjective n z
  have hpos : (0 : ℤ) < n := by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne n)
  set m := Multiplicative.toAdd k
  have h0 : 0 ≤ m % n := Int.emod_nonneg _ hpos.ne'
  have h1 : m % n < n := Int.emod_lt_of_pos _ hpos
  refine ⟨⟨(m % n).toNat, by omega⟩, ?_⟩
  simp only
  rw [Int.toNat_of_nonneg h0]
  have hk : k = Multiplicative.ofAdd (m % n) * Multiplicative.ofAdd (n * (m / n)) := by
    apply Multiplicative.toAdd.injective
    simp only [toAdd_mul, toAdd_ofAdd]
    exact (Int.emod_add_mul_ediv m n).symm
  rw [hk, map_mul, (kappa_eq_one_iff n (Multiplicative.ofAdd ((n : ℤ) * (m / n)))).2
    ⟨m / n, rfl⟩, mul_one]

instance : DiscreteTopology (rootsOfUnityCircle n) := Finite.instDiscreteTopology

/-- A set-theoretic (hence, `μₙ` being discrete, continuous) section of `κ`. -/
noncomputable def kappaSection : rootsOfUnityCircle n → Multiplicative ℤ :=
  Function.surjInv (kappa_surjective n)

/-- Lift a `μₙ`-valued 1-cochain to an integer 1-cochain through `κ`. -/
noncomputable def liftRootsCochain
    (α : PresheafOfGroups.OneCochain (contPresheaf X (rootsOfUnityCircle n)) U) :
    PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℤ)) U where
  ev i j T a b := (⟨kappaSection n, continuous_of_discreteTopology⟩ :
      C(rootsOfUnityCircle n, Multiplicative ℤ)).comp (sec (α.ev i j a b))
  ev_precomp i j T T' φ a b := by
    rw [← α.ev_precomp]; rfl

/-- Integer division by `n`, as a continuous self-map of the discrete group `ℤ`. -/
def divN : C(Multiplicative ℤ, Multiplicative ℤ) :=
  ⟨fun k => Multiplicative.ofAdd (Multiplicative.toAdd k / n), continuous_of_discreteTopology⟩

end Cech

end CentralExtension
