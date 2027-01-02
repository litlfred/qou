import HeckeTemperleyLieb.TLRectAddStrand
import Mathlib.Algebra.Group.Nat.Range

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The monoidal structure of the Temperley–Lieb category (milestone M4b proper, M10 part 1)

`TLRectAddStrand.lean` built tensoring with one strand on the right. This file builds the whole
juxtaposition tensor product on `TLCat K δ`, over any commutative ring `K` and any `δ`, and the
Kauffman crossing on two strands with its braid relation.

## Diagrams

A diagram `d : n → m` is stored by its boundary matching on the positions `0, …, n + m − 1`
(bottom points left to right, then top points right to left). Putting `d' : n' → m'` to the
right of `d`, the boundary word of `d'` becomes one block of `K = n' + m'` consecutive positions
at position `n`, between the bottom and the top points of `d` (`tensPi`). So `d ⊗ d'` is
`d` with the matching of `d'` inserted, exactly as `addD` inserts the one-strand pair; indeed
`addD d = tensD d (id 1)` (`addD_eq_tensD`).

* `tensD d d' : TLDiagram (n + n') (m + m')`, a non-crossing fixed-point-free involution
  (`tensPi_invol`, `tensPi_nonCross`): an arc of `d'` lies inside the block and an arc of `d`
  has no end in it, so arcs of different factors never cross.
* `tensD_comp` (**interchange law**): if `d₁.comp e₁ = some (f₁, L₁)` and
  `d₂.comp e₂ = some (f₂, L₂)` then
  `(tensD d₁ d₂).comp (tensD e₁ e₂) = some (tensD f₁ f₂, L₁ + L₂)`. The glued picture of the
  juxtaposition is the disjoint union of the two glued pictures; this is stated once, for an
  abstract embedding of glued pictures (`Emb`), which transports walks (`endOf_emb`),
  components (`conn_emb_up`, `conn_emb_down`) and closed loops (`closed_emb_iff`), and applied
  to the left half (`embL`, the identity on points) and the right half (`embR`, indices shifted
  by the strand counts of the left half). Hence the glued matching is juxtaposed
  (`compPartner_tens`) and the loops add (`loops_tens`, counting closed components by their
  least middle point).
* `tensD_id`, `tensD_id_zero`, `castD_zero_tensD` (units), `tensD_assoc` (associativity, read
  through `castD` along `(n + n') + n'' = n + (n' + n'')`).

## Morphisms and the monoidal category

* `tensL δ : (n ⟶ m) →ₗ (n' ⟶ m') →ₗ (n + n' ⟶ m + m')`, the bilinear extension;
  `tensL_dg_dg`, `tensL_id`, `tensL_comp` (interchange `(f ⊗ g) ≫ (f' ⊗ g') = (f ≫ f') ⊗ (g ≫ g')`,
  hence functoriality in each variable), `tensL_assoc`, `tensL_unit_left`, `tensL_unit_right`.
* `instance : MonoidalCategory (TLCat K δ)`, through `MonoidalCategory.ofTensorHom`. Objects
  add strand counts; the unit is the empty object `obj δ 0`; the associator and unitors are
  `eqToIso` of `Nat.add_assoc`, `Nat.zero_add`, `Nat.add_zero`, so pentagon and triangle hold
  because every arrow in them is an `eqToHom` (`pentagon_aux`, `triangle_aux`).

## The Kauffman crossing (stretch)

For a unit `A` with `δ = −(A² + A⁻²)`:

* `kauf δ A = A·𝟙 + A⁻¹·U : obj 2 ⟶ obj 2`, invertible with inverse `kauf δ A⁻¹`
  (`kauf_comp_kauf_inv`, `kauf_inv_comp_kauf`, `kaufIso`);
* `kauf_tens_id`, `id_tens_kauf`: `σ ⊗ |` and `| ⊗ σ` are `A + A⁻¹U₁` and `A + A⁻¹U₂`;
* `kauf_braid`: the Yang–Baxter relation `(σ⊗|)(|⊗σ)(σ⊗|) = (|⊗σ)(σ⊗|)(|⊗σ)`;
* `kauf_sq`: `σ ≫ σ = A²·𝟙 + (1 − A⁻⁴)·U`, and `kauf_sq_ne_id_rat`: at `A = 2` over `ℚ`,
  `σ ≫ σ ≠ 𝟙`. The crossing is not symmetric, and nothing here assumes it is.

## Not proved here

* A `BraidedCategory (TLCat K δ)` instance: the crossing of `n` strands over `m` strands, its
  naturality in all diagrams (sliding cups and caps through crossings) and the hexagon axioms.
  Only the two-strand crossing, its inverse and the braid relation on three strands are proved.
* A monoidal structure on `Karoubi (TLCat K δ)` (Mathlib has none), and the monoidal structure
  of the fibre functor `rhoF` (M7 monoidal), both parts of M10.

Non-vacuity over `ℚ`: the loop count of `(U ⊗ U)` stacked on itself is `2`; in `TLCat ℚ 3`,
`(U ⊗ U) ≫ (U ⊗ U) = 9 • (U ⊗ U) ≠ 0` through the monoidal instance; the braid relation and
`σ ≫ σ ≠ 𝟙` at `A = 2`.

No `sorry`, no axiom, no `native_decide`; `decide` only on the six-position word of
`| ⊗ U` (`tensD_id_U`) and of `U ≠ id` on two strands.
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLRect

open RTL RTL.Assoc

/-! ## The juxtaposed matching -/

/-- The position of a boundary point of the left diagram after the block of `K` positions of the
right diagram is inserted at position `n`. -/
def tsh (n K q : ℕ) : ℕ := if q < n then q else q + K

/-- The old position of a boundary point of the left diagram. -/
def untsh (n K p : ℕ) : ℕ := if p < n then p else p - K

/-- The matching of `d ⊗ d'`: the boundary word of `d'` (its `K = n' + m'` positions) sits as one
block at position `n` of the boundary word of `d`, between the bottom points of `d` and its top
points. Positions in the block are matched by `σ` (shifted by `n`), the others by `π`
(conjugated by the order-preserving insertion `tsh`). -/
def tensPi (n K : ℕ) (π σ : ℕ → ℕ) (p : ℕ) : ℕ :=
  if p < n then tsh n K (π p) else if p < n + K then n + σ (p - n) else tsh n K (π (p - K))

section Tsh
variable {n K : ℕ}
theorem untsh_tsh (q : ℕ) : untsh n K (tsh n K q) = q := by unfold untsh tsh; split_ifs <;> omega
theorem tsh_untsh {p : ℕ} (h : p < n ∨ n + K ≤ p) : tsh n K (untsh n K p) = p := by
  unfold untsh tsh; split_ifs <;> omega
theorem tsh_out (q : ℕ) : tsh n K q < n ∨ n + K ≤ tsh n K q := by unfold tsh; split_ifs <;> omega
theorem tsh_lt_tsh {q r : ℕ} : tsh n K q < tsh n K r ↔ q < r := by unfold tsh; split_ifs <;> omega
theorem tsh_inj {q r : ℕ} (h : tsh n K q = tsh n K r) : q = r := by
  unfold tsh at h; split_ifs at h <;> omega
theorem tsh_bound {q N : ℕ} (h : q < N) : tsh n K q < N + K := by unfold tsh; split_ifs <;> omega
theorem untsh_bound {p N : ℕ} (hn : n ≤ N) (h : p < N + K) (h' : p < n ∨ n + K ≤ p) : untsh n K p < N := by
  unfold untsh; split_ifs <;> omega
end Tsh

theorem tensPi_tsh (n K : ℕ) (π σ : ℕ → ℕ) (q : ℕ) :
    tensPi n K π σ (tsh n K q) = tsh n K (π q) := by
  unfold tensPi
  by_cases h : q < n
  · rw [show tsh n K q = q by simp [tsh, h], if_pos h]
  · rw [show tsh n K q = q + K by simp [tsh, h], if_neg (by omega), if_neg (by omega),
      Nat.add_sub_cancel]

theorem tensPi_blk (n K : ℕ) (π σ : ℕ → ℕ) {r : ℕ} (hr : r < K) :
    tensPi n K π σ (n + r) = n + σ r := by
  unfold tensPi; rw [if_neg (by omega), if_pos (by omega), Nat.add_sub_cancel_left]

/-- A position is either in the inserted block or the image of a left position. -/
theorem pos_cases (n K p : ℕ) :
    (∃ r, r < K ∧ p = n + r) ∨ (p < n ∨ n + K ≤ p) := by
  by_cases h : n ≤ p ∧ p < n + K
  · exact Or.inl ⟨p - n, by omega, by omega⟩
  · exact Or.inr (by omega)

/-- `d ⊗ d'` is a fixed-point-free involution: on the block it is `σ` shifted, elsewhere `π`
conjugated by the order-preserving insertion, and neither part leaves its region. -/
theorem tensPi_invol {N K T n : ℕ} {π σ : ℕ → ℕ} (hn : n ≤ N) (hT : T = N + K) (hI : IsInvol N π)
    (hJ : IsInvol K σ) : IsInvol T (tensPi n K π σ) := by
  subst hT
  intro p hp
  rcases pos_cases n K p with ⟨r, hr, rfl⟩ | hout
  · obtain ⟨a1, a2, a3⟩ := hJ r hr
    rw [tensPi_blk n K π σ hr, tensPi_blk n K π σ a1, a3]
    exact ⟨by omega, by omega, rfl⟩
  · obtain ⟨q, hq, rfl⟩ : ∃ q, q < N ∧ p = tsh n K q :=
      ⟨untsh n K p, untsh_bound hn hp hout, (tsh_untsh hout).symm⟩
    obtain ⟨a1, a2, a3⟩ := hI q hq
    rw [tensPi_tsh, tensPi_tsh, a3]
    exact ⟨tsh_bound a1, fun h => a2 (tsh_inj h), rfl⟩

/-- `d ⊗ d'` is planar. Two arcs of the same diagram cross after juxtaposition iff they crossed
before (the insertion is order preserving). An arc of `d'` lies inside the block `[n, n + K)`
and an arc of `d` has no end in it, so an arc of `d` and an arc of `d'` are either nested or
disjoint: they never cross. -/
theorem tensPi_nonCross {N K T n : ℕ} {π σ : ℕ → ℕ} (hn : n ≤ N) (hT : T = N + K)
    (hJ : IsInvol K σ) (hX : NonCross N π) (hY : NonCross K σ) :
    NonCross T (tensPi n K π σ) := by
  subst hT
  intro a ha b hb hab hbb hc
  rcases pos_cases n K a with ⟨r, hr, rfl⟩ | haout <;>
    rcases pos_cases n K b with ⟨s, hs, rfl⟩ | hbout
  · rw [tensPi_blk n K π σ hr] at hab hc
    rw [tensPi_blk n K π σ hs] at hbb hc
    exact hY r hr s hs (by omega) (by omega) ⟨by omega, by omega, by omega⟩
  · obtain ⟨q, hq, rfl⟩ : ∃ q, q < N ∧ b = tsh n K q :=
      ⟨untsh n K b, untsh_bound hn hb hbout, (tsh_untsh hbout).symm⟩
    rw [tensPi_blk n K π σ hr] at hab hc
    have := (hJ r hr).1
    omega
  · obtain ⟨q, hq, rfl⟩ : ∃ q, q < N ∧ a = tsh n K q :=
      ⟨untsh n K a, untsh_bound hn ha haout, (tsh_untsh haout).symm⟩
    rw [tensPi_blk n K π σ hs] at hbb hc
    rw [tensPi_tsh] at hab hc
    have := (hJ s hs).1
    have := tsh_out (n := n) (K := K) (π q)
    omega
  · obtain ⟨q, hq, rfl⟩ : ∃ q, q < N ∧ a = tsh n K q :=
      ⟨untsh n K a, untsh_bound hn ha haout, (tsh_untsh haout).symm⟩
    obtain ⟨r, hr, rfl⟩ : ∃ r, r < N ∧ b = tsh n K r :=
      ⟨untsh n K b, untsh_bound hn hb hbout, (tsh_untsh hbout).symm⟩
    rw [tensPi_tsh] at hab hbb hc
    rw [tensPi_tsh] at hc
    rw [tsh_lt_tsh] at hab hbb
    simp only [tsh_lt_tsh] at hc
    exact hX q hq r hr hab hbb hc

/-- **The juxtaposition of two diagrams**: `d ⊗ d' : n + n' → m + m'`, with `d'` to the right
of `d`. Its boundary matching is `tensPi`, a non-crossing fixed-point-free involution
(`tensPi_invol`, `tensPi_nonCross`). -/
def tensD {n m n' m' : ℕ} (d : TLDiagram n m) (d' : TLDiagram n' m') :
    TLDiagram (n + n') (m + m') :=
  mkD (n + n') (m + m') (tensPi n (n' + m') (partner d.w) (partner d'.w))
    (tensPi_invol (N := n + m) (by omega) (by omega) (isInvol_partner d) (isInvol_partner d'))
    (tensPi_nonCross (N := n + m) (by omega) (by omega) (isInvol_partner d') (nonCross_partner d)
      (nonCross_partner d'))

theorem partner_tensD {n m n' m' : ℕ} (d : TLDiagram n m) (d' : TLDiagram n' m') {p : ℕ}
    (hp : p < n + n' + (m + m')) :
    partner (tensD d d').w p = tensPi n (n' + m') (partner d.w) (partner d'.w) p := partner_mkD hp

/-! ## The glued picture of two juxtaposed diagrams -/

/-- The points of the right-hand picture inside the glued picture of the juxtaposition: bottom,
middle and top indices shifted by the strand counts `a`, `b`, `c` of the left-hand picture. -/
def shR (a b c : ℕ) : Pt → Pt
  | .bot i => .bot (a + i)
  | .mid j => .mid (b + j)
  | .top l => .top (c + l)

section Glue
variable {n m k n' m' k' : ℕ}

theorem P1_tensL (d : TLDiagram n m) (d' : TLDiagram n' m') {x : Pt} (hx : OldPt n m k x) :
    P1 (n + n') (m + m') (tensD d d').w x = P1 n m d.w x := by
  cases x with
  | bot i =>
    have hi : i < n := hx
    obtain ⟨hlt, -, -⟩ := isInvol_partner d i (by omega)
    simp only [P1_bot]
    rw [partner_tensD d d' (by omega)]
    unfold tensPi; rw [if_pos hi]; unfold tsh; split_ifs <;> first | rfl | omega | (congr 1; omega)
  | mid j =>
    have hj : j < m := hx
    obtain ⟨hlt, -, -⟩ := isInvol_partner d (n + m - 1 - j) (by omega)
    simp only [P1_mid]
    rw [show n + n' + (m + m') - 1 - j = tsh n (n' + m') (n + m - 1 - j) by
      unfold tsh; split_ifs <;> omega]
    rw [partner_tensD d d' (by unfold tsh; split_ifs <;> omega), tensPi_tsh]
    unfold tsh; split_ifs <;> first | rfl | omega | (congr 1; omega)
  | top l => rfl

theorem P1_tensR (d : TLDiagram n m) (d' : TLDiagram n' m') {x : Pt} (hx : OldPt n' m' k' x) :
    P1 (n + n') (m + m') (tensD d d').w (shR n m k x) = shR n m k (P1 n' m' d'.w x) := by
  cases x with
  | bot i =>
    have hi : i < n' := hx
    obtain ⟨hlt, -, -⟩ := isInvol_partner d' i (by omega)
    simp only [shR, P1_bot]
    rw [partner_tensD d d' (by omega), tensPi_blk _ _ _ _ (by omega)]
    split_ifs <;> first | rfl | omega | (congr 1; omega)
  | mid j =>
    have hj : j < m' := hx
    obtain ⟨hlt, -, -⟩ := isInvol_partner d' (n' + m' - 1 - j) (by omega)
    simp only [shR, P1_mid]
    rw [show n + n' + (m + m') - 1 - (m + j) = n + (n' + m' - 1 - j) by omega,
      partner_tensD d d' (by omega), tensPi_blk _ _ _ _ (by omega)]
    split_ifs <;> first | rfl | omega | (congr 1; omega)
  | top l => rfl

theorem P2_tensL (e : TLDiagram m k) (e' : TLDiagram m' k') {x : Pt} (hx : OldPt n m k x) :
    P2 (m + m') (k + k') (tensD e e').w x = P2 m k e.w x := by
  cases x with
  | bot i => rfl
  | mid j =>
    have hj : j < m := hx
    obtain ⟨hlt, -, -⟩ := isInvol_partner e j (by omega)
    simp only [P2_mid]
    rw [partner_tensD e e' (by omega)]
    unfold tensPi; rw [if_pos hj]; unfold tsh; split_ifs <;> first | rfl | omega | (congr 1; omega)
  | top l =>
    have hl : l < k := hx
    obtain ⟨hlt, -, -⟩ := isInvol_partner e (m + k - 1 - l) (by omega)
    simp only [P2_top]
    rw [show m + m' + (k + k') - 1 - l = tsh m (m' + k') (m + k - 1 - l) by
      unfold tsh; split_ifs <;> omega]
    rw [partner_tensD e e' (by unfold tsh; split_ifs <;> omega), tensPi_tsh]
    unfold tsh; split_ifs <;> first | rfl | omega | (congr 1; omega)

theorem P2_tensR (e : TLDiagram m k) (e' : TLDiagram m' k') {x : Pt} (hx : OldPt n' m' k' x) :
    P2 (m + m') (k + k') (tensD e e').w (shR n m k x) = shR n m k (P2 m' k' e'.w x) := by
  cases x with
  | bot i => rfl
  | mid j =>
    have hj : j < m' := hx
    obtain ⟨hlt, -, -⟩ := isInvol_partner e' j (by omega)
    simp only [shR, P2_mid]
    rw [partner_tensD e e' (by omega), tensPi_blk _ _ _ _ (by omega)]
    split_ifs <;> first | rfl | omega | (congr 1; omega)
  | top l =>
    have hl : l < k' := hx
    obtain ⟨hlt, -, -⟩ := isInvol_partner e' (m' + k' - 1 - l) (by omega)
    simp only [shR, P2_top]
    rw [show m + m' + (k + k') - 1 - (k + l) = m + (m' + k' - 1 - l) by omega,
      partner_tensD e e' (by omega), tensPi_blk _ _ _ _ (by omega)]
    split_ifs <;> first | rfl | omega | (congr 1; omega)

end Glue

/-! ## A glued picture embedded in a larger one

The glued picture of `d₁ ⊗ d₂` over `e₁ ⊗ e₂` is the disjoint union of the glued pictures of
`d₁` over `e₁` and of `d₂` over `e₂`. Rather than argue twice, we say once what it means for one
picture (maps `f₁`, `f₂`, domains `D`, `mS` middle points) to sit inside another (`g₁`, `g₂`,
`DQ`, `mQ`) along a map of points `ι`, and derive what is transported: walks, their end points,
connected components and closed loops. -/

section Emb

variable {f1 f2 g1 g2 : Pt → Pt} {mS mQ : ℕ} {D DQ : Bool → Pt → Prop} {ι : Pt → Pt}

/-- `ι` embeds the picture `(f₁, f₂, D)` into `(g₁, g₂, DQ)`: it commutes with both steps on
every point of the small picture, sends domains into domains and back, middle points to middle
points and outer points to outer points of the same side, and is injective. -/
structure Emb (f1 f2 g1 g2 : Pt → Pt) (mS mQ : ℕ) (D DQ : Bool → Pt → Prop) (ι : Pt → Pt) :
    Prop where
  map : ∀ b b' x, D b' x → F g1 g2 b (ι x) = ι (F f1 f2 b x)
  dom : ∀ b x, D b x → DQ b (ι x)
  back : ∀ b b' x, D b' x → DQ b (ι x) → D b x
  mid : ∀ b x, D b x → (IsMid mQ (ι x) ↔ IsMid mS x)
  inj : ∀ x y, ι x = ι y → x = y
  side : ∀ x, bOf (ι x) = bOf x
  outer : ∀ x, (∀ j, x ≠ .mid j) → ∀ j, ι x ≠ .mid j
  le : mS ≤ mQ

/-- A step of either map keeps a point of the small picture in the small picture: inside its
domain by the involution property, outside it the point is outer and fixed. -/
theorem valid_F (H : WalkHyp f1 f2 mS D) {x : Pt} (hx : ∃ b', D b' x) (b : Bool) :
    ∃ b', D b' (F f1 f2 b x) := by
  obtain ⟨b', hb'⟩ := hx
  by_cases hbb : b = b'
  · subst hbb; exact ⟨b, (H.inv b x hb').1⟩
  by_cases hm : ∃ j, x = .mid j
  · obtain ⟨j, rfl⟩ := hm
    have hj : j < mS := H.midValid b' j hb'
    have hD : D b (.mid j) := H.mid b _ (show IsMid mS (.mid j) from hj)
    exact ⟨b, (H.inv b _ hD).1⟩
  · have hout : ∀ j, x ≠ .mid j := fun j h => hm ⟨j, h⟩
    have hfix := H.fix b' x hb' hout
    have hb : b = !b' := by cases b <;> cases b' <;> simp_all
    rw [hb, hfix]; exact ⟨b', hb'⟩

theorem alt_emb (E : Emb f1 f2 g1 g2 mS mQ D DQ ι) (H : WalkHyp f1 f2 mS D) (b : Bool) {x : Pt}
    (hx : ∃ b', D b' x) : ∀ t, alt g1 g2 b (ι x) t = ι (alt f1 f2 b x t) ∧
      ∃ b', D b' (alt f1 f2 b x t)
  | 0 => ⟨rfl, hx⟩
  | t + 1 => by
    obtain ⟨h1, b', h2⟩ := alt_emb E H b hx t
    rw [alt_succ, alt_succ, h1, E.map _ _ _ h2]
    exact ⟨rfl, valid_F H ⟨b', h2⟩ _⟩

/-- **Walks are transported.** The far end of the strand from an outer point of the small
picture, computed in the large picture, is the image of the far end computed in the small one. -/
theorem endOf_emb (E : Emb f1 f2 g1 g2 mS mQ D DQ ι) (H : WalkHyp f1 f2 mS D)
    (HQ : WalkHyp g1 g2 mQ DQ) {x0 : Pt} (hx0 : D (bOf x0) x0) (hout : ∀ j, x0 ≠ .mid j) :
    (endOf mQ g1 g2 (ι x0)).1 = ι (endOf mS f1 f2 x0).1 := by
  have hnm : ¬ IsMid mS x0 := fun h => by obtain ⟨j, hj, _⟩ := h.eq; exact hout j hj
  obtain ⟨T, hT, hTm⟩ := exists_end H hx0 hnm (H.fix _ _ hx0 hout)
  have hx0' : DQ (bOf (ι x0)) (ι x0) := by rw [E.side]; exact E.dom _ _ hx0
  have hout' := E.outer x0 hout
  have hT' : IsEnd (f1 := g1) (f2 := g2) (m := mQ) (bOf (ι x0)) (ι x0) T := by
    rw [E.side]
    refine ⟨hT.1, ?_, fun s h1 h2 => ?_⟩
    · obtain ⟨e1, b', e2⟩ := alt_emb E H (bOf x0) ⟨_, hx0⟩ T
      rw [e1, E.mid _ _ e2]; exact hT.2.1
    · obtain ⟨e1, b', e2⟩ := alt_emb E H (bOf x0) ⟨_, hx0⟩ s
      rw [e1, E.mid _ _ e2]; exact hT.2.2 s h1 h2
  rw [endOf_eq HQ hx0' hout' hT' (by have := E.le; omega), endOf_eq H hx0 hout hT hTm, E.side]
  exact (alt_emb E H (bOf x0) ⟨_, hx0⟩ T).1

theorem conn_emb_up (E : Emb f1 f2 g1 g2 mS mQ D DQ ι) {u v : Pt} (h : Conn f1 f2 D u v) :
    Conn g1 g2 DQ (ι u) (ι v) := by
  induction h with
  | rel x y hxy =>
    obtain ⟨b, hb, rfl⟩ := hxy
    exact Relation.EqvGen.rel _ _ ⟨b, E.dom b x hb, E.map b b x hb⟩
  | refl => exact Relation.EqvGen.refl _
  | symm _ _ _ ih => exact Relation.EqvGen.symm _ _ ih
  | trans _ _ _ _ _ ih1 ih2 => exact Relation.EqvGen.trans _ _ _ ih1 ih2

/-- **Components are transported back.** A point of the large picture connected to the image of
a point of the small picture is itself an image, connected in the small picture. Each step of
the large picture from an image is the image of a step (`map`), and each step into an image comes
from one, because the steps are involutions (`back`). -/
theorem conn_emb_down (E : Emb f1 f2 g1 g2 mS mQ D DQ ι) (H : WalkHyp f1 f2 mS D)
    (HQ : WalkHyp g1 g2 mQ DQ) {u v : Pt} (h : Conn g1 g2 DQ u v) :
    (∀ x, (∃ b, D b x) → u = ι x → ∃ y, (∃ b, D b y) ∧ v = ι y ∧ Conn f1 f2 D x y) ∧
    (∀ y, (∃ b, D b y) → v = ι y → ∃ x, (∃ b, D b x) ∧ u = ι x ∧ Conn f1 f2 D y x) := by
  induction h with
  | rel u v huv =>
    obtain ⟨b, hb, hv⟩ := huv
    constructor
    · rintro x ⟨b', hx⟩ rfl
      have hbx : D b x := E.back b b' x hx hb
      refine ⟨F f1 f2 b x, ⟨b, (H.inv b x hbx).1⟩, ?_, Relation.EqvGen.rel _ _ ⟨b, hbx, rfl⟩⟩
      rw [← hv, E.map b b' x hx]
    · rintro y ⟨b', hy⟩ rfl
      have hQ := HQ.inv b u hb
      rw [hv] at hQ
      have hby : D b y := E.back b b' y hy hQ.1
      refine ⟨F f1 f2 b y, ⟨b, (H.inv b y hby).1⟩, ?_, Relation.EqvGen.rel _ _ ⟨b, hby, rfl⟩⟩
      rw [← E.map b b' y hy, hQ.2.1]
  | refl =>
    exact ⟨fun x hx h => ⟨x, hx, h, Relation.EqvGen.refl _⟩,
      fun y hy h => ⟨y, hy, h, Relation.EqvGen.refl _⟩⟩
  | symm _ _ _ ih => exact ⟨ih.2, ih.1⟩
  | trans u v w _ _ ih1 ih2 =>
    constructor
    · intro x hx hu
      obtain ⟨y, hy, hv, hxy⟩ := ih1.1 x hx hu
      obtain ⟨z, hz, hw, hyz⟩ := ih2.1 y hy hv
      exact ⟨z, hz, hw, Relation.EqvGen.trans _ _ _ hxy hyz⟩
    · intro z hz hw
      obtain ⟨y, hy, hv, hzy⟩ := ih2.2 z hz hw
      obtain ⟨x, hx, hu, hyx⟩ := ih1.2 y hy hv
      exact ⟨x, hx, hu, Relation.EqvGen.trans _ _ _ hzy hyx⟩

/-- **Closed loops are transported.** A middle point of the small picture lies on a closed loop
of the large picture iff it lies on one of the small picture. -/
theorem closed_emb_iff (E : Emb f1 f2 g1 g2 mS mQ D DQ ι) (H : WalkHyp f1 f2 mS D)
    (HQ : WalkHyp g1 g2 mQ DQ) {j : ℕ} (hj : j < mS) :
    Closed g1 g2 mQ DQ (ι (.mid j)) ↔ Closed f1 f2 mS D (.mid j) := by
  have hjD : D true (.mid j) := H.mid true _ (show IsMid mS (.mid j) from hj)
  constructor
  · intro hc v hv
    obtain ⟨b, hbv⟩ := conn_valid H hv hjD
    exact (E.mid b v hbv).mp (hc _ (conn_emb_up E hv))
  · intro hc v hv
    obtain ⟨y, ⟨b, hby⟩, rfl, hy⟩ := (conn_emb_down E H HQ hv).1 _ ⟨true, hjD⟩ rfl
    exact (E.mid b y hby).mpr (hc y hy)

/-- Two middle points of the small picture are connected in the large picture iff in the small
one. -/
theorem midConn_emb_iff (E : Emb f1 f2 g1 g2 mS mQ D DQ ι) (H : WalkHyp f1 f2 mS D)
    (HQ : WalkHyp g1 g2 mQ DQ) {x y : ℕ} (hx : x < mS) :
    Conn g1 g2 DQ (ι (.mid x)) (ι (.mid y)) ↔ Conn f1 f2 D (.mid x) (.mid y) := by
  have hxD : D true (.mid x) := H.mid true _ (show IsMid mS (.mid x) from hx)
  refine ⟨fun h => ?_, conn_emb_up E⟩
  obtain ⟨z, -, hz, hc⟩ := (conn_emb_down E H HQ h).1 _ ⟨true, hxD⟩ rfl
  rwa [E.inj _ _ hz]

end Emb

/-! ## The two halves of the glued picture of a juxtaposition -/

section Halves

variable {n m k n' m' k' : ℕ} (d1 : TLDiagram n m) (e1 : TLDiagram m k)
  (d2 : TLDiagram n' m') (e2 : TLDiagram m' k')

/-- The glued picture of `d₁` over `e₁` is the left part of that of `d₁ ⊗ d₂` over `e₁ ⊗ e₂`. -/
theorem embL : Emb (P1 n m d1.w) (P2 m k e1.w) (P1 (n + n') (m + m') (tensD d1 d2).w)
    (P2 (m + m') (k + k') (tensD e1 e2).w) m (m + m') (DG n m k) (DG (n + n') (m + m') (k + k'))
    (fun x => x) where
  map b b' x hx := by
    have ho := old_of_DG hx
    cases b
    · exact P2_tensL e1 e2 ho
    · exact P1_tensL (k := k) d1 d2 ho
  dom b x hx := by cases b <;> cases x <;> simp_all [DG, V1, V2] <;> omega
  back b b' x hx hQ := by
    have ho := old_of_DG hx
    cases b <;> cases x <;> simp_all [DG, V1, V2, OldPt]
  mid b x hx := by
    have ho := old_of_DG hx
    cases x <;> simp_all [IsMid, OldPt]; omega
  inj _ _ h := h
  side _ := rfl
  outer _ h := h
  le := by omega

/-- The glued picture of `d₂` over `e₂` is the right part, shifted past the strands of `d₁`,
`e₁`. -/
theorem embR : Emb (P1 n' m' d2.w) (P2 m' k' e2.w) (P1 (n + n') (m + m') (tensD d1 d2).w)
    (P2 (m + m') (k + k') (tensD e1 e2).w) m' (m + m') (DG n' m' k')
    (DG (n + n') (m + m') (k + k')) (shR n m k) where
  map b b' x hx := by
    have ho := old_of_DG hx
    cases b
    · exact P2_tensR e1 e2 ho
    · exact P1_tensR (k := k) d1 d2 ho
  dom b x hx := by cases b <;> cases x <;> simp_all [DG, V1, V2, shR]
  back b b' x hx hQ := by
    have ho := old_of_DG hx
    cases b <;> cases x <;> simp_all [DG, V1, V2, OldPt, shR]
  mid b x hx := by
    have ho := old_of_DG hx
    cases x <;> simp_all [IsMid, OldPt, shR]
  inj x y h := by cases x <;> cases y <;> simp_all [shR]
  side x := by cases x <;> rfl
  outer x h j := by cases x <;> simp_all [shR]
  le := by omega

theorem ptOf_tsh {q : ℕ} (hq : q < n + k) :
    ptOf (n + n') (k + k') (tsh n (n' + k') q) = ptOf n k q := by
  unfold tsh ptOf; split_ifs <;> first | rfl | omega | (congr 1; omega)

theorem ptOf_blk {r : ℕ} (hr : r < n' + k') :
    ptOf (n + n') (k + k') (n + r) = shR n m k (ptOf n' k' r) := by
  unfold ptOf; split_ifs <;> simp only [shR] <;> first | rfl | omega | (congr 1; omega)

theorem posOf_tensL {y : Pt} (hy : OldPt n m k y) (hout : ∀ j, y ≠ .mid j) :
    posOf (n + n') (k + k') y = tsh n (n' + k') (posOf n k y) := by
  cases y with
  | bot i => have : i < n := hy; simp [posOf, tsh, this]
  | mid j => exact absurd rfl (hout j)
  | top l => have : l < k := hy; simp only [posOf, tsh]; rw [if_neg (by omega)]; omega

theorem posOf_tensR {y : Pt} (hy : OldPt n' m' k' y) (hout : ∀ j, y ≠ .mid j) :
    posOf (n + n') (k + k') (shR n m k y) = n + posOf n' k' y := by
  cases y with
  | bot i => rfl
  | mid j => exact absurd rfl (hout j)
  | top l => have : l < k' := hy; simp only [shR, posOf]; omega

/-- **The glued matching of a juxtaposition is the juxtaposition of the glued matchings.** A
boundary point of the left half follows its walk in the left half, a boundary point of the right
half its walk in the right half (`endOf_emb`). -/
theorem compPartner_tens {p : ℕ} (hp : p < n + n' + (k + k')) :
    compPartner (tensD d1 d2) (tensD e1 e2) p =
      tensPi n (n' + k') (compPartner d1 e1) (compPartner d2 e2) p := by
  rcases pos_cases n (n' + k') p with ⟨r, hr, rfl⟩ | hout
  · rw [tensPi_blk _ _ _ _ hr, compPartner_def, ptOf_blk (m := m) hr]
    obtain ⟨hD, hout⟩ := outer_ptOf n' m' k' hr
    rw [endOf_emb (embR d1 e1 d2 e2) (walkHyp d2 e2) (walkHyp _ _) hD hout]
    obtain ⟨hyD, hyout, -, -⟩ := endOf_spec (walkHyp d2 e2) hD hout
    rw [posOf_tensR (old_of_DG hyD) hyout]
    rfl
  · obtain ⟨q, hq, rfl⟩ : ∃ q, q < n + k ∧ p = tsh n (n' + k') q :=
      ⟨untsh n (n' + k') p, untsh_bound (by omega) (by omega) hout, (tsh_untsh hout).symm⟩
    rw [tensPi_tsh, compPartner_def, ptOf_tsh hq]
    obtain ⟨hD, hout⟩ := outer_ptOf n m k hq
    have := endOf_emb (embL d1 e1 d2 e2) (walkHyp d1 e1) (walkHyp _ _) hD hout
    try simp only at this
    rw [this]
    obtain ⟨hyD, hyout, -, -⟩ := endOf_spec (walkHyp d1 e1) hD hout
    rw [posOf_tensL (old_of_DG hyD) hyout]
    rfl

end Halves

/-! ## Loops of a juxtaposition -/

section Loops

variable {n m k n' m' k' : ℕ} (d1 : TLDiagram n m) (e1 : TLDiagram m k)
  (d2 : TLDiagram n' m') (e2 : TLDiagram m' k')

theorem memP_L {x : ℕ} (hx : x < m) :
    x ∈ pathMids (tensD d1 d2) (tensD e1 e2) ↔ x ∈ pathMids d1 e1 := by
  rw [mem_pathMids _ _ (by omega), mem_pathMids _ _ hx]
  exact not_congr (closed_emb_iff (embL d1 e1 d2 e2) (walkHyp _ _) (walkHyp _ _) hx)

theorem memP_R {x : ℕ} (hx : x < m') :
    m + x ∈ pathMids (tensD d1 d2) (tensD e1 e2) ↔ x ∈ pathMids d2 e2 := by
  rw [mem_pathMids _ _ (by omega), mem_pathMids _ _ hx]
  exact not_congr (closed_emb_iff (embR d1 e1 d2 e2) (walkHyp _ _) (walkHyp _ _) hx)

/-- A middle point connected to a left middle point is a left middle point. -/
theorem midConn_down_L {x y : ℕ} (hx : x < m) (h : MidConn (tensD d1 d2) (tensD e1 e2) y x) :
    y < m ∧ MidConn d1 e1 y x := by
  have hxD : DG n m k true (.mid x) := hx
  obtain ⟨z, ⟨b, hz⟩, hzy, hc⟩ :=
    (conn_emb_down (embL d1 e1 d2 e2) (walkHyp _ _) (walkHyp _ _) (Relation.EqvGen.symm _ _ h)).1
      _ ⟨true, hxD⟩ rfl
  subst hzy
  exact ⟨(walkHyp d1 e1).midValid b y hz, Relation.EqvGen.symm _ _ hc⟩

/-- A middle point connected to a right middle point is a right middle point. -/
theorem midConn_down_R {x y : ℕ} (hx : x < m')
    (h : MidConn (tensD d1 d2) (tensD e1 e2) y (m + x)) :
    ∃ y', y = m + y' ∧ y' < m' ∧ MidConn d2 e2 y' x := by
  have hxD : DG n' m' k' true (.mid x) := hx
  obtain ⟨z, ⟨b, hz⟩, hzy, hc⟩ :=
    (conn_emb_down (embR d1 e1 d2 e2) (walkHyp _ _) (walkHyp _ _) (Relation.EqvGen.symm _ _ h)).1
      _ ⟨true, hxD⟩ rfl
  cases z with
  | bot i => simp [shR] at hzy
  | top l => simp [shR] at hzy
  | mid j =>
    simp only [shR, Pt.mid.injEq] at hzy
    exact ⟨j, hzy, (walkHyp d2 e2).midValid b j hz, Relation.EqvGen.symm _ _ hc⟩

theorem isRep_tensL {x : ℕ} (hx : x < m) :
    IsRep (m + m') (pathMids (tensD d1 d2) (tensD e1 e2)) (MidConn (tensD d1 d2) (tensD e1 e2)) x ↔
      IsRep m (pathMids d1 e1) (MidConn d1 e1) x := by
  unfold IsRep
  rw [memP_L d1 e1 d2 e2 hx]
  refine and_congr_right fun _ => ⟨fun hmin y hy hyP hr => ?_, fun hmin y hy hyP hr => ?_⟩
  · exact hmin y (by omega) (by rwa [memP_L d1 e1 d2 e2 hy])
      (conn_emb_up (embL d1 e1 d2 e2) hr)
  · obtain ⟨hy', hr'⟩ := midConn_down_L d1 e1 d2 e2 hx hr
    exact hmin y hy' (by rwa [← memP_L d1 e1 d2 e2 hy']) hr'

theorem isRep_tensR {x : ℕ} (hx : x < m') :
    IsRep (m + m') (pathMids (tensD d1 d2) (tensD e1 e2)) (MidConn (tensD d1 d2) (tensD e1 e2))
        (m + x) ↔ IsRep m' (pathMids d2 e2) (MidConn d2 e2) x := by
  unfold IsRep
  rw [memP_R d1 e1 d2 e2 hx]
  refine and_congr_right fun _ => ⟨fun hmin y hy hyP hr => ?_, fun hmin y hy hyP hr => ?_⟩
  · have := hmin (m + y) (by omega) (by rwa [memP_R d1 e1 d2 e2 hy])
      (conn_emb_up (embR d1 e1 d2 e2) hr)
    omega
  · obtain ⟨y', rfl, hy', hr'⟩ := midConn_down_R d1 e1 d2 e2 hx hr
    have := hmin y' hy' (by rwa [← memP_R d1 e1 d2 e2 hy']) hr'
    omega

/-- Counting a predicate on `[0, m + m')` by its two blocks. -/
theorem card_filter_range_add {m m' : ℕ} (P Q R : ℕ → Prop) {iP : DecidablePred P}
    {iQ : DecidablePred Q} {iR : DecidablePred R} (hQ : ∀ x < m, P x ↔ Q x) (hR : ∀ x < m', P (m + x) ↔ R x) :
    ((Finset.range (m + m')).filter P).card =
      ((Finset.range m).filter Q).card + ((Finset.range m').filter R).card := by
  rw [Finset.range_add_eq_union, Finset.filter_union,
    Finset.card_union_of_disjoint
      ((Finset.disjoint_range_addLeftEmbedding m (Finset.range m')).mono
        (Finset.filter_subset _ _) (Finset.filter_subset _ _)),
    Finset.filter_map, Finset.card_map]
  congr 1
  · congr 1
    exact Finset.filter_congr fun x hx => hQ x (Finset.mem_range.mp hx)
  · congr 1
    exact Finset.filter_congr fun x hx => hR x (Finset.mem_range.mp hx)

/-- **Loops add under juxtaposition.** The closed components of the glued picture of
`d₁ ⊗ d₂` over `e₁ ⊗ e₂` are those of the left half and those of the right half: counting them
by their least middle point (`compRaw_loops`), the middle points `< m` give the loops of the
left half and the middle points `m + x` those of the right half. -/
theorem loops_tens :
    (compRaw (n + n') (m + m') (k + k') (tensD d1 d2).w (tensD e1 e2).w).2 =
      (compRaw n m k d1.w e1.w).2 + (compRaw n' m' k' d2.w e2.w).2 := by
  rw [compRaw_loops, compRaw_loops, compRaw_loops]
  exact card_filter_range_add _ _ _ (fun x hx => isRep_tensL d1 e1 d2 e2 hx)
    (fun x hx => isRep_tensR d1 e1 d2 e2 hx)

end Loops

/-- **The interchange law, diagram level.** If `d₁` over `e₁` stacks to `f₁` with `L₁` loops and
`d₂` over `e₂` stacks to `f₂` with `L₂` loops, then `d₁ ⊗ d₂` over `e₁ ⊗ e₂` stacks to
`f₁ ⊗ f₂` with `L₁ + L₂` loops: the glued picture of the juxtaposition is the disjoint union of
the two glued pictures, so its boundary matching is the juxtaposed matching
(`compPartner_tens`) and its loops are the loops of both halves (`loops_tens`). -/
theorem tensD_comp {n m k n' m' k' : ℕ} {d1 : TLDiagram n m} {e1 : TLDiagram m k}
    {d2 : TLDiagram n' m'} {e2 : TLDiagram m' k'} {f1 : TLDiagram n k} {f2 : TLDiagram n' k'}
    {L1 L2 : ℕ} (h1 : d1.comp e1 = some (f1, L1)) (h2 : d2.comp e2 = some (f2, L2)) :
    (tensD d1 d2).comp (tensD e1 e2) = some (tensD f1 f2, L1 + L2) := by
  refine comp_eq_some _ _ _ _ (fun p hp => ?_) ?_
  · rw [compPartner_tens d1 e1 d2 e2 hp, partner_tensD f1 f2 hp]
    unfold tensPi
    split_ifs with ha hb
    · rw [partner_of_comp h1 _ (by omega)]
    · rw [partner_of_comp h2 _ (by omega)]
    · rw [partner_of_comp h1 _ (by omega)]
  · rw [loops_tens, ← comp_snd h1, ← comp_snd h2]

/-! ## Identities, units and associativity of juxtaposition -/

/-- **Juxtaposing identities gives the identity.** -/
theorem tensD_id (n n' : ℕ) : tensD (TLDiagram.id n) (TLDiagram.id n') = TLDiagram.id (n + n') := by
  refine ext_partner fun p hp => ?_
  rw [partner_tensD _ _ hp, partner_id hp]
  unfold tensPi
  split_ifs with h1 h2
  · rw [partner_id (by omega)]; unfold tsh; split_ifs <;> omega
  · rw [partner_id (by omega)]; omega
  · rw [partner_id (by omega)]; unfold tsh; split_ifs <;> omega

/-- Adding a strand on the right (`TLRectAddStrand.addD`) is juxtaposition with the identity on
one strand. -/
theorem addD_eq_tensD {n m : ℕ} (d : TLDiagram n m) : addD d = tensD d (TLDiagram.id 1) := by
  refine ext_partner fun p hp => ?_
  rw [partner_addD d hp, partner_tensD _ _ hp]
  unfold addPi tensPi
  split_ifs <;> first
    | omega
    | (rw [partner_id (by omega)]; omega)
    | (unfold sh unsh tsh; split_ifs <;> first | omega | rfl)

/-- The same diagram read with equal strand counts. -/
def castD {n m n' m' : ℕ} (hn : n = n') (hm : m = m') (d : TLDiagram n m) : TLDiagram n' m' :=
  ⟨d.w, by rw [d.len, hn, hm], d.bal⟩

@[simp] theorem castD_w {n m n' m' : ℕ} (hn : n = n') (hm : m = m') (d : TLDiagram n m) :
    (castD hn hm d).w = d.w := rfl

theorem castD_rfl {n m : ℕ} (d : TLDiagram n m) : castD rfl rfl d = d := rfl

/-- The empty diagram is a right unit for juxtaposition. -/
theorem tensD_id_zero {n m : ℕ} (d : TLDiagram n m) : tensD d (TLDiagram.id 0) = d := by
  refine ext_partner fun p hp => ?_
  rw [partner_tensD _ _ hp]
  unfold tensPi tsh
  have := (isInvol_partner d p hp).1
  split_ifs <;> first | omega | rfl

/-- The empty diagram is a left unit for juxtaposition. -/
theorem castD_zero_tensD {n m : ℕ} (d : TLDiagram n m) :
    castD (Nat.zero_add n) (Nat.zero_add m) (tensD (TLDiagram.id 0) d) = d := by
  refine ext_partner fun p hp => ?_
  rw [castD_w, partner_tensD _ _ (by omega)]
  unfold tensPi
  rw [if_neg (by omega), if_pos (by omega), Nat.zero_add, Nat.sub_zero]

theorem tsh_tsh {n n' K2 K3 q : ℕ} (h : n' ≤ K2) :
    tsh (n + n') K3 (tsh n K2 q) = tsh n (K2 + K3) q := by
  unfold tsh; split_ifs <;> omega

theorem add_tsh {n n' K3 x : ℕ} : n + tsh n' K3 x = tsh (n + n') K3 (n + x) := by
  unfold tsh; split_ifs <;> omega

/-- **Juxtaposition is associative**, up to reading the strand counts
`(n + n') + n'' = n + (n' + n'')`. Both sides insert the block of `d₃` into the block of `d₂`,
inserted into the word of `d₁`; the check is by the position of a point: in the block of `d₃`,
in the rest of the block of `d₂`, or outside both. -/
theorem tensD_assoc {n m n' m' n'' m'' : ℕ} (d1 : TLDiagram n m) (d2 : TLDiagram n' m')
    (d3 : TLDiagram n'' m'') :
    castD (Nat.add_assoc n n' n'') (Nat.add_assoc m m' m'') (tensD (tensD d1 d2) d3) =
      tensD d1 (tensD d2 d3) := by
  refine ext_partner fun p hp => ?_
  rw [castD_w, partner_tensD _ _ (by omega), partner_tensD _ _ hp]
  rcases pos_cases n (n' + n'' + (m' + m'')) p with ⟨r, hr, rfl⟩ | hout
  · rw [tensPi_blk _ _ _ _ hr, partner_tensD _ _ hr]
    rcases pos_cases n' (n'' + m'') r with ⟨s, hs, rfl⟩ | hout'
    · rw [tensPi_blk _ _ _ _ hs, ← Nat.add_assoc, tensPi_blk _ _ _ _ hs]; omega
    · obtain ⟨q, hq, rfl⟩ : ∃ q, q < n' + m' ∧ r = tsh n' (n'' + m'') q :=
        ⟨untsh n' (n'' + m'') r, untsh_bound (by omega) (by omega) hout', (tsh_untsh hout').symm⟩
      rw [tensPi_tsh, add_tsh, tensPi_tsh, partner_tensD _ _ (by omega), tensPi_blk _ _ _ _ hq,
        add_tsh]
  · obtain ⟨q, hq, rfl⟩ : ∃ q, q < n + m ∧ p = tsh n (n' + n'' + (m' + m'')) q :=
      ⟨untsh n _ p, untsh_bound (by omega) (by omega) hout, (tsh_untsh hout).symm⟩
    rw [tensPi_tsh, show n' + n'' + (m' + m'') = (n' + m') + (n'' + m'') by omega,
      ← tsh_tsh (n' := n') (by omega), tensPi_tsh, partner_tensD _ _ (by have := tsh_bound (n := n) (K := n' + m') hq; omega), tensPi_tsh,
      tsh_tsh (by omega)]

/-! ## Juxtaposition of morphisms -/

section Morphisms

open CategoryTheory

universe u

variable {K : Type u} [CommRing K] {δ : K}

variable (δ) in
/-- **Juxtaposition of morphisms**, the `K`-bilinear extension of `d, d' ↦ d ⊗ d'`. -/
noncomputable def tensL {n m n' m' : ℕ} :
    (obj δ n ⟶ obj δ m) →ₗ[K] (obj δ n' ⟶ obj δ m') →ₗ[K] (obj δ (n + n') ⟶ obj δ (m + m')) :=
  LinearMap.mk₂ K (fun f g => ∑ d, f d • ∑ d', g d' • dg (δ := δ) (tensD d d'))
    (fun f f' g => by simp only [hom_add_apply, add_smul, Finset.sum_add_distrib])
    (fun c f g => by simp only [hom_smul_apply, mul_smul, Finset.smul_sum])
    (fun f g g' => by
      simp only [hom_add_apply, add_smul, Finset.sum_add_distrib, smul_add])
    (fun c f g => by
      simp only [hom_smul_apply, mul_smul, Finset.smul_sum]
      exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => smul_comm _ _ _)

theorem tensL_apply {n m n' m' : ℕ} (f : obj δ n ⟶ obj δ m) (g : obj δ n' ⟶ obj δ m') :
    tensL δ f g = ∑ d, f d • ∑ d', g d' • dg (δ := δ) (tensD d d') := rfl

theorem tensL_dg_left {n m n' m' : ℕ} (e : TLDiagram n m) (g : obj δ n' ⟶ obj δ m') :
    tensL δ (dg e) g = ∑ d', g d' • dg (δ := δ) (tensD e d') := by
  rw [tensL_apply]
  simp only [dg_apply, ite_smul, one_smul, zero_smul, Finset.sum_ite_eq', Finset.mem_univ, if_true]

theorem tensL_dg_dg {n m n' m' : ℕ} (e : TLDiagram n m) (e' : TLDiagram n' m') :
    tensL δ (dg e) (dg e') = dg (δ := δ) (tensD e e') := by
  rw [tensL_dg_left]
  simp only [dg_apply, ite_smul, one_smul, zero_smul, Finset.sum_ite_eq', Finset.mem_univ, if_true]

/-- Juxtaposing identities gives the identity. -/
theorem tensL_id (n n' : ℕ) : tensL δ (𝟙 (obj δ n)) (𝟙 (obj δ n')) = 𝟙 (obj δ (n + n')) := by
  rw [id_eq_dg, id_eq_dg, tensL_dg_dg, tensD_id, id_eq_dg]

theorem tensL_dg_comp {n m k n' m' k' : ℕ} (d1 : TLDiagram n m) (e1 : TLDiagram m k)
    (d2 : TLDiagram n' m') (e2 : TLDiagram m' k') :
    tensL δ (dg d1) (dg d2) ≫ tensL δ (dg e1) (dg e2) =
      tensL δ (dg (δ := δ) d1 ≫ dg e1) (dg (δ := δ) d2 ≫ dg e2) := by
  obtain ⟨f1, L1, h1, -⟩ := comp_planar d1 e1
  obtain ⟨f2, L2, h2, -⟩ := comp_planar d2 e2
  rw [tensL_dg_dg, tensL_dg_dg, dg_comp (tensD_comp h1 h2), dg_comp h1, dg_comp h2, map_smul,
    LinearMap.map_smul₂, tensL_dg_dg, smul_smul, pow_add, mul_comm]

/-- **The interchange law**: `(f ⊗ g) ≫ (f' ⊗ g') = (f ≫ f') ⊗ (g ≫ g')`. On diagrams this is
`tensD_comp` (the loops of the two halves multiply as `δ^{L₁} δ^{L₂} = δ^{L₁+L₂}`); both
sides are `K`-linear in each of the four morphisms. -/
theorem tensL_comp {n m k n' m' k' : ℕ} (f : obj δ n ⟶ obj δ m) (f' : obj δ m ⟶ obj δ k)
    (g : obj δ n' ⟶ obj δ m') (g' : obj δ m' ⟶ obj δ k') :
    tensL δ f g ≫ tensL δ f' g' = tensL δ (f ≫ f') (g ≫ g') := by
  rw [eq_sum_dg δ f, eq_sum_dg δ g, eq_sum_dg δ f', eq_sum_dg δ g']
  simp only [map_sum, LinearMap.sum_apply, map_smul, LinearMap.smul_apply, Preadditive.sum_comp,
    Preadditive.comp_sum, Linear.smul_comp, Linear.comp_smul, Finset.smul_sum, smul_smul,
    tensL_dg_comp]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun c _ => Finset.sum_congr rfl fun b _ =>
    Finset.sum_congr rfl fun e _ => ?_
  congr 1
  ring

theorem tensL_dg_right {n m n' m' : ℕ} (f : obj δ n ⟶ obj δ m) (e' : TLDiagram n' m') :
    tensL δ f (dg e') = ∑ d, f d • dg (δ := δ) (tensD d e') := by
  rw [tensL_apply]
  simp only [dg_apply, ite_smul, one_smul, zero_smul, Finset.sum_ite_eq', Finset.mem_univ, if_true]

/-- Composing a diagram with identity-like transports of its strand counts reads the same
diagram with the other strand counts. -/
theorem eqToHom_dg_eqToHom {a b a' b' : ℕ} (p : obj δ a' = obj δ a) (q : obj δ b = obj δ b')
    (d : TLDiagram a b) :
    eqToHom p ≫ dg d ≫ eqToHom q = dg (castD (congrArg TLCat.n p).symm (congrArg TLCat.n q) d) := by
  have ha : a' = a := congrArg TLCat.n p
  have hb : b = b' := congrArg TLCat.n q
  subst ha hb
  simp only [eqToHom_refl, Category.id_comp, Category.comp_id]
  rfl

theorem tens3L {n m n' m' n'' m'' : ℕ} (f1 : obj δ n ⟶ obj δ m) (f2 : obj δ n' ⟶ obj δ m')
    (f3 : obj δ n'' ⟶ obj δ m'') :
    tensL δ (tensL δ f1 f2) f3 =
      ∑ a, ∑ b, ∑ c, (f1 a * (f2 b * f3 c)) • dg (δ := δ) (tensD (tensD a b) c) := by
  rw [tensL_apply f1 f2]
  simp only [map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply, tensL_dg_left,
    Finset.smul_sum, smul_smul, mul_assoc]

theorem tens3R {n m n' m' n'' m'' : ℕ} (f1 : obj δ n ⟶ obj δ m) (f2 : obj δ n' ⟶ obj δ m')
    (f3 : obj δ n'' ⟶ obj δ m'') :
    tensL δ f1 (tensL δ f2 f3) =
      ∑ a, ∑ b, ∑ c, (f1 a * (f2 b * f3 c)) • dg (δ := δ) (tensD a (tensD b c)) := by
  rw [tensL_apply f2 f3]
  simp only [map_sum, map_smul, tensL_dg_right, Finset.smul_sum, smul_smul]
  refine (Finset.sum_congr rfl fun b _ => Finset.sum_comm).trans ?_
  refine Finset.sum_comm.trans ?_
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ =>
    Finset.sum_congr rfl fun c _ => ?_
  congr 1
  ring

/-- **Naturality of the associator.** Read with the strand counts `n + (n' + n'')`, the triple
juxtaposition `(f₁ ⊗ f₂) ⊗ f₃` is `f₁ ⊗ (f₂ ⊗ f₃)`: on diagrams this is `tensD_assoc`. -/
theorem tensL_assoc {n m n' m' n'' m'' : ℕ} (f1 : obj δ n ⟶ obj δ m)
    (f2 : obj δ n' ⟶ obj δ m') (f3 : obj δ n'' ⟶ obj δ m'') :
    tensL δ (tensL δ f1 f2) f3 ≫ eqToHom (congrArg (obj δ) (Nat.add_assoc m m' m'')) =
      eqToHom (congrArg (obj δ) (Nat.add_assoc n n' n'')) ≫ tensL δ f1 (tensL δ f2 f3) := by
  symm
  rw [eqToHom_comp_iff, tens3L, tens3R]
  simp only [Preadditive.comp_sum, Preadditive.sum_comp, Linear.comp_smul, Linear.smul_comp,
    eqToHom_dg_eqToHom, tensD_assoc]

/-- **Naturality of the left unitor.** The empty diagram juxtaposed on the left changes nothing. -/
theorem tensL_unit_left {n m : ℕ} (f : obj δ n ⟶ obj δ m) :
    tensL δ (𝟙 (obj δ 0)) f ≫ eqToHom (congrArg (obj δ) (Nat.zero_add m)) =
      eqToHom (congrArg (obj δ) (Nat.zero_add n)) ≫ f := by
  symm
  rw [eqToHom_comp_iff, id_eq_dg, tensL_dg_left]
  simp only [Preadditive.comp_sum, Preadditive.sum_comp, Linear.comp_smul, Linear.smul_comp,
    eqToHom_dg_eqToHom, castD_zero_tensD]
  exact eq_sum_dg δ f

/-- **The right unitor.** The empty diagram juxtaposed on the right changes nothing. -/
theorem tensL_unit_right {n m : ℕ} (f : obj δ n ⟶ obj δ m) :
    tensL δ f (𝟙 (obj δ 0)) = f := by
  rw [id_eq_dg, tensL_dg_right]
  simp only [tensD_id_zero]
  exact (eq_sum_dg δ f).symm

theorem tensL_eqToHom {a a' b b' : ℕ} (p : obj δ a = obj δ a') (q : obj δ b = obj δ b') :
    tensL δ (eqToHom p) (eqToHom q) =
      eqToHom (congrArg (obj δ) (congrArg₂ (· + ·) (congrArg TLCat.n p) (congrArg TLCat.n q))) := by
  have ha : a = a' := congrArg TLCat.n p
  have hb : b = b' := congrArg TLCat.n q
  subst ha hb
  simp only [eqToHom_refl, tensL_id]

theorem tensL_unit_right' {n m : ℕ} (f : obj δ n ⟶ obj δ m) :
    tensL δ f (𝟙 (obj δ 0)) ≫ eqToHom (congrArg (obj δ) (Nat.add_zero m)) =
      eqToHom (congrArg (obj δ) (Nat.add_zero n)) ≫ f := by
  rw [tensL_unit_right]
  exact (Category.comp_id f).trans (Category.id_comp f).symm

/-- The pentagon, for the strand-count identities: every arrow is an `eqToHom`. -/
theorem pentagon_aux (a b c d : ℕ) :
    tensL δ (eqToHom (congrArg (obj δ) (Nat.add_assoc a b c))) (𝟙 (obj δ d)) ≫
        eqToHom (congrArg (obj δ) (Nat.add_assoc a (b + c) d)) ≫
          tensL δ (𝟙 (obj δ a)) (eqToHom (congrArg (obj δ) (Nat.add_assoc b c d))) =
      eqToHom (congrArg (obj δ) (Nat.add_assoc (a + b) c d)) ≫
        eqToHom (congrArg (obj δ) (Nat.add_assoc a b (c + d))) := by
  rw [← eqToHom_refl (obj δ d) rfl, ← eqToHom_refl (obj δ a) rfl, tensL_eqToHom, tensL_eqToHom]
  simp only [eqToHom_trans]

/-- The triangle, for the strand-count identities. -/
theorem triangle_aux (a b : ℕ) :
    eqToHom (congrArg (obj δ) (Nat.add_assoc a 0 b)) ≫
        tensL δ (𝟙 (obj δ a)) (eqToHom (congrArg (obj δ) (Nat.zero_add b))) =
      tensL δ (eqToHom (congrArg (obj δ) (Nat.add_zero a))) (𝟙 (obj δ b)) := by
  rw [← eqToHom_refl (obj δ b) rfl, ← eqToHom_refl (obj δ a) rfl, tensL_eqToHom, tensL_eqToHom]
  simp only [eqToHom_trans]

end Morphisms

/-! ## The monoidal structure -/

section Monoidal

open CategoryTheory MonoidalCategory

universe u

variable {K : Type u} [CommRing K] {δ : K}

/-- The data of the monoidal structure: strand counts add, morphisms juxtapose, the unit is the
empty object, and the associator and unitors are the identities `(n + n') + n'' = n + (n' + n'')`,
`0 + n = n`, `n + 0 = n` of strand counts. -/
noncomputable instance : MonoidalCategoryStruct (TLCat K δ) where
  tensorObj X Y := obj δ (X.n + Y.n)
  whiskerLeft X _ _ g := tensL δ (𝟙 (obj δ X.n)) g
  whiskerRight f Y := tensL δ f (𝟙 (obj δ Y.n))
  tensorHom f g := tensL δ f g
  tensorUnit := obj δ 0
  associator X Y Z := eqToIso (congrArg (obj δ) (Nat.add_assoc X.n Y.n Z.n))
  leftUnitor X := eqToIso (congrArg (obj δ) (Nat.zero_add X.n))
  rightUnitor X := eqToIso (congrArg (obj δ) (Nat.add_zero X.n))

theorem tensorHom_def' {X Y X' Y' : TLCat K δ} (f : X ⟶ Y) (g : X' ⟶ Y') :
    f ⊗ₘ g = tensL δ f g := rfl

theorem tensorObj_n (X Y : TLCat K δ) : (X ⊗ Y).n = X.n + Y.n := rfl

/-- **M4b: `TLCat K δ` is a monoidal category**, with tensor product the juxtaposition of
diagrams. The interchange law is `tensL_comp` (from `tensD_comp`: the glued picture of a
juxtaposition is the disjoint union of the two glued pictures, so loops add); the associator and
unitors are identities of strand counts, natural by `tensD_assoc`, `castD_zero_tensD`,
`tensD_id_zero`; pentagon and triangle hold because every morphism in them is an `eqToHom`. -/
noncomputable instance : MonoidalCategory (TLCat K δ) :=
  MonoidalCategory.ofTensorHom
    (id_tensorHom_id := fun X Y => tensL_id X.n Y.n)
    (id_tensorHom := fun _ _ _ _ => rfl)
    (tensorHom_id := fun _ _ => rfl)
    (tensorHom_comp_tensorHom := fun f g f' g' => tensL_comp f f' g g')
    (associator_naturality := fun f1 f2 f3 => tensL_assoc f1 f2 f3)
    (leftUnitor_naturality := fun f => tensL_unit_left f)
    (rightUnitor_naturality := fun f => tensL_unit_right' f)
    (pentagon := fun W X Y Z => pentagon_aux W.n X.n Y.n Z.n)
    (triangle := fun X Y => triangle_aux X.n Y.n)

end Monoidal

/-! ## The Kauffman crossing on two strands -/

section Kauffman

open CategoryTheory MonoidalCategory

universe u

variable {K : Type u} [CommRing K] {δ : K}

/-- `U₁ ⊗ |` is `U₁` on three strands. -/
theorem tensD_U_id : tensD (U 2 0 (by omega)) (TLDiagram.id 1) = U 3 0 (by omega) := by
  rw [← addD_eq_tensD, addD_U]

/-- `| ⊗ U₁` is `U₂` on three strands. -/
theorem tensD_id_U : tensD (TLDiagram.id 1) (U 2 0 (by omega)) = U 3 1 (by omega) :=
  TLDiagram.ext' (by decide)

variable (δ) in
/-- **The Kauffman crossing** `σ = A·| | + A⁻¹·(cap then cup)` on two strands, for a unit `A`. -/
noncomputable def kauf (A : Kˣ) : obj δ 2 ⟶ obj δ 2 :=
  (A : K) • 𝟙 (obj δ 2) + ((A⁻¹ : Kˣ) : K) • Uh 2 0 (by omega)

/-- **The crossing is invertible**, with inverse the crossing at `A⁻¹`, when
`δ = −(A² + A⁻²)`: `(A + A⁻¹U)(A⁻¹ + AU) = 1 + (A² + A⁻² + δ) U`, using `U² = δU`. -/
theorem kauf_comp_kauf_inv (A : Kˣ) (hδ : δ = -((A : K) ^ 2 + ((A⁻¹ : Kˣ) : K) ^ 2)) :
    kauf δ A ≫ kauf δ A⁻¹ = 𝟙 _ := by
  have hab : (A : K) * ((A⁻¹ : Kˣ) : K) = 1 := A.mul_inv
  simp only [kauf, inv_inv, Preadditive.add_comp, Preadditive.comp_add, Linear.smul_comp,
    Linear.comp_smul, Category.id_comp, Category.comp_id, Uh_sq, smul_smul]
  match_scalars
  · linear_combination hab
  · linear_combination δ * hab + hδ

theorem kauf_inv_comp_kauf (A : Kˣ) (hδ : δ = -((A : K) ^ 2 + ((A⁻¹ : Kˣ) : K) ^ 2)) :
    kauf δ A⁻¹ ≫ kauf δ A = 𝟙 _ := by
  have h := kauf_comp_kauf_inv (δ := δ) A⁻¹ (by rw [inv_inv, hδ]; ring)
  rwa [inv_inv] at h

variable (δ) in
/-- The crossing as an isomorphism of the two-strand object. -/
noncomputable def kaufIso (A : Kˣ) (hδ : δ = -((A : K) ^ 2 + ((A⁻¹ : Kˣ) : K) ^ 2)) :
    obj δ 2 ≅ obj δ 2 where
  hom := kauf δ A
  inv := kauf δ A⁻¹
  hom_inv_id := kauf_comp_kauf_inv A hδ
  inv_hom_id := kauf_inv_comp_kauf A hδ

/-- `σ ⊗ |` on three strands is `A + A⁻¹ U₁`. -/
theorem kauf_tens_id (A : Kˣ) :
    tensL δ (kauf δ A) (𝟙 (obj δ 1)) =
      (A : K) • 𝟙 (obj δ 3) + ((A⁻¹ : Kˣ) : K) • Uh 3 0 (by omega) := by
  simp only [kauf, map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, tensL_id]
  rw [id_eq_dg 1, tensL_dg_dg, tensD_U_id]

/-- `| ⊗ σ` on three strands is `A + A⁻¹ U₂`. -/
theorem id_tens_kauf (A : Kˣ) :
    tensL δ (𝟙 (obj δ 1)) (kauf δ A) =
      (A : K) • 𝟙 (obj δ 3) + ((A⁻¹ : Kˣ) : K) • Uh 3 1 (by omega) := by
  simp only [kauf, map_add, map_smul, tensL_id]
  rw [id_eq_dg 1, tensL_dg_dg, tensD_id_U]

/-- **The Yang–Baxter (braid) relation** for the Kauffman crossing on three strands:
`(σ ⊗ |)(| ⊗ σ)(σ ⊗ |) = (| ⊗ σ)(σ ⊗ |)(| ⊗ σ)`. With `X = U₁`, `Y = U₂`, `a = A`, `b = A⁻¹`,
the difference of the two sides is `b (a² + ab δ + b²)(X − Y)`, using `X² = δX`, `Y² = δY`,
`XYX = X`, `YXY = Y`; it vanishes because `ab = 1` and `δ = −(a² + b²)`. No symmetry `σ ≫ σ = 𝟙` is used; it
fails in general (`kauf_sq`, and the example `kauf_sq_ne_id_rat` below). -/
theorem kauf_braid (A : Kˣ) (hδ : δ = -((A : K) ^ 2 + ((A⁻¹ : Kˣ) : K) ^ 2)) :
    tensL δ (kauf δ A) (𝟙 (obj δ 1)) ≫ tensL δ (𝟙 (obj δ 1)) (kauf δ A) ≫
        tensL δ (kauf δ A) (𝟙 (obj δ 1)) =
      tensL δ (𝟙 (obj δ 1)) (kauf δ A) ≫ tensL δ (kauf δ A) (𝟙 (obj δ 1)) ≫
        tensL δ (𝟙 (obj δ 1)) (kauf δ A) := by
  have hab : (A : K) * ((A⁻¹ : Kˣ) : K) = 1 := A.mul_inv
  have hXYX : Uh (δ := δ) 3 0 (by omega) ≫ Uh 3 1 (by omega) ≫ Uh 3 0 (by omega) =
      Uh 3 0 (by omega) := Uh_adj (N := 3) (i := 0) (by omega)
  have hYXY : Uh (δ := δ) 3 1 (by omega) ≫ Uh 3 0 (by omega) ≫ Uh 3 1 (by omega) =
      Uh 3 1 (by omega) := Uh_adj' (N := 3) (i := 0) (by omega)
  rw [kauf_tens_id, id_tens_kauf]
  simp only [Preadditive.add_comp, Preadditive.comp_add, Linear.smul_comp, Linear.comp_smul,
    Category.id_comp, Category.comp_id, Uh_sq, hXYX, hYXY, smul_smul]
  match_scalars
  · ring
  · linear_combination ((A⁻¹ : Kˣ) : K) * hδ + ((A⁻¹ : Kˣ) : K) * δ * hab
  · linear_combination (-((A⁻¹ : Kˣ) : K)) * hδ + (-((A⁻¹ : Kˣ) : K) * δ) * hab
  · ring
  · ring

/-- **The square of the crossing**: `σ ≫ σ = A²·1 + (1 − A⁻⁴) U`. So the crossing is not an
involution in general: the braiding it generates is not symmetric. -/
theorem kauf_sq (A : Kˣ) (hδ : δ = -((A : K) ^ 2 + ((A⁻¹ : Kˣ) : K) ^ 2)) :
    kauf δ A ≫ kauf δ A =
      ((A : K) ^ 2) • 𝟙 (obj δ 2) + (1 - ((A⁻¹ : Kˣ) : K) ^ 4) • Uh 2 0 (by omega) := by
  have hab : (A : K) * ((A⁻¹ : Kˣ) : K) = 1 := A.mul_inv
  simp only [kauf, Preadditive.add_comp, Preadditive.comp_add, Linear.smul_comp,
    Linear.comp_smul, Category.id_comp, Category.comp_id, Uh_sq, smul_smul]
  match_scalars
  · ring
  · linear_combination ((A⁻¹ : Kˣ) : K) ^ 2 * hδ + (1 - (A : K) * ((A⁻¹ : Kˣ) : K)) * hab

end Kauffman

/-! ## Non-vacuity over `ℚ` -/

section Examples

open CategoryTheory MonoidalCategory

/-- Stacking `U ⊗ U` on itself closes two loops, one in each half. -/
example : (tensD (U 2 0 (by omega)) (U 2 0 (by omega))).comp (tensD (U 2 0 (by omega))
    (U 2 0 (by omega))) = some (tensD (U 2 0 (by omega)) (U 2 0 (by omega)), 2) :=
  tensD_comp (U_comp_U _) (U_comp_U _)

/-- In `TLCat ℚ 3`, `(U ⊗ U) ≫ (U ⊗ U) = 9 • (U ⊗ U)` through the monoidal structure, and
`U ⊗ U ≠ 0`. -/
example : (Uh (δ := (3 : ℚ)) 2 0 (by omega) ⊗ₘ Uh 2 0 (by omega)) ≫
      (Uh 2 0 (by omega) ⊗ₘ Uh 2 0 (by omega)) =
      (9 : ℚ) • (Uh (δ := (3 : ℚ)) 2 0 (by omega) ⊗ₘ Uh 2 0 (by omega)) ∧
    (Uh (δ := (3 : ℚ)) 2 0 (by omega) ⊗ₘ Uh 2 0 (by omega)) ≠ 0 := by
  refine ⟨?_, fun h => ?_⟩
  · rw [tensorHom_comp_tensorHom, Uh_sq, tensorHom_def', tensorHom_def', map_smul,
      LinearMap.map_smul₂, smul_smul]
    norm_num
  · rw [tensorHom_def', tensL_dg_dg] at h
    have := congrFun h (tensD (U 2 0 (by omega)) (U 2 0 (by omega)))
    simp only [dg_apply] at this
    exact one_ne_zero this

/-- The crossing at `A = 2` over `ℚ`. -/
noncomputable abbrev A2 : ℚˣ := Units.mk0 2 two_ne_zero

/-- The loop value `δ = −(A² + A⁻²)` at `A = 2`. -/
noncomputable abbrev δ2 : ℚ := -(((A2 : ℚˣ) : ℚ) ^ 2 + ((A2⁻¹ : ℚˣ) : ℚ) ^ 2)

/-- The braid relation and invertibility hold at `A = 2`. -/
example : tensL δ2 (kauf δ2 A2) (𝟙 (obj δ2 1)) ≫ tensL δ2 (𝟙 (obj δ2 1)) (kauf δ2 A2) ≫
        tensL δ2 (kauf δ2 A2) (𝟙 (obj δ2 1)) =
      tensL δ2 (𝟙 (obj δ2 1)) (kauf δ2 A2) ≫ tensL δ2 (kauf δ2 A2) (𝟙 (obj δ2 1)) ≫
        tensL δ2 (𝟙 (obj δ2 1)) (kauf δ2 A2) :=
  kauf_braid A2 rfl

/-- **The crossing is not symmetric** at `A = 2` over `ℚ`: `σ ≫ σ ≠ 𝟙`. Its value on the
diagram `U` is `1 − 2⁻⁴ ≠ 0`, while the identity vanishes there. -/
theorem kauf_sq_ne_id_rat : kauf δ2 A2 ≫ kauf δ2 A2 ≠ 𝟙 (obj δ2 2) := by
  rw [kauf_sq A2 rfl]
  intro h
  have := congrFun h (U 2 0 (by omega))
  have hU : (U 2 0 (by omega) : TLDiagram 2 2) ≠ TLDiagram.id 2 := by decide
  simp only [hom_add_apply, hom_smul_apply, id_eq_dg, dg_apply, if_neg hU] at this
  norm_num at this

end Examples

end QOU.HeckeTemperleyLieb.TLRect
