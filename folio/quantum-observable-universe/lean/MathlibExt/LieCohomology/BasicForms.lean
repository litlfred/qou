import MathlibExt.LieCohomology.CountDimension
import MathlibExt.LieCohomology.PairDimension

/-!
# Invariant forms that vanish on a fixed vector

Let `P` be an `R`-module with sets `D` of derivations and `A` of substitutions, and let `z ∈ P` be
killed by `D` and fixed by `A`. The invariant forms that vanish as soon as one argument is `z`
(`basicAlt`) are the invariant forms on the quotient `P / R z`. If there is an invariant linear form
`τ` with `τ z = 1`, and the count for `P` is `(1 + X) ψ`, then the count for these forms is `ψ`
(`HasCount.finrank_basicAlt`).

In the example of a product of cones of positive definite operators, `z` is the tangent vector of
the scalars, and `basicAlt` consists of the forms that come from the quotient by the scalars.
-/

set_option autoImplicit false

namespace LieCohomology

universe u

variable {R : Type*} [CommRing R] {P : Type u} [AddCommGroup P] [Module R P]

/-- The invariant forms that vanish when an argument is `z`. -/
def basicAlt (D A : Set (P →ₗ[R] P)) (z : P) (n : ℕ) (M : Type*) [AddCommGroup M] [Module R M] :
    Submodule R (P [⋀^Fin n]→ₗ[R] M) where
  carrier := {f | f ∈ invAlt R D A n M ∧ ∀ v i, v i = z → f v = 0}
  add_mem' h h' := ⟨add_mem h.1 h'.1, fun v i hv => by
    rw [AlternatingMap.add_apply, h.2 v i hv, h'.2 v i hv, add_zero]⟩
  zero_mem' := ⟨zero_mem _, fun _ _ _ => rfl⟩
  smul_mem' c _ h := ⟨Submodule.smul_mem _ c h.1, fun v i hv =>
    (congrArg (c • ·) (h.2 v i hv)).trans (smul_zero c)⟩

/-- A linear form `τ` with `τ z = 1`, such that `z` and `τ` are invariant. -/
structure IsSplitVector (D A : Set (P →ₗ[R] P)) (z : P) (τ : P →ₗ[R] R) : Prop where
  apply_eq_one : τ z = 1
  der_apply : ∀ d ∈ D, d z = 0
  subst_apply : ∀ a ∈ A, a z = z
  form_der : ∀ d ∈ D, ∀ y, τ (d y) = 0
  form_subst : ∀ a ∈ A, ∀ y, τ (a y) = τ y

namespace IsSplitVector

variable {D A : Set (P →ₗ[R] P)} {z : P} {τ : P →ₗ[R] R} (h : IsSplitVector D A z τ)

/-- The maps in a set that preserve the kernel of `τ`, restricted to the kernel. -/
def restrictSet (E : Set (P →ₗ[R] P)) (τ : P →ₗ[R] R) :
    Set (LinearMap.ker τ →ₗ[R] LinearMap.ker τ) := {d' | ∃ d ∈ E, ∀ y, (d' y : P) = d y}

include h in
/-- The projection to the kernel of `τ` along `z`. -/
def proj : P →ₗ[R] LinearMap.ker τ :=
  (LinearMap.id - τ.smulRight z).codRestrict _ fun y => by
    rw [LinearMap.mem_ker, LinearMap.sub_apply, map_sub, LinearMap.smulRight_apply, map_smul,
      h.apply_eq_one, smul_eq_mul, mul_one]
    exact sub_self _

theorem coe_proj (y : P) : (h.proj y : P) = y - τ y • z := rfl

theorem proj_coe (y : LinearMap.ker τ) : h.proj y = y := Subtype.ext <| by
  rw [coe_proj, LinearMap.mem_ker.mp y.2, zero_smul, sub_zero]

theorem proj_self : h.proj z = 0 := Subtype.ext <| by
  rw [coe_proj, h.apply_eq_one, one_smul, sub_self]; rfl

theorem proj_der {d : P →ₗ[R] P} (hd : d ∈ D) {d' : LinearMap.ker τ →ₗ[R] LinearMap.ker τ}
    (h' : ∀ y, (d' y : P) = d y) (y : P) : h.proj (d y) = d' (h.proj y) := Subtype.ext <| by
  rw [h', coe_proj, coe_proj, h.form_der d hd, zero_smul, sub_zero, map_sub, map_smul,
    h.der_apply d hd, smul_zero, sub_zero]

theorem proj_subst {a : P →ₗ[R] P} (ha : a ∈ A) {a' : LinearMap.ker τ →ₗ[R] LinearMap.ker τ}
    (h' : ∀ y, (a' y : P) = a y) (y : P) : h.proj (a y) = a' (h.proj y) := Subtype.ext <| by
  rw [h', coe_proj, coe_proj, h.form_subst a ha, map_sub, map_smul, h.subst_apply a ha]

include h in
theorem exists_der {d : P →ₗ[R] P} (hd : d ∈ D) : ∃ d' : LinearMap.ker τ →ₗ[R] LinearMap.ker τ,
    d' ∈ restrictSet D τ ∧ ∀ y, (d' y : P) = d y :=
  ⟨d.restrict fun y _ => h.form_der d hd y, ⟨d, hd, fun _ => rfl⟩, fun _ => rfl⟩

include h in
theorem exists_subst {a : P →ₗ[R] P} (ha : a ∈ A) : ∃ a' : LinearMap.ker τ →ₗ[R] LinearMap.ker τ,
    a' ∈ restrictSet A τ ∧ ∀ y, (a' y : P) = a y :=
  ⟨a.restrict fun y hy => (h.form_subst a ha y).trans hy, ⟨a, ha, fun _ => rfl⟩, fun _ => rfl⟩

variable (M : Type*) [AddCommGroup M] [Module R M]

/-- The forms that vanish on `z` are the forms on the kernel of `τ`. -/
def basicEquiv (n : ℕ) :
    basicAlt D A z n M ≃ₗ[R] invAlt R (restrictSet D τ) (restrictSet A τ) n M where
  toFun f := ⟨f.1.compLinearMap (LinearMap.ker τ).subtype, by
    obtain ⟨f, ⟨h₁, h₂⟩, -⟩ := f
    refine ⟨?_, ?_⟩
    · rintro d' ⟨d, hd, h'⟩
      ext v
      have := DFunLike.congr_fun (h₁ d hd) fun i => (v i : P)
      rw [sumUpdate_apply] at this ⊢
      refine (Finset.sum_congr rfl fun i _ => congrArg f (funext fun j => ?_)).trans this
      rcases eq_or_ne j i with rfl | hj
      · simpa using h' (v j)
      · simp [hj]
    · rintro a' ⟨a, ha, h'⟩
      ext v
      exact (congrArg f (funext fun i => h' (v i))).trans
        (DFunLike.congr_fun (h₂ a ha) fun i => (v i : P))⟩
  invFun g := ⟨g.1.compLinearMap h.proj, by
    obtain ⟨g, h₁, h₂⟩ := g
    refine ⟨⟨fun d hd => ?_, fun a ha => ?_⟩, fun v i hv => ?_⟩
    · obtain ⟨d', hd', h'⟩ := h.exists_der hd
      ext v
      have := DFunLike.congr_fun (h₁ d' hd') fun i => h.proj (v i)
      rw [sumUpdate_apply] at this ⊢
      refine (Finset.sum_congr rfl fun i _ => congrArg g (funext fun j => ?_)).trans this
      rcases eq_or_ne j i with rfl | hj
      · simpa using h.proj_der hd h' (v j)
      · simp [hj]
    · obtain ⟨a', ha', h'⟩ := h.exists_subst ha
      ext v
      exact (congrArg g (funext fun i => h.proj_subst ha h' (v i))).trans
        (DFunLike.congr_fun (h₂ a' ha') fun i => h.proj (v i))
    · exact g.map_coord_zero i (by rw [hv, h.proj_self])⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  left_inv f := Subtype.ext <| by
    obtain ⟨f, hf, h₀⟩ := f
    ext v
    change f (fun i => v i - τ (v i) • z) = f v
    -- replace the arguments one at a time
    have : ∀ s : Finset (Fin n), f (fun i => if i ∈ s then v i - τ (v i) • z else v i) = f v := by
      intro s
      induction s using Finset.induction_on with
      | empty => simp
      | insert j s hj ih =>
        rw [← ih]
        have e₁ : (fun i => if i ∈ insert j s then v i - τ (v i) • z else v i) =
            Function.update (fun i => if i ∈ s then v i - τ (v i) • z else v i) j
              (v j - τ (v j) • z) := by
          funext i
          rcases eq_or_ne i j with rfl | hi
          · simp
          · simp [hi]
        have e₂ : Function.update (fun i => if i ∈ s then v i - τ (v i) • z else v i) j (v j) =
            fun i => if i ∈ s then v i - τ (v i) • z else v i := by
          rw [Function.update_eq_self_iff, if_neg hj]
        rw [e₁, f.map_update_sub, e₂, f.map_update_smul, h₀ _ j (Function.update_self ..),
          smul_zero, sub_zero]
    simpa using this Finset.univ
  right_inv g := Subtype.ext <| by
    ext v
    exact congrArg g.1 (funext fun i => h.proj_coe (v i))

include h in
/-- The line through `z`. -/
def spanEquiv : Submodule.span R {z} ≃ₗ[R] R :=
  LinearEquiv.ofLinear (τ ∘ₗ Submodule.subtype _)
    (LinearMap.toSpanSingleton R _ ⟨z, Submodule.mem_span_singleton_self z⟩)
    (LinearMap.ext_ring (by
      change τ ((1 : R) • z) = 1
      rw [one_smul, h.apply_eq_one]))
    (LinearMap.ext fun x => by
      obtain ⟨x, hx⟩ := x
      obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.mp hx
      refine Subtype.ext ?_
      change τ (c • z) • z = c • z
      rw [map_smul, h.apply_eq_one, smul_eq_mul, mul_one])

/-- `P = R z ⊕ ker τ`. -/
def splitEquiv : P ≃ₗ[R] Submodule.span R {z} × LinearMap.ker τ :=
  LinearEquiv.ofLinear
    ((τ.smulRight (⟨z, Submodule.mem_span_singleton_self z⟩ : Submodule.span R {z})).prod h.proj)
    ((Submodule.span R {z}).subtype.coprod (LinearMap.ker τ).subtype)
    (LinearMap.ext fun w => by
      obtain ⟨⟨x, hx⟩, y⟩ := w
      obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.mp hx
      have h₁ : τ (c • z + y) = c := by
        rw [map_add, map_smul, h.apply_eq_one, LinearMap.mem_ker.mp y.2, add_zero, smul_eq_mul,
          mul_one]
      refine Prod.ext (Subtype.ext ?_) (Subtype.ext ?_)
      · change τ (c • z + y) • z = c • z
        rw [h₁]
      · change c • z + (y : P) - τ (c • z + y) • z = y
        rw [h₁, add_sub_cancel_left])
    (LinearMap.ext fun y => add_sub_cancel (τ y • z) y)

variable {M : Type u} [AddCommGroup M] [Module R M]

include h in
/-- The invariant forms on `P`, in terms of those that vanish on `z`. -/
theorem nonempty_invAlt_equiv (hD : 0 ∈ D) (hA : LinearMap.id ∈ A) (n : ℕ) :
    Nonempty (invAlt R D A n M ≃ₗ[R] ((a : Finset.antidiagonal n) →
      Fin (PowerSeries.coeff a.1.1 (1 + PowerSeries.X)) → basicAlt D A z a.1.2 M)) := by
  have hm : ∀ {d : P →ₗ[R] P} {d₀ : Submodule.span R {z} →ₗ[R] Submodule.span R {z}}
      {d' : LinearMap.ker τ →ₗ[R] LinearMap.ker τ},
      (∀ y, (τ (d y)) • z = d₀ ⟨τ y • z, Submodule.smul_mem _ _
        (Submodule.mem_span_singleton_self z)⟩) → (∀ y, h.proj (d y) = d' (h.proj y)) →
        h.splitEquiv.toLinearMap ∘ₗ d = d₀.prodMap d' ∘ₗ h.splitEquiv.toLinearMap :=
    fun h₁ h₂ => LinearMap.ext fun y => Prod.ext (Subtype.ext (h₁ y)) (h₂ y)
  obtain ⟨e⟩ := nonempty_invAlt_congr (S := R) (M := M) (D' := D) (A' := A)
    (D := Set.image2 LinearMap.prodMap {(0 : Submodule.span R {z} →ₗ[R] _)} (restrictSet D τ))
    (A := Set.image2 LinearMap.prodMap {(LinearMap.id : Submodule.span R {z} →ₗ[R] _)}
      (restrictSet A τ)) h.splitEquiv
    (by
      rintro _ ⟨_, rfl, d', ⟨d, hd, h'⟩, rfl⟩
      exact ⟨d, hd, hm (fun y => by rw [h.form_der d hd, zero_smul]; rfl)
        (h.proj_der hd h')⟩)
    (fun d hd => by
      obtain ⟨d', hd', h'⟩ := h.exists_der hd
      exact ⟨_, ⟨0, rfl, d', hd', rfl⟩, hm
        (fun y => by rw [h.form_der d hd, zero_smul]; rfl) (h.proj_der hd h')⟩)
    (by
      rintro _ ⟨_, rfl, a', ⟨a, ha, h'⟩, rfl⟩
      exact ⟨a, ha, hm (fun y => by rw [h.form_subst a ha]; rfl) (h.proj_subst ha h')⟩)
    (fun a ha => by
      obtain ⟨a', ha', h'⟩ := h.exists_subst ha
      exact ⟨_, ⟨_, rfl, a', ha', rfl⟩, hm
        (fun y => by rw [h.form_subst a ha]; rfl) (h.proj_subst ha h')⟩) n
  have e' := invAltKunneth (M := M) R (Set.mem_singleton (0 : Submodule.span R {z} →ₗ[R] _))
    (show 0 ∈ restrictSet D τ from ⟨0, hD, fun _ => rfl⟩) (Set.mem_singleton LinearMap.id)
    (show LinearMap.id ∈ restrictSet A τ from ⟨_, hA, fun _ => rfl⟩) n
  have hl : HasCount R {(0 : Submodule.span R {z} →ₗ[R] Submodule.span R {z})} {LinearMap.id} n
      (1 + PowerSeries.X) := hasCount_line h.spanEquiv
  have e'' := fun a : Finset.antidiagonal n =>
    hl a.1.1 (Finset.HasAntidiagonal.antidiagonal.fst_le a.2) (invAlt R (restrictSet D τ) (restrictSet A τ) a.1.2 M)
  exact ⟨e.trans (e'.trans (LinearEquiv.piCongrRight fun a => (e'' a).some.trans
    (LinearEquiv.piCongrRight fun _ => (h.basicEquiv M a.1.2).symm)))⟩

end IsSplitVector

/-- **Ranks of modules of invariant forms that vanish on `z`.** -/
theorem HasCount.finrank_basicAlt [IsDomain R] [IsPrincipalIdealRing R] {S : Type*} [CommRing S]
    [Algebra R S] [Module.Free R S] [Module.Finite R S] [Nontrivial S] {D A : Set (P →ₗ[R] P)}
    {N : ℕ} {ψ : PowerSeries ℕ} (hc : HasCount S D A N ((1 + PowerSeries.X) * ψ)) {z : P}
    {τ : P →ₗ[R] R} (h : IsSplitVector D A z τ) (hD : 0 ∈ D) (hA : LinearMap.id ∈ A) {n : ℕ}
    (hn : n ≤ N) (F : Type u) [AddCommGroup F] [Module R F] [Module.Free R F] [Module.Finite R F] :
    Module.Finite R (basicAlt D A z n F) ∧
      Module.finrank R (basicAlt D A z n F) = PowerSeries.coeff n ψ * Module.finrank R F :=
  finrank_of_antidiagonal (W := fun n => invAlt R D A n F) (V := fun n => basicAlt D A z n F)
    (h.nonempty_invAlt_equiv hD hA)
    (fun n hn => by
      obtain ⟨h₁, h₂, -⟩ := hc.finrank_invAlt hn F
      exact ⟨h₂, noZeroSMulDivisors_iff_right_eq_zero_of_smul.mpr fun r hr m hm =>
        Module.IsTorsionFree.isSMulRegular (IsRegular.of_ne_zero hr) (show r • m = r • 0 by rw [hm, smul_zero])⟩)
    (fun n hn => (hc.finrank_invAlt hn F).2.2) hn

end LieCohomology
