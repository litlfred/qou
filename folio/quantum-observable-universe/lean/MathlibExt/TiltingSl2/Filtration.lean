import MathlibExt.TiltingSl2.SplitExtension

/-!
# Modules with a finite filtration by modules of a given class

`Filt P M`: the module `M` has a finite filtration whose factors belong to the class `P`. The class
of these modules is closed under extensions (`Filt.of_surjective`) and products, and extensions of
`C` by `N` split if they split for the factors of `C` and of `N` (`Filt.noExt_left`,
`Filt.noExt_right`).
-/

set_option autoImplicit false

universe u

namespace MathlibExt.TiltingSl2

variable {U : Type u} [Ring U]

/-- A class of modules. -/
abbrev Cls (U : Type u) [Ring U] : Type (u + 1) :=
  ∀ (M : Type u) [AddCommGroup M] [Module U M], Prop

/-- The class is closed under isomorphism. -/
def Cls.Iso (P : Cls U) : Prop :=
  ∀ (M N : Type u) [AddCommGroup M] [Module U M] [AddCommGroup N] [Module U N],
    (M ≃ₗ[U] N) → P M → P N

/-- `M` has a finite filtration with factors in `P`. -/
inductive Filt (P : Cls U) : ∀ (M : Type u) [AddCommGroup M] [Module U M], Prop
  | zero (M : Type u) [AddCommGroup M] [Module U M] : Subsingleton M → Filt P M
  | step (M : Type u) [AddCommGroup M] [Module U M] (W : Submodule U M) :
      Filt P W → P (M ⧸ W) → Filt P M

namespace Filt

variable {P : Cls U}

theorem congr (hP : P.Iso) {M : Type u} [AddCommGroup M] [Module U M] (h : Filt P M) :
    ∀ {N : Type u} [AddCommGroup N] [Module U N], (M ≃ₗ[U] N) → Filt P N := by
  induction h with
  | zero M h => exact fun e => .zero _ e.symm.toEquiv.subsingleton
  | step M W _ hq ih =>
    intro N _ _ e
    exact .step _ (W.map e.toLinearMap) (ih (e.submoduleMap W))
      (hP _ _ (Submodule.Quotient.equiv W _ e rfl) hq)

/-- Modules with a filtration are closed under extensions. -/
theorem of_surjective (hP : P.Iso) {Q : Type u} [AddCommGroup Q] [Module U Q] (h : Filt P Q) :
    ∀ {M : Type u} [AddCommGroup M] [Module U M] (p : M →ₗ[U] Q), Function.Surjective p →
      Filt P (LinearMap.ker p) → Filt P M := by
  induction h with
  | zero Q hQ =>
    intro M _ _ p _ hk
    have : LinearMap.ker p = ⊤ := by
      rw [LinearMap.ker_eq_top]; exact LinearMap.ext fun x => Subsingleton.elim _ _
    exact hk.congr hP ((LinearEquiv.ofEq _ _ this).trans Submodule.topEquiv)
  | step Q W _ hq ih =>
    intro M _ _ p hp hk
    let V : Submodule U M := W.comap p
    let p' : V →ₗ[U] W := (p.domRestrict V).codRestrict W fun x => x.2
    have hker : LinearMap.ker p ≤ V := fun x hx => by
      show p x ∈ W; rw [LinearMap.mem_ker.1 hx]; exact W.zero_mem
    have hk' : LinearMap.ker p' = (LinearMap.ker p).comap V.subtype := by
      ext x
      exact Subtype.ext_iff
    refine .step M V (ih p' (fun w => ?_) (hk.congr hP ?_)) (hP _ _ ?_ hq)
    · obtain ⟨x, hx⟩ := hp w.1
      exact ⟨⟨x, by show p x ∈ W; rw [hx]; exact w.2⟩, Subtype.ext hx⟩
    · exact (Submodule.comapSubtypeEquivOfLe hker).symm.trans (LinearEquiv.ofEq _ _ hk'.symm)
    · refine (LinearEquiv.ofBijective (V.mapQ W p le_rfl) ⟨?_, fun x => ?_⟩).symm
      · rw [injective_iff_map_eq_zero]
        intro x hx
        obtain ⟨x, rfl⟩ := V.mkQ_surjective x
        exact (Submodule.Quotient.mk_eq_zero V).2 ((Submodule.Quotient.mk_eq_zero W).1 hx)
      · obtain ⟨x, rfl⟩ := W.mkQ_surjective x
        obtain ⟨m, rfl⟩ := hp x
        exact ⟨V.mkQ m, rfl⟩

theorem of_mem (hP : P.Iso) {M : Type u} [AddCommGroup M] [Module U M] (h : P M) : Filt P M :=
  .step M ⊥ (.zero _ inferInstance) (hP _ _ (Submodule.quotEquivOfEqBot ⊥ rfl).symm h)

/-- An extension, given by an injective and a surjective map. -/
theorem of_exact (hP : P.Iso) {K M Q : Type u} [AddCommGroup K] [Module U K] [AddCommGroup M]
    [Module U M] [AddCommGroup Q] [Module U Q] (i : K →ₗ[U] M) (p : M →ₗ[U] Q)
    (hi : Function.Injective i) (hp : Function.Surjective p)
    (he : LinearMap.range i = LinearMap.ker p) (hK : Filt P K) (hQ : Filt P Q) : Filt P M :=
  hQ.of_surjective hP p hp
    (hK.congr hP ((LinearEquiv.ofInjective i hi).trans (LinearEquiv.ofEq _ _ he)))

theorem prod (hP : P.Iso) {M N : Type u} [AddCommGroup M] [Module U M] [AddCommGroup N]
    [Module U N] (hM : Filt P M) (hN : Filt P N) : Filt P (M × N) :=
  of_exact hP (LinearMap.inl U M N) (LinearMap.snd U M N) LinearMap.inl_injective
    LinearMap.snd_surjective (LinearMap.range_inl U M N) hM hN

theorem noExt_left {N : Type u} [AddCommGroup N] [Module U N]
    (hN : ∀ (C : Type u) [AddCommGroup C] [Module U C], P C → NoExt (U := U) C N)
    {C : Type u} [AddCommGroup C] [Module U C] (h : Filt P C) : NoExt (U := U) C N := by
  induction h with
  | zero C hC => exact .of_subsingleton_left
  | step C W _ hq ih => exact .of_quot W ih (hN _ hq)

theorem noExt_right {C : Type u} [AddCommGroup C] [Module U C]
    (hC : ∀ (N : Type u) [AddCommGroup N] [Module U N], P N → NoExt (U := U) C N)
    {N : Type u} [AddCommGroup N] [Module U N] (h : Filt P N) : NoExt (U := U) C N := by
  induction h with
  | zero N hN => exact .of_subsingleton_right
  | step N W _ hq ih => exact .of_ker W ih (hC _ hq)

/-- Let `W ⊆ M`, `ι : M ⧸ W → S` and `h : M → T` be injective maps such that `h` is injective on
`W`. The cokernel of `M → S × T` is an extension of the cokernels of `ι` and of `W → T`. -/
theorem coker_prod (hP : P.Iso) {M S T : Type u} [AddCommGroup M] [Module U M] [AddCommGroup S]
    [Module U S] [AddCommGroup T] [Module U T] (W : Submodule U M) (ι : (M ⧸ W) →ₗ[U] S)
    (h : M →ₗ[U] T) (hι : Function.Injective ι)
    (h1 : Filt P (S ⧸ LinearMap.range ι)) (h2 : Filt P (T ⧸ LinearMap.range (h.domRestrict W))) :
    Filt P ((S × T) ⧸ LinearMap.range ((ι ∘ₗ W.mkQ).prod h)) := by
  set R := LinearMap.range ((ι ∘ₗ W.mkQ).prod h)
  let i₀ : T →ₗ[U] ((S × T) ⧸ R) := R.mkQ ∘ₗ LinearMap.inr U S T
  have hk : LinearMap.range (h.domRestrict W) = LinearMap.ker i₀ := by
    ext t
    constructor
    · rintro ⟨w, rfl⟩
      refine (Submodule.Quotient.mk_eq_zero R).2 ⟨w.1, Prod.ext ?_ rfl⟩
      exact (congrArg ι ((Submodule.Quotient.mk_eq_zero W).2 w.2)).trans (map_zero ι)
    · intro ht
      obtain ⟨m, hm⟩ := (Submodule.Quotient.mk_eq_zero R).1 ht
      have hm1 : ι (W.mkQ m) = 0 := congrArg Prod.fst hm
      have hm2 : W.mkQ m = 0 := hι (by rw [hm1, map_zero])
      exact ⟨⟨m, (Submodule.Quotient.mk_eq_zero W).1 hm2⟩, congrArg Prod.snd hm⟩
  let i := (LinearMap.range (h.domRestrict W)).liftQ i₀ hk.le
  let p : ((S × T) ⧸ R) →ₗ[U] (S ⧸ LinearMap.range ι) :=
    R.liftQ ((LinearMap.range ι).mkQ ∘ₗ LinearMap.fst U S T) (by
      rintro _ ⟨m, rfl⟩; exact (Submodule.Quotient.mk_eq_zero _).2 ⟨_, rfl⟩)
  refine of_exact hP i p ?_ ?_ ?_ h2 h1
  · rw [← LinearMap.ker_eq_bot]
    exact Submodule.ker_liftQ_eq_bot _ _ _ hk.ge
  · intro s
    obtain ⟨s, rfl⟩ := Submodule.mkQ_surjective _ s
    exact ⟨R.mkQ (s, 0), rfl⟩
  · ext x
    constructor
    · rintro ⟨t, rfl⟩
      obtain ⟨t, rfl⟩ := Submodule.mkQ_surjective _ t
      show (LinearMap.range ι).mkQ 0 = 0
      exact map_zero _
    · intro hx
      obtain ⟨⟨s, t⟩, rfl⟩ := R.mkQ_surjective x
      obtain ⟨m, hm⟩ := (Submodule.Quotient.mk_eq_zero (LinearMap.range ι)).1 hx
      obtain ⟨m, rfl⟩ := W.mkQ_surjective m
      refine ⟨(LinearMap.range (h.domRestrict W)).mkQ (t - h m), ?_⟩
      refine (Submodule.Quotient.eq R).2 ⟨-m, Prod.ext ?_ ?_⟩
      · show ι (W.mkQ (-m)) = 0 - s
        rw [map_neg, map_neg, hm, zero_sub]; rfl
      · show h (-m) = t - h m - t
        rw [map_neg, sub_right_comm, sub_self, zero_sub]

end Filt

end MathlibExt.TiltingSl2
