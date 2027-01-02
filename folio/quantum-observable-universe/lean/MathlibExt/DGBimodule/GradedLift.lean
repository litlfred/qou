import MathlibExt.DGBimodule.ExtFinite

/-!
# A finitely generated module at `s = 1` comes from a graded module

`exists_graded_lift`: for a finitely generated `A`-module `M` there is a finitely generated graded `S`-module `C` with
`C / (s - 1) C = M`, on which `s` acts injectively.
-/

set_option autoImplicit false

open DirectSum

noncomputable section

namespace MathlibExt.DGBimodule

universe u v

section

variable {R S : Type u} {G : Type v} [CommRing R] [Ring S] [Algebra R S] [AddCommGroup G] [DecidableEq G]
  {𝒮 : G → Submodule R S}

/-- The quotient by a graded submodule. -/
def GrMod.quot (M : GrMod 𝒮) (K : Submodule S M.X) (hK : ∀ g, ∀ x ∈ K, proj M.internal g x ∈ K) : GrMod 𝒮 where
  X := M.X ⧸ K
  gr g := (M.gr g).map (K.mkQ.restrictScalars R)
  internal := by
    refine isInternal_of_proj ?_ (fun g => (K.restrictScalars R).mapQ (K.restrictScalars R) (proj M.internal g) (hK g))
      ?_ ?_
    · rw [← Submodule.map_iSup, M.internal.submodule_iSup_eq_top, Submodule.map_top, LinearMap.range_eq_top]
      exact K.mkQ_surjective
    · rintro g _ ⟨x, hx, rfl⟩
      exact congrArg K.mkQ (proj_same _ hx)
    · rintro g g' hg _ ⟨x, hx, rfl⟩
      exact (congrArg K.mkQ (proj_ne _ hg hx)).trans (map_zero _)
  smul_mem := by
    rintro g h a _ ha ⟨x, hx, rfl⟩
    exact ⟨a • x, M.smul_mem ha hx, map_smul K.mkQ a x⟩

end

variable {R S A : Type u} [CommRing R] [Ring S] [Algebra R S] [Ring A] [Algebra R A] {𝒮 : ℤ → Submodule R S} {s : S}
  {πS : S →ₐ[R] A}

/-- **A finitely generated module over `A` comes from a finitely generated graded module over `S`.** -/
theorem exists_graded_lift (hS : IsPointOne 𝒮 s πS) (M : Type u) [AddCommGroup M] [Module R M] [Module A M]
    [IsScalarTower R A M] [Module.Finite A M] : ∃ C : GrMod 𝒮, Module.Finite S C.X ∧ ∃ π : C.X →ₗ[R] M,
      Function.Surjective π ∧ (∀ (u : S) c, π (u • c) = πS u • π c) ∧ (∀ c, π c = 0 → ∃ c', c = s • c' - c') ∧
      (∀ g, ∀ c ∈ C.gr g, π c = 0 → c = 0) ∧ ∀ g, 𝒮 g = ⊥ → C.gr g = ⊥ := by
  obtain ⟨n, p, hp⟩ := Module.Finite.exists_fin' A M
  let F := GrMod.pi hS.graded n
  -- evaluation at `s = 1`
  let e : F.X →ₗ[R] M := p.restrictScalars R ∘ₗ LinearMap.pi fun i => πS.toLinearMap ∘ₗ LinearMap.proj i
  have he : ∀ (u : S) (x : F.X), e (u • x) = πS u • e x := fun u x => by
    change p _ = πS u • p _
    rw [← map_smul]; exact congrArg p (funext fun i => map_mul πS u (x i))
  have hes : Function.Surjective e := fun m => by
    obtain ⟨a, rfl⟩ := hp m
    choose u hu using fun i => hS.surjective (a i)
    exact ⟨u, congrArg p (funext hu)⟩
  let K : Submodule S F.X :=
    { carrier := {x | ∀ g, e (proj F.internal g x) = 0}
      add_mem' := fun hx hy g => by rw [map_add]; erw [map_add]; rw [hx g, hy g, add_zero]
      zero_mem' := fun g => by rw [map_zero]; erw [map_zero]
      smul_mem' := fun a x hx => by
        refine induction hS.graded.internal (p := fun a => ∀ g, e (proj F.internal g (a • x)) = 0)
          (fun g => by rw [zero_smul, map_zero]; erw [map_zero])
          (fun a b ha hb g => by rw [add_smul, map_add]; erw [map_add]; rw [ha, hb, add_zero]) (fun k a ha g => ?_) a
        have := F.proj_smul ha (g - k) x
        rw [add_sub_cancel] at this
        rw [this]; exact (he a _).trans (by rw [hx, smul_zero]) }
  have hK : ∀ g, ∀ x ∈ K, proj F.internal g x ∈ K := fun g x hx g' => by
    by_cases h : g = g'
    · subst h; rw [proj_same _ (proj_mem _ _ _)]; exact hx g
    · rw [proj_ne _ h (proj_mem _ _ _), map_zero]
  have hKe : K.restrictScalars R ≤ LinearMap.ker e := fun x hx => by
    obtain ⟨σ, hσ⟩ := exists_sum F.internal x
    rw [LinearMap.mem_ker, hσ, map_sum]
    exact Finset.sum_eq_zero fun g _ => hx g
  haveI : Module.Finite S F.X := inferInstanceAs (Module.Finite S (Fin n → S))
  refine ⟨F.quot K hK, inferInstanceAs (Module.Finite S (F.X ⧸ K)), (K.restrictScalars R).liftQ e hKe, fun m => ?_,
    fun u c => ?_, fun c hc => ?_, ?_, fun g hg => ?_⟩
  · obtain ⟨x, rfl⟩ := hes m
    exact ⟨K.mkQ x, rfl⟩
  · obtain ⟨x, rfl⟩ := K.mkQ_surjective c
    exact he u x
  · obtain ⟨x, rfl⟩ := K.mkQ_surjective c
    have hc : e x = 0 := hc
    have key : ∀ x : F.X, ∃ N : ℤ, ∀ m ≥ N, ∃ x' ∈ F.gr m, ∃ y : F.X, x = x' + (s • y - y) := by
      refine induction F.internal ⟨0, fun m _ => ⟨0, zero_mem _, 0, by rw [smul_zero, sub_zero, add_zero]⟩⟩ ?_ ?_
      · rintro a b ⟨N, hN⟩ ⟨N', hN'⟩
        refine ⟨max N N', fun m hm => ?_⟩
        obtain ⟨x', h1, y, rfl⟩ := hN m (le_trans (le_max_left _ _) hm)
        obtain ⟨x'', h1', y', rfl⟩ := hN' m (le_trans (le_max_right _ _) hm)
        exact ⟨x' + x'', add_mem h1 h1', y + y', by rw [smul_add]; abel⟩
      · intro g x hx
        refine ⟨g, fun m hm => ?_⟩
        obtain ⟨k, hk⟩ := Int.eq_ofNat_of_zero_le (sub_nonneg.2 hm)
        obtain rfl : m = k + g := by omega
        refine ⟨s ^ k • x, F.smul_mem (hS.pow_mem k) hx, -∑ i ∈ Finset.range k, s ^ i • x, ?_⟩
        have : s • ∑ i ∈ Finset.range k, s ^ i • x - ∑ i ∈ Finset.range k, s ^ i • x = s ^ k • x - x := by
          rw [Finset.smul_sum, ← Finset.sum_sub_distrib]
          have h2 := Finset.sum_range_sub (fun i => s ^ i • x) k
          rw [pow_zero, one_smul] at h2
          rw [← h2]; exact Finset.sum_congr rfl fun i _ => by rw [smul_smul, ← pow_succ']
        rw [smul_neg, sub_neg_eq_add, neg_add_eq_sub, ← neg_sub (s • _), this]; abel
    obtain ⟨N, hN⟩ := key x
    obtain ⟨x', h1, y, rfl⟩ := hN N le_rfl
    refine ⟨K.mkQ y, ?_⟩
    have h0 : e x' = 0 := by
      rw [map_add, map_sub, he, hS.map_eq, one_smul, sub_self, add_zero] at hc; exact hc
    have hx' : K.mkQ x' = 0 := (Submodule.Quotient.mk_eq_zero _).2 fun g => by
      by_cases h : N = g
      · subst h; rw [proj_same _ h1, h0]
      · rw [proj_ne _ h h1, map_zero]
    change K.mkQ _ = _
    rw [map_add, hx', zero_add, map_sub, map_smul]
    rfl
  · rintro g _ ⟨x, hx, rfl⟩ hc
    refine (Submodule.Quotient.mk_eq_zero _).2 fun g' => ?_
    by_cases h : g = g'
    · subst h; rw [proj_same _ hx]; exact hc
    · rw [proj_ne _ h hx, map_zero]
  · rw [eq_bot_iff]
    rintro _ ⟨x, hx, rfl⟩
    have : x = 0 := funext fun i => by
      have := hx i trivial
      beta_reduce at this
      rw [hg] at this; exact (Submodule.mem_bot R).1 this
    rw [this]; exact zero_mem _

end MathlibExt.DGBimodule
