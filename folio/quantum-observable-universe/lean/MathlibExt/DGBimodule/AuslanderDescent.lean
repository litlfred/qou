import MathlibExt.DGBimodule.AuslanderOne

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Auslander condition passes to `s = 1`, `t = 1`

* `IsDehom.auslanderLeft`: the condition for `I` gives the condition for `Y`.
* `AuslanderLeft.shift`: the condition does not depend on a shift.
* `specialize_isAuslander`: the case of the Rees algebra.
-/

set_option autoImplicit false

open DirectSum MulOpposite

noncomputable section

namespace MathlibExt.DGBimodule

universe u v

section Main

variable {R S T A B : Type u} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [Ring A] [Algebra R A]
  [Ring B] [Algebra R B] {𝒮 : ℤ → Submodule R S} {𝒯 : ℤ → Submodule R T} {𝒜 : Unit → Submodule R A}
  {ℬ : Unit → Submodule R B} {s : S} {t : T} {πS : S →ₐ[R] A} {πT : T →ₐ[R] B}
  {hS : IsPointOne 𝒮 s πS} {hT : IsPointOne 𝒯 t πT} {I : BiCpx 𝒮 𝒯} {Y : BiCpx 𝒜 ℬ} {δ : I.X →ₗ[R] Y.X}

/-- **The Auslander condition passes to `s = 1`, `t = 1`.** -/
theorem IsDehom.auslanderLeft (h : IsDehom hS hT I Y δ) [IsNoetherianRing S] [IsNoetherianRing T] (h𝒜 : IsGradedAlg 𝒜)
    (hA : ∀ a, a ∈ 𝒜 ()) (hB : ∀ b, b ∈ ℬ ()) (hI : I.InjectiveLeft) (hb : I.Bounded) (hfg : I.swap.FGLeft)
    (hst : Same I s t) (hd : I.DualLeft) (hAus : AuslanderLeft I) : AuslanderLeft Y := by
  intro M hM q W hW p hpq g₀ θ hθ1 hθ2 hθ3
  haveI : IsNoetherianRing A := isNoetherianRing_of_surjective S A πS.toRingHom hS.surjective
  haveI : IsNoetherianRing B := isNoetherianRing_of_surjective T B πT.toRingHom hT.surjective
  have hT' := hT.graded.internal
  -- elements of `W` have degree `q`
  have hWq : ∀ φ ∈ W, ∀ m, φ m ∈ Y.gr (q, ()) := fun φ hφ m => by
    refine Submodule.span_induction (p := fun φ _ => φ m ∈ Y.gr (q, ())) ?_ (zero_mem _)
      (fun _ _ _ _ hx hy => add_mem hx hy) (fun b _ _ hx => Y.right_mem (hB b) hx) (hW.graded hφ)
    rintro φ ⟨-, g, hg⟩
    exact hg () m (M.mem_unit m)
  have hcob : ∀ ψ : M.X →ₗ[A] Y.X, (∀ m, ψ m ∈ Y.gr (q - 1, ())) → ∀ φ : M.X →ₗ[A] Y.X, (∀ m, φ m = Y.d (ψ m)) → φ ∈ W :=
    fun ψ hψ φ hφ => hW.coboundary () ψ (fun _ m _ => hψ m) φ hφ
  have hθcob : ∀ ψ : M.X →ₗ[A] Y.X, (∀ m, ψ m ∈ Y.gr (q - 1, ())) → ∀ φ : W, (∀ m, φ.1 m = Y.d (ψ m)) → θ φ = 0 :=
    fun ψ hψ φ hφ => hθ2 () ψ (fun _ m _ => hψ m) φ hφ
  have hθq : ∀ φ : W, θ φ ∈ Y.gr (p, ()) := fun φ => hθ1 () φ fun _ m _ => hWq φ.1 φ.2 m
  let dA : Y.X →ₗ[A] Y.X := { toFun := Y.d, map_add' := map_add Y.d, map_smul' := Y.d_left }
  have hdA : ∀ {ψ : M.X →ₗ[A] Y.X}, (∀ m, ψ m ∈ Y.gr (q - 1, ())) → dA ∘ₗ ψ ∈ W := fun {ψ} hψ =>
    hcob ψ hψ _ fun _ => rfl
  -- finitely many generators
  obtain ⟨N, hN⟩ := h.bounded hb
  obtain ⟨σ, hσ, hgen⟩ := exists_finite_ext h𝒜 hB (fun p hp => hN p () hp) (h.injectiveLeft hA hI)
    (h.swap.fgLeft hst.swap hfg) (q + N + 1).toNat M q (by omega) W (fun φ hφ => ⟨hWq φ hφ, hW.cocycle φ hφ⟩) hcob
  obtain ⟨C, hC, π, hπ, hl, hk, -⟩ := exists_graded_lift hS M.X
  let J := {φ // φ ∈ σ}
  choose g Φ a1 a2 χ a3 a4 using fun j : J => h.exists_normal hI hb hst hd hπ hl hk (hWq _ (hσ j.2)) (hW.cocycle _ (hσ j.2))
  -- the generators, changed by coboundaries
  let φ : J → M.X →ₗ[A] Y.X := fun j => j.1 + dA ∘ₗ χ j
  have hφW : ∀ j, φ j ∈ W := fun j => add_mem (hσ j.2) (hdA (a3 j))
  have hφ : ∀ j c, kap s t δ (2 * g j) (Φ j c) = φ j (π c) := a4
  let Z : Submodule B (M.X →ₗ[A] Y.X) :=
    { carrier := {β | ∃ ψ : M.X →ₗ[A] Y.X, (∀ m, ψ m ∈ Y.gr (q - 1, ())) ∧ ∀ m, β m = Y.d (ψ m)}
      add_mem' := by
        rintro _ _ ⟨ψ, h1, h2⟩ ⟨ψ', h1', h2'⟩
        exact ⟨ψ + ψ', fun m => add_mem (h1 m) (h1' m), fun m => by
          rw [LinearMap.add_apply, LinearMap.add_apply, map_add, h2, h2']⟩
      zero_mem' := ⟨0, fun _ => zero_mem _, fun _ => (map_zero _).symm⟩
      smul_mem' := by
        rintro b _ ⟨ψ, h1, h2⟩
        exact ⟨b • ψ, fun m => Y.right_mem (hB b) (h1 m), fun m => by
          rw [LinearMap.smul_apply, LinearMap.smul_apply, Y.d_right, h2]⟩ }
  have hZW : ∀ w ∈ W, ∃ c : J → B, w - ∑ j, c j • φ j ∈ Z := fun w hw => by
    obtain ⟨w', hw', ψ, h1, h2⟩ := hgen w hw
    obtain ⟨c, rfl⟩ : ∃ c : J → B, ∑ j, c j • (j.1 : M.X →ₗ[A] Y.X) = w' := by
      have : (σ : Set (M.X →ₗ[A] Y.X)) = Set.range fun j : J => j.1 := by
        ext x; exact ⟨fun hx => ⟨⟨x, hx⟩, rfl⟩, by rintro ⟨j, rfl⟩; exact j.2⟩
      rw [this] at hw'
      exact (Submodule.mem_span_range_iff_exists_fun B).1 hw'
    refine ⟨c, ψ - ∑ j, c j • χ j, fun m => sub_mem (h1 m) ?_, fun m => ?_⟩
    · rw [LinearMap.sum_apply]
      exact Submodule.sum_mem _ fun j _ => Y.right_mem (hB (c j)) (a3 j m)
    · rw [LinearMap.sub_apply, LinearMap.sub_apply, map_sub, h2, LinearMap.sum_apply, LinearMap.sum_apply, LinearMap.sum_apply,
        map_sum]
      have : ∑ j, (c j • φ j) m = ∑ j, (c j • (j.1 : M.X →ₗ[A] Y.X)) m + ∑ j, Y.d ((c j • χ j) m) := by
        rw [← Finset.sum_add_distrib]
        refine Finset.sum_congr rfl fun j _ => ?_
        change c j • (j.1 m + Y.d (χ j m)) = c j • j.1 m + Y.d (c j • χ j m)
        rw [smul_add, Y.d_right]
      rw [this]; abel
  -- a homogeneous combination of the `Φ j`, and the map `M → Y` that it gives
  have lam : ∀ (e : ℤ) (c : J → T), (∀ j, c j ∈ 𝒯 (e - g j)) → ∀ x : C.X,
      kap s t δ (2 * e) ((∑ j, c j • Φ j) x) = (∑ j, πT (c j) • φ j) (π x) := fun e c hc x => by
    rw [LinearMap.sum_apply, LinearMap.sum_apply, map_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    have := h.kap_rightZ (g := g j) (hc j) (Φ j x)
    rw [sub_add_cancel, hφ] at this
    exact this
  let K : Submodule T (J → T) := (cobound C I q hT').comap (Fintype.linearCombination T Φ)
  have hKmem : ∀ c : J → T, c ∈ K ↔ ∑ j, c j • Φ j ∈ cobound C I q hT' := fun c => by
    rw [Submodule.mem_comap, Fintype.linearCombination_apply]
  obtain ⟨G, x, x1, x2, x3, x4⟩ := h.exists_lift_relations (g := fun j => (g j : ℤ)) (y := fun j => θ ⟨φ j, hφW j⟩)
    (fun j => hθq _) (fun j => hθ3 _) K fun c hc e => by
      obtain ⟨Ψ, k1, k2⟩ := component hT' a1 c (neg_mem ((hKmem c).1 hc)) e
      have k3 : ∀ m, (∑ j, proj hT' (e - g j) (c j) • Φ j) m + I.d (Ψ m) = 0 := fun m => by
        refine induction C.internal (p := fun m => (∑ j, proj hT' (e - g j) (c j) • Φ j) m + I.d (Ψ m) = 0)
          (by simp only [map_zero, add_zero]) (fun a b ha hb => by
            simp only [map_add]; rw [add_add_add_comm, ha, hb, add_zero]) (fun l m hm => ?_) m
        beta_reduce
        rw [← k2 l m hm, add_neg_cancel, LinearMap.zero_apply, map_zero]
      obtain ⟨ω, e1, e2⟩ := h.kap_descend hπ hl hk k1 (2 * e)
      have k4 : ∑ j, πT (proj hT' (e - g j) (c j)) • φ j = dA ∘ₗ (-ω) := LinearMap.ext fun m => by
        obtain ⟨x, rfl⟩ := hπ m
        rw [← lam e _ (fun j => proj_mem _ _ _), eq_neg_of_add_eq_zero_left (k3 x), map_neg, h.kap_d, ← e2]
        exact (map_neg Y.d _).symm
      have k5 : ∑ j, πT (proj hT' (e - g j) (c j)) • θ ⟨φ j, hφW j⟩ =
          θ (∑ j, πT (proj hT' (e - g j) (c j)) • ⟨φ j, hφW j⟩) := by
        rw [map_sum]; exact Finset.sum_congr rfl fun j _ => (map_smul θ _ _).symm
      rw [k5]
      refine hθcob (-ω) (fun m => neg_mem (e1 m)) _ fun m => ?_
      rw [AddSubmonoidClass.coe_finset_sum]
      exact LinearMap.congr_fun k4 m
  obtain ⟨z, z1, z2, z3⟩ := exists_primitive hT' hAus hpq a1 a2 x1 x2 fun c hc => x4 c ((hKmem c).2 hc)
  -- the primitive over `B`
  let y : J → Y.X := fun j => kapR s t δ G (z j)
  have hy : ∀ j, y j ∈ Y.gr (p - 1, ()) := fun j => h.swap.kap_mem (X := I.swap) (i := (p - 1, g j + G)) (z1 j)
  have hyd : ∀ j, Y.d (y j) = θ ⟨φ j, hφW j⟩ := fun j => by
    rw [← x3, ← z2]; exact (h.swap.kap_d G (z j)).symm
  have hrel : ∀ c : J → B, ∑ j, c j • φ j ∈ Z → ∑ j, c j • y j = 0 := fun c hc => by
    obtain ⟨ω, w1, w2⟩ := hc
    choose n u u1 u2 using fun j => hT.exists_homogeneous (c j)
    let e : ℕ := ∑ j, (n j + g j)
    have he : ∀ j, n j + g j ≤ e := fun j => Finset.single_le_sum (f := fun j => n j + g j) (fun _ _ => Nat.zero_le _)
      (Finset.mem_univ j)
    let v : J → T := fun j => t ^ (e - (n j + g j)) * u j
    have hv : ∀ j, v j ∈ 𝒯 (e - g j) := fun j => by
      have := hT.graded.mul_mem (hT.pow_mem (e - (n j + g j))) (u1 j)
      have h2 := he j
      rwa [show ((e - (n j + g j) : ℕ) : ℤ) + n j = e - g j by omega] at this
    have hπv : ∀ j, πT (v j) = c j := fun j => by
      rw [map_mul, map_pow, hT.map_eq, one_pow, one_mul, u2]
    have hdeg : MapDegree C I (∑ j, v j • Φ j) q e := fun l m hm => by
      rw [LinearMap.sum_apply]
      refine Submodule.sum_mem _ fun j _ => ?_
      have := I.right_mem (hv j) (a1 j l m hm)
      rwa [show (e : ℤ) - g j + (l + g j) = l + e by ring] at this
    obtain ⟨k, Ψ, f1, f2⟩ := h.exists_coboundary hI hb hst hd hl hdeg (fun x => by
      rw [LinearMap.sum_apply, map_sum]
      exact Finset.sum_eq_zero fun j _ => by rw [LinearMap.smul_apply, I.d_right, a2, smul_zero]) w1 fun x => by
        rw [lam e v hv, ← w2]; simp only [hπv]
    have f3 := z3 (fun j => t ^ k * v j) ⟨Ψ, Submodule.subset_span ⟨_, f1⟩, fun x => by
      rw [← f2, LinearMap.sum_apply, LinearMap.sum_apply, Finset.smul_sum]
      exact Finset.sum_congr rfl fun j _ => mul_smul _ _ _⟩
    have f4 := congrArg (kapR (Y := Y) s t δ G) f3
    rw [map_sum, map_zero] at f4
    rw [← f4]
    refine Finset.sum_congr rfl fun j _ => ?_
    refine Eq.trans ?_ (h.swap.kap_left (X := I.swap) G (t ^ k * v j) (z j)).symm
    rw [map_mul, map_pow, hT.map_eq, one_pow, one_mul, hπv]; rfl
  obtain ⟨η, hη⟩ := exists_linear_of_generators W Z φ hZW y hrel
  refine ⟨η, fun _ w _ => ?_, fun _ ψ hψ w hw => ?_, fun w => ?_⟩
  · obtain ⟨c, hc⟩ := hZW w.1 w.2
    rw [hη w c hc]
    exact Submodule.sum_mem _ fun j _ => Y.right_mem (hB (c j)) (hy j)
  · rw [hη w 0 (by simpa using ⟨ψ, fun m => hψ () m (M.mem_unit m), hw⟩)]; simp
  · obtain ⟨c, hc⟩ := hZW w.1 w.2
    have : w = ∑ j, c j • (⟨φ j, hφW j⟩ : W) + (w - ∑ j, c j • (⟨φ j, hφW j⟩ : W)) := by abel
    obtain ⟨ψ, h1, h2⟩ := hc
    have h3 : θ (w - ∑ j, c j • (⟨φ j, hφW j⟩ : W)) = 0 := hθcob ψ h1 _ fun m => by
      rw [← h2, AddSubgroupClass.coe_sub, AddSubmonoidClass.coe_finset_sum]; rfl
    rw [hη w c ⟨ψ, h1, h2⟩, map_sum]
    rw [map_sub, sub_eq_zero] at h3
    rw [h3, map_sum]
    exact Finset.sum_congr rfl fun j _ => by rw [map_smul, Y.d_right, hyd]

end Main

section Shift

variable {R S T : Type u} {G : Type v} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [AddCommGroup G]
  [DecidableEq G] {𝒮 : G → Submodule R S} {𝒯 : G → Submodule R T} {X I : BiCpx 𝒮 𝒯}

/-- **The Auslander condition does not depend on a shift.** -/
theorem AuslanderLeft.shift (h : AuslanderLeft I) (n : ℤ) : AuslanderLeft (I.shift n) := by
  intro M hM q W hW p hpq g θ hθ1 hθ2 hθ3
  let W' : Submodule T (M.X →ₗ[S] I.X) := W
  let θ' : W' →ₗ[T] I.X := θ
  have hd : ∀ {ψ : M.X →ₗ[S] I.X} {m : M.X} {x : I.X}, x = I.d (ψ m) → x = eps (R := R) n • I.d ((eps (R := R) n • ψ) m) :=
    fun hx => by rw [LinearMap.smul_apply, map_smul, smul_smul, eps_mul_self, one_smul]; exact hx
  have hdeg : ∀ {ψ : M.X →ₗ[S] I.X} {r : ℤ} {k : G}, MapDegree M I ψ r k → MapDegree M I (eps (R := R) n • ψ) r k :=
    fun hψ l m hm => Submodule.smul_mem _ _ (hψ l m hm)
  have hq : ∀ r : ℤ, r + n - 1 = r - 1 + n := fun r => by ring
  have hW' : IsExtSubmodule M I (q + n) W' :=
    { cocycle := fun φ hφ m => (BiCpx.shift_d_eq_zero (X := I) n _).1 (hW.cocycle φ hφ m)
      graded := hW.graded
      coboundary := fun k ψ hψ φ hφ => hW.coboundary k (eps (R := R) n • ψ) (by
        rw [hq] at hψ; exact hdeg hψ) φ fun m => hd (hφ m) }
  obtain ⟨η, h1, h2, h3⟩ := h M hM (q + n) W' hW' (p + n) (by omega) g θ' hθ1 (fun k ψ hψ φ hφ =>
      hθ2 k (eps (R := R) n • ψ) (by rw [hq] at hψ; exact hdeg hψ) φ fun m => hd (hφ m))
    fun φ => (BiCpx.shift_d_eq_zero (X := I) n _).1 (hθ3 φ)
  let η' : W' →ₗ[T] I.X := eps (R := R) n • η
  refine ⟨η', fun k φ hφ => ?_, fun k ψ hψ φ hφ => ?_, fun φ => ?_⟩
  · have := h1 k φ hφ
    rw [hq] at this
    exact Submodule.smul_mem _ _ this
  · have : η φ = 0 := h2 k (eps (R := R) n • ψ) (by rw [hq]; exact hdeg hψ) φ fun m => by
      refine (hφ m).trans ?_
      change eps (R := R) n • I.d (ψ m) = I.d (eps (R := R) n • ψ m)
      rw [map_smul]
    change eps (R := R) n • η φ = 0
    rw [this, smul_zero]
  · change θ' φ = eps (R := R) n • I.d (eps (R := R) n • η φ)
    rw [map_smul, smul_smul, eps_mul_self, one_smul]; exact h3 φ

theorem BiCpx.IsAuslander.shift (h : X.IsAuslander) (n : ℤ) : (X.shift n).IsAuslander := by
  obtain ⟨I, hI, h1, h2⟩ := h
  exact ⟨I.shift n, hI.shift n, h1.shift n, h2.shift n⟩

end Shift

end MathlibExt.DGBimodule
