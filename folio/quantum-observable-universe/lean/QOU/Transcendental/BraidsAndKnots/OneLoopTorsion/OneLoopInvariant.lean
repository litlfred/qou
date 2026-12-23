import QOU.Transcendental.BraidsAndKnots.OneLoopTorsion.GluingJacobian
import QOU.Core.TwoBridgeFlattening

/-!
# The 1-loop invariant of the collapsed 2-bridge triangulation

The 1-loop invariant of an ideal triangulation with shape parameters `z_j` is

  `τ = ± det (G_μ diag ζ + G'_μ diag ζ' + G''_μ diag ζ'') / (2 ∏ ζ_j^{f_j} ζ'_j^{f'_j} ζ''_j^{f''_j})`

with `ζ = z⁻¹`, `ζ' = (1 - z)⁻¹`, `ζ'' = (z (z - 1))⁻¹` and a flattening `(f, f', f'')` (Garoufalidis–Yoon,
arXiv 2411.03801, §2.1, after Dimofte–Garoufalidis). For the collapsed triangulation of a 2-bridge knot
with crossings `0, …, n` and the flattening `Word.flat` we prove (`Word.exists_det_oneLoop`)

  `det (…) = ± (∏_{1 < i < n - 1} (x_i / x_{i-1} - 1)) · det (Hessian of the potential) · ∏ ζ^f`,

that is, `2 τ = ± ∏ (x_i / x_{i-1} - 1) · det (Hessian)`, over any commutative ring.

This is the computation in the proof of their Theorem 4.1, `τ = ± ω`. The product over the inner
corners is their `Ω₁ Ω₂`, up to sign, by their Lemma 4.9 and the fact that `∏ ζ^f` does not
depend on the flattening. Neither the comparison with the definition of `Ω₁`, `Ω₂` by Ohtsuki
and Takata nor that independence is proved here.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.CrushedGluing Diagram Finset OneLoopTorsion

namespace Word

variable {n : ℕ} {w : Word n} {one p : Fin (n + 1)}

variable {k A : Type*} [CommRing k] [CommRing A] [Algebra k A]

/-- `ζ = z⁻¹`, `ζ' = (1 - z)⁻¹`, `ζ'' = (z (z - 1))⁻¹`, for `t = (z, (1 - z)⁻¹, 1 - z⁻¹)`. -/
def zeta (t : Fin 3 → Aˣ) (q : Fin 3) : Aˣ :=
  if q = 0 then (t 0)⁻¹ else if q = 1 then t 1 else (t 0 * (t 0 * t 2))⁻¹

theorem IsShape.zeta_one {t : Fin 3 → Aˣ} (ht : IsShape t) :
    (zeta t 1 : A) * (1 - t 0) = 1 := by
  rw [zeta, if_neg (by decide), if_pos rfl, ← ht.one]; exact Units.mul_inv (t 1)

theorem IsShape.zeta_two {t : Fin 3 → Aˣ} (ht : IsShape t) :
    (zeta t 2 : A) * (t 0 * (t 0 - 1)) = 1 := by
  have h0 : (t 0 : A) * ↑(t 0)⁻¹ = 1 := Units.mul_inv _
  have e : (t 0 : A) * (t 0 - 1) = ↑(t 0 * (t 0 * t 2)) := by
    push_cast; rw [ht.two]; linear_combination (t 0 : A) * h0
  rw [zeta, if_neg (by decide), if_neg (by decide), e]; exact Units.inv_mul _

theorem theta_eq_zeta (t : Fin 3 → Aˣ) (q : Fin 3) : theta t q * ↑(t 0)⁻¹ = (zeta t q : A) := by
  have h0 : (t 0 : A) * ↑(t 0)⁻¹ = 1 := Units.mul_inv _
  unfold theta zeta
  split_ifs
  · exact one_mul _
  · linear_combination (t 1 : A) * h0
  · simp only [mul_inv, Units.val_mul]; ring

variable [DecidablePred w.Removed]

/-- **A row of `G diag ζ + G' diag ζ' + G'' diag ζ''`.** -/
def zetaRow (w : Word n) [DecidablePred w.Removed] (one p : Fin (n + 1))
    (s : Fin (n + 1) × Fin 4 → Fin 3 → Aˣ) (l : EdgeName n) (v : Fin (n + 1) × Fin 4 → A) : A :=
  ∑ x ∈ univ.filter (fun x => ¬ w.Removed x),
    (∑ e ∈ univ.filter (fun e : Sym2 (Fin 4) => ¬ e.IsDiag),
      if w.name one p (x, e) = l then (zeta (s x) (quad e) : A) else 0) * v x

/-- The variables `v` in units of the shape parameters. -/
def scale (s : Fin (n + 1) × Fin 4 → Fin 3 → Aˣ) (v : Fin (n + 1) × Fin 4 → A) :
    Fin (n + 1) × Fin 4 → A := fun x => ↑(s x 0)⁻¹ * v x

theorem zetaRow_eq (s : Fin (n + 1) × Fin 4 → Fin 3 → Aˣ) (l : EdgeName n)
    (v : Fin (n + 1) × Fin 4 → A) : w.zetaRow one p s l v = w.row one p s l (scale s v) := by
  rw [row_eq_sum, zetaRow]
  refine sum_congr rfl fun x _ => ?_
  rw [scale, ← mul_assoc]
  refine congrArg (· * v x) ?_
  rw [sum_mul]
  exact sum_congr rfl fun e _ => by rw [ite_mul, zero_mul, theta_eq_zeta]

/-- The meridian row, in the variables `z`. -/
def meridianRow (w : Word n) (one : Fin (n + 1)) (s : Fin (n + 1) × Fin 4 → Fin 3 → Aˣ)
    (t : Fin (n + 1)) (v : Fin (n + 1) × Fin 4 → A) : A :=
  zeta (s (w.N t)) 0 * v (w.N t) + (∑ k ∈ Ioo one t, zeta (s (w.I k)) 0 * v (w.I k)) -
    zeta (s (w.S one)) 0 * v (w.S one)

/-- **The map of the 1-loop invariant**, `G_μ diag ζ + G'_μ diag ζ' + G''_μ diag ζ''`: the rows of the
arcs other than `r`, of the R-edges and the meridian, and of the C-edges. The columns are the
corners: south, north, inner. -/
def oneLoopMap (w : Word n) [DecidablePred w.Removed] (one p : Fin (n + 1))
    (s : Fin (n + 1) × Fin 4 → Fin 3 → Aˣ) {r : Arc p} (e : Seg one p ≃ {a : Arc p // a ≠ r})
    (v : (Seg one p → A) × (Elim one p → A)) : (Seg one p → A) × (Elim one p → A) :=
  (fun i => w.zetaRow one p s (EdgeName.U (e i).1.1) (w.spread v.1 v.2), fun
    | .inl j => if w.overAt j.1 = 0 then w.meridianRow one s j.1 (w.spread v.1 v.2)
        else w.zetaRow one p s (EdgeName.R (w.overAt j.1)) (w.spread v.1 v.2)
    | .inr i => w.zetaRow one p s (EdgeName.C i.1) (w.spread v.1 v.2))

/-- Multiplication of each coordinate by a scalar. -/
def diag {ι : Type*} (c : ι → A) : (ι → A) →ₗ[A] ι → A :=
  LinearMap.pi fun i => (c i • LinearMap.id) ∘ₗ LinearMap.proj i

theorem det_diag {ι : Type*} [Fintype ι] [DecidableEq ι] (c : ι → A) :
    LinearMap.det (diag c) = ∏ i, c i := by
  rcases subsingleton_or_nontrivial A with _ | _
  · exact Subsingleton.elim _ _
  · rw [diag, LinearMap.det_pi]
    exact prod_congr rfl fun i _ => by
      rw [LinearMap.det_smul, LinearMap.det_id, Module.finrank_self, pow_one, mul_one]

/-- The inverse shape parameters at the north and inner corners. -/
def invElim (w : Word n) (one p : Fin (n + 1)) (s : Fin (n + 1) × Fin 4 → Fin 3 → Aˣ) :
    Elim one p → A
  | .inl j => ↑(s (w.N j.1) 0)⁻¹
  | .inr i => ↑(s (w.I i.1) 0)⁻¹

omit [DecidablePred w.Removed] in
theorem scale_spread (s : Fin (n + 1) × Fin 4 → Fin 3 → Aˣ) (a : Seg one p → A)
    (b : Elim one p → A) {x : Fin (n + 1) × Fin 4} (hx : w.IsTet one p x) :
    scale s (w.spread a b) x =
      w.spread (diag (fun i : Seg one p => (↑(s (w.S i.1) 0)⁻¹ : A)) a)
        (diag (invElim w one p s) b) x := by
  rw [scale]
  rcases hx with ⟨i, a1, a2, rfl⟩ | ⟨i, a1, a2, rfl⟩ | ⟨i, a1, a2, rfl⟩
  · rw [spread_N _ _ (mem_Ioc.2 ⟨a1, a2⟩), spread_N _ _ (mem_Ioc.2 ⟨a1, a2⟩)]; rfl
  · rw [spread_S _ _ (mem_Ico.2 ⟨a1, a2⟩), spread_S _ _ (mem_Ico.2 ⟨a1, a2⟩)]; rfl
  · rw [spread_I _ _ (mem_Ioo.2 ⟨a1, a2⟩), spread_I _ _ (mem_Ioo.2 ⟨a1, a2⟩)]; rfl

/-- **The map of the 1-loop invariant is the gluing Jacobian after a diagonal map.** -/
theorem oneLoopMap_eq (h : w.Mixed one p) (s : Fin (n + 1) × Fin 4 → Fin 3 → Aˣ) {r : Arc p}
    (e : Seg one p ≃ {a : Arc p // a ≠ r}) (v : (Seg one p → A) × (Elim one p → A)) :
    oneLoopMap w one p s e v = (gluingJac w one p s e ∘ₗ
      (diag fun i : Seg one p => (↑(s (w.S i.1) 0)⁻¹ : A)).prodMap (diag (invElim w one p s))) v := by
  have hv := fun x hx => scale_spread s v.1 v.2 ((isTet_iff h x).2 hx)
  refine Prod.ext (funext fun i => ?_) (funext fun j => ?_)
  · exact (zetaRow_eq _ _ _).trans (row_congr hv)
  · refine Eq.trans ?_ (congrFun (linEq_congr h hv) j)
    rcases j with j | i
    · by_cases hj : w.overAt j.1 = 0
      · refine (if_pos hj).trans ?_
        simp only [linEq, if_pos hj, meridianRow, scale, zeta, if_true]
        ring
      · refine (if_neg hj).trans ((zetaRow_eq _ _ _).trans (row_R h s _ j hj))
    · exact (zetaRow_eq _ _ _).trans (row_C h s _ i)

/-- The map of the 1-loop invariant, as a linear map. -/
def oneLoopLin (h : w.Mixed one p) (s : Fin (n + 1) × Fin 4 → Fin 3 → Aˣ) {r : Arc p}
    (e : Seg one p ≃ {a : Arc p // a ≠ r}) :
    ((Seg one p → A) × (Elim one p → A)) →ₗ[A] (Seg one p → A) × (Elim one p → A) where
  toFun := oneLoopMap w one p s e
  map_add' v v' := by simp only [oneLoopMap_eq h, map_add]
  map_smul' c v := by simp only [oneLoopMap_eq h, map_smul, RingHom.id_apply]

/-- **The denominator of the 1-loop invariant** for the triple `f`, without the factor `2`. -/
def zetaProd (w : Word n) [DecidablePred w.Removed] (s : Fin (n + 1) × Fin 4 → Fin 3 → Aˣ)
    (f : Fin (n + 1) × Fin 4 → Fin 3 → ℤ) : Aˣ :=
  ∏ x ∈ univ.filter (fun x => ¬ w.Removed x), ∏ q, zeta (s x) q ^ f x q

/-- At an inner corner, `ζ = ζ^f · (x_i / x_{i-1} - 1)` for the flattening `flat`. -/
theorem inner_factor {t : Fin 3 → Aˣ} (ht : IsShape t) (b : Bool) {u : Aˣ} (hu : t 0 = pw b u) :
    (↑(t 0)⁻¹ : A) = zeta t (qb b) * (u - 1) := by
  have h0 : (t 0 : A) * ↑(t 0)⁻¹ = 1 := Units.mul_inv _
  cases b
  · have hu' : u = (t 0)⁻¹ := by rw [hu]; exact (inv_inv u).symm
    have h1 := ht.zeta_one
    change _ = (zeta t 1 : A) * _
    rw [hu']
    linear_combination (-(↑(t 0)⁻¹ : A)) * h1 - (zeta t 1 : A) * h0
  · have hu' : u = t 0 := hu.symm
    have h2 := ht.zeta_two
    change _ = (zeta t 2 : A) * _
    rw [hu']
    linear_combination (-(↑(t 0)⁻¹ : A)) * h2 + (zeta t 2 : A) * (t 0 - 1) * h0

/-- The product of the `ζ` at all corners, against the denominator for the flattening `flat`. -/
theorem prod_zeta (h : w.Mixed one p) {s : Fin (n + 1) × Fin 4 → Fin 3 → Aˣ} {x : Fin (n + 1) → Aˣ}
    (hs : ∀ y, ¬ w.Removed y → IsShape (s y)) (hx : w.Param one p (fun y => s y 0) x) :
    (∏ i : Seg one p, (↑(s (w.S i.1) 0)⁻¹ : A)) * ∏ j, invElim w one p s j =
      zetaProd w s w.flat * ∏ i ∈ Ioo one p, ((↑(x i / x (pr i)) : A) - 1) := by
  have hq : ∀ (t : Fin 3 → Aˣ) (q : Fin 3),
      ∏ r, zeta t r ^ (if r = q then (1 : ℤ) else 0) = zeta t q := fun t q => by
    rw [prod_eq_single q (fun r _ hr => by rw [if_neg hr, zpow_zero])
      (fun hc => absurd (mem_univ _) hc), if_pos rfl, zpow_one]
  have hI : ∏ i ∈ Ioo one p, (↑(s (w.I i) 0)⁻¹ : A) =
      (∏ i ∈ Ioo one p, (zeta (s (w.I i)) (qb (w.letter i)) : A)) *
        ∏ i ∈ Ioo one p, ((↑(x i / x (pr i)) : A) - 1) := by
    rw [← prod_mul_distrib]
    refine prod_congr rfl fun i hi => ?_
    obtain ⟨a, b⟩ := mem_Ioo.1 hi
    exact inner_factor (hs _ ((isTet_iff h _).1 (isTet_I a b))) _ (hx.inner i a b)
  rw [zetaProd, prod_tet h, Fintype.prod_sum_type]
  simp only [flat_N, flat_S, flat_I, hq, invElim]
  rw [prod_coe_sort (Ico one p) fun i => (↑(s (w.S i) 0)⁻¹ : A),
    prod_coe_sort (Ioc one p) fun i => (↑(s (w.N i) 0)⁻¹ : A),
    prod_coe_sort (Ioo one p) fun i => (↑(s (w.I i) 0)⁻¹ : A), hI]
  simp only [zeta, if_true, Units.val_mul, Units.coe_prod]
  ring

/-- **The 1-loop invariant of a 2-bridge knot, computed on the collapsed triangulation.** The
determinant of `G_μ diag ζ + G'_μ diag ζ' + G''_μ diag ζ''`, divided by `∏ ζ^f` for the flattening
`flat`, is `± ∏ (x_i / x_{i-1} - 1) · det (Hessian of the potential)`. -/
theorem exists_det_oneLoop (h : w.Mixed one p) (hk : w.diagram.IsKnot)
    {s : Fin (n + 1) × Fin 4 → Fin 3 → Aˣ} {x : Fin (n + 1) → Aˣ}
    (hs : ∀ y, ¬ w.Removed y → IsShape (s y)) (hx : w.Param one p (fun y => s y 0) x)
    (d : Seg one p → Derivation k A A)
    (hd : ∀ j l : Seg one p, d j (x l.1) = if j = l then 1 else 0)
    {r : Arc p} (e : Seg one p ≃ {a : Arc p // a ≠ r}) :
    ∃ ε : ℤˣ, LinearMap.det (oneLoopLin h s e) = ((ε : ℤ) : A) *
      (∏ i ∈ Ioo one p, ((↑(x i / x (pr i)) : A) - 1)) *
        LinearMap.det (hessian (one := one) (p := p) w s x) * zetaProd w s w.flat := by
  obtain ⟨ε, he⟩ := exists_det_gluingJac h hk hs hx d hd e
  refine ⟨ε, ?_⟩
  have e1 : oneLoopLin h s e = gluingJac w one p s e ∘ₗ
      (diag fun i : Seg one p => (↑(s (w.S i.1) 0)⁻¹ : A)).prodMap (diag (invElim w one p s)) :=
    LinearMap.ext fun v => oneLoopMap_eq h s e v
  rw [e1, LinearMap.det_comp, LinearMap.det_prodMap, det_diag, det_diag, prod_zeta h hs hx, he]
  ring

end Word

end QOU.Core.OctahedralGluing
