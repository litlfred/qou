import QOU.StandardModel.CubicalPlaquetteWords

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The area law on the lattice `A₄*`

The vertices form an abelian group `G` with five steps `s 0, …, s 4`; for the lattice `A₄*` these are
the five neighbour vectors, whose sum is `0` (`astarStep`). A plaquette is the parallelogram spanned
by two different steps, so a link lies on at most `8` plaquettes (`card_star_le`), against `6` on
`ℤ⁴`.

`centre_area_law`: a positive lattice weight `a + r` with `0 ≤ r ≤ ρ x₀ a`, `100 x₀ = 9` and
`0 ≤ ρ ≤ 1`, and an observable of nonzero triality along the `Rt × Rx` parallelogram spanned by the
steps `s 0` and `s 1`, satisfy the area law with factor `ρ` per plaquette, on every finite set of
plaquettes.

## The minimal surface

The new step is the lower bound `area_le`: a chain of plaquettes with coefficients in any nontrivial
finite commutative ring whose boundary is the parallelogram has at least `Rt Rx` plaquettes.
Map the lattice to the plane by `s 0 ↦ (1, 0)`, `s 1 ↦ (0, 1)`, `s 2 ↦ (-1, -1)`, `s 3, s 4 ↦ 0`; this
respects the relation `∑ s i = 0`. Send a link along `s 2` to the path of two unit steps. Then the
boundary of every plaquette goes to the boundary of one unit square, up to sign, or to `0`
(`proj_bd`). So the map does not raise the number of cells, and in the plane the flat disc is the only
chain with its boundary.
-/

namespace QOU.StandardModel.AStarAreaLaw

open Finset PeelingAreaBound
open QOU.StandardModel.CubicalMinimalSurface
open QOU.StandardModel.CubicalAreaLawVolumeUniform (rword wch_rword loop)

variable {G A K : Type*} [AddCommGroup G] [DecidableEq G]
  [CommRing A] [Fintype A] [DecidableEq A]

/-- A link: its starting point and its step. -/
abbrev Link (G : Type*) := G × Fin 5
/-- A plaquette: its corner and its two steps. -/
abbrev Cell (G : Type*) := G × Fin 5 × Fin 5

/-- Steps that map to the plane as the neighbour vectors of `A₄*` do. -/
structure Shadow (s : Fin 5 → G) where
  /-- the map to the plane -/
  π : G →+ ℤ × ℤ
  zero : π (s 0) = (1, 0)
  one : π (s 1) = (0, 1)
  two : π (s 2) = (-1, -1)
  three : π (s 3) = 0
  four : π (s 4) = 0

/-- Each plaquette is listed once. -/
def Ordered (Λ : Finset (Cell G)) : Prop := ∀ q ∈ Λ, q.2.1 < q.2.2

/-- The links of a plaquette in cyclic order. -/
def pword (s : Fin 5 → G) (q : Cell G) : List (Link G × Bool) :=
  [((q.1, q.2.1), true), ((q.1 + s q.2.1, q.2.2), true), ((q.1 + s q.2.2, q.2.1), false),
    ((q.1, q.2.2), false)]

/-- The boundary of a plaquette. -/
noncomputable def bd (s : Fin 5 → G) (q : Cell G) : Link G →₀ A :=
  Finsupp.single (q.1, q.2.1) 1 + Finsupp.single (q.1 + s q.2.1, q.2.2) 1 -
    Finsupp.single (q.1 + s q.2.2, q.2.1) 1 - Finsupp.single (q.1, q.2.2) 1

theorem wch_pword (p : ℕ) [Fact p.Prime] (s : Fin 5 → G) (q : Cell G) :
    wch p (pword s q) = bd (A := ZMod p) s q := by
  simp [pword, wch, bd, sub_eq_add_neg, add_assoc]

/-- `n` steps `s i` from `x`. -/
def side (s : Fin 5 → G) (x : G) (i : Fin 5) (b : Bool) : ℕ → List (Link G × Bool)
  | 0 => []
  | n + 1 => side s x i b n ++ [((x + n • s i, i), b)]

/-- The parallelogram of `Rt` steps `s 0` and `Rx` steps `s 1`. -/
def loopWord (s : Fin 5 → G) (Rt Rx : ℕ) : List (Link G × Bool) :=
  side s 0 0 true Rt ++ side s (Rt • s 0) 1 true Rx ++ (side s (Rx • s 1) 0 false Rt).reverse ++
    (side s 0 1 false Rx).reverse

theorem length_side (s : Fin 5 → G) (x : G) (i : Fin 5) (b : Bool) (n : ℕ) :
    (side s x i b n).length = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [side, ih]

theorem length_loopWord (s : Fin 5 → G) (Rt Rx : ℕ) :
    (loopWord s Rt Rx).length = 2 * (Rt + Rx) := by
  simp [loopWord, length_side]; ring

theorem card_support_wch_le (p : ℕ) [Fact p.Prime] {E : Type*} [DecidableEq E]
    (w : List (E × Bool)) : (wch p w).support.card ≤ w.length := by
  induction w with
  | nil => simp
  | cons e w ih =>
    rw [wch_cons, List.length_cons, add_comm w.length]
    refine (card_le_card Finsupp.support_add).trans ((card_union_le _ _).trans (add_le_add ?_ ih))
    split_ifs
    · exact (card_le_card Finsupp.support_single_subset).trans (card_singleton _).le
    · rw [Finsupp.support_neg]
      exact (card_le_card Finsupp.support_single_subset).trans (card_singleton _).le

/-! ### The map to the plane -/

variable {s : Fin 5 → G}

/-- A link goes to a path in the plane. -/
noncomputable def projE (S : Shadow s) (e : Link G) : PEdge →₀ A :=
  match e.2 with
  | 0 => Finsupp.single (.pe (S.π e.1) () false) 1
  | 1 => Finsupp.single (.pe (S.π e.1) () true) 1
  | 2 => -Finsupp.single (.pe (S.π e.1 - (1, 0)) () false) 1 -
      Finsupp.single (.pe (S.π e.1 - (1, 1)) () true) 1
  | 3 => 0
  | 4 => 0

/-- A plaquette goes to a unit square, up to sign, or to `0`. -/
noncomputable def projP (S : Shadow s) (q : Cell G) : PPlaq →₀ A :=
  match q.2 with
  | (0, 1) => Finsupp.single (.par (S.π q.1) ()) 1
  | (1, 0) => -Finsupp.single (.par (S.π q.1) ()) 1
  | (0, 2) => -Finsupp.single (.par (S.π q.1 - (1, 1)) ()) 1
  | (2, 0) => Finsupp.single (.par (S.π q.1 - (1, 1)) ()) 1
  | (1, 2) => Finsupp.single (.par (S.π q.1 - (1, 0)) ()) 1
  | (2, 1) => -Finsupp.single (.par (S.π q.1 - (1, 0)) ()) 1
  | _ => 0

/-- **The map to the plane commutes with the boundary.** -/
theorem proj_bd (S : Shadow s) (q : Cell G) :
    lin (projE S) (bd (A := A) s q) = pbdry (projP S q) := by
  obtain ⟨x, i, j⟩ := q
  generalize hy : S.π x = y
  obtain ⟨y₁, y₂⟩ := y
  fin_cases i <;> fin_cases j <;>
    simp [bd, projE, projP, lin_single, map_add, map_neg, S.zero, S.one, S.two, S.three,
      S.four, hy, pbdry, bdry, CubicalMinimalSurface.bd, u, sub_eq_add_neg, add_assoc] <;>
    abel

theorem card_projP_le (S : Shadow s) (q : Cell G) : (projP (A := A) S q).support.card ≤ 1 := by
  have h : ∀ z : PPlaq, (Finsupp.single z (1 : A)).support.card ≤ 1 := fun z =>
    (card_le_card Finsupp.support_single_subset).trans (card_singleton _).le
  unfold projP
  split <;> simp only [Finsupp.support_neg, h, Finsupp.support_zero, card_empty, zero_le]

theorem lin_wch_side (p : ℕ) [Fact p.Prime] (S : Shadow s) (x : G) (i : Fin 5) (a b : Bool)
    (h : ∀ y, projE (A := ZMod p) S (y, i) = Finsupp.single (.pe (S.π y) () a) 1)
    (hu : S.π (s i) = u a) (n : ℕ) :
    lin (projE S) (wch p (side s x i b n)) =
      wch p (CubicalAreaLawVolumeUniform.side Unit Empty (S.π x) a b n) := by
  induction n with
  | zero => simp [side, CubicalAreaLawVolumeUniform.side]
  | succ n ih =>
    rw [side, CubicalAreaLawVolumeUniform.side, wch_append, wch_append, map_add, ih]
    congr 1
    cases b <;> simp [wch, lin_single, h, hu, map_neg]

theorem wch_rev (p : ℕ) [Fact p.Prime] {E : Type*} (w : List (E × Bool)) :
    wch p w.reverse = wch p w := by
  simp only [wch, List.map_reverse, List.sum_reverse]

/-- The parallelogram goes to the rectangle. -/
theorem lin_wch_loopWord (p : ℕ) [Fact p.Prime] (S : Shadow s) (Rt Rx : ℕ) :
    lin (projE S) (wch p (loopWord s Rt Rx)) = pbdry (flat (R := ZMod p) Rt Rx) := by
  have h0 : ∀ y, projE (A := ZMod p) S (y, 0) = Finsupp.single (.pe (S.π y) () false) 1 :=
    fun _ => rfl
  have h1 : ∀ y, projE (A := ZMod p) S (y, 1) = Finsupp.single (.pe (S.π y) () true) 1 :=
    fun _ => rfl
  letI : LinearOrder Empty := LinearOrder.lift' (fun k : Empty => (k.elim : ℕ)) fun k => k.elim
  have e : wch p (rword Unit Empty Rt Rx) = pbdry (flat (R := ZMod p) Rt Rx) := by
    rw [wch_rword, loop]
    have hid : (lin (inclE (R := ZMod p) (T := Unit) (D := Empty))) = AddMonoidHom.id _ := by
      refine lin_ext (fun c v => lin_smul _ c v) (fun c v => rfl) fun q => ?_
      cases q with
      | pe x t a => simp [lin_single, inclE]
      | te x t k => exact k.elim
    rw [hid]; rfl
  rw [← e]
  simp only [loopWord, rword, wch_append, wch_rev, map_add,
    lin_wch_side p S _ 0 false _ h0 S.zero, lin_wch_side p S _ 1 true _ h1 S.one]
  simp [map_nsmul, S.zero, S.one]

/-- **Lower bound for the area.** -/
theorem area_le (p : ℕ) [Fact p.Prime] (S : Shadow s) (Λ : Finset (Cell G)) {Rt Rx : ℕ}
    {n : Λ → ZMod p} (h : bdy (fun q : Λ => bd s q.1) n = wch p (loopWord s Rt Rx)) :
    Rt * Rx ≤ (supp n).card := by
  have hc : ∑ q : Λ, n q • projP S q.1 = flat (R := ZMod p) Rt Rx := by
    apply planar_eq_of_pbdry_eq
    rw [← lin_wch_loopWord p S, ← h, bdy, map_sum, map_sum]
    refine sum_congr rfl fun q _ => ?_
    rw [pbdry, bdry, lin_smul, lin_smul, proj_bd]
  rw [← card_support_flat (R := ZMod p) Rt Rx, ← hc]
  have hs : ∑ q : Λ, n q • projP (A := ZMod p) S q.1 = ∑ q ∈ supp n, n q • projP S q.1 := by
    refine (sum_subset (subset_univ _) fun q _ hq => ?_).symm
    rw [show n q = 0 by simpa using hq, zero_smul]
  rw [hs]
  calc _ ≤ ((supp n).biUnion fun q => (n q • projP (A := ZMod p) S q.1).support).card :=
        card_le_card Finsupp.support_finset_sum
    _ ≤ ∑ q ∈ supp n, (n q • projP (A := ZMod p) S q.1).support.card := card_biUnion_le
    _ ≤ ∑ _q ∈ supp n, 1 := sum_le_sum fun q _ =>
        (card_le_card Finsupp.support_smul).trans (card_projP_le S q.1)
    _ = _ := by simp

/-! ### Local data -/

/-- Boundary coefficients are `0` or `±1`. -/
theorem bd_unit (hs : ∀ i, s i ≠ 0) {q : Cell G} (hq : q.2.1 < q.2.2) (e : Link G) :
    bd (A := A) s q e = 0 ∨ IsUnit (bd (A := A) s q e) := by
  obtain ⟨x, i, j⟩ := q
  obtain ⟨y, k⟩ := e
  have hi := hs i
  have hj := hs j
  simp only at hq
  have hij : i ≠ j := hq.ne
  have key : bd (A := A) s (x, i, j) (y, k) = 0 ∨ bd (A := A) s (x, i, j) (y, k) = 1 ∨
      bd (A := A) s (x, i, j) (y, k) = -1 := by
    simp only [bd, Finsupp.add_apply, Finsupp.sub_apply, Finsupp.single_apply, Prod.mk.injEq]
    split_ifs <;> simp_all
  rcases key with h | h | h
  · exact Or.inl h
  · exact Or.inr (h ▸ isUnit_one)
  · exact Or.inr (h ▸ isUnit_one.neg)

/-- The plaquettes that can contain a given link. -/
def cand (s : Fin 5 → G) (e : Link G) : Finset (Cell G) :=
  (univ.erase e.2).biUnion fun j =>
    if e.2 < j then {(e.1, e.2, j), (e.1 - s j, e.2, j)} else {(e.1, j, e.2), (e.1 - s j, j, e.2)}

theorem card_cand_le (s : Fin 5 → G) (e : Link G) : (cand s e).card ≤ 8 := by
  have h := card_biUnion_le_card_mul (univ.erase e.2)
    (fun j => (if e.2 < j then {(e.1, e.2, j), (e.1 - s j, e.2, j)}
      else {(e.1, j, e.2), (e.1 - s j, j, e.2)} : Finset (Cell G))) 2
    fun _ _ => by beta_reduce; split_ifs <;> exact card_le_two
  rwa [card_erase_of_mem (mem_univ _), card_univ, Fintype.card_fin] at h

theorem mem_cand {q : Cell G} (hq : q.2.1 < q.2.2) {e : Link G} (h : bd (A := A) s q e ≠ 0) :
    q ∈ cand s e := by
  obtain ⟨x, i, j⟩ := q
  simp only at hq
  have h4 : (x, i) = e ∨ (x + s i, j) = e ∨ (x + s j, i) = e ∨ (x, j) = e := by
    by_contra hn
    simp only [not_or] at hn
    exact h (by simp [bd, hn.1, hn.2.1, hn.2.2.1, hn.2.2.2])
  simp only [cand, mem_biUnion, mem_erase, mem_univ, and_true]
  rcases h4 with rfl | rfl | rfl | rfl
  · exact ⟨j, hq.ne', by simp [hq]⟩
  · exact ⟨i, hq.ne, by simp [hq.not_gt]⟩
  · exact ⟨j, hq.ne', by simp [hq]⟩
  · exact ⟨i, hq.ne, by simp [hq.not_gt]⟩

/-- A link lies on at most eight plaquettes. -/
theorem card_star_le {Λ : Finset (Cell G)} (hΛ : Ordered Λ) (e : Link G) :
    (star (fun q : Λ => bd (A := A) s q.1) univ e).card ≤ 7 + 1 := by
  refine le_trans ?_ (card_cand_le s e)
  rw [← card_map (Function.Embedding.subtype (· ∈ Λ))]
  refine card_le_card fun q' hq' => ?_
  obtain ⟨q, hq, rfl⟩ := mem_map.1 hq'
  exact mem_cand (A := A) (s := s) (hΛ _ q.2) (mem_filter.1 hq).2

variable [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The local condition with eight plaquettes at a link: `x₀ = 9/100`. -/
theorem local_eight {x₀ ρ : K} (hx : 100 * x₀ = 9) (h0 : 0 ≤ ρ) (h1 : ρ ≤ 1) :
    Local (ZMod 3) K 7 x₀ ρ 2 where
  x₀_nonneg := by linarith
  x₀_le_one := by linarith
  ρ_nonneg := h0
  ρ_le_one := h1
  one_le_κ := by norm_num
  inner := by
    rw [ZMod.card]
    have e1 : (100 : K) * (1 + (((3 : ℕ) : K) - 1) * x₀) = 118 := by
      push_cast; linear_combination 2 * hx
    have e2 : (100 : K) * (1 - x₀) = 91 := by linear_combination -hx
    have p1 := congrArg (· ^ 7) e1
    have p2 := congrArg (· ^ 7) e2
    simp only [mul_pow] at p1 p2
    refine le_of_mul_le_mul_left (a := (100 : K) ^ 7) ?_ (by positivity)
    rw [mul_add, p1, p2]; norm_num
  outer := by
    rw [ZMod.card]
    have e1 : (100 : K) * (1 + (((3 : ℕ) : K) - 1) * x₀) = 118 := by
      push_cast; linear_combination 2 * hx
    have e2 : (100 : K) * (1 - x₀) = 91 := by linear_combination -hx
    have p1 := congrArg (· ^ 8) e1
    have p2 := congrArg (· ^ 8) e2
    simp only [mul_pow] at p1 p2
    refine le_of_mul_le_mul_left (a := (100 : K) ^ 8) ?_ (by positivity)
    rw [mul_add, p1, p2]; norm_num

/-- **Area law on `A₄*` from a central `ℤ/3`.** -/
theorem centre_area_law {𝒜 : Type*} [CommRing 𝒜] [PartialOrder 𝒜] [IsOrderedRing 𝒜] [Algebra K 𝒜]
    (S : Shadow s) (hs : ∀ i, s i ≠ 0) {Λ : Finset (Cell G)} (hΛ : Ordered Λ) {Rt Rx : ℕ}
    {I : 𝒜 →+ K} {a r : Λ → 𝒜} {W : 𝒜} {x₀ ρ D : K} (hx : 100 * x₀ = 9) (h0 : 0 ≤ ρ) (h1 : ρ ≤ 1)
    (m : CentreModel (fun q : Λ => bd (A := ZMod 3) s q.1) (wch 3 (loopWord s Rt Rx)) I a r W
      (ρ * x₀) D) :
    |I ((∏ q, (a q + r q)) * W)| ≤
      D * (2 ^ (2 * (Rt + Rx)) * ρ ^ (Rt * Rx)) * I (∏ q, (a q + r q)) := by
  have h := local_eight hx h0 h1
  have hI : 0 ≤ I (∏ q, (a q + r q)) := m.I_nonneg _ <| by
    rw [prod_add]
    exact sum_nonneg fun S _ => mul_nonneg (prod_nonneg fun q _ => m.a_nonneg q)
      (prod_nonneg fun q _ => m.r_nonneg q)
  refine (m.centre_area_bound h (fun q e => bd_unit hs (hΛ _ q.2) e) (card_star_le hΛ)
    fun n hn => area_le 3 S Λ hn).trans ?_
  refine mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right
    (pow_le_pow_right₀ h.one_le_κ ?_) (pow_nonneg h0 _)) m.D_nonneg) hI
  exact (card_support_wch_le 3 _).trans (length_loopWord s Rt Rx).le

/-! ### The lattice -/

/-- The five neighbour vectors of `A₄*` in the basis of the first four. -/
def astarStep (i : Fin 5) : Fin 4 → ℤ :=
  match i with
  | 0 => Pi.single 0 1
  | 1 => Pi.single 1 1
  | 2 => Pi.single 2 1
  | 3 => Pi.single 3 1
  | 4 => -1

theorem sum_astarStep : ∑ i, astarStep i = 0 := by decide

theorem astarStep_ne_zero (i : Fin 5) : astarStep i ≠ 0 := by revert i; decide

/-- The map of `A₄*` to the plane. -/
def astarShadow : Shadow astarStep where
  π := { toFun := fun x => (x 0 - x 2, x 1 - x 2)
         map_zero' := by simp
         map_add' := fun x y => by simp only [Pi.add_apply, Prod.mk_add_mk]; congr 1 <;> ring }
  zero := by decide
  one := by decide
  two := by decide
  three := by decide
  four := by decide

end QOU.StandardModel.AStarAreaLaw
