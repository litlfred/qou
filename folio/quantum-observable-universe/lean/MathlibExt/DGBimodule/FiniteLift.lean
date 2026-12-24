import MathlibExt.DGBimodule.Local
import Mathlib.RingTheory.Noetherian.Basic

/-!
# Maps from a finitely generated graded module to the complex at `s = 1`, `t = 1`

`C` is a finitely generated graded module over the noetherian graded ring `S`, and `Y` is `X` at `s = 1`, `t = 1`.

* `IsDehom.exists_lift`: a map `f : C → Y` that is linear over `S` is `kap δ (2 N) ∘ Φ` for a homogeneous `S`-linear map
  `Φ : C → X`.
* `IsDehom.exists_kill`: if `kap δ (2 N) ∘ Φ = 0`, then a power of `s t` kills `Φ`.
-/

set_option autoImplicit false

open DirectSum

noncomputable section

namespace MathlibExt.DGBimodule

universe u v

section Graded

variable {R S T : Type u} {G : Type v} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [AddCommGroup G]
  [DecidableEq G] {𝒮 : G → Submodule R S} {𝒯 : G → Submodule R T}

theorem proj_smul (X : BiCpx 𝒮 𝒯) {g : G} {a : S} (ha : a ∈ 𝒮 g) (p : ℤ) (h : G) (x : X.X) :
    proj X.internal (p, g + h) (a • x) = a • proj X.internal (p, h) x := by
  refine LinearMap.congr_fun (hom_ext X.internal (f := proj X.internal (p, g + h) ∘ₗ Algebra.lsmul R R X.X a)
    (g := Algebra.lsmul R R X.X a ∘ₗ proj X.internal (p, h)) fun i x hx => ?_) x
  change proj X.internal (p, g + h) (a • x) = a • proj X.internal (p, h) x
  by_cases hi : i = (p, h)
  · subst hi; rw [proj_same _ hx, proj_same _ (X.left_mem ha hx)]
  · rw [proj_ne _ hi hx, smul_zero]
    refine proj_ne _ (fun e => hi ?_) (X.left_mem (p := i.1) (h := i.2) ha hx)
    rw [Prod.mk.injEq] at e
    exact Prod.ext e.1 (add_left_cancel e.2)

/-- A finitely generated graded module has finitely many homogeneous generators. -/
theorem exists_generators (C : BiCpx 𝒮 𝒯) [h : Module.Finite S C.X] :
    ∃ E : Finset C.X, (∀ c ∈ E, ∃ i, c ∈ C.gr i) ∧ Submodule.span S (E : Set C.X) = ⊤ := by
  classical
  obtain ⟨E, hE⟩ := h.1
  choose s hs using exists_sum C.internal
  refine ⟨E.biUnion fun x => (s x).image fun i => proj C.internal i x, fun c hc => ?_, ?_⟩
  · simp only [Finset.mem_biUnion, Finset.mem_image] at hc
    obtain ⟨x, -, i, -, rfl⟩ := hc
    exact ⟨i, proj_mem _ _ _⟩
  · rw [eq_top_iff, ← hE, Submodule.span_le]
    intro x hx
    rw [SetLike.mem_coe, hs x]
    refine Submodule.sum_mem _ fun i hi => Submodule.subset_span ?_
    simp only [Finset.coe_biUnion, Set.mem_iUnion, Finset.coe_image, Set.mem_image]
    exact ⟨x, hx, i, hi, rfl⟩

end Graded

variable {R S T T₁ A B : Type u} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [Ring A] [Algebra R A]
  [Ring B] [Algebra R B] [Ring T₁] [Algebra R T₁] {𝒮 : ℤ → Submodule R S} {𝒯 : ℤ → Submodule R T}
  {𝒯₁ : ℤ → Submodule R T₁} {𝒜 : Unit → Submodule R A}
  {ℬ : Unit → Submodule R B} {s : S} {t : T} {πS : S →ₐ[R] A} {πT : T →ₐ[R] B}

/-- Multiplication by `(s t)^k` is linear over `S`. -/
def stPow {X : BiCpx 𝒮 𝒯} (hs : ∀ x, s * x = x * s) (t : T) (k : ℕ) : X.X →ₗ[S] X.X where
  toFun x := s ^ k • t ^ k • x
  map_add' x y := by rw [smul_add, smul_add]
  map_smul' a x := by
    rw [RingHom.id_apply, ← smul_comm a (t ^ k) x, smul_smul, smul_smul, (Commute.pow_left (show Commute s a from hs a) k).eq]

theorem stPow_apply {X : BiCpx 𝒮 𝒯} (hs : ∀ x, s * x = x * s) (k : ℕ) (x : X.X) : stPow hs t k x = s ^ k • t ^ k • x := rfl

theorem st_mono {X : BiCpx 𝒮 𝒯} {k l : ℕ} (hkl : k ≤ l) {x : X.X} (h : s ^ k • t ^ k • x = 0) : s ^ l • t ^ l • x = 0 := by
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' hkl
  rw [pow_add, pow_add, mul_smul, mul_smul, smul_comm (s ^ k) (t ^ j), h, smul_zero, smul_zero]

/-- If each element of a finitely generated submodule is killed by a power of `s t`, then one power kills all. -/
theorem exists_uniform {X : BiCpx 𝒮 𝒯} (hs : ∀ x, s * x = x * s) {K : Submodule S X.X} (hK : K.FG)
    (h : ∀ x ∈ K, ∃ k : ℕ, s ^ k • t ^ k • x = 0) : ∃ k : ℕ, ∀ x ∈ K, s ^ k • t ^ k • x = 0 := by
  obtain ⟨E, rfl⟩ := hK
  choose! k hk using h
  refine ⟨∑ x ∈ E, k x, fun x hx => ?_⟩
  have : Submodule.span S (E : Set X.X) ≤ LinearMap.ker (stPow (X := X) hs t (∑ x ∈ E, k x)) :=
    Submodule.span_le.2 fun x hx => LinearMap.mem_ker.2
      (st_mono (Finset.single_le_sum (fun _ _ => Nat.zero_le _) hx) (hk x (Submodule.subset_span hx)))
  exact LinearMap.mem_ker.1 (this hx)

namespace IsDehom

variable {hS : IsPointOne 𝒮 s πS} {hT : IsPointOne 𝒯 t πT} {X : BiCpx 𝒮 𝒯} {Y : BiCpx 𝒜 ℬ} {δ : X.X →ₗ[R] Y.X}

variable (h : IsDehom hS hT X Y δ) (C : BiCpx 𝒮 𝒯₁) [Module.Finite S C.X]
include h

theorem exists_kill {m N : ℤ} {Φ : C.X →ₗ[R] X.X} (h1 : ∀ (u : S) c, Φ (u • c) = u • Φ c)
    (h2 : ∀ p n, ∀ c ∈ C.gr (p, n), Φ c ∈ X.gr (p + m, n + 2 * N)) (h3 : ∀ c, kap s t δ (2 * N) (Φ c) = 0) :
    ∃ k : ℕ, ∀ c, s ^ k • t ^ k • Φ c = 0 := by
  obtain ⟨E, hE, hs⟩ := exists_generators C
  let Ψ : C.X →ₗ[S] X.X := { toFun := Φ, map_add' := map_add Φ, map_smul' := h1 }
  have : ∀ c : C.X, ∃ k : ℕ, c ∈ E → s ^ k • t ^ k • Φ c = 0 := fun c => by
    by_cases hc : c ∈ E
    · obtain ⟨i, hi⟩ := hE c hc
      obtain ⟨k, hk⟩ := h.kap_zero (h2 i.1 i.2 c hi) (h3 c)
      exact ⟨k, fun _ => hk⟩
    · exact ⟨0, fun h => (hc h).elim⟩
  choose k hk using this
  refine ⟨∑ c ∈ E, k c, fun c => ?_⟩
  have : (⊤ : Submodule S C.X) ≤ LinearMap.ker (stPow (X := X) hS.central t (∑ x ∈ E, k x) ∘ₗ Ψ) := by
    rw [← hs]
    exact Submodule.span_le.2 fun x hx => LinearMap.mem_ker.2
      (st_mono (Finset.single_le_sum (fun _ _ => Nat.zero_le _) hx) (hk x hx))
  exact LinearMap.mem_ker.1 (this (Submodule.mem_top (x := c)))

/-- **A map to the complex at `s = 1`, `t = 1` lifts to a homogeneous map.** -/
theorem exists_lift [IsNoetherianRing S] {m : ℤ} {f : C.X →ₗ[R] Y.X} (h1 : ∀ (u : S) c, f (u • c) = πS u • f c)
    (h2 : ∀ p n, ∀ c ∈ C.gr (p, n), f c ∈ Y.gr (p + m, ())) :
    ∃ N₀ : ℤ, ∀ N ≥ N₀, ∃ Φ : C.X →ₗ[R] X.X, (∀ (u : S) c, Φ (u • c) = u • Φ c) ∧
      (∀ p n, ∀ c ∈ C.gr (p, n), Φ c ∈ X.gr (p + m, n + 2 * N)) ∧ ∀ c, kap s t δ (2 * N) (Φ c) = f c := by
  obtain ⟨E, hE, hs⟩ := exists_generators C
  -- representatives of the images of the generators
  have h3 : ∀ c : C.X, ∃ b : ℤ, c ∈ E → ∀ N ≥ b, ∃ i, c ∈ C.gr i ∧ ∃ x ∈ X.gr (i.1 + m, i.2 + 2 * N),
      kap s t δ (2 * N) x = f c := fun c => by
    by_cases hc : c ∈ E
    · obtain ⟨i, hi⟩ := hE c hc
      obtain ⟨N₀, hN⟩ := h.kap_surj (h2 i.1 i.2 c hi)
      exact ⟨max N₀ (N₀ - i.2), fun _ N hN' => ⟨i, hi, hN N i.2 (le_trans (le_max_left _ _) hN') (by
        have := le_trans (le_max_right _ _) hN'; omega)⟩⟩
    · exact ⟨0, fun h => (hc h).elim⟩
  choose b hb using h3
  set M : ℤ := ∑ c ∈ E, |b c| with hM
  have hbM : ∀ c ∈ E, b c ≤ M := fun c hc => le_trans (le_abs_self _)
    (Finset.single_le_sum (f := fun c => |b c|) (fun _ _ => abs_nonneg _) hc)
  choose! i hi x hx hxf using fun c (hc : c ∈ E) => hb c hc M (hbM c hc)
  -- the graph
  let Γ : Submodule S (C.X × X.X) := Submodule.span S ((fun c => (c, x c)) '' (E : Set C.X))
  have hfg : Γ.FG := Submodule.fg_span ((Finset.finite_toSet E).image _)
  have hΓ : ∀ z ∈ Γ, kap s t δ (2 * M) z.2 = f z.1 := fun z hz => by
    refine Submodule.span_induction (p := fun z _ => kap s t δ (2 * M) z.2 = f z.1) ?_ ?_ ?_ ?_ hz
    · rintro _ ⟨c, hc, rfl⟩; exact hxf c hc
    · simp only [Prod.snd_zero, Prod.fst_zero, map_zero]
    · intro y z _ _ hy hz; rw [Prod.snd_add, Prod.fst_add, map_add, map_add, hy, hz]
    · intro a z _ hz; rw [Prod.smul_snd, Prod.smul_fst, h.kap_left, h1, hz]
  have hpr : ∀ z ∈ Γ, ∀ p n, ((proj C.internal (p, n) z.1, proj X.internal (p + m, n + 2 * M) z.2) : C.X × X.X) ∈ Γ := by
    intro z hz
    refine Submodule.span_induction (p := fun z _ => ∀ p n, ((proj C.internal (p, n) z.1,
      proj X.internal (p + m, n + 2 * M) z.2) : C.X × X.X) ∈ Γ) ?_ ?_ ?_ ?_ hz
    · rintro _ ⟨c, hc, rfl⟩ p n
      by_cases e : i c = (p, n)
      · have e1 := hi c hc
        have e2 := hx c hc
        rw [e] at e1 e2
        rw [proj_same _ e1, proj_same _ e2]
        exact Submodule.subset_span ⟨c, hc, rfl⟩
      · rw [proj_ne _ e (hi c hc), proj_ne _ (fun e' => e ?_) (hx c hc)]
        · exact zero_mem _
        · rw [Prod.mk.injEq] at e'
          exact Prod.ext (add_right_cancel e'.1) (add_right_cancel e'.2)
    · intro p n; rw [Prod.snd_zero, Prod.fst_zero, map_zero, map_zero]; exact zero_mem _
    · intro y z _ _ hy hz p n; rw [Prod.snd_add, Prod.fst_add, map_add, map_add]; exact add_mem (hy p n) (hz p n)
    · intro a z _ hz
      refine induction hS.graded.internal (p := fun a => ∀ p n, ((proj C.internal (p, n) (a • z).1,
        proj X.internal (p + m, n + 2 * M) (a • z).2) : C.X × X.X) ∈ Γ) ?_ ?_ ?_ a
      · intro p n; rw [zero_smul, Prod.snd_zero, Prod.fst_zero, map_zero, map_zero]; exact zero_mem _
      · intro a b ha hb p n; rw [add_smul, Prod.snd_add, Prod.fst_add, map_add, map_add]; exact add_mem (ha p n) (hb p n)
      · intro g a ha p n
        have e1 := proj_smul C ha p (n - g) z.1
        have e2 := proj_smul X ha (p + m) (n - g + 2 * M) z.2
        rw [add_sub_cancel] at e1
        rw [show g + (n - g + 2 * M) = n + 2 * M by ring] at e2
        rw [Prod.smul_snd, Prod.smul_fst, e1, e2]
        exact Submodule.smul_mem _ a (hz p (n - g))
  -- the elements over zero are killed by a power of `s t`
  let K : Submodule S X.X := Γ.comap (LinearMap.inr S C.X X.X)
  have hKt : ∀ y ∈ K, ∃ k : ℕ, s ^ k • t ^ k • y = 0 := fun y hy => by
    have hj : ∀ j : ℤ × ℤ, ∃ k : ℕ, s ^ k • t ^ k • proj X.internal j y = 0 := fun j => by
      have := hpr _ hy (j.1 - m) (j.2 - 2 * M)
      rw [sub_add_cancel, sub_add_cancel] at this
      have h0 := hΓ _ this
      change kap s t δ (2 * M) (proj X.internal j y) = f (proj C.internal _ 0) at h0
      rw [map_zero, map_zero] at h0
      exact h.kap_zero (proj_mem _ _ _) h0
    choose k hk using hj
    obtain ⟨σ, hσ⟩ := exists_sum X.internal y
    refine ⟨∑ j ∈ σ, k j, ?_⟩
    rw [← stPow_apply hS.central, hσ, map_sum]
    exact Finset.sum_eq_zero fun j hj => st_mono (Finset.single_le_sum (fun _ _ => Nat.zero_le _) hj) (hk j)
  haveI : IsNoetherian S Γ := isNoetherian_of_fg_of_noetherian Γ hfg
  have hKfg : K.FG := Submodule.fg_of_fg_map_injective (LinearMap.inr S C.X X.X) LinearMap.inr_injective
    (isNoetherian_submodule.1 this _ (Submodule.map_comap_le _ _))
  obtain ⟨k, hk⟩ := exists_uniform hS.central hKfg hKt
  -- the map
  let pr : Γ →ₗ[S] C.X := LinearMap.fst S C.X X.X ∘ₗ Γ.subtype
  have hpr' : Function.Surjective pr := by
    rw [← LinearMap.range_eq_top, LinearMap.range_comp, Submodule.range_subtype, Submodule.map_span, ← Set.image_comp]
    refine Eq.trans ?_ hs
    exact congrArg _ (Set.image_id _)
  have key : ∀ l : ℕ, k ≤ l → ∃ Φ : C.X →ₗ[S] X.X, ∀ z : Γ, Φ z.1.1 = s ^ l • t ^ l • z.1.2 := fun l hl => by
    let g : Γ →ₗ[S] X.X := stPow hS.central t l ∘ₗ LinearMap.snd S C.X X.X ∘ₗ Γ.subtype
    have hg : LinearMap.ker pr ≤ LinearMap.ker g := fun z hz => by
      have : z.1 = LinearMap.inr S C.X X.X z.1.2 := Prod.ext (LinearMap.mem_ker.1 hz) rfl
      exact LinearMap.mem_ker.2 (st_mono hl (hk _ (by
        change LinearMap.inr S C.X X.X z.1.2 ∈ Γ
        rw [← this]; exact z.2)))
    refine ⟨(LinearMap.ker pr).liftQ g hg ∘ₗ (pr.quotKerEquivOfSurjective hpr').symm.toLinearMap, fun z => ?_⟩
    have : (pr.quotKerEquivOfSurjective hpr').symm z.1.1 = Submodule.Quotient.mk z := by
      rw [LinearEquiv.symm_apply_eq]; rfl
    rw [LinearMap.comp_apply, LinearEquiv.coe_coe, this]; rfl
  refine ⟨M + k, fun N hN => ?_⟩
  obtain ⟨l, hl⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ N - M by omega)
  obtain ⟨Φ, hΦ⟩ := key l (by omega)
  refine ⟨Φ.restrictScalars R, fun u c => map_smul Φ u c, fun p n c hc => ?_, fun c => ?_⟩
  · obtain ⟨z, rfl⟩ := hpr' c
    have h4 := hpr z.1 z.2 p n
    have h5 : proj C.internal (p, n) z.1.1 = z.1.1 := proj_same _ hc
    have h6 := hΦ ⟨_, h4⟩
    change Φ (proj C.internal (p, n) z.1.1) = s ^ l • t ^ l • proj X.internal (p + m, n + 2 * M) z.1.2 at h6
    rw [h5] at h6
    change Φ z.1.1 ∈ _
    rw [h6]
    have := X.left_mem (hS.pow_mem l) (X.right_mem (hT.pow_mem l) (proj_mem X.internal (p + m, n + 2 * M) z.1.2))
    rwa [show (l : ℤ) + (l + (n + 2 * M)) = n + 2 * N by omega] at this
  · obtain ⟨z, rfl⟩ := hpr' c
    change kap s t δ (2 * N) (Φ z.1.1) = f z.1.1
    rw [hΦ, ← hΓ z.1 z.2, show 2 * N = 2 * M + 2 * l by omega, h.kap_st]

end IsDehom

end MathlibExt.DGBimodule
