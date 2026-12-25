/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.EdgeCycleDevelop
import QOU.Transcendental.MassTheory.IdealPoincarePolyhedron
import QOU.Transcendental.MassTheory.PlacedIdealTetHalfSpaces
import QOU.Transcendental.MassTheory.IdealPoincareFaceStep.ChimneyOrientation
import QOU.Transcendental.MassTheory.IdealPoincareEdgeStep.ChimneyCrossRatio
import QOU.Transcendental.MassTheory.IdealPoincareEdgeStep.LocalEdgeTiling

/-!
# The edge step of Poincaré's polyhedron theorem for a placed ideal gluing

Take a placed family of ideal tetrahedra satisfying the hypotheses
`PlacedIdealGluing.Conditions` of `IdealPoincarePolyhedron`, and an edge, given by a flag
`φ`. Go round the edge: the `s`-th tetrahedron met is tetrahedron `(next^[s] φ).1`, moved by
the holonomy `h_s = edgeHolonomy φ s` of the faces crossed so far. After a Möbius map `n₀`
that puts the edge at `∞` and `0`, the `N` tetrahedra of the cycle (`N` from the edge
condition) have pairwise disjoint interiors, and their closures cover a neighbourhood of every
point `t₀ j` of the edge. This is milestone P2 of
`docs/audits/2026-12-14-hyperbolic-3-space-library-plan.md`.

The proof puts together:

* `QOU.Core.EdgeCycleDevelop.develop_cycle`: the face pairings keep the developed edge at
  `∞, 0` and pass the face crossed from one tetrahedron to the next;
* `QOU.Core.EdgeCrossRatio.edgeFaces_norm`: near the edge each developed tetrahedron is the
  vertical wedge between the directions of its two other vertices;
* `edgeQ_stdV_exp`: the turn between those directions is the dihedral angle at the edge, so
  the directions are `e^{iφ_s}` with `φ_{s+1} = φ_s + θ_s`;
* `local_edge_tiling`: since the dihedral angles add up to `2π` (the edge condition), the
  wedges tile a neighbourhood of the edge.

Archimedean (ℝ): `exp`, `sin`, `arg`, `π` — §7c.

Archimedean step: T3 edgeStep_of_conditions

-- Ref: [ratcliffe] §11.2 (Poincaré's fundamental polyhedron theorem: the cycle condition);
-- [epstein-petronio1994]; [thurston1978] Ch. 4
-/

namespace QOU.Archimedean.IdealPoincare

open QOU.Core.QuaternionPoincare QOU.Core.MobiusDivisionRing QOU.Core.GeodesicHermitianForm
open QOU.Core.GeodesicHermitianMobius QOU.Core.IdealTetHermitianFaces QOU.Core.IdealFaceForm
open QOU.Core.IdealTetSideForms QOU.Core.PlacedTetSides QOU.Core.IdealGluingCombinatorics
open QOU.Core.IdealGluingCycles QOU.Core.EdgeCrossRatio QOU.Core.EdgeCycleDevelop
open QOU.Archimedean.IdealPoincareFaceStep QOU.Archimedean.IdealPoincareEdgeStep
open QOU.Archimedean.PlacedIdealTetHalfSpaces QOU.Archimedean.HyperbolicVolume Real

namespace PlacedIdealGluing

/-- **The edge step.** Around every edge of a placed ideal gluing satisfying the Poincaré
conditions, the developed tetrahedra of the edge cycle, normalised so that the edge is the
vertical geodesic over `0`, have disjoint interiors and cover a neighbourhood of each point
of the edge. -/
theorem edgeStep_of_conditions {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) (hC : D.Conditions)
    (φ : Flag n) (hφ : φ.2.1 ≠ φ.2.2) :
    ∃ N, D.EdgeProp φ N ∧ ∃ n₀ : SL2C,
      (∃ a b : Fin 4, a ≠ b ∧ a ≠ φ.2.1 ∧ a ≠ φ.2.2 ∧ b ≠ φ.2.1 ∧ b ≠ φ.2.2 ∧
        (∃ μ : ℂ, μ ≠ 0 ∧ linSL n₀ (D.V φ.1 a 0, D.V φ.1 a 1) = μ • ((1 : ℂ), (0 : ℂ))) ∧
        ∃ ν : ℂ, ν ≠ 0 ∧ linSL n₀ (D.V φ.1 b 0, D.V φ.1 b 1) = ν • ((0 : ℂ), (1 : ℂ))) ∧
      ∃ H : ℕ → Fin 4 → HermForm ℝ,
        (∀ s, poincareExt ((n₀ * D.edgeHolonomy φ s : SL2C)) '' D.region (D.toGluing.next^[s] φ).1 =
          halfSpaces (H s)) ∧
        ∀ t₀ : ℝ, 0 < t₀ →
          (∀ s < N, ∀ s' < N, s ≠ s' → Disjoint (halfSpaces (H s)) (halfSpaces (H s'))) ∧
          ∀ᶠ p in nhds (![0, 0, t₀] : Fin 3 → ℝ), ∃ s < N, ∀ k, 0 ≤ (H s k).eval (emb p) := by
  obtain ⟨hW1, hW2, hW3, hW4, hW5⟩ := hC.wellFormed
  obtain ⟨N, hE⟩ := hC.edge φ hφ
  refine ⟨N, hE, ?_⟩
  obtain ⟨hN, -, -, hsum2π, -⟩ := hE
  /- ### The chimneys -/
  have hn : ∀ x : ℝ, Complex.normSq (Complex.exp (x * Complex.I)) = 1 := fun x => by
    rw [Complex.normSq_apply, Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im]
    nlinarith [sin_sq_add_cos_sq x]
  have hang : ∀ l (j : Fin 3), 0 < ![D.α l, D.β l, D.γ l] j ∧ ![D.α l, D.β l, D.γ l] j < π := by
    intro l j
    have h1 := hC.α_pos l
    have h2 := hC.β_pos l
    have h3 := hC.γ_pos l
    have hs := hC.angle_sum l
    fin_cases j <;> simp <;> constructor <;> linarith
  have hsinpos : ∀ l, 0 < sin (D.α l) * sin (D.β l) * sin (D.γ l) := fun l => by
    refine mul_pos (mul_pos ?_ ?_) ?_ <;> apply sin_pos_of_pos_of_lt_pi
    exacts [(hang l 0).1, (hang l 0).2, (hang l 1).1, (hang l 1).2, (hang l 2).1, (hang l 2).2]
  set std : Fin n → Fin 4 → ℂ × ℂ := fun l => stdV (Complex.exp (D.t l * Complex.I))
      (Complex.exp ((D.t l + 2 * D.γ l : ℝ) * Complex.I))
      (Complex.exp ((D.t l + 2 * D.γ l + 2 * D.α l : ℝ) * Complex.I)) with hstd
  have hor : ∀ l, orient4 (std l) =
      ((8 * sin (D.α l) * sin (D.β l) * sin (D.γ l) : ℝ) : ℂ) * Complex.I :=
    fun l => orient4_stdV_exp (hC.angle_sum l)
  have hor0 : ∀ l, orient4 (std l) ≠ 0 := fun l => by
    rw [hor]
    refine mul_ne_zero (Complex.ofReal_ne_zero.mpr ?_) Complex.I_ne_zero
    have := hsinpos l
    nlinarith
  /- ### The vertex vectors -/
  choose κ hκ0 hκ using hC.vertex_spec
  set Vp : Fin n → Fin 4 → ℂ × ℂ := fun l m => (D.V l m 0, D.V l m 1) with hVp
  have hVpair : ∀ l m, Vp l m = κ l m • linSL (D.g l) (std l m) := by
    intro l m
    simp only [hVp, hstd]
    rw [hκ l m]
    have hm : m = 0 ∨ m = 1 ∨ m = 2 ∨ m = 3 := by fin_cases m <;> simp
    rcases hm with rfl | rfl | rfl | rfl <;>
      simp [stdVertex, stdVertexOf, sl_mulVec_zero, sl_mulVec_one, linSL, lin, stdV, mul_comm]
  have hVfun : ∀ l, Vp l = fun m => κ l m • linSL (D.g l) (std l m) := fun l =>
    funext (hVpair l)
  have hVne : ∀ l m, Vp l m ≠ 0 := fun l m h => by
    rw [hVpair] at h
    rcases eq_zero_or_eq_zero_of_smul_eq_zero h with h | h
    · exact hκ0 l m h
    · exact stdV_ne_zero _ _ _ m (linSL_eq_zero _ h)
  -- the edge quantities of each tetrahedron
  have hQ : ∀ l (ρ : Equiv.Perm (Fin 4)), Equiv.Perm.sign ρ = 1 →
      ((sin (![D.α l, D.β l, D.γ l] (edgeLabel (ρ 2) (ρ 3))) : ℝ) : ℂ) *
          edgeQ (Vp l) (ρ 0) (ρ 1) (ρ 2) (ρ 3) =
        ((Complex.normSq (κ l (ρ 0)) * Complex.normSq (κ l (ρ 1)) *
          Complex.normSq (κ l (ρ 2)) * Complex.normSq (κ l (ρ 3)) *
            (4 * sin (D.α l) * sin (D.β l) * sin (D.γ l)) : ℝ) : ℂ) *
          Complex.exp ((![D.α l, D.β l, D.γ l] (edgeLabel (ρ 2) (ρ 3)) : ℝ) * Complex.I) := by
    intro l ρ hρ
    rw [hVfun, edgeQ_smul, edgeQ_linSL, mul_left_comm, edgeQ_stdV_exp (hC.angle_sum l) ρ hρ]
    push_cast
    ring
  have hKpos : ∀ l (ρ : Equiv.Perm (Fin 4)), 0 < Complex.normSq (κ l (ρ 0)) *
      Complex.normSq (κ l (ρ 1)) * Complex.normSq (κ l (ρ 2)) * Complex.normSq (κ l (ρ 3)) *
        (4 * sin (D.α l) * sin (D.β l) * sin (D.γ l)) := fun l ρ => by
    have := hsinpos l
    have h0 := Complex.normSq_pos.mpr (hκ0 l (ρ 0))
    have h1 := Complex.normSq_pos.mpr (hκ0 l (ρ 1))
    have h2 := Complex.normSq_pos.mpr (hκ0 l (ρ 2))
    have h3 := Complex.normSq_pos.mpr (hκ0 l (ρ 3))
    exact mul_pos (mul_pos (mul_pos (mul_pos h0 h1) h2) h3) (by linarith)
  /- ### The face pairings -/
  have hright : ∀ i k m, D.perm i k (D.perm (D.partner i k).1 (D.partner i k).2 m) = m := by
    intro i k m
    have h := hW4 (D.partner i k).1 (D.partner i k).2 m
    rwa [show D.partner (D.partner i k).1 (D.partner i k).2 = (i, k) from hW2 i k] at h
  let Pf : Fin n → Fin 4 → Equiv.Perm (Fin 4) := fun i k =>
    ⟨D.perm i k, D.perm (D.partner i k).1 (D.partner i k).2, hW4 i k, hright i k⟩
  have hPsign : ∀ i k, Equiv.Perm.sign (Pf i k) = -1 := fun i k =>
    QOU.Core.GluingPermSign.sign_eq_neg_one_of_inversions _ (hW5 i k)
  have hpair : ∀ i k m, m ≠ k → ∃ c : ℂ, c ≠ 0 ∧
      linSL (D.pair i k) (Vp i m) = c • Vp (D.partner i k).1 (D.perm i k m) := by
    intro i k m hm
    obtain ⟨c, hc⟩ := hC.pair_vertex i k m hm
    have h0 := congrFun hc 0
    have h1 := congrFun hc 1
    rw [sl_mulVec_zero] at h0
    rw [sl_mulVec_one] at h1
    simp only [Pi.smul_apply, smul_eq_mul] at h0 h1
    have he : linSL (D.pair i k) (Vp i m) = c • Vp (D.partner i k).1 (D.perm i k m) := by
      simp only [hVp, linSL, lin, Prod.smul_mk, smul_eq_mul, h0, h1]
    refine ⟨c, fun hc0 => ?_, he⟩
    rw [hc0, zero_smul] at he
    exact hVne i m (linSL_eq_zero _ he)
  /- ### Going round the edge -/
  set φs : ℕ → Flag n := fun s => D.toGluing.next^[s] φ with hφs
  have hφsucc : ∀ s, φs (s + 1) = D.toGluing.next (φs s) := fun s =>
    Function.iterate_succ_apply' _ _ _
  obtain ⟨τ, hτ, hτ2, hτ3⟩ := QOU.Core.GluingPermSign.exists_even_perm φ.2.1 φ.2.2 hφ
  let σ : ℕ → Equiv.Perm (Fin 4) := fun s =>
    Nat.rec τ (fun s σs => Pf (φs s).1 (φs s).2.1 * σs * Equiv.swap 2 3) s
  have hσsucc : ∀ s, σ (s + 1) = Pf (φs s).1 (φs s).2.1 * σ s * Equiv.swap 2 3 := fun s => rfl
  have hσkl : ∀ s, σ s 2 = (φs s).2.1 ∧ σ s 3 = (φs s).2.2 := by
    intro s
    induction s with
    | zero => exact ⟨hτ2, hτ3⟩
    | succ s ih =>
      rw [hσsucc, hφsucc]
      have e2 : Equiv.swap (2 : Fin 4) 3 2 = 3 := by decide
      have e3 : Equiv.swap (2 : Fin 4) 3 3 = 2 := by decide
      simp only [Equiv.Perm.coe_mul, Function.comp_apply, e2, e3, ih.1, ih.2]
      exact ⟨rfl, rfl⟩
  set hol : ℕ → SL2C := fun s => D.edgeHolonomy φ s with hhol
  have hhol0 : hol 0 = 1 := cycleHol_zero _ _ _
  have hholsucc : ∀ s, hol (s + 1) = hol s * (D.pair (φs s).1 (φs s).2.1)⁻¹ := fun s =>
    cycleHol_succ _ _ _ _
  /- ### The normalisation -/
  have hbr : br (Vp φ.1 (τ 0)) (Vp φ.1 (τ 1)) ≠ 0 := by
    intro h0
    have hc3 : Equiv.swap (0 : Fin 4) 1 (Equiv.swap 0 2 0) = 2 := by decide
    have hc0 : Equiv.swap (0 : Fin 4) 1 (Equiv.swap 0 2 1) = 0 := by decide
    have hc1 : Equiv.swap (0 : Fin 4) 1 (Equiv.swap 0 2 2) = 1 := by decide
    have hc2 : Equiv.swap (0 : Fin 4) 1 (Equiv.swap 0 2 3) = 3 := by decide
    set ρ : Equiv.Perm (Fin 4) := τ * (Equiv.swap 0 1 * Equiv.swap 0 2) with hρdef
    have hρ : Equiv.Perm.sign ρ = 1 := by
      rw [hρdef, map_mul, map_mul, hτ, Equiv.Perm.sign_swap (by decide),
        Equiv.Perm.sign_swap (by decide)]
      decide
    have e0 : ρ 0 = τ 2 := by simp only [hρdef, Equiv.Perm.coe_mul, Function.comp_apply, hc3]
    have e1 : ρ 1 = τ 0 := by simp only [hρdef, Equiv.Perm.coe_mul, Function.comp_apply, hc0]
    have e2 : ρ 2 = τ 1 := by simp only [hρdef, Equiv.Perm.coe_mul, Function.comp_apply, hc1]
    have hq := hQ φ.1 ρ hρ
    have hz : edgeQ (Vp φ.1) (ρ 0) (ρ 1) (ρ 2) (ρ 3) = 0 := by
      rw [e0, e1, e2]
      simp only [edgeQ, h0, mul_zero, star_zero]
    rw [hz, mul_zero] at hq
    exact mul_ne_zero (Complex.ofReal_ne_zero.mpr (hKpos φ.1 ρ).ne') (Complex.exp_ne_zero _)
      hq.symm
  obtain ⟨n₀, hn₀a, hn₀b⟩ := exists_normalize _ _ hbr
  refine ⟨n₀, ⟨τ 0, τ 1, fun h => by simpa using τ.injective h,
    fun h => by rw [← hτ2] at h; simpa using τ.injective h,
    fun h => by rw [← hτ3] at h; simpa using τ.injective h,
    fun h => by rw [← hτ2] at h; simpa using τ.injective h,
    fun h => by rw [← hτ3] at h; simpa using τ.injective h,
    ⟨1, one_ne_zero, hn₀a⟩, ⟨_, hbr, hn₀b⟩⟩, ?_⟩
  /- ### The developed tetrahedra -/
  set X : ℕ → Fin 4 → ℂ × ℂ := fun s m => linSL (n₀ * hol s) (Vp (φs s).1 m) with hX
  have hdev := develop_cycle X σ (fun s => ⟨Pf (φs s).1 (φs s).2.1, hPsign _ _, hσsucc s,
      fun m hm => by
        rw [(hσkl s).1] at hm
        obtain ⟨c, hc, he⟩ := hpair (φs s).1 (φs s).2.1 m hm
        refine ⟨c⁻¹, inv_ne_zero hc, ?_⟩
        have hj : (φs (s + 1)).1 = (D.partner (φs s).1 (φs s).2.1).1 := by rw [hφsucc]; rfl
        have hV' : Vp (D.partner (φs s).1 (φs s).2.1).1 (D.perm (φs s).1 (φs s).2.1 m) =
            c⁻¹ • linSL (D.pair (φs s).1 (φs s).2.1) (Vp (φs s).1 m) := by
          rw [he, smul_smul, inv_mul_cancel₀ hc, one_smul]
        simp only [hX, hj, hholsucc]
        change linSL (n₀ * (hol s * (D.pair (φs s).1 (φs s).2.1)⁻¹))
          (Vp (D.partner (φs s).1 (φs s).2.1).1 (D.perm (φs s).1 (φs s).2.1 m)) = _
        rw [hV', linSL_smul, ← mul_assoc, linSL_mul, linSL_inv_linSL]⟩)
    hτ one_ne_zero hbr
    (by simp only [hX, hhol0, mul_one]; exact hn₀a)
    (by simp only [hX, hhol0, mul_one]; exact hn₀b)
  /- ### The face forms of the developed tetrahedra -/
  have hcp : ∀ x : ℝ, circlePoint 1 x =
      ((Complex.exp (x * Complex.I)).re, (Complex.exp (x * Complex.I)).im) := fun x => by
    simp [circlePoint, Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im]
  set Tf : Fin n → Fin 4 → HermForm ℝ := fun l k => tetForms (circlePoint 1 (D.t l))
      (circlePoint 1 (D.t l + 2 * D.γ l)) (circlePoint 1 (D.t l + 2 * D.γ l + 2 * D.α l)) k
    with hTf
  set H : ℕ → Fin 4 → HermForm ℝ := fun s k =>
    pullSL (pullSL (Tf (φs s).1 k) (D.g (φs s).1)⁻¹) (n₀ * hol s)⁻¹ with hH
  have hHβ : ∀ s k, Horiz (H s k).β := fun s k =>
    horiz_pullSL_β _ (horiz_pullSL_β _ (horiz_tetForms_β _ _ _ k) _) _
  have himage : ∀ s, poincareExt ((n₀ * D.edgeHolonomy φ s : SL2C)) '' D.region (D.toGluing.next^[s] φ).1 =
      halfSpaces (H s) := by
    intro s
    have hreg : D.region (φs s).1 =
        halfSpaces (fun k => pullSL (Tf (φs s).1 k) (D.g (φs s).1)⁻¹) :=
      placedIdealTet_eq_halfSpaces _ (hC.α_pos _) (hC.β_pos _) (hC.γ_pos _) (hC.angle_sum _)
    change poincareExt ((n₀ * hol s : SL2C)) '' D.region (φs s).1 = _
    rw [hreg, image_halfSpaces _ _ (fun k => horiz_pullSL_β _ (horiz_tetForms_β _ _ _ k) _)]
  refine ⟨H, himage, fun t₀ ht₀ => ?_⟩
  have hXs : ∀ s, X s = fun m => linSL (n₀ * hol s)
      (κ (φs s).1 m • linSL (D.g (φs s).1) (std (φs s).1 m)) := fun s => by
    funext m
    simp only [hX, hVpair]
  -- boundary values of the face forms are the side functions
  have hrel : ∀ s, ∃ c : Fin 4 → ℝ, (∀ m, 0 < c m) ∧
      ∀ m x, (c m : ℂ) * ((qb (H s m) x : ℝ) : ℂ) = side (X s) m x := by
    intro s
    have hT := fun m => qb_pullSL_tetForms (D.g (φs s).1) _ _ _ (hn (D.t (φs s).1)) (hn _)
      (hn _) (hor0 (φs s).1) (κ (φs s).1) (hκ0 (φs s).1) m
    choose c hc hcx using hT
    refine ⟨c, hc, fun m x => ?_⟩
    have hq1 : qb (H s m) x =
        qb (pullSL (Tf (φs s).1 m) (D.g (φs s).1)⁻¹) (linSL (n₀ * hol s)⁻¹ x) :=
      qb_pullSL _ (horiz_pullSL_β _ (horiz_tetForms_β _ _ _ m) _) _ x
    have hTf' : Tf (φs s).1 m = tetForms
        ((Complex.exp (D.t (φs s).1 * Complex.I)).re,
          (Complex.exp (D.t (φs s).1 * Complex.I)).im)
        ((Complex.exp ((D.t (φs s).1 + 2 * D.γ (φs s).1 : ℝ) * Complex.I)).re,
          (Complex.exp ((D.t (φs s).1 + 2 * D.γ (φs s).1 : ℝ) * Complex.I)).im)
        ((Complex.exp ((D.t (φs s).1 + 2 * D.γ (φs s).1 + 2 * D.α (φs s).1 : ℝ) *
            Complex.I)).re,
          (Complex.exp ((D.t (φs s).1 + 2 * D.γ (φs s).1 + 2 * D.α (φs s).1 : ℝ) *
            Complex.I)).im) m := by
      simp only [hTf, hcp]
    rw [hq1, hTf', hcx m, hXs, side_linSL]
  -- the developed tetrahedra are positively oriented
  have hopos : ∀ s, 0 < (∏ m, Complex.normSq (κ (φs s).1 m)) *
      (8 * sin (D.α (φs s).1) * sin (D.β (φs s).1) * sin (D.γ (φs s).1)) := fun s => by
    refine mul_pos (Finset.prod_pos fun m _ => Complex.normSq_pos.mpr (hκ0 _ m)) ?_
    linarith [hsinpos (φs s).1]
  have horX : ∀ s, orient4 (X s) = (((∏ m, Complex.normSq (κ (φs s).1 m)) *
      (8 * sin (D.α (φs s).1) * sin (D.β (φs s).1) * sin (D.γ (φs s).1)) : ℝ) : ℂ) *
        Complex.I := fun s => by
    rw [hXs, orient4_linSL, orient4_smul, orient4_linSL, hor]
    simp only [mul_star_eq]
    push_cast
    ring
  /- ### The turn at each tetrahedron is its dihedral angle -/
  set θs : ℕ → ℝ := fun s => D.angleOf (edgeKey (φs s)) with hθs
  have hθ : ∀ s, 0 < θs s ∧ θs s < π := fun s => hang _ _
  have hangle : ∀ s, ∃ A B : ℝ, 0 < A ∧ 0 < B ∧
      (A : ℂ) * (pos (X s (σ s 3)) * star (pos (X s (σ s 2)))) =
        (B : ℂ) * Complex.exp ((θs s : ℝ) * Complex.I) := by
    intro s
    obtain ⟨hsg, ⟨μ, ν, hμ, hν, ha, hb⟩, -⟩ := hdev s
    have hq := hQ (φs s).1 (σ s) hsg
    have hθeq : ![D.α (φs s).1, D.β (φs s).1, D.γ (φs s).1] (edgeLabel (σ s 2) (σ s 3)) =
        θs s := by
      rw [(hσkl s).1, (hσkl s).2]
      rfl
    rw [hθeq] at hq
    have hXe : edgeQ (X s) (σ s 0) (σ s 1) (σ s 2) (σ s 3) =
        edgeQ (Vp (φs s).1) (σ s 0) (σ s 1) (σ s 2) (σ s 3) :=
      edgeQ_linSL (n₀ * hol s) (Vp (φs s).1) _ _ _ _
    rw [edgeQ_norm ha hb] at hXe
    rw [← hXe] at hq
    refine ⟨sin (θs s) * (Complex.normSq μ * Complex.normSq ν), _,
      mul_pos (sin_pos_of_pos_of_lt_pi (hθ s).1 (hθ s).2)
        (mul_pos (Complex.normSq_pos.mpr hμ) (Complex.normSq_pos.mpr hν)),
      hKpos (φs s).1 (σ s), ?_⟩
    rw [← hq]
    push_cast
    ring
  set φd : ℕ → ℝ := fun s =>
    Complex.arg (pos (X 0 (σ 0 2))) + ((List.range s).map θs).sum with hφd
  have hφdsucc : ∀ s, φd (s + 1) = φd s + θs s := fun s => by
    simp only [hφd, List.range_succ, List.map_append, List.sum_append, List.map_cons,
      List.map_nil, List.sum_cons, List.sum_nil, add_zero]
    ring
  have hstepdir : ∀ s (ρ : ℝ), 0 < ρ →
      pos (X s (σ s 2)) = (ρ : ℂ) * Complex.exp ((φd s : ℝ) * Complex.I) →
      ∃ ρ' : ℝ, 0 < ρ' ∧
        pos (X s (σ s 3)) = (ρ' : ℂ) * Complex.exp ((φd (s + 1) : ℝ) * Complex.I) := by
    intro s ρ hρ hu
    obtain ⟨A, B, hA, hB, hAB⟩ := hangle s
    have hst : star ((ρ : ℂ) * Complex.exp ((φd s : ℝ) * Complex.I)) =
        (ρ : ℂ) * Complex.exp (-((φd s : ℝ) : ℂ) * Complex.I) := by
      change (starRingEnd ℂ) ((ρ : ℂ) * Complex.exp ((φd s : ℝ) * Complex.I)) = _
      rw [map_mul, Complex.conj_ofReal, ← Complex.exp_conj, map_mul, Complex.conj_ofReal,
        Complex.conj_I]
      ring_nf
    rw [hu, hst] at hAB
    set v := pos (X s (σ s 3)) with hv
    have h1 : Complex.exp (-((φd s : ℝ) : ℂ) * Complex.I) *
        Complex.exp ((φd s : ℝ) * Complex.I) = 1 := by
      rw [← Complex.exp_add]
      ring_nf
      exact Complex.exp_zero
    have key : v * ((A : ℂ) * ρ) = (B : ℂ) * Complex.exp ((φd (s + 1) : ℝ) * Complex.I) := by
      have e : v * ((A : ℂ) * ρ) = ((A : ℂ) * (v * ((ρ : ℂ) *
          Complex.exp (-((φd s : ℝ) : ℂ) * Complex.I)))) * Complex.exp ((φd s : ℝ) * Complex.I) := by
        rw [show ((A : ℂ) * (v * ((ρ : ℂ) * Complex.exp (-((φd s : ℝ) : ℂ) * Complex.I)))) *
            Complex.exp ((φd s : ℝ) * Complex.I) = v * ((A : ℂ) * ρ) *
              (Complex.exp (-((φd s : ℝ) : ℂ) * Complex.I) *
                Complex.exp ((φd s : ℝ) * Complex.I)) by ring, h1, mul_one]
      rw [e, hAB, mul_assoc, ← Complex.exp_add, hφdsucc]
      congr 2
      push_cast
      ring
    have hAρ : (A : ℂ) * ρ ≠ 0 :=
      mul_ne_zero (Complex.ofReal_ne_zero.mpr hA.ne') (Complex.ofReal_ne_zero.mpr hρ.ne')
    refine ⟨B * (A * ρ)⁻¹, mul_pos hB (inv_pos.mpr (mul_pos hA hρ)), ?_⟩
    calc v = v * ((A : ℂ) * ρ) * ((A : ℂ) * ρ)⁻¹ := by
          rw [mul_assoc, mul_inv_cancel₀ hAρ, mul_one]
      _ = _ := by rw [key]; push_cast; ring
  have hdir : ∀ s, ∃ ρ : ℝ, 0 < ρ ∧
      pos (X s (σ s 2)) = (ρ : ℂ) * Complex.exp ((φd s : ℝ) * Complex.I) := by
    intro s
    induction s with
    | zero =>
      have hu0 : pos (X 0 (σ 0 2)) ≠ 0 := by
        intro h
        obtain ⟨A, B, hA, hB, hAB⟩ := hangle 0
        rw [h, star_zero, mul_zero, mul_zero] at hAB
        exact mul_ne_zero (Complex.ofReal_ne_zero.mpr hB.ne') (Complex.exp_ne_zero _) hAB.symm
      refine ⟨‖pos (X 0 (σ 0 2))‖, norm_pos_iff.mpr hu0, ?_⟩
      have h0 : φd 0 = Complex.arg (pos (X 0 (σ 0 2))) := by simp [hφd]
      rw [h0]
      exact (Complex.norm_mul_exp_arg_mul_I _).symm
    | succ s ih =>
      obtain ⟨ρ, hρ, hu⟩ := ih
      obtain ⟨ρ', hρ', hv⟩ := hstepdir s ρ hρ hu
      obtain ⟨-, -, c, hc, hcX⟩ := hdev s
      refine ⟨Complex.normSq c * ρ', mul_pos (Complex.normSq_pos.mpr hc) hρ', ?_⟩
      rw [hcX, pos_smul, hv]
      push_cast
      ring
  /- ### The local tiling -/
  have hImc : ∀ (ρ : ℝ) (e z : ℂ), (star ((ρ : ℂ) * e) * z).im =
      ρ * ((starRingEnd ℂ) e * z).im := fun ρ e z => by
    change ((starRingEnd ℂ) ((ρ : ℂ) * e) * z).im = _
    rw [map_mul, Complex.conj_ofReal, mul_assoc, Complex.im_ofReal_mul]
  have hpack : ∀ s,
      (∃ c c' : ℝ, 0 < c ∧ 0 < c' ∧ ∀ p : Fin 3 → ℝ, c * (H s (σ s 3)).eval (emb p) =
        c' * ((starRingEnd ℂ) (Complex.exp ((φd s : ℝ) * Complex.I)) * (⟨p 0, p 1⟩ : ℂ)).im) ∧
      (∃ c c' : ℝ, 0 < c ∧ 0 < c' ∧ ∀ p : Fin 3 → ℝ, c * (H s (σ s 2)).eval (emb p) =
        -(c' * ((starRingEnd ℂ) (Complex.exp ((φd (s + 1) : ℝ) * Complex.I)) *
          (⟨p 0, p 1⟩ : ℂ)).im)) ∧
      0 < (H s (σ s 0)).A * t₀ ^ 2 + (H s (σ s 0)).D ∧
      0 < (H s (σ s 1)).A * t₀ ^ 2 + (H s (σ s 1)).D := by
    intro s
    obtain ⟨hsg, ⟨μ, ν, hμ, hν, ha, hb⟩, -⟩ := hdev s
    obtain ⟨c, hc, hr⟩ := hrel s
    obtain ⟨-, ⟨c3, hc3, he3⟩, ⟨c2, hc2, he2⟩, hfar⟩ :=
      edgeFaces_norm hsg hμ hν ha hb (hopos s) (horX s) (hHβ s) hc hr
    obtain ⟨ρ, hρ, hu⟩ := hdir s
    obtain ⟨ρ', hρ', hv⟩ := hstepdir s ρ hρ hu
    refine ⟨⟨c (σ s 3), c3 * ρ, hc _, mul_pos hc3 hρ, fun p => ?_⟩,
      ⟨c (σ s 2), c2 * ρ', hc _, mul_pos hc2 hρ', fun p => ?_⟩,
      (hfar t₀ ht₀.ne').1, (hfar t₀ ht₀.ne').2⟩
    · rw [he3 p, hu, hImc]; ring
    · rw [he2 p, hv, hImc]; ring
  have hsumN : φd N = φd 0 + 2 * π := by
    have h : ((List.range N).map θs).sum = 2 * π := hsum2π
    simp only [hφd, h, List.range_zero, List.map_nil, List.sum_nil, add_zero]
  exact local_edge_tiling φd (fun s _ => by rw [hφdsucc]; linarith [(hθ s).1])
    (fun s _ => by rw [hφdsucc]; linarith [(hθ s).2]) hsumN t₀ H hHβ
    (fun s _ k => by
      obtain ⟨j, rfl⟩ : ∃ j, σ s j = k := ⟨(σ s).symm k, by simp⟩
      obtain ⟨hlo, hhi, hf0, hf1⟩ := hpack s
      fin_cases j
      · exact Or.inr (Or.inr hf0)
      · exact Or.inr (Or.inr hf1)
      · exact Or.inr (Or.inl hhi)
      · exact Or.inl hlo)
    (fun s _ => ⟨σ s 3, (hpack s).1⟩) (fun s _ => ⟨σ s 2, (hpack s).2.1⟩)

end PlacedIdealGluing

end QOU.Archimedean.IdealPoincare
