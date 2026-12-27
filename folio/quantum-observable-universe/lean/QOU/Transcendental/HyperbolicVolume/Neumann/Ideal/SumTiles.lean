import QOU.Core.GluingFlags
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.SumIdealFlags
import MathlibExt.FlagLinkSum

/-!
# The sum over the flags of an ideal triangulation

For an ideal triangulation the points near the ideal vertices can be chosen so that the sum of the cochains over the flags vanishes.

Archimedean step: T3 VertexSystem.sum_cochain
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set
open QOU.Core.IdealGluingCombinatorics QOU.Core.GluingFlags
open QOU.Core.CornerSimplex QOU.Core.StraightPoint ExtendedBloch MathlibExt.FlagCycle
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

attribute [local instance] mobiusAction

variable {n : ℕ} {G : Gluing n} {Γ : Subgroup SL2C} {S : TurnSection Γ} {F : S.TubeFrame} {X : Type} [MulAction Γ X]

/-- **The vertices, edges and faces** of the tetrahedra of a gluing, developed with a group. The vertices form a set `V` with an action, with
representatives `b j` of the orbits. The elements `g` and `g'` belong to the edges and to the faces. -/
structure VertexSystem (h : G.WellFormed) (Γ : Subgroup SL2C) (V J : Type) [MulAction Γ V] where
  /-- The representatives. -/
  b : J → V
  /-- The orbit of a vertex. -/
  o : V → J
  /-- The element that moves the representative to a vertex. -/
  t : V → Γ
  o_smul : ∀ (g : Γ) c, o (g • c) = o c
  t_smul : ∀ c, t c • b (o c) = c
  /-- The vertices of the tetrahedra. -/
  v : Fin n → Fin 4 → V
  /-- The elements at the faces. -/
  γ : Fin n → Fin 4 → Γ
  v_cross : ∀ i k a, a ≠ k → v (G.partner i k).1 (G.perm i k a) = γ i k • v i a
  /-- The elements of the edges. -/
  g : TetFlag n → Γ
  g_zero : ∀ x, g (step h 0 x) = g x
  g_two : ∀ x, g (step h 2 x) = g x
  g_three : ∀ x, g (step h 3 x) = γ x.1 (x.2 3) * g x
  /-- The elements of the faces. -/
  g' : TetFlag n → Γ
  g'_zero : ∀ x, g' (step h 0 x) = g' x
  g'_one : ∀ x, g' (step h 1 x) = g' x
  g'_three : ∀ x, g' (step h 3 x) = γ x.1 (x.2 3) * g' x

/-- **The logarithm of the linear form at a point** changes by `m γ` under the stabilizer. -/
theorem IdealPoint.val_smul [Countable Γ] {D : Set (Fin 3 → ℝ)} (hD : IsFundamentalDomain Γ D hypVolume) {Q : Labelling F X} (P : IdealPoint Q) {γ : Γ} (hγ : smulB (Q.ψ γ) (some P.T.z) = some P.T.z) {a : X}
    (ha : coordPt (Q.e a) ∉ S.link) : P.val (γ • a) = P.val a - P.m γ := by
  have hpos : coordPt (Q.e a) = Q.L'.pos a := by rw [Q.pair.pos_eq, Q.pos]
  have hq := (Q.point a).2 (by rw [← Q.pos]; exact ha)
  have hN : Q.L'.pos a ∈ Q.L'.N a := by
    rw [hq.nbhd]
    refine (pointLog_props (exists_sheet_of_lift (S.isOpen_compl_link hD) S.lift) hq.mem fun h0 => ?_).2.1
    have := hq.good
    unfold GoodForm at this
    rw [show Q.L'.x a 0 * S.s (Q.L'.pos a) 0 1 + Q.L'.x a 1 * S.s (Q.L'.pos a) 1 1 = 0 from h0, norm_zero] at this
    exact absurd this (not_lt.2 (norm_nonneg _))
  have hl := (Q.pair.smul_l' γ a _ hN).2
  have e : coordPt (Q.e (γ • a)) = toSL2C (Q.ψ γ) • Q.L'.pos a := by
    rw [← hpos, Q.smul]
    exact ((mobiusSMul_of_mem (coordPt_mem _)).trans (poincareExt_smulH (Q.ψ γ) _)).symm
  unfold IdealPoint.val
  rw [(P.stab γ hγ).2.2 a, e, hl, hpos]
  ring

theorem VertexSystem.sum_cochain [Countable Γ] {D : Set (Fin 3 → ℝ)} (hD : IsFundamentalDomain Γ D hypVolume)
    (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) (Q : Labelling F X) (E : F.Form) {κ : (Fin 3 → ℝ) → ℂ}
    (hκ : ∀ p ∈ upperHalfSpace \ S.link, ∀ β, IsLift S.s p β → κ p = density β p - div E.W p)
    (hκ' : ∀ p ∈ F.T, ∀ β, IsLift F.b p β → κ p = density β p + div E.V p) (hc : Continuous (relDensity κ)) {B : ℝ} (hB : ∀ y, ‖relDensity κ y‖ ≤ B)
    (hi : ∀ (γ : Γ) y, relDensity κ (smulH (Q.ψ γ) y) = relDensity κ y) {J : Type} [Finite J] (P : J → IdealPoint Q)
    {V : Type} [MulAction Γ V] {pt : V → Option ℂ} (hpt : ∀ (γ : Γ) c, pt (γ • c) = smulB (Q.ψ γ) (pt c)) {h : G.WellFormed} (Y : VertexSystem h Γ V J)
    (hb : ∀ j, pt (Y.b j) = some (P j).T.z) {E₀ F₀ O₀ : X} (h1 : ∀ γ : Γ, γ • E₀ ≠ F₀) (h2 : ∀ γ : Γ, γ • E₀ ≠ O₀) (h3 : ∀ γ : Γ, γ • F₀ ≠ O₀) :
    ∑ x : TetFlag n, sgn x • (P (Y.o (Y.v x.1 (x.2 0)))).T.cochain κ ((Y.t (Y.v x.1 (x.2 0)))⁻¹ • ![Y.g x • E₀, Y.g' x • F₀, O₀]) = 0 := by
  have hcs : ∀ (g : Γ) y, coordPt (smulH (Q.ψ g) y) = g • coordPt y := fun g y => by
    refine ((mobiusSMul_of_mem (coordPt_mem y)).trans (poincareExt_smulH (Q.ψ g) y)).symm.trans ?_
    rw [Q.hψ]; rfl
  have h4 : ∀ j, 0 ≤ 4 * (P j).k ∧ 0 ≤ 4 * (P j).s := fun j => ⟨mul_nonneg (by norm_num) (P j).hk, mul_nonneg (by norm_num) (P j).hs⟩
  choose W hW using fun j => show ∃ a : X, coordPt (Q.e a) ∈ idealNbhd (P j).H (horoTube (4 * (P j).k) (4 * (P j).s)) by
    obtain ⟨-, ho, hcon⟩ := idealNbhd_space (h4 j).1 (h4 j).2 (P j).H
    obtain ⟨⟨p, hp⟩⟩ : Nonempty (idealNbhd (P j).H (horoTube (4 * (P j).k) (4 * (P j).s))) := inferInstance
    obtain ⟨y, rfl⟩ := exists_coordPt hp.1
    obtain ⟨a, ha⟩ := (Q.dense {y | coordPt y ∈ idealNbhd (P j).H (horoTube (4 * (P j).k) (4 * (P j).s))} (ho.preimage continuous_coordPt) ⟨y, hp⟩).nonempty
    exact ⟨a, ha⟩
  let vx : TetFlag n → V := fun x => Y.v x.1 (x.2 0)
  have v1 : ∀ x, vx (step h 1 x) = vx x := fun x => congrArg (Y.v x.1) (congrArg x.2 (show Equiv.swap (1 : Fin 4) 2 0 = 0 by decide))
  have v2 : ∀ x, vx (step h 2 x) = vx x := fun x => congrArg (Y.v x.1) (congrArg x.2 (show Equiv.swap (2 : Fin 4) 3 0 = 0 by decide))
  have v3 : ∀ x, vx (step h 3 x) = Y.γ x.1 (x.2 3) • vx x := fun x => Y.v_cross _ _ _ (x.2.injective.ne (by decide))
  -- the stabilizers
  have hfix : ∀ (δ : Γ) (c c' : V), δ • c = c' → ((Y.t c')⁻¹ * δ * Y.t c) • Y.b (Y.o c') = Y.b (Y.o c') := fun δ c c' e => by
    have : Y.o c' = Y.o c := by rw [← e, Y.o_smul]
    rw [mul_smul, mul_smul, this, Y.t_smul, e, inv_smul_eq_iff, ← this, Y.t_smul]
  have hst : ∀ i (g : Γ), g • Y.b i = Y.b i → smulB (Q.ψ g) (some (P i).T.z) = some (P i).T.z := fun i g hg => by rw [← hb, ← hpt, hg]
  -- the points near the vertices
  let w : (TetFlag n → Γ) → TetFlag n → X := fun g x => g x • Y.t ((g x)⁻¹ • vx x) • W (Y.o (vx x))
  let N : J → Set X := fun j => {a | coordPt (Q.e a) ∈ idealNbhd (P j).H (horoTube (4 * (P j).k) (4 * (P j).s))}
  have hN : ∀ j (g : Γ), g • Y.b j = Y.b j → ∀ a ∈ N j, g • a ∈ N j := fun j g hg a ha => by
    show coordPt (Q.e (g • a)) ∈ idealNbhd (P j).H (horoTube (4 * (P j).k) (4 * (P j).s))
    rw [Q.smul, hcs]
    exact (P j).small g (hst j g hg) _ ha
  have hwN : ∀ g x, (Y.t (vx x))⁻¹ • w g x ∈ N (Y.o (vx x)) := fun g x => by
    show (Y.t (vx x))⁻¹ • g x • Y.t ((g x)⁻¹ • vx x) • W (Y.o (vx x)) ∈ _
    rw [← mul_smul, ← mul_smul]
    exact hN _ _ (hfix _ _ _ (smul_inv_smul _ _)) _ (hW _)
  have hw3 : ∀ (g : TetFlag n → Γ), (∀ x, g (step h 3 x) = Y.γ x.1 (x.2 3) * g x) → ∀ x, w g (step h 3 x) = Y.γ x.1 (x.2 3) • w g x := fun g hg x => by
    simp only [w]
    rw [hg, v3, Y.o_smul, mul_inv_rev, mul_smul, mul_smul, inv_smul_smul]
  have hwc : ∀ (g : TetFlag n → Γ) x x', g x' = g x → vx x' = vx x → w g x' = w g x := fun g x x' e e' => by simp only [w]; rw [e, e']
  let p : TetFlag n → Fin 3 → X := fun x => ![Y.g x • E₀, Y.g' x • F₀, O₀]
  let q : TetFlag n → Fin 3 → X := fun x => ![w Y.g x, w Y.g' x, Y.t (vx x) • W (Y.o (vx x))]
  let hF : Flags Γ (sgn (n := n)) vx p q :=
    { r := step h
      invol := step_step h
      ne := step_ne h
      sign := sgn_step h
      vertex := fun x j => by
        fin_cases j
        exacts [congrArg (· • E₀) (Y.g_zero x), congrArg (· • F₀) (Y.g'_zero x), rfl]
      edge := fun x => ⟨v1 x, fun j hj => by
        fin_cases j
        exacts [absurd rfl hj, ⟨congrArg (· • F₀) (Y.g'_one x), hwc _ _ _ (Y.g'_one x) (v1 x)⟩, ⟨rfl, congrArg (fun c => Y.t c • W (Y.o c)) (v1 x)⟩]⟩
      face := fun x => ⟨v2 x, fun j hj => by
        fin_cases j
        exacts [⟨congrArg (· • E₀) (Y.g_two x), hwc _ _ _ (Y.g_two x) (v2 x)⟩, absurd rfl hj, ⟨rfl, congrArg (fun c => Y.t c • W (Y.o c)) (v2 x)⟩]⟩
      cross := fun x => ⟨Y.γ x.1 (x.2 3), v3 x, fun j hj => by
        fin_cases j
        exacts [⟨(congrArg (· • E₀) (Y.g_three x)).trans (mul_smul _ _ _), hw3 _ Y.g_three x⟩,
          ⟨(congrArg (· • F₀) (Y.g'_three x)).trans (mul_smul _ _ _), hw3 _ Y.g'_three x⟩, absurd rfl hj]⟩ }
  have key := sum_ideal_flags hD hfree Q E hκ hκ' hc hB hi P hpt hb Y.o_smul Y.t_smul hF (fun x => by
      have n1 : Y.g x • E₀ ≠ Y.g' x • F₀ := fun e => h1 ((Y.g' x)⁻¹ * Y.g x) (by rw [mul_smul, e, inv_smul_smul])
      intro a b hab
      fin_cases a <;> fin_cases b
      exacts [rfl, absurd hab n1, absurd hab (h2 _), absurd hab.symm n1, rfl, absurd hab (h3 _), absurd hab.symm (h2 _), absurd hab.symm (h3 _), rfl])
    sgn_eq (γ := fun x => Y.γ x.1 (x.2 3)) v3 (fun x j hj => by
      fin_cases j
      exacts [hw3 _ Y.g_three x, hw3 _ Y.g'_three x, absurd rfl hj]) (fun x i => by
      fin_cases i
      · exact hwN Y.g x
      · exact hwN Y.g' x
      · show (Y.t (vx x))⁻¹ • Y.t (vx x) • W (Y.o (vx x)) ∈ N _
        rw [inv_smul_smul]; exact hW _)
  refine key.trans ?_
  let M : TetFlag n → ℂ := fun x => (P (Y.o (vx x))).m ((Y.t (Y.γ x.1 (x.2 3) • vx x))⁻¹ * Y.γ x.1 (x.2 3) * Y.t (vx x))
  let A : (TetFlag n → Γ) → TetFlag n → ℂ := fun g x => (P (Y.o (vx x))).val ((Y.t (vx x))⁻¹ • w g x)
  have hA3 : ∀ (g : TetFlag n → Γ), (∀ x, g (step h 3 x) = Y.γ x.1 (x.2 3) * g x) → ∀ x, A g (step h 3 x) = A g x - M x := fun g hg x => by
    have o3 : Y.o (vx (step h 3 x)) = Y.o (vx x) := by rw [v3, Y.o_smul]
    simp only [A, M]
    rw [o3, v3, hw3 g hg]
    have e : (Y.t (Y.γ x.1 (x.2 3) • vx x))⁻¹ • Y.γ x.1 (x.2 3) • w g x =
        ((Y.t (Y.γ x.1 (x.2 3) • vx x))⁻¹ * Y.γ x.1 (x.2 3) * Y.t (vx x)) • (Y.t (vx x))⁻¹ • w g x := by
      rw [mul_smul, mul_smul, smul_inv_smul]
    rw [e]
    have hf := hfix (Y.γ x.1 (x.2 3)) (vx x) _ rfl
    rw [Y.o_smul] at hf
    refine (P _).val_smul hD (hst _ _ hf) fun hl => ?_
    exact (P _).avoid _ ((idealNbhd_margin (P _).hk (P _).hs (P _).H).1.choose_spec.2 _ _
      (by rw [dist_self]; exact (idealNbhd_margin (P _).hk (P _).hs (P _).H).1.choose_spec.1) (hwN g x)) (F.link_subset hl)
  have h0 := MathlibExt.FlagLinkSum.sum_eq_zero (R := ℂ) (fun a b h => mul_left_cancel₀ two_ne_zero h) (ε := sgn (n := n)) sgn_eq (step_step h 1) (step_step h 2) (step_step h 3) (sgn_step h 1) (sgn_step h 2)
    (sgn_step h 3) (M := M) (A := A Y.g) (B := A Y.g') (hA3 _ Y.g_three) (hA3 _ Y.g'_three) (fun x => by
      have : (step h 1 x).2 3 = x.2 3 := congrArg x.2 (show Equiv.swap (1 : Fin 4) 2 3 = 3 by decide)
      simp only [M]
      rw [v1, this]; rfl) (fun x => by simp only [A]; rw [v2, hwc _ _ _ (Y.g_two x) (v2 x)]) fun x => by simp only [A]; rw [v1, hwc _ _ _ (Y.g'_one x) (v1 x)]
  rw [← map_sum]
  refine (congrArg cls ?_).trans (map_zero cls)
  refine Eq.trans ?_ ((congrArg (· / 2) h0).trans (zero_div 2))
  rw [Finset.sum_div]
  exact Finset.sum_congr rfl fun x _ => by show M x / 2 * (A Y.g x - A Y.g' x) = _; ring

end QOU.HyperbolicVolume.Neumann
