import QOU.Core.FoldedProduct
import QOU.Core.SurfaceReindex
import QOU.Transcendental.SimplexGluing.Folded

/-!
# SimplexGluing: a layered triangulation with folded ends, with new names after each flip

* `exists_folded_stack`: `exists_folded` for a sequence of surfaces in which the triangles and their vertices get new names after each flip, by `θ i` and
  `κ i`, as in `exists_closed_stack`. The bottom is folded by `φ₀`, `τ₀` in the names of the first surface and the top by `φ₁`, `τ₁` in the names of
  the last one.

Archimedean step: T3 `exists_folded_stack`
-/

set_option autoImplicit false

open Topology Set

namespace QOU.Core.SimplexGluing

open Point

/-- **A layered triangulation with new names after each flip is a pinched product with its ends folded.** -/
theorem exists_folded_stack {T : Type*} {S : Type} [Finite S] [DecidableEq S] {G : Glue T (Fin 4)} (N : ℕ)
    {B : ℕ → Glue S (Fin 3)} (hB₀ : (B 0).IsSurf) {f g : ℕ → S} {θ : ℕ → Equiv.Perm S} {κ : ℕ → S → Equiv.Perm (Fin 3)}
    (hfg : ∀ i < N, f i ≠ g i) (hd : ∀ i < N, B i (f i) 2 (g i) 1)
    (hBs : ∀ i < N, (B i).flip (f i) (g i) = ((B (i + 1)).reindex (θ i)).relab (κ i))
    (hN : 1 < N) (hθ : θ 0 = 1) (hused : ∀ s, s = f 0 ∨ s = g 0 ∨ s = f 1 ∨ s = g 1)
    {n : ℕ → T} {α : ℕ → Equiv.Perm (Fin 4)} (hn : ∀ i < N, ∀ j < N, n i = n j → i = j)
    (hsurj : ∀ t, ∃ i < N, n i = t) {V : ℕ → S → Point (Fin 3) ℝ 2 → Glue.Space G ℝ 2}
    (hV : ∀ i < N, FlipMaps (f i) (g i) (fun p => Glue.pt G (n i) (p.map (α i))) (V i)
      (fun s a => V (i + 1) (θ i s) (a.map (κ i s)))) (hVN : Respects ℝ (B N) (V N))
    {φ₀ φ₁ : S → S} {τ₀ τ₁ : S → Equiv.Perm (Fin 3)}
    (h₀ : ∀ s a, V 0 s a = V 0 (φ₀ s) (a.map (τ₀ s))) (h₁ : ∀ s a, V N s a = V N (φ₁ s) (a.map (τ₁ s)))
    (hG : ∀ (Y : Type) (u' : ℕ → Point (Fin 4) ℝ 2 → Y) (V' : ℕ → S → Point (Fin 3) ℝ 2 → Y),
      (∀ i < N, FlipMaps (f i) (g i) (u' i) (V' i) (fun s a => V' (i + 1) (θ i s) (a.map (κ i s)))) →
      (∀ s a, V' 0 s a = V' 0 (φ₀ s) (a.map (τ₀ s))) → (∀ s a, V' N s a = V' N (φ₁ s) (a.map (τ₁ s))) →
      ∀ i < N, ∀ j < N, ∀ k σ, G (n i) k (n j) σ → ∀ p : Point (Fin 4) ℝ 2, p.coord k = 0 →
        u' i (p.map (α i)⁻¹) = u' j ((p.map σ).map (α j)⁻¹)) :
    ∃ (h : Glue.Space (B 0) ℝ 2 → ℝ) (M : ℕ → S → Point (Fin 3) ℝ 2 → Glue.Space (B 0) ℝ 2)
      (q : ℕ → Point (Fin 4) ℝ 2 → Glue.Space (B 0) ℝ 2), Continuous h ∧ (∀ z, 0 ≤ h z) ∧
      Nonempty (Glue.Space G ℝ 2 ≃ₜ Folded h (foldOf (Glue.pt (B 0)) φ₀ fun s a => a.map (τ₀ s)) (foldOf (M N) φ₁ fun s a => a.map (τ₁ s))) ∧
      M 0 = Glue.pt (B 0) ∧ (∀ i < N, FlipMaps (f i) (g i) (q i) (M i) (fun s a => M (i + 1) (θ i s) (a.map (κ i s)))) ∧
      (∀ i < N, ∀ p, thick p ≤ h (q i p) ∧ ∀ p', foot p = foot p' → q i p = q i p') ∧
      IsMarked (M N) ∧ Respects ℝ (B N) (M N) ∧ ∀ s, IsProperMap (M N s) := by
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
  have mm : ∀ (σ σ' : Equiv.Perm (Fin 3)) (a : Point (Fin 3) ℝ 2), (a.map σ).map σ' = a.map (σ' * σ) := fun _ _ _ => rfl
  -- From the first names to the names of the surfaces.
  have back : ∀ {Y : Type} {u' : ℕ → Point (Fin 4) ℝ 2 → Y} {W' : ℕ → S → Point (Fin 3) ℝ 2 → Y},
      (∀ i < N, FlipMaps ((P i).symm (f i)) ((P i).symm (g i)) (u' i) (fun s a => W' i s (a.map (ρ i s))) (W' (i + 1))) → ∀ i < N,
        FlipMaps (f i) (g i) (u' i) (fun s a => W' i ((P i).symm s) (a.map (K i ((P i).symm s))⁻¹))
          fun s a => W' (i + 1) ((P (i + 1)).symm (θ i s)) ((a.map (κ i s)).map (K (i + 1) ((P (i + 1)).symm (θ i s)))⁻¹) := by
    intro Y u' W' hW' i hi
    have e : ∀ s a, W' (i + 1) ((P (i + 1)).symm (θ i s)) ((a.map (κ i s)).map (K (i + 1) ((P (i + 1)).symm (θ i s)))⁻¹) =
        W' (i + 1) ((P i).symm s) a := fun s a => by
      have h1 : (P (i + 1)).symm (θ i s) = (P i).symm s := (Equiv.symm_apply_eq _).2 (by
        show θ i s = θ i (P i ((P i).symm s)); rw [hP])
      rw [h1, mm]
      refine congrArg (W' (i + 1) _) ?_
      show a.map ((κ i (P i ((P i).symm s)))⁻¹ * κ i s) = a
      rw [hP, inv_mul_cancel]; rfl
    refine ⟨(hW' i hi).bot_f, (hW' i hi).bot_g, fun a => ?_, fun a => ?_, fun s a h1 h2 => ?_⟩
    · rw [e]; exact (hW' i hi).top_f a
    · rw [e]; exact (hW' i hi).top_g a
    · rw [e]
      exact (hW' i hi).other _ a (fun h => h1 ((P i).symm.injective h)) fun h => h2 ((P i).symm.injective h)
  let φ₂ : S → S := fun s => (P N).symm (φ₁ (P N s))
  let τ₂ : S → Equiv.Perm (Fin 3) := fun s => (K N (φ₂ s))⁻¹ * (τ₁ (P N s) * K N s)
  -- The folding of the top, in the two sorts of names.
  have foldN : ∀ {Y : Type} (X : S → Point (Fin 3) ℝ 2 → Y) s (a : Point (Fin 3) ℝ 2), X (φ₂ s) (a.map (τ₂ s)) =
      X ((P N).symm (φ₁ (P N s))) (((a.map (K N s)).map (τ₁ (P N s))).map (K N ((P N).symm (φ₁ (P N s))))⁻¹) := fun _ _ _ => rfl
  have same : ∀ {Y : Type} (X : S → Point (Fin 3) ℝ 2 → Y) s (a : Point (Fin 3) ℝ 2),
      X ((P N).symm (P N s)) ((a.map (K N s)).map (K N ((P N).symm (P N s)))⁻¹) = X s a := fun X s a => by
    rw [(P N).symm_apply_apply, mm, inv_mul_cancel]; rfl
  obtain ⟨h, μ, e, ch, h0, m1, m2, m3, ce, ce', -, -, M₀, q, hM0, hMN, hM, hq⟩ := exists_folded N (E := E) hB₀ (ρ := ρ)
    (fun i hi e => hfg i hi ((P i).symm.injective e))
    (fun i hi => by
      rw [hEρ]
      show B i (P i _) 2 (P i _) 1
      rw [hP, hP]; exact hd i hi)
    (fun i hi => by rw [hEρ, ← Glue.flip_reindex, hBs i hi]; rfl) hused' hn hsurj act hWN (φ₀ := φ₀) (φ₁ := φ₂) (τ₀ := τ₀) (τ₁ := τ₂) h₀
    (fun s a => by
      show V N (P N s) _ = V N (P N ((P N).symm _)) ((a.map (τ₂ s)).map (K N (φ₂ s)))
      rw [hP, h₁, mm, mm, mul_inv_cancel_left])
    (fun Y u' W' hW' k0 kN => hG Y u' (fun i s a => W' i ((P i).symm s) (a.map (K i ((P i).symm s))⁻¹)) (back hW') k0 fun s a => by
      obtain ⟨s, rfl⟩ := (P N).surjective s
      obtain ⟨a, rfl⟩ : ∃ b : Point (Fin 3) ℝ 2, b.map (K N s) = a := ⟨_, hinv3 (K N s) a⟩
      exact (same (W' N) s a).trans ((kN s a).trans (foldN (W' N) s a)))
  subst hMN
  refine ⟨h, fun i s a => M₀ i ((P i).symm s) (a.map (K i ((P i).symm s))⁻¹), q, ch, h0, ?_, hM0, back hM, hq,
    (m1.relab fun s => (K N s)⁻¹).reindex_perm (P N).symm, ?_, fun s => ?_⟩
  rotate_left
  · have h1 := ((respects_relab (ρ N)).2 m2).reindex (P N).symm
    rw [hEρ] at h1
    have h2 : ((B N).reindex (P N)).reindex (P N).symm = B N := by
      funext s k s' σ
      show B N (P N _) k (P N _) σ = _
      rw [hP, hP]
    rwa [h2] at h1
  · have ind3 : IsInducing (coord : Point (Fin 3) ℝ 2 → Fin 3 → ℝ) := ⟨rfl⟩
    have hmap3 : ∀ σ : Equiv.Perm (Fin 3), Continuous fun p : Point (Fin 3) ℝ 2 => p.map σ := fun σ =>
      ind3.continuous_iff.2 (continuous_pi fun i => (continuous_apply (σ.symm i)).comp ind3.continuous)
    let e' : Point (Fin 3) ℝ 2 ≃ₜ Point (Fin 3) ℝ 2 := ⟨⟨fun p => p.map (K N ((P N).symm s))⁻¹, fun p => p.map (K N ((P N).symm s)),
      fun p => hinv3 _ p, fun p => Point.ext (funext fun i => congrArg p.coord (Equiv.symm_apply_apply _ i))⟩, hmap3 _, hmap3 _⟩
    have m4 : ∀ s, IsProperMap (Y := Glue.Space (B 0) ℝ 2) (M₀ N s) := m3
    exact (m4 ((P N).symm s)).comp e'.isProperMap
  have hr : (fun x y : Under h => (∃ s, ∃ a : Point (Fin 3) ℝ 2, x.1 = (Glue.pt (E 0) s a, 0) ∧ y.1 = (Glue.pt (E 0) (φ₀ s) (a.map (τ₀ s)), 0)) ∨
      ∃ s, ∃ a : Point (Fin 3) ℝ 2, x.1 = (M₀ N s a, h (M₀ N s a)) ∧ y.1 = (M₀ N (φ₂ s) (a.map (τ₂ s)), h (M₀ N (φ₂ s) (a.map (τ₂ s))))) =
      FoldRel h (foldOf (Glue.pt (B 0)) φ₀ fun s a => a.map (τ₀ s))
        (foldOf (fun s (a : Point (Fin 3) ℝ 2) => M₀ N ((P N).symm s) (a.map (K N ((P N).symm s))⁻¹)) φ₁ fun s a => a.map (τ₁ s)) := by
    funext x y
    refine propext (or_congr ⟨?_, ?_⟩ ⟨?_, ?_⟩)
    · rintro ⟨s, a, hx, hy⟩
      exact ⟨⟨s, a, congrArg Prod.fst hx, congrArg Prod.fst hy⟩, congrArg Prod.snd hx, congrArg Prod.snd hy⟩
    · rintro ⟨⟨s, a, hx, hy⟩, hx', hy'⟩
      exact ⟨s, a, Prod.ext hx hx', Prod.ext hy hy'⟩
    · rintro ⟨s, a, hx, hy⟩
      refine ⟨⟨P N s, a.map (K N s), (congrArg Prod.fst hx).trans (same (M₀ N) s a).symm, (congrArg Prod.fst hy).trans (foldN (M₀ N) s a)⟩, ?_, ?_⟩
      · rw [hx]
      · rw [hy]
    · rintro ⟨⟨s, a, hx, hy⟩, hx', hy'⟩
      obtain ⟨s, rfl⟩ := (P N).surjective s
      obtain ⟨a, rfl⟩ : ∃ b : Point (Fin 3) ℝ 2, b.map (K N s) = a := ⟨_, hinv3 (K N s) a⟩
      have hx := hx.trans (same (M₀ N) s a)
      have hy := hy.trans (foldN (M₀ N) s a).symm
      exact ⟨s, a, Prod.ext hx (hx'.trans (congrArg h hx)), Prod.ext hy (hy'.trans (congrArg h hy))⟩
  have conv : ∀ {Z : Type} [TopologicalSpace Z] {h : Z → ℝ} (r r' : Under h → Under h → Prop), r = r' → ∀ e : Glue.Space G ℝ 2 ≃ Quot r, Continuous e → Continuous e.symm →
      Nonempty (Glue.Space G ℝ 2 ≃ₜ Quot r') := by
    rintro Z _ h r _ rfl e c c'
    exact ⟨⟨e, c, c'⟩⟩
  exact conv (Z := Glue.Space (B 0) ℝ 2) _ _ hr e ce ce'

end QOU.Core.SimplexGluing
