import MathlibExt.DGBimodule.BalancedRigid
import MathlibExt.DGBimodule.BaseInjective

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The base ring of a balanced dualizing complex

`L` is left noetherian, graded in nonnegative degrees, with `L_0 = R` and projective parts, and `I` is a complex with injective
terms whose torsion part `Γ I` is isomorphic to `L^*`. Then `Hom_L (R, Γ I) ≃ Hom_L (R, L^*) = R`, so `R` is isomorphic in the
derived category to a bounded complex of injective `R`-modules. Hence every injective `R`-module has finite flat dimension
(`exists_good`).

The bimodule `R = L / L_{>0}` is realized as the part of internal degree zero of `L^*` (`resField`).
-/

set_option autoImplicit false

open DirectSum MulOpposite

noncomputable section

namespace MathlibExt.DGBimodule

universe u

variable {R L : Type u} [CommRing R] [Ring L] [Algebra R L] {𝓛 : ℤ → Submodule R L}

/-- The bimodule `R` over `L`, as the part of `L^*` of degree at least `0`. -/
def resField (h : IsConn 𝓛) : Bi 𝓛 := trunc h.graded.internal h.nonneg (gradedDual h.graded) 0

/-- The value at `1`. -/
def evOne (h : IsConn 𝓛) : (gradedDual h.graded).X →ₗ[R] R := gv.flip 1

/-- The generator, with its properties. -/
structure IsGen (h : IsConn 𝓛) (n₀ : (gradedDual h.graded).X) (ε : L →ₐ[R] R) : Prop where
  mem : n₀ ∈ (gradedDual h.graded).gr (0, 0)
  one : evOne h n₀ = 1
  eq : ∀ f ∈ (gradedDual h.graded).gr (0, 0), f = evOne h f • n₀
  smul : ∀ a : L, a • n₀ = ε a • n₀
  vanish : ∀ n ≠ 0, ∀ a ∈ 𝓛 n, ε a = 0

theorem exists_gen (h : IsConn 𝓛) : ∃ n₀ ε, IsGen h n₀ ε := by
  obtain ⟨e, he, he0⟩ := h.exists_aug
  have he1 : e 1 = 1 := by have := he 1; rwa [map_one] at this
  have hm : (show RigidDual.Omega R L from e) ∈ inZero (dualGr 𝓛) (0, 0) := by
    rw [inZero_zero]; exact fun k hk x hx => he0 k (by simpa using hk) x hx
  let n₀ : (gradedDual h.graded).X := ⟨e, Submodule.mem_iSup_of_mem (0, 0) hm⟩
  have h1 : ∀ f ∈ (gradedDual h.graded).gr (0, 0), f = evOne h f • n₀ := fun f hf => gv_injective (by
    rw [map_smul]
    refine hom_ext h.graded.internal fun k x hx => ?_
    change gv f x = gv f 1 * e x
    by_cases hk : k = 0
    · subst hk
      obtain ⟨r, rfl⟩ := h.zero x hx
      rw [he, Algebra.algebraMap_eq_smul_one, map_smul, smul_eq_mul, mul_comm]
    · rw [gv_eq_zero hf (by simpa using hk) hx, he0 k hk x hx, mul_zero])
  have h2 : ∀ a : L, a • n₀ = e a • n₀ := fun a => by
    refine LinearMap.congr_fun (hom_ext h.graded.internal (f := (LinearMap.toSpanSingleton L _ n₀).restrictScalars R)
      (g := e.smulRight n₀) fun g x hx => ?_) a
    change x • n₀ = e x • n₀
    by_cases hg : g = 0
    · subst hg
      have h3 : x • n₀ ∈ (gradedDual h.graded).gr (0, 0) := by
        have := (gradedDual h.graded).left_mem (p := 0) (h := 0) (x := n₀) hx hm; rwa [add_zero] at this
      rw [h1 _ h3]
      refine congrArg (· • n₀) ?_
      change e (1 * x) = e x
      rw [one_mul]
    · rw [he0 g hg x hx, zero_smul]
      refine gv_injective (hom_ext h.graded.internal fun k y hy => ?_)
      change e (y * x) = 0
      by_cases hk : k + g = 0
      · obtain hk' | hk' : k < 0 ∨ g < 0 := by omega
        · rw [h.nonneg k hk', Submodule.mem_bot] at hy; rw [hy, zero_mul, map_zero]
        · rw [h.nonneg g hk', Submodule.mem_bot] at hx; rw [hx, mul_zero, map_zero]
      · exact he0 _ hk _ (h.graded.mul_mem hy hx)
  refine ⟨n₀, AlgHom.ofLinearMap e he1 fun a b => ?_, hm, he1, h1, h2, he0⟩
  have h3 : (a * b) • n₀ = (e a * e b) • n₀ := by
    rw [mul_smul, h2 b, smul_comm, h2 a, smul_smul, mul_comm]
  rw [h2] at h3
  have h4 := congrArg (evOne h) h3
  rw [map_smul, map_smul, show evOne h n₀ = 1 from he1, smul_eq_mul, smul_eq_mul, mul_one, mul_one] at h4
  exact h4

section

variable {h : IsConn 𝓛} {n₀ : (gradedDual h.graded).X} {ε : L →ₐ[R] R} (hn : IsGen h n₀ ε)

/-- The generator of the bimodule `R`. -/
def IsGen.gen : (resField h).X := ⟨n₀, Submodule.mem_iSup_of_mem (0, 0) (mem_truncGr (i := (0, 0)) le_rfl hn.mem)⟩

include hn

theorem IsGen.gen_mem : hn.gen ∈ (resField h).gr (0, 0) := mem_truncGr (i := (0, 0)) le_rfl hn.mem

theorem IsGen.gen_eq (x : (resField h).X) : x = evOne h x.1 • hn.gen := by
  refine LinearMap.congr_fun (hom_ext (resField h).internal (f := LinearMap.id)
    (g := (evOne h ∘ₗ Submodule.subtype _).smulRight hn.gen) fun i x hx => ?_) x
  change x = evOne h x.1 • hn.gen
  have hx' : x.1 ∈ truncGr (gradedDual h.graded) 0 i := hx
  by_cases h0 : i = (0, 0)
  · subst h0
    exact Subtype.ext (hn.eq _ (truncGr_le _ _ _ hx'))
  · have : x = 0 := Subtype.ext (by
      by_cases hg : 0 ≤ i.2
      · have hx1 := truncGr_le _ _ _ hx'
        by_cases hp : i.1 = 0
        · refine gv_injective (hom_ext h.graded.internal fun k y hy => ?_)
          change gv x.1 y = 0
          by_cases hk : k = -i.2
          · have : i.2 ≠ 0 := fun e => h0 (Prod.ext hp e)
            rw [h.nonneg k (by omega), Submodule.mem_bot] at hy; rw [hy, map_zero]
          · exact gv_eq_zero (p := i.1) (g := i.2) hx1 hk hy
        · exact gradedDual_ne (p := i.1) (g := i.2) hp hx1
      · exact truncGr_zero hg hx')
    rw [this]; change (0 : (resField h).X) = evOne h 0 • _
    rw [map_zero, zero_smul]

theorem IsGen.gen_smul (a : L) : a • hn.gen = ε a • hn.gen := Subtype.ext (hn.smul a)

theorem IsGen.gen_ne {i : ℤ × ℤ} (hi : i ≠ (0, 0)) {x : (resField h).X} (hx : x ∈ (resField h).gr i) : x = 0 := by
  rw [← proj_same (resField h).internal hx, hn.gen_eq x, map_smul, proj_ne _ hi.symm hn.gen_mem, smul_zero]

theorem IsGen.atOne_smul (a : L) (x : (resField h).X) : evOne h (a • x).1 = ε a * evOne h x.1 := by
  have h1 : a • x = (evOne h x.1 * ε a) • hn.gen := by
    conv_lhs => rw [hn.gen_eq x, smul_comm, hn.gen_smul, smul_smul]
  rw [h1]
  change evOne h (_ • n₀) = _
  rw [map_smul, hn.one, smul_eq_mul, mul_one, mul_comm]

/-- The bimodule `R` is projective over `R`, so `Hom (R, -)` preserves quasi-isomorphisms. -/
theorem IsGen.homAllPost {Y Y' : Bi 𝓛} {f : BiCpx.Hom Y Y'} (hf : f.IsQuasiIso) :
    (homAllPost h.graded.internal (resField h) f).IsQuasiIso := by
  haveI : Module.Projective R (resField h).X := Module.Projective.of_split (R := R) (P := (resField h).X) (M := R)
    (evOne h ∘ₗ Submodule.subtype _) (LinearMap.toSpanSingleton R _ hn.gen) (LinearMap.ext fun x => (hn.gen_eq x).symm)
  refine homAllPost_isQuasiIso h.graded.internal (s := 0) (fun _ _ _ _ => zero_mem _) (trunc_bounded gradedDual_bounded) (fun i =>
    ⟨(resField h).X, _, _, LinearMap.id, proj (resField h).internal i, inferInstance, fun q => proj_mem _ _ _, fun x hx => ?_⟩) hf
  change hpi (resField h) 0 x = proj (resField h).internal i x
  refine Eq.trans ?_ (proj_same (resField h).internal hx).symm
  rw [hpi_apply, LinearMap.zero_apply, LinearMap.zero_apply, map_zero, add_zero, sub_zero]

omit hn in
theorem homLeft_d_zero (φ : (homLeft (resField h) (gradedDual h.graded) h.graded.internal).X) :
    (homLeft (resField h) (gradedDual h.graded) h.graded.internal).d φ = 0 := Subtype.ext (LinearMap.ext fun x => by
  change (0 : (gradedDual h.graded).X) - (gradedDual h.graded).sgn (hlVal φ ((resField h).sgn 0)) = 0
  rw [map_zero, map_zero, map_zero, sub_zero])

theorem IsGen.hom_ext {Y : Bi 𝓛} {φ ψ : (homLeft (resField h) Y h.graded.internal).X} (e : hlVal φ hn.gen = hlVal ψ hn.gen) :
    φ = ψ := Subtype.ext (LinearMap.ext fun x => by
  change hlVal φ x = hlVal ψ x
  rw [hn.gen_eq x, map_smul, map_smul, e])

/-- `Hom_L (R, L^*) = R`. -/
theorem IsGen.repBase : RepBase (homLeft (resField h) (gradedDual h.graded) h.graded.internal) := by
  have h1 : (truncHom h.graded.internal h.nonneg (gradedDual h.graded) 0).f ∈ hlGr (resField h) (gradedDual h.graded) (0, 0) :=
    ⟨fun a x => rfl, fun p g x hx => by rw [add_zero, add_zero]; exact truncGr_le _ _ _ hx⟩
  have hv : ∀ {c : ℤ} {φ : (homLeft (resField h) (gradedDual h.graded) h.graded.internal).X},
      φ ∈ (homLeft (resField h) (gradedDual h.graded) h.graded.internal).gr (c, 0) → hlVal φ hn.gen ∈ (gradedDual h.graded).gr (c, 0) :=
    fun {c φ} hφ => by have := hφ.2 0 0 _ hn.gen_mem; rwa [zero_add, zero_add] at this
  refine ⟨⟨hlMk _ _ h1, hlMk_mem _ h1, homLeft_d_zero _, fun r ⟨w, hw⟩ => ?_, fun φ hφ _ => ⟨evOne h (hlVal φ hn.gen), 0, ?_⟩⟩,
    fun c hc φ hφ _ => ⟨0, ?_⟩⟩
  · rw [homLeft_d_zero] at hw
    have h2 : r • n₀ = 0 := congrArg (fun φ => hlVal φ hn.gen) hw
    have := congrArg (evOne h) h2
    rwa [map_smul, hn.one, map_zero, smul_eq_mul, mul_one] at this
  · rw [map_zero, add_zero]
    exact hn.hom_ext (hn.eq _ (hv hφ))
  · rw [map_zero]
    exact hn.hom_ext (gradedDual_ne hc (hv hφ))

omit hn in
/-- An `R`-module as a graded module over `L`, in degree zero. -/
def augMod (ε : L →ₐ[R] R) (hε : ∀ n ≠ 0, ∀ a ∈ 𝓛 n, ε a = 0) (U : Type u) [AddCommGroup U] [Module R U] : GrMod 𝓛 :=
  letI : Module L U := Module.compHom U (ε : L →+* R)
  haveI : IsScalarTower R L U := ⟨fun r a x => by
    change ε (r • a) • x = r • ε a • x
    rw [map_smul, smul_eq_mul, mul_smul]⟩
  { X := U
    gr := fun g => if g = 0 then ⊤ else ⊥
    internal := isInternal_of_proj (top_unique (le_trans (by rw [if_pos rfl]) (le_iSup _ (0 : ℤ))))
      (fun g => if g = 0 then LinearMap.id else 0) (fun g x hx => by
        by_cases hg : g = 0
        · simp only [if_pos hg]; rfl
        · rw [if_neg hg, Submodule.mem_bot] at hx; rw [hx, map_zero]) fun g k hgk x hx => by
        by_cases hk : k = 0
        · simp only [if_neg (fun e : g = 0 => hgk (hk.trans e.symm))]; rfl
        · rw [if_neg hk, Submodule.mem_bot] at hx; rw [hx, map_zero]
    smul_mem := fun {g k a x} ha hx => by
      by_cases hk : k = 0
      · by_cases hg : g = 0
        · rw [if_pos (by rw [hg, hk, add_zero])]; trivial
        · have : a • x = 0 := by change ε a • x = 0; rw [hε g hg a ha, zero_smul]
          rw [this]; exact zero_mem _
      · rw [if_neg hk, Submodule.mem_bot] at hx
        rw [hx, smul_zero]; exact zero_mem _ }

/-- **The terms of `Hom_L (R, J)` are injective over `R`** if the terms of `J` are injective over `L`. -/
theorem IsGen.extendsBase {J : Bi 𝓛} (hJ : J.InjectiveLeft) : ExtendsBase (homLeft (resField h) J h.graded.internal) := by
  intro c n K φ hφ
  let v : K →ₗ[R] J.X :=
    { toFun := fun k => hlVal (φ k) hn.gen
      map_add' := fun x y => by rw [map_add]; rfl
      map_smul' := fun r x => by rw [map_smul]; rfl }
  have hv : ∀ k, v k ∈ J.gr (c, 0) := fun k => by
    have := (hφ k).2 0 0 _ hn.gen_mem; rwa [zero_add, zero_add] at this
  let v' : (augMod ε hn.vanish K).X →ₗ[L] J.X :=
    { toFun := v
      map_add' := map_add v
      map_smul' := fun a k => by
        change v (ε a • k) = a • v k
        rw [map_smul]
        change ε a • hlVal (φ k) hn.gen = a • hlVal (φ k) hn.gen
        rw [← map_smul, ← hn.gen_smul]; exact (hφ k).1 a _ }
  let i' : (augMod ε hn.vanish K).X →ₗ[L] (augMod ε hn.vanish (Fin n → R)).X :=
    { toFun := K.subtype
      map_add' := map_add K.subtype
      map_smul' := fun a k => map_smul K.subtype (ε a) k }
  have deg : ∀ (U : Type u) [AddCommGroup U] [Module R U] (g : ℤ) (x : (augMod ε hn.vanish U).X),
      x ∈ (augMod ε hn.vanish U).gr g → g = 0 ∨ x = 0 := fun U _ _ g x hx => by
    by_cases hg : g = 0
    · exact Or.inl hg
    · have hx' : x ∈ (if g = 0 then ⊤ else ⊥ : Submodule R U) := hx
      rw [if_neg hg] at hx'; exact Or.inr ((Submodule.mem_bot R).1 hx')
  have top : ∀ (U : Type u) [AddCommGroup U] [Module R U] (x : (augMod ε hn.vanish U).X),
      x ∈ (augMod ε hn.vanish U).gr 0 := fun U _ _ x => by
    change x ∈ (if (0 : ℤ) = 0 then ⊤ else ⊥ : Submodule R U); rw [if_pos rfl]; trivial
  obtain ⟨ψ, h1, h2⟩ := hJ c _ _ i' (fun x y e => Subtype.val_injective e) (fun g k _ => by
      obtain rfl | h0 := deg K g k ‹_›
      · exact top _ _
      · rw [h0, map_zero]; exact zero_mem _) v' fun g k hk => by
      obtain rfl | h0 := deg K g k hk
      · exact hv k
      · rw [h0, map_zero]; exact zero_mem _
  have h4 : ∀ (r : R) (x : Fin n → R), ψ (r • x) = r • ψ x := fun r x => by
    have h5 : ψ (r • x) = algebraMap R L r • ψ x := (congrArg ψ (by
      change r • x = ε (algebraMap R L r) • x
      rw [AlgHom.commutes]; rfl)).trans (ψ.map_smul (algebraMap R L r) x)
    rw [h5]; exact algebraMap_smul L r (ψ x)
  have h3 : ∀ (x : Fin n → R) (a : L), a • ψ x = ε a • ψ x := fun x a =>
    (ψ.map_smul a x).symm.trans (h4 (ε a) x)
  let ω : (Fin n → R) → (resField h).X →ₗ[R] J.X := fun x => (evOne h ∘ₗ Submodule.subtype _).smulRight (ψ x)
  have hω : ∀ x, ω x ∈ hlGr (resField h) J (c, 0) := fun x => ⟨fun a y => by
      change evOne h (a • y).1 • ψ x = a • evOne h y.1 • ψ x
      rw [hn.atOne_smul, smul_comm a, h3, smul_smul, mul_comm], fun p g y hy => by
      by_cases h0 : (p, g) = (0, 0)
      · rw [Prod.mk.injEq] at h0
        obtain ⟨rfl, rfl⟩ := h0
        rw [zero_add, zero_add]
        exact Submodule.smul_mem _ _ (h1 0 x (top _ _))
      · rw [hn.gen_ne h0 hy, map_zero]; exact zero_mem _⟩
  refine ⟨{ toFun := fun x => hlMk _ (ω x) (hω x)
            map_add' := fun x y => Subtype.ext (LinearMap.ext fun z => ?_)
            map_smul' := fun r x => Subtype.ext (LinearMap.ext fun z => ?_) }, fun x => hlMk_mem _ (hω x), fun k => hn.hom_ext ?_⟩
  · change evOne h z.1 • ψ (x + y) = evOne h z.1 • ψ x + evOne h z.1 • ψ y
    rw [← smul_add]; exact congrArg _ (map_add ψ x y)
  · change evOne h z.1 • ψ (r • x) = r • evOne h z.1 • ψ x
    rw [h4, smul_comm]
  · change evOne h n₀ • ψ k.1 = hlVal (φ k) hn.gen
    rw [hn.one, one_smul]; exact h2 k

end

/-- **The base ring has finite injective dimension**, hence injective modules have finite flat dimension. -/
theorem exists_good [IsNoetherianRing L] [IsNoetherianRing R] (h : IsConn 𝓛) (hp : ∀ n, Module.Projective R (𝓛 n)) {I : Bi 𝓛}
    (hIb : I.Bounded) (hIl : I.InjectiveLeft) (hI : BiCpx.QIso (gammaLeft h.graded I) (gradedDual h.graded)) :
    ∃ m : ℕ, ∀ (E : Type u) [AddCommGroup E] [Module R E] [Module.Injective R E], Good R m E := by
  obtain ⟨n₀, ε, hn⟩ := exists_gen h
  have c2 := h.op
  obtain ⟨J, c, γ, w, hw, hww, -, hP⟩ := exists_freeResolution h c2 hp
  have hP1 := hP.projective.projective
  obtain ⟨ε', hε⟩ := hP.exists_hom
  have hPb : BiCpx.BoundedAbove _ := ⟨0, hP.nonpos⟩
  obtain ⟨e₀, d1, d2, d3, η, d4, d5, d6⟩ := exists_right_contraction h.graded
    (rightOnly_projective c γ h.graded.internal c2.graded.internal hp h.graded.mul_mem c2.graded.mul_mem w hw hww
      h.graded.one_mem c2.graded.one_mem) hPb hε
  obtain ⟨σ, H, s1, s2, s3, s4, s5⟩ := balAug_homotopy (N := resField h) h.graded ε' d1 d2 d3 d4 d5 d6
  have hα := balAug_isQuasiIso (N := resField h) h.graded ε' d1 d2 d3 d4 d5 d6
  have hJ := gammaLeft_injectiveLeft h.graded h.nonneg hIl
  have q1 := BiCpx.QIso.of_quasiIso _ (homLeftPre_isQuasiIso h.graded.internal hJ (gammaLeft_bounded hIb) hα)
  have q2 := BiCpx.QIso.of_quasiIso _ (homLeftPre_gradedDual_isQuasiIso (h := h.graded) s1 s2 s3 s4 s5)
  have q3 := hI.map (fun Y => homLeft (balTen _ (resField h) h.graded.internal) Y h.graded.internal)
    fun _ _ _ hf => ⟨_, homLeftBal_isQuasiIso h.graded.internal (N := resField h) hP1 hPb (hn.homAllPost hf)⟩
  have hE := (RepBase.of_qiso (q1.trans (q3.trans q2.symm))).2 hn.repBase
  obtain ⟨b, hb⟩ := gammaLeft_bounded (h := h.graded) hIb
  refine ⟨b.toNat + 1, fun E _ _ _ => good_of_injective (fun V _ _ hV n p hp f => extend_of_repBase hE (hn.extendsBase hJ)
    (m := b) (fun c hc => ?_) (by have := Int.self_le_toNat b; omega) V hV n p hp f) E⟩
  rw [eq_bot_iff]
  intro φ hφ
  refine (Submodule.mem_bot R).2 (hn.hom_ext ?_)
  have := hφ.2 0 0 _ hn.gen_mem
  rw [zero_add, zero_add, hb c 0 (lt_of_lt_of_le hc (le_abs_self c)), Submodule.mem_bot] at this
  exact this

end MathlibExt.DGBimodule
