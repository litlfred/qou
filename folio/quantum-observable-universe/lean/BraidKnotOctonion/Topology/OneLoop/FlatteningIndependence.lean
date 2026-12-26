import MathlibExt.OneLoopTorsion.Potential
import QOU.Core.TwoBridgePtolemy
import BraidKnotOctonion.Topology.OneLoop.OneLoopInvariant
import Mathlib.GroupTheory.QuotientGroup.Basic

/-!
# The 1-loop invariant does not depend on the flattening

For a 2-bridge knot, a solution of the gluing equations and the meridian equation of the collapsed
triangulation, and any two flattenings `f`, `f'`, we prove (`Word.zetaProd_flattening`)

  `∏ ζ^f = ± ∏ ζ^f'`.

Flattenings are the weak ones: no condition on a meridian (Yoon showed in general that the
condition of Dimofte–Garoufalidis can be dropped; Garoufalidis–Yoon, arXiv 2411.03801, §2.1). The proof is direct.
By `Word.ptol` the solution has Ptolemy coordinates `c`, so in each tetrahedron `ζ, ζ', ζ''` are
proportional to the products of `c` over the three pairs of opposite edges, up to sign. Hence
`∏ ζ^f` is, up to a factor without `f`, the product of the `c(e)` to the sum of `f` around `e`,
which is `2`.

With `Word.exists_det_oneLoop` this gives the 1-loop invariant for every flattening
(`Word.exists_det_oneLoop_flattening`). The parameters are units of any commutative ring.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.CrushedGluing Diagram Finset OneLoopTorsion

variable {A : Type*} [CommRing A]

/-! ## Units up to sign -/

/-- The units of a ring up to sign, written additively. -/
def Cls (A : Type*) [CommRing A] := Additive (Aˣ ⧸ Subgroup.zpowers (-1 : Aˣ))

instance : AddCommGroup (Cls A) :=
  inferInstanceAs (AddCommGroup (Additive (Aˣ ⧸ Subgroup.zpowers (-1 : Aˣ))))

/-- The class of a unit up to sign. -/
def cl (u : Aˣ) : Cls A := Additive.ofMul (QuotientGroup.mk u)

theorem cl_mul (u v : Aˣ) : cl (u * v) = cl u + cl v := rfl
theorem cl_one : cl (1 : Aˣ) = 0 := rfl
theorem cl_inv (u : Aˣ) : cl u⁻¹ = -cl u := rfl
theorem cl_zpow (u : Aˣ) (k : ℤ) : cl (u ^ k) = k • cl u := rfl

theorem cl_eq_iff {u v : Aˣ} : cl u = cl v ↔ v = u ∨ v = -u := by
  have h : cl u = cl v ↔ u⁻¹ * v ∈ Subgroup.zpowers (-1 : Aˣ) :=
    (Additive.ofMul.injective.eq_iff).trans QuotientGroup.eq
  rw [h, Subgroup.mem_zpowers_iff]
  constructor
  · rintro ⟨k, hk⟩
    rcases Int.even_or_odd k with hk' | hk'
    · rw [hk'.neg_one_zpow] at hk; exact Or.inl (inv_mul_eq_one.1 hk.symm).symm
    · obtain ⟨m, rfl⟩ := hk'
      rw [zpow_add, zpow_mul, zpow_ofNat, neg_one_sq, one_zpow, one_mul, zpow_one] at hk
      exact Or.inr (by rw [← mul_neg_one, hk, mul_inv_cancel_left])
  · rintro (rfl | rfl)
    · exact ⟨0, by simp⟩
    · exact ⟨1, by simp⟩

theorem cl_prod {ι : Type*} (s : Finset ι) (f : ι → Aˣ) : cl (∏ i ∈ s, f i) = ∑ i ∈ s, cl (f i) := by
  induction s using Finset.cons_induction with
  | empty => rfl
  | cons i s hi ih => rw [prod_cons, sum_cons, cl_mul, ih]

theorem cl_of_val {u v : Aˣ} (h : (v : A) = u ∨ (v : A) = -u) : cl u = cl v :=
  cl_eq_iff.2 (h.imp Units.ext fun h => Units.ext (by rw [h, Units.val_neg]))

namespace Word

/-! ## The critical point equations up to sign -/

/-- The equation of a segment between two crossings with the same letter. -/
theorem step_same {x a b e e' a' f : Aˣ} {X Y : A} (ha : (a : A) = 1 - x) (hb : (b : A) * x = x - 1)
    (he : (e : A) = 1 - x * Y) (he' : (e' : A) * x = x - X) (ha' : (a' : A) = 1 - X)
    (hf : (f : A) = Y - 1) (h : a * e' = b * e) : cl e' + cl x = cl e ∧ cl a' = cl x + cl f := by
  have h' : (a : A) * e' = b * e := by exact_mod_cast congrArg Units.val h
  have h1 : (e' : A) * x = -e := a.isUnit.mul_left_cancel (by
    linear_combination (x : A) * h' + (e : A) * hb + (e : A) * ha)
  refine ⟨?_, ?_⟩
  · rw [← cl_mul]; exact (cl_of_val (Or.inr (by rw [Units.val_mul]; exact h1))).symm
  · rw [← cl_mul]
    refine (cl_of_val (Or.inl ?_)).symm
    rw [Units.val_mul]
    linear_combination ha' - he' + h1 - he - (x : A) * hf

/-- The equation of a segment between two crossings with different letters. -/
theorem step_turn {x a b e e' a' f : Aˣ} {X Y : A} (ha : (a : A) = 1 - x) (hb : (b : A) * x = x - 1)
    (he : (e : A) = 1 - x * Y) (he' : (e' : A) * x = x - X) (ha' : (a' : A) = 1 - X)
    (hf : (f : A) = Y - 1) (h : a * b = e * e') :
    cl f + cl a + cl x = cl a' + cl e ∧ cl a + cl a = cl x + cl e + cl e' := by
  have h' : (a : A) * b = e * e' := by exact_mod_cast congrArg Units.val h
  have h1 : (a : A) * a = -(x * e * e') := by
    linear_combination (a : A) * ha + (-(x : A)) * h' + (a : A) * hb
  refine ⟨?_, ?_⟩
  · simp only [← cl_mul]
    refine cl_of_val (Or.inr ?_)
    simp only [Units.val_mul]
    linear_combination (e : A) * ha' - (e : A) * he' + (a : A) * (x : A) * hf + (a : A) * he +
      (-(e : A) - (a : A)) * ha + h1
  · simp only [← cl_mul]
    exact cl_of_val (Or.inr (by simp only [Units.val_mul]; rw [h1, neg_neg]))

/-- The parameters of a tetrahedron at the edges `qb` and `qa`, from the monomial `u`. -/
theorem IsShape.val_qb {t : Fin 3 → Aˣ} (ht : IsShape t) (b : Bool) {u : Aˣ} (hu : t 0 = pw b u) :
    ((pw b (t (qb b)) : Aˣ) : A) = 1 - ↑u⁻¹ := by
  cases b
  · exact ht.one.trans (by rw [hu]; rfl)
  · exact ht.two.trans (by rw [hu]; rfl)

theorem IsShape.val_qa {t : Fin 3 → Aˣ} (ht : IsShape t) (b : Bool) {u : Aˣ} (hu : t 0 = pw b u) :
    (((pw b (t (qa b)))⁻¹ : Aˣ) : A) = 1 - u := by
  cases b
  · refine (congrArg Units.val (inv_inv (t 2))).trans (ht.two.trans ?_)
    rw [hu]; exact congrArg (fun v : Aˣ => (1 : A) - v) (inv_inv u)
  · exact ht.one.trans (by rw [hu]; rfl)

variable {n : ℕ} {w : Word n} {one p : Fin (n + 1)}

section Classes

variable (w one p) (s : Fin (n + 1) × Fin 4 → Fin 3 → Aˣ) (x : Fin (n + 1) → Aˣ)

/-- `x_i` at the middle segments, `1` elsewhere. -/
def ux (i : Fin (n + 1)) : Aˣ := if one ≤ i ∧ i < p then x i else 1

/-- `1 - x_i` at the middle segments, `1` elsewhere. -/
def ua (i : Fin (n + 1)) : Aˣ :=
  if one ≤ i ∧ i < p then pw (w.letter i) (s (w.S i) (qb (w.letter i))) else 1

/-- `1 - x_i / x_{i-1}` at the inner corners, `1` elsewhere. -/
def ue (i : Fin (n + 1)) : Aˣ :=
  if one < i ∧ i < p then (pw (w.letter i) (s (w.I i) (qa (w.letter i))))⁻¹ else 1

end Classes

variable {s : Fin (n + 1) × Fin 4 → Fin 3 → Aˣ} {x : Fin (n + 1) → Aˣ}

theorem ua_val [DecidablePred w.Removed] (h : w.Mixed one p)
    (hs : ∀ y, ¬ w.Removed y → IsShape (s y)) (hx : w.Param one p (fun y => s y 0) x)
    {i : Fin (n + 1)} (h1 : one ≤ i) (hi : i < p) : (ua w one p s i : A) = 1 - x i := by
  rw [ua, if_pos ⟨h1, hi⟩,
    (hs _ ((isTet_iff h _).1 (isTet_S h1 hi))).val_qb _ (hx.south i h1 hi), inv_inv]

theorem ue_val [DecidablePred w.Removed] (h : w.Mixed one p)
    (hs : ∀ y, ¬ w.Removed y → IsShape (s y)) (hx : w.Param one p (fun y => s y 0) x)
    {i : Fin (n + 1)} (h1 : one < i) (hi : i < p) :
    (ue w one p s i : A) = 1 - x i * ↑(x (pr i))⁻¹ := by
  rw [ue, if_pos ⟨h1, hi⟩,
    (hs _ ((isTet_iff h _).1 (isTet_I h1 hi))).val_qa _ (hx.inner i h1 hi), div_eq_mul_inv,
    Units.val_mul]

/-- **The segment equations give the relations `Crit` between the classes.** -/
theorem crit_of_seg [DecidablePred w.Removed] (h : w.Mixed one p)
    (hs : ∀ y, ¬ w.Removed y → IsShape (s y)) (hx : w.Param one p (fun y => s y 0) x)
    (hseg : ∀ i, one ≤ i → i < p → w.seg s i = 1) :
    Crit w one p (fun i => cl (ux one p x i)) (fun i => cl (ua w one p s i))
      (fun i => cl (ux one p x (pr i)) + cl (ue w one p s i)) := by
  have h1 := h.one_val
  have n0 : ¬ (one ≤ (0 : Fin (n + 1)) ∧ (0 : Fin (n + 1)) < p) := fun hc =>
    absurd hc.1 (not_le.2 h.zero_lt_one)
  -- one step
  have key : ∀ k, one ≤ k → k < p → ∃ (b f : Aˣ) (X Y : A), (b : A) * x k = x k - 1 ∧
      (ue w one p s k : A) = 1 - x k * Y ∧ (ue w one p s (su k) : A) * x k = x k - X ∧
      (ua w one p s (su k) : A) = 1 - X ∧ (f : A) = Y - 1 ∧
      cl f = cl (ua w one p s (pr k)) - cl (ux one p x (pr k)) ∧
      (w.letter (su k) = w.letter k →
        ua w one p s k * ue w one p s (su k) = b * ue w one p s k) ∧
      (w.letter (su k) ≠ w.letter k →
        ua w one p s k * b = ue w one p s k * ue w one p s (su k)) := by
    intro k hk hkp
    have e := su_val h hkp
    have hpr := pr_su h hkp
    have b1 := Fin.le_def.1 hk
    have b2 := Fin.lt_def.1 hkp
    have hsk1 : one < su k := Fin.lt_def.2 (by omega)
    have hskp : su k ≤ p := Fin.le_def.2 (by omega)
    have hxx : (x k : A) * ↑(x k)⁻¹ = 1 := Units.mul_inv _
    have hN := (hs _ ((isTet_iff h _).1 (isTet_N hsk1 hskp))).val_qb _ (hx.north (su k) hsk1 hskp)
    rw [hpr] at hN
    have hX : ∃ X : A, (ue w one p s (su k) : A) * x k = x k - X ∧
        (ua w one p s (su k) : A) = 1 - X := by
      rcases hskp.eq_or_lt with hp | hp
      · refine ⟨0, ?_, ?_⟩
        · rw [ue, if_neg (fun hc => hc.2.ne hp), Units.val_one]; ring
        · rw [ua, if_neg (fun hc => hc.2.ne hp), Units.val_one]; ring
      · refine ⟨x (su k), ?_, ua_val h hs hx hsk1.le hp⟩
        rw [ue_val h hs hx hsk1 hp, hpr]
        linear_combination (-(x (su k) : A)) * hxx
    have hY : ∃ (f : Aˣ) (Y : A), (ue w one p s k : A) = 1 - x k * Y ∧ (f : A) = Y - 1 ∧
        cl f = cl (ua w one p s (pr k)) - cl (ux one p x (pr k)) := by
      rcases hk.eq_or_lt with rfl | hk1
      · refine ⟨-1, 0, ?_, by simp, ?_⟩
        · rw [ue, if_neg (fun hc => lt_irrefl _ hc.1), Units.val_one]; ring
        · rw [pr_one h, ua, if_neg n0, ux, if_neg n0, sub_self]
          exact cl_eq_iff.2 (Or.inr (neg_neg 1).symm)
      · have c1 := Fin.lt_def.1 hk1
        have hpk1 : one ≤ pr k := Fin.le_def.2 (by simp only [pr]; omega)
        have hpkp : pr k < p := Fin.lt_def.2 (by simp only [pr]; omega)
        refine ⟨ua w one p s (pr k) * (x (pr k))⁻¹, ↑(x (pr k))⁻¹, ue_val h hs hx hk1 hkp, ?_, ?_⟩
        · have : (x (pr k) : A) * ↑(x (pr k))⁻¹ = 1 := Units.mul_inv _
          rw [Units.val_mul, ua_val h hs hx hpk1 hpkp]
          linear_combination -this
        · rw [cl_mul, cl_inv, ux, if_pos ⟨hpk1, hpkp⟩, sub_eq_add_neg]
    obtain ⟨X, hX1, hX2⟩ := hX
    obtain ⟨f, Y, hY1, hY2, hY3⟩ := hY
    -- the segment equation in the classes
    have hE : ∀ i, (one < i ∧ i < p ∨ ¬ (one < i ∧ i < p)) →
        w.ext s (w.I i) (qa (w.letter i)) = pw (w.letter i) (ue w one p s i)⁻¹ := fun i _ => by
      by_cases hi : one < i ∧ i < p
      · rw [ue, if_pos hi, inv_inv, pw_pw, ext_of_not ((isTet_iff h _).1 (isTet_I hi.1 hi.2))]
      · rw [ue, if_neg hi, inv_one, ext_of_removed (removed_I h hi)]
        cases w.letter i
        · exact inv_one.symm
        · rfl
    have hsk := hseg k hk hkp
    rw [seg, div_eq_one, upper, lower, hE k (em _), hE (su k) (em _),
      ext_of_not ((isTet_iff h _).1 (isTet_S hk hkp)),
      ext_of_not ((isTet_iff h _).1 (isTet_N hsk1 hskp))] at hsk
    have hA : s (w.S k) (qb (w.letter k)) = pw (w.letter k) (ua w one p s k) := by
      rw [ua, if_pos ⟨hk, hkp⟩, pw_pw]
    refine ⟨pw (w.letter (su k)) (s (w.N (su k)) (qb (w.letter (su k)))), f, X, Y, ?_, hY1, hX1,
      hX2, hY2, hY3, fun hl => ?_, fun hl => ?_⟩
    · rw [hN]; linear_combination -hxx
    · rw [hA, ← pw_mul] at hsk
      have hsk := congrArg (pw (w.letter k)) hsk
      rw [pw_pw, pw_mul, hl, pw_pw] at hsk
      rw [hl]
      generalize pw (w.letter k) (s (w.N (su k)) (qb (w.letter k))) = b at hsk ⊢
      rw [mul_inv_eq_iff_eq_mul] at hsk
      rw [hsk, mul_right_comm, inv_mul_cancel_right]
    · have hl' : w.letter (su k) = !w.letter k := by
        revert hl; cases w.letter k <;> cases w.letter (su k) <;> simp
      rw [hA, ← pw_mul] at hsk
      have hsk := congrArg (pw (w.letter k)) hsk
      rw [pw_pw, pw_mul, hl', pw_not, ← pw_inv, inv_inv, pw_pw] at hsk
      rw [hl', pw_not]
      generalize pw (w.letter k) (s (w.N (su k)) (qb (!w.letter k))) = b at hsk ⊢
      rw [mul_inv_eq_iff_eq_mul] at hsk
      rw [hsk, mul_inv_eq_iff_eq_mul]
      ac_rfl
  have hux : ∀ k, one ≤ k → k < p → ux one p x k = x k := fun k a b => if_pos ⟨a, b⟩
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp only [ux, if_neg n0, cl_one]
  · simp only [ua, if_neg n0, cl_one]
  · simp only [pr_one h, ux, if_neg n0, cl_one, ue, if_neg fun hc : one < one ∧ one < p =>
      lt_irrefl _ hc.1, add_zero]
  · simp only [ua, if_neg fun hc : one ≤ p ∧ p < p => lt_irrefl _ hc.2, cl_one]
  · simp only [ue, if_neg fun hc : one < p ∧ p < p => lt_irrefl _ hc.2, cl_one, add_zero]
  all_goals
    intro k hk hkp hl
    obtain ⟨b, f, X, Y, c1, c2, c3, c4, c5, c6, c7, c8⟩ := key k hk hkp
    simp only [pr_su h hkp, hux k hk hkp]
  · have := (step_same (ua_val h hs hx hk hkp) c1 c2 c3 c4 c5 (c7 hl)).2
    rw [this, c6]; abel
  · have := (step_same (ua_val h hs hx hk hkp) c1 c2 c3 c4 c5 (c7 hl)).1
    rw [← this]; abel
  · have := (step_turn (ua_val h hs hx hk hkp) c1 c2 c3 c4 c5 (c8 hl)).1
    rw [c6] at this
    linear_combination (norm := module) this
  · have := (step_turn (ua_val h hs hx hk hkp) c1 c2 c3 c4 c5 (c8 hl)).2
    linear_combination (norm := module) -this

/-! ## The tetrahedra -/

/-- `ζ, ζ', ζ''` up to sign, in the order `0, qa, qb`, are proportional to `1 - u`, `u`, `1`. -/
theorem IsShape.cl_zeta {t : Fin 3 → Aˣ} (ht : IsShape t) (b : Bool) {u : Aˣ} (hu : t 0 = pw b u)
    {a : Aˣ} (ha : (a : A) = 1 - u) :
    cl (zeta t 0) = cl a + cl (zeta t (qb b)) ∧ cl (zeta t (qa b)) = cl u + cl (zeta t (qb b)) := by
  have h0 : (t 0 : A) * ↑(t 0)⁻¹ = 1 := Units.mul_inv _
  have h1 := ht.zeta_one
  have h2 := ht.zeta_two
  constructor
  · rw [← cl_mul]
    refine cl_of_val (Or.inr ?_)
    have h3 : (zeta t 0 : A) = zeta t (qb b) * (u - 1) := inner_factor ht b hu
    rw [h3, Units.val_mul, ha]; ring
  · rw [← cl_mul]
    refine cl_of_val (Or.inr ?_)
    rw [Units.val_mul]
    cases b
    · have hu' : u = (t 0)⁻¹ := by rw [hu]; exact (inv_inv u).symm
      change (u : A) * zeta t 1 = -zeta t 2
      rw [hu']
      linear_combination (↑(t 0)⁻¹ : A) * (-(zeta t 1 : A) * h2 - (t 0 : A) * zeta t 2 * h1) -
        (zeta t 2 : A) * h0
    · have hu' : u = t 0 := hu.symm
      change (u : A) * zeta t 2 = -zeta t 1
      rw [hu']
      linear_combination -(zeta t 1 : A) * h2 - (t 0 : A) * zeta t 2 * h1

/-- The values of `c` at the six edges of a tetrahedron, with the weights `f`. -/
theorem sum_six_name {G : Type*} [AddCommGroup G] (w : Word n) (one p : Fin (n + 1))
    (f : Fin 3 → ℤ) (c : EdgeName n → G) (y : Fin (n + 1) × Fin 4) (b : Bool)
    {l01 l0a l0b l1a l1b lab : EdgeName n}
    (hy : w.edgeLab one p y = sixEdges b l01 l0a l0b l1a l1b lab) :
    ∑ e ∈ univ.filter (fun e : Sym2 (Fin 4) => ¬ e.IsDiag), f (quad e) • c (w.name one p (y, e)) =
      f 0 • c l01 + (f (qa b) • c l0a + (f (qb b) • c l0b + (f (qb b) • c l1a +
        (f (qa b) • c l1b + f 0 • c lab)))) := by
  have hname : ∀ u v, w.name one p (y, s(u, v)) = sixEdges b l01 l0a l0b l1a l1b lab u v :=
    fun u v => congrFun (congrFun hy u) v
  obtain ⟨q1, q2, q3, q4, q5, q6⟩ := quad_eq b
  rw [sum_six b, q1, q2, q3, q4, q5, q6]
  simp only [ax, e0a, e0b, e1a, e1b, eab, hname]
  cases b <;> rfl

/-- The values at the three pairs of opposite edges determine `ζ^f` for weights with sum `1`. -/
theorem sum_zeta_of {t : Fin 3 → Aˣ} (b : Bool) {f : Fin 3 → ℤ} (hf : f 0 + (f 1 + f 2) = 1)
    {a u K c01 c0a c0b c1a c1b cab : Cls A} (hK : cl (zeta t (qb b)) = K)
    (h0 : cl (zeta t 0) = a + K) (h1 : cl (zeta t (qa b)) = u + K)
    (ha : c01 + cab = (c0b + c1a) + a) (hu : c0a + c1b = (c0b + c1a) + u) :
    ∑ q, f q • cl (zeta t q) = (K - (c0b + c1a)) + (f 0 • c01 + (f (qa b) • c0a + (f (qb b) • c0b +
      (f (qb b) • c1a + (f (qa b) • c1b + f 0 • cab))))) := by
  have e1 : ∑ q, f q • cl (zeta t q) = f 0 • cl (zeta t 0) + f (qa b) • cl (zeta t (qa b)) +
      f (qb b) • cl (zeta t (qb b)) := by
    rw [Fin.sum_univ_three]
    cases b
    · exact add_right_comm _ _ _
    · rfl
  have e2 : f (qb b) = 1 - f 0 - f (qa b) := by
    cases b
    · change f 1 = 1 - f 0 - f 2; omega
    · change f 2 = 1 - f 0 - f 1; omega
  rw [e1, h0, h1, hK, e2]
  linear_combination (norm := module) -(f 0) • ha - (f (qa b)) • hu

variable [DecidablePred w.Removed]

/-- **In every tetrahedron `ζ^f` is given by the Ptolemy coordinates**, up to a factor without `f`. -/
theorem exists_tet_factor (h : w.Mixed one p) (hk : w.diagram.IsKnot)
    (hs : ∀ y, ¬ w.Removed y → IsShape (s y)) (hx : w.Param one p (fun y => s y 0) x)
    (hseg : ∀ i, one ≤ i → i < p → w.seg s i = 1) {V : Fin (n + 1) → Cls A}
    (hV : ∀ i, one ≤ i → i < p → V (w.underAt p (su i)) = V (w.overAt i) + cl (ux one p x i))
    {y : Fin (n + 1) × Fin 4} (hy : ¬ w.Removed y) :
    ∃ κ : Cls A, ∀ f : Fin 3 → ℤ, f 0 + (f 1 + f 2) = 1 →
      ∑ q, f q • cl (zeta (s y) q) = κ +
        ∑ e ∈ univ.filter (fun e : Sym2 (Fin 4) => ¬ e.IsDiag), f (quad e) •
          ptol w one (fun i => cl (ux one p x i)) (fun i => cl (ua w one p s i)) V
            (w.name one p (y, e)) := by
  have hc := crit_of_seg h hs hx hseg
  have hsh := hs y hy
  have hxx : ∀ i, (x i : A) * ↑(x i)⁻¹ = 1 := fun i => Units.mul_inv _
  have hprev : ∀ i, one < i → i ≤ p → one ≤ pr i ∧ pr i < p ∧ su (pr i) = i := fun i a b => by
    have a := Fin.lt_def.1 a; have b := Fin.le_def.1 b
    have hlt : pr i < p := Fin.lt_def.2 (by simp only [pr]; omega)
    exact ⟨Fin.le_def.2 (by simp only [pr]; omega), hlt,
      Fin.ext (by rw [su_val h hlt]; simp only [pr]; omega)⟩
  rcases (isTet_iff h y).2 hy with ⟨i, a1, a2, rfl⟩ | ⟨i, a1, a2, rfl⟩ | ⟨i, a1, a2, rfl⟩
  · obtain ⟨b1, b2, b3⟩ := hprev i a1 a2
    have hv := hV _ b1 b2
    rw [b3] at hv
    obtain ⟨z0, z1⟩ := hsh.cl_zeta _ (hx.north i a1 a2)
      (ua_val h hs hx b1 b2)
    refine ⟨cl (zeta (s (w.N i)) (qb (w.letter i))) -
      (V (w.overAt (pr i)) + V (w.overAt i)), fun f hf => ?_⟩
    rw [sum_six_name w one p f _ _ _ (w.edgeLab_N one p i)]
    refine sum_zeta_of (w.letter i) hf rfl z0 z1 (ptol_N h hk hc hV a1 a2) ?_
    change V (w.underAt p i) + V (w.overAt i) = V (w.overAt (pr i)) + V (w.overAt i) + _
    rw [hv, ux, if_pos ⟨b1, b2⟩]; abel
  · have hv := hV _ a1 a2
    obtain ⟨z0, z1⟩ := hsh.cl_zeta _ (hx.south i a1 a2)
      (a := -(ua w one p s i * (x i)⁻¹)) (by
        rw [Units.val_neg, Units.val_mul, ua_val h hs hx a1 a2]
        linear_combination hxx i)
    have hneg : ∀ u : Aˣ, cl (-u) = cl u := fun u => cl_eq_iff.2 (Or.inr (neg_neg u).symm)
    rw [hneg, cl_mul] at z0
    refine ⟨cl (zeta (s (w.S i)) (qb (w.letter i))) -
      (V (w.underAt p i) + V (w.underAt p (su i))), fun f hf => ?_⟩
    rw [sum_six_name w one p f _ _ _ (w.edgeLab_S one p i)]
    refine sum_zeta_of (w.letter i) hf rfl z0 z1 ?_ ?_
    · refine (ptol_S h hk hc hV a1 a2).trans ?_
      change _ = V (w.underAt p i) + V (w.underAt p (su i)) + _
      rw [hv, ux, if_pos ⟨a1, a2⟩, cl_inv]; abel
    · change V (w.underAt p i) + V (w.overAt i) = V (w.underAt p i) + V (w.underAt p (su i)) + _
      rw [hv, ux, if_pos ⟨a1, a2⟩, cl_inv]; abel
  · obtain ⟨b1, b2, b3⟩ := hprev i a1 a2.le
    have hv := hV _ b1 b2
    have hv' := hV _ a1.le a2
    rw [b3] at hv
    obtain ⟨z0, z1⟩ := hsh.cl_zeta _ (hx.inner i a1 a2)
      (a := ue w one p s i) (by rw [ue_val h hs hx a1 a2, div_eq_mul_inv, Units.val_mul])
    refine ⟨cl (zeta (s (w.I i)) (qb (w.letter i))) -
      (V (w.underAt p i) + V (w.overAt i)), fun f hf => ?_⟩
    rw [sum_six_name w one p f _ _ _ (w.edgeLab_I one p i)]
    refine sum_zeta_of (w.letter i) hf rfl z0 z1 ?_ ?_
    · refine (ptol_I h hk hc hV a1 a2).trans ?_
      change _ = V (w.underAt p i) + V (w.overAt i) + _
      rw [hv]; abel
    · change V (w.overAt (pr i)) + V (w.underAt p (su i)) = V (w.underAt p i) + V (w.overAt i) + _
      rw [hv, hv', ux, if_pos ⟨a1.le, a2⟩, ux, if_pos ⟨b1, b2⟩, div_eq_mul_inv, cl_mul, cl_inv]
      abel

/-! ## Independence -/

omit [DecidablePred w.Removed] in
/-- There is one middle segment less than arcs. -/
theorem nonempty_equiv (h : w.Mixed one p) (r : Arc p) : Nonempty (Seg one p ≃ {a : Arc p // a ≠ r}) := by
  refine ⟨Fintype.equivOfCardEq ?_⟩
  have e1 : Fintype.card (Seg one p) = p.val - one.val := by
    rw [Fintype.card_coe, Fin.card_Ico]
  have e2 : Fintype.card (Arc p) = p.val := by
    rw [Fintype.card_subtype, show univ.filter (fun a => a < p) = Iio p by ext; simp, Fin.card_Iio]
  rw [e1, h.one_val, Fintype.card_subtype_compl, e2, Fintype.card_subtype_eq]

/-- For a knot, the arc equations force every segment equation. -/
theorem seg_eq_one (h : w.Mixed one p) (hk : w.diagram.IsKnot)
    (hs : ∀ y, ¬ w.Removed y → IsShape (s y)) (hx : w.Param one p (fun y => s y 0) x)
    (hU : ∀ a : Arc p, w.edgeProd one p s (EdgeName.U a.1) = 1) :
    ∀ i, one ≤ i → i < p → w.seg s i = 1 := by
  obtain ⟨e⟩ := nonempty_equiv h ⟨one, h.one_lt⟩
  intro i h1 hi
  have hc : (-1 : Aˣ) * -1 = 1 := by rw [neg_mul_neg, one_mul]
  refine Additive.ofMul.injective (flow_eq_zero (src h) (tgt h) e (arc_connected h hk _)
    (fun j => Additive.ofMul (w.seg s j.1)) (fun a => ?_) ⟨i, mem_Ico.2 ⟨h1, hi⟩⟩)
  have e1 := edgeProd_U_inc h hc (fun y hy => (hs y hy).prod) hx.reduced a
  have e2 : ∏ j ∈ Icc one p, (if w.underAt p j = a.1 then (-1 : Aˣ) else 1) *
      (if w.overAt j = a.1 then -1 else 1) = 1 := by
    have e3 : ∀ (P : Fin (n + 1) → Prop) [DecidablePred P],
        ∏ j ∈ Icc one p, (if P j then (-1 : Aˣ) else 1) =
          (-1) ^ (∑ j ∈ Icc one p, if P j then 1 else 0) := fun P _ => by
      rw [← prod_pow_eq_pow_sum]
      exact prod_congr rfl fun j _ => by split_ifs <;> simp
    rw [prod_mul_distrib, e3, e3, ← pow_add, add_comm, arc_ends h a.2, neg_one_sq]
  rw [hU, e2, one_mul] at e1
  exact (congrArg Additive.ofMul e1.symm)

/-- **`∏ ζ^f` does not depend on the flattening, up to sign.** -/
theorem zetaProd_flattening (h : w.Mixed one p) (hk : w.diagram.IsKnot)
    (hs : ∀ y, ¬ w.Removed y → IsShape (s y)) (hx : w.Param one p (fun y => s y 0) x)
    (hU : ∀ a : Arc p, w.edgeProd one p s (EdgeName.U a.1) = 1)
    {f f' : Fin (n + 1) × Fin 4 → Fin 3 → ℤ} (hf : w.IsFlattening one p f)
    (hf' : w.IsFlattening one p f') :
    zetaProd w s f' = zetaProd w s f ∨ zetaProd w s f' = -zetaProd w s f := by
  have hseg := seg_eq_one h hk hs hx hU
  -- the potential on the arcs
  obtain ⟨e⟩ := nonempty_equiv h ⟨one, h.one_lt⟩
  obtain ⟨φ, hφ⟩ := exists_potential (src h) (tgt h) e (arc_connected h hk _)
    (fun j => cl (ux one p x j.1))
  let V : Fin (n + 1) → Cls A := fun v => φ (toArc h v)
  have hV : ∀ i, one ≤ i → i < p → V (w.underAt p (su i)) = V (w.overAt i) + cl (ux one p x i) := by
    intro i h1 hi
    have := hφ ⟨i, mem_Ico.2 ⟨h1, hi⟩⟩
    have e1 : toArc h (w.underAt p (su i)) = tgt h ⟨i, mem_Ico.2 ⟨h1, hi⟩⟩ :=
      toArc_of_lt h (tgt h ⟨i, mem_Ico.2 ⟨h1, hi⟩⟩).2
    have e2 : toArc h (w.overAt i) = src h ⟨i, mem_Ico.2 ⟨h1, hi⟩⟩ :=
      toArc_of_lt h (src h ⟨i, mem_Ico.2 ⟨h1, hi⟩⟩).2
    simp only [V, e1, e2]
    exact this
  choose κ hκ using fun (y : Fin (n + 1) × Fin 4) (hy : ¬ w.Removed y) =>
    exists_tet_factor h hk hs hx hseg hV hy
  let c := ptol w one (fun i => cl (ux one p x i)) (fun i => cl (ua w one p s i)) V
  let T := univ.filter (fun y => ¬ w.Removed y)
  let E := univ.filter (fun e : Sym2 (Fin 4) => ¬ e.IsDiag)
  let L := (T ×ˢ E).image (w.name one p)
  have key : ∀ g, w.IsFlattening one p g →
      cl (zetaProd w s g) = ∑ y ∈ T.attach, κ y.1 (mem_filter.1 y.2).2 + ∑ l ∈ L, (2 : ℤ) • c l := by
    intro g hg
    have e1 : cl (zetaProd w s g) = ∑ y ∈ T, ∑ q, g y q • cl (zeta (s y) q) := by
      rw [zetaProd, cl_prod]
      exact sum_congr rfl fun y _ => by rw [cl_prod]; rfl
    have e2 : ∑ y ∈ T, ∑ e ∈ E, g y (quad e) • c (w.name one p (y, e)) =
        ∑ l ∈ L, (2 : ℤ) • c l := by
      have e3 : ∀ y ∈ T, ∀ e ∈ E, g y (quad e) • c (w.name one p (y, e)) =
          ∑ l ∈ L, (if w.name one p (y, e) = l then g y (quad e) else 0) • c l := by
        intro y hy e he
        rw [sum_eq_single (w.name one p (y, e))]
        · rw [if_pos rfl]
        · intro l _ hl; rw [if_neg hl.symm, zero_smul]
        · intro hc; exact absurd (mem_image_of_mem _ (mem_product.2 ⟨hy, he⟩)) hc
      rw [sum_congr rfl fun y hy => sum_congr rfl (e3 y hy)]
      simp only [sum_comm (s := E) (t := L)]
      rw [sum_comm]
      refine sum_congr rfl fun l hl => ?_
      simp only [← sum_smul]
      congr 1
      obtain ⟨⟨y, e⟩, hye, rfl⟩ := mem_image.1 hl
      obtain ⟨hy, he⟩ := mem_product.1 hye
      have := congrArg Multiplicative.toAdd (hg.edge (y, e) ⟨(mem_filter.1 hy).2, (mem_filter.1 he).2⟩)
      rw [edgeProd, toAdd_prod] at this
      refine Eq.trans ?_ this
      refine sum_congr rfl fun y' _ => ?_
      rw [toAdd_prod]
      exact sum_congr rfl fun e' _ => by split_ifs <;> rfl
    rw [e1, ← e2, ← sum_attach T, ← sum_attach T fun y => ∑ e ∈ E, _, ← sum_add_distrib]
    exact sum_congr rfl fun y _ => hκ y.1 (mem_filter.1 y.2).2 (g y.1)
      (hg.tet y.1 (mem_filter.1 y.2).2)
  exact cl_eq_iff.1 ((key f hf).trans (key f' hf').symm)

/-- **The 1-loop invariant of a 2-bridge knot, for every flattening.** At a solution of the gluing
equations and the meridian equation, the determinant of `G_μ diag ζ + G'_μ diag ζ' + G''_μ diag ζ''` is
`± ∏ (x_i / x_{i-1} - 1) · det (Hessian of the potential) · ∏ ζ^f`, for every flattening `f`. The shape
parameters are functions, and `ev` evaluates them at the solution. -/
theorem exists_det_oneLoop_flattening {k B : Type*} [CommRing k] [Algebra k A] [CommRing B]
    (h : w.Mixed one p) (hk : w.diagram.IsKnot)
    (hs : ∀ y, ¬ w.Removed y → IsShape (s y)) (hx : w.Param one p (fun y => s y 0) x)
    (d : Seg one p → Derivation k A A)
    (hd : ∀ j l : Seg one p, d j (x l.1) = if j = l then 1 else 0)
    {r : Arc p} (e : Seg one p ≃ {a : Arc p // a ≠ r}) (ev : A →+* B)
    (hU : ∀ a : Arc p, Units.map (ev : A →* B) (w.edgeProd one p s (EdgeName.U a.1)) = 1)
    {f : Fin (n + 1) × Fin 4 → Fin 3 → ℤ} (hf : w.IsFlattening one p f) :
    ∃ ε : ℤˣ, ev (LinearMap.det (oneLoopLin h s e)) = ((ε : ℤ) : B) *
      (∏ i ∈ Ioo one p, (ev ↑(x i / x (pr i)) - 1)) *
        ev (LinearMap.det (hessian (one := one) (p := p) w s x)) * ev (zetaProd w s f) := by
  obtain ⟨ε, he⟩ := exists_det_oneLoop h hk hs hx d hd e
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
  have hz : ∀ t q, Units.map (ev : A →* B) (zeta t q) =
      zeta (fun r => Units.map (ev : A →* B) (t r)) q := fun t q => by
    unfold zeta; split_ifs <;> simp
  have hprod : ∀ g, zetaProd w s' g = Units.map (ev : A →* B) (zetaProd w s g) := fun g => by
    simp only [zetaProd, map_prod, map_zpow, hz]; rfl
  have hval : ∀ g, (zetaProd w s' g : B) = ev (zetaProd w s g) := fun g => by rw [hprod]; rfl
  have hflat := zetaProd_flattening h hk hs' hx' hU' hf (isFlattening_flat h)
  have h1 : ev ((ε : ℤ) : A) = ((ε : ℤ) : B) := map_intCast ev _
  rw [he, map_mul, map_mul, map_mul, map_prod, h1, ← hval, ← hval]
  simp only [map_sub, map_one]
  rcases hflat with e1 | e1
  · exact ⟨ε, by rw [e1]⟩
  · refine ⟨-ε, ?_⟩
    rw [e1]; push_cast; ring

end Word

end QOU.Core.OctahedralGluing
