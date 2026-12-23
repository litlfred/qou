import QOU.Core.TwoBridgeArcEquations
import MathlibExt.OneLoopTorsion.Incidence

/-!
# QOU.Core.TwoBridgePotential — the determinant of the arc equations is the Hessian

For a mixed 2-bridge word, the Yokota potential in the segment variables `x_i` is the signed sum
of dilogarithms `Li₂(m)` over the corners that stay, with

* `m = x_{i-1}⁻¹` at `N_i` and `m = x_i` at `S_i`, with the sign `-ε`,
* `m = x_i / x_{i-1}` at `I_i`, with the sign `ε`,

where `ε = 1` for the letter `true` and `ε = -1` for `false`. As in `Hessian.lean` no
dilogarithm is needed: the critical point functions are
`E_i = ∏ (1 - m)^{-s a_i}`. We prove, over any commutative ring:

* `Word.crit_eq_seg`: `E_i` is the segment equation `seg i` of `TwoBridgeArcEquations`;
* `Word.exists_det_arc_eq_hessian`: if the graph with the arcs as vertices and the segments as
  edges is connected, then the logarithmic Jacobian of the arc equations, with one of them left out,
  has the determinant of the Hessian `(x_j ∂_j (x_i ∂_i V))`, up to sign.

The second statement is Garoufalidis–Yoon (arXiv 2411.03801), Lemma 4.8, in logarithmic
form and in the segment variables.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.CrushedGluing Diagram Finset OneLoopTorsion

namespace Word

variable {n : ℕ} {w : Word n} {one p : Fin (n + 1)}

open EdgeName

/-- The middle segments: `i` stands for the one between the crossings `i` and `i + 1`. -/
abbrev Seg (one p : Fin (n + 1)) := {i // i ∈ Ico one p}

/-- The corners that stay, by kind: north, south, inner. -/
abbrev Corner (one p : Fin (n + 1)) :=
  {i // i ∈ Ioc one p} ⊕ {i // i ∈ Ico one p} ⊕ {i // i ∈ Ioo one p}

/-- The sign of a letter. -/
def eps (b : Bool) : ℤ := if b then 1 else -1

/-- The exponents of the monomials in the potential. -/
def expo : Corner one p → Seg one p → ℤ
  | .inl i, l => if l.1 = pr i.1 then -1 else 0
  | .inr (.inl i), l => if l.1 = i.1 then 1 else 0
  | .inr (.inr i), l => (if l.1 = i.1 then 1 else 0) - (if l.1 = pr i.1 then 1 else 0)

/-- The signs in the potential. -/
def sgn (w : Word n) : Corner one p → ℤ
  | .inl i => -eps (w.letter i.1)
  | .inr (.inl i) => -eps (w.letter i.1)
  | .inr (.inr i) => eps (w.letter i.1)

section Group

variable {M : Type*} [CommGroup M]

/-- The value `1 - m` at a corner, from the parameters of the tetrahedron. -/
def val (w : Word n) (s : Fin (n + 1) × Fin 4 → Fin 3 → M) : Corner one p → M
  | .inl i => pw (w.letter i.1) (s (w.N i.1) (qb (w.letter i.1)))
  | .inr (.inl i) => pw (w.letter i.1) (s (w.S i.1) (qb (w.letter i.1)))
  | .inr (.inr i) => pw (w.letter i.1) (s (w.I i.1) (qa (w.letter i.1)))⁻¹

theorem pw_zpow_eps (b : Bool) (g : M) (k : ℤ) : pw b g ^ (eps b * k) = g ^ k := by
  cases b <;> simp [pw, eps]

theorem prod_subtype_single {s : Finset (Fin (n + 1))} (F : Fin (n + 1) → M) (r : Fin (n + 1)) :
    ∏ i : {i // i ∈ s}, (if r = i.1 then F i.1 else 1) = if r ∈ s then F r else 1 := by
  rw [prod_coe_sort s fun i => if r = i then F i else 1, prod_ite_eq]

/-- **The critical point functions of the potential are the segment equations.** -/
theorem crit_eq_seg [DecidablePred w.Removed] (h : w.Mixed one p)
    (s : Fin (n + 1) × Fin 4 → Fin 3 → M) (l : Seg one p) :
    ∏ c, val w s c ^ (-(sgn w c * expo c l)) = w.seg s l.1 := by
  obtain ⟨l, hl⟩ := l
  obtain ⟨h1, h2⟩ := mem_Ico.1 hl
  have hv := h.one_val
  have hp := h.p_val
  have hlt := Fin.lt_def.1 h2
  have hle := Fin.le_def.1 h1
  have hsu : (su l).val = l.val + 1 := by simp only [su]; omega
  have hpr : ∀ i : Fin (n + 1), one < i → (l = pr i ↔ su l = i) := fun i hi => by
    have := Fin.lt_def.1 hi
    rw [Fin.ext_iff, Fin.ext_iff, hsu]; simp only [pr]; omega
  have hs1 : one < su l := Fin.lt_def.2 (by omega)
  have hs2 : su l ≤ p := Fin.le_def.2 (by omega)
  rw [Fintype.prod_sum_type, Fintype.prod_sum_type]
  have eN : ∏ c : {i // i ∈ Ioc one p}, val w s (.inl c : Corner one p) ^
      (-(sgn w (.inl c : Corner one p) * expo (.inl c) ⟨l, hl⟩)) =
      (w.ext s (w.N (su l)) (qb (w.letter (su l))))⁻¹ := by
    rw [ext_of_not ((isTet_iff h _).1 (isTet_N hs1 hs2))]
    refine (prod_congr rfl fun i _ => ?_).trans ((prod_subtype_single
      (fun i => (s (w.N i) (qb (w.letter i)))⁻¹) (su l)).trans
        (if_pos (mem_Ioc.2 ⟨hs1, hs2⟩)))
    rw [val, sgn, expo, neg_mul, neg_neg, pw_zpow_eps]
    simp only [hpr i.1 (mem_Ioc.1 i.2).1]
    split_ifs <;> simp
  have eS : ∏ c : {i // i ∈ Ico one p}, val w s (.inr (.inl c) : Corner one p) ^
      (-(sgn w (.inr (.inl c) : Corner one p) * expo (.inr (.inl c)) ⟨l, hl⟩)) =
      w.ext s (w.S l) (qb (w.letter l)) := by
    rw [ext_of_not ((isTet_iff h _).1 (isTet_S h1 h2))]
    refine (prod_congr rfl fun i _ => ?_).trans ((prod_subtype_single
      (fun i => s (w.S i) (qb (w.letter i))) l).trans (if_pos hl))
    rw [val, sgn, expo, neg_mul, neg_neg, pw_zpow_eps]
    split_ifs <;> simp
  have eI : ∏ c : {i // i ∈ Ioo one p}, val w s (.inr (.inr c) : Corner one p) ^
      (-(sgn w (.inr (.inr c) : Corner one p) * expo (.inr (.inr c)) ⟨l, hl⟩)) =
      w.ext s (w.I l) (qa (w.letter l)) *
        (w.ext s (w.I (su l)) (qa (w.letter (su l))))⁻¹ := by
    have e : ∀ r, (if r ∈ Ioo one p then s (w.I r) (qa (w.letter r)) else 1) =
        w.ext s (w.I r) (qa (w.letter r)) := fun r => by
      split_ifs with hr
      · have := mem_Ioo.1 hr
        rw [ext_of_not ((isTet_iff h _).1 (isTet_I this.1 this.2))]
      · rw [ext_of_removed (removed_I h fun hc => hr (mem_Ioo.2 hc))]
    rw [← e l, ← e (su l), ← prod_subtype_single (s := Ioo one p)
      (fun i => s (w.I i) (qa (w.letter i))) l, ← prod_subtype_single (s := Ioo one p)
      (fun i => s (w.I i) (qa (w.letter i))) (su l), ← prod_inv_distrib, ← prod_mul_distrib]
    refine prod_congr rfl fun i _ => ?_
    rw [val, sgn, expo, ← mul_neg, pw_zpow_eps]
    simp only [hpr i.1 (mem_Ioo.1 i.2).1]
    split_ifs <;> simp
  rw [eN, eS, eI, seg, upper, lower, div_eq_mul_inv, mul_inv]
  ac_rfl

theorem seg_out [DecidablePred w.Removed] (h : w.Mixed one p)
    (s : Fin (n + 1) × Fin 4 → Fin 3 → M) {i : Fin (n + 1)} (hi : i ∉ Ico one p) :
    w.seg s i = 1 := by
  have hi : ¬ (one ≤ i ∧ i < p) := fun hc => hi (mem_Ico.2 hc)
  have h1 := h.one_val
  have h2 := h.p_val
  have h3 := i.isLt
  have hs : ¬ (one < su i ∧ su i ≤ p) := by
    simp only [Fin.le_def, Fin.lt_def, su] at hi ⊢; omega
  rw [seg, upper, lower, ext_of_removed (removed_S h hi),
    ext_of_removed (removed_I h fun a => hi ⟨a.1.le, a.2⟩), ext_of_removed (removed_N h hs),
    ext_of_removed (removed_I h fun a => hs ⟨a.1, a.2.le⟩), mul_one, div_one]

/-- The arcs: the labels `U a` with `a < p`. -/
abbrev Arc (p : Fin (n + 1)) := {a : Fin (n + 1) // a < p}

/-- The arc below the segment `i`, on the under-strand of the crossing `i + 1`. -/
def tgt (h : w.Mixed one p) (i : Seg one p) : Arc p :=
  ⟨w.underAt p (su i.1), used_under h (Fin.le_def.2 (by
    have := Fin.lt_def.1 (mem_Ico.1 i.2).2; simp only [su]; omega))⟩

/-- The arc above the segment `i`, on the over-strand of the crossing `i`. -/
def src (h : w.Mixed one p) (i : Seg one p) : Arc p :=
  ⟨w.overAt i.1, used_over (one := one) (h.zero_lt_one.trans_le (mem_Ico.1 i.2).1) (mem_Ico.1 i.2).2.le⟩

/-- **The arc equations as quotients along the arc graph.** -/
theorem edgeProd_U_inc [DecidablePred w.Removed] (h : w.Mixed one p)
    {s : Fin (n + 1) × Fin 4 → Fin 3 → M} {c : M}
    (hc : c * c = 1) (hs : ∀ x, ¬ w.Removed x → s x 0 * (s x 1 * s x 2) = c)
    (hz : w.Reduced one p fun x => s x 0) (a : Arc p) :
    w.edgeProd one p s (U a.1) =
      (∏ j ∈ Icc one p, (if w.underAt p j = a.1 then c else 1) *
        (if w.overAt j = a.1 then c else 1)) *
      ∏ i : Seg one p, w.seg s i.1 ^ inc (src h) (tgt h) a i := by
  have h1 := h.one_val
  have h2 := h.p_val
  have hU : ∏ j ∈ Icc one p, (if w.underAt p j = a.1 then w.seg s (pr j) else 1) =
      ∏ i ∈ Ico one p, if w.underAt p (su i) = a.1 then w.seg s i else 1 := by
    have e := prod_pr_eq_prod_su (fun i j => if j ∈ Icc one p then
      (if w.underAt p j = a.1 then w.seg s i else 1) else 1)
      (if_neg fun hc => absurd (mem_Icc.1 hc).1 (not_le.2 h.zero_lt_one))
      (if_neg fun hc => absurd (mem_Icc.1 hc).2 (not_le.2 (Fin.lt_def.2 (by
        rw [Fin.val_last]; omega))))
    rw [prod_ite_mem, univ_inter] at e
    rw [e]
    refine (prod_subset (subset_univ (Ico one p)) fun i _ hi => ?_).symm.trans
      (prod_congr rfl fun i hi => if_pos ?_)
    · simp only [seg_out h s hi, ite_self]
    · have := Fin.lt_def.1 (mem_Ico.1 hi).2
      have h4 := Fin.le_def.1 (mem_Ico.1 hi).1
      exact mem_Icc.2 ⟨Fin.le_def.2 (by simp only [su]; omega), Fin.le_def.2 (by
        simp only [su]; omega)⟩
  have hO : ∏ j ∈ Icc one p, (if w.overAt j = a.1 then (w.seg s j)⁻¹ else 1) =
      ∏ i ∈ Ico one p, if w.overAt i = a.1 then (w.seg s i)⁻¹ else 1 :=
    (prod_subset Ico_subset_Icc_self fun i _ hi => by
      rw [seg_out h s hi, inv_one, ite_self]).symm
  have hsplit : ∀ (P : Prop) [Decidable P] (g : M),
      (if P then c * g else 1) = (if P then c else 1) * (if P then g else 1) := fun P _ g =>
    (ite_mul_ite P c g).symm
  rw [edgeProd_U h hc hs hz]
  simp only [hsplit]
  have hr : ∏ i : Seg one p, w.seg s i.1 ^ inc (src h) (tgt h) a i =
      ∏ i ∈ Ico one p, (if w.underAt p (su i) = a.1 then w.seg s i else 1) *
        (if w.overAt i = a.1 then (w.seg s i)⁻¹ else 1) := by
    rw [← prod_coe_sort (Ico one p)]
    refine prod_congr rfl fun i _ => ?_
    simp only [inc, src, tgt, Subtype.ext_iff]
    split_ifs <;> simp
  rw [hr, prod_mul_distrib (s := Ico one p), ← hU, ← hO]
  simp only [prod_mul_distrib]
  ac_rfl

end Group

section Ring

variable {k A : Type*} [CommRing k] [CommRing A] [Algebra k A]

/-- **Shape parameters** `z, z' = (1 - z)⁻¹, z'' = 1 - z⁻¹` in a commutative ring. -/
structure IsShape (t : Fin 3 → Aˣ) : Prop where
  one : (↑(t 1)⁻¹ : A) = 1 - t 0
  two : (t 2 : A) = 1 - ↑(t 0)⁻¹

theorem IsShape.prod {t : Fin 3 → Aˣ} (ht : IsShape t) : t 0 * (t 1 * t 2) = -1 := by
  refine Units.ext ?_
  have h1 : (t 1 : A) * ↑(t 1)⁻¹ = 1 := Units.mul_inv _
  have h0 : (t 0 : A) * ↑(t 0)⁻¹ = 1 := Units.mul_inv _
  rw [ht.one] at h1
  push_cast
  rw [ht.two]
  linear_combination (-(t 1 : A)) * h0 - h1

/-- The values `1 - m` of the potential at the corners. -/
theorem val_eq {s : Fin (n + 1) × Fin 4 → Fin 3 → Aˣ} {x : Fin (n + 1) → Aˣ}
    (h : w.Mixed one p) (hs : ∀ y, ¬ w.Removed y → IsShape (s y))
    (hx : w.Param one p (fun y => s y 0) x) (c : Corner one p) :
    ((val w s c : Aˣ) : A) = 1 - monomial (fun l : Seg one p => x l.1) (expo c) := by
  have hmon : ∀ (r : Fin (n + 1)) (hr : r ∈ Ico one p) (k : ℤ),
      ∏ l : Seg one p, x l.1 ^ (if l.1 = r then k else 0) = x r ^ k := fun r hr k => by
    rw [prod_eq_single (⟨r, hr⟩ : Seg one p)]
    · rw [if_pos rfl]
    · intro l _ hl; rw [if_neg fun e => hl (Subtype.ext e), zpow_zero]
    · intro hc; exact absurd (mem_univ _) hc
  have hpr : ∀ i, one < i → i ≤ p → pr i ∈ Ico one p := fun i a b => by
    have h1 := h.one_val
    have a := Fin.lt_def.1 a; have b := Fin.le_def.1 b
    refine mem_Ico.2 ⟨Fin.le_def.2 ?_, Fin.lt_def.2 ?_⟩ <;> simp only [pr] <;> omega
  rcases c with ⟨i, hi⟩ | ⟨i, hi⟩ | ⟨i, hi⟩
  · obtain ⟨a, b⟩ := mem_Ioc.1 hi
    have ht := hs _ ((isTet_iff h _).1 (isTet_N a b))
    have hz : s (w.N i) 0 = pw (w.letter i) (x (pr i)) := hx.north i a b
    simp only [val, monomial, expo]
    rw [hmon _ (hpr i a b), zpow_neg_one]
    generalize w.letter i = b at *
    cases b
    · exact ht.one.trans (by rw [hz]; rfl)
    · exact ht.two.trans (by rw [hz]; rfl)
  · obtain ⟨a, b⟩ := mem_Ico.1 hi
    have ht := hs _ ((isTet_iff h _).1 (isTet_S a b))
    have hz : s (w.S i) 0 = pw (w.letter i) (x i)⁻¹ := hx.south i a b
    simp only [val, monomial, expo]
    rw [hmon _ hi, zpow_one]
    generalize w.letter i = b at *
    cases b
    · exact ht.one.trans (by rw [hz]; simp [pw])
    · exact ht.two.trans (by rw [hz]; simp [pw])
  · obtain ⟨a, b⟩ := mem_Ioo.1 hi
    have ht := hs _ ((isTet_iff h _).1 (isTet_I a b))
    have hz : s (w.I i) 0 = pw (w.letter i) (x i / x (pr i)) := hx.inner i a b
    have hm : monomial (fun l : Seg one p => x l.1) (expo (.inr (.inr ⟨i, hi⟩))) =
        x i / x (pr i) := by
      simp only [monomial, expo, zpow_sub, prod_mul_distrib, prod_inv_distrib]
      rw [hmon _ (mem_Ico.2 ⟨a.le, b⟩), hmon _ (hpr i a b.le), zpow_one, zpow_one, div_eq_mul_inv]
    rw [hm]
    simp only [val]
    generalize w.letter i = b at *
    cases b
    · refine Eq.trans ?_ (ht.two.trans (by rw [hz]; simp [pw]))
      exact congrArg Units.val (inv_inv _)
    · exact ht.one.trans (by rw [hz]; rfl)

/-- **The Hessian** `x_j ∂_j (x_i ∂_i V)` of the potential, as a linear map. -/
def hessian (w : Word n) (s : Fin (n + 1) × Fin 4 → Fin 3 → Aˣ) (x : Fin (n + 1) → Aˣ) :
    (Seg one p → A) →ₗ[A] Seg one p → A :=
  LinearMap.pi fun i => ∑ j, (∑ c : Corner one p, (sgn w c : A) * expo c i * expo c j *
    monomial (fun l : Seg one p => x l.1) (expo c) * ↑(val w s c)⁻¹) • LinearMap.proj j

/-- **Garoufalidis–Yoon, Lemma 4.8**, in logarithmic form and in the segment variables. Let the
tetrahedra have shape parameters given by the segment variables `x`. If the arc graph is
connected, the logarithmic Jacobian of the arc equations, without the one of the arc `r`, has the
determinant of the Hessian of the potential, up to sign. -/
theorem exists_det_arc_eq_hessian [DecidablePred w.Removed] (h : w.Mixed one p)
    {s : Fin (n + 1) × Fin 4 → Fin 3 → Aˣ} {x : Fin (n + 1) → Aˣ}
    (hs : ∀ y, ¬ w.Removed y → IsShape (s y)) (hx : w.Param one p (fun y => s y 0) x)
    (d : Seg one p → Derivation k A A)
    (hd : ∀ j l : Seg one p, d j (x l.1) = if j = l then 1 else 0)
    {r : Arc p} (e : Seg one p ≃ {a : Arc p // a ≠ r})
    (hconn : ∀ a, Relation.EqvGen (fun a b => ∃ j, src h j = a ∧ tgt h j = b) r a) :
    ∃ ε : ℤˣ, LinearMap.det (logJac (fun j : Seg one p => (x j.1 : A) • d j)
        fun i => w.edgeProd one p s (U (e i).1.1)) =
      ((ε : ℤ) : A) * LinearMap.det (hessian (one := one) (p := p) w s x) := by
  have hc : (-1 : Aˣ) * -1 = 1 := by rw [neg_mul_neg, one_mul]
  obtain ⟨ε, hε⟩ := exists_det_logJac_incidence (src h) (tgt h) e hconn
    (fun j : Seg one p => (x j.1 : A) • d j) (fun i => w.seg s i.1)
    (fun a => w.edgeProd one p s (U a.1))
    (fun a => ∏ j ∈ Icc one p, (if w.underAt p j = a.1 then -1 else 1) *
      (if w.overAt j = a.1 then -1 else 1))
    (fun i a => by
      have key : ∀ D : Derivation k A A, ∀ u v : Aˣ, D u = 0 → D v = 0 → D ↑(u * v) = 0 :=
        fun D u v hu hv => by rw [Units.val_mul, Derivation.leibniz, hu, hv]; simp
      have h1 : ∀ D : Derivation k A A, D ((1 : Aˣ) : A) = 0 := fun D => D.map_one_eq_zero
      have h2 : ∀ D : Derivation k A A, D ((-1 : Aˣ) : A) = 0 := fun D => by
        rw [Units.val_neg, map_neg, h1, neg_zero]
      refine prod_induction _ (fun u : Aˣ => ((x i.1 : A) • d i) (u : A) = 0) (key _) (h1 _)
        fun j _ => key _ _ _ ?_ ?_ <;> split_ifs <;> first | exact h1 _ | exact h2 _)
    (edgeProd_U_inc h hc (fun y hy => (hs y hy).prod) hx.reduced)
  refine ⟨ε, hε.trans (congrArg _ (congrArg _ ?_))⟩
  refine LinearMap.ext fun v => funext fun i => ?_
  rw [logJac_apply, hessian, LinearMap.pi_apply, LinearMap.sum_apply]
  refine sum_congr rfl fun j _ => ?_
  rw [LinearMap.smul_apply, LinearMap.proj_apply, smul_eq_mul, logD_smul, ← crit_eq_seg h s i]
  exact congrArg (· * v j) (logJac_critical_eq_hessian d (fun l : Seg one p => x l.1) hd expo
    (sgn w) (val w s) (val_eq h hs hx) i j)

end Ring

end Word

end QOU.Core.OctahedralGluing
