import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.ExistsTileLabels
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.SumTiles
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.SumTilesInt

/-!
# The integral of the density over the tetrahedra of an ideal triangulation

Archimedean step: T3 VertexLabels.sum_tiles
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex MeasureTheory QOU.Core.IdealGluingCombinatorics QOU.Core.GluingFlags QOU.Core.VectorAction Equiv TilePt ExtendedBloch
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

attribute [local instance] mobiusAction

variable {n : ℕ} {G : Gluing n} {Γ : Subgroup SL2C} {S : TurnSection Γ} {F : S.TubeFrame} {X : Type} [MulAction Γ X]

/-- **The integral over the tetrahedra** of an ideal triangulation is the sum of the Rogers dilogarithms of the labels of the vertices, up to terms that
come from signs and from the order of the vertices. -/
theorem VertexLabels.sum_tiles [Countable Γ] {D : Set (Fin 3 → ℝ)} (hD : IsFundamentalDomain Γ D hypVolume)
    (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) (Q : Labelling F X) (E : F.Form) {κ : (Fin 3 → ℝ) → ℂ}
    (hκ : ∀ p ∈ upperHalfSpace \ S.link, ∀ β, IsLift S.s p β → κ p = density β p - div E.W p)
    (hκ' : ∀ p ∈ F.T, ∀ β, IsLift F.b p β → κ p = density β p + div E.V p) (hc : Continuous (relDensity κ)) {B : ℝ} (hB : ∀ y, ‖relDensity κ y‖ ≤ B)
    (hi : ∀ (γ : Γ) y, relDensity κ (smulH (Q.ψ γ) y) = relDensity κ y) {J : Type} [Finite J] {P : J → IdealPoint Q}
    {V : Type} [MulAction Γ V] {pt : V → Option ℂ} (hpt : ∀ (γ : Γ) c, pt (γ • c) = smulB (Q.ψ γ) (pt c)) {h : G.WellFormed} {Y : VertexSystem h Γ V J}
    (hb : ∀ j, pt (Y.b j) = some (P j).T.z) (W : VertexLabels P pt Y) (hv : ∀ i a b, a ≠ b → Y.v i a ≠ Y.v i b)
    {E₀ F₀ O₀ : X} (h1 : ∀ γ : Γ, γ • E₀ ≠ F₀) (h2 : ∀ γ : Γ, γ • E₀ ≠ O₀) (h3 : ∀ γ : Γ, γ • F₀ ≠ O₀) :
    ∃ L : TileLabels G, (∀ i a, L.x i (v a) = W.x (Y.v i a)) ∧ (∀ i k a, L.w i k a = W.w (Y.γ i k) (Y.v i a) ∧ L.m i k a = W.m (Y.γ i k) (Y.v i a)) ∧
      ∑ i, cls (wint κ (lift ∘ fun a => .inr (pt (Y.v i a)))) =
        ∑ i, ∑ σ : Perm (Fin 4), (Perm.sign σ : ℤ) • rogQuad (labelP (L.x i)) (L.c i) (v (σ 0)) (e s(σ 0, σ 1)) (f (σ 3)) o := by
  have hlog : ∀ a b : X, a ≠ b → IsLogPair (labelP Q.L'.x) Q.L'.c a b := by
    rw [Q.pair.x_eq, Q.pair.c_eq]; exact (Q.cochain_props hc hB hi).1
  obtain ⟨L, gE, gF, hE, hF, hE3, hF3, l1, l2, l3⟩ := W.exists_tileLabels hv hlog h1 h2 h3
  refine ⟨L, l1, l2, ?_⟩
  let R : Fin n → TilePt → H3 ⊕ Option ℂ := fun i => fun
    | v a => .inr (pt (Y.v i a))
    | e s => .inl (Q.e (gE i s • E₀))
    | f k => .inl (Q.e (gF i k • F₀))
    | o => .inl (Q.e O₀)
  have hint := sum_wint_flags h hc.aestronglyMeasurable hB Q.ψ hi R Y.γ fun i k t ht hd => by
    cases t with
    | v a =>
      show Sum.inr (pt (Y.v _ (G.perm i k a))) = Sum.inr (smulB _ _)
      rw [Y.v_cross i k a ht, hpt]
    | e s =>
      show Sum.inl (Q.e (gE _ (s.map (G.perm i k)) • E₀)) = Sum.inl (smulH _ _)
      rw [hE3 i k s ht (hd s rfl), mul_smul, Q.smul]
    | f l =>
      obtain rfl : l = k := ht
      show Sum.inl (Q.e (gF _ (G.perm i l l) • F₀)) = Sum.inl (smulH _ _)
      rw [hF3, mul_smul, Q.smul]
    | o => exact ht.elim
  have key := Y.sum_cochain hD hfree Q E hκ hκ' hc hB hi P hpt hb h1 h2 h3
  obtain ⟨-, -, -, -, w5⟩ := wint_props hc.aestronglyMeasurable hB
  have hx : ∀ x : TetFlag n, (P (Y.o (Y.v x.1 (x.2 0)))).T.cochain κ ((Y.t (Y.v x.1 (x.2 0)))⁻¹ • ![Y.g x • E₀, Y.g' x • F₀, O₀]) =
      cls (-wint κ (lift ∘ R x.1 ∘ ![v (x.2 0), e s(x.2 0, x.2 1), f (x.2 3), o])) +
        rogQuad (labelP (L.x x.1)) (L.c x.1) (v (x.2 0)) (e s(x.2 0, x.2 1)) (f (x.2 3)) o := fun ⟨i, σ⟩ => by
    unfold ConeLabel.cochain
    congr 1
    · rw [← w5 Q.ψ hi (Y.t (Y.v i (σ 0)))]
      congr 4
      funext q
      have hq : ∀ a : X, smulH (Q.ψ (Y.t (Y.v i (σ 0)))) (Q.e ((Y.t (Y.v i (σ 0)))⁻¹ • a)) = Q.e a := fun a => by rw [← Q.smul, smul_inv_smul]
      fin_cases q
      · show Sum.inr (smulB _ _) = Sum.inr _
        rw [← hb, ← hpt, Y.t_smul]
      · exact congrArg Sum.inl ((hq _).trans (by rw [hE]; rfl))
      · exact congrArg Sum.inl ((hq _).trans (by rw [hF]; rfl))
      · exact congrArg Sum.inl (hq _)
    · rw [l3, hE, hF]; rfl
  simp only [hx] at key
  replace key := (Finset.sum_congr rfl fun (x : TetFlag n) _ => smul_add (sgn x)
    (cls (-wint κ (lift ∘ R x.1 ∘ ![v (x.2 0), e s(x.2 0, x.2 1), f (x.2 3), o])))
    (rogQuad (labelP (L.x x.1)) (L.c x.1) (v (x.2 0)) (e s(x.2 0, x.2 1)) (f (x.2 3)) o)).symm.trans key
  rw [Finset.sum_add_distrib] at key
  have e1 : ∑ x : TetFlag n, sgn x • cls (-wint κ (lift ∘ R x.1 ∘ ![v (x.2 0), e s(x.2 0, x.2 1), f (x.2 3), o])) =
      -∑ i, cls (wint κ (lift ∘ fun a => .inr (pt (Y.v i a)))) := by
    rw [Fintype.sum_prod_type, ← map_sum]
    have : ∑ i, wint κ (lift ∘ fun a => .inr (pt (Y.v i a))) = ∑ i, wint κ (lift ∘ R i ∘ ![v 0, v 1, v 2, v 3]) :=
      Finset.sum_congr rfl fun i _ => by
        congr 2
        funext a
        fin_cases a <;> rfl
    rw [this, ← hint, ← map_neg]
    simp only [← map_zsmul, ← map_sum, smul_neg, Finset.sum_neg_distrib]
    rfl
  rw [e1, Fintype.sum_prod_type] at key
  exact (neg_add_eq_zero.1 key)

end QOU.HyperbolicVolume.Neumann
