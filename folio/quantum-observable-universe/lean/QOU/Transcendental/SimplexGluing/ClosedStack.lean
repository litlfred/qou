import QOU.Core.SurfaceReindex
import QOU.Transcendental.SimplexGluing.ClosedProduct
import QOU.Transcendental.SimplexGluing.Layered

/-!
# SimplexGluing: a cyclic layered triangulation is a pinched product with its top glued to its bottom

A gluing `G` of tetrahedra is layered over a closed surface `E 0` when its tetrahedra are the flips of a sequence of surfaces, as in
`exists_layered`. Here the triangles and their vertices get new names after each flip, by `θ i` and `κ i`, and the sequence closes up: the last
surface is the first one, triangle by triangle.

That `G` glues nothing else is the hypothesis `hG`, as in `exists_folded`.

* `exists_closed_stack`: then the glued space is the part `0 ≤ s ≤ h z` of `Z × ℝ` with its top glued to its bottom by a homeomorphism `ψ` of `Z`.
  The surface `Z` carries the triangulations `M i` of the sequence, and `ψ` takes the last one to the first one. Over the tetrahedron `q i` of a
  flip, `h` is at least the thickness, so it is positive where something is flipped.

Archimedean step: T3 `exists_closed_stack`
-/

set_option autoImplicit false

open Topology Set

namespace QOU.Core.SimplexGluing

open Point QOU.Core.ClosedProduct

/-- **A cyclic layered triangulation is a pinched product with its top glued to its bottom.** -/
theorem exists_closed_stack {T : Type*} {S : Type} [Finite S] [DecidableEq S] {G : Glue T (Fin 4)} (N : ℕ)
    {B : ℕ → Glue S (Fin 3)} (hB₀ : (B 0).IsSurf) {f g : ℕ → S} {θ : ℕ → Equiv.Perm S} {κ : ℕ → S → Equiv.Perm (Fin 3)}
    (hfg : ∀ i < N, f i ≠ g i) (hd : ∀ i < N, B i (f i) 2 (g i) 1)
    (hBs : ∀ i < N, (B i).flip (f i) (g i) = ((B (i + 1)).reindex (θ i)).relab (κ i)) (hBN : B N = B 0)
    (hN : 1 < N) (hθ : θ 0 = 1) (hused : ∀ s, s = f 0 ∨ s = g 0 ∨ s = f 1 ∨ s = g 1)
    {n : ℕ → T} {α : ℕ → Equiv.Perm (Fin 4)} (hn : ∀ i < N, ∀ j < N, n i = n j → i = j)
    (hsurj : ∀ t, ∃ i < N, n i = t) {V : ℕ → S → Point (Fin 3) ℝ 2 → Glue.Space G ℝ 2}
    (hV : ∀ i < N, FlipMaps (f i) (g i) (fun p => Glue.pt G (n i) (p.map (α i))) (V i)
      (fun s a => V (i + 1) (θ i s) (a.map (κ i s)))) (hVN : Respects ℝ (B N) (V N))
    (h₁ : ∀ s a, V N s a = V 0 s a)
    (hG : ∀ (Y : Type) (u' : ℕ → Point (Fin 4) ℝ 2 → Y) (V' : ℕ → S → Point (Fin 3) ℝ 2 → Y),
      (∀ i < N, FlipMaps (f i) (g i) (u' i) (V' i) (fun s a => V' (i + 1) (θ i s) (a.map (κ i s)))) →
      (∀ s a, V' N s a = V' 0 s a) →
      ∀ i < N, ∀ j < N, ∀ k σ, G (n i) k (n j) σ → ∀ p : Point (Fin 4) ℝ 2, p.coord k = 0 →
        u' i (p.map (α i)⁻¹) = u' j ((p.map σ).map (α j)⁻¹)) :
    ∃ (h : Glue.Space (B 0) ℝ 2 → ℝ) (ψ : Glue.Space (B 0) ℝ 2 ≃ₜ Glue.Space (B 0) ℝ 2)
      (M : ℕ → S → Point (Fin 3) ℝ 2 → Glue.Space (B 0) ℝ 2) (q : ℕ → Point (Fin 4) ℝ 2 → Glue.Space (B 0) ℝ 2),
      Continuous h ∧ (∀ z, 0 ≤ h z) ∧ Nonempty (Glue.Space G ℝ 2 ≃ₜ Quot (SlabGlue ψ.toEquiv h)) ∧
      M 0 = Glue.pt (B 0) ∧ (∀ s a, ψ (M N s a) = Glue.pt (B 0) s a) ∧
      (∀ i < N, FlipMaps (f i) (g i) (q i) (M i) (fun s a => M (i + 1) (θ i s) (a.map (κ i s)))) ∧
      ∀ i < N, ∀ p, thick p ≤ h (q i p) ∧ ∀ p', foot p = foot p' → q i p = q i p' := by
  have ind : IsInducing (coord : Point (Fin 4) ℝ 2 → Fin 4 → ℝ) := ⟨rfl⟩
  have hmap : ∀ σ : Equiv.Perm (Fin 4), Continuous fun p : Point (Fin 4) ℝ 2 => p.map σ := fun σ =>
    ind.continuous_iff.2 (continuous_pi fun i => (continuous_apply (σ.symm i)).comp ind.continuous)
  have cpt := (Glue.t2Space (G := G) (R := ℝ) (c := 2)).2
  have heq := (Glue.isOpen_nbhdSet (G := B 0) (R := ℝ) (c := 2)).1
  have hinv3 : ∀ (σ : Equiv.Perm (Fin 3)) (a : Point (Fin 3) ℝ 2), (a.map σ⁻¹).map σ = a := fun σ a =>
    Point.ext (funext fun i => congrArg a.coord (σ.apply_symm_apply i))
  -- the surfaces and the maps in the first names
  let P := slotAt θ
  let K := nameAt θ κ
  let E : ℕ → Glue S (Fin 3) := fun i => Nat.casesOn i (B 0) fun j => ((B (j + 1)).reindex (P (j + 1))).relab (K (j + 1))
  have hE : ∀ i, E i = ((B i).reindex (P i)).relab (K i) := fun i => by
    cases i with
    | zero => exact (Glue.relab_one _).symm
    | succ i => rfl
  let ρ : ℕ → S → Equiv.Perm (Fin 3) := fun i s => (K i s)⁻¹
  have hEρ : ∀ i, (E i).relab (ρ i) = (B i).reindex (P i) := fun i => by
    rw [hE, Glue.relab_relab]
    simp only [ρ, mul_inv_cancel]
    exact Glue.relab_one _
  have hP : ∀ i s, P i ((P i).symm s) = s := fun i s => (P i).apply_symm_apply s
  let W : ℕ → S → Point (Fin 3) ℝ 2 → Glue.Space G ℝ 2 := fun i s a => V i (P i s) (a.map (K i s))
  have act : ∀ i < N, FlipMaps ((P i).symm (f i)) ((P i).symm (g i)) (fun p => Glue.pt G (n i) (p.map (α i)))
      (fun s a => W i s (a.map (ρ i s))) (W (i + 1)) := fun i hi => by
    have e : ∀ s a, W i s (a.map (ρ i s)) = V i (P i s) a := fun s a => congrArg (V i (P i s)) (hinv3 _ _)
    have e' : ∀ s a, W (i + 1) s a = V (i + 1) (θ i (P i s)) (a.map (κ i (P i s))) := fun _ _ => rfl
    refine ⟨fun a => ?_, fun a => ?_, fun a => ?_, fun a => ?_, fun s a h1 h2 => ?_⟩
    · rw [e, hP]; exact (hV i hi).bot_f a
    · rw [e, hP]; exact (hV i hi).bot_g a
    · rw [e', hP]; exact (hV i hi).top_f a
    · rw [e', hP]; exact (hV i hi).top_g a
    · rw [e, e']
      exact (hV i hi).other _ a (fun h => h1 ((Equiv.eq_symm_apply _).2 h)) fun h => h2 ((Equiv.eq_symm_apply _).2 h)
  have hWN : Respects ℝ (E N) (W N) := by
    rw [hE]
    exact (respects_relab (μ := fun s => V N (P N s)) (K N)).2 (hVN.reindex (P N))
  have hused' : ∀ s, ∃ i < N, s = (P i).symm (f i) ∨ s = (P i).symm (g i) := fun s => by
    have h1 : P 1 = 1 := by show θ 0 * 1 = 1; rw [hθ, one_mul]
    rcases hused s with h | h | h | h
    · exact ⟨0, by omega, .inl h⟩
    · exact ⟨0, by omega, .inr h⟩
    · exact ⟨1, hN, .inl (by rw [h1]; exact h)⟩
    · exact ⟨1, hN, .inr (by rw [h1]; exact h)⟩
  obtain ⟨h, J₀, L₀, Φ₀, ch, h0, cJ₀, cΦ, cov, hF₀, hL0₀, hLN₀, m1₀, m2₀, m3₀, hΦJ₀, hΦ0₀, hΦN₀, hth⟩ :=
    exists_layered N (E := E) hB₀ (fun i hi e => hfg i hi ((P i).symm.injective e))
      (fun i hi => by
        rw [hEρ]
        show B i (P i _) 2 (P i _) 1
        rw [hP, hP]; exact hd i hi)
      (fun i hi => by rw [hEρ, ← Glue.flip_reindex, hBs i hi]; rfl)
      (fun i _ => (cpt (n i)).comp (hmap (α i))) act hWN hused'
  -- back to the names of the surfaces
  let J : ℕ → Point (Fin 4) ℝ 2 → Glue.Space (B 0) ℝ 2 × ℝ := J₀
  let Φ : Glue.Space (B 0) ℝ 2 × ℝ → Glue.Space G ℝ 2 := Φ₀
  have cJ : ∀ i < N, Continuous (J i) := cJ₀
  have hΦJ : ∀ i < N, ∀ p, Φ (J i p) = Glue.pt G (n i) (p.map (α i)) := hΦJ₀
  let L : ℕ → S → Point (Fin 3) ℝ 2 → Glue.Space (B 0) ℝ 2 × ℝ := fun i s a =>
    L₀ i ((P i).symm s) (a.map (K i ((P i).symm s))⁻¹)
  have hback : ∀ i s a, L i (P i s) (a.map (K i s)) = L₀ i s a := fun i s a => by
    show L₀ i ((P i).symm (P i s)) _ = _
    rw [(P i).symm_apply_apply]
    exact congrArg (L₀ i s) (Point.ext (funext fun j => congrArg a.coord ((K i s).symm_apply_apply j)))
  have hF : ∀ i < N, FlipMaps (f i) (g i) (J i) (L i) (fun s a => L (i + 1) (θ i s) (a.map (κ i s))) := fun i hi => by
    have e : ∀ s a, L (i + 1) (θ i s) (a.map (κ i s)) = L₀ (i + 1) ((P i).symm s) a := fun s a => by
      rw [← hback]
      show _ = L (i + 1) (θ i (P i _)) (a.map (κ i (P i _)))
      rw [hP]
    refine ⟨(hF₀ i hi).bot_f, (hF₀ i hi).bot_g, fun a => ?_, fun a => ?_, fun s a h1 h2 => ?_⟩
    · rw [e]; exact (hF₀ i hi).top_f a
    · rw [e]; exact (hF₀ i hi).top_g a
    · rw [e]
      exact (hF₀ i hi).other _ a (fun h => h1 ((P i).symm.injective h)) fun h => h2 ((P i).symm.injective h)
  have hL0 : ∀ s a, L 0 s a = (Glue.pt (B 0) s a, 0) := fun s a => hL0₀ s a
  have hLN : ∀ s a, (L N s a).2 = h (L N s a).1 := fun s a => hLN₀ _ _
  have hΦ0 : ∀ s a, Φ (L 0 s a) = V 0 s a := fun s a => hΦ0₀ s a
  have hΦN : ∀ s a, Φ (L N s a) = V N s a := fun s a => by
    refine (hΦN₀ _ _).trans ?_
    show V N (P N ((P N).symm s)) ((a.map _).map _) = _
    rw [hinv3, hP]
  have m1 : IsMarked fun s a => (L N s a).1 := (m1₀.relab fun s => (K N s)⁻¹).reindex_perm (P N).symm
  have m2 : Respects ℝ (B N) fun s a => (L N s a).1 := by
    have h1 := ((respects_relab (ρ N)).2 m2₀).reindex (P N).symm
    rw [hEρ] at h1
    have h2 : ((B N).reindex (P N)).reindex (P N).symm = B N := by
      funext s k s' σ
      show B N (P N _) k (P N _) σ = _
      rw [hP, hP]
    rwa [h2] at h1
  have m3 : ∀ s, IsProperMap fun a => (L N s a).1 := fun s => by
    have ind3 : IsInducing (coord : Point (Fin 3) ℝ 2 → Fin 3 → ℝ) := ⟨rfl⟩
    have hmap3 : ∀ σ : Equiv.Perm (Fin 3), Continuous fun p : Point (Fin 3) ℝ 2 => p.map σ := fun σ =>
      ind3.continuous_iff.2 (continuous_pi fun i => (continuous_apply (σ.symm i)).comp ind3.continuous)
    let e : Point (Fin 3) ℝ 2 ≃ₜ Point (Fin 3) ℝ 2 := ⟨⟨fun p => p.map (K N ((P N).symm s))⁻¹, fun p => p.map (K N ((P N).symm s)),
      fun p => hinv3 _ p, fun p => Point.ext (funext fun i => congrArg p.coord (Equiv.symm_apply_apply _ i))⟩, hmap3 _, hmap3 _⟩
    exact (m3₀ _).comp e.isProperMap
  let μ : S → Point (Fin 3) ℝ 2 → Glue.Space (B 0) ℝ 2 := fun s a => (L N s a).1
  have hLμ : ∀ s a, L N s a = (μ s a, h (μ s a)) := fun s a => Prod.ext rfl (hLN s a)
  have m2' : Respects ℝ (B 0) μ := fun s k s' σ e => m2 s k s' σ (by rw [hBN]; exact e)
  -- the last triangulation is a homeomorphism from the surface to itself
  let χ₀ : Glue.Space (B 0) ℝ 2 → Glue.Space (B 0) ℝ 2 := Quot.lift (fun x => μ x.1 x.2) fun x y hxy =>
    m2'.of_rel (u := (x.1, x.2)) (v := (y.1, y.2)) hxy
  have hχ : ∀ s a, χ₀ (Glue.pt (B 0) s a) = μ s a := fun _ _ => rfl
  have cχ : Continuous χ₀ := continuous_quot_lift _ (continuous_sigma fun s => (m3 s).continuous)
  have iχ : Function.Injective χ₀ := by
    intro x y hxy
    obtain ⟨⟨s, a⟩, rfl⟩ := Quot.exists_rep x
    obtain ⟨⟨s', a'⟩, rfl⟩ := Quot.exists_rep y
    exact (heq s s' a a').2 (hB₀.rel_of_eq m1 m2' hxy)
  have sχ : Function.Surjective χ₀ := fun z => by
    obtain ⟨s, a, rfl⟩ := m1.surj z
    exact ⟨Glue.pt (B 0) s a, rfl⟩
  have clχ : IsClosedMap χ₀ := fun C hC => by
    have : χ₀ '' C = ⋃ s, μ s '' (Glue.pt (B 0) s ⁻¹' C) := by
      ext z
      simp only [mem_image, mem_iUnion, mem_preimage]
      constructor
      · rintro ⟨x, hx, rfl⟩
        obtain ⟨⟨s, a⟩, rfl⟩ := Quot.exists_rep x
        exact ⟨s, a, hx, rfl⟩
      · rintro ⟨s, a, ha, rfl⟩
        exact ⟨_, ha, rfl⟩
    rw [this]
    exact isClosed_iUnion_of_finite fun s =>
      (m3 s).isClosedMap _ (hC.preimage ((Glue.t2Space (G := B 0) (R := ℝ) (c := 2)).2 s))
  let ψ : Glue.Space (B 0) ℝ 2 ≃ₜ Glue.Space (B 0) ℝ 2 :=
    ((Equiv.ofBijective χ₀ ⟨iχ, sχ⟩).toHomeomorphOfContinuousClosed cχ clχ).symm
  have hψ : ∀ s a, ψ (μ s a) = Glue.pt (B 0) s a := fun s a => (Homeomorph.symm_apply_apply ψ.symm (Glue.pt (B 0) s a))
  let r := SlabGlue ψ.toEquiv h
  have hJ : ∀ i < N, ∀ p, J i p ∈ slab h := fun i hi p => (cov _).2 ⟨i, hi, p, rfl⟩
  have hL : ∀ i ≤ N, ∀ s a, L i s a ∈ slab h := by
    intro i
    induction i with
    | zero => intro _ s a; rw [hL0]; exact ⟨le_rfl, h0 _⟩
    | succ i ih =>
      intro hi s a
      obtain ⟨s, rfl⟩ := (θ i).surjective s
      rw [← hinv3 (κ i s) a]
      generalize a.map (κ i s)⁻¹ = a
      by_cases hf : s = f i
      · rw [hf]; exact ((hF i hi).top_f a).symm ▸ hJ i hi _
      · by_cases hg : s = g i
        · rw [hg]; exact ((hF i hi).top_g a).symm ▸ hJ i hi _
        · exact ((hF i hi).other s a hf hg).symm ▸ ih (Nat.le_of_succ_le hi) _ _
  -- The point of the closed product.
  have hq : ∀ x : Glue.Space (B 0) ℝ 2 × ℝ, ∃ y : Quot r, ∀ hx, y = Quot.mk r ⟨x, hx⟩ := fun x => by
    by_cases hx : x ∈ slab h
    · exact ⟨Quot.mk r ⟨x, hx⟩, fun _ => rfl⟩
    · exact ⟨Quot.mk r ⟨(x.1, 0), le_rfl, h0 _⟩, fun h => absurd h hx⟩
  choose q hq using hq
  have hglue := hG (Quot r) (fun i p => q (J i p)) (fun i s a => q (L i s a))
    (fun i hi => ⟨fun a => congrArg q ((hF i hi).bot_f a), fun a => congrArg q ((hF i hi).bot_g a),
      fun a => congrArg q ((hF i hi).top_f a), fun a => congrArg q ((hF i hi).top_g a),
      fun s a hf hg => congrArg q ((hF i hi).other s a hf hg)⟩)
    (fun s a => by
      dsimp only
      rw [hq _ (hL N le_rfl s a), hq _ (hL 0 N.zero_le s a)]
      refine Quot.sound ⟨hLN s a, ?_⟩
      show L 0 s a = (ψ (μ s a), 0)
      rw [hL0, hψ])
  choose idx hidx hnidx using hsurj
  let Ψ₀ : (Σ _ : T, Point (Fin 4) ℝ 2) → Quot r := fun x => q (J (idx x.1) (x.2.map (α (idx x.1))⁻¹))
  have hΨ₀ : ∀ x y : T × Point (Fin 4) ℝ 2, Glue.Rel G x y → Ψ₀ ⟨x.1, x.2⟩ = Ψ₀ ⟨y.1, y.2⟩ := by
    intro x y hxy
    induction hxy with
    | rel x y h' =>
      obtain @⟨t, t', k, σ, p, hE, hk⟩ := h'
      exact hglue (idx t) (hidx t) (idx t') (hidx t') k σ (by rwa [hnidx, hnidx]) p hk
    | refl => rfl
    | symm _ _ _ ih => exact ih.symm
    | trans _ _ _ _ _ ih ih' => exact ih.trans ih'
  let Ψ : Glue.Space G ℝ 2 → Quot r := Quot.lift Ψ₀ fun x y hxy => hΨ₀ _ _ hxy
  have cΨ : Continuous Ψ := by
    refine continuous_quot_lift _ (continuous_sigma fun t => ?_)
    have : (fun p : Point (Fin 4) ℝ 2 => Ψ₀ ⟨t, p⟩) = fun p =>
        Quot.mk r ⟨J (idx t) (p.map (α (idx t))⁻¹), hJ _ (hidx t) _⟩ := funext fun p => hq _ _
    rw [this]
    exact continuous_quot_mk.comp (((cJ _ (hidx t)).comp (hmap _)).subtype_mk _)
  let Θ : Quot r → Glue.Space G ℝ 2 := Quot.lift (fun x => Φ x.1) fun x y hxy => by
    obtain ⟨hx, hy⟩ := hxy
    show Φ x.1 = Φ y.1
    obtain ⟨s, a, hs⟩ := m1.surj x.1.1
    have e : x.1 = L N s a := by rw [hLμ]; exact Prod.ext hs.symm (by rw [hx, ← hs])
    have e' : y.1 = L 0 s a := by
      rw [hy, hL0, ← hψ]
      exact Prod.ext (congrArg ψ hs.symm) rfl
    rw [e, e', hΦN, hΦ0]; exact h₁ s a
  have cΘ : Continuous Θ := continuous_quot_lift _ (continuousOn_iff_continuous_restrict.1 cΦ)
  have hinv : ∀ (σ : Equiv.Perm (Fin 4)) (p : Point (Fin 4) ℝ 2),
      (p.map σ⁻¹).map σ = p ∧ (p.map σ).map σ⁻¹ = p := fun σ p =>
    ⟨Point.ext (funext fun i => congrArg p.coord (σ.apply_symm_apply i)),
      Point.ext (funext fun i => congrArg p.coord (σ.symm_apply_apply i))⟩
  have hΨJ : ∀ i (hi : i < N) p, Ψ (Glue.pt G (n i) (p.map (α i))) = Quot.mk r ⟨J i p, hJ i hi p⟩ := by
    intro i hi p
    refine Eq.trans ?_ (hq (J i p) (hJ i hi p))
    change q (J (idx (n i)) ((p.map (α i)).map (α (idx (n i)))⁻¹)) = _
    rw [hn (idx (n i)) (hidx _) i hi (hnidx _), (hinv _ _).2]
  let e : Glue.Space G ℝ 2 ≃ₜ Quot r := ⟨⟨Ψ, Θ, fun x => by
      obtain ⟨⟨t, p⟩, rfl⟩ := Quot.exists_rep x
      change Θ (Ψ (Glue.pt G t p)) = Glue.pt G t p
      have e1 := hΨJ (idx t) (hidx t) (p.map (α (idx t))⁻¹)
      rw [(hinv _ _).1, hnidx] at e1
      rw [e1]
      refine (hΦJ _ (hidx t) _).trans ?_
      change Glue.pt G (n (idx t)) ((p.map (α (idx t))⁻¹).map (α (idx t))) = _
      rw [(hinv _ _).1, hnidx], fun y => by
      obtain ⟨⟨x, hx⟩, rfl⟩ := Quot.exists_rep y
      obtain ⟨i, hi, p, rfl⟩ := (cov x).1 hx
      change Ψ (Φ (J i p)) = _
      rw [hΦJ i hi p]
      exact hΨJ i hi p⟩, cΨ, cΘ⟩
  exact ⟨h, ψ, fun i s a => (L i s a).1, fun i p => (J i p).1, ch, h0, ⟨e⟩,
    funext fun s => funext fun a => congrArg Prod.fst (hL0 s a), hψ,
    fun i hi => ⟨fun a => congrArg Prod.fst ((hF i hi).bot_f a),
      fun a => congrArg Prod.fst ((hF i hi).bot_g a), fun a => congrArg Prod.fst ((hF i hi).top_f a),
      fun a => congrArg Prod.fst ((hF i hi).top_g a),
      fun s a hf hg => congrArg Prod.fst ((hF i hi).other s a hf hg)⟩, hth⟩

end QOU.Core.SimplexGluing
