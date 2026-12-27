import QOU.Core.GluingEdgeFun
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.TileLabels
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.VertexLabels
import QOU.Transcendental.HyperbolicVolume.Neumann.Tiles.EdgeElements

/-!
# Labels on the tetrahedra of an ideal triangulation

Archimedean step: T1 VertexLabels.exists_tileLabels
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.GluingFlags QOU.Core.VectorAction Equiv TilePt ExtendedBloch
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

attribute [local instance] mobiusAction

variable {n : ℕ} {G : Gluing n} {Γ : Subgroup SL2C} {S : TurnSection Γ} {F : S.TubeFrame} {X : Type} [MulAction Γ X]

/-- **Logarithms of the ideal edges**, for the flags of a triangulation. -/
theorem VertexLabels.exists_edge_logs {Q : Labelling F X} {J : Type} {P : J → IdealPoint Q} {V : Type} [MulAction Γ V] {pt : V → Option ℂ}
    {h : G.WellFormed} {Y : VertexSystem h Γ V J} (W : VertexLabels P pt Y) (hv : ∀ i a b, a ≠ b → Y.v i a ≠ Y.v i b) :
    ∃ K : TetFlag n → ℂ, (∀ x, K (step h 0 x) = K x) ∧ (∀ x, K (step h 2 x) = K x) ∧
      (∀ x : TetFlag n, K (step h 3 x) = K x + W.m (Y.γ x.1 (x.2 3)) (Y.v x.1 (x.2 0)) + W.m (Y.γ x.1 (x.2 3)) (Y.v x.1 (x.2 1))) ∧
      ∀ x : TetFlag n, br (W.x (Y.v x.1 (x.2 0))) (W.x (Y.v x.1 (x.2 1))) ≠ 0 ∧
        exp (2 * K x) = br (W.x (Y.v x.1 (x.2 0))) (W.x (Y.v x.1 (x.2 1))) ^ 2 := by
  have hbr : ∀ c c', br (W.x c) (W.x c') ^ 2 = br (W.x c') (W.x c) ^ 2 := fun c c' => by rw [br_swap, neg_sq]
  let Λ : V → V → ℂ := fun c c' => log (br (W.x c) (W.x c') ^ 2) / 2
  have hΛ : ∀ c c', Λ c c' = Λ c' c := fun c c' => by simp only [Λ]; rw [hbr]
  let K : TetFlag n → ℂ := fun x => W.m (Y.g x) ((Y.g x)⁻¹ • Y.v x.1 (x.2 0)) + W.m (Y.g x) ((Y.g x)⁻¹ • Y.v x.1 (x.2 1)) +
    Λ ((Y.g x)⁻¹ • Y.v x.1 (x.2 0)) ((Y.g x)⁻¹ • Y.v x.1 (x.2 1))
  have K0 : ∀ x, K (step h 0 x) = K x := fun x => by
    obtain ⟨e1, e2, e3, -, -⟩ := step_zero_apply h x
    simp only [K]
    rw [Y.g_zero, e1, e2, e3, hΛ]
    ring
  have K2 : ∀ x, K (step h 2 x) = K x := fun x => by
    obtain ⟨e1, e2, e3, -, -⟩ := step_two_apply h x
    simp only [K]
    rw [Y.g_two, e1, e2, e3]
  have K3 : ∀ x : TetFlag n, K (step h 3 x) = K x + W.m (Y.γ x.1 (x.2 3)) (Y.v x.1 (x.2 0)) + W.m (Y.γ x.1 (x.2 3)) (Y.v x.1 (x.2 1)) := fun x => by
    obtain ⟨e1, e2⟩ := step_three_apply h x
    have hb : ∀ a : Fin 4, a ≠ 3 → (Y.g (step h 3 x))⁻¹ • Y.v (step h 3 x).1 ((step h 3 x).2 a) = (Y.g x)⁻¹ • Y.v x.1 (x.2 a) := fun a ha => by
      rw [Y.g_three, e1, e2, Y.v_cross _ _ _ (x.2.injective.ne ha), mul_inv_rev, mul_smul, inv_smul_smul]
    simp only [K]
    rw [hb 0 (by decide), hb 1 (by decide), Y.g_three, W.m_mul, W.m_mul, smul_inv_smul, smul_inv_smul]
    ring
  have hK : ∀ x : TetFlag n, br (W.x (Y.v x.1 (x.2 0))) (W.x (Y.v x.1 (x.2 1))) ≠ 0 ∧
      exp (2 * K x) = br (W.x (Y.v x.1 (x.2 0))) (W.x (Y.v x.1 (x.2 1))) ^ 2 := fun x => by
    have hne := hv x.1 _ _ (x.2.injective.ne (show (0 : Fin 4) ≠ 1 by decide))
    refine ⟨W.br_ne _ _ hne, ?_⟩
    set c := (Y.g x)⁻¹ • Y.v x.1 (x.2 0) with hc
    set c' := (Y.g x)⁻¹ • Y.v x.1 (x.2 1) with hc'
    have ec : Y.v x.1 (x.2 0) = Y.g x • c := (smul_inv_smul _ _).symm
    have ec' : Y.v x.1 (x.2 1) = Y.g x • c' := (smul_inv_smul _ _).symm
    have hcc : c ≠ c' := fun e => hne (by rw [ec, ec', e])
    have e1 : 2 * K x = 2 * W.m (Y.g x) c + 2 * W.m (Y.g x) c' + log (br (W.x c) (W.x c') ^ 2) := by
      show 2 * (W.m (Y.g x) c + W.m (Y.g x) c' + log (br (W.x c) (W.x c') ^ 2) / 2) = _
      ring
    rw [e1, Complex.exp_add, Complex.exp_add, (W.exp_m _ _).2, (W.exp_m _ _).2, exp_log (pow_ne_zero 2 (W.br_ne _ _ hcc)), ec, ec',
      ← br_rowAct (W.x (Y.g x • c)) _ (Y.g x : SL2C), W.row, W.row, br_smul_left, br_smul_right]
    ring
  exact ⟨K, K0, K2, K3, hK⟩

/-- **Labels on the tetrahedra.** The labels of the ideal vertices and of the points of the edges, faces and tetrahedra, with their logarithms. -/
theorem VertexLabels.exists_tileLabels {Q : Labelling F X} {J : Type} {P : J → IdealPoint Q} {V : Type} [MulAction Γ V] {pt : V → Option ℂ}
    {h : G.WellFormed} {Y : VertexSystem h Γ V J} (W : VertexLabels P pt Y) (hv : ∀ i a b, a ≠ b → Y.v i a ≠ Y.v i b)
    (hlog : ∀ a b : X, a ≠ b → IsLogPair (labelP Q.L'.x) Q.L'.c a b)
    {E₀ F₀ O₀ : X} (h1 : ∀ γ : Γ, γ • E₀ ≠ F₀) (h2 : ∀ γ : Γ, γ • E₀ ≠ O₀) (h3 : ∀ γ : Γ, γ • F₀ ≠ O₀) :
    ∃ (L : TileLabels G) (gE : Fin n → Sym2 (Fin 4) → Γ) (gF : Fin n → Fin 4 → Γ), (∀ i (σ : Perm (Fin 4)), gE i s(σ 0, σ 1) = Y.g (i, σ)) ∧
      (∀ i (σ : Perm (Fin 4)), gF i (σ 3) = Y.g' (i, σ)) ∧
      (∀ i k (s : Sym2 (Fin 4)), k ∉ s → ¬ s.IsDiag → gE (G.partner i k).1 (s.map (G.perm i k)) = Y.γ i k * gE i s) ∧
      (∀ i k, gF (G.partner i k).1 (G.perm i k k) = Y.γ i k * gF i k) ∧
      (∀ i a, L.x i (v a) = W.x (Y.v i a)) ∧ (∀ i k a, L.w i k a = W.w (Y.γ i k) (Y.v i a) ∧ L.m i k a = W.m (Y.γ i k) (Y.v i a)) ∧
      ∀ i a (s : Sym2 (Fin 4)) k, rogQuad (labelP (L.x i)) (L.c i) (v a) (e s) (f k) o =
        rogQuad (labelP (P (Y.o (Y.v i a))).T.sys.x) (P (Y.o (Y.v i a))).T.sys.c none (some ((Y.t (Y.v i a))⁻¹ • gE i s • E₀))
          (some ((Y.t (Y.v i a))⁻¹ • gF i k • F₀)) (some ((Y.t (Y.v i a))⁻¹ • O₀)) := by
  obtain ⟨fE, hfE⟩ := exists_edge_fun h Y.g_zero Y.g_two
  obtain ⟨fF, hfF⟩ := exists_face_fun h Y.g'_zero Y.g'_one
  have hE3 : ∀ i k (s : Sym2 (Fin 4)), k ∉ s → ¬ s.IsDiag → fE (G.partner i k).1 (s.map (G.perm i k)) = Y.γ i k * fE i s := fun i k s => by
    induction s using Sym2.ind with | _ a b => ?_
    intro hk hd
    obtain ⟨σ, rfl, rfl, rfl⟩ : ∃ σ : Perm (Fin 4), σ 0 = a ∧ σ 1 = b ∧ σ 3 = k := by
      have : ∀ a b k : Fin 4, k ≠ a → k ≠ b → a ≠ b → ∃ σ : Perm (Fin 4), σ 0 = a ∧ σ 1 = b ∧ σ 3 = k := by decide
      rw [Sym2.mem_iff, not_or] at hk
      exact this a b k hk.1 hk.2 fun e => hd (by rw [e]; exact rfl)
    rw [hfE]
    exact (hfE _ (permEquiv h i (σ 3) * σ)).trans (Y.g_three (i, σ))
  have hF3 : ∀ i k, fF (G.partner i k).1 (G.perm i k k) = Y.γ i k * fF i k := fun i k => by
    obtain ⟨σ, rfl⟩ : ∃ σ : Perm (Fin 4), σ 3 = k := by revert k; decide
    rw [hfF]
    exact (hfF _ (permEquiv h i (σ 3) * σ)).trans (Y.g'_three (i, σ))
  obtain ⟨K, K0, K2, K3, hK⟩ := W.exists_edge_logs hv
  obtain ⟨fK, hfK⟩ := exists_edge_fun h K0 K2
  have hsurj : ∀ a b : Fin 4, a ≠ b → ∃ σ : Perm (Fin 4), σ 0 = a ∧ σ 1 = b := by decide
  have hsurj3 : ∀ a b k : Fin 4, a ≠ k → b ≠ k → a ≠ b → ∃ σ : Perm (Fin 4), σ 0 = a ∧ σ 1 = b ∧ σ 3 = k := by decide
  -- the labels
  let cc : V → X → ℂ := fun c a => (P (Y.o c)).T.c ((Y.t c)⁻¹ • a)
  let x' : Fin n → TilePt → Fin 2 → ℂ := fun i => fun
    | v a => W.x (Y.v i a)
    | e s => Q.L'.x (fE i s • E₀)
    | f k => Q.L'.x (fF i k • F₀)
    | o => Q.L'.x O₀
  let c' : Fin n → TilePt → TilePt → ℂ := fun i => fun
    | v a, v b => fK i s(a, b)
    | v a, e s => cc (Y.v i a) (fE i s • E₀)
    | v a, f k => cc (Y.v i a) (fF i k • F₀)
    | v a, o => cc (Y.v i a) O₀
    | e s, v a => cc (Y.v i a) (fE i s • E₀)
    | e _, e _ => 0
    | e s, f k => Q.L'.c (fE i s • E₀) (fF i k • F₀)
    | e s, o => Q.L'.c (fE i s • E₀) O₀
    | f k, v a => cc (Y.v i a) (fF i k • F₀)
    | f k, e s => Q.L'.c (fE i s • E₀) (fF i k • F₀)
    | f _, f _ => 0
    | f k, o => Q.L'.c (fF i k • F₀) O₀
    | o, v a => cc (Y.v i a) O₀
    | o, e s => Q.L'.c (fE i s • E₀) O₀
    | o, f k => Q.L'.c (fF i k • F₀) O₀
    | o, o => 0
  have hχ : ∀ γ c, ∃ k : ℤ, exp (W.m γ c - k * (Real.pi * I)) = W.w γ c := fun γ c => by
    obtain ⟨w0, w1⟩ := W.exp_m γ c
    rw [two_mul, Complex.exp_add, ← sq] at w1
    rcases sq_eq_sq_iff_eq_or_eq_neg.1 w1 with e | e
    · exact ⟨0, by simpa using e⟩
    · exact ⟨1, by rw [Int.cast_one, one_mul, Complex.exp_sub, exp_pi_mul_I, e]; ring⟩
  choose χ hχ using hχ
  have hrow : ∀ (γ : Γ) a, rowAct (Q.L'.x (γ • a)) (γ : SL2C) = Q.L'.x a := fun γ a => by
    funext j
    have := Q.pair.smul_x γ a j
    rw [Q.hψ, ← Q.pair.x_eq] at this
    exact this
  have hcone : ∀ c a, br (W.x c) (Q.L'.x a) ≠ 0 ∧ exp (2 * cc c a) = br (W.x c) (Q.L'.x a) ^ 2 := fun c a => by
    rw [W.cone]; exact (P (Y.o c)).T.det _
  have hne1 : ∀ i s k, fE i s • E₀ ≠ fF i k • F₀ := fun i s k e => h1 ((fF i k)⁻¹ * fE i s) (by rw [mul_smul, e, inv_smul_smul])
  have hnd : ∀ {s t : TilePt}, TilePt.Adj s t → (∀ r, s = e r → ¬ r.IsDiag) ∧ ∀ r, t = e r → ¬ r.IsDiag := fun {s t} hst => ⟨fun r hr => by
      subst hr
      cases t with
      | v b => exact hst.elim
      | e s => exact hst.elim
      | f k => exact hst.2
      | o => exact hst, fun r hr => by
      subst hr
      cases s with
      | v b => exact hst.2
      | e s => exact hst.elim
      | f k => exact hst.elim
      | o => exact hst.elim⟩
  have hx' : ∀ i k s, TilePt.OnFace k s → (∀ r, s = e r → ¬ r.IsDiag) →
      rowAct (x' (G.partner i k).1 (s.map (G.perm i k))) (Y.γ i k : SL2C) = TilePt.ext 1 (fun a => W.w (Y.γ i k) (Y.v i a)) s • x' i s := fun i k s hs hd => by
    cases s with
    | v a =>
      show rowAct (W.x (Y.v (G.partner i k).1 (G.perm i k a))) _ = W.w _ _ • W.x _
      rw [Y.v_cross i k a hs, W.row]
    | e s =>
      show rowAct (Q.L'.x (fE _ (s.map (G.perm i k)) • E₀)) _ = (1 : ℂ) • Q.L'.x _
      rw [hE3 i k s hs (hd s rfl), mul_smul, hrow, one_smul]
    | f l =>
      obtain rfl : l = k := hs
      show rowAct (Q.L'.x (fF _ (G.perm i l l) • F₀)) _ = (1 : ℂ) • Q.L'.x _
      rw [hF3, mul_smul, hrow, one_smul]
    | o => exact hs.elim
  let L : TileLabels G :=
    { x := x'
      c := c'
      symm := fun i s t => by
        cases s <;> cases t <;> first | rfl | exact congrArg (fK i) Sym2.eq_swap
      log := fun i s t hst => by
        cases s with
        | v a =>
          cases t with
          | v b =>
            obtain ⟨σ, rfl, rfl⟩ := hsurj a b hst
            obtain ⟨k1, k2⟩ := hK (i, σ)
            exact ⟨k1, by show exp (2 * fK i s(σ 0, σ 1)) = _; rw [hfK]; exact k2⟩
          | e s => exact hcone _ _
          | f k => exact hcone _ _
          | o => exact hcone _ _
        | e s =>
          cases t with
          | v b => exact hst.elim
          | e s => exact hst.elim
          | f k => exact hlog _ _ (hne1 i s k)
          | o => exact hlog _ _ (h2 _)
        | f k =>
          cases t with
          | o => exact hlog _ _ (h3 _)
          | v b => exact hst.elim
          | e s => exact hst.elim
          | f k => exact hst.elim
        | o => cases t <;> exact hst.elim
      w := fun i k a => W.w (Y.γ i k) (Y.v i a)
      m := fun i k a => W.m (Y.γ i k) (Y.v i a)
      χ := fun i k a => χ (Y.γ i k) (Y.v i a)
      exp_m := fun i k a _ => hχ _ _
      det := fun i k s t hs ht hst => by
        show br (x' _ _) (x' _ _) = _ * _ * br (x' _ _) (x' _ _)
        rw [← br_rowAct _ _ (Y.γ i k : SL2C), hx' i k s hs (hnd hst).1, hx' i k t ht (hnd hst).2, br_smul_left, br_smul_right, mul_assoc]
      cross := fun i k s t hs ht hst => by
        have hcc : ∀ a, a ≠ k → ∀ b : X, cc (Y.v (G.partner i k).1 (G.perm i k a)) (Y.γ i k • b) = cc (Y.v i a) b + W.m (Y.γ i k) (Y.v i a) := fun a ha b => by
          rw [Y.v_cross i k a ha]; exact W.c_smul _ _ _
        cases s with
        | v a =>
          cases t with
          | v b =>
            obtain ⟨σ, rfl, rfl, rfl⟩ := hsurj3 a b k hs ht hst
            show fK _ s(G.perm i (σ 3) (σ 0), G.perm i (σ 3) (σ 1)) = fK i s(σ 0, σ 1) + W.m _ _ + W.m _ _
            rw [hfK]
            exact (hfK _ (permEquiv h i (σ 3) * σ)).trans (K3 (i, σ))
          | e s =>
            show cc _ (fE _ (s.map (G.perm i k)) • E₀) = cc _ _ + W.m _ _ + 0
            rw [hE3 i k s ht hst.2, mul_smul, hcc a hs, add_zero]
          | f l =>
            obtain rfl : l = k := ht
            show cc _ (fF _ (G.perm i l l) • F₀) = cc _ _ + W.m _ _ + 0
            rw [hF3, mul_smul, hcc a hs, add_zero]
          | o => exact ht.elim
        | e s =>
          cases t with
          | v b => exact hst.elim
          | e s => exact hst.elim
          | f l =>
            obtain rfl : l = k := ht
            show Q.L'.c (fE _ (s.map (G.perm i l)) • E₀) (fF _ (G.perm i l l) • F₀) = Q.L'.c _ _ + 0 + 0
            rw [hE3 i l s hs hst.2, hF3, mul_smul, mul_smul, Q.pair.c_eq, Q.pair.smul_c, add_zero, add_zero]
          | o => exact ht.elim
        | f k =>
          cases t with
          | o => exact ht.elim
          | v b => exact hst.elim
          | e s => exact hst.elim
          | f k => exact hst.elim
        | o => exact hs.elim }
  refine ⟨L, fE, fF, hfE, hfF, hE3, hF3, fun i a => rfl, fun i k a => ⟨rfl, rfl⟩, fun i a s k => ?_⟩
  have hs : ∀ b b' : X, labelP Q.L'.x b b' = labelP Q.L'.x ((Y.t (Y.v i a))⁻¹ • b) ((Y.t (Y.v i a))⁻¹ • b') := fun b b' => by
    show br _ _ = br _ _
    rw [← br_rowAct (Q.L'.x ((Y.t (Y.v i a))⁻¹ • b)) _ (((Y.t (Y.v i a))⁻¹ : Γ) : SL2C), hrow, hrow]
  have hs' : ∀ b b' : X, Q.L'.c b b' = Q.L'.c ((Y.t (Y.v i a))⁻¹ • b) ((Y.t (Y.v i a))⁻¹ • b') := fun b b' => by rw [Q.pair.c_eq, Q.pair.smul_c]
  unfold rogQuad quadLift
  congr 1
  have p1 : ∀ b, labelP (P (Y.o (Y.v i a))).T.sys.x none (some ((Y.t (Y.v i a))⁻¹ • b)) = br (W.x (Y.v i a)) (Q.L'.x b) := fun b => (W.cone _ _).symm
  refine Prod.ext ?_ (Prod.ext ?_ ?_)
  · show br (W.x _) (Q.L'.x _) * labelP Q.L'.x _ _ / (br (W.x _) (Q.L'.x _) * labelP Q.L'.x _ _) = _
    rw [p1, p1, hs, hs (fE i s • E₀) O₀]
    rfl
  · show cc _ _ + Q.L'.c _ _ - cc _ _ - Q.L'.c _ _ = _
    rw [hs', hs' (fE i s • E₀) O₀]
    rfl
  · show -(cc _ _ + Q.L'.c _ _ - cc _ _ - Q.L'.c _ _) = _
    rw [hs', hs' (fE i s • E₀) O₀]
    rfl

end QOU.HyperbolicVolume.Neumann
