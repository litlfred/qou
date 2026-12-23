/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.ConnectedSum.Slide
import Mathlib.LinearAlgebra.Dimension.RankNullity
import Mathlib.LinearAlgebra.Determinant
import QOU.Transcendental.BraidKnotOctonion.ConnectedSum.DetPosOfPath

set_option autoImplicit false

/-!
# One arc on one edge gives one link

Fix an arc. `ArcClass.affine` is the class of its images under affine maps of positive determinant;
affine motions do not leave it. In dimension three, two links that are the same host with such small
images of the arc, on the same edge, are Δ-equivalent (`Carries.unique`).

The two affine maps `g`, `g'` agree on the line of the arc up to a positive factor. The straight path
between them can pass through a singular map. The path through a third map, `g` followed by a shrunk
quarter turn about that line, does not, if the sense of the turn is right (`exists_quarter_turn`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set AffineMap Metric PolygonalLink Module

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

section linear

variable [FiniteDimensional ℝ E]

lemma injective_of_det_pos {f : E →ₗ[ℝ] E} (h : 0 < LinearMap.det f) : Function.Injective f :=
  (LinearMap.equivOfDetNeZero f h.ne').injective

/-- Injective affine maps take planes to planes and keep their sides. -/
lemma plane_of_injective {g : E →ᵃ[ℝ] E} (hg : Function.Injective g) (φ : E →ₗ[ℝ] ℝ) (c : ℝ) :
    ∃ (ψ : E →ₗ[ℝ] ℝ) (d k : ℝ), 0 < k ∧ ∀ x, ψ (g x) - d = k * (φ x - c) := by
  let e := LinearEquiv.ofInjectiveEndo g.linear (g.linear_injective_iff.2 hg)
  refine ⟨φ ∘ₗ e.symm.toLinearMap, c + φ (e.symm (g 0)), 1, one_pos, fun x => ?_⟩
  have h1 : g x = e x + g 0 := by
    have := g.map_vadd 0 x
    simpa [e] using this
  simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, h1, map_add, LinearEquiv.symm_apply_apply]
  ring

/-- A basis of a space of dimension three with a given last vector. -/
lemma exists_basis_last (hE : finrank ℝ E = 3) {v : E} (hv : v ≠ 0) :
    ∃ b : Basis (Fin 3) ℝ E, b 2 = v := by
  have h1 : LinearIndependent ℝ ![v] := (linearIndependent_unique_iff _).2 hv
  obtain ⟨x, h2⟩ := exists_linearIndependent_cons_of_lt_finrank h1 (by omega)
  obtain ⟨y, h3⟩ := exists_linearIndependent_cons_of_lt_finrank h2 (by omega)
  exact ⟨basisOfLinearIndependentOfCardEqFinrank h3 (by simp [hE]), by
    rw [coe_basisOfLinearIndependentOfCardEqFinrank]; rfl⟩

/-- The volume of three vectors, the last on the line of `v` and the other two given by coordinates. -/
lemma alternating_block {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
    (ω : M [⋀^Fin 3]→ₗ[R] R) (x y v : M) (a p r d q s c : R) :
    ω ![a • x + p • y + r • v, d • x + q • y + s • v, c • v] =
      c * (a * q - d * p) * ω ![x, y, v] := by
  have sw : ∀ x y v : M, ω ![x, y, v] = -ω ![y, x, v] := fun x y v => by
    rw [← ω.map_swap _ (show (0 : Fin 3) ≠ 1 by decide)]
    congr 1; funext i; fin_cases i <;> rfl
  have sw' : ∀ x y v : M, ω ![x, y, v] = -ω ![v, y, x] := fun x y v => by
    rw [← ω.map_swap _ (show (0 : Fin 3) ≠ 2 by decide)]
    congr 1; funext i; fin_cases i <;> rfl
  have z1 : ∀ x v : M, ω ![x, x, v] = 0 := fun x v =>
    ω.map_eq_zero_of_eq _ (show ![x, x, v] 0 = ![x, x, v] 1 from rfl) (by decide)
  have z2 : ∀ x v : M, ω ![v, x, v] = 0 := fun x v =>
    ω.map_eq_zero_of_eq _ (show ![v, x, v] 0 = ![v, x, v] 2 from rfl) (by decide)
  have z3 : ∀ x v : M, ω ![x, v, v] = 0 := fun x v =>
    ω.map_eq_zero_of_eq _ (show ![x, v, v] 1 = ![x, v, v] 2 from rfl) (by decide)
  have l0 : ∀ (a p r : R) (y' : M), ω ![a • x + p • y + r • v, y', v] =
      a * ω ![x, y', v] + p * ω ![y, y', v] := fun a p r y' => by
    rw [ω.map_vecCons_add, ω.map_vecCons_add, ω.map_vecCons_smul, ω.map_vecCons_smul,
      ω.map_vecCons_smul, z2, smul_zero, add_zero, smul_eq_mul, smul_eq_mul]
  rw [sw', ω.map_vecCons_smul, sw' v, l0, sw x, sw y, l0, l0, z1, z1, sw y x, smul_eq_mul]
  ring

/-- **A quarter turn between the identity and `Z`.** Let `Z` have positive determinant and stretch
`v` by a positive factor. Then for one of the two quarter turns `X` about `v`, no map on the segments
from `1` to `κ X` and from `κ X` to `Z` is singular. -/
lemma exists_quarter_turn (hE : finrank ℝ E = 3) {v : E} (hv : v ≠ 0) {Z : E →ₗ[ℝ] E} {c : ℝ}
    (hc : 0 < c) (hZ : Z v = c • v) (hd : 0 < LinearMap.det Z) :
    ∃ X : E →ₗ[ℝ] E, X v = v ∧ ∀ κ : ℝ, 0 < κ → ∀ θ ∈ Icc (0 : ℝ) 1,
      Function.Injective ((1 - θ) • LinearMap.id + θ • κ • X : E →ₗ[ℝ] E) ∧
      Function.Injective ((1 - θ) • κ • X + θ • Z : E →ₗ[ℝ] E) := by
  obtain ⟨b, rfl⟩ := exists_basis_last hE hv
  -- the coordinates of `Z`
  have ex : ∀ x : E, x = b.repr x 0 • b 0 + b.repr x 1 • b 1 + b.repr x 2 • b 2 := fun x => by
    conv_lhs => rw [← b.sum_repr x, Fin.sum_univ_three]
  have co : ∀ x y z : ℝ, x • b 0 + y • b 1 + z • b 2 = 0 → x = 0 ∧ y = 0 ∧ z = 0 := by
    intro x y z h
    have := Fintype.linearIndependent_iff.1 b.linearIndependent ![x, y, z]
      (by rw [Fin.sum_univ_three]; exact h)
    exact ⟨this 0, this 1, this 2⟩
  set A : Fin 3 → Fin 3 → ℝ := fun i j => b.repr (Z (b j)) i with hA
  have hD : 0 < A 0 0 * A 1 1 - A 0 1 * A 1 0 := by
    have h1 : b.det (Z ∘ b) = LinearMap.det Z := by rw [b.det_comp, b.det_self, mul_one]
    have h2 : (Z ∘ b : Fin 3 → E) = ![A 0 0 • b 0 + A 1 0 • b 1 + A 2 0 • b 2,
        A 0 1 • b 0 + A 1 1 • b 1 + A 2 1 • b 2, c • b 2] := by
      funext i; fin_cases i
      exacts [ex _, ex _, hZ]
    have h3 : (![b 0, b 1, b 2] : Fin 3 → E) = b := by funext i; fin_cases i <;> rfl
    rw [h2, alternating_block, h3, b.det_self, mul_one] at h1
    exact (mul_pos_iff_of_pos_left hc).1 (h1 ▸ hd)
  obtain ⟨σ, hσ, hs⟩ : ∃ σ : ℝ, σ * σ = 1 ∧ 0 ≤ σ * (A 1 0 - A 0 1) := by
    rcases le_total (A 0 1) (A 1 0) with h | h
    · exact ⟨1, by norm_num, by linarith⟩
    · exact ⟨-1, by norm_num, by linarith⟩
  let X : E →ₗ[ℝ] E := b.constr ℝ ![σ • b 1, (-σ) • b 0, b 2]
  have X0 : X (b 0) = σ • b 1 := b.constr_basis ℝ _ 0
  have X1 : X (b 1) = (-σ) • b 0 := b.constr_basis ℝ _ 1
  have X2 : X (b 2) = b 2 := b.constr_basis ℝ _ 2
  -- a homogeneous system with positive determinant
  have solve : ∀ {α β γ δ x y : ℝ}, 0 < α * δ - β * γ → α * x + β * y = 0 → γ * x + δ * y = 0 →
      x = 0 ∧ y = 0 := by
    intro α β γ δ x y h e1 e2
    exact ⟨(mul_eq_zero.1 (show (α * δ - β * γ) * x = 0 by
        linear_combination δ * e1 - β * e2)).resolve_left h.ne',
      (mul_eq_zero.1 (show (α * δ - β * γ) * y = 0 by
        linear_combination α * e2 - γ * e1)).resolve_left h.ne'⟩
  refine ⟨X, X2, fun κ hκ θ hθ => ?_⟩
  have h1 : 0 ≤ 1 - θ := by linarith [hθ.2]
  constructor
  · rw [injective_iff_map_eq_zero]
    intro x hx
    rw [ex x] at hx ⊢
    generalize b.repr x 0 = x0 at hx ⊢
    generalize b.repr x 1 = x1 at hx ⊢
    generalize b.repr x 2 = x2 at hx ⊢
    simp only [LinearMap.add_apply, LinearMap.smul_apply, LinearMap.id_apply, map_add, map_smul,
      X0, X1, X2] at hx
    obtain ⟨e0, e1, e2⟩ := co ((1 - θ) * x0 + (-(θ * κ * σ)) * x1) (θ * κ * σ * x0 + (1 - θ) * x1)
      ((1 - θ + θ * κ) * x2) (by rw [← hx]; module)
    have e : 0 < (1 - θ) * (1 - θ) - -(θ * κ * σ) * (θ * κ * σ) := by
      have : (1 - θ) * (1 - θ) - -(θ * κ * σ) * (θ * κ * σ) = (1 - θ) ^ 2 + (θ * κ) ^ 2 := by
        linear_combination (θ * κ) ^ 2 * hσ
      rw [this]
      rcases hθ.1.eq_or_lt with h | h
      · rw [← h]; norm_num
      · have := mul_pos h hκ; positivity
    have e' : 0 < 1 - θ + θ * κ := by
      rcases hθ.1.eq_or_lt with h | h
      · rw [← h]; norm_num
      · have := mul_pos h hκ; linarith
    obtain ⟨rfl, rfl⟩ := solve e e0 e1
    rw [(mul_eq_zero.1 e2).resolve_left e'.ne']; simp
  · rw [injective_iff_map_eq_zero]
    intro x hx
    rw [ex x] at hx ⊢
    generalize b.repr x 0 = x0 at hx ⊢
    generalize b.repr x 1 = x1 at hx ⊢
    generalize b.repr x 2 = x2 at hx ⊢
    simp only [LinearMap.add_apply, LinearMap.smul_apply, map_add, map_smul, X0, X1, X2, hZ] at hx
    rw [show Z (b 0) = A 0 0 • b 0 + A 1 0 • b 1 + A 2 0 • b 2 from ex _,
      show Z (b 1) = A 0 1 • b 0 + A 1 1 • b 1 + A 2 1 • b 2 from ex _] at hx
    obtain ⟨e0, e1, e2⟩ := co
      ((θ * A 0 0) * x0 + (θ * A 0 1 - (1 - θ) * κ * σ) * x1)
      ((θ * A 1 0 + (1 - θ) * κ * σ) * x0 + (θ * A 1 1) * x1)
      (θ * A 2 0 * x0 + θ * A 2 1 * x1 + ((1 - θ) * κ + θ * c) * x2) (by rw [← hx]; module)
    have e : 0 < θ * A 0 0 * (θ * A 1 1) -
        (θ * A 0 1 - (1 - θ) * κ * σ) * (θ * A 1 0 + (1 - θ) * κ * σ) := by
      have h2 : θ * A 0 0 * (θ * A 1 1) -
          (θ * A 0 1 - (1 - θ) * κ * σ) * (θ * A 1 0 + (1 - θ) * κ * σ) =
          θ ^ 2 * (A 0 0 * A 1 1 - A 0 1 * A 1 0) + (κ * (1 - θ)) ^ 2 +
            κ * θ * (1 - θ) * (σ * (A 1 0 - A 0 1)) := by
        linear_combination (κ * (1 - θ)) ^ 2 * hσ
      have h3 : 0 ≤ κ * θ * (1 - θ) * (σ * (A 1 0 - A 0 1)) :=
        mul_nonneg (mul_nonneg (mul_nonneg hκ.le hθ.1) h1) hs
      rw [h2]
      rcases hθ.1.eq_or_lt with h | h
      · rw [← h]; norm_num; exact pow_pos hκ 2
      · have := mul_pos (pow_pos h 2) hD; positivity
    have e' : 0 < (1 - θ) * κ + θ * c := by
      rcases hθ.1.eq_or_lt with h | h
      · rw [← h]; simpa using hκ
      · have := mul_pos h hc; have := mul_nonneg h1 hκ.le; linarith
    obtain ⟨rfl, rfl⟩ := solve e e0 e1
    rw [mul_zero, mul_zero, zero_add, zero_add] at e2
    rw [(mul_eq_zero.1 e2).resolve_left e'.ne']; simp

end linear

/-! ## The class of one arc -/

section affine

variable [FiniteDimensional ℝ E] {n : ℕ}

/-- **The images of one arc under affine maps of positive determinant.** -/
def ArcClass.affine (s₀ t₀ : Fin n → E) (p₀ q₀ : E) : ArcClass E where
  mem s t p q := ∃ g : E →ᵃ[ℝ] E, 0 < LinearMap.det g.linear ∧ g p₀ = p ∧ g q₀ = q ∧
    edgeSet s t = edgeSet (fun i => g (s₀ i)) (fun i => g (t₀ i))
  move := by
    rintro m s t p q g g0 cg hg - ⟨k, hk, rfl, rfl, e⟩
    refine ⟨(g 1).comp k, ?_, rfl, rfl, ?_⟩
    · rw [AffineMap.comp_linear, LinearMap.det_comp]
      exact mul_pos (det_pos_of_path g0 (fun x => by
        obtain ⟨a, v, e⟩ := cg x; rw [funext e]; fun_prop) hg 1) hk
    · have im : ∀ {m : ℕ} (s t : Fin m → E), edgeSet (fun i => g 1 (s i)) (fun i => g 1 (t i)) =
          Prod.map (g 1) (g 1) '' edgeSet s t := fun s t => by
        unfold edgeSet; rw [← range_comp]; rfl
      rw [im, e, ← im]; rfl

variable {N : PolygonalLink ℝ E} {a b : E}

/-- **Two images of an arc on one edge**, with a segment of injective affine maps between them, give
Δ-equivalent links. -/
theorem deltaEquiv_of_segment (hab : (a, b) ∈ N.dedges) {s t : Fin n → E} {p q : E}
    (hT : IsTangle s t p q) {h k : E →ᵃ[ℝ] E} {B : Set E} (hB : Convex ℝ B)
    (hd : Disjoint B (othersCarrier N a b))
    (inj : ∀ θ ∈ Icc (0 : ℝ) 1, Function.Injective ((1 - θ) • h + θ • k : E →ᵃ[ℝ] E))
    (hh : ∀ i, ∀ x ∈ segment ℝ (s i) (t i), h x ∈ B)
    (hk : ∀ i, ∀ x ∈ segment ℝ (s i) (t i), k x ∈ B)
    (hP : Placed a b (h p) (h q)) (hP' : Placed a b (k p) (k q)) {K K' : PolygonalLink ℝ E}
    (eK : K.dedges = insEdges N.dedges a b (fun i => h (s i)) (fun i => h (t i)) (h p) (h q))
    (eK' : K'.dedges = insEdges N.dedges a b (fun i => k (s i)) (fun i => k (t i)) (k p) (k q)) :
    DeltaEquiv K K' := by
  let g : unitInterval → E →ᵃ[ℝ] E := fun θ => (1 - θ.1) • h + θ.1 • k
  have hg : ∀ θ x, g θ x = (1 - θ.1) • h x + θ.1 • k x := fun θ x => rfl
  have g0 : ∀ x, g 0 x = h x := fun x => by simp [hg]
  have g1 : ∀ x, g 1 x = k x := fun x => by simp [hg]
  have cg : ∀ x, Straight fun θ => g θ x := fun x => ⟨h x, k x - h x, fun θ => by
    simp only [hg]; module⟩
  have T : ∀ θ, IsTangle (fun i => g θ (s i)) (fun i => g θ (t i)) (g θ p) (g θ q) := fun θ =>
    hT.map (g θ) (inj θ.1 θ.2) (plane_of_injective (inj θ.1 θ.2))
  have P : ∀ θ, Placed a b (g θ p) (g θ q) := fun ⟨θ, h0, h1⟩ => by
    obtain ⟨α, β, i0, i1, i2, e1, e2⟩ := hP
    obtain ⟨α', β', j0, j1, j2, f1, f2⟩ := hP'
    have h1' : 0 ≤ 1 - θ := by linarith
    refine ⟨(1 - θ) * α + θ * α', (1 - θ) * β + θ * β', ?_, ?_, ?_, ?_, ?_⟩
    · rcases h0.eq_or_lt with h | h
      · rw [← h]; linarith
      · have := mul_pos h j0; have := mul_nonneg h1' i0.le; linarith
    · rcases h0.eq_or_lt with h | h
      · rw [← h]; linarith
      · have := mul_lt_mul_of_pos_left j1 h; have := mul_le_mul_of_nonneg_left i1.le h1'; linarith
    · rcases h0.eq_or_lt with h | h
      · rw [← h]; linarith
      · have := mul_lt_mul_of_pos_left j2 h; have := mul_le_mul_of_nonneg_left i2.le h1'; linarith
    · rw [hg, e1, f1]; simp only [lineMap_apply_module']; module
    · rw [hg, e2, f2]; simp only [lineMap_apply_module']; module
  have D : ∀ θ, ∀ (e : Others N a b) i, Disjoint (segment ℝ e.1.1 e.1.2)
      (segment ℝ (g θ (s i)) (g θ (t i))) := fun θ e i => by
    rw [Set.disjoint_left]
    intro x hx hx'
    rw [← image_segment (𝕜 := ℝ) (g θ)] at hx'
    obtain ⟨y, hy, rfl⟩ := hx'
    exact Set.disjoint_left.1 hd (hB (hh i y hy) (hk i y hy) (by linarith [θ.2.2]) θ.2.1 (by ring))
      (mem_iUnion.2 ⟨e, hx⟩)
  refine EdgeSystem.deltaEquiv_of_straight
    (fun θ => IsTangle.insS (fun e : Others N a b => e.1.1) a (fun i => g θ (s i)) (g θ q))
    (fun θ => IsTangle.insT (fun e : Others N a b => e.1.2) b (fun i => g θ (t i)) (g θ p))
    ?_ ?_ (fun θ => (T θ).edgeSystem_ins (hostSystem hab) (P θ) (D θ)) ?_ ?_
  · rintro (j | i | o)
    · exact straight_const _
    · exact cg _
    · cases o
      · exact cg _
      · exact straight_const _
  · rintro (j | i | o)
    · exact straight_const _
    · exact cg _
    · cases o
      · exact straight_const _
      · exact cg _
  · rw [eK, IsTangle.edgeSet_ins, insEdges, ← edgeSet_others N a b]; simp only [g0]
  · rw [eK', IsTangle.edgeSet_ins, insEdges, ← edgeSet_others N a b]; simp only [g1]

/-- **The arc and the edge determine the link.** -/
theorem Carries.unique (hE : finrank ℝ E = 3) {s t : Fin n → E} {p q : E}
    (hT : IsTangle s t p q) {M M' : PolygonalLink ℝ E} {z : E} (hab : (a, b) ∈ N.dedges)
    (hz : z ∈ openSegment ℝ a b) (H : Carries M (.affine s t p q) N.dedges a b z)
    (H' : Carries M' (.affine s t p q) N.dedges a b z) : DeltaEquiv M M' := by
  obtain ⟨δ, hδ, hd⟩ := exists_ball_point (isClosed_othersCarrier N a b)
    (not_mem_othersCarrier hab hz)
  have hba : b - a ≠ 0 := sub_ne_zero.2 (dedges_ne hab).symm
  -- the data of one small arc
  have data : ∀ {M : PolygonalLink ℝ E}, Carries M (.affine s t p q) N.dedges a b z →
      ∃ (g : E →ᵃ[ℝ] E) (K : PolygonalLink ℝ E), 0 < LinearMap.det g.linear ∧
        Placed a b (g p) (g q) ∧ (∀ i, ∀ x ∈ segment ℝ (s i) (t i), g x ∈ ball z δ) ∧
        g p ∈ ball z δ ∧ DeltaEquiv M K ∧
        K.dedges = insEdges N.dedges a b (fun i => g (s i)) (fun i => g (t i)) (g p) (g q) := by
    intro M H
    obtain ⟨m, s', t', p', q', K, hT', hP, hb, hK, eK, g, hg, rfl, rfl, e⟩ := H δ hδ
    refine ⟨g, K, hg, hP, fun i x hx => ?_, hT'.start_ball hb, hK, by rw [eK, insEdges, e]; rfl⟩
    have hi : (g (s i), g (t i)) ∈ edgeSet s' t' := e ▸ ⟨i, rfl⟩
    obtain ⟨j, hj⟩ := hi
    refine hb j ?_
    rw [show s' j = g (s i) from congrArg Prod.fst hj,
      show t' j = g (t i) from congrArg Prod.snd hj, ← image_segment (𝕜 := ℝ) g]
    exact ⟨x, hx, rfl⟩
  obtain ⟨g, K, dg, hP, hgB, hgp, hK, eK⟩ := data H
  obtain ⟨g', K', dg', hP', hgB', -, hK', eK'⟩ := data H'
  refine Relation.EqvGen.trans _ _ _ hK (Relation.EqvGen.trans _ _ _ ?_
    (Relation.EqvGen.symm _ _ hK'))
  -- `g' = g ∘ Z` on linear parts
  let e := LinearMap.equivOfDetNeZero g.linear dg.ne'
  have he : ∀ x, g.linear (e.symm x) = x := fun x => e.apply_symm_apply x
  let Z : E →ₗ[ℝ] E := e.symm.toLinearMap ∘ₗ g'.linear
  have hZ : g.linear ∘ₗ Z = g'.linear := LinearMap.ext fun x => he _
  have dZ : 0 < LinearMap.det Z := by
    rw [← hZ, LinearMap.det_comp] at dg'
    exact (mul_pos_iff_of_pos_left dg).1 dg'
  have hv : q - p ≠ 0 := sub_ne_zero.2 hT.ne.symm
  obtain ⟨α, β, i0, i1, i2, e1, e2⟩ := id hP
  obtain ⟨α', β', j0, j1, j2, f1, f2⟩ := id hP'
  have gv : g.linear (q - p) = (β - α) • (b - a) := by
    have := g.linearMap_vsub q p
    rw [vsub_eq_sub, vsub_eq_sub] at this
    rw [this, e1, e2]; simp only [lineMap_apply_module']; module
  have gv' : g'.linear (q - p) = (β' - α') • (b - a) := by
    have := g'.linearMap_vsub q p
    rw [vsub_eq_sub, vsub_eq_sub] at this
    rw [this, f1, f2]; simp only [lineMap_apply_module']; module
  have hβ : 0 < β - α := by linarith
  have ginj : Function.Injective g.linear := injective_of_det_pos dg
  have Zv : Z (q - p) = ((β' - α') / (β - α)) • (q - p) := by
    apply ginj
    have : g.linear (Z (q - p)) = g'.linear (q - p) := LinearMap.congr_fun hZ _
    rw [this, map_smul, gv, gv', smul_smul, div_mul_cancel₀ _ hβ.ne']
  obtain ⟨X, Xv, hX⟩ := exists_quarter_turn hE hv (div_pos (by linarith) hβ) Zv dZ
  -- the turned arc, shrunk into the ball
  let L : E →ₗ[ℝ] E := g.linear ∘ₗ X
  obtain ⟨C, hC, hsub⟩ : ∃ C : ℝ, 0 < C ∧ ∀ i, ∀ x ∈ segment ℝ (s i) (t i), ‖L (x - p)‖ < C := by
    refine ⟨1 + ∑ i, (‖L (s i - p)‖ + ‖L (t i - p)‖), by positivity, ?_⟩
    rintro i _ ⟨u, w, hu, hw, huw, rfl⟩
    have h1 : L (u • s i + w • t i - p) = u • L (s i - p) + w • L (t i - p) := by
      rw [← map_smul, ← map_smul, ← map_add]; congr 1
      obtain rfl : u = 1 - w := by linarith
      module
    have h2 : ‖L (s i - p)‖ + ‖L (t i - p)‖ ≤ ∑ i, (‖L (s i - p)‖ + ‖L (t i - p)‖) :=
      Finset.single_le_sum (f := fun i => ‖L (s i - p)‖ + ‖L (t i - p)‖)
        (fun i _ => by positivity) (Finset.mem_univ i)
    have h3 : u * ‖L (s i - p)‖ ≤ ‖L (s i - p)‖ :=
      mul_le_of_le_one_left (norm_nonneg _) (by linarith)
    have h4 : w * ‖L (t i - p)‖ ≤ ‖L (t i - p)‖ :=
      mul_le_of_le_one_left (norm_nonneg _) (by linarith)
    rw [h1]
    refine (norm_add_le _ _).trans_lt ?_
    rw [norm_smul, norm_smul, Real.norm_of_nonneg hu, Real.norm_of_nonneg hw]
    linarith
  have hρ : 0 < δ - dist (g p) z := sub_pos.2 hgp
  set κ : ℝ := min 1 ((δ - dist (g p) z) / C)
  have hκ : 0 < κ := lt_min one_pos (div_pos hρ hC)
  have hκ1 : κ ≤ 1 := min_le_left _ _
  have hκC : κ * C ≤ δ - dist (g p) z := (le_div_iff₀ hC).1 (min_le_right _ _)
  let m : E →ᵃ[ℝ] E := (κ • L).toAffineMap + AffineMap.const ℝ E (g p - (κ • L) p)
  have hm : ∀ x, m x = g p + κ • L (x - p) := fun x => by
    show κ • L x + (g p - κ • L p) = _
    rw [map_sub]; module
  have mlin : m.linear = κ • L := by simp [m]
  have mp : m p = g p := by rw [hm]; simp
  have mq : m q = lineMap a b (α + κ * (β - α)) := by
    rw [hm, show L (q - p) = g.linear (X (q - p)) from rfl, Xv, gv, e1]
    simp only [lineMap_apply_module']; module
  have hPm : Placed a b (m p) (m q) :=
    ⟨α, α + κ * (β - α), i0, by nlinarith, by nlinarith, by rw [mp, e1], mq⟩
  have hmB : ∀ i, ∀ x ∈ segment ℝ (s i) (t i), m x ∈ ball z δ := fun i x hx => by
    have h1 : ‖L (x - p)‖ < C := hsub i x hx
    have h2 : ‖κ • L (x - p)‖ < δ - dist (g p) z := by
      rw [norm_smul, Real.norm_eq_abs, abs_of_pos hκ]
      exact (mul_lt_mul_of_pos_left h1 hκ).trans_le hκC
    rw [mem_ball, hm]
    calc dist (g p + κ • L (x - p)) z ≤ dist (g p + κ • L (x - p)) (g p) + dist (g p) z :=
          dist_triangle _ _ _
      _ < δ := by rw [dist_eq_norm, add_sub_cancel_left]; linarith
  have inj1 : ∀ θ ∈ Icc (0 : ℝ) 1, Function.Injective ((1 - θ) • g + θ • m : E →ᵃ[ℝ] E) := by
    intro θ hθ
    rw [← AffineMap.linear_injective_iff]
    have : ((1 - θ) • g + θ • m : E →ᵃ[ℝ] E).linear =
        g.linear ∘ₗ ((1 - θ) • LinearMap.id + θ • κ • X) := by
      ext x
      simp [mlin, L]
    rw [this]
    exact ginj.comp (hX κ hκ θ hθ).1
  have inj2 : ∀ θ ∈ Icc (0 : ℝ) 1, Function.Injective ((1 - θ) • m + θ • g' : E →ᵃ[ℝ] E) := by
    intro θ hθ
    rw [← AffineMap.linear_injective_iff]
    have : ((1 - θ) • m + θ • g' : E →ᵃ[ℝ] E).linear =
        g.linear ∘ₗ ((1 - θ) • κ • X + θ • Z) := by
      ext x
      simp [mlin, L, ← hZ]
    rw [this]
    exact ginj.comp (hX κ hκ θ hθ).2
  have minj : Function.Injective m := by
    have := inj1 1 ⟨zero_le_one, le_rfl⟩
    simpa using this
  obtain ⟨Km, eKm⟩ := exists_ins hab (hT.map m minj (plane_of_injective minj)) hPm fun i => by
    refine hd.mono_left ?_
    rw [← image_segment (𝕜 := ℝ) m]
    rintro _ ⟨x, hx, rfl⟩
    exact hmB i x hx
  exact Relation.EqvGen.trans _ _ _
    (deltaEquiv_of_segment hab hT (convex_ball z δ) hd inj1 hgB hmB hP hPm eK eKm)
    (deltaEquiv_of_segment hab hT (convex_ball z δ) hd inj2 hmB hgB' hPm hP' eKm eK')

end affine

end QOU.MathlibExt.PL
