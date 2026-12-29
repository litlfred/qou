import MathlibExt.DGBimodule.OneSided
import Mathlib.Algebra.Module.Injective

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Graded modules, and injective terms at `s = 1`, `t = 1`

* `GrMod.reg`, `GrMod.shift`, `GrMod.sub`: the graded module `S`, shifts, graded submodules.
* `ofGr`: a graded module as a complex in degree zero.
* `IsDehom.injectiveLeft`: if the terms of `X` are injective over the noetherian graded ring `S`, then the terms of `X` at
  `s = 1`, `t = 1` are injective over `A`. The proof uses Baer's criterion.
-/

set_option autoImplicit false

open DirectSum

noncomputable section

namespace MathlibExt.DGBimodule

universe u v

section

variable {R S : Type u} {G : Type v} [CommRing R] [Ring S] [Algebra R S] [AddCommGroup G] [DecidableEq G]
  {𝒮 : G → Submodule R S}

/-- The graded module `S`. -/
def GrMod.reg (h : IsGradedAlg 𝒮) : GrMod 𝒮 where
  X := S
  gr := 𝒮
  internal := h.internal
  smul_mem ha hx := h.mul_mem ha hx

/-- The same module, with degrees moved by `e`. -/
def GrMod.shift (M : GrMod 𝒮) (e : G) : GrMod 𝒮 where
  X := M.X
  gr k := M.gr (k - e)
  internal := by
    refine isInternal_of_proj ?_ (fun k => proj M.internal (k - e)) (fun k x hx => proj_same _ hx)
      fun k l hkl x hx => proj_ne _ (fun h => hkl (sub_left_injective h)) hx
    rw [eq_top_iff, ← M.internal.submodule_iSup_eq_top]
    refine iSup_le fun k => le_trans (le_of_eq ?_) (le_iSup (fun k => M.gr (k - e)) (k + e))
    rw [add_sub_cancel_right]
  smul_mem ha hx := by rw [add_sub_assoc]; exact M.smul_mem ha hx

/-- A graded submodule. -/
def GrMod.sub (M : GrMod 𝒮) (K : Submodule S M.X) (hK : ∀ g, ∀ x ∈ K, proj M.internal g x ∈ K) : GrMod 𝒮 where
  X := K
  gr g := (M.gr g).comap (K.subtype.restrictScalars R)
  internal := by
    refine isInternal_of_proj ?_ (fun g => (proj M.internal g).restrict (p := K.restrictScalars R)
      (q := K.restrictScalars R) (hK g))
      (fun g x hx => Subtype.ext (proj_same _ hx)) fun g g' hg x hx => Subtype.ext (proj_ne _ hg hx)
    rw [eq_top_iff]
    rintro x -
    obtain ⟨s, hs⟩ := exists_sum M.internal x.1
    have : x = ∑ i ∈ s, (⟨proj M.internal i x.1, hK i _ x.2⟩ : K) := Subtype.ext (by
      rw [AddSubmonoidClass.coe_finset_sum]; exact hs)
    rw [this]
    exact Submodule.sum_mem _ fun i _ => Submodule.mem_iSup_of_mem i (proj_mem M.internal i x.1)
  smul_mem ha hx := M.smul_mem ha hx

theorem GrMod.proj_smul (M : GrMod 𝒮) {g : G} {a : S} (ha : a ∈ 𝒮 g) (h : G) (x : M.X) :
    proj M.internal (g + h) (a • x) = a • proj M.internal h x := by
  refine LinearMap.congr_fun (hom_ext M.internal (f := proj M.internal (g + h) ∘ₗ Algebra.lsmul R R M.X a)
    (g := Algebra.lsmul R R M.X a ∘ₗ proj M.internal h) fun i x hx => ?_) x
  change proj M.internal (g + h) (a • x) = a • proj M.internal h x
  by_cases hi : i = h
  · subst hi; rw [proj_same _ hx, proj_same _ (M.smul_mem ha hx)]
  · rw [proj_ne _ hi hx, smul_zero]
    exact proj_ne _ (fun e => hi (add_left_cancel e)) (M.smul_mem ha hx)

end

variable {R S T A B : Type u} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [Ring A] [Algebra R A]
  [Ring B] [Algebra R B] {𝒮 : ℤ → Submodule R S} {𝒯 : ℤ → Submodule R T} {𝒜 : Unit → Submodule R A}
  {ℬ : Unit → Submodule R B} {s : S} {t : T} {πS : S →ₐ[R] A} {πT : T →ₐ[R] B}

/-- A graded module as a complex in degree zero. -/
def ofGr (hS : IsPointOne 𝒮 s πS) (M : GrMod 𝒮) : BiCpx 𝒮 (gr₁ R) :=
  mkS hS M.X (inZero M.gr) (inZero_internal M.internal)
    (fun {p g h a x} ha hx => by
      obtain ⟨rfl, hx⟩ | rfl := mem_inZero hx
      · rw [inZero_zero]; exact M.smul_mem ha hx
      · rw [smul_zero]; exact zero_mem _)
    0 (fun _ _ => (smul_zero _).symm) (fun _ => zero_mem _) fun _ => rfl

/-- `πS s = 1`. -/
theorem IsPointOne.map_eq (hS : IsPointOne 𝒮 s πS) : πS s = 1 := by
  have := (hS.ker (s - 1)).2 ⟨1, by rw [mul_one]⟩
  rwa [map_sub, map_one, sub_eq_zero] at this

/-- Every element of `A` is the image of a homogeneous element. -/
theorem IsPointOne.exists_homogeneous (hS : IsPointOne 𝒮 s πS) (a : A) : ∃ n : ℕ, ∃ u ∈ 𝒮 n, πS u = a := by
  obtain ⟨u, rfl⟩ := hS.surjective a
  refine Dehom.hom_induction hS (p := fun u => ∃ n : ℕ, ∃ v ∈ 𝒮 n, πS v = πS u) ⟨0, 0, zero_mem _, rfl⟩ ?_
    (fun n u hu => ⟨n, u, hu, rfl⟩) u
  rintro a b ⟨n, v, hv, e⟩ ⟨m, w, hw, e'⟩
  refine ⟨n + m, s ^ m * v + s ^ n * w, add_mem ?_ ?_, by
    rw [map_add, map_mul, map_mul, map_pow, map_pow, hS.map_eq, one_pow, one_pow, one_mul, one_mul, e, e', map_add]⟩
  · have := hS.graded.mul_mem (hS.pow_mem m) hv
    rwa [show (m : ℤ) + n = ((n + m : ℕ) : ℤ) by push_cast; ring] at this
  · have := hS.graded.mul_mem (hS.pow_mem n) hw
    rwa [show (n : ℤ) + m = ((n + m : ℕ) : ℤ) by push_cast; ring] at this

/-- **Injective terms at `s = 1`, `t = 1`.** -/
theorem IsDehom.injectiveLeft {hS : IsPointOne 𝒮 s πS} {hT : IsPointOne 𝒯 t πT} {X : BiCpx 𝒮 𝒯} {Y : BiCpx 𝒜 ℬ}
    {δ : X.X →ₗ[R] Y.X} (h : IsDehom hS hT X Y δ) [IsNoetherianRing S] (hA : ∀ a, a ∈ 𝒜 ()) (hX : X.InjectiveLeft) :
    Y.InjectiveLeft := by
  intro p M N i hi hgr φ hφ
  let Q : Submodule A Y.X :=
    { carrier := Y.gr (p, ()), add_mem' := add_mem, zero_mem' := zero_mem _
      smul_mem' := fun a x hx => Y.left_mem (hA a) hx }
  have hB : Module.Baer A Q := by
    intro I g
    let g0 := GrMod.reg hS.graded
    let J : Submodule S S :=
      { carrier := {u | ∀ n, πS (proj hS.graded.internal n u) ∈ I}
        add_mem' := fun ha hb n => by rw [map_add, map_add]; exact add_mem (ha n) (hb n)
        zero_mem' := fun n => by rw [map_zero, map_zero]; exact zero_mem _
        smul_mem' := fun a x hx => by
          refine induction hS.graded.internal (p := fun a => ∀ n, πS (proj hS.graded.internal n (a • x)) ∈ I)
            (fun n => by rw [zero_smul, map_zero, map_zero]; exact zero_mem _)
            (fun a b ha hb n => by rw [add_smul, map_add, map_add]; exact add_mem (ha n) (hb n)) (fun k a ha n => ?_) a
          have := GrMod.proj_smul (M := g0) ha (n - k) x
          rw [add_sub_cancel] at this
          change πS (proj g0.internal n (a • x)) ∈ I
          rw [this]
          have e : ∀ y : S, πS y ∈ I → πS (a * y) ∈ I := fun y hy => by rw [map_mul]; exact I.mul_mem_left _ hy
          exact e _ (hx _) }
    have hJ : ∀ n, ∀ x ∈ J, proj g0.internal n x ∈ J := fun n x hx m => by
      by_cases hm : n = m
      · subst hm
        have := proj_same hS.graded.internal (proj_mem hS.graded.internal n x)
        change πS (proj hS.graded.internal n (proj hS.graded.internal n x)) ∈ I
        rw [this]; exact hx n
      · have := proj_ne hS.graded.internal hm (proj_mem hS.graded.internal n x)
        change πS (proj hS.graded.internal m (proj hS.graded.internal n x)) ∈ I
        rw [this, map_zero]; exact zero_mem _
    have hJI : ∀ u ∈ J, πS u ∈ I := fun u hu => by
      obtain ⟨σ, hσ⟩ := exists_sum hS.graded.internal u
      rw [hσ, map_sum]; exact sum_mem fun n _ => hu n
    let C := ofGr hS (g0.sub J hJ)
    haveI : Module.Finite S C.X := inferInstanceAs (Module.Finite S J)
    let f : C.X →ₗ[R] Y.X :=
      { toFun := fun u => (g ⟨πS u.1, hJI _ u.2⟩).1
        map_add' := fun u v => by
          rw [← Submodule.coe_add, ← map_add]; congr 2; exact Subtype.ext (map_add πS _ _)
        map_smul' := fun r u => by
          rw [RingHom.id_apply, ← Submodule.coe_smul_of_tower, ← algebraMap_smul A r (g _), ← map_smul]; congr 2
          exact Subtype.ext ((map_smul πS r _).trans (algebraMap_smul A r _).symm) }
    have hf : ∀ (a : S) (u : C.X), f (a • u) = πS a • f u := fun a u => by
      have e : (⟨πS (a • u).1, hJI _ (a • u).2⟩ : I) = πS a • ⟨πS u.1, hJI _ u.2⟩ := Subtype.ext (map_mul πS a u.1)
      exact (congrArg (fun z => (g z).1) e).trans (by rw [map_smul]; rfl)
    obtain ⟨N, hN⟩ := h.exists_lift C (m := p) hf fun q n u hu => by
      obtain ⟨rfl, -⟩ | rfl := mem_inZero hu
      · rw [zero_add]; exact (g _).2
      · rw [map_zero]; exact zero_mem _
    obtain ⟨Φ, a1, a2, a3⟩ := hN N le_rfl
    obtain ⟨ψ, b1, b2⟩ := hX p ((g0.sub J hJ).shift (2 * N)) (g0.shift (2 * N)) J.subtype (fun _ _ e => Subtype.ext e)
      (fun k u hu => hu) { toFun := Φ, map_add' := map_add Φ, map_smul' := a1 } fun k u hu => by
        have := a2 0 (k - 2 * N) u (by
          change u ∈ inZero _ (0, k - 2 * N)
          rw [inZero_zero]; exact hu)
        rwa [zero_add, sub_add_cancel] at this
    have hx : ψ (1 : S) ∈ X.gr (p, 2 * N) := b1 _ _ (by
      change (1 : S) ∈ 𝒮 (2 * N - 2 * N)
      rw [sub_self]; exact hS.graded.one_mem)
    refine ⟨LinearMap.toSpanSingleton A Q ⟨IsDehom.kap s t δ (2 * N) (ψ (1 : S)), h.kap_mem hx⟩, fun a ha => ?_⟩
    obtain ⟨n, u, hu, rfl⟩ := hS.exists_homogeneous a
    have huJ : u ∈ J := fun m => by
      by_cases hm : (n : ℤ) = m
      · rw [← hm, proj_same _ hu]; exact ha
      · rw [proj_ne _ hm hu, map_zero]; exact zero_mem _
    refine Subtype.ext ?_
    change πS u • IsDehom.kap s t δ (2 * N) (ψ (1 : S)) = (g ⟨πS u, ha⟩).1
    rw [← h.kap_left, ← map_smul ψ, show u • (1 : S) = u from mul_one u]
    exact (congrArg _ (b2 ⟨u, huJ⟩)).trans (a3 ⟨u, huJ⟩)
  have hM : ∀ m : M.X, φ m ∈ Q := fun m => induction M.internal (p := fun m => φ m ∈ Q) (by simp only [map_zero]; exact zero_mem _)
    (fun x y hx hy => by simp only [map_add]; exact add_mem hx hy) (fun _ x hx => hφ () x hx) m
  obtain ⟨ψ, hψ⟩ := hB.extension_property i hi (φ.codRestrict Q hM)
  exact ⟨Q.subtype ∘ₗ ψ, fun _ n _ => (ψ n).2, fun m => congrArg Subtype.val (LinearMap.congr_fun hψ m)⟩

end MathlibExt.DGBimodule
