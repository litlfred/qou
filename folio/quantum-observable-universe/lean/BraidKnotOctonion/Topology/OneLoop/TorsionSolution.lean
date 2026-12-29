import BraidKnotOctonion.Topology.OneLoop.Torsion
import MathlibExt.OneLoopTorsion.UniversalPoint

/-!
# The 1-loop invariant is the adjoint torsion at every solution of the gluing equations

`Word.exists_hasInvTorsion_oneLoop` takes the shape parameters as functions of the segment variables, with partial
derivatives, and a homomorphism that evaluates them. Here the shape parameters are any solution of the gluing equations
and the meridian equation, in units of any commutative ring (`Word.exists_hasInvTorsion_solution`). The functions are
the ones of `OneLoopTorsion.exists_functions_near`: a function of the segment variables is a unit as soon as its value
at the solution is one, so the shape parameters extend.
-/

set_option autoImplicit false

namespace OneLoopTorsion

/-- A homomorphism commutes with the determinant of a map of a product of free modules. -/
theorem map_det_prod {A B ι κ : Type*} [CommRing A] [CommRing B] [Fintype ι] [Fintype κ] [DecidableEq ι]
    [DecidableEq κ] (σ : A →+* B) (f : ((ι → A) × (κ → A)) →ₗ[A] (ι → A) × (κ → A))
    (g : ((ι → B) × (κ → B)) →ₗ[B] (ι → B) × (κ → B))
    (hfg : ∀ v, g (fun i => σ (v.1 i), fun j => σ (v.2 j)) = (fun i => σ ((f v).1 i), fun j => σ ((f v).2 j))) :
    σ (LinearMap.det f) = LinearMap.det g := by
  rw [← LinearMap.det_conj f (LinearEquiv.sumArrowLequivProdArrow ι κ A A).symm,
    ← LinearMap.det_conj g (LinearEquiv.sumArrowLequivProdArrow ι κ B B).symm]
  refine map_det_eq_of_single σ _ _ fun i j => ?_
  have hs : LinearEquiv.sumArrowLequivProdArrow ι κ B B (Pi.single j 1) =
      (fun i => σ ((LinearEquiv.sumArrowLequivProdArrow ι κ A A (Pi.single j 1)).1 i),
        fun i => σ ((LinearEquiv.sumArrowLequivProdArrow ι κ A A (Pi.single j 1)).2 i)) := by
    refine Prod.ext (funext fun k => ?_) (funext fun k => ?_)
    · change (Pi.single j (1 : B) : ι ⊕ κ → B) (.inl k) = σ ((Pi.single j (1 : A) : ι ⊕ κ → A) (.inl k))
      rw [Pi.single_apply, Pi.single_apply]; split_ifs <;> simp
    · change (Pi.single j (1 : B) : ι ⊕ κ → B) (.inr k) = σ ((Pi.single j (1 : A) : ι ⊕ κ → A) (.inr k))
      rw [Pi.single_apply, Pi.single_apply]; split_ifs <;> simp
  simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.symm_symm]
  rw [hs, hfg]
  rcases i with i | i <;> rfl

end OneLoopTorsion

namespace QOU.Core.OctahedralGluing

open QOU.Core.CrushedGluing Diagram Finset OneLoopTorsion

namespace Word

variable {n : ℕ} {w : Word n} {one p : Fin (n + 1)} {A B : Type*} [CommRing A] [CommRing B]

theorem map_zeta (ev : A →+* B) (t : Fin 3 → Aˣ) (q : Fin 3) :
    ev (zeta t q) = zeta (fun q => Units.map (ev : A →* B) (t q)) q := by
  have : Units.map (ev : A →* B) (zeta t q) = zeta (fun q => Units.map (ev : A →* B) (t q)) q := by
    unfold zeta; split_ifs <;> simp only [map_inv, map_mul]
  exact congrArg Units.val this

theorem map_spread (ev : A →+* B) (a : Seg one p → A) (b : Elim one p → A) (y : Fin (n + 1) × Fin 4) :
    ev (w.spread a b y) = w.spread (fun i => ev (a i)) (fun i => ev (b i)) y := by
  unfold spread; split_ifs <;> simp

variable [DecidablePred w.Removed]

/-- The determinant of the 1-loop invariant commutes with homomorphisms. -/
theorem map_det_oneLoopLin (h : w.Mixed one p) (ev : A →+* B) (s : Fin (n + 1) × Fin 4 → Fin 3 → Aˣ) {r : Arc p}
    (e : Seg one p ≃ {a : Arc p // a ≠ r}) :
    ev (LinearMap.det (oneLoopLin h s e)) =
      LinearMap.det (oneLoopLin h (fun y q => Units.map (ev : A →* B) (s y q)) e) := by
  refine map_det_prod ev _ _ fun v => ?_
  have hz : ∀ l, w.zetaRow one p (fun y q => Units.map (ev : A →* B) (s y q)) l
      (w.spread (fun i => ev (v.1 i)) fun i => ev (v.2 i)) = ev (w.zetaRow one p s l (w.spread v.1 v.2)) := fun l => by
    simp only [zetaRow, map_sum, map_mul, map_spread, apply_ite ev, map_zero, map_zeta]
  have hm : ∀ t, w.meridianRow one (fun y q => Units.map (ev : A →* B) (s y q)) t
      (w.spread (fun i => ev (v.1 i)) fun i => ev (v.2 i)) = ev (w.meridianRow one s t (w.spread v.1 v.2)) :=
    fun t => by simp only [meridianRow, map_sub, map_add, map_sum, map_mul, map_spread, map_zeta]
  refine Prod.ext (funext fun i => hz _) (funext fun j => ?_)
  rcases j with j | i
  · change (if w.overAt j.1 = 0 then _ else _) = ev (if w.overAt j.1 = 0 then _ else _)
    rw [apply_ite ev, hm, hz]
  · exact hz _

theorem map_zetaProd (ev : A →+* B) (s : Fin (n + 1) × Fin 4 → Fin 3 → Aˣ) (f : Fin (n + 1) × Fin 4 → Fin 3 → ℤ) :
    ev (zetaProd w s f) = zetaProd w (fun y q => Units.map (ev : A →* B) (s y q)) f := by
  have hz : ∀ (t : Fin 3 → Aˣ) q, Units.map (ev : A →* B) (zeta t q) =
      zeta (fun q => Units.map (ev : A →* B) (t q)) q := fun t q => Units.ext (map_zeta ev t q)
  have : Units.map (ev : A →* B) (zetaProd w s f) = zetaProd w (fun y q => Units.map (ev : A →* B) (s y q)) f := by
    simp only [zetaProd, map_prod, map_zpow, hz]
  exact congrArg Units.val this

omit [DecidablePred w.Removed] in
/-- Shape parameters are determined by the first one. -/
theorem IsShape.ext_zero {t t' : Fin 3 → Aˣ} (ht : IsShape t) (ht' : IsShape t') (h : t 0 = t' 0) : t = t' := by
  have h1 : t 1 = t' 1 := inv_injective (Units.ext (by rw [ht.one, ht'.one, h]))
  have h2 : t 2 = t' 2 := Units.ext (by rw [ht.two, ht'.two, h])
  ext q; fin_cases q
  · exact congrArg _ h
  · exact congrArg _ h1
  · exact congrArg _ h2

/-- The shape parameters with the first one `z`. -/
def shapeOf (z u : Aˣ) : Fin 3 → Aˣ := ![z, u⁻¹, -(u * z⁻¹)]

omit [DecidablePred w.Removed] in
theorem isShape_shapeOf {z u : Aˣ} (h : (u : A) = 1 - z) : IsShape (shapeOf z u) where
  one := by change (↑(u⁻¹)⁻¹ : A) = 1 - z; rw [inv_inv, h]
  two := by
    change (↑(-(u * z⁻¹)) : A) = 1 - ↑z⁻¹
    rw [Units.val_neg, Units.val_mul, h]; linear_combination Units.mul_inv z

/-- The first shape parameter at each corner, given by the segment variables. -/
def cornerParam (w : Word n) (x : Fin (n + 1) → Aˣ) (y : Fin (n + 1) × Fin 4) : Aˣ :=
  if y.2 = north (w.letter y.1) then pw (w.letter y.1) (x (pr y.1))
  else if y.2 = south (w.letter y.1) then pw (w.letter y.1) (x y.1)⁻¹
  else pw (w.letter y.1) (x y.1 / x (pr y.1))

omit [DecidablePred w.Removed] in
theorem param_cornerParam (x : Fin (n + 1) → Aˣ) : w.Param one p (w.cornerParam x) x := by
  have h1 : ∀ b, south b ≠ north b := by decide
  have h2 : ∀ b, inner b ≠ north b := by decide
  have h3 : ∀ b, inner b ≠ south b := by decide
  exact ⟨fun i _ _ => if_pos rfl, fun i _ _ => (if_neg (h1 _)).trans (if_pos rfl),
    fun i _ _ => (if_neg (h2 _)).trans (if_neg (h3 _))⟩

omit [DecidablePred w.Removed] in
/-- The segment variables determine the first shape parameter at each corner that stays. -/
theorem Param.eq_of_isTet {M : Type*} [CommGroup M] {z z' : Fin (n + 1) × Fin 4 → M} {x : Fin (n + 1) → M}
    (hz : w.Param one p z x) (hz' : w.Param one p z' x) {y : Fin (n + 1) × Fin 4} (hy : w.IsTet one p y) :
    z y = z' y := by
  rcases hy with ⟨i, a, b, rfl⟩ | ⟨i, a, b, rfl⟩ | ⟨i, a, b, rfl⟩
  · rw [hz.north i a b, hz'.north i a b]
  · rw [hz.south i a b, hz'.south i a b]
  · rw [hz.inner i a b, hz'.inner i a b]

/-- The equations of the C-edges and the R-edges, in the form of the variable reduction. -/
theorem reduced_of_edges (h : w.Mixed one p) {M : Type*} [CommGroup M] {s : Fin (n + 1) × Fin 4 → Fin 3 → M}
    (hE : ∀ l, w.Used one p l → w.edgeProd one p s l = 1)
    (hm : ∀ t, w.First one t → t ≤ p → s (w.N t) 0 * ∏ k ∈ Ioo one t, s (w.I k) 0 = s (w.S one) 0) :
    w.Reduced one p fun y => s y 0 where
  c_eq i h1 h2 := (edgeProd_C h s ⟨h1, h2⟩).symm.trans (hE _ ⟨h1, h2⟩)
  r_eq i j h1 hij h2 := by
    have ht : i ≠ w.turn p := fun e => by
      have e1 := letter_after_turn h (e ▸ hij.1) h2
      have e2 := hij.2.1
      rw [e, h.turn_spec.2.1, e1] at e2
      revert e2; cases w.letter p <;> decide
    have hR := edgeProd_R h s h1 hij h2 ht
    rw [inner_region (h.zero_lt_one.trans_le h1) h1 hij h2] at hR
    exact hR.symm.trans (hE _ ⟨⟨h1, hij.1.trans_le h2⟩, ht⟩)
  meridian := hm

/-- **The 1-loop invariant is the torsion, at every solution.** Let the shape parameters `s`, in units of any
commutative ring, solve the gluing equation of every edge (`hE`) and the meridian equation (`hm`) of a 2-bridge
knot. Then there are segment variables `x`, they give a representation of the knot group, and for every flattening
`f` the determinant of the 1-loop invariant is `t ∏ ζ ^ f`, where `t = ± 2 / τ` for the torsion `τ` of the adjoint
complex.

Cited result: arxiv-2411.03801v2#theorem:1.1 (part; missing: the theorem of Kalelkar, Schleimer and Segerman that
2–3 and 0–2 moves join any two essential ideal triangulations; along such a chain the 1-loop invariant is constant by
`CuspedSolution.exists_oneLoop_eq`) -/
theorem exists_hasInvTorsion_solution (h : w.Mixed one p) (hk : w.diagram.IsKnot)
    {s : Fin (n + 1) × Fin 4 → Fin 3 → Bˣ} (hs : ∀ y, ¬ w.Removed y → IsShape (s y))
    (hE : ∀ l, w.Used one p l → w.edgeProd one p s l = 1)
    (hm : ∀ t, w.First one t → t ≤ p → s (w.N t) 0 * ∏ k ∈ Ioo one t, s (w.I k) 0 = s (w.S one) 0)
    {r : Arc p} (e : Seg one p ≃ {a : Arc p // a ≠ r})
    {f : Fin (n + 1) × Fin 4 → Fin 3 → ℤ} (hf : w.IsFlattening one p f) :
    ∃ x : Fin (n + 1) → Bˣ, w.Param one p (fun y => s y 0) x ∧ w.Dehn (w.holonomy (segVal p x)) ∧
      ∃ c t, w.strand p.val none = some c ∧
        HasInvTorsion (dZero (w.holonomy (segVal p x))) (w.dOne (w.holonomy (segVal p x)))
          (meridianForm (w.holonomy (segVal p x))) (w.torus c merB (para (startZ w.lt (segVal p x)) 0)) 2 t ∧
        LinearMap.det (oneLoopLin h s e) = t * zetaProd w s f := by
  obtain ⟨x, hx⟩ := (reduced_of_edges h hE hm).exists_segments h
  refine ⟨x, hx, ?_⟩
  obtain ⟨A, _, _, ev, X, d, hu, hX, hd⟩ := exists_functions_near x
  let ev' : A →+* B := ev
  have hX' : ∀ i, Units.map (ev' : A →* B) (X i) = x i := hX
  have hpw : ∀ (b : Bool) (u : Aˣ), Units.map (ev' : A →* B) (pw b u) = pw b (Units.map (ev' : A →* B) u) :=
    fun b u => by cases b <;> simp [pw]
  have hz : w.Param one p (fun y => Units.map (ev' : A →* B) (w.cornerParam X y)) x := by
    have := param_cornerParam (w := w) (one := one) (p := p) X
    exact ⟨fun i a b => (congrArg _ (this.north i a b)).trans (by rw [hpw, hX']),
      fun i a b => (congrArg _ (this.south i a b)).trans (by rw [hpw, map_inv, hX']),
      fun i a b => (congrArg _ (this.inner i a b)).trans (by rw [hpw, map_div, hX', hX'])⟩
  have hev : ∀ y, ¬ w.Removed y → Units.map (ev' : A →* B) (w.cornerParam X y) = s y 0 := fun y hy =>
    hz.eq_of_isTet hx ((isTet_iff h y).2 hy)
  have h1 : ∀ y, ¬ w.Removed y → IsUnit (1 - (w.cornerParam X y : A)) := fun y hy => hu _ (by
    have e1 : ev (1 - (w.cornerParam X y : A)) = 1 - s y 0 := by
      rw [map_sub, map_one, ← hev y hy]; rfl
    rw [e1, ← (hs y hy).one]; exact Units.isUnit _)
  let S : Fin (n + 1) × Fin 4 → Fin 3 → Aˣ := fun y =>
    if hy : ¬ w.Removed y then shapeOf (w.cornerParam X y) (h1 y hy).unit
    else fun q => Units.map (algebraMap B A : B →* A) (s y q)
  have hS : ∀ y (hy : ¬ w.Removed y), S y = shapeOf (w.cornerParam X y) (h1 y hy).unit := fun y hy => dif_pos hy
  have hSs : ∀ y, ¬ w.Removed y → IsShape (S y) := fun y hy => by rw [hS y hy]; exact isShape_shapeOf rfl
  have hS0 : ∀ y, ¬ w.Removed y → S y 0 = w.cornerParam X y := fun y hy => by rw [hS y hy]; rfl
  have hSx : w.Param one p (fun y => S y 0) X := by
    have := param_cornerParam (w := w) (one := one) (p := p) X
    exact ⟨fun i a b => (hS0 _ ((isTet_iff h _).1 (.inl ⟨i, a, b, rfl⟩))).trans (this.north i a b),
      fun i a b => (hS0 _ ((isTet_iff h _).1 (.inr (.inl ⟨i, a, b, rfl⟩)))).trans (this.south i a b),
      fun i a b => (hS0 _ ((isTet_iff h _).1 (.inr (.inr ⟨i, a, b, rfl⟩)))).trans (this.inner i a b)⟩
  have hSe : (fun y q => Units.map (ev' : A →* B) (S y q)) = s := by
    funext y
    by_cases hy : w.Removed y
    · have : S y = fun q => Units.map (algebraMap B A : B →* A) (s y q) := dif_neg (not_not.2 hy)
      rw [this]
      exact funext fun q => Units.ext (ev.commutes _)
    · refine IsShape.ext_zero ⟨?_, ?_⟩ (hs y hy) (by rw [hS0 y hy, hev y hy])
      · rw [← map_inv]
        exact (congrArg ev' (hSs y hy).one).trans (by rw [map_sub, map_one]; rfl)
      · rw [← map_inv]
        exact (congrArg ev' (hSs y hy).two).trans (by rw [map_sub, map_one]; rfl)
  have key := exists_hasInvTorsion_oneLoop h hk hSs hSx (fun j => d j.1)
    (fun j l => (hd j.1 l.1).trans (by simp only [Subtype.ext_iff])) e ev'
    (fun a => by rw [map_edgeProd, hSe]; exact hE _ a.2) hf (down := fun _ => false) rfl rfl
  simp only [hX'] at key
  rw [map_det_oneLoopLin, map_zetaProd, hSe] at key
  exact key

end Word

end QOU.Core.OctahedralGluing
