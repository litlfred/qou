/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.Cylinder
import BraidKnotOctonion.Topology.PL.ConnectedSum.Triangle

set_option autoImplicit false

/-!
# The prism over a flat disc is standard

* `isStandard_prism_triangle` : the prism over a triangle. It is the boundary of a convex body.
* `isStandard_prism_of_shell` : the prism over a disc that is built by adding ears and filling corners.

**Why.** Each step joins a triangle to the disc along an arc, and `isStandard_prism_union` joins the prisms.
-/

namespace QOU.MathlibExt.PL

open Set Shelling

section gauge

variable {E : Type*} [AddCommGroup E] [Module ℝ E] {ι : Type} [Fintype ι]

/-- The boundary of a polyhedral body: all inequalities hold, and one is an equality. -/
lemma mem_gaugeSphere_iff {ψ : ι → E →ₗ[ℝ] ℝ} {r : ι → ℝ} (hr : ∀ i, 0 < r i) {y : E} :
    y ∈ gaugeSphere ψ r ↔ (∀ i, ψ i y ≤ r i) ∧ ∃ i, ψ i y = r i := by
  constructor
  · intro h
    have h : polyGauge ψ r y = 1 := h
    obtain ⟨i, hi⟩ := exists_eq_polyGauge (by rw [h]; exact one_pos)
    rw [h, div_eq_one_iff_eq (hr i).ne'] at hi
    exact ⟨(mem_polySet_iff hr).2 h.le, i, hi⟩
  · rintro ⟨h, i, hi⟩
    exact polyGauge_eq zero_le_one (fun k => (div_le_one (hr k)).2 (h k)) (i := i) (by rw [hi, div_self (hr i).ne'])

end gauge

variable {b : AffineBasis (Option (Option (Fin 2))) ℝ (Fin 3 → ℝ)} {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {e : Fin 3 → ℝ}

/-- Coordinates with respect to a triangle in the plane `φ = 0` and `e`. -/
lemma exists_triangle_coords (he : φ e = 1) {p q r : Fin 3 → ℝ} (hp : φ p = 0) (hq : φ q = 0) (hr : φ r = 0)
    (h : AffineIndependent ℝ ![p, q, r]) :
    ∃ U V : (Fin 3 → ℝ) →ₗ[ℝ] ℝ, U (q - p) = 1 ∧ U (r - p) = 0 ∧ U e = 0 ∧ V (q - p) = 0 ∧ V (r - p) = 1 ∧ V e = 0 ∧
      ∀ y, y = U y • (q - p) + V y • (r - p) + φ y • e := by
  have hli : ∀ u v : ℝ, u • (q - p) + v • (r - p) = 0 → u = 0 ∧ v = 0 := fun u v huv => by
    have := affineIndependent_iff.1 h Finset.univ ![-(u + v), u, v] (by rw [Fin.sum_univ_three]; simp) (by
      rw [Fin.sum_univ_three]
      simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      rw [← huv]; module)
    exact ⟨this 1 (Finset.mem_univ _), this 2 (Finset.mem_univ _)⟩
  have hl : LinearIndependent ℝ ![q - p, r - p, e] := by
    rw [Fintype.linearIndependent_iff]
    intro g hg
    rw [Fin.sum_univ_three] at hg
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons] at hg
    have h2 : g 2 = 0 := by
      have := congrArg φ hg
      simpa [hp, hq, hr, he] using this
    rw [h2, zero_smul, add_zero] at hg
    obtain ⟨h0, h1⟩ := hli _ _ hg
    intro i; fin_cases i <;> assumption
  let B := basisOfLinearIndependentOfCardEqFinrank hl (by simp)
  have hB : ∀ i, B i = ![q - p, r - p, e] i := fun i => by
    rw [coe_basisOfLinearIndependentOfCardEqFinrank]
  have c : ∀ i j, B.coord i (![q - p, r - p, e] j) = if j = i then 1 else 0 := fun i j => by
    rw [← hB, Module.Basis.coord_apply, Module.Basis.repr_self, Finsupp.single_apply]
  refine ⟨B.coord 0, B.coord 1, c 0 0, c 0 1, c 0 2, c 1 0, c 1 1, c 1 2, fun y => ?_⟩
  have hy := B.sum_repr y
  rw [Fin.sum_univ_three, hB, hB, hB] at hy
  have h3 : B.repr y 2 = φ y := by
    have := congrArg φ hy
    simpa [hp, hq, hr, he] using this
  rw [h3] at hy
  exact hy.symm

/-- **The prism over a triangle is standard.** -/
theorem isStandard_prism_triangle (he : φ e = 1) {p q r : Fin 3 → ℝ} (hp : φ p = 0) (hq : φ q = 0) (hr : φ r = 0)
    (h : AffineIndependent ℝ ![p, q, r]) :
    IsStandard b (convexHull ℝ {p, q, r} ∪ top e (convexHull ℝ {p, q, r}) ∪
      cyl φ e (segment ℝ p q ∪ (segment ℝ q r ∪ segment ℝ r p))) := by
  obtain ⟨U, V, u1, u2, u3, v1, v2, v3, huv⟩ := exists_triangle_coords he hp hq hr h
  -- the triangle and its sides in coordinates
  have hx : ∀ x, x = p + U (x - p) • (q - p) + V (x - p) • (r - p) + φ x • e := fun x => by
    have := huv (x - p)
    rw [map_sub φ, hp, sub_zero] at this
    calc x = p + (x - p) := by abel
      _ = _ := by nth_rewrite 1 [this]; module
  have ev : ∀ s t : ℝ, U (p + s • (q - p) + t • (r - p) - p) = s ∧ V (p + s • (q - p) + t • (r - p) - p) = t ∧
      φ (p + s • (q - p) + t • (r - p)) = 0 := fun s t => by
    have : p + s • (q - p) + t • (r - p) - p = s • (q - p) + t • (r - p) := by module
    rw [this]
    refine ⟨by rw [map_add, map_smul, map_smul, u1, u2]; simp, by rw [map_add, map_smul, map_smul, v1, v2]; simp, ?_⟩
    simp [hp, hq, hr]
  have T0 : ∀ x, x ∈ convexHull ℝ {p, q, r} ↔ 0 ≤ U (x - p) ∧ 0 ≤ V (x - p) ∧ U (x - p) + V (x - p) ≤ 1 ∧ φ x = 0 := by
    intro x
    rw [mem_triangle]
    constructor
    · rintro ⟨s, t, hs, ht, hst, rfl⟩
      obtain ⟨h1, h2, h3⟩ := ev s t
      rw [h1, h2]; exact ⟨hs, ht, hst, h3⟩
    · rintro ⟨h1, h2, h3, h4⟩
      refine ⟨_, _, h1, h2, h3, ?_⟩
      have := hx x
      rwa [h4, zero_smul, add_zero] at this
  have S : ∀ (s t s' t' : ℝ) x, x ∈ segment ℝ (p + s • (q - p) + t • (r - p)) (p + s' • (q - p) + t' • (r - p)) ↔
      ∃ k : ℝ, 0 ≤ k ∧ k ≤ 1 ∧ U (x - p) = s + k * (s' - s) ∧ V (x - p) = t + k * (t' - t) ∧ φ x = 0 := by
    intro s t s' t' x
    rw [segment_eq_image']
    have e1 : ∀ k : ℝ, p + s • (q - p) + t • (r - p) + k • ((p + s' • (q - p) + t' • (r - p)) - (p + s • (q - p) + t • (r - p)))
        = p + (s + k * (s' - s)) • (q - p) + (t + k * (t' - t)) • (r - p) := fun k => by module
    constructor
    · rintro ⟨k, hk, rfl⟩
      dsimp only
      rw [e1]
      exact ⟨k, hk.1, hk.2, ev _ _⟩
    · rintro ⟨k, h0, h1, h2, h3, h4⟩
      refine ⟨k, ⟨h0, h1⟩, ?_⟩
      dsimp only
      rw [e1, ← h2, ← h3]
      have := hx x
      rw [h4, zero_smul, add_zero] at this
      exact this.symm
  have ep : p = p + (0 : ℝ) • (q - p) + (0 : ℝ) • (r - p) := by module
  have eq : q = p + (1 : ℝ) • (q - p) + (0 : ℝ) • (r - p) := by module
  have er : r = p + (0 : ℝ) • (q - p) + (1 : ℝ) • (r - p) := by module
  have S1 : ∀ x, x ∈ segment ℝ p q ↔ 0 ≤ U (x - p) ∧ U (x - p) ≤ 1 ∧ V (x - p) = 0 ∧ φ x = 0 := fun x => by
    have := S 0 0 1 0 x
    rw [← ep, ← eq] at this
    rw [this]
    exact ⟨fun ⟨k, h0, h1, h2, h3, h4⟩ => ⟨by linarith, by linarith, by linarith, h4⟩,
      fun ⟨h0, h1, h2, h3⟩ => ⟨_, h0, h1, by ring, by linarith, h3⟩⟩
  have S2 : ∀ x, x ∈ segment ℝ q r ↔ 0 ≤ U (x - p) ∧ 0 ≤ V (x - p) ∧ U (x - p) + V (x - p) = 1 ∧ φ x = 0 := fun x => by
    have := S 1 0 0 1 x
    rw [← eq, ← er] at this
    rw [this]
    exact ⟨fun ⟨k, h0, h1, h2, h3, h4⟩ => ⟨by linarith, by linarith, by linarith, h4⟩,
      fun ⟨h0, h1, h2, h3⟩ => ⟨_, h1, by linarith, by linarith, by ring, h3⟩⟩
  have S3 : ∀ x, x ∈ segment ℝ r p ↔ 0 ≤ V (x - p) ∧ V (x - p) ≤ 1 ∧ U (x - p) = 0 ∧ φ x = 0 := fun x => by
    have := S 0 1 0 0 x
    rw [← ep, ← er] at this
    rw [this]
    exact ⟨fun ⟨k, h0, h1, h2, h3, h4⟩ => ⟨by linarith, by linarith, by linarith, h4⟩,
      fun ⟨h0, h1, h2, h3⟩ => ⟨1 - V (x - p), by linarith, by linarith, by linarith, by ring, h3⟩⟩
  -- the arcs
  have hinj := h.injective
  have hpq : p ≠ q := fun h0 => absurd (hinj (a₁ := 0) (a₂ := 1) h0) (by decide)
  have hqr : q ≠ r := fun h0 => absurd (hinj (a₁ := 1) (a₂ := 2) h0) (by decide)
  have hpr : p ≠ r := fun h0 => absurd (hinj (a₁ := 0) (a₂ := 2) h0) (by decide)
  have hP : ∀ x ∈ convexHull ℝ {p, q, r}, φ x = 0 := fun x hx => ((T0 x).1 hx).2.2.2
  have hm := isBallPair_segment (𝕜 := ℝ) hpq
  have hpt : ∀ x, U (x - p) = 0 → V (x - p) = 0 → φ x = 0 → x = p := fun x h1 h2 h3 => by
    rw [hx x, h1, h2, h3]; module
  have hqt : ∀ x, U (x - p) = 1 → V (x - p) = 0 → φ x = 0 → x = q := fun x h1 h2 h3 => by
    rw [hx x, h1, h2, h3]; module
  have hrt : ∀ x, U (x - p) = 0 → V (x - p) = 1 → φ x = 0 → x = r := fun x h1 h2 h3 => by
    rw [hx x, h1, h2, h3]; module
  have hl : IsBallPair ℝ 1 (segment ℝ q r ∪ segment ℝ r p) {p, q} := by
    have g1 := isBallPair_segment (𝕜 := ℝ) hqr
    have g2 := isBallPair_segment (𝕜 := ℝ) hpr.symm
    rw [pair_comm] at g1
    have := IsBallPair.glue (A := {r}) (A' := {q}) (B' := {p}) g1 g2 (isBallPair_point _) (isBallPair_point _)
      (isBallPair_point _) (by rintro x ⟨rfl, h0⟩; exact absurd h0 hqr.symm) (by rintro x ⟨rfl, h0⟩; exact absurd h0 hpr.symm)
      (by
        rintro x ⟨h1, h2⟩
        obtain ⟨h3, h4, h5, h6⟩ := (S2 x).1 h1
        obtain ⟨h7, h8, h9, h10⟩ := (S3 x).1 h2
        exact hrt x h9 (by linarith) h6)
    rwa [singleton_union, pair_comm] at this
  have hlm : (segment ℝ q r ∪ segment ℝ r p) ∩ segment ℝ p q ⊆ {p, q} := by
    rintro x ⟨h1 | h1, h2⟩ <;> obtain ⟨h7, h8, h9, h10⟩ := (S1 x).1 h2
    · obtain ⟨h3, h4, h5, h6⟩ := (S2 x).1 h1
      exact Or.inr (hqt x (by linarith) h9 h6)
    · obtain ⟨h3, h4, h5, h6⟩ := (S3 x).1 h1
      exact Or.inl (hpt x h5 h9 h6)
  have hball := isBallPair_triangle h
  rw [union_comm] at hball
  have hm0 : ∀ x ∈ segment ℝ p q, φ x = 0 := fun x hx => ((S1 x).1 hx).2.2.2
  have c1 := isBallPair_cap he hP hball hl hm hpq hlm
  have c2 := isBallPair_cyl he hm0 hm
  -- the body
  let ψ : Fin 5 → (Fin 3 → ℝ) →ₗ[ℝ] ℝ := ![-U, -V, U + V, φ, -φ]
  let ρ : Fin 5 → ℝ := ![1 / 3, 1 / 3, 1 / 3, 1 / 2, 1 / 2]
  have hρ : ∀ i, 0 < ρ i := fun i => by fin_cases i <;> norm_num [ρ]
  have hψ : BoundedBody ψ := fun y hy => by
    have h0 : -(U y) ≤ 0 := hy 0
    have h1 : -(V y) ≤ 0 := hy 1
    have h2 : U y + V y ≤ 0 := hy 2
    have h3 : φ y ≤ 0 := hy 3
    have h4 : -(φ y) ≤ 0 := hy 4
    rw [huv y, show U y = 0 by linarith, show V y = 0 by linarith, show φ y = 0 by linarith]
    simp
  let z : Fin 3 → ℝ := p + (1 / 3 : ℝ) • (q - p) + (1 / 3 : ℝ) • (r - p) + (1 / 2 : ℝ) • e
  have hz : ∀ x, x - z = (x - p) - ((1 / 3 : ℝ) • (q - p) + (1 / 3 : ℝ) • (r - p) + (1 / 2 : ℝ) • e) := fun x => by
    simp only [z]; module
  have zU : ∀ x, U (x - z) = U (x - p) - 1 / 3 := fun x => by
    rw [hz, map_sub, map_add, map_add, map_smul, map_smul, map_smul, u1, u2, u3]; simp
  have zV : ∀ x, V (x - z) = V (x - p) - 1 / 3 := fun x => by
    rw [hz, map_sub, map_add, map_add, map_smul, map_smul, map_smul, v1, v2, v3]; simp
  have zφ : ∀ x, φ (x - z) = φ x - 1 / 2 := fun x => by
    rw [hz, map_sub, map_add, map_add, map_smul, map_smul, map_smul, he, map_sub, map_sub, map_sub, hp, hq, hr]; simp
  have body : ∀ x, x - z ∈ gaugeSphere ψ ρ ↔ (0 ≤ U (x - p) ∧ 0 ≤ V (x - p) ∧ U (x - p) + V (x - p) ≤ 1 ∧ 0 ≤ φ x ∧ φ x ≤ 1) ∧
      (U (x - p) = 0 ∨ V (x - p) = 0 ∨ U (x - p) + V (x - p) = 1 ∨ φ x = 1 ∨ φ x = 0) := fun x => by
    rw [mem_gaugeSphere_iff hρ]
    simp only [Fin.forall_fin_succ, Fin.exists_fin_succ, ψ, ρ, Matrix.cons_val_zero, Matrix.cons_val_succ,
      LinearMap.neg_apply, LinearMap.add_apply, zU, zV, zφ, IsEmpty.forall_iff, IsEmpty.exists_iff, and_true, or_false]
    constructor
    · rintro ⟨⟨h0, h1, h2, h3, h4⟩, h5⟩
      refine ⟨⟨by linarith, by linarith, by linarith, by linarith, by linarith⟩, ?_⟩
      rcases h5 with h5 | h5 | h5 | h5 | h5
      · left; linarith
      · right; left; linarith
      · right; right; left; linarith
      · right; right; right; left; linarith
      · right; right; right; right; linarith
    · rintro ⟨⟨h0, h1, h2, h3, h4⟩, h5⟩
      refine ⟨⟨by linarith, by linarith, by linarith, by linarith, by linarith⟩, ?_⟩
      rcases h5 with h5 | h5 | h5 | h5 | h5
      · left; linarith
      · right; left; linarith
      · right; right; left; linarith
      · right; right; right; left; linarith
      · right; right; right; right; linarith
  -- the prism in coordinates
  have pU : ∀ x, U (flatProj φ e x - p) = U (x - p) := fun x => by
    rw [flatProj_apply, show x - φ x • e - p = (x - p) - φ x • e by abel, map_sub, map_smul, u3, smul_zero, sub_zero]
  have pV : ∀ x, V (flatProj φ e x - p) = V (x - p) := fun x => by
    rw [flatProj_apply, show x - φ x • e - p = (x - p) - φ x • e by abel, map_sub, map_smul, v3, smul_zero, sub_zero]
  have pφ : ∀ x, φ (flatProj φ e x) = 0 := fun x => by rw [flatProj_apply, map_sub, map_smul, he]; simp
  have tU : ∀ x, U (x - e - p) = U (x - p) := fun x => by rw [show x - e - p = (x - p) - e by abel, map_sub, u3, sub_zero]
  have tV : ∀ x, V (x - e - p) = V (x - p) := fun x => by rw [show x - e - p = (x - p) - e by abel, map_sub, v3, sub_zero]
  have tφ : ∀ x, φ (x - e) = φ x - 1 := fun x => by rw [map_sub, he]
  have hS : ∀ x, x ∈ convexHull ℝ {p, q, r} ∪ top e (convexHull ℝ {p, q, r}) ∪ cyl φ e (segment ℝ q r ∪ segment ℝ r p) ∪
      cyl φ e (segment ℝ p q) ↔ x - z ∈ gaugeSphere ψ ρ := fun x => by
    rw [body]
    simp only [mem_union, top, cyl, mem_setOf_eq, T0, S1, S2, S3, pU, pV, pφ, tU, tV, tφ]
    constructor
    · rintro (((⟨h1, h2, h3, h4⟩ | ⟨h1, h2, h3, h4⟩) | ⟨⟨h1, h2, h3, h4⟩ | ⟨h1, h2, h3, h4⟩, h5, h6⟩) |
        ⟨⟨h1, h2, h3, h4⟩, h5, h6⟩)
      · exact ⟨⟨h1, h2, h3, by linarith, by linarith⟩, by tauto⟩
      · exact ⟨⟨h1, h2, h3, by linarith, by linarith⟩, Or.inr (Or.inr (Or.inr (Or.inl (by linarith))))⟩
      · exact ⟨⟨h1, h2, h3.le, h5, h6⟩, by tauto⟩
      · exact ⟨⟨h3.ge, h1, by linarith, h5, h6⟩, by tauto⟩
      · exact ⟨⟨h1, h3.ge, by linarith, h5, h6⟩, by tauto⟩
    · rintro ⟨⟨h1, h2, h3, h5, h6⟩, h | h | h | h | h⟩
      · exact Or.inl (Or.inr ⟨Or.inr ⟨h2, by linarith, h, trivial⟩, h5, h6⟩)
      · exact Or.inr ⟨⟨h1, by linarith, h, trivial⟩, h5, h6⟩
      · exact Or.inl (Or.inr ⟨Or.inl ⟨h1, h2, h, trivial⟩, h5, h6⟩)
      · exact Or.inl (Or.inl (Or.inr ⟨h1, h2, h3, by linarith⟩))
      · exact Or.inl (Or.inl (Or.inl ⟨h1, h2, h3, h⟩))
  have key := isStandard_of_body (b := b) hρ hψ c1 c2 (by
    rintro x ⟨(hx | hx) | hx, hx'⟩
    · have := hx'.1
      rw [flatProj_of_zero (hP x hx)] at this
      exact Or.inl (Or.inl this)
    · have := hx'.1
      rw [flatProj_of_one (top_level he hP hx)] at this
      exact Or.inl (Or.inr this)
    · exact Or.inr ⟨hlm ⟨hx.1, hx'.1⟩, hx.2⟩) hS
  convert key using 1
  rw [cyl_union (A := segment ℝ p q)]
  ext x; simp only [mem_union]; tauto

/-- **The prism over a flat shellable disc is standard.** -/
theorem isStandard_prism_of_shell (he : φ e = 1) {T : Type} [DecidableEq T] {tri : T → Fin 3 → Fin 3 → ℝ}
    (h : IsTriangulated ℝ tri) (h0 : ∀ t k, φ (tri t k) = 0) {X : Finset T} (hX : Shell tri X) :
    IsStandard b (area ℝ tri X ∪ top e (area ℝ tri X) ∪ cyl φ e (edgeUnion ℝ (bd tri X))) := by
  have flat : ∀ t, ∀ x ∈ convexHull ℝ (range (tri t)), φ x = 0 := fun t x hx => by
    have : convexHull ℝ (range (tri t)) ⊆ {x | φ x = 0} := convexHull_min (by rintro _ ⟨k, rfl⟩; exact h0 t k)
      (convex_hyperplane φ.isLinear 0)
    exact this hx
  have flatX : ∀ X : Finset T, ∀ x ∈ area ℝ tri X, φ x = 0 := fun X x hx => by
    obtain ⟨t, -, hx⟩ := mem_iUnion₂.1 hx
    exact flat t x hx
  have one : ∀ {t a b' c}, Is tri t a b' c → IsStandard b (convexHull ℝ (range (tri t)) ∪ top e (convexHull ℝ (range (tri t))) ∪
      cyl φ e (segment ℝ a b' ∪ (segment ℝ b' c ∪ segment ℝ c a))) := fun {t a b' c} ht => by
    rw [ht.range_eq]
    obtain ⟨k, h1, h2, h3⟩ := id ht
    exact isStandard_prism_triangle he (h1 ▸ h0 t _) (h2 ▸ h0 t _) (h3 ▸ h0 t _) (h.indep_of_is ht)
  have join : ∀ {X : Finset T} {t a b' c}, Shell tri X → Is tri t a b' c → Joins ℝ (area ℝ tri X) (convexHull ℝ (range (tri t)))
      (edgeUnion ℝ (bd tri X)) (segment ℝ a b' ∪ (segment ℝ b' c ∪ segment ℝ c a)) (edgeUnion ℝ (bd tri (insert t X))) →
      IsStandard b (area ℝ tri X ∪ top e (area ℝ tri X) ∪ cyl φ e (edgeUnion ℝ (bd tri X))) →
      IsStandard b (area ℝ tri (insert t X) ∪ top e (area ℝ tri (insert t X)) ∪
        cyl φ e (edgeUnion ℝ (bd tri (insert t X)))) := by
    intro X t a b' c hX ht hj ih
    obtain ⟨m, l, n, x, y, hxy, e1, e2, e3, hm, hl, hn, h1, h2, h3⟩ := hj
    have p1 := (isBallPair_of_shell h hX).2
    have p2 := h.ball ht
    have i2 := one ht
    rw [e1, union_comm] at p1 ih
    rw [e2, union_comm] at p2
    rw [e2] at i2
    rw [area_insert, e3]
    have ih' : IsStandard b (area ℝ tri X ∪ top e (area ℝ tri X) ∪ cyl φ e (l ∪ m)) := by
      rw [union_comm l m, union_comm]; exact ih
    refine isStandard_prism_union he (flatX X) (flat t) p1 p2 hl hm hn hxy (by rwa [inter_comm]) (by rwa [inter_comm]) ?_ h3
      ih' (by rwa [union_comm n m])
    rintro z ⟨hz, hz'⟩
    exact h1 ⟨h3 ⟨p1.subset (Or.inl hz), p2.subset (Or.inl hz')⟩, hz⟩
  induction hX with
  | one t =>
    obtain ⟨a, b', c, ht⟩ : ∃ a b' c, Is tri t a b' c := ⟨_, _, _, 0, rfl, rfl, rfl⟩
    have e1 : area ℝ tri {t} = convexHull ℝ (range (tri t)) := by simp [area]
    rw [e1, edgeUnion_one h ht]
    exact one ht
  | ear X t a b' c hX ht _ hba hc hbd ih =>
    exact join hX ht (disc_ear h (isBallPair_of_shell h hX).1 ht hba hc hbd).2 ih
  | fill X t a b' c hX ht htX hba hcb hbd ih =>
    exact join hX ht (disc_fill h (isBallPair_of_shell h hX).1 ht htX hba hcb hbd).2 ih

end QOU.MathlibExt.PL
