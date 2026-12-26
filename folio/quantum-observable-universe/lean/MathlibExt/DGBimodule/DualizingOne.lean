import MathlibExt.DGBimodule.DualOne

/-!
# The complex at `s = 1`, `t = 1` is dualizing

* `IsDehom.fgLeft`: finitely generated cohomology.
* `IsDualizing.dehom`: a dualizing complex on whose cohomology `s` and `t` act in the same way gives a dualizing complex at
  `s = 1`, `t = 1`.
* `IsDualizing.shift`: a shift of a dualizing complex is dualizing.
* `specialize_isDualizing`: the case of a rigid dualizing complex over the Rees algebra.
-/

set_option autoImplicit false

open DirectSum MulOpposite

noncomputable section

namespace MathlibExt.DGBimodule

universe u v

section QIso

variable {R S T : Type u} {G : Type v} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [AddCommGroup G]
  [DecidableEq G] {𝒮 : G → Submodule R S} {𝒯 : G → Submodule R T}

/-- Finite generation of the cohomology is invariant under isomorphism in the derived category. -/
theorem FGLeft.of_qiso {X Y : BiCpx 𝒮 𝒯} (h : BiCpx.QIso X Y) (hX : X.FGLeft) : Y.FGLeft := by
  refine (h.iff (p := fun X => X.FGLeft) fun X Y ρ hρ => ⟨?_, ?_⟩).1 hX
  · rintro ⟨g, h1, h2⟩
    obtain ⟨g', hg'⟩ := exists_finset_image ρ.f g
    refine ⟨g', fun y hy => ?_, fun y hy => ?_⟩
    · obtain ⟨x, hx, rfl⟩ := hg'.subset (Finset.mem_coe.2 hy)
      rw [← ρ.comm, h1 x hx, map_zero]
    · obtain ⟨x, hx, z, rfl⟩ := hρ.surj y hy
      obtain ⟨v, hv, w, rfl⟩ := h2 x hx
      let ρS : X.X →ₗ[S] Y.X := { toFun := ρ.f, map_add' := map_add ρ.f, map_smul' := ρ.left }
      refine ⟨ρ.f v, ?_, ρ.f w + z, by rw [map_add, map_add, ρ.comm, add_assoc]⟩
      rw [hg']
      have := Submodule.mem_map_of_mem (f := ρS) hv
      rwa [Submodule.map_span] at this
  · rintro ⟨g, h1, h2⟩
    choose! f a b using fun y hy => hρ.surj y (h1 y hy)
    obtain ⟨g', hg'⟩ := exists_finset_image f g
    refine ⟨g', fun x hx => ?_, fun x hx => ?_⟩
    · obtain ⟨y, hy, rfl⟩ := hg'.subset (Finset.mem_coe.2 hx)
      exact a y hy
    · obtain ⟨v, hv, w, hw⟩ := h2 (ρ.f x) (by rw [← ρ.comm, hx, map_zero])
      have : ∃ u ∈ Submodule.span S (g' : Set X.X), X.d u = 0 ∧ ∃ z, v = ρ.f u + Y.d z := by
        refine Submodule.span_induction (p := fun v _ => ∃ u ∈ Submodule.span S (g' : Set X.X),
          X.d u = 0 ∧ ∃ z, v = ρ.f u + Y.d z) (fun y hy => ?_) ⟨0, zero_mem _, map_zero _, 0, by
            rw [map_zero, map_zero, add_zero]⟩ ?_ ?_ hv
        · obtain ⟨z, hz⟩ := b y hy
          exact ⟨f y, Submodule.subset_span (hg'.superset (Set.mem_image_of_mem _ hy)), a y hy, z, hz⟩
        · rintro _ _ _ _ ⟨u, c1, c2, z, rfl⟩ ⟨u', c1', c2', z', rfl⟩
          exact ⟨u + u', add_mem c1 c1', by rw [map_add, c2, c2', add_zero], z + z', by rw [map_add, map_add]; abel⟩
        · rintro r _ _ ⟨u, c1, c2, z, rfl⟩
          exact ⟨r • u, Submodule.smul_mem _ r c1, by rw [X.d_left, c2, smul_zero], r • z, by
            rw [ρ.left, Y.d_left, smul_add]⟩
      obtain ⟨u, c1, c2, z, rfl⟩ := this
      obtain ⟨k, hk⟩ := hρ.inj (x - u) (by rw [map_sub, hx, c2, sub_zero]) ⟨z + w, by rw [map_sub, hw, map_add]; abel⟩
      exact ⟨u, c1, k, by rw [← hk]; abel⟩

end QIso

section Dehom

variable {R S T A B : Type u} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [Ring A] [Algebra R A]
  [Ring B] [Algebra R B] {𝒮 : ℤ → Submodule R S} {𝒯 : ℤ → Submodule R T} {𝒜 : Unit → Submodule R A}
  {ℬ : Unit → Submodule R B} {s : S} {t : T} {πS : S →ₐ[R] A} {πT : T →ₐ[R] B}
  {hS : IsPointOne 𝒮 s πS} {hT : IsPointOne 𝒯 t πT} {X : BiCpx 𝒮 𝒯} {Y : BiCpx 𝒜 ℬ} {δ : X.X →ₗ[R] Y.X}

/-- **Finitely generated cohomology at `s = 1`, `t = 1`.** -/
theorem IsDehom.fgLeft (h : IsDehom hS hT X Y δ) (hst : Same X s t) (hX : X.FGLeft) : Y.FGLeft := by
  obtain ⟨g, hg, hgen⟩ := hX
  let κ := kap s t δ 0
  obtain ⟨g', hg'⟩ := exists_finset_image κ g
  let P : Submodule A Y.X := Submodule.span A (g' : Set Y.X)
  have hP : ∀ x ∈ Submodule.span S (g : Set X.X), κ x ∈ P := fun x hx => by
    refine Submodule.span_induction (p := fun x _ => κ x ∈ P) (fun x hx => Submodule.subset_span
      (hg'.superset (Set.mem_image_of_mem _ hx))) (by simp only [map_zero]; exact zero_mem _)
      (fun x y _ _ hx hy => by simp only [map_add]; exact add_mem hx hy) (fun a x _ hx => ?_) hx
    change kap s t δ 0 (a • x) ∈ P
    rw [h.kap_left]; exact P.smul_mem _ hx
  have key : ∀ i, ∀ y ∈ Y.gr i, Y.d y = 0 → ∃ z ∈ P, ∃ w, y = z + Y.d w := fun i y hy hd => by
    obtain ⟨N, hN⟩ := h.rep_cocycle (p := i.1) hy hd
    obtain ⟨x, hx, hx', rfl⟩ := hN (max N 0) (le_max_left _ _)
    obtain ⟨n, hn⟩ := Int.eq_ofNat_of_zero_le (le_max_right N 0)
    rw [hn] at hx
    obtain ⟨w, hw⟩ := hst.pow n (t ^ n • x) (by rw [X.d_right, hx', smul_zero])
    rw [diff_apply, sub_eq_iff_eq_add'] at hw
    obtain ⟨v, hv, u, rfl⟩ := hgen x hx'
    refine ⟨κ v, hP v hv, κ u + δ w, ?_⟩
    have h1 : κ (v + X.d u) = δ (t ^ (2 * n) • (v + X.d u)) := by
      refine (h.kap_eq hx (a := 0) (b := 2 * n) (by push_cast; ring)).trans ?_
      rw [pow_zero, one_smul]
    rw [← h.st_eq n (v + X.d u), hw, map_add, smul_smul, ← pow_add, ← two_mul, ← h1, map_add, map_add, h.d, ← add_assoc]
    exact congrArg (· + _) (congrArg (κ v + ·) (h.kap_d 0 u))
  refine ⟨g', fun y hy => ?_, fun y hy => ?_⟩
  · obtain ⟨x, hx, rfl⟩ := hg'.subset (Finset.mem_coe.2 hy)
    change Y.d (kap s t δ 0 x) = 0
    rw [← h.kap_d, hg x hx, map_zero]
  · choose a ha b hb using fun i => key i _ (proj_mem Y.internal i y) (BiCpx.proj_cocycle hy i)
    obtain ⟨σ, hσ⟩ := exists_sum Y.internal y
    refine ⟨∑ i ∈ σ, a i, Submodule.sum_mem _ fun i _ => ha i, ∑ i ∈ σ, b i, ?_⟩
    rw [map_sum, ← Finset.sum_add_distrib]
    exact hσ.trans (Finset.sum_congr rfl fun i _ => hb i)

theorem Same.swap (h : Same X s t) : Same X.swap t s := fun (x : X.X) hx => by
  obtain ⟨w, hw⟩ := h x hx
  refine ⟨(-w : X.X), ?_⟩
  change t • x - s • x = X.d (-w)
  rw [map_neg, ← hw, diff_apply, neg_sub]

/-- **A dualizing complex on whose cohomology `s` and `t` act in the same way is dualizing at `s = 1`, `t = 1`.** -/
theorem BiCpx.IsDualizing.dehom [IsNoetherianRing S] [IsNoetherianRing T] (hA : ∀ a, a ∈ 𝒜 ()) (hB : ∀ b, b ∈ ℬ ())
    (h : X.IsDualizing) (hst : Same X s t) : (DGBimodule.dehom (𝒜 := 𝒜) (ℬ := ℬ) X hS hT).IsDualizing := by
  obtain ⟨h1, h2, I, hI, hl, hr⟩ := h
  have hX := isDehom_dehom (𝒜 := 𝒜) (ℬ := ℬ) hS hT X
  have hI' := isDehom_dehom (𝒜 := 𝒜) (ℬ := ℬ) hS hT I
  have hsI : Same I s t := (Same.iff hI.qiso s t).1 hst
  have f1 : I.FGLeft := FGLeft.of_qiso hI.qiso h1
  have f2 : I.swap.FGLeft := FGLeft.of_qiso hI.qiso.swap h2
  exact ⟨hX.fgLeft hst h1, hX.swap.fgLeft hst.swap h2, _, ⟨QIso.dehom hS hT hI.qiso, hI'.bounded hI.bounded,
    hI'.injectiveLeft hA hI.left, hI'.swap.injectiveLeft hB hI.right⟩, hI'.dualLeft hA hB hI.left hI.bounded f1 hsI hl,
    hI'.swap.dualLeft hB hA hI.right hI.bounded f2 hsI.swap hr⟩

end Dehom

section Shift

variable {R S T : Type u} {G : Type v} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [AddCommGroup G]
  [DecidableEq G] {𝒮 : G → Submodule R S} {𝒯 : G → Submodule R T} {X I : BiCpx 𝒮 𝒯}

theorem negOnePow_smul {V : Type u} [AddCommGroup V] [Module R V] (m : ℤ) (x : V) : m.negOnePow • x = (eps m : R) • x := by
  rw [eps, Int.cast_smul_eq_zsmul]; rfl

namespace BiCpx

theorem FGLeft.shift (h : X.FGLeft) (n : ℤ) : (X.shift n).FGLeft := by
  obtain ⟨g, h1, h2⟩ := h
  refine ⟨g, fun x hx => (shift_d_eq_zero (X := X) n x).2 (h1 x hx), fun (z : X.X) hz => ?_⟩
  obtain ⟨y, hy, w, hw⟩ := h2 z ((shift_d_eq_zero (X := X) n z).1 hz)
  obtain ⟨w', hw'⟩ := (shift_coboundary (X := X) n (X.d w)).2 ⟨w, rfl⟩
  exact ⟨y, hy, w', hw.trans (congrArg (y + ·) hw')⟩

theorem Bounded.shift (h : X.Bounded) (n : ℤ) : (X.shift n).Bounded := by
  obtain ⟨N, hN⟩ := h
  exact ⟨N + |n|, fun p g hp => hN (p + n) g (by
    have := abs_sub_abs_le_abs_sub p (-n)
    rw [abs_neg, sub_neg_eq_add] at this; omega)⟩

theorem InjectiveLeft.shift (h : X.InjectiveLeft) (n : ℤ) : (X.shift n).InjectiveLeft :=
  fun p M N i hi hgr φ hφ => h (p + n) M N i hi hgr φ hφ

theorem DualLeft.shift (h : I.DualLeft) (n : ℤ) : (I.shift n).DualLeft where
  surj m g φ hφ hd := by
    have hd' : ∀ x : I.X, I.d (φ x) = m.negOnePow • φ (I.d x) := fun x => by
      have h1 : eps (R := R) n • I.d (φ x) = m.negOnePow • φ (eps (R := R) n • I.d x) := hd x
      have h2 := congrArg (eps (R := R) n • ·) h1
      beta_reduce at h2
      rw [negOnePow_smul (R := R), ← algebraMap_smul S (eps (R := R) n) (I.d x)] at h2
      erw [map_smul] at h2
      rw [algebraMap_smul] at h2
      simp only [smul_smul, ← mul_assoc, eps_mul_self, one_mul, one_smul] at h2
      rw [negOnePow_smul (R := R)]; refine h2.trans ?_
      erw [smul_smul]
      rw [mul_comm (eps (R := R) m), ← mul_assoc, eps_mul_self, one_mul]
      rfl
    obtain ⟨b, hb, hm, ψ, h1, h2⟩ := h.surj m g φ (fun p k x hx => by
      have := hφ (p - n) k x (by change x ∈ I.gr (p - n + n, k); rwa [sub_add_cancel])
      change φ x ∈ I.gr (p - n + m + n, k + g) at this
      rwa [show p - n + m + n = p + m by ring] at this) hd'
    refine ⟨b, hb, hm, eps (R := R) n • ψ, fun p k x hx => ?_, fun (x : I.X) => ?_⟩
    · have := Submodule.smul_mem _ (eps (R := R) n) (h1 (p + n) k x hx)
      rwa [show p + n + (m - 1) = p + (m - 1) + n by ring] at this
    · change φ x = b • x + (eps (R := R) n • I.d (eps (R := R) n • ψ x) +
        m.negOnePow • eps (R := R) n • ψ (eps (R := R) n • I.d x))
      rw [map_smul, LinearMap.map_smul_of_tower, smul_smul, smul_smul, eps_mul_self, one_smul, one_smul]
      exact h2 x
  inj g b hb := by
    rintro ⟨ψ', h1, h2⟩
    let ψ : I.X →ₗ[S] I.X := ψ'
    refine h.inj g b hb ⟨eps (R := R) n • ψ, fun p k x hx => ?_, fun (x : I.X) => ?_⟩
    · have := h1 (p - n) k x (by change x ∈ I.gr (p - n + n, k); rwa [sub_add_cancel])
      change ψ x ∈ I.gr (p - n + -1 + n, k + g) at this
      rw [show p - n + -1 + n = p + -1 by ring] at this
      exact Submodule.smul_mem _ (eps (R := R) n) this
    · have h3 : b • x = eps (R := R) n • I.d (ψ x) + ψ (eps (R := R) n • I.d x) := h2 x
      rw [LinearMap.map_smul_of_tower] at h3
      change b • x = I.d (eps (R := R) n • ψ x) + eps (R := R) n • ψ (I.d x)
      rw [map_smul]; exact h3

theorem IsInjectiveResolution.shift (h : X.IsInjectiveResolution I) (n : ℤ) :
    (X.shift n).IsInjectiveResolution (I.shift n) :=
  ⟨h.qiso.shift n, h.bounded.shift n, h.left.shift n, h.right.shift n⟩

theorem IsDualizing.shift (h : X.IsDualizing) (n : ℤ) : (X.shift n).IsDualizing := by
  obtain ⟨h1, h2, I, hI, hl, hr⟩ := h
  exact ⟨h1.shift n, h2.shift n, _, hI.shift n, hl.shift n, hr.shift n⟩

end BiCpx

end Shift

end MathlibExt.DGBimodule

namespace MathlibExt.RigidDual.RingFiltration

open DGBimodule

universe u

variable {R A : Type u} [CommRing R] [Ring A] [Algebra R A] {Φ : RingFiltration R A}

/-- The two actions of `t` agree on the cohomology of a rigid dualizing complex over the Rees algebra. -/
theorem same_T {X : Bi Φ.reesGr} (hX : IsRigidDualizing rees_graded X) : Same X Φ.T (op Φ.T) :=
  same_of_rigid rees_graded hX (g := 1) (mem_reesGr_iff (n := 1).2 ⟨_, rfl⟩) fun a => (Φ.commute_T a)

/-- **The complex `(X at t = 1)[-1]` is dualizing** if `X` is a rigid dualizing complex over the Rees algebra. -/
theorem specialize_isDualizing [IsNoetherianRing Φ.Rees] [IsNoetherianRing Φ.Reesᵐᵒᵖ] (hΦ : ∀ a : A, ∃ n, a ∈ Φ.F n)
    {X : Bi Φ.reesGr} (hX : IsRigidDualizing rees_graded X) : (specialize hΦ X).IsDualizing :=
  (BiCpx.IsDualizing.dehom (fun _ => Submodule.mem_top) (fun _ => Submodule.mem_top) hX.1 (same_T hX)).shift (-1)

end MathlibExt.RigidDual.RingFiltration
