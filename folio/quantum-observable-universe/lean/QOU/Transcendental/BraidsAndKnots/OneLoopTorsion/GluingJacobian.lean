import QOU.Transcendental.BraidsAndKnots.OneLoopTorsion.ArcHessian
import QOU.Transcendental.BraidsAndKnots.OneLoopTorsion.Pivot

/-!
# The gluing Jacobian of a 2-bridge knot is the Hessian of the potential

The numerator of the 1-loop invariant of an ideal triangulation is the determinant of
`G diag ζ + G' diag ζ' + G'' diag ζ''`, where `G, G', G''` count the edges of each tetrahedron
with the parameter `z, z', z''` at each edge of the triangulation, one row is replaced by the
completeness equation of a meridian, and `ζ, ζ', ζ''` are the derivatives of `log z, log z', log z''`.
We define this map for the collapsed 2-bridge triangulation (`Word.row`, `Word.row_eq_sum`,
`Word.gluingJac`), in the logarithms of the shape parameters, which multiplies the determinant by
`∏ z`. We prove (`Word.exists_det_gluingJac`): for a 2-bridge knot its determinant is, up to sign,
the determinant of the Hessian of the Yokota potential in the segment variables.

This joins the variable reduction of Garoufalidis–Yoon (arXiv 2411.03801, §4.3) and their Lemma
4.8. The shape parameters live in any commutative ring; there is no field and no analysis.

The meridian row is the equation `Word.Reduced.meridian`; that it is the holonomy of a meridian
of the knot is not proved here.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.CrushedGluing Diagram Finset OneLoopTorsion

namespace Word

variable {n : ℕ} {w : Word n} {one p : Fin (n + 1)}

variable {k A : Type*} [CommRing k] [CommRing A] [Algebra k A]

/-- The derivatives of `log z, log (1 - z)⁻¹, log (1 - z⁻¹)` with respect to `log z`. In terms of
the `ζ, ζ', ζ''` of the 1-loop invariant they are `z ζ, z ζ', z ζ''`. -/
def theta (t : Fin 3 → Aˣ) (q : Fin 3) : A :=
  if q = 0 then 1 else if q = 1 then t 0 * t 1 else ↑(t 0)⁻¹ * ↑(t 2)⁻¹

theorem IsShape.logD {t : Fin 3 → Aˣ} (ht : IsShape t) (D : Derivation k A A) (q : Fin 3) :
    logD D (t q) = theta t q * logD D (t 0) := by
  have h0 : (t 0 : A) * ↑(t 0)⁻¹ = 1 := Units.mul_inv _
  have hq : q = 0 ∨ q = 1 ∨ q = 2 := by revert q; decide
  rcases hq with rfl | rfl | rfl
  · exact (one_mul _).symm
  · have e : OneLoopTorsion.logD D (t 1) = -OneLoopTorsion.logD D (t 1)⁻¹ := by
      rw [logD_inv, neg_neg]
    rw [e, OneLoopTorsion.logD, ht.one, map_sub, Derivation.map_one_eq_zero, inv_inv,
      OneLoopTorsion.logD, theta, if_neg (by decide), if_pos rfl]
    linear_combination (-(D (t 0) * (t 1 : A))) * h0
  · have e : D ↑(t 0)⁻¹ * (t 0 : A) = -(D (t 0) * ↑(t 0)⁻¹) := by
      have := logD_inv D (t 0)
      rwa [OneLoopTorsion.logD, OneLoopTorsion.logD, inv_inv] at this
    rw [OneLoopTorsion.logD, ht.two, map_sub, Derivation.map_one_eq_zero, OneLoopTorsion.logD,
      theta, if_neg (by decide), if_neg (by decide)]
    linear_combination (-(↑(t 0)⁻¹ * ↑(t 2)⁻¹ : A)) * e + (D ↑(t 0)⁻¹ * ↑(t 2)⁻¹) * h0

/-- The logarithmic derivative as a homomorphism from the units. -/
def logDHom (D : Derivation k A A) : Aˣ →* Multiplicative A where
  toFun u := Multiplicative.ofAdd (logD D u)
  map_one' := congrArg Multiplicative.ofAdd (logD_one D)
  map_mul' u v := congrArg Multiplicative.ofAdd (logD_mul D u v)

/-- `edgeProd` commutes with homomorphisms. -/
theorem map_edgeProd {M M' : Type*} [CommMonoid M] [CommMonoid M'] [DecidablePred w.Removed]
    (f : M →* M') (s : Fin (n + 1) × Fin 4 → Fin 3 → M) (l : EdgeName n) :
    f (w.edgeProd one p s l) = w.edgeProd one p (fun x q => f (s x q)) l := by
  simp only [edgeProd, map_prod, apply_ite f, map_one]

/-- **A row of the gluing Jacobian**, in the logarithms `v x` of the shape parameters: the sum
`∑_x (G_{l,x} ζ_x + G'_{l,x} ζ'_x + G''_{l,x} ζ''_x) z_x v_x`. -/
def row (w : Word n) [DecidablePred w.Removed] (one p : Fin (n + 1))
    (s : Fin (n + 1) × Fin 4 → Fin 3 → Aˣ) (l : EdgeName n) (v : Fin (n + 1) × Fin 4 → A) : A :=
  Multiplicative.toAdd
    (w.edgeProd one p (fun x q => Multiplicative.ofAdd (theta (s x) q * v x)) l)

variable [DecidablePred w.Removed]

theorem row_eq_sum (s : Fin (n + 1) × Fin 4 → Fin 3 → Aˣ) (l : EdgeName n)
    (v : Fin (n + 1) × Fin 4 → A) : w.row one p s l v =
      ∑ x ∈ univ.filter (fun x => ¬ w.Removed x),
        (∑ e ∈ univ.filter (fun e : Sym2 (Fin 4) => ¬ e.IsDiag),
          if w.name one p (x, e) = l then theta (s x) (quad e) else 0) * v x := by
  rw [row, edgeProd, toAdd_prod]
  refine sum_congr rfl fun x _ => ?_
  rw [toAdd_prod, sum_mul]
  refine sum_congr rfl fun e _ => ?_
  split_ifs
  · rfl
  · exact (zero_mul _).symm

theorem row_congr {s : Fin (n + 1) × Fin 4 → Fin 3 → Aˣ} {l : EdgeName n}
    {v v' : Fin (n + 1) × Fin 4 → A} (hv : ∀ x, ¬ w.Removed x → v x = v' x) :
    w.row one p s l v = w.row one p s l v' := by
  rw [row_eq_sum, row_eq_sum]
  exact sum_congr rfl fun x hx => by rw [hv x (mem_filter.1 hx).2]

/-- The C-rows. -/
theorem row_C (h : w.Mixed one p) (s : Fin (n + 1) × Fin 4 → Fin 3 → Aˣ)
    (v : Fin (n + 1) × Fin 4 → A) (i : {i // i ∈ Ioo one p}) :
    w.row one p s (EdgeName.C i.1) v = linEq w one p v (.inr i) := by
  rw [row, edgeProd_C h _ (mem_Ioo.1 i.2)]
  simp [theta, linEq]

/-- The R-rows. -/
theorem row_R (h : w.Mixed one p) (s : Fin (n + 1) × Fin 4 → Fin 3 → Aˣ)
    (v : Fin (n + 1) × Fin 4 → A) (j : {i // i ∈ Ioc one p}) (hj : w.overAt j.1 ≠ 0) :
    w.row one p s (EdgeName.R (w.overAt j.1)) v = linEq w one p v (.inl j) := by
  have h0 := Fin.pos_iff_ne_zero.2 hj
  have hn : w.Next (w.overAt j.1) j.1 := next_of_overAt h0 rfl
  have hoi : one ≤ w.overAt j.1 := Fin.le_def.2 (by
    have := Fin.lt_def.1 h0; rw [Fin.val_zero] at this; rw [h.one_val]; exact this)
  have hjp := (mem_Ioc.1 j.2).2
  have ht : w.overAt j.1 ≠ w.turn p := fun e => by
    have e1 := letter_after_turn h (e ▸ hn.1) hjp
    have e2 := hn.2.1
    rw [e, h.turn_spec.2.1, e1] at e2
    revert e2; cases w.letter p <;> decide
  rw [row, edgeProd_R h _ hoi hn hjp ht, inner_region h0 hoi hn hjp]
  simp only [theta, if_true, one_mul, toAdd_mul, toAdd_ofAdd, toAdd_prod, linEq, if_neg hj]
  rw [add_comm (v (w.S _))]

/-- **The gluing Jacobian** in the logarithms of the shape parameters: the rows of the arcs other than
one of them, of the R-edges and the meridian, and of the C-edges. -/
def gluingJac (w : Word n) [DecidablePred w.Removed] (one p : Fin (n + 1))
    (s : Fin (n + 1) × Fin 4 → Fin 3 → Aˣ) {r : Arc p} (e : Seg one p ≃ {a : Arc p // a ≠ r}) :
    ((Seg one p → A) × (Elim one p → A)) →ₗ[A] (Seg one p → A) × (Elim one p → A) where
  toFun v := (fun i => w.row one p s (EdgeName.U (e i).1.1) (w.spread v.1 v.2),
    linEq w one p (w.spread v.1 v.2))
  map_add' v v' := by
    refine Prod.ext (funext fun i => ?_) ?_
    · simp only [Prod.fst_add, Prod.snd_add, spread_add, row_eq_sum, Pi.add_apply, mul_add,
        sum_add_distrib]
    · simp only [Prod.fst_add, Prod.snd_add, spread_add, linEq_add]
  map_smul' c v := by
    refine Prod.ext (funext fun i => ?_) ?_
    · simp only [Prod.smul_fst, Prod.smul_snd, spread_smul, row_eq_sum, Pi.smul_apply, smul_eq_mul,
        mul_left_comm _ c, ← mul_sum, RingHom.id_apply]
    · simp only [Prod.smul_fst, Prod.smul_snd, spread_smul, linEq_smul, RingHom.id_apply]

/-- The signs of the letters, as a linear map. -/
def signs (R : Type*) [CommRing R] (w : Word n) (one p : Fin (n + 1)) :
    (Seg one p → R) →ₗ[R] Seg one p → R :=
  LinearMap.pi fun i => ((-eps (w.letter i.1) : ℤ) : R) • LinearMap.proj i

omit [DecidablePred w.Removed] in
theorem exists_det_signs : ∃ ε : ℤˣ, ∀ (R : Type*) [CommRing R],
    LinearMap.det (signs R w one p) = ((ε : ℤ) : R) := by
  have h2 : signs ℤ w one p ∘ₗ signs ℤ w one p = LinearMap.id := by
    refine LinearMap.ext fun v => funext fun i => ?_
    simp only [signs, LinearMap.comp_apply, LinearMap.pi_apply, LinearMap.smul_apply,
      LinearMap.proj_apply, smul_eq_mul, LinearMap.id_apply]
    cases w.letter i.1 <;> simp [eps]
  have hu : IsUnit (LinearMap.det (signs ℤ w one p)) := by
    refine isUnit_of_mul_eq_one _ (LinearMap.det (signs ℤ w one p)) ?_
    rw [← LinearMap.det_comp, h2, LinearMap.det_id]
  refine ⟨hu.unit, fun R _ => ?_⟩
  rw [IsUnit.unit_spec]
  refine (map_det_eq_of_single (Int.castRingHom R) _ _ fun i j => ?_).symm
  by_cases hij : i = j
  · subst hij; simp [signs]
  · simp [signs, Pi.single_eq_of_ne hij]

omit [DecidablePred w.Removed] in
theorem linEq_congr (h : w.Mixed one p) {z z' : Fin (n + 1) × Fin 4 → A}
    (hz : ∀ y, ¬ w.Removed y → z y = z' y) : linEq w one p z = linEq w one p z' := by
  have hN := fun i a b => hz _ ((isTet_iff h _).1 (isTet_N (i := i) a b))
  have hS := fun i a b => hz _ ((isTet_iff h _).1 (isTet_S (i := i) a b))
  have hI := fun i a b => hz _ ((isTet_iff h _).1 (isTet_I (i := i) a b))
  funext j
  rcases j with ⟨j, hj⟩ | ⟨i, hi⟩
  · obtain ⟨a, b⟩ := mem_Ioc.1 hj
    simp only [linEq]
    rw [hN j a b, hS one le_rfl h.one_lt]
    split_ifs with h0
    · rw [sum_congr rfl fun k hk => hI k (mem_Ioo.1 hk).1 ((mem_Ioo.1 hk).2.trans_le b)]
    · have h0' := Fin.pos_iff_ne_zero.2 h0
      have hn : w.Next (w.overAt j) j := next_of_overAt h0' rfl
      have hoi : one ≤ w.overAt j := Fin.le_def.2 (by
        have := Fin.lt_def.1 h0'; rw [Fin.val_zero] at this; rw [h.one_val]; exact this)
      rw [hS _ hoi (hn.1.trans_le b), sum_congr rfl fun k hk =>
        hI k (hoi.trans_lt (mem_Ioo.1 hk).1) ((mem_Ioo.1 hk).2.trans_le b)]
  · obtain ⟨a, b⟩ := mem_Ioo.1 hi
    simp only [linEq]
    rw [hN i a b.le, hS i a.le b, hI i a b]

omit [DecidablePred w.Removed] in
/-- Logarithmic derivatives of a solution solve the linear equations. -/
theorem linEq_logD (h : w.Mixed one p) {z : Fin (n + 1) × Fin 4 → Aˣ} (hz : w.Reduced one p z)
    (D : Derivation k A A) : linEq w one p (fun y => logD D (z y)) = 0 := by
  have h1 := logD_one D
  funext j
  rcases j with ⟨j, hj⟩ | ⟨i, hi⟩
  · obtain ⟨a, b⟩ := mem_Ioc.1 hj
    simp only [linEq, Pi.zero_apply]
    split_ifs with h0
    · obtain ⟨c, e⟩ := edges_first_outer' h a h0
      have := congrArg (logD D) (hz.meridian j ⟨a, c, e⟩ b)
      rw [logD_mul, logD_prod] at this
      linear_combination this
    · have h0' := Fin.pos_iff_ne_zero.2 h0
      have hn : w.Next (w.overAt j) j := next_of_overAt h0' rfl
      have hoi : one ≤ w.overAt j := Fin.le_def.2 (by
        have := Fin.lt_def.1 h0'; rw [Fin.val_zero] at this; rw [h.one_val]; exact this)
      have := congrArg (logD D) (hz.r_eq _ j hoi hn b)
      rw [logD_mul, logD_mul, logD_prod, h1] at this
      linear_combination this
  · obtain ⟨a, b⟩ := mem_Ioo.1 hi
    have := congrArg (logD D) (hz.c_eq i a b)
    rw [logD_mul, logD_mul, h1] at this
    exact this

/-- **Garoufalidis–Yoon, the variable reduction of §4.3 and Lemma 4.8 together.** For a 2-bridge knot, the determinant
of the gluing Jacobian of the collapsed triangulation, in the logarithms of the shape parameters and
with one arc equation replaced by the meridian equation, is the determinant of the Hessian of the
Yokota potential, up to sign. -/
theorem exists_det_gluingJac (h : w.Mixed one p) (hk : w.diagram.IsKnot)
    {s : Fin (n + 1) × Fin 4 → Fin 3 → Aˣ} {x : Fin (n + 1) → Aˣ}
    (hs : ∀ y, ¬ w.Removed y → IsShape (s y)) (hx : w.Param one p (fun y => s y 0) x)
    (d : Seg one p → Derivation k A A)
    (hd : ∀ j l : Seg one p, d j (x l.1) = if j = l then 1 else 0)
    {r : Arc p} (e : Seg one p ≃ {a : Arc p // a ≠ r}) :
    ∃ ε : ℤˣ, LinearMap.det (gluingJac w one p s e) =
      ((ε : ℤ) : A) * LinearMap.det (hessian (one := one) (p := p) w s x) := by
  obtain ⟨ε₁, h1⟩ := exists_det_arc_eq_hessian_of_isKnot h hk hs hx d hd e
  obtain ⟨ε₂, h2⟩ := exists_det_pivot h
  obtain ⟨ε₃, h3⟩ := exists_det_signs (w := w) (one := one) (p := p)
  have hu : IsUnit (LinearMap.det (pivot A w one p)) := by
    rw [h2]; exact (ε₂.isUnit).map (Int.castRingHom A)
  have hbij : Function.Bijective (pivot A w one p) :=
    (Module.End.isUnit_iff _).1 ((LinearMap.isUnit_iff_isUnit_det _).2 hu)
  let P : (Elim one p → A) ≃ₗ[A] Elim one p → A := LinearEquiv.ofBijective _ hbij
  have hschur : elim (gluingJac w one p s e) P =
      (logJac (fun j : Seg one p => (x j.1 : A) • d j)
        fun i => w.edgeProd one p s (EdgeName.U (e i).1.1)) ∘ₗ signs A w one p := by
    refine LinearMap.ext fun a => funext fun i => ?_
    -- the derivation in the direction given by `a`
    let c : Seg one p → A := signs A w one p a
    let D : Derivation k A A := ∑ j, c j • ((x j.1 : A) • d j)
    have hD : ∀ u : Aˣ, logD D u = ∑ j, c j * logD ((x j.1 : A) • d j) u := fun u => by
      have e1 : D (u : A) = ∑ j, (c j • ((x j.1 : A) • d j)) (u : A) := by
        have := congrFun (map_sum (Derivation.coeFnAddMonoidHom (R := k) (A := A) (M := A))
          (fun j => c j • ((x j.1 : A) • d j)) univ) (u : A)
        rwa [sum_apply] at this
      simp only [logD, e1, Derivation.smul_apply, smul_eq_mul, sum_mul, mul_assoc]
    have hDx : ∀ l : Seg one p, logD D (x l.1) = c l := fun l => by
      rw [hD, sum_eq_single l]
      · rw [logD_smul, logD, hd, if_pos rfl, one_mul, Units.mul_inv, mul_one]
      · intro j _ hj; rw [logD_smul, logD, hd, if_neg hj]; ring
      · intro hc; exact absurd (mem_univ _) hc
    let z : Fin (n + 1) × Fin 4 → A := fun y => logD D (s y 0)
    have hz0 : linEq w one p z = 0 := linEq_logD h hx.reduced D
    have hzS : ∀ (i : Fin (n + 1)) (hi : i ∈ Ico one p), z (w.S i) = a ⟨i, hi⟩ := fun i hi => by
      have e1 : s (w.S i) 0 = pw (w.letter i) (x i)⁻¹ :=
        hx.south i (mem_Ico.1 hi).1 (mem_Ico.1 hi).2
      have e2 : c ⟨i, hi⟩ = ((-eps (w.letter i) : ℤ) : A) * a ⟨i, hi⟩ := by
        simp [c, signs]
      have e3 := hDx ⟨i, hi⟩
      rw [e2] at e3
      simp only [z]
      rw [e1]
      revert e3
      cases w.letter i <;> intro e3
      · simp only [pw, Bool.false_eq_true, if_false, inv_inv]
        simpa [eps] using e3
      · simp only [pw, if_true]
        rw [logD_inv, e3]; simp [eps]
    -- the solution of the linear equations with the values `a` at the south corners
    let b : Elim one p → A := -P.symm (linEq w one p (w.spread a 0))
    have hb0 : linEq w one p (w.spread a b) = 0 := by
      have e1 : w.spread a b = w.spread a 0 + w.spread 0 b := by
        rw [← spread_add, add_zero, zero_add]
      have e2 : linEq w one p (w.spread 0 b) = P b := rfl
      rw [e1, linEq_add, e2, map_neg, LinearEquiv.apply_symm_apply, add_neg_cancel]
    let b' : Elim one p → A := fun
      | .inl j => z (w.N j.1)
      | .inr i => z (w.I i.1)
    have hz' : ∀ y, ¬ w.Removed y → z y = w.spread a b' y := fun y hy => by
      rcases (isTet_iff h y).2 hy with ⟨i, a1, a2, rfl⟩ | ⟨i, a1, a2, rfl⟩ | ⟨i, a1, a2, rfl⟩
      · rw [spread_N a b' (mem_Ioc.2 ⟨a1, a2⟩)]
      · rw [spread_S a b' (mem_Ico.2 ⟨a1, a2⟩), hzS]
      · rw [spread_I a b' (mem_Ioo.2 ⟨a1, a2⟩)]
    have hbb : b = b' := by
      refine sub_eq_zero.1 (hbij.1 ((?_ : pivot A w one p (b - b') = 0).trans (map_zero _).symm))
      have e1 : linEq w one p (w.spread a b') = 0 := (linEq_congr h hz').symm.trans hz0
      have e2 : w.spread a b = w.spread a b' + w.spread 0 (b - b') := by
        rw [← spread_add, add_zero, add_sub_cancel]
      rw [e2, linEq_add, e1, zero_add] at hb0
      exact hb0
    have hl : elim (gluingJac w one p s e) P a i =
        w.row one p s (EdgeName.U (e i).1.1) (w.spread a b) := by
      have e1 : ((a, b) : (Seg one p → A) × (Elim one p → A)) = (a, 0) + (0, b) := by
        rw [Prod.mk_add_mk, add_zero, zero_add]
      have e2 : w.row one p s (EdgeName.U (e i).1.1) (w.spread a b) =
          (gluingJac w one p s e (a, b)).1 i := rfl
      rw [e2, e1, map_add]
      have e3 : ((0, b) : (Seg one p → A) × (Elim one p → A)) =
          -(0, P.symm (linEq w one p (w.spread a 0))) := by
        rw [Prod.neg_mk, neg_zero]
      rw [e3, map_neg, ← sub_eq_add_neg]
      rfl
    rw [hl, row_congr (v' := z) fun y hy => by rw [hbb, ← hz' y hy], LinearMap.comp_apply,
      logJac_apply]
    have hrow : w.row one p s (EdgeName.U (e i).1.1) z =
        logD D (w.edgeProd one p s (EdgeName.U (e i).1.1)) := by
      have e1 := map_edgeProd (w := w) (one := one) (p := p) (logDHom D) s (EdgeName.U (e i).1.1)
      refine Eq.trans ?_ (congrArg Multiplicative.toAdd e1).symm
      rw [row, edgeProd, edgeProd]
      refine congrArg _ (prod_congr rfl fun y hy => prod_congr rfl fun q _ => ?_)
      split_ifs
      · exact congrArg Multiplicative.ofAdd ((hs y (mem_filter.1 hy).2).logD D _).symm
      · rfl
    rw [hrow, hD]
    exact sum_congr rfl fun j _ => mul_comm _ _
  have hdet := det_eq_mul_det_elim (gluingJac w one p s e) P fun b => rfl
  have hP : LinearMap.det (P : (Elim one p → A) →ₗ[A] Elim one p → A) = ((ε₂ : ℤ) : A) := h2 A
  refine ⟨ε₂ * ε₁ * ε₃, ?_⟩
  rw [hdet, hP, hschur, LinearMap.det_comp, h1, h3]
  push_cast
  ring

end Word

end QOU.Core.OctahedralGluing
