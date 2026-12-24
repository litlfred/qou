import QOU.MassTheory.BringMaximalDegeneration
import QOU.Nuclear.BringEllipticCurveJInvariant
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# Bring's curve at `2`: from `v₂(j) < 0` to a totally degenerate dual graph

Bean `qou-l4t2`, epic 08a2 (germ route). Exploration only: no instance or term of
`GermPeriodShare`, no core definition, axiom or master parameter changed, nothing wired into
compute. Audit: `docs/audits/2026-12-04-bring-2adic-degeneration.md`.

The audit `2026-12-04-phi-bring-degeneration.md` (finding 3) cites a 2-adic route to a totally
degenerate stable reduction of Bring's curve. This file formalises the **combinatorial and
arithmetic skeleton** of that route. The deep theorems it rests on are **not** proved here and
are **not** axioms: each one is a named field of a structure, so every theorem below takes it as
an explicit hypothesis.

Fix a finite extension `K` of `ℚ_p` over which the isogeny `Jac(C) ~ E₁ × ⋯ × E_g` is defined
and over which `C`, `Jac(C)` and every `Eᵢ` have semistable reduction (Deligne–Mumford 1969,
Thm 2.4; Grothendieck SGA 7 IX, Thm 3.6). The cited inputs are:

* **Tate criterion** (Silverman AEC, Prop. VII.5.4 and VII.5.5; Tate curve, Silverman ATAEC
  Thm V.5.3): `Eᵢ` has potentially multiplicative reduction iff `v_p(j(Eᵢ)) < 0`; over `K` its
  Néron special fibre then has identity component `G_m` (toric rank `1`), and otherwise an
  elliptic curve (toric rank `0`).
* **Products** (Néron mapping property, BLR §1.2): the Néron model of a product is the product
  of the Néron models, so toric ranks add.
* **Isogeny invariance** (Grothendieck SGA 7 IX §2; Serre–Tate 1968 §1): for semistable `A`,
  `V_ℓ(A)^I` has dimension `2a + t` and `dim A = a + t`, so `t = 2 dim A − dim V_ℓ(A)^I`; an
  isogeny gives `V_ℓ(A) ≅ V_ℓ(B)` as Galois modules, hence equal toric rank.
* **Raynaud** (Raynaud 1970; BLR §9.2 Ex. 8 and §9.5 Thm 4): the toric rank of the Néron model
  of `Jac(C)` equals `b₁` of the dual graph of the stable reduction of `C`; the dual graph has
  arithmetic genus `g(C)` (arithmetic genus is constant in the flat stable family).

What is proved, from those fields:

* `totallyDegenerate_iff_b1_eq_arithGenus`: a stable graph is totally degenerate iff
  `b₁ = arithGenus` (the abelian rank `Σ g_v` vanishes). Pure combinatorics.
* `SplitReduction.toricRank_eq_count`, `toricRank_eq_card_of_forall_neg`,
  `toricRank_eq_zero_of_forall_nonneg`: the potential toric rank of `Jac` is the number of
  factors with `v_p(j) < 0`; all negative gives `g`, all non-negative gives `0`.
* `totallyDegenerate_of_forall_neg`: `v_p(j(Eᵢ)) < 0` for every factor, plus the Raynaud bridge,
  gives a totally degenerate dual graph with `b₁ = g`.
* `bring_two_adic_totallyDegenerate`, `bring_two_adic_b1_eq_four`: for Bring's curve, with
  `g = g(Bring) = 4` (from the tiling) and every factor of `j`-invariant Serre's `−25/2`
  (`QOU.QBeta.bring_serre_j_invariant`), the 2-adic dual graph is totally degenerate with
  `b₁ = 4`; it therefore satisfies the hypotheses of `BringMaximalDegeneration.b1_eq_four`.
* `bring_five_adic_b1_eq_zero`, `bring_five_adic_abelianRank`: at `5` (`v₅ = 2 ≥ 0`) the dual
  graph has `b₁ = 0` and `Σ g_v = 4`: no total degeneration at `5`.
* `dipole5`, `dipole5_b1`, `dipole5_rot_order_five`: the two-vertex five-edge graph is a totally
  degenerate stable graph of Bring's genus with a non-trivial automorphism of order `5`. So
  `aut_trivial_of_pow_five` (trivalent graphs only) does not exclude an `S₅`-compatible total
  degeneration. It is **not** claimed to be the dual graph of Bring's 2-adic reduction; that
  graph is not computed.
* `modelSplitReduction`, `hypotheses_consistent`: the hypothesis fields are jointly satisfiable
  (a model with every factor multiplicative and the dipole as `Γ`), so the chain is not vacuous.
  The model is not a claim about Bring's curve.

What is not shown: anything about the Legendre/Tate family over the `q`-disc. The degeneration
here is arithmetic (`p = 2`, a point of `Spec ℤ`), not a one-parameter complex family; it does
not close `GermDegenerationIsMumford` (see the audit).

Pure combinatorics and rational arithmetic; no `ℝ`, no measured value.

-- Ref: [raynaud1970] M. Raynaud, Spécialisation du foncteur de Picard, Publ. Math. IHÉS 38
--   (1970) 27–76.
-- Ref: [blr1990] S. Bosch, W. Lütkebohmert, M. Raynaud, Néron Models, Ergeb. Math. 21,
--   Springer 1990, §1.2, §7.3, §9.2 Ex. 8, §9.5 Thm 4.
-- Ref: [sga7-ix] A. Grothendieck, Modèles de Néron et monodromie, SGA 7 I, Exp. IX, LNM 288,
--   Springer 1972.
-- Ref: [serre-tate1968] J.-P. Serre, J. Tate, Good reduction of abelian varieties, Ann. of
--   Math. 88 (1968) 492–517.
-- Ref: [deligne-mumford1969] P. Deligne, D. Mumford, The irreducibility of the space of curves of
--   given genus, Publ. Math. IHÉS 36 (1969) 75–109.
-- Ref: [silverman2009] J. Silverman, The Arithmetic of Elliptic Curves, GTM 106, 2nd ed.,
--   Prop. VII.5.4, VII.5.5.
-- Ref: [silverman1994] J. Silverman, Advanced Topics in the Arithmetic of Elliptic Curves,
--   GTM 151, Thm V.5.3 (Tate curves).
-- Ref: [riera-rodriguez-1992] G. Riera, R. Rodríguez, The period matrix of Bring's curve,
--   Pacific J. Math. 154 (1992) 179–200, p. 188 (Serre: `Jac(Bring) ~ E⁴`, `j = −25/2`).
-/

set_option autoImplicit false

namespace QOU.MassTheory
namespace BringTwoAdicReduction

open Finset BringMaximalDegeneration

variable {V H : Type*} [Fintype V] [Fintype H] [DecidableEq V]

/-! ## Total degeneration is `b₁ = arithmetic genus` -/

/-- **Totally degenerate ⇔ `b₁ = arithGenus`.** The abelian rank `Σ g_v` is a sum of natural
numbers, so it vanishes iff every component is rational. -/
theorem totallyDegenerate_iff_b1_eq_arithGenus (Γ : StableGraph V H) :
    Γ.IsTotallyDegenerate ↔ Γ.b1 = Γ.arithGenus := by
  constructor
  · intro hT; exact (Γ.arithGenus_eq_b1 hT).symm
  · intro h v
    have hsum : ∑ w, (Γ.genus w : ℤ) = 0 := by
      unfold StableGraph.arithGenus at h; omega
    have hnat : ∑ w, Γ.genus w = 0 := by exact_mod_cast hsum
    exact (sum_eq_zero_iff.mp hnat) v (mem_univ v)

/-- The abelian rank of the special fibre: `arithGenus − b₁ = Σ g_v`. -/
theorem arithGenus_sub_b1 (Γ : StableGraph V H) :
    Γ.arithGenus - Γ.b1 = ∑ v, (Γ.genus v : ℤ) := by
  unfold StableGraph.arithGenus; ring

/-! ## The reduction data of a split Jacobian, with the cited theorems as fields -/

/-- **Reduction data at `p` of a Jacobian isogenous to `E₁ × ⋯ × E_g`**, over a fixed finite
extension `K/ℚ_p` where everything is semistable and the isogeny is defined. `potMult i` records
whether `Eᵢ` has (potentially) multiplicative reduction; the ranks are toric ranks of the
identity components of the Néron special fibres over `K`. The four `Prop` fields are the cited
theorems, applied to this curve; they are hypotheses, not proved here. -/
structure SplitReduction (p g : ℕ) where
  /-- `j`-invariants of the elliptic factors. -/
  j : Fin g → ℚ
  /-- Factor `i` has potentially multiplicative reduction at `p`. -/
  potMult : Fin g → Bool
  /-- Toric rank of the Néron model of factor `i` over `K`. -/
  factorToricRank : Fin g → ℕ
  /-- Toric rank of the Néron model of the product `∏ Eᵢ` over `K`. -/
  productToricRank : ℕ
  /-- Toric rank of the Néron model of `Jac(C)` over `K`. -/
  jacToricRank : ℕ
  /-- **Tate criterion** (Silverman AEC VII.5.4–5.5): potentially multiplicative iff
  `v_p(j) < 0`. -/
  tate : ∀ i, potMult i = true ↔ padicValRat p (j i) < 0
  /-- **Tate curve** (Silverman ATAEC V.5.3): over `K` the identity component is `G_m` if the
  reduction is multiplicative, an elliptic curve if it is good. -/
  factor_toric : ∀ i, factorToricRank i = if potMult i then 1 else 0
  /-- **Products** (Néron mapping property, BLR §1.2): toric ranks add. -/
  product_additive : productToricRank = ∑ i, factorToricRank i
  /-- **Isogeny invariance** (SGA 7 IX §2, Serre–Tate §1): `Jac(C) ~ ∏ Eᵢ` over `K`. -/
  isogeny_invariant : jacToricRank = productToricRank

namespace SplitReduction

variable {p g : ℕ} (R : SplitReduction p g)

/-- The toric rank of `Jac` counts the factors with potentially multiplicative reduction. -/
theorem toricRank_eq_count : R.jacToricRank = (univ.filter fun i => R.potMult i = true).card := by
  rw [R.isogeny_invariant, R.product_additive, card_filter]
  exact sum_congr rfl fun i _ => R.factor_toric i

/-- **`v_p(j) < 0` for every factor ⇒ toric rank `g`.** -/
theorem toricRank_eq_card_of_forall_neg (h : ∀ i, padicValRat p (R.j i) < 0) :
    R.jacToricRank = g := by
  rw [R.toricRank_eq_count, filter_true_of_mem (fun i _ => (R.tate i).mpr (h i)), card_univ,
    Fintype.card_fin]

/-- **`v_p(j) ≥ 0` for every factor ⇒ toric rank `0`** (potentially good reduction). -/
theorem toricRank_eq_zero_of_forall_nonneg (h : ∀ i, 0 ≤ padicValRat p (R.j i)) :
    R.jacToricRank = 0 := by
  rw [R.toricRank_eq_count, card_eq_zero, filter_eq_empty_iff]
  intro i _ hi
  have := (R.tate i).mp hi
  have := h i
  omega

end SplitReduction

/-- **Raynaud bridge**: `Γ` is the dual graph of the stable reduction (over the same `K`) of a
curve of genus `g` whose Jacobian has Néron toric rank `t`. Both fields are cited theorems
(Raynaud 1970; BLR §9.2 Ex. 8, §9.5 Thm 4; Deligne–Mumford 1969 for the arithmetic genus of the
special fibre); they are hypotheses, not proved here. -/
structure RaynaudBridge (Γ : StableGraph V H) (g : ℤ) (t : ℕ) : Prop where
  /-- Toric rank of `Jac` `= b₁` of the dual graph of the stable reduction. -/
  toric_eq_b1 : (t : ℤ) = Γ.b1
  /-- The special fibre has arithmetic genus `g(C)`. -/
  arithGenus_eq : Γ.arithGenus = g

/-- **The implication chain.** If every elliptic factor has `v_p(j) < 0`, the dual graph of the
stable reduction is totally degenerate and `b₁ = g`. -/
theorem totallyDegenerate_of_forall_neg {p g : ℕ} (R : SplitReduction p g)
    (h : ∀ i, padicValRat p (R.j i) < 0) (Γ : StableGraph V H)
    (B : RaynaudBridge Γ g R.jacToricRank) :
    Γ.IsTotallyDegenerate ∧ Γ.b1 = g := by
  have hb : Γ.b1 = g := by rw [← B.toric_eq_b1, R.toricRank_eq_card_of_forall_neg h]
  exact ⟨(totallyDegenerate_iff_b1_eq_arithGenus Γ).mpr (hb.trans B.arithGenus_eq.symm), hb⟩

/-- If every factor has `v_p(j) ≥ 0`, the dual graph is a tree (`b₁ = 0`) and the abelian rank
`Σ g_v` is the whole genus. -/
theorem b1_eq_zero_of_forall_nonneg {p g : ℕ} (R : SplitReduction p g)
    (h : ∀ i, 0 ≤ padicValRat p (R.j i)) (Γ : StableGraph V H)
    (B : RaynaudBridge Γ g R.jacToricRank) :
    Γ.b1 = 0 ∧ ∑ v, (Γ.genus v : ℤ) = g := by
  have hb : Γ.b1 = 0 := by
    rw [← B.toric_eq_b1, R.toricRank_eq_zero_of_forall_nonneg h]; rfl
  refine ⟨hb, ?_⟩
  rw [← arithGenus_sub_b1, B.arithGenus_eq, hb, sub_zero]

/-! ## Bring's curve -/

/-- Serre's `j`-invariant of the elliptic factor of `Jac(Bring)`, as the Weierstrass formula
`1728 · 4A³/(4A³ + 27B²)` for `y² = x³ − 675x − 79650`. -/
def serreJ : ℚ := 1728 * (4 * (-675) ^ 3) / (4 * (-675) ^ 3 + 27 * (-79650) ^ 2)

theorem serreJ_eq : serreJ = -25 / 2 := QOU.QBeta.bring_serre_j_invariant

theorem serreJ_padicVal_two' : padicValRat 2 serreJ = -1 := by
  rw [serreJ_eq]; exact serreJ_padicVal_two

theorem serreJ_padicVal_five' : padicValRat 5 serreJ = 2 := by
  rw [serreJ_eq]; exact serreJ_padicVal_five

/-- The number of elliptic factors of `Jac(Bring)`: its dimension, the genus from the tiling. -/
def bringFactorCount : ℕ := bringGenus.toNat

theorem bringFactorCount_eq : bringFactorCount = 4 := by
  unfold bringFactorCount; rw [bringGenus_eq]; rfl

theorem bringFactorCount_cast : (bringFactorCount : ℤ) = bringGenus := by
  rw [bringFactorCount_eq, bringGenus_eq]; rfl

/-- **Bring at `2`: totally degenerate.** Given the cited reduction data at `2` for
`Jac(Bring) ~ E⁴` with every factor of `j`-invariant Serre's `−25/2`, and the Raynaud bridge for
a dual graph `Γ` of the stable reduction, `Γ` is totally degenerate of arithmetic genus
`g(Bring)` with `b₁ = 4`. -/
theorem bring_two_adic_totallyDegenerate (R : SplitReduction 2 bringFactorCount)
    (hj : ∀ i, R.j i = serreJ) (Γ : StableGraph V H)
    (B : RaynaudBridge Γ bringFactorCount R.jacToricRank) :
    Γ.IsTotallyDegenerate ∧ Γ.arithGenus = bringGenus ∧ Γ.b1 = 4 := by
  have hneg : ∀ i, padicValRat 2 (R.j i) < 0 := fun i => by
    rw [hj i, serreJ_padicVal_two']; norm_num
  obtain ⟨hT, hb⟩ := totallyDegenerate_of_forall_neg R hneg Γ B
  have hg : Γ.arithGenus = bringGenus := B.arithGenus_eq.trans bringFactorCount_cast
  exact ⟨hT, hg, Γ.b1_eq_four hT hg⟩

/-- The same, as `b₁ = 4`: the hypotheses of `BringMaximalDegeneration.b1_eq_four` are met. -/
theorem bring_two_adic_b1_eq_four (R : SplitReduction 2 bringFactorCount)
    (hj : ∀ i, R.j i = serreJ) (Γ : StableGraph V H)
    (B : RaynaudBridge Γ bringFactorCount R.jacToricRank) : Γ.b1 = 4 :=
  (bring_two_adic_totallyDegenerate R hj Γ B).2.2

/-- **Bring at `5`: no total degeneration.** `v₅(−25/2) = 2 ≥ 0`, so the dual graph at `5` is a
tree and its components carry the whole genus. -/
theorem bring_five_adic_b1_eq_zero (R : SplitReduction 5 bringFactorCount)
    (hj : ∀ i, R.j i = serreJ) (Γ : StableGraph V H)
    (B : RaynaudBridge Γ bringFactorCount R.jacToricRank) :
    Γ.b1 = 0 ∧ ∑ v, (Γ.genus v : ℤ) = 4 := by
  have hnn : ∀ i, 0 ≤ padicValRat 5 (R.j i) := fun i => by
    rw [hj i, serreJ_padicVal_five']; norm_num
  have := b1_eq_zero_of_forall_nonneg R hnn Γ B
  rw [bringFactorCount_eq] at this
  exact_mod_cast this

/-- At `5` the special fibre is not totally degenerate. -/
theorem bring_five_adic_not_totallyDegenerate (R : SplitReduction 5 bringFactorCount)
    (hj : ∀ i, R.j i = serreJ) (Γ : StableGraph V H)
    (B : RaynaudBridge Γ bringFactorCount R.jacToricRank) : ¬ Γ.IsTotallyDegenerate := by
  intro hT
  have h := (bring_five_adic_b1_eq_zero R hj Γ B).2
  rw [sum_eq_zero (fun v _ => by simp [hT v])] at h
  norm_num at h

/-! ## The five-edge dipole: total degeneration with an automorphism of order five -/

/-- Half-edges of the dipole: edge `i : Fin 5` and an end. -/
abbrev Dip5H := Fin 5 × Bool

/-- The branch swap of the dipole. -/
def dip5Iota : Equiv.Perm Dip5H where
  toFun x := (x.1, !x.2)
  invFun x := (x.1, !x.2)
  left_inv x := by simp
  right_inv x := by simp

theorem dip5_connected (u v : Bool) :
    Relation.ReflTransGen (Adj (fun x : Dip5H => x.2) dip5Iota) u v := by
  have hadj : ∀ b : Bool, Adj (fun x : Dip5H => x.2) dip5Iota b (!b) :=
    fun b => ⟨(0, b), rfl, rfl⟩
  by_cases h : u = v
  · subst h; exact Relation.ReflTransGen.refl
  · have : v = !u := by cases u <;> cases v <;> simp_all
    subst this; exact Relation.ReflTransGen.single (hadj u)

/-- **The dipole with five edges**: two rational components meeting in five nodes. -/
def dipole5 : StableGraph Bool Dip5H where
  vert x := x.2
  ι := dip5Iota
  ι_invol x := by simp [dip5Iota]
  ι_ne x := by
    rcases x with ⟨i, b⟩
    cases b <;> simp [dip5Iota]
  genus _ := 0
  connected := dip5_connected
  stable v := by revert v; decide

theorem dipole5_isTotallyDegenerate : dipole5.IsTotallyDegenerate := fun _ => rfl

theorem dipole5_numEdges : dipole5.numEdges = 5 := by
  simp [StableGraph.numEdges]

/-- `b₁ = 5 − 2 + 1 = 4`. -/
theorem dipole5_b1 : dipole5.b1 = 4 := by
  simp [StableGraph.b1, dipole5_numEdges]

theorem dipole5_arithGenus : dipole5.arithGenus = bringGenus := by
  rw [dipole5.arithGenus_eq_b1 dipole5_isTotallyDegenerate, dipole5_b1, bringGenus_eq]

theorem dipole5_not_trivalent : ¬ dipole5.IsTrivalent := by
  intro h
  have := h true
  revert this
  unfold StableGraph.valence; decide

/-- Rotation of the five edges. -/
def dip5RotH : Equiv.Perm Dip5H := Equiv.prodCongrLeft fun _ => Equiv.addRight 1

/-- The rotation as an automorphism of the dipole (fixing both components). -/
def dipole5Rot : dipole5.Aut where
  σH := dip5RotH
  σV := 1
  vert_comm _ := rfl
  ι_comm _ := rfl

/-- **An automorphism of order five.** `σ⁵ = 1` and `σ ≠ 1`: on a non-trivalent totally
degenerate stable graph of Bring's genus, `C₅` can act faithfully. -/
theorem dipole5_rot_order_five :
    dipole5Rot.σH ^ 5 = 1 ∧ dipole5Rot.σV ^ 5 = 1 ∧ dipole5Rot.σH ≠ 1 := by
  refine ⟨?_, by simp [dipole5Rot], ?_⟩
  · decide
  · intro h
    have := congrArg (fun σ : Equiv.Perm Dip5H => σ (0, true)) h
    revert this; decide

/-! ## The hypothesis fields are jointly satisfiable

A model of the fields (not a claim about Bring's curve): constant data with every factor
multiplicative, and the dipole as `Γ`. It shows the chain above is not vacuous. -/

/-- A model of the `SplitReduction` fields at `2` with every `j = serreJ`. -/
def modelSplitReduction : SplitReduction 2 bringFactorCount where
  j _ := serreJ
  potMult _ := true
  factorToricRank _ := 1
  productToricRank := bringFactorCount
  jacToricRank := bringFactorCount
  tate _ := by simp [serreJ_padicVal_two']
  factor_toric _ := rfl
  product_additive := by simp
  isogeny_invariant := rfl

/-- The fields are consistent: the model and the dipole satisfy every hypothesis of
`bring_two_adic_totallyDegenerate`. -/
theorem hypotheses_consistent :
    RaynaudBridge dipole5 bringFactorCount modelSplitReduction.jacToricRank := by
  refine ⟨?_, ?_⟩
  · show ((bringFactorCount : ℕ) : ℤ) = dipole5.b1
    rw [dipole5_b1, bringFactorCount_eq]; rfl
  · rw [dipole5_arithGenus, bringFactorCount_cast]

end BringTwoAdicReduction
end QOU.MassTheory
