import MathlibExt.DGBimodule.Balanced
import MathlibExt.DGBimodule.InjectiveHom
import MathlibExt.DGBimodule.GradedGrowth
import MathlibExt.DGBimodule.GradedLift
import Mathlib.Order.Zorn

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The torsion part of a graded injective module is injective

`L` is a left noetherian algebra over a commutative ring, graded in degrees `≥ 0`.

* `exists_torsion_complement`: a graded module `D` has a graded submodule `W` that meets the torsion part in `0` and such
  that `D / W` is torsion.
* `gammaLeft_injectiveLeft`: if the terms of a complex `I` are injective, then so are those of its torsion part.
-/

set_option autoImplicit false

open DirectSum MulOpposite

noncomputable section

namespace MathlibExt.DGBimodule

universe u

variable {R L : Type u} [CommRing R] [Ring L] [Algebra R L] {𝓛 : ℤ → Submodule R L}

theorem torsion_smul (h : IsGradedAlg 𝓛) {M : Type u} [AddCommGroup M] [Module R M] [Module L M] [IsScalarTower R L M] (a : L)
    {x : M} (hx : x ∈ torsion 𝓛 M) : a • x ∈ torsion 𝓛 M := by
  refine induction h.internal (p := fun a => a • x ∈ torsion 𝓛 M) ?_ ?_ (fun g a ha => ?_) a
  · simp only [zero_smul]; exact zero_mem _
  · intro a b ha hb; simp only [add_smul]; exact add_mem ha hb
  · obtain ⟨n, hn⟩ := hx
    exact ⟨n - g, fun m hm b hb => by rw [smul_smul]; exact hn (m + g) (by omega) _ (h.mul_mem hb ha)⟩

/-- The torsion part of a graded module, as a submodule. -/
def torsL (h : IsGradedAlg 𝓛) (M : Type u) [AddCommGroup M] [Module R M] [Module L M] [IsScalarTower R L M] :
    Submodule L M where
  carrier := torsion 𝓛 M
  add_mem' := add_mem
  zero_mem' := zero_mem _
  smul_mem' a _ hx := torsion_smul h a hx

theorem torsion_proj (D : GrMod 𝓛) (g : ℤ) {x : D.X} (hx : x ∈ torsion 𝓛 D.X) : proj D.internal g x ∈ torsion 𝓛 D.X := by
  obtain ⟨n, hn⟩ := hx
  exact ⟨n, fun m hm a ha => by rw [← D.proj_smul ha, hn m hm a ha, map_zero]⟩

/-- **A graded submodule with torsion quotient that meets the torsion part in zero.** -/
theorem exists_torsion_complement [IsNoetherianRing L] (h : IsGradedAlg 𝓛) (hn : ∀ n < 0, 𝓛 n = ⊥) (D : GrMod 𝓛) :
    ∃ W : Submodule L D.X, (∀ g, ∀ x ∈ W, proj D.internal g x ∈ W) ∧ (∀ x ∈ W, x ∈ torsion 𝓛 D.X → x = 0) ∧
      ∀ x, ∃ n : ℤ, ∀ m, n ≤ m → ∀ a ∈ 𝓛 m, a • x ∈ W := by
  let 𝒲 : Set (Submodule L D.X) := {W | (∀ g, ∀ x ∈ W, proj D.internal g x ∈ W) ∧ ∀ x ∈ W, x ∈ torsion 𝓛 D.X → x = 0}
  obtain ⟨W, ⟨hW1, hW2⟩, hmax⟩ : ∃ W, Maximal (· ∈ 𝒲) W := by
    refine zorn_le₀ 𝒲 fun c hc hch => ?_
    obtain rfl | hne := c.eq_empty_or_nonempty
    · exact ⟨⊥, ⟨fun g x hx => by rw [Submodule.mem_bot] at hx ⊢; rw [hx, map_zero], fun x hx _ => (Submodule.mem_bot L).1 hx⟩,
        fun z hz => hz.elim⟩
    · refine ⟨sSup c, ⟨fun g x hx => ?_, fun x hx ht => ?_⟩, fun z hz => le_sSup hz⟩
      · obtain ⟨W, hW, hx⟩ := (Submodule.mem_sSup_of_directed hne hch.directedOn).1 hx
        exact (Submodule.mem_sSup_of_directed hne hch.directedOn).2 ⟨W, hW, (hc hW).1 g x hx⟩
      · obtain ⟨W, hW, hx⟩ := (Submodule.mem_sSup_of_directed hne hch.directedOn).1 hx
        exact (hc hW).2 x hx ht
  refine ⟨W, hW1, hW2, fun x => ?_⟩
  refine induction D.internal (p := fun x => ∃ n : ℤ, ∀ m, n ≤ m → ∀ a ∈ 𝓛 m, a • x ∈ W) ?_ ?_ (fun g x hx => ?_) x
  · exact ⟨0, fun m _ a _ => by rw [smul_zero]; exact zero_mem _⟩
  · rintro x y ⟨n, h1⟩ ⟨n', h2⟩
    exact ⟨max n n', fun m hm a ha => by
      rw [smul_add]
      exact add_mem (h1 m (le_trans (le_max_left _ _) hm) a ha) (h2 m (le_trans (le_max_right _ _) hm) a ha)⟩
  -- the homogeneous elements `a` with `a x` in `T + W`
  let T := torsL h D.X
  let P : Set L := {a | (∃ m, a ∈ 𝓛 m) ∧ a • x ∈ T ⊔ W}
  obtain ⟨E, hE, hspan⟩ := Submodule.fg_span_iff_fg_span_finset_subset P |>.1 (IsNoetherian.noetherian (Submodule.span L P))
  choose! deg hdeg using fun c (hc : c ∈ E) => (hE hc).1
  have hbd : ∀ c ∈ E, ∃ n : ℤ, ∀ m, n ≤ m → ∀ b ∈ 𝓛 m, b • c • x ∈ W := fun c hc => by
    obtain ⟨t, ⟨n, ht⟩, w, hw, e⟩ := Submodule.mem_sup.1 (hE hc).2
    exact ⟨n, fun m hm b hb => by rw [← e, smul_add, ht m hm b hb, zero_add]; exact W.smul_mem b hw⟩
  choose! ν hν using hbd
  obtain ⟨d, hd⟩ : ∃ d : ℤ, ∀ c ∈ E, ν c + deg c ≤ d := by
    obtain ⟨d, hd⟩ := (E.image fun c => ν c + deg c).exists_le
    exact ⟨d, fun c hc => hd _ (Finset.mem_image_of_mem _ hc)⟩
  have key : ∀ m, d ≤ m → ∀ a ∈ 𝓛 m, a • x ∈ T ⊔ W → a • x ∈ W := fun m hm a ha hax => by
    have h1 : a ∈ Submodule.span L (E : Set L) := by
      rw [← hspan]; exact Submodule.subset_span ⟨⟨m, ha⟩, hax⟩
    let ev : L →ₗ[R] D.X := (Algebra.lsmul R R D.X (A := L)).toLinearMap.flip x
    exact GrMod.homogeneous_span h.internal (GrMod.reg h) (P := (W.restrictScalars R).comap ev)
      (E := (E : Set L)) (deg := deg) (fun c hc => hdeg c hc) (n := m) (fun (c : L) hc a ha => by
        change (a * c) • x ∈ W
        rw [mul_smul]
        exact hν c hc _ (by have := hd c hc; omega) a ha) ha h1
  -- add the elements `a x` with `a` of degree at least `d`
  let ev : L →ₗ[R] D.X := (Algebra.lsmul R R D.X (A := L)).toLinearMap.flip x
  let Q : ℤ → Submodule R D.X := fun j => if d ≤ j - g then (𝓛 (j - g)).map ev else ⊥
  have hQ1 : ∀ j, d ≤ j - g → Q j = (𝓛 (j - g)).map ev := fun j hj => if_pos hj
  have hQ0 : ∀ j, ¬ d ≤ j - g → Q j = ⊥ := fun j hj => if_neg hj
  have hQs : ∀ i, ∀ b ∈ 𝓛 i, ∀ j, ∀ z ∈ Q j, b • z ∈ Q (i + j) := fun i b hb j z hz => by
    by_cases hj : d ≤ j - g
    · rw [hQ1 j hj] at hz
      obtain ⟨a, ha, rfl⟩ := hz
      obtain hi | hi := lt_or_ge i 0
      · rw [hn i hi, Submodule.mem_bot] at hb
        rw [hb, zero_smul]; exact zero_mem _
      · rw [hQ1 _ (by omega)]
        refine ⟨b * a, ?_, mul_smul b a x⟩
        rw [show i + j - g = i + (j - g) by ring]
        exact h.mul_mem hb ha
    · rw [hQ0 j hj, Submodule.mem_bot] at hz
      rw [hz, smul_zero]; exact zero_mem _
  let U : Submodule L D.X :=
    { carrier := {y | ∀ j, proj D.internal j y ∈ Q j}
      add_mem' := fun hy hz j => by rw [map_add]; exact add_mem (hy j) (hz j)
      zero_mem' := fun j => by rw [map_zero]; exact zero_mem _
      smul_mem' := fun b y hy j => by
        refine induction h.internal (p := fun b => proj D.internal j (b • y) ∈ Q j) ?_ ?_ (fun i b hb => ?_) b
        · simp only [zero_smul, map_zero]; exact zero_mem _
        · intro a b ha hb; simp only [add_smul, map_add]; exact add_mem ha hb
        · have h1 := D.proj_smul hb (j - i) y
          have h2 := hQs i b hb (j - i) _ (hy (j - i))
          rw [← h1, add_sub_cancel] at h2
          exact h2 }
  have hsup : W ⊔ U ∈ 𝒲 := by
    refine ⟨fun j y hy => ?_, fun y hy ht => ?_⟩
    · obtain ⟨w, hw, u, hu, rfl⟩ := Submodule.mem_sup.1 hy
      rw [map_add]
      refine Submodule.add_mem_sup (hW1 j w hw) fun i => ?_
      by_cases hi : i = j
      · subst hi; rw [proj_same _ (proj_mem _ _ _)]; exact hu i
      · rw [proj_ne _ (Ne.symm hi) (proj_mem _ _ _)]; exact zero_mem _
    · obtain ⟨w, hw, u, hu, rfl⟩ := Submodule.mem_sup.1 hy
      have hu1 : ∀ j, proj D.internal j u ∈ W := fun j => by
        have h1 := hu j
        by_cases hj : d ≤ j - g
        · rw [hQ1 j hj] at h1
          obtain ⟨a, ha, e⟩ := h1
          have e : a • x = proj D.internal j u := e
          rw [← e]
          refine key _ hj a ha (e ▸ ?_)
          have h2 : proj D.internal j u = proj D.internal j (w + u) + -proj D.internal j w := by rw [map_add]; abel
          rw [h2]
          exact Submodule.add_mem_sup (torsion_proj D j ht) (W.neg_mem (hW1 j w hw))
        · rw [hQ0 j hj, Submodule.mem_bot] at h1
          rw [h1]; exact zero_mem _
      have hu2 : u ∈ W := by
        obtain ⟨s, hs⟩ := exists_sum D.internal u
        rw [hs]; exact W.sum_mem fun j _ => hu1 j
      exact hW2 _ (W.add_mem hw hu2) ht
  refine ⟨d, fun m hm a ha => hmax hsup le_sup_left (Submodule.mem_sup_right fun j => ?_)⟩
  have h1 := D.smul_mem ha hx
  by_cases hj : m + g = j
  · subst hj
    rw [proj_same _ h1, hQ1 _ (by omega)]
    exact ⟨a, by rwa [add_sub_cancel_right], rfl⟩
  · rw [proj_ne _ hj h1]; exact zero_mem _

theorem mem_gammaLeft_torsion {h : IsGradedAlg 𝓛} {I : Bi 𝓛} (x : (gammaLeft h I).X) : x.1 ∈ torsion 𝓛 I.X := by
  refine Submodule.iSup_induction (fun i => I.gr i ⊓ torsion 𝓛 I.X) (motive := fun x => x ∈ torsion 𝓛 I.X) x.2
    (fun i x hx => hx.2) (zero_mem _) fun x y hx hy => add_mem hx hy

/-- **The torsion part of a complex of injectives is a complex of injectives.** -/
theorem gammaLeft_injectiveLeft [IsNoetherianRing L] (h : IsGradedAlg 𝓛) (hn : ∀ n < 0, 𝓛 n = ⊥) {I : Bi 𝓛}
    (hI : I.InjectiveLeft) : (gammaLeft h I).InjectiveLeft := by
  intro p M N i hi hig φ hφ
  let D := I.tot 0
  obtain ⟨W, hW1, hW2, hW3⟩ := exists_torsion_complement h hn D
  have hL := h.internal
  -- the torsion part of `I` is a summand of `I` in cohomological degree `p`
  let c : D.X →ₗ[L] I.X :=
    { toFun := cohProj I p
      map_add' := map_add _
      map_smul' := cohProj_left hL p }
  have hc : ∀ g, ∀ x ∈ D.gr g, c x ∈ I.gr (p, g) := fun g x hx => by
    refine Submodule.iSup_induction (fun q : ℤ => I.gr (q, g - 0)) (motive := fun x => c x ∈ I.gr (p, g)) hx (fun q x hx => ?_)
      (by simp only [map_zero]; exact zero_mem _) fun x y hx hy => by simp only [map_add]; exact add_mem hx hy
    rw [sub_zero] at hx
    change cohProj I p x ∈ _
    by_cases hq : q = p
    · subst hq; rw [cohProj_same hx]; exact hx
    · rw [cohProj_ne hq hx]; exact zero_mem _
  let T := D.sub (torsL h D.X) fun g x hx => torsion_proj D g hx
  obtain ⟨r, hr1, hr2⟩ := hI p T (D.quot W hW1) (W.mkQ ∘ₗ (torsL h D.X).subtype)
    ((injective_iff_map_eq_zero _).2 fun x hx => Subtype.ext (hW2 x.1 ((Submodule.Quotient.mk_eq_zero W).1 hx) x.2))
    (fun g x hx => ⟨x.1, hx, rfl⟩) (c ∘ₗ (torsL h D.X).subtype) fun g x hx => hc g x.1 hx
  let ρ : I.X →ₗ[L] I.X := r ∘ₗ W.mkQ
  have hρ1 : ∀ x, ρ x ∈ torsion 𝓛 I.X := fun x => by
    obtain ⟨n, hx⟩ := hW3 x
    exact ⟨n, fun m hm a ha => by
      rw [← map_smul]
      exact (congrArg r ((Submodule.Quotient.mk_eq_zero W).2 (hx m hm a ha))).trans (map_zero r)⟩
  have hρ2 : ∀ g, ∀ x ∈ I.gr (p, g), ρ x ∈ I.gr (p, g) := fun g x hx => hr1 g _ ⟨x, by
    have := BiCpx.mem_tot (g := 0) hx
    rwa [add_zero] at this, rfl⟩
  have hρ3 : ∀ x ∈ torsion 𝓛 I.X, ρ x = cohProj I p x := fun x hx => hr2 ⟨x, hx⟩
  -- extend to `I` and project
  obtain ⟨ψ, h1, h2⟩ := hI p M N i hi hig
    ({ toFun := fun m => (φ m).1, map_add' := fun x y => congrArg Subtype.val (map_add φ x y)
       map_smul' := fun a x => congrArg Subtype.val (map_smul φ a x) } : M.X →ₗ[L] I.X) fun g m hm => (hφ g m hm).1
  have h3 : ∀ g, ∀ n ∈ N.gr g, ρ (ψ n) ∈ I.gr (p, g) ⊓ torsion 𝓛 I.X := fun g n hn => ⟨hρ2 g _ (h1 g n hn), hρ1 _⟩
  have h4 : ∀ n, ρ (ψ n) ∈ ⨆ i, I.gr i ⊓ torsion 𝓛 I.X := fun n => by
    refine induction N.internal (p := fun n => ρ (ψ n) ∈ ⨆ i, I.gr i ⊓ torsion 𝓛 I.X) ?_ ?_
      (fun g n hn => Submodule.mem_iSup_of_mem (p, g) (h3 g n hn)) n
    · simp only [map_zero]; exact zero_mem _
    · intro x y hx hy; simp only [map_add]; exact add_mem hx hy
  refine ⟨{ toFun := fun n => (⟨ρ (ψ n), h4 n⟩ : (gammaLeft h I).X)
            map_add' := fun x y => Subtype.ext (by simp only [map_add]; rfl)
            map_smul' := fun a x => Subtype.ext (by simp only [map_smul]; rfl) }, fun g n hn => h3 g n hn, fun m => ?_⟩
  refine LinearMap.congr_fun (hom_ext M.internal (R := R) (N := (gammaLeft h I).X)
    (f := LinearMap.restrictScalars R
      ({ toFun := fun m => (⟨ρ (ψ (i m)), h4 (i m)⟩ : (gammaLeft h I).X)
         map_add' := fun x y => Subtype.ext (by simp only [map_add]; rfl)
         map_smul' := fun a x => Subtype.ext (by simp only [map_smul]; rfl) } : M.X →ₗ[L] (gammaLeft h I).X))
    (g := φ.restrictScalars R) fun g m hm => Subtype.ext ?_) m
  change ρ (ψ (i m)) = (φ m).1
  have h5 := hφ g m hm
  rw [h2]
  exact (hρ3 _ h5.2).trans (cohProj_same h5.1)

theorem gammaLeft_bounded {h : IsGradedAlg 𝓛} {I : Bi 𝓛} (hb : I.Bounded) : (gammaLeft h I).Bounded := by
  obtain ⟨n, hn⟩ := hb
  refine ⟨n, fun p g hp => ?_⟩
  rw [eq_bot_iff]
  intro x hx
  have h1 : x.1 ∈ I.gr (p, g) := hx.1
  rw [hn p g hp, Submodule.mem_bot] at h1
  exact (Submodule.mem_bot R).2 (Subtype.ext h1)

end MathlibExt.DGBimodule
