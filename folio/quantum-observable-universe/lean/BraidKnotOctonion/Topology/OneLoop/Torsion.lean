import BraidKnotOctonion.Topology.OneLoop.HessianRecursion
import BraidKnotOctonion.Topology.OneLoop.TorsionValue
import QOU.Core.TwoBridgeRegions

/-!
# The 1-loop invariant of a 2-bridge knot is the adjoint torsion

Ohtsuki and Takata (*On the Kashaev invariant and the twisted Reidemeister torsion of two-bridge knots*, Geom. Topol. 19
(2015)), Theorem 1.1, for the segment variables of a 2-bridge word, over any commutative ring:

* `Word.exists_hasInvTorsion_omega`: at a solution of the gluing equations and the meridian equation, the segment
  variables give a representation of the knot group with a parabolic meridian, and `Ω₁ Ω₂ det (Hessian)` is
  `± 2 / τ`, where `τ` is the torsion of the adjoint complex of Dehn's presentation;
* `Word.exists_hasInvTorsion_oneLoop`: so the determinant of the 1-loop invariant is `± (2 / τ) ∏ ζ ^ f`, for every
  flattening `f`.

The proof is not the one of that paper, which compares two products of matrices by an induction with four cases. Here
both sides are the derivative of the last segment variable with respect to the first one.

`Word.strand_ne_of_isKnot` is the only place where the closure has to be a knot: the strand that ends at the last
crossing in the middle is not the one that starts there.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.CrushedGluing Diagram Finset OneLoopTorsion DualNumber

namespace Word

variable {n : ℕ} {w : Word n} {one p : Fin (n + 1)}

/-! ## The strands of a knot -/

theorem strand_injective (w : Word n) (i : ℕ) : Function.Injective (w.strand i) := by
  induction i with
  | zero => exact Function.injective_id
  | succ i ih => exact ih.comp (Equiv.injective _)

theorem strand_succ_none (w : Word n) (i : ℕ) :
    w.strand (i + 1) none = w.strand i (some (w.lt (i + 1))) := by simp [strand]

theorem strand_succ_self (w : Word n) (i : ℕ) :
    w.strand (i + 1) (some (w.lt (i + 1))) = w.strand i none := by simp [strand]

/-- An outer strand does not change at the crossings with the other letter. -/
theorem strand_const (w : Word n) {b : Bool} {i : ℕ} : ∀ j, i ≤ j →
    (∀ m, i < m → m ≤ j → w.lt m ≠ b) → w.strand j (some b) = w.strand i (some b) := by
  intro j hij
  induction j, hij using Nat.le_induction with
  | base => intro _; rfl
  | succ j hj ih =>
    intro h
    have hb := h (j + 1) (by omega) le_rfl
    rw [← ih fun m a c => h m a (by omega)]
    change w.strand j (Equiv.swap none (some (w.lt (j + 1))) (some b)) = _
    rw [Equiv.swap_apply_of_ne_of_ne (by simp) (by simpa using hb.symm)]

/-- The strand at a half-edge, named by its place below the crossing `0`. -/
def edgeStrand (w : Word n) (x : Fin (n + 1) × Fin 4) : Option Bool :=
  w.strand x.1.val (if x.2.val % 2 = 1 then none else some (w.letter x.1))

/-- **In a knot the middle strand does not close up**: the strand that arrives in the middle at the last crossing
is not the one that starts in the middle below the crossing `0`. -/
theorem strand_ne_of_isKnot (h : w.Mixed one p) (hk : w.diagram.IsKnot) : w.strand p.val none ≠ none := by
  intro hp
  have h1 := h.one_val
  have h2 := h.p_val
  have hln : w.lt (p.val + 1) = w.letter (Fin.last n) := by
    rw [h2]; exact w.lt_val (Fin.last n)
  have hinj : ∀ i q, w.strand i q = none → ∀ q', q' ≠ q → w.strand i q' ≠ none := fun i q hq q' hne e =>
    hne (w.strand_injective i (e.trans hq.symm))
  -- The last level.
  have hl1 : w.strand n (some (w.letter (Fin.last n))) = none := by
    have := w.strand_succ_self p.val
    rw [hln, h2] at this
    rw [this, hp]
  -- The property of being this strand is constant along the diagram.
  have hseg : ∀ d, (w.edgeStrand d = none ↔ w.edgeStrand (w.diagram.opp d) = none) := by
    have o1 : ∀ b, (half b false 1).val % 2 = 1 := by decide
    have o2 : ∀ b, (half b true 1).val % 2 = 0 := by decide
    have o3 : ∀ b, (half b false (outerCol b)).val % 2 = 0 := by decide
    have o4 : ∀ b, (half b true (outerCol b)).val % 2 = 1 := by decide
    refine w.forall_segments (P := fun d e => (w.edgeStrand d = none ↔ w.edgeStrand e = none))
      (fun d e hd => hd.symm) (fun i j hij => ?_) (fun i j hij => ?_) (fun t ht hmin => ?_)
      (fun t ht hmax => ?_) ?_
    · have : w.edgeStrand (j, half (w.letter j) true 1) =
          w.edgeStrand (i, half (w.letter i) false 1) := by
        simp only [edgeStrand, o1, o2, zero_ne_one, if_true, if_false]
        rw [← strand_succ_self, hij, lt_val]
      beta_reduce; rw [this]
    · have : w.edgeStrand (j, half (w.letter i) true (outerCol (w.letter i))) =
          w.edgeStrand (i, half (w.letter i) false (outerCol (w.letter i))) := by
        simp only [edgeStrand, o3, o4, zero_ne_one, if_true, if_false]
        obtain ⟨a, b, c⟩ := hij
        have a := Fin.lt_def.1 a
        obtain ⟨k, hk⟩ := Nat.exists_eq_succ_of_ne_zero (show j.val ≠ 0 by omega)
        rw [hk, strand_succ_none, ← Nat.succ_eq_add_one, ← hk, lt_val, b]
        refine w.strand_const k (by omega) fun m d e hm => ?_
        have hm' : w.letter ⟨m, by omega⟩ = w.letter i := by rw [← hm]; exact (w.lt_val ⟨m, _⟩).symm
        have := Fin.le_def.1 (c ⟨m, by omega⟩ (Fin.lt_def.2 d) hm')
        simp at this; omega
      beta_reduce; rw [this]
    · have ht0 : t.val ≠ 0 := fun e => by
        have : t = 0 := Fin.ext e
        rw [this, w.first] at ht; exact absurd ht (by decide)
      obtain ⟨k, hk⟩ := Nat.exists_eq_succ_of_ne_zero ht0
      have e1 : w.edgeStrand (0, 0) = some false := by
        simp [edgeStrand, strand, w.first]
      have e2 : w.edgeStrand (t, 1) = some true := by
        change w.strand t.val none = _
        rw [hk, strand_succ_none, ← Nat.succ_eq_add_one, ← hk, lt_val, ht]
        refine (w.strand_const k (Nat.zero_le _) fun m d e hm => ?_).trans rfl
        have hm' : w.letter ⟨m, by omega⟩ = true := by rw [← hm]; exact (w.lt_val ⟨m, _⟩).symm
        have := Fin.le_def.1 (hmin ⟨m, by omega⟩ hm')
        simp at this; omega
      beta_reduce; rw [e1, e2]; simp
    · have e1 : w.edgeStrand (Fin.last n, 3) ≠ none := by
        rw [show w.edgeStrand (Fin.last n, 3) = w.strand n none by simp [edgeStrand]]
        exact hinj n _ hl1 _ (by simp)
      have e2 : w.edgeStrand (t, half (w.letter t) false (outerCol (w.letter t))) ≠ none := by
        simp only [edgeStrand, o3, zero_ne_one, if_false]
        rw [ht, ← w.strand_const (b := !w.letter (Fin.last n)) n (by omega) fun m d e hm => ?_]
        · exact hinj n _ hl1 _ (by simp)
        · have hm' : w.letter ⟨m, by omega⟩ = !w.letter (Fin.last n) := by
            rw [← hm]; exact (w.lt_val ⟨m, _⟩).symm
          have := Fin.le_def.1 (hmax ⟨m, by omega⟩ hm')
          simp at this; omega
      exact iff_of_false e1 e2
    · have e1 : w.edgeStrand Word.cut = none := by simp [edgeStrand, Word.cut, strand]
      have e2 : w.edgeStrand (Fin.last n, half (w.letter (Fin.last n)) false w.free) = none := by
        have hf : w.free = outerCol (w.letter (Fin.last n)) := by
          unfold free; cases w.letter (Fin.last n) <;> rfl
        rw [hf]
        simp only [edgeStrand, o3, zero_ne_one, if_false]
        exact hl1
      beta_reduce; rw [e1, e2]
  have hstep : ∀ x y, w.diagram.StrandStep x y → (w.edgeStrand x = none ↔ w.edgeStrand y = none) := by
    rintro x y (rfl | rfl)
    · exact hseg x
    · have : ∀ k : Fin 4, (k + 2).val % 2 = k.val % 2 := by decide
      simp only [edgeStrand, this]
  have hall : ∀ x y, Relation.EqvGen w.diagram.StrandStep x y →
      (w.edgeStrand x = none ↔ w.edgeStrand y = none) := fun x y hxy => by
    induction hxy with
    | rel x y h => exact hstep x y h
    | refl x => rfl
    | symm x y _ ih => exact ih.symm
    | trans x y z _ _ ih ih' => exact ih.trans ih'
  have := (hall _ _ (hk (0, 1) (0, 0))).1 (by simp [edgeStrand, strand])
  simp [edgeStrand, strand] at this

/-! ## The torsion -/

variable {A : Type*} [CommRing A]

/-- The value of `HasInvTorsion` is only defined up to sign. -/
theorem hasInvTorsion_sign {ι κ μ : Type*} [Fintype ι] [DecidableEq ι] [Fintype μ] [DecidableEq μ]
    {d₀ : (μ → A) →ₗ[A] ι → A} {d₁ : (ι → A) →ₗ[A] κ → A} {lam : (ι → A) →ₗ[A] A}
    {phi : (κ → A) →ₗ[A] A} {c t : A} (u : ℤˣ) (h : HasInvTorsion d₀ d₁ lam phi c t) :
    HasInvTorsion d₀ d₁ lam phi c (((u : ℤ) : A) * t) := fun e => by
  obtain ⟨v, hv⟩ := h e
  refine ⟨v * u, fun pi z => (hv pi z).trans ?_⟩
  have hu : ((u : ℤ) : A) * ((u : ℤ) : A) = 1 := by
    rw [← Int.cast_mul, ← Units.val_mul, Int.units_mul_self]; simp
  push_cast
  linear_combination (-(((v : ℤ) : A) * t * LinearMap.det (pi ∘ₗ d₀) * phi z)) * hu

section Solution

variable [DecidablePred w.Removed] {s : Fin (n + 1) × Fin 4 → Fin 3 → Aˣ} {x : Fin (n + 1) → Aˣ}

/-- **Ohtsuki–Takata, Theorem 1.1, over every commutative ring.** Let the shape parameters `s`, given by the segment
variables `x`, solve the gluing equations of a 2-bridge knot. Then `x` gives labels of the regions by matrices of
determinant
`1` with Dehn's relations, so a representation of the knot group, and `Ω₁ Ω₂ det (Hessian)` is `± 2 / τ`, for the
torsion
`τ` of the adjoint complex, when the strand enters the open diagram at the bottom. -/
theorem exists_hasInvTorsion_omega (h : w.Mixed one p) (hk : w.diagram.IsKnot)
    (hs : ∀ y, ¬ w.Removed y → IsShape (s y)) (hx : w.Param one p (fun y => s y 0) x)
    (hU : ∀ a : Arc p, w.edgeProd one p s (EdgeName.U a.1) = 1)
    {down : Fin (n + 1) → Bool} (h0 : down 0 = false) (hp : down p = false) :
    w.Dehn (w.holonomy (segVal p x)) ∧ ∃ c, w.strand p.val none = some c ∧
      HasInvTorsion (dZero (w.holonomy (segVal p x))) (w.dOne (w.holonomy (segVal p x)))
        (meridianForm (w.holonomy (segVal p x)))
        (w.torus c merB (para (startZ w.lt (segVal p x)) 0)) 2
        (omegaOne one p (fun i => (x i)⁻¹) * ↑(omegaTwo one p (fun i => (x i)⁻¹) down) *
          LinearMap.det (hessian (one := one) (p := p) w s x)) := by
  have h1 := h.one_val
  have h2 := h.p_val
  have h3 := Fin.lt_def.1 h.one_lt
  have hv := val_eq h hs hx
  have hE : ∀ l : Seg one p, ∏ c, val w s c ^ (-(sgn w c * expo c l)) = 1 := fun l => by
    rw [crit_eq_seg h s l]
    exact seg_eq_one h hk hs hx hU l.1 (mem_Ico.1 l.2).1 (mem_Ico.1 l.2).2
  have hrec := isRec_segVal x h hv hE
  refine ⟨w.dehn_holonomy h2 (by omega) hrec (segVal_p x), ?_⟩
  obtain ⟨y, hy, hb, hy1⟩ := exists_dual hrec fun i a b => by
    have hi : (⟨i + 1, by omega⟩ : Fin (n + 1)) ∈ Ioo one p :=
      mem_Ioo.2 ⟨Fin.lt_def.2 (by simp; omega), Fin.lt_def.2 b⟩
    have hu := hv (.inr (.inr ⟨_, hi⟩))
    rw [monomial_I x h] at hu
    have e1 := segVal_of_lt x (p := p) (i := ⟨i, by omega⟩) (Fin.lt_def.2 (by simp; omega))
    have e2 := segVal_of_lt x (p := p) (i := ⟨i + 1, by omega⟩) (Fin.lt_def.2 b)
    simp only at e1 e2
    rw [e1, e2]
    have hpr : pr (⟨i + 1, by omega⟩ : Fin (n + 1)) = ⟨i, by omega⟩ := Fin.ext rfl
    simp only [hpr] at hu
    have : (x ⟨i, by omega⟩ : A) - x ⟨i + 1, by omega⟩ =
        ↑(x ⟨i, by omega⟩ * val w s (.inr (.inr ⟨_, hi⟩) : Corner one p)) := by
      rw [Units.val_mul, hu, mul_sub, mul_one, ← Units.val_mul, mul_div_cancel]
    rw [this]; exact Units.isUnit _
  obtain ⟨c, hc⟩ := Option.ne_none_iff_exists'.1 (strand_ne_of_isKnot h hk)
  refine ⟨c, hc, ?_⟩
  have ht := w.hasInvTorsion_holonomy h2 (by omega) hy
    ((hb _ (by omega) le_rfl).trans (segVal_p x)) hy1 hc
  have hz : startZ w.lt (fun i => (y i).fst) = startZ w.lt (segVal p x) := by
    simp only [startZ, hb 1 le_rfl (by omega)]
  have hh : w.holonomy (fun i => (y i).fst) = w.holonomy (segVal p x) := by
    simp only [holonomy, hz]
  rw [hh, hz] at ht
  obtain ⟨u, hu⟩ := exists_omegaOne_det_hessian h hv hy hb hy1
  rw [omegaTwo_of_up h _ h0 hp, Units.val_one, mul_one, hu]
  exact hasInvTorsion_sign u ht

variable {k B : Type*} [CommRing k] [Algebra k A] [CommRing B]

/-- The determinant of the Hessian at a solution. -/
theorem map_det_hessian (ev : A →+* B) (s : Fin (n + 1) × Fin 4 → Fin 3 → Aˣ) (x : Fin (n + 1) → Aˣ) :
    ev (LinearMap.det (hessian (one := one) (p := p) w s x)) =
      LinearMap.det (hessian (one := one) (p := p) w
        (fun y q => Units.map (ev : A →* B) (s y q)) fun i => Units.map (ev : A →* B) (x i)) := by
  have hpw : ∀ (b : Bool) (u : Aˣ), pw b (Units.map (ev : A →* B) u) =
      Units.map (ev : A →* B) (pw b u) := fun b u => by cases b <;> simp [pw]
  have hval : ∀ c : Corner one p, val w (fun y q => Units.map (ev : A →* B) (s y q)) c =
      Units.map (ev : A →* B) (val w s c) := by
    rintro (c | c | c) <;> simp only [val, hpw, ← map_inv]
  refine map_det_eq_of_single ev _ _ fun i j => ?_
  simp only [hessian,
    LinearMap.pi_apply, LinearMap.sum_apply, LinearMap.smul_apply, LinearMap.proj_apply, smul_eq_mul,
    map_sum, map_mul, map_intCast, hval, ← map_inv, monomial, ← map_zpow, ← map_prod]
  refine sum_congr rfl fun l _ => ?_
  congr 1
  rw [Pi.single_apply, Pi.single_apply]; split_ifs <;> simp

/-- **The 1-loop invariant is the torsion.** Let the shape parameters be functions of the segment variables, with the
derivations `d j = ∂ / ∂ x_j`, and let `ev` be the evaluation at a solution. For every flattening `f` the
determinant of the 1-loop invariant is `± t ∏ ζ ^ f`, where `t = 2 / τ` for the torsion `τ` of the adjoint complex of the representation at
the solution. So `δ = det / (2 ∏ ζ ^ f)` is `± 1 / τ`. -/
theorem exists_hasInvTorsion_oneLoop (h : w.Mixed one p) (hk : w.diagram.IsKnot)
    (hs : ∀ y, ¬ w.Removed y → IsShape (s y)) (hx : w.Param one p (fun y => s y 0) x)
    (d : Seg one p → Derivation k A A)
    (hd : ∀ j l : Seg one p, d j (x l.1) = if j = l then 1 else 0)
    {r : Arc p} (e : Seg one p ≃ {a : Arc p // a ≠ r}) (ev : A →+* B)
    (hU : ∀ a : Arc p, Units.map (ev : A →* B) (w.edgeProd one p s (EdgeName.U a.1)) = 1)
    {f : Fin (n + 1) × Fin 4 → Fin 3 → ℤ} (hf : w.IsFlattening one p f)
    {down : Fin (n + 1) → Bool} (h0 : down 0 = false) (hp : down p = false) :
    let X : ℕ → B := segVal p fun i => Units.map (ev : A →* B) (x i)
    w.Dehn (w.holonomy X) ∧ ∃ c t, w.strand p.val none = some c ∧
      HasInvTorsion (dZero (w.holonomy X)) (w.dOne (w.holonomy X)) (meridianForm (w.holonomy X))
        (w.torus c merB (para (startZ w.lt X) 0)) 2 t ∧
      ev (LinearMap.det (oneLoopLin h s e)) = t * ev (zetaProd w s f) := by
  intro X
  let s' : Fin (n + 1) × Fin 4 → Fin 3 → Bˣ := fun y q => Units.map (ev : A →* B) (s y q)
  let x' : Fin (n + 1) → Bˣ := fun i => Units.map (ev : A →* B) (x i)
  have hinv : ∀ u : Aˣ, (↑(Units.map (ev : A →* B) u)⁻¹ : B) = ev ↑u⁻¹ := fun u => by
    rw [← map_inv]; rfl
  have hs' : ∀ y, ¬ w.Removed y → IsShape (s' y) := fun y hy =>
    ⟨by rw [hinv, (hs y hy).one, map_sub, map_one]; rfl, by
      rw [hinv]; exact (congrArg ev (hs y hy).two).trans (by rw [map_sub, map_one])⟩
  have hpw : ∀ (b : Bool) (u : Aˣ), Units.map (ev : A →* B) (pw b u) =
      pw b (Units.map (ev : A →* B) u) := fun b u => by cases b <;> simp [pw]
  have hx' : w.Param one p (fun y => s' y 0) x' :=
    ⟨fun i a b => (congrArg _ (hx.north i a b)).trans (hpw _ _),
      fun i a b => (congrArg _ (hx.south i a b)).trans ((hpw _ _).trans (by rw [map_inv])),
      fun i a b => (congrArg _ (hx.inner i a b)).trans ((hpw _ _).trans (by rw [map_div]))⟩
  have hU' : ∀ a : Arc p, w.edgeProd one p s' (EdgeName.U a.1) = 1 := fun a =>
    (map_edgeProd (Units.map (ev : A →* B)) s _).symm.trans (hU a)
  obtain ⟨hr, c, hc, ht⟩ := exists_hasInvTorsion_omega h hk hs' hx' hU' h0 hp
  obtain ⟨u, hu⟩ := exists_det_oneLoop_eq_omega h hk hs hx d hd e ev hU hf h0 hp
  refine ⟨hr, c, _, hc, hasInvTorsion_sign u ht, ?_⟩
  have ho : ev (omegaOne one p fun i => (x i)⁻¹) = omegaOne one p fun i => (x' i)⁻¹ := by
    simp only [omegaOne, map_prod, map_sub, map_one]
    refine prod_congr rfl fun i _ => ?_
    simp only [x', ← map_inv, ← map_div]; rfl
  rw [hu, omegaTwo_of_up h _ h0 hp, omegaTwo_of_up h _ h0 hp]
  simp only [Units.val_one, mul_one, map_mul, ho, map_det_hessian]
  rfl

end Solution

end Word

end QOU.Core.OctahedralGluing
