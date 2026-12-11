import QOU.Transcendental.MathlibExt.CechChernClassReal.ExistsRealCocycleIff

/-!

The earlier steps of this file are a chain of modules under `CechChernClassReal/`, one
archimedean step each (issue #12834).

Archimedean step: T1 exists_nthRoot_iff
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

theorem continuous_kappa : Continuous (kappa n) := continuous_of_discreteTopology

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

include hξ in
theorem localRoot_lift (i j : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j) :
    (kummerExtension n X).π.app (op T) ((localRoot n ξ).ev i j a b) = γ.ev i j a b := by
  rw [← hξ i j a b]
  apply ContinuousMap.ext
  intro x
  exact rootHom_pow n _

/-- **Kummer relation (cochain level).** The `μₙ`-obstruction of `γ` for the local
`n`-th roots `exp(iξ/n)` is the reduction mod `n` of the Chern cochain:
`obstrₙ(γ) = κ ∘ c₁(γ)`, with `κ(k) = exp(2πik/n)`. -/
theorem kummer_obstruction (i j k : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j)
    (c : T ⟶ U k) :
    ((kummerExtension n X).obstruction γ (localRoot n ξ) (localRoot_lift n γ ξ hξ)).ev
        i j k a b c =
      (postcomp X (kappa n) (continuous_kappa n)).app _ ((chernClass γ ξ hξ).ev i j k a b c) :=
  (expExtension X).obstruction_map γ ξ hξ (kummerExtension n X)
    (postcomp X (kappa n) (continuous_kappa n)) (postcomp X (rootHom n) (continuous_rootHom n))
    (fun _ _ => rfl) γ (localRoot_lift n γ ξ hξ) i j k a b c

omit [NeZero n] in
theorem kummer_π_apply (V : (Opens X)ᵒᵖ) (η : (contPresheaf X Circle).obj V) :
    (kummerExtension n X).π.app V η = η ^ n := rfl

omit [NeZero n] in
theorem roots_pow_eq_one (V : (Opens X)ᵒᵖ) (w : (contPresheaf X (rootsOfUnityCircle n)).obj V) :
    w ^ n = 1 :=
  ContinuousMap.ext fun x => Subtype.ext ((mem_rootsOfUnityCircle n _).1 (sec w x).2)

/-- **`n`-th roots from divisibility.** If `c₁(γ)` is `n`-divisible modulo
integer coboundaries, `c₁ = δβ + n·θ`, then `γ` has an `n`-th root: a
`U(1)`-valued 1-**cocycle** `η` with `ηⁿ = γ`. -/
theorem exists_nthRoot_of_dvd
    (h : ∃ (β : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℤ)) U)
      (θ : TwoCochain U (contPresheaf X (Multiplicative ℤ))),
      ∀ (i j k : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j) (c : T ⟶ U k),
        (chernClass γ ξ hξ).ev i j k a b c =
          β.ev i j a b * β.ev j k b c * (β.ev i k a c)⁻¹ * θ.ev i j k a b c ^ n) :
    ∃ η : PresheafOfGroups.OneCocycle (contPresheaf X Circle) U,
      ∀ (i j : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j),
        η.ev i j a b ^ n = γ.ev i j a b := by
  obtain ⟨β, θ, hβθ⟩ := h
  have := ((kummerExtension n X).exists_lift_iff γ (localRoot n ξ)
    (localRoot_lift n γ ξ hξ)).2
    ⟨mapOneCochain (postcomp X (kappa n) (continuous_kappa n)) β, fun i j k T a b c => by
      rw [kummer_obstruction n γ ξ hξ, hβθ, map_mul, map_pow, roots_pow_eq_one, mul_one]
      simp only [mapOneCochain, map_mul, map_inv]⟩
  obtain ⟨η, hη⟩ := this
  exact ⟨η, fun i j T a b => (kummer_π_apply n _ _).symm.trans (hη i j a b)⟩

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

theorem kappa_kappaSection (z : rootsOfUnityCircle n) : kappa n (kappaSection n z) = z :=
  Function.surjInv_eq _ z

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

/-- **Kummer criterion.** `γ` has an `n`-th root — a `U(1)`-valued 1-cocycle `η`
with `ηⁿ = γ` — **iff** `c₁(γ)` is `n`-divisible modulo integer coboundaries,
`c₁ = δβ + n·θ` with `β` an integer 1-cochain and `θ` an integer 2-cochain. -/
theorem exists_nthRoot_iff :
    (∃ η : PresheafOfGroups.OneCocycle (contPresheaf X Circle) U,
      ∀ (i j : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j),
        η.ev i j a b ^ n = γ.ev i j a b) ↔
    ∃ (β : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℤ)) U)
      (θ : TwoCochain U (contPresheaf X (Multiplicative ℤ))),
      ∀ (i j k : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j) (c : T ⟶ U k),
        (chernClass γ ξ hξ).ev i j k a b c =
          β.ev i j a b * β.ev j k b c * (β.ev i k a c)⁻¹ * θ.ev i j k a b c ^ n := by
  refine ⟨fun ⟨η, hη⟩ => ?_, exists_nthRoot_of_dvd n γ ξ hξ⟩
  obtain ⟨α, hα⟩ := ((kummerExtension n X).exists_lift_iff γ (localRoot n ξ)
    (localRoot_lift n γ ξ hξ)).1 ⟨η, fun i j T a b => (kummer_π_apply n _ _).trans (hη i j a b)⟩
  set β := liftRootsCochain n α
  -- `d := c₁ · (δβ)⁻¹` is pointwise divisible by `n`.
  let d : ∀ (i j k : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j) (c : T ⟶ U k),
      (contPresheaf X (Multiplicative ℤ)).obj (op T) := fun i j k T a b c =>
    (chernClass γ ξ hξ).ev i j k a b c * (β.ev i j a b * β.ev j k b c * (β.ev i k a c)⁻¹)⁻¹
  have hκβ : ∀ (i j : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j),
      (postcomp X (kappa n) (continuous_kappa n)).app _ (β.ev i j a b) = α.ev i j a b := by
    intro i j T a b
    exact ContinuousMap.ext fun x => kappa_kappaSection n _
  have hd : ∀ (i j k : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j) (c : T ⟶ U k)
      (x : T), (n : ℤ) ∣ Multiplicative.toAdd (sec (d i j k a b c) x) := by
    intro i j k T a b c x
    have h1 : (postcomp X (kappa n) (continuous_kappa n)).app _ (d i j k a b c) = 1 := by
      simp only [d, map_mul, map_inv, hκβ]
      rw [← kummer_obstruction n γ ξ hξ, hα]
      group
    rw [← kappa_eq_one_iff]
    exact congrArg (fun F : C(T, rootsOfUnityCircle n) => F x) h1
  let θ : TwoCochain U (contPresheaf X (Multiplicative ℤ)) :=
    { ev := fun i j k T a b c => (divN n).comp (sec (d i j k a b c))
      ev_precomp := by
        intro i j k T T' φ a b c
        have : (contPresheaf X (Multiplicative ℤ)).map φ.op (d i j k a b c) =
            d i j k (φ ≫ a) (φ ≫ b) (φ ≫ c) := by
          simp only [d, map_mul, map_inv, TwoCochain.ev_precomp,
            PresheafOfGroups.OneCochain.ev_precomp]
        rw [← this]; rfl }
  refine ⟨β, θ, fun i j k T a b c => ?_⟩
  have hθ : θ.ev i j k a b c ^ n = d i j k a b c := by
    apply ContinuousMap.ext
    intro x
    apply Multiplicative.toAdd.injective
    change Multiplicative.toAdd ((Multiplicative.ofAdd
      (Multiplicative.toAdd (sec (d i j k a b c) x) / n)) ^ n) = _
    rw [toAdd_pow, toAdd_ofAdd, nsmul_eq_mul, mul_comm]
    exact Int.ediv_mul_cancel (hd i j k a b c x)
  rw [hθ]
  simp only [d]
  rw [contPresheaf_comm _ ((chernClass γ ξ hξ).ev i j k a b c)]
  group

end Cech

end CentralExtension
