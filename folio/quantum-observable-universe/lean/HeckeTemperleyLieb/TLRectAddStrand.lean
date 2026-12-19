import HeckeTemperleyLieb.TLRectBridge
import Mathlib.CategoryTheory.Idempotents.Karoubi
import Mathlib.CategoryTheory.Preadditive.AdditiveFunctor

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The strand-adding functor on the Temperley–Lieb category (milestone M4b-lite)

Adding one vertical strand on the right of every diagram is the functor `– ⊗ 1` of the
Temperley–Lieb category, the part of the monoidal structure that the fusion rule and the
decomposition of `n` strands into Jones–Wenzl projectors need. This file builds it on
`TLCat K δ` (`TLRectCategory.lean`) and on its Karoubi envelope.

## Diagrams

A diagram `d : n → m` is stored by its boundary matching on positions `0, …, n + m − 1`
(bottom points left to right, then top points right to left). The new bottom point `n` and the
new top point `m` sit at the adjacent positions `n`, `n + 1`, so `d ⊔ |` has the matching
`addPi n (partner d.w)`: the pair `n ↔ n + 1`, and the old matching with positions `≥ n` shifted
by two (`sh`). It is again a non-crossing fixed-point-free involution (`addPi_invol`,
`addPi_nonCross`), which defines `addD d : TLDiagram (n + 1) (m + 1)`.

* `addD_comp`: if `d₁` then `d₂` stacks to `e` with `L` closed loops, then `addD d₁` then
  `addD d₂` stacks to `addD e` with the same `L` loops. In the glued picture the old points keep
  their partners (`P1_add_old`, `P2_add_old`), the three new points `bot n`, `mid m`, `top k`
  form one through strand, so every walk from an old boundary point is the old walk
  (`endOf_add_old`), and the closed components are the old ones (`conn_down`, `loops_add`).
* `addD_id`, `addD_U`: the identity goes to the identity, `Uᵢ` to `Uᵢ`.

## Functors

* `addStrand K δ : TLCat K δ ⥤ TLCat K δ`, `n ↦ n + 1`, `K`-linear on morphisms (`addMap`),
  additive (`Functor.Additive` instance).
* `addStrand_toEnd`: on `End(n + 1) ≅ TL_{n+1}` it is the tower inclusion
  `ι : TL_{n+1} → TL_{n+2}`, `eᵢ ↦ eᵢ`.
* `addStrandK K δ : Karoubi (TLCat K δ) ⥤ Karoubi (TLCat K δ)`, `(X, e) ↦ (X + 1, e ⊔ |)`,
  additive.

## Not proved here

The full juxtaposition tensor `d ⊗ d'` and a `MonoidalCategory` instance on `TLCat` (M4b
proper). Only tensoring with one strand on the right is built.

No `sorry`, no axiom, no `native_decide`.
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLRect

open RTL RTL.Assoc

/-- The position of an old boundary point after the pair `n, n + 1` is inserted. -/
def sh (n q : ℕ) : ℕ := if q < n then q else q + 2
/-- The old position of a boundary point other than `n`, `n + 1`. -/
def unsh (n p : ℕ) : ℕ := if p < n then p else p - 2

/-- The matching of `d ⊔ |`: positions `n`, `n + 1` (the new bottom point and the new top
point) are joined, every other position keeps its old partner, shifted past the new pair. -/
def addPi (n : ℕ) (π : ℕ → ℕ) (p : ℕ) : ℕ :=
  if p = n then n + 1 else if p = n + 1 then n else sh n (π (unsh n p))

section Sh
variable {n : ℕ}
theorem unsh_sh (q : ℕ) : unsh n (sh n q) = q := by unfold unsh sh; split_ifs <;> omega
theorem sh_ne (q : ℕ) : sh n q ≠ n := by unfold sh; split_ifs <;> omega
theorem sh_ne' (q : ℕ) : sh n q ≠ n + 1 := by unfold sh; split_ifs <;> omega
theorem sh_unsh {p : ℕ} (h3 : p ≠ n) (h4 : p ≠ n + 1) : sh n (unsh n p) = p := by
  unfold unsh sh; split_ifs <;> omega
theorem sh_lt_sh {q r : ℕ} : sh n q < sh n r ↔ q < r := by unfold sh; split_ifs <;> omega
theorem sh_lt_n {q : ℕ} : sh n q < n ↔ q < n := by unfold sh; split_ifs <;> omega
theorem n_lt_sh {q : ℕ} : n < sh n q ↔ n ≤ q := by unfold sh; split_ifs <;> omega
theorem sh_bound {q N : ℕ} (h : q < N) : sh n q < N + 2 := by unfold sh; split_ifs <;> omega
theorem unsh_bound {p N : ℕ} (h : p < n + 1 + (N + 1)) (h3 : p ≠ n) (h4 : p ≠ n + 1) :
    unsh n p < n + N := by unfold unsh; split_ifs <;> omega
end Sh

theorem addPi_n (n : ℕ) (π : ℕ → ℕ) : addPi n π n = n + 1 := by simp [addPi]
theorem addPi_n1 (n : ℕ) (π : ℕ → ℕ) : addPi n π (n + 1) = n := by simp [addPi]
theorem addPi_sh (n : ℕ) (π : ℕ → ℕ) (q : ℕ) : addPi n π (sh n q) = sh n (π q) := by
  simp [addPi, sh_ne, sh_ne', unsh_sh]

/-- `d ⊔ |` is a fixed-point-free involution: the new pair is swapped, and on old positions
`addPi` is `π` conjugated by the order-preserving shift `sh`. -/
theorem addPi_invol {n m : ℕ} {π : ℕ → ℕ} (hI : IsInvol (n + m) π) :
    IsInvol (n + 1 + (m + 1)) (addPi n π) := by
  intro p hp
  by_cases h3 : p = n
  · subst h3; rw [addPi_n, addPi_n1]; omega
  by_cases h4 : p = n + 1
  · subst h4; rw [addPi_n1, addPi_n]; omega
  obtain ⟨q, rfl⟩ : ∃ q, p = sh n q := ⟨unsh n p, (sh_unsh h3 h4).symm⟩
  have hq : q < n + m := by have := unsh_bound hp h3 h4; rwa [unsh_sh] at this
  obtain ⟨a1, a2, a3⟩ := hI q hq
  rw [addPi_sh, addPi_sh, a3]
  refine ⟨by have := sh_bound (n := n) a1; omega, fun h => a2 ?_, rfl⟩
  have := congrArg (unsh n) h; rwa [unsh_sh, unsh_sh] at this

/-- `d ⊔ |` is planar: the new arc `n ↔ n + 1` joins neighbours, so no arc can cross it, and two
old arcs cross after the order-preserving shift iff they crossed before. -/
theorem addPi_nonCross {n m : ℕ} {π : ℕ → ℕ} (hX : NonCross (n + m) π) :
    NonCross (n + 1 + (m + 1)) (addPi n π) := by
  intro a ha b hb hab hbb hc
  by_cases a3 : a = n
  · subst a; rw [addPi_n] at hc; omega
  by_cases a4 : a = n + 1
  · subst a; rw [addPi_n1] at hab; omega
  by_cases b3 : b = n
  · subst b; rw [addPi_n] at hc
    obtain ⟨q, rfl⟩ : ∃ q, a = sh n q := ⟨unsh n a, (sh_unsh a3 a4).symm⟩
    rw [addPi_sh] at hc
    have h1 := sh_lt_n.mp hc.1
    have h2 := n_lt_sh.mp hc.2.1
    have := sh_ne' (n := n) (π q); omega
  by_cases b4 : b = n + 1
  · subst b; rw [addPi_n1] at hbb; omega
  obtain ⟨q, rfl⟩ : ∃ q, a = sh n q := ⟨unsh n a, (sh_unsh a3 a4).symm⟩
  obtain ⟨r, rfl⟩ : ∃ r, b = sh n r := ⟨unsh n b, (sh_unsh b3 b4).symm⟩
  have hq : q < n + m := by have := unsh_bound ha a3 a4; rwa [unsh_sh] at this
  have hr : r < n + m := by have := unsh_bound hb b3 b4; rwa [unsh_sh] at this
  rw [addPi_sh] at hab hbb hc
  rw [addPi_sh] at hc
  rw [sh_lt_sh] at hab hbb
  simp only [sh_lt_sh] at hc
  exact hX q hq r hr hab hbb hc


theorem isInvol_partner {n m : ℕ} (d : TLDiagram n m) : IsInvol (n + m) (partner d.w) := by
  intro p hp
  obtain ⟨h1, h2, h3⟩ := partner_invol d.w d.bal (p := p) (by rw [d.len]; exact hp)
  exact ⟨d.len ▸ h3, h2, h1⟩

theorem nonCross_partner {n m : ℕ} (d : TLDiagram n m) : NonCross (n + m) (partner d.w) :=
  d.len ▸ partner_nonCross d.w d.bal

/-- The diagram `d` with one vertical strand added on the right. -/
def addD {n m : ℕ} (d : TLDiagram n m) : TLDiagram (n + 1) (m + 1) :=
  mkD (n + 1) (m + 1) (addPi n (partner d.w)) (addPi_invol (isInvol_partner d))
    (addPi_nonCross (nonCross_partner d))

theorem partner_addD {n m : ℕ} (d : TLDiagram n m) {p : ℕ} (hp : p < n + 1 + (m + 1)) :
    partner (addD d).w p = addPi n (partner d.w) p := partner_mkD hp

theorem sh_of_lt {n q : ℕ} (h : q < n) : sh n q = q := by simp [sh, h]
theorem sh_of_ge {n q : ℕ} (h : n ≤ q) : sh n q = q + 2 := by simp [sh]; omega

/-! ### The two partner maps of the glued picture -/

/-- Points of the glued picture of `d₁ : n → m`, `d₂ : m → k` (the old points). -/
def OldPt (n m k : ℕ) : Pt → Prop
  | .bot i => i < n
  | .mid j => j < m
  | .top l => l < k

section Glue
variable {n m k : ℕ}

theorem P1_add_old (d : TLDiagram n m) {x : Pt} (hx : OldPt n m k x) :
    P1 (n + 1) (m + 1) (addD d).w x = P1 n m d.w x := by
  cases x with
  | bot i =>
    have hi : i < n := hx
    obtain ⟨-, -, hlt⟩ := isInvol_partner d i (by omega)
    simp only [P1_bot]
    rw [partner_addD d (by omega), ← sh_of_lt hi, addPi_sh, sh_of_lt hi]
    unfold sh; split_ifs <;> first | rfl | omega | (congr 1; omega)
  | mid j =>
    have hj : j < m := hx
    obtain ⟨-, -, hlt⟩ := isInvol_partner d (n + m - 1 - j) (by omega)
    simp only [P1_mid]
    rw [show n + 1 + (m + 1) - 1 - j = sh n (n + m - 1 - j) by rw [sh_of_ge (by omega)]; omega,
      partner_addD d (by rw [sh_of_ge (by omega)]; omega), addPi_sh]
    unfold sh; split_ifs <;> first | rfl | omega | (congr 1; omega)
  | top l => rfl

theorem P2_add_old (d : TLDiagram m k) {x : Pt} (hx : OldPt n m k x) :
    P2 (m + 1) (k + 1) (addD d).w x = P2 m k d.w x := by
  cases x with
  | bot i => rfl
  | mid j =>
    have hj : j < m := hx
    obtain ⟨-, -, hlt⟩ := isInvol_partner d j (by omega)
    simp only [P2_mid]
    rw [partner_addD d (by omega), ← sh_of_lt hj, addPi_sh, sh_of_lt hj]
    unfold sh; split_ifs <;> first | rfl | omega | (congr 1; omega)
  | top l =>
    have hl : l < k := hx
    obtain ⟨-, -, hlt⟩ := isInvol_partner d (m + k - 1 - l) (by omega)
    simp only [P2_top]
    rw [show m + 1 + (k + 1) - 1 - l = sh m (m + k - 1 - l) by rw [sh_of_ge (by omega)]; omega,
      partner_addD d (by rw [sh_of_ge (by omega)]; omega), addPi_sh]
    unfold sh; split_ifs <;> first | rfl | omega | (congr 1; omega)

theorem P1_add_bot (d : TLDiagram n m) : P1 (n + 1) (m + 1) (addD d).w (.bot n) = .mid m := by
  simp only [P1_bot]; rw [partner_addD d (by omega), addPi_n, if_neg (by omega)]; congr 1; omega

theorem P1_add_mid (d : TLDiagram n m) : P1 (n + 1) (m + 1) (addD d).w (.mid m) = .bot n := by
  simp only [P1_mid]
  rw [show n + 1 + (m + 1) - 1 - m = n + 1 by omega, partner_addD d (by omega), addPi_n1,
    if_pos (by omega)]

theorem P2_add_mid (d : TLDiagram m k) : P2 (m + 1) (k + 1) (addD d).w (.mid m) = .top k := by
  simp only [P2_mid]; rw [partner_addD d (by omega), addPi_n, if_neg (by omega)]; congr 1; omega

theorem P2_add_top (d : TLDiagram m k) : P2 (m + 1) (k + 1) (addD d).w (.top k) = .mid m := by
  simp only [P2_top]
  rw [show m + 1 + (k + 1) - 1 - k = m + 1 by omega, partner_addD d (by omega), addPi_n1,
    if_pos (by omega)]

theorem old_of_DG {b : Bool} {x : Pt} (h : DG n m k b x) : OldPt n m k x := by
  cases b <;> cases x <;> simp_all [DG, V1, V2, OldPt]

theorem DG_up {b : Bool} {x : Pt} (h : DG n m k b x) : DG (n + 1) (m + 1) (k + 1) b x := by
  cases b <;> cases x <;> simp_all [DG, V1, V2] <;> omega

theorem DG_down {b : Bool} {x : Pt} (h : DG (n + 1) (m + 1) (k + 1) b x) (ho : OldPt n m k x) :
    DG n m k b x := by
  cases b <;> cases x <;> simp_all [DG, V1, V2, OldPt]

variable (d1 : TLDiagram n m) (d2 : TLDiagram m k)

theorem F_add_old {b : Bool} {x : Pt} (hx : OldPt n m k x) :
    F (P1 (n + 1) (m + 1) (addD d1).w) (P2 (m + 1) (k + 1) (addD d2).w) b x =
      F (P1 n m d1.w) (P2 m k d2.w) b x := by
  cases b
  · exact P2_add_old d2 hx
  · exact P1_add_old (k := k) d1 hx

theorem F_old {b : Bool} {x : Pt} (hx : OldPt n m k x) :
    OldPt n m k (F (P1 n m d1.w) (P2 m k d2.w) b x) := by
  cases b
  · cases x with
    | bot i => exact hx
    | mid j => exact old_of_DG (b := false) ((walkHyp d1 d2).inv false (.mid j) hx).1
    | top l => exact old_of_DG (b := false) ((walkHyp d1 d2).inv false (.top l) hx).1
  · cases x with
    | bot i => exact old_of_DG (b := true) ((walkHyp d1 d2).inv true (.bot i) hx).1
    | mid j => exact old_of_DG (b := true) ((walkHyp d1 d2).inv true (.mid j) hx).1
    | top l => exact hx

/-- The walk from an old point is the old walk, and stays among the old points. -/
theorem alt_add_old (b : Bool) {x : Pt} (hx : OldPt n m k x) : ∀ t,
    alt (P1 (n + 1) (m + 1) (addD d1).w) (P2 (m + 1) (k + 1) (addD d2).w) b x t =
      alt (P1 n m d1.w) (P2 m k d2.w) b x t ∧ OldPt n m k (alt (P1 n m d1.w) (P2 m k d2.w) b x t)
  | 0 => ⟨rfl, hx⟩
  | t + 1 => by
    obtain ⟨h1, h2⟩ := alt_add_old b hx t
    rw [alt_succ, alt_succ, h1, F_add_old d1 d2 h2]
    exact ⟨rfl, F_old d1 d2 h2⟩

/-- An old point is a middle point of the new picture iff of the old one. -/
theorem isMid_old {x : Pt} (hx : OldPt n m k x) : IsMid (m + 1) x ↔ IsMid m x := by
  cases x <;> simp_all [IsMid, OldPt] <;> omega

/-- The far end of a strand from an old boundary point is unchanged by the added strand. -/
theorem endOf_add_old {x0 : Pt} (hx0 : DG n m k (bOf x0) x0) (hout : ∀ j, x0 ≠ .mid j) :
    (endOf (m + 1) (P1 (n + 1) (m + 1) (addD d1).w) (P2 (m + 1) (k + 1) (addD d2).w) x0).1 =
      (endOf m (P1 n m d1.w) (P2 m k d2.w) x0).1 := by
  have H := walkHyp d1 d2
  have H' := walkHyp (addD d1) (addD d2)
  have hnm : ¬ IsMid m x0 := fun h => by obtain ⟨j, hj, _⟩ := h.eq; exact hout j hj
  obtain ⟨T, hT, hTm⟩ := exists_end H hx0 hnm (H.fix _ _ hx0 hout)
  have ho := old_of_DG hx0
  have hT' : IsEnd (f1 := P1 (n + 1) (m + 1) (addD d1).w) (f2 := P2 (m + 1) (k + 1) (addD d2).w)
      (m := m + 1) (bOf x0) x0 T := by
    refine ⟨hT.1, ?_, fun s h1 h2 => ?_⟩
    · obtain ⟨e1, e2⟩ := alt_add_old d1 d2 (bOf x0) ho T
      rw [e1, isMid_old e2]; exact hT.2.1
    · obtain ⟨e1, e2⟩ := alt_add_old d1 d2 (bOf x0) ho s
      rw [e1, isMid_old e2]; exact hT.2.2 s h1 h2
  rw [endOf_eq H' (DG_up hx0) hout hT' (by omega), endOf_eq H hx0 hout hT hTm]
  exact (alt_add_old d1 d2 (bOf x0) ho T).1

theorem ptOf_add {p : ℕ} (hp : p < n + k) : ptOf (n + 1) (k + 1) (sh n p) = ptOf n k p := by
  unfold sh ptOf; split_ifs <;> first | rfl | omega | (congr 1; omega)

theorem posOf_add {y : Pt} (hy : OldPt n m k y) (hout : ∀ j, y ≠ .mid j) :
    posOf (n + 1) (k + 1) y = sh n (posOf n k y) := by
  cases y with
  | bot i => have : i < n := hy; simp [posOf, sh, this]
  | mid j => exact absurd rfl (hout j)
  | top l => have : l < k := hy; simp only [posOf, sh]; rw [if_neg (by omega)]; omega

/-- **The glued matching of `d₁ ⊔ |` and `d₂ ⊔ |` is `(glued matching) ⊔ |`.** The new
bottom point runs up the new strand to the new top point; an old boundary point follows its old
walk, which never reaches the new middle point. -/
theorem compPartner_add (p : ℕ) (hp : p < n + 1 + (k + 1)) :
    compPartner (addD d1) (addD d2) p = addPi n (compPartner d1 d2) p := by
  have H := walkHyp d1 d2
  by_cases h3 : p = n
  · subst h3
    rw [addPi_n, compPartner_def, ptOf_lt (by omega)]
    simp only [endOf, P1_add_bot]
    rw [walk_false_pos _ _ (by omega), P2_add_mid]
    simp only [posOf]; omega
  by_cases h4 : p = n + 1
  · subst h4
    rw [addPi_n1, compPartner_def, ptOf_ge (by omega),
      show n + 1 + (k + 1) - 1 - (n + 1) = k by omega]
    simp only [endOf, P2_add_top]
    rw [walk_true_pos _ _ (by omega), P1_add_mid]
    simp only [posOf]
  obtain ⟨q, rfl⟩ : ∃ q, p = sh n q := ⟨unsh n p, (sh_unsh h3 h4).symm⟩
  have hq : q < n + k := by have := unsh_bound hp h3 h4; rwa [unsh_sh] at this
  rw [addPi_sh, compPartner_def, ptOf_add hq]
  obtain ⟨hD, hout⟩ := outer_ptOf n m k hq
  rw [endOf_add_old d1 d2 hD hout]
  obtain ⟨hyD, hyout, -, -⟩ := endOf_spec H hD hout
  rw [posOf_add (old_of_DG hyD) hyout]
  rfl

/-! ### Components -/

/-- Components of the original glued picture. -/
abbrev CnO := Conn (P1 n m d1.w) (P2 m k d2.w) (DG n m k)
/-- Components of the glued picture with the added strand. -/
abbrev CnN := Conn (P1 (n + 1) (m + 1) (addD d1).w) (P2 (m + 1) (k + 1) (addD d2).w)
  (DG (n + 1) (m + 1) (k + 1))

/-- Old components are components of the new picture. -/
theorem conn_up {u v : Pt} (h : CnO d1 d2 u v) : CnN d1 d2 u v := by
  induction h with
  | rel x y hxy =>
    obtain ⟨b, hb, rfl⟩ := hxy
    exact Relation.EqvGen.rel _ _ ⟨b, DG_up hb, F_add_old d1 d2 (old_of_DG hb)⟩
  | refl => exact Relation.EqvGen.refl _
  | symm _ _ _ ih => exact Relation.EqvGen.symm _ _ ih
  | trans _ _ _ _ _ ih1 ih2 => exact Relation.EqvGen.trans _ _ _ ih1 ih2

/-- The three new points `bot n`, `mid m`, `top k` are mapped among themselves. -/
theorem F_add_new {b : Bool} {x : Pt} (hx : DG (n + 1) (m + 1) (k + 1) b x) (ho : ¬ OldPt n m k x) :
    ¬ OldPt n m k (F (P1 (n + 1) (m + 1) (addD d1).w) (P2 (m + 1) (k + 1) (addD d2).w) b x) := by
  cases b with
  | false =>
    cases x with
    | bot i => exact absurd hx (by simp [DG, V2])
    | mid j =>
      have : j = m := by simp_all [DG, V2, OldPt]; omega
      subst this
      show ¬ OldPt n j k (P2 (j + 1) (k + 1) (addD d2).w (.mid j)); rw [P2_add_mid]; simp [OldPt]
    | top l =>
      have : l = k := by simp_all [DG, V2, OldPt]; omega
      subst this
      show ¬ OldPt n m l (P2 (m + 1) (l + 1) (addD d2).w (.top l)); rw [P2_add_top]; simp [OldPt]
  | true =>
    cases x with
    | bot i =>
      have : i = n := by simp_all [DG, V1, OldPt]; omega
      subst this
      show ¬ OldPt i m k (P1 (i + 1) (m + 1) (addD d1).w (.bot i)); rw [P1_add_bot]; simp [OldPt]
    | mid j =>
      have : j = m := by simp_all [DG, V1, OldPt]; omega
      subst this
      show ¬ OldPt n j k (P1 (n + 1) (j + 1) (addD d1).w (.mid j)); rw [P1_add_mid]; simp [OldPt]
    | top l => exact absurd hx (by simp [DG, V1])

/-- A component of the picture with the added strand either avoids the old points or is a
component of the original picture. -/
theorem conn_down {u v : Pt} (h : CnN d1 d2 u v) :
    (OldPt n m k u ↔ OldPt n m k v) ∧ (OldPt n m k u → CnO d1 d2 u v) := by
  have H := walkHyp d1 d2
  induction h with
  | rel x y hxy =>
    obtain ⟨b, hb, rfl⟩ := hxy
    by_cases ho : OldPt n m k x
    · rw [F_add_old d1 d2 ho]
      exact ⟨iff_of_true ho (F_old d1 d2 ho),
        fun _ => Relation.EqvGen.rel _ _ ⟨b, DG_down hb ho, rfl⟩⟩
    · exact ⟨iff_of_false ho (F_add_new d1 d2 hb ho), fun h => absurd h ho⟩
  | refl => exact ⟨Iff.rfl, fun _ => Relation.EqvGen.refl _⟩
  | symm x y _ ih =>
    exact ⟨ih.1.symm, fun hy => Relation.EqvGen.symm _ _ (ih.2 (ih.1.mpr hy))⟩
  | trans x y z _ _ ih1 ih2 =>
    exact ⟨ih1.1.trans ih2.1, fun hx => Relation.EqvGen.trans _ _ _ (ih1.2 hx) (ih2.2 (ih1.1.mp hx))⟩

/-- An old middle point is on a closed loop of the new picture iff of the old one. -/
theorem closed_add_iff {x : ℕ} (hx : x < m) :
    Closed (P1 (n + 1) (m + 1) (addD d1).w) (P2 (m + 1) (k + 1) (addD d2).w) (m + 1)
        (DG (n + 1) (m + 1) (k + 1)) (.mid x) ↔
      Closed (P1 n m d1.w) (P2 m k d2.w) m (DG n m k) (.mid x) := by
  have hox : OldPt n m k (.mid x) := hx
  constructor
  · intro hc v hv
    have hv' := conn_up d1 d2 hv
    have hov := (conn_down d1 d2 hv').1.mp hox
    exact (isMid_old hov).mp (hc v hv')
  · intro hc v hv
    obtain ⟨h1, h2⟩ := conn_down d1 d2 hv
    exact (isMid_old (h1.mp hox)).mpr (hc v (h2 hox))

theorem midConn_add_iff {x y : ℕ} (hx : x < m) :
    MidConn (addD d1) (addD d2) x y ↔ MidConn d1 d2 x y :=
  ⟨fun h => (conn_down d1 d2 h).2 hx, fun h => conn_up d1 d2 h⟩

theorem mem_pathMids_add {x : ℕ} (hx : x < m) :
    x ∈ pathMids (addD d1) (addD d2) ↔ x ∈ pathMids d1 d2 := by
  rw [mem_pathMids _ _ (by omega), mem_pathMids _ _ hx, closed_add_iff d1 d2 hx]

theorem last_mem_pathMids_add : m ∈ pathMids (addD d1) (addD d2) := by
  rw [mem_pathMids _ _ (by omega)]
  intro hc
  have := hc (.bot n) (Relation.EqvGen.rel _ _ ⟨true, show m < m + 1 by omega, P1_add_mid d1⟩)
  exact this

/-- **Adding a free strand closes no loop and opens none.** The closed components of the glued
picture with the added strand are those of the original picture: the new strand is one path
from bottom `n` through middle `m` to top `k`, and every other component is unchanged. -/
theorem loops_add :
    (compRaw (n + 1) (m + 1) (k + 1) (addD d1).w (addD d2).w).2 = (compRaw n m k d1.w d2.w).2 := by
  rw [compRaw_loops, compRaw_loops]
  congr 1
  ext j
  simp only [Finset.mem_filter, Finset.mem_range, IsRep]
  constructor
  · rintro ⟨hj, hjP, hmin⟩
    have hjm : j < m := by
      by_contra hc
      exact hjP (by rw [show j = m by omega]; exact last_mem_pathMids_add d1 d2)
    refine ⟨hjm, fun h => hjP ((mem_pathMids_add d1 d2 hjm).mpr h), fun x hx hxP hr => ?_⟩
    exact hmin x (by omega) (fun h => hxP ((mem_pathMids_add d1 d2 hx).mp h))
      ((midConn_add_iff d1 d2 hx).mpr hr)
  · rintro ⟨hj, hjP, hmin⟩
    refine ⟨by omega, fun h => hjP ((mem_pathMids_add d1 d2 hj).mp h), fun x hx hxP hr => ?_⟩
    have hxm : x < m := by
      by_contra hc
      exact hxP (by rw [show x = m by omega]; exact last_mem_pathMids_add d1 d2)
    exact hmin x hxm (fun h => hxP ((mem_pathMids_add d1 d2 hxm).mpr h))
      ((midConn_add_iff d1 d2 hxm).mp hr)

end Glue

/-- The matching of a composite is the glued boundary map. -/
theorem partner_of_comp {n m k : ℕ} {d1 : TLDiagram n m} {d2 : TLDiagram m k} {e : TLDiagram n k}
    {L : ℕ} (h : d1.comp d2 = some (e, L)) : ∀ p < n + k, partner e.w p = compPartner d1 d2 p := by
  obtain ⟨e', L', h', hp⟩ := comp_planar d1 d2
  rw [h] at h'
  simp only [Option.some.injEq, Prod.mk.injEq] at h'
  obtain ⟨rfl, -⟩ := h'
  exact hp

/-- **Adding a strand is compatible with stacking.** If `d₁` then `d₂` stacks to `e` with `L`
closed loops, then `d₁ ⊔ |` then `d₂ ⊔ |` stacks to `e ⊔ |` with the same `L` loops: the added
strands join into one through strand, and the walks from the old boundary points never meet it. -/
theorem addD_comp {n m k : ℕ} {d1 : TLDiagram n m} {d2 : TLDiagram m k} {e : TLDiagram n k}
    {L : ℕ} (h : d1.comp d2 = some (e, L)) : (addD d1).comp (addD d2) = some (addD e, L) := by
  refine comp_eq_some _ _ _ _ (fun p hp => ?_) ?_
  · rw [compPartner_add d1 d2 p hp, partner_addD e hp]
    unfold addPi
    split_ifs with h3 h4
    · rfl
    · rfl
    · rw [partner_of_comp h _ (by have := unsh_bound hp h3 h4; omega)]
  · rw [loops_add, ← comp_snd h]

/-- Adding a strand to the identity gives the identity. -/
theorem addD_id (n : ℕ) : addD (TLDiagram.id n) = TLDiagram.id (n + 1) := by
  refine ext_partner fun p hp => ?_
  rw [partner_addD _ hp, partner_id hp]
  unfold addPi
  split_ifs with h3 h4
  · omega
  · omega
  · have hq := unsh_bound hp h3 h4
    rw [partner_id hq]
    unfold sh unsh at *; split_ifs <;> omega


/-- Adding a strand to the generator `Uᵢ` on `N` strands gives `Uᵢ` on `N + 1` strands. -/
theorem addD_U {N i : ℕ} (h : i + 1 < N) : addD (U N i h) = U (N + 1) i (by omega) := by
  refine ext_partner fun p hp => ?_
  rw [partner_addD _ hp]
  simp only [U]
  rw [partner_mkD hp]
  unfold addPi
  split_ifs with h3 h4
  · subst h3; rw [sw4_r] <;> omega
  · subst h4; rw [sw4_r] <;> omega
  · have hq := unsh_bound hp h3 h4
    rw [partner_mkD hq]
    unfold sh unsh at *
    unfold sw4
    split_ifs <;> omega


/-! ## The strand-adding functor on `TLCat` -/

section Functor

open CategoryTheory CategoryTheory.Idempotents
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov

universe u

variable {K : Type u} [CommRing K] {δ : K}

variable (δ) in
/-- Adding a strand, on morphisms: the `K`-linear extension of `d ↦ d ⊔ |`. -/
noncomputable def addMap {n m : ℕ} : (obj δ n ⟶ obj δ m) →ₗ[K] (obj δ (n + 1) ⟶ obj δ (m + 1)) where
  toFun f := ∑ d, f d • dg (δ := δ) (addD d)
  map_add' f g := by
    simp only [hom_add_apply, add_smul, Finset.sum_add_distrib]
  map_smul' r f := by
    simp only [hom_smul_apply, RingHom.id_apply, Finset.smul_sum, smul_smul]

theorem addMap_apply {n m : ℕ} (f : obj δ n ⟶ obj δ m) :
    addMap δ f = ∑ d, f d • dg (δ := δ) (addD d) := rfl

theorem addMap_dg {n m : ℕ} (d : TLDiagram n m) : addMap δ (dg (δ := δ) d) = dg (addD d) := by
  rw [addMap_apply]
  simp only [dg_apply, ite_smul, one_smul, zero_smul, Finset.sum_ite_eq', Finset.mem_univ, if_true]

theorem addMap_dg_comp {n m k : ℕ} (d1 : TLDiagram n m) (d2 : TLDiagram m k) :
    addMap δ (dg (δ := δ) d1 ≫ dg d2) = addMap δ (dg (δ := δ) d1) ≫ addMap δ (dg d2) := by
  obtain ⟨e, L, h, -⟩ := comp_planar d1 d2
  rw [dg_comp h, map_smul, addMap_dg, addMap_dg, addMap_dg, dg_comp (addD_comp h)]

theorem addMap_comp {n m k : ℕ} (f : obj δ n ⟶ obj δ m) (g : obj δ m ⟶ obj δ k) :
    addMap δ (f ≫ g) = addMap δ f ≫ addMap δ g := by
  rw [eq_sum_dg δ f, eq_sum_dg δ g]
  simp only [Preadditive.sum_comp, Preadditive.comp_sum, Linear.smul_comp, Linear.comp_smul,
    map_sum, map_smul, addMap_dg_comp]

theorem addMap_id (n : ℕ) : addMap δ (𝟙 (obj δ n)) = 𝟙 (obj δ (n + 1)) := by
  rw [id_eq_dg, addMap_dg, addD_id, id_eq_dg]

variable (K δ) in
/-- **M4b-lite: the strand-adding functor** `TLCat K δ ⥤ TLCat K δ`, `n ↦ n + 1`, a diagram
`d ↦ d ⊔ |` (one vertical strand on the right), extended `K`-linearly. It is a functor because
adding a strand to a stacking adds one through strand to the glued picture and changes no closed
loop (`addD_comp`), and the identity goes to the identity (`addD_id`). -/
noncomputable def addStrand : TLCat K δ ⥤ TLCat K δ where
  obj X := obj δ (X.n + 1)
  map f := addMap δ f
  map_id X := addMap_id X.n
  map_comp f g := addMap_comp f g

theorem addStrand_map {n m : ℕ} (f : obj δ n ⟶ obj δ m) : (addStrand K δ).map f = addMap δ f := rfl

instance : (addStrand K δ).Additive where
  map_add {_ _ f g} := map_add (addMap δ) f g

theorem addStrand_map_smul {X Y : TLCat K δ} (r : K) (f : X ⟶ Y) :
    (addStrand K δ).map (r • f) = r • (addStrand K δ).map f := map_smul (addMap δ) r f

/-- `Uᵢ ⊔ | = Uᵢ`. -/
theorem addStrand_Uh {N i : ℕ} (h : i + 1 < N) :
    (addStrand K δ).map (Uh (δ := δ) N i h) = Uh (N + 1) i (by omega) := by
  rw [addStrand_map, addMap_dg, addD_U]

/-- **Adding a strand extends the tower inclusion.** On the image of `TL_{n+1}` in `End(n + 1)`,
adding a strand is the inclusion `ι : TL_{n+1} → TL_{n+2}`, `eᵢ ↦ eᵢ`: both are algebra maps
that agree on generators (`addStrand_Uh`). -/
theorem addStrand_toEnd (n : ℕ) (x : TLFin K δ n) :
    (addStrand K δ).map (toEnd δ n x).asHom = (toEnd δ (n + 1) (incl δ n x)).asHom := by
  induction mem_adjoin_e x using Algebra.adjoin_induction with
  | mem y hy =>
    obtain ⟨i, rfl⟩ := hy
    rw [incl_e, toEnd_e, toEnd_e]
    exact addStrand_Uh _
  | algebraMap r =>
    rw [AlgHom.commutes, AlgHom.commutes, AlgHom.commutes, Algebra.algebraMap_eq_smul_one,
      Algebra.algebraMap_eq_smul_one]
    change (addStrand K δ).map (r • 𝟙 (obj δ (n + 1))) = r • 𝟙 (obj δ (n + 2))
    rw [addStrand_map_smul, CategoryTheory.Functor.map_id]
    rfl
  | add y z _ _ hy hz =>
    rw [map_add, toEnd_add_asHom, CategoryTheory.Functor.map_add, hy, hz, map_add, map_add,
      toEnd_add_asHom]
  | mul y z _ _ hy hz =>
    rw [toEnd_mul, CategoryTheory.Functor.map_comp, hy, hz, map_mul, toEnd_mul]

variable (K δ) in
/-- **The strand-adding functor on the Karoubi envelope**: `(X, e) ↦ (X + 1, e ⊔ |)`, the
extension of `addStrand` along `toKaroubi` (Mathlib's `functorExtension₂` applied to
`addStrand ⋙ toKaroubi`, written out). -/
noncomputable def addStrandK : Karoubi (TLCat K δ) ⥤ Karoubi (TLCat K δ) where
  obj P := ⟨(addStrand K δ).obj P.X, (addStrand K δ).map P.p, by
    rw [← CategoryTheory.Functor.map_comp, P.idem]⟩
  map {P Q} f := ⟨(addStrand K δ).map f.f, by
    show (addStrand K δ).map P.p ≫ (addStrand K δ).map f.f ≫ (addStrand K δ).map Q.p = _
    rw [← CategoryTheory.Functor.map_comp, ← CategoryTheory.Functor.map_comp, f.comm]⟩
  map_id P := Karoubi.hom_ext _ _ rfl
  map_comp f g := Karoubi.hom_ext _ _ ((addStrand K δ).map_comp f.f g.f)

theorem addStrandK_obj_p (P : Karoubi (TLCat K δ)) :
    ((addStrandK K δ).obj P).p = (addStrand K δ).map P.p := rfl

theorem addStrandK_map_f {P Q : Karoubi (TLCat K δ)} (f : P ⟶ Q) :
    ((addStrandK K δ).map f).f = (addStrand K δ).map f.f := rfl

instance : (addStrandK K δ).Additive where
  map_add {_ _ f g} := Karoubi.hom_ext _ _ (CategoryTheory.Functor.map_add (addStrand K δ) (f := f.f) (g := g.f))

end Functor

end QOU.HeckeTemperleyLieb.TLRect
