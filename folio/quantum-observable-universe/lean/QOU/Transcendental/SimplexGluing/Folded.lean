import QOU.Transcendental.SimplexGluing.Layered

/-!
# SimplexGluing: a layered triangulation is a pinched product with its ends folded

A gluing `G` of tetrahedra is layered over a closed surface `E 0` when its tetrahedra are the flips of a
sequence of surfaces, as in `exists_layered`, and the triangles of the first and of the last surface are glued
to each other, the triangle `s` to the triangle `φ₀ s` by `τ₀ s`, and to `φ₁ s` by `τ₁ s`.

That `G` glues nothing else is the hypothesis `hG`: maps of the tetrahedra that agree with each other on the
surfaces, and respect the two foldings, respect `G`.

* `exists_folded`: then the glued space is the part `0 ≤ s ≤ h z` of `Z × ℝ`, with the bottom `s = 0` and the
  top `s = h z` folded. The surface `Z` carries the triangulations `M i` of the sequence, and over the
  tetrahedron `q i` of a flip `h` is at least the thickness, so it is positive where something is flipped.

Archimedean step: T3 `exists_folded`
-/

set_option autoImplicit false

open Topology Set

namespace QOU.Core.SimplexGluing

open Point

/-- **A layered triangulation is a pinched product with its ends folded.** -/
theorem exists_folded {T : Type*} {S : Type} [Finite S] [DecidableEq S] {G : Glue T (Fin 4)} (N : ℕ)
    {E : ℕ → Glue S (Fin 3)} (hE₀ : (E 0).IsSurf) {ρ : ℕ → S → Equiv.Perm (Fin 3)} {f g : ℕ → S}
    (hfg : ∀ i < N, f i ≠ g i) (hd : ∀ i < N, (E i).relab (ρ i) (f i) 2 (g i) 1)
    (hEs : ∀ i < N, E (i + 1) = ((E i).relab (ρ i)).flip (f i) (g i))
    (hused : ∀ s, ∃ i < N, s = f i ∨ s = g i)
    {n : ℕ → T} {α : ℕ → Equiv.Perm (Fin 4)} (hn : ∀ i < N, ∀ j < N, n i = n j → i = j)
    (hsurj : ∀ t, ∃ i < N, n i = t) {W : ℕ → S → Point (Fin 3) ℝ 2 → Glue.Space G ℝ 2}
    (hW : ∀ i < N, FlipMaps (f i) (g i) (fun p => Glue.pt G (n i) (p.map (α i)))
      (fun s a => W i s (a.map (ρ i s))) (W (i + 1))) (hWN : Respects ℝ (E N) (W N))
    {φ₀ φ₁ : S → S} {τ₀ τ₁ : S → Equiv.Perm (Fin 3)}
    (h₀ : ∀ s a, W 0 s a = W 0 (φ₀ s) (a.map (τ₀ s))) (h₁ : ∀ s a, W N s a = W N (φ₁ s) (a.map (τ₁ s)))
    (hG : ∀ (Y : Type) (u' : ℕ → Point (Fin 4) ℝ 2 → Y) (W' : ℕ → S → Point (Fin 3) ℝ 2 → Y),
      (∀ i < N, FlipMaps (f i) (g i) (u' i) (fun s a => W' i s (a.map (ρ i s))) (W' (i + 1))) →
      (∀ s a, W' 0 s a = W' 0 (φ₀ s) (a.map (τ₀ s))) → (∀ s a, W' N s a = W' N (φ₁ s) (a.map (τ₁ s))) →
      ∀ i < N, ∀ j < N, ∀ k σ, G (n i) k (n j) σ → ∀ p : Point (Fin 4) ℝ 2, p.coord k = 0 →
        u' i (p.map (α i)⁻¹) = u' j ((p.map σ).map (α j)⁻¹)) :
    ∃ (h : Glue.Space (E 0) ℝ 2 → ℝ) (μ : S → Point (Fin 3) ℝ 2 → Glue.Space (E 0) ℝ 2)
      (e : Glue.Space G ℝ 2 ≃ Quot fun x y : {x : Glue.Space (E 0) ℝ 2 × ℝ // 0 ≤ x.2 ∧ x.2 ≤ h x.1} =>
        (∃ s a, x.1 = (Glue.pt (E 0) s a, 0) ∧ y.1 = (Glue.pt (E 0) (φ₀ s) (a.map (τ₀ s)), 0)) ∨
        ∃ s a, x.1 = (μ s a, h (μ s a)) ∧ y.1 = (μ (φ₁ s) (a.map (τ₁ s)), h (μ (φ₁ s) (a.map (τ₁ s))))),
      Continuous h ∧ (∀ z, 0 ≤ h z) ∧ IsMarked μ ∧ Respects ℝ (E N) μ ∧ (∀ s, IsProperMap (μ s)) ∧
        Continuous e ∧ Continuous e.symm ∧
        (∀ s a x, x.1 = (Glue.pt (E 0) s a, 0) → e (W 0 s a) = Quot.mk _ x) ∧
        (∀ s a x, x.1 = (μ s a, h (μ s a)) → e (W N s a) = Quot.mk _ x) ∧
        ∃ (M : ℕ → S → Point (Fin 3) ℝ 2 → Glue.Space (E 0) ℝ 2)
          (q : ℕ → Point (Fin 4) ℝ 2 → Glue.Space (E 0) ℝ 2), M 0 = Glue.pt (E 0) ∧ M N = μ ∧
            (∀ i < N, FlipMaps (f i) (g i) (q i) (fun s a => M i s (a.map (ρ i s))) (M (i + 1))) ∧
            ∀ i < N, ∀ p, thick p ≤ h (q i p) ∧ ∀ p', foot p = foot p' → q i p = q i p' := by
  have ind : IsInducing (coord : Point (Fin 4) ℝ 2 → Fin 4 → ℝ) := ⟨rfl⟩
  have hmap : ∀ σ : Equiv.Perm (Fin 4), Continuous fun p : Point (Fin 4) ℝ 2 => p.map σ := fun σ =>
    ind.continuous_iff.2 (continuous_pi fun i => (continuous_apply (σ.symm i)).comp ind.continuous)
  have cpt := (Glue.t2Space (G := G) (R := ℝ) (c := 2)).2
  have heq := (Glue.isOpen_nbhdSet (G := G) (R := ℝ) (c := 2)).1
  obtain ⟨h, J, L, Φ, ch, h0, cJ, cΦ, cov, hF, hL0, hLN, m1, m2, m3, hΦJ, hΦ0, hΦN, hth⟩ :=
    exists_layered N hE₀ hfg hd hEs (fun i _ => (cpt (n i)).comp (hmap (α i))) hW hWN hused
  let μ : S → Point (Fin 3) ℝ 2 → Glue.Space (E 0) ℝ 2 := fun s a => (L N s a).1
  have hLμ : ∀ s a, L N s a = (μ s a, h (μ s a)) := fun s a => Prod.ext rfl (hLN s a)
  let r : {x : Glue.Space (E 0) ℝ 2 × ℝ // 0 ≤ x.2 ∧ x.2 ≤ h x.1} →
      {x : Glue.Space (E 0) ℝ 2 × ℝ // 0 ≤ x.2 ∧ x.2 ≤ h x.1} → Prop := fun x y =>
    (∃ s a, x.1 = (Glue.pt (E 0) s a, 0) ∧ y.1 = (Glue.pt (E 0) (φ₀ s) (a.map (τ₀ s)), 0)) ∨
      ∃ s a, x.1 = (μ s a, h (μ s a)) ∧ y.1 = (μ (φ₁ s) (a.map (τ₁ s)), h (μ (φ₁ s) (a.map (τ₁ s))))
  have hJ : ∀ i < N, ∀ p, 0 ≤ (J i p).2 ∧ (J i p).2 ≤ h (J i p).1 := fun i hi p =>
    (cov _).2 ⟨i, hi, p, rfl⟩
  have hL : ∀ i ≤ N, ∀ s a, 0 ≤ (L i s a).2 ∧ (L i s a).2 ≤ h (L i s a).1 := by
    intro i
    induction i with
    | zero => intro _ s a; rw [hL0]; exact ⟨le_rfl, h0 _⟩
    | succ i ih =>
      intro hi s a
      by_cases hf : s = f i
      · rw [hf, (hF i hi).top_f]; exact hJ i hi _
      · by_cases hg : s = g i
        · rw [hg, (hF i hi).top_g]; exact hJ i hi _
        · rw [(hF i hi).other s a hf hg]; exact ih (Nat.le_of_succ_le hi) _ _
  -- The point of the folded product.
  have hq : ∀ x : Glue.Space (E 0) ℝ 2 × ℝ, ∃ y : Quot r, ∀ hx, y = Quot.mk r ⟨x, hx⟩ := fun x => by
    by_cases hx : 0 ≤ x.2 ∧ x.2 ≤ h x.1
    · exact ⟨Quot.mk r ⟨x, hx⟩, fun _ => rfl⟩
    · exact ⟨Quot.mk r ⟨(x.1, 0), le_rfl, h0 _⟩, fun h => absurd h hx⟩
  choose q hq using hq
  have hglue := hG (Quot r) (fun i p => q (J i p)) (fun i s a => q (L i s a))
    (fun i hi => ⟨fun a => congrArg q ((hF i hi).bot_f a), fun a => congrArg q ((hF i hi).bot_g a),
      fun a => congrArg q ((hF i hi).top_f a), fun a => congrArg q ((hF i hi).top_g a),
      fun s a hf hg => congrArg q ((hF i hi).other s a hf hg)⟩)
    (fun s a => by
      (try dsimp only)
      rw [hq _ (hL 0 N.zero_le s a), hq _ (hL 0 N.zero_le (φ₀ s) (a.map (τ₀ s)))]
      exact Quot.sound (.inl ⟨s, a, hL0 _ _, hL0 _ _⟩))
    (fun s a => by
      (try dsimp only)
      rw [hq _ (hL N le_rfl s a), hq _ (hL N le_rfl (φ₁ s) (a.map (τ₁ s)))]
      exact Quot.sound (.inr ⟨s, a, hLμ _ _, hLμ _ _⟩))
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
    (try dsimp only)
    rcases hxy with ⟨s, a, hx, hy⟩ | ⟨s, a, hx, hy⟩
    · rw [hx, hy, ← hL0, ← hL0, hΦ0, hΦ0]; exact h₀ s a
    · rw [hx, hy, ← hLμ, ← hLμ, hΦN, hΦN]; exact h₁ s a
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
  let e : Glue.Space G ℝ 2 ≃ Quot r := ⟨Ψ, Θ, fun x => by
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
      exact hΨJ i hi p⟩
  refine ⟨h, μ, e, ch, h0, m1, m2, m3, cΨ, cΘ, fun s a x hx => ?_, fun s a x hx => ?_,
    fun i s a => (L i s a).1, fun i p => (J i p).1, funext fun s => funext fun a => congrArg Prod.fst (hL0 s a),
    rfl, fun i hi => ⟨fun a => congrArg Prod.fst ((hF i hi).bot_f a),
      fun a => congrArg Prod.fst ((hF i hi).bot_g a), fun a => congrArg Prod.fst ((hF i hi).top_f a),
      fun a => congrArg Prod.fst ((hF i hi).top_g a),
      fun s a hf hg => congrArg Prod.fst ((hF i hi).other s a hf hg)⟩, hth⟩
  · refine (Equiv.apply_eq_iff_eq_symm_apply e).2 ?_
    change _ = Φ x.1
    rw [hx, ← hL0, hΦ0]
  · refine (Equiv.apply_eq_iff_eq_symm_apply e).2 ?_
    change _ = Φ x.1
    rw [hx, ← hLμ, hΦN]

end QOU.Core.SimplexGluing
