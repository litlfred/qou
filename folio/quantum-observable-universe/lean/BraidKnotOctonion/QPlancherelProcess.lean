import BraidKnotOctonion.OcneanuRingTransfer
import BraidKnotOctonion.SchurPrincipalBetaForm
import BraidKnotOctonion.SumSYTEqInvolution
import HeckeTemperleyLieb.SYTBranchingRule
import BraidKnotOctonion.YoungLatticeCornerCount
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure

/-!
# The q-Plancherel process (Féray–Méliot 2012, Definition–Proposition 2.1)

For Young diagrams `λ ↗ Λ` (one more box) let

`p_q(λ, Λ) = q^{b(Λ) - b(λ)} ∏_{□ ∈ λ} {h(□)}_q / ∏_{□ ∈ Λ} {h(□)}_q`, `{n}_q = 1 + q + ⋯ + q^{n-1}`.

Over a commutative ring in which every `{n}_q`, `n ≥ 1`, is a unit:

* the weights that leave a diagram sum to one (`sum_transition`);
* the chain that starts at the empty diagram has at time `n` the law
  `M_{n,q}(λ) = D_λ(q) dim λ / {n!}_q` (`law_eq`), with `D_λ` the generic degree;
* over an ordered ring and for `q > 0` the weights are nonnegative (`transition_nonneg`).

The first statement is the branching rule of the Ocneanu weights at parameter `0`, where the weight
of `λ` is `q^{b(λ)} / ∏ {h}_q`. After multiplication by all hook products it is an identity in
`ℤ[X]`, which is checked in a field that contains `ℤ[X]` and a square root of `X`, and then
evaluated at `q`. The second statement follows by induction on `n` from the branching rule of
`dim`, the number of standard tableaux.

Reference: V. Féray, P.-L. Méliot, *Asymptotics of q-Plancherel measures*, arXiv 1001.2180v2.
-/

set_option autoImplicit false

namespace QOU.QPlancherelProcess

open Finset Polynomial QOU.SchurWeyl QOU.SchurWeyl.GenericParameter QOU.SchurWeyl.OcneanuRingTransfer
open QOU.Mathlib
open QOU.QBeta.WenzlWeight (nPart one_le_hook)

section Ring

variable {R : Type*} [CommRing R]

/-- `{n}_q = 1 + q + ⋯ + q^{n-1}`. -/
def qnum (q : R) (n : ℕ) : R := ∑ i ∈ range n, q ^ i

/-- `∏_{□ ∈ λ} {h(□)}_q`. -/
def hookProd (q : R) (μ : YoungDiagram) : R := ∏ c ∈ μ.cells, qnum q (hookLength μ c)

theorem hookLength_pos {μ : YoungDiagram} {c : ℕ × ℕ} (hc : c ∈ μ.cells) : 0 < hookLength μ c := by
  rw [show c = (c.1, c.2) from rfl, hookLength_eq_hook hc]
  exact one_le_hook hc

theorem map_hookProd {A : Type*} [CommRing A] (f : R →+* A) (q : R) (μ : YoungDiagram) :
    f (hookProd q μ) = hookProd (f q) μ := by
  simp only [hookProd, qnum, map_prod, map_sum, map_pow]

theorem isUnit_hookProd {q : R} (hq : ∀ n, 0 < n → IsUnit (qnum q n)) (μ : YoungDiagram) :
    IsUnit (hookProd q μ) :=
  IsUnit.prod_iff.mpr fun _ hc => hq _ (hookLength_pos hc)

end Ring

/-! ## The coherence relation -/

/-- An algebraically closed field that contains `ℤ[X]`. -/
abbrev Kq : Type := AlgebraicClosure (FractionRing ℤ[X])

/-- The inclusion of `ℤ[X]`. -/
noncomputable def toKq : ℤ[X] →+* Kq :=
  (algebraMap (FractionRing ℤ[X]) Kq).comp (algebraMap ℤ[X] (FractionRing ℤ[X]))

theorem toKq_injective : Function.Injective toKq :=
  (algebraMap (FractionRing ℤ[X]) Kq).injective.comp (IsFractionRing.injective ℤ[X] _)

theorem toKq_pow_ne_one {m : ℕ} (hm : 0 < m) : toKq X ^ m - 1 ≠ 0 := by
  rw [← map_pow, ← map_one toKq, ← map_sub, map_ne_zero_iff _ toKq_injective]
  exact X_pow_sub_C_ne_zero hm 1

theorem exists_sqrt : ∃ s : Kq, s ^ 2 = toKq X := IsAlgClosed.exists_pow_nat_eq _ two_pos

/-- `ocneanuWeight s 0` is the weight `q^{b(λ)} / ∏ {h}_q` at `q = s²`. -/
theorem ocneanuWeight_zero {s : Kq} (hs : s ^ 2 = toKq X) (μ : YoungDiagram) :
    ocneanuWeight s 0 μ * hookProd (toKq X) μ = toKq X ^ nPart μ := by
  have h1 : ∏ c ∈ μ.cells, (s ^ (2 * c.1) * (s ^ 2 - 1 - s * 0) + s ^ (2 * c.2 + 1) * 0)
      = toKq X ^ nPart μ * ∏ _c ∈ μ.cells, (toKq X - 1) := by
    rw [nPart, ← prod_pow_eq_pow_sum, ← prod_mul_distrib]
    exact prod_congr rfl fun c _ => by rw [pow_mul, hs]; ring
  have h2 : ∏ c ∈ μ.cells, (s ^ (2 * hookLength μ c) - 1)
      = hookProd (toKq X) μ * ∏ _c ∈ μ.cells, (toKq X - 1) := by
    rw [hookProd, ← prod_mul_distrib]
    exact prod_congr rfl fun c _ => by rw [pow_mul, hs, qnum, geom_sum_mul]
  have h3 : IsUnit (∏ c ∈ μ.cells, (s ^ (2 * hookLength μ c) - 1)) :=
    IsUnit.prod_iff.mpr fun c hc => by
      rw [pow_mul, hs]; exact (toKq_pow_ne_one (hookLength_pos hc)).isUnit
  rw [ocneanuWeight, h1]
  apply h3.mul_left_cancel
  have h4 := Ring.inverse_mul_cancel _ h3
  rw [h2] at h4 ⊢
  linear_combination toKq X ^ nPart μ * (∏ _c ∈ μ.cells, (toKq X - 1)) * hookProd (toKq X) μ * h4

theorem genericUnits_sqrt {s : Kq} (hs : s ^ 2 = toKq X) : GenericUnits s := by
  refine notRootOfUnity_iff_genericUnits.mp fun m hm h => toKq_pow_ne_one hm ?_
  rw [← hs, ← pow_mul, mul_comm, pow_mul, h, one_pow, sub_self]

/-- The coherence relation without denominators, in `ℤ[X]`. -/
theorem coherence_poly (ν : YoungDiagram) :
    ∑ s : {s : ℕ × ℕ // IsAddableCell ν s}, (X : ℤ[X]) ^ s.1.1 * hookProd X ν *
        ∏ t ∈ univ.erase s, hookProd X (addCell ν t.1 t.2)
      = ∏ s : {s : ℕ × ℕ // IsAddableCell ν s}, hookProd X (addCell ν s.1 s.2) := by
  apply toKq_injective
  obtain ⟨r, hr⟩ := exists_sqrt
  have hX : toKq X ≠ 0 := (map_ne_zero_iff _ toKq_injective).mpr X_ne_zero
  have hr0 : IsUnit r := isUnit_iff_ne_zero.mpr (by rintro rfl; exact hX (by simpa using hr.symm))
  have hw : ∑ s : {s : ℕ × ℕ // IsAddableCell ν s}, ocneanuWeight r 0 (addCellOrSelf ν s.1)
      = ocneanuWeight r 0 ν := by
    convert sum_addable_ocneanuWeight_ring r hr0 (genericUnits_sqrt hr) 0 ν
  simp only [map_sum, map_mul, map_prod, map_pow, map_hookProd]
  have key : toKq X ^ nPart ν * ∑ s : {s : ℕ × ℕ // IsAddableCell ν s},
      toKq X ^ s.1.1 * hookProd (toKq X) ν * ∏ t ∈ univ.erase s, hookProd (toKq X) (addCell ν t.1 t.2)
      = toKq X ^ nPart ν * ∏ s : {s : ℕ × ℕ // IsAddableCell ν s},
        hookProd (toKq X) (addCell ν s.1 s.2) := by
    rw [mul_sum]
    trans hookProd (toKq X) ν * (∑ s : {s : ℕ × ℕ // IsAddableCell ν s},
      ocneanuWeight r 0 (addCellOrSelf ν s.1)) * ∏ s : {s : ℕ × ℕ // IsAddableCell ν s},
        hookProd (toKq X) (addCell ν s.1 s.2)
    · rw [mul_sum, sum_mul]
      refine sum_congr rfl fun s _ => ?_
      have h := ocneanuWeight_zero hr (addCell ν s.1 s.2)
      rw [QOU.SchurWeyl.nPart_addCell, pow_add] at h
      rw [addCellOrSelf_of s.2, ← mul_prod_erase _ _ (mem_univ s)]
      linear_combination -hookProd (toKq X) ν *
        (∏ t ∈ univ.erase s, hookProd (toKq X) (addCell ν t.1 t.2)) * h
    · rw [hw]
      linear_combination (∏ s : {s : ℕ × ℕ // IsAddableCell ν s},
        hookProd (toKq X) (addCell ν s.1 s.2)) * ocneanuWeight_zero hr ν
  exact mul_left_cancel₀ (pow_ne_zero _ hX) key

variable {R : Type*} [CommRing R] {q : R}

/-- **Kerov's coherence relation**: `∑_{Λ = λ + s} q^{b(Λ) - b(λ)} ∏_λ {h} / ∏_Λ {h} = 1`. -/
theorem coherence (hq : ∀ n, 0 < n → IsUnit (qnum q n)) (ν : YoungDiagram) :
    ∑ s : {s : ℕ × ℕ // IsAddableCell ν s},
      q ^ s.1.1 * hookProd q ν * Ring.inverse (hookProd q (addCell ν s.1 s.2)) = 1 := by
  have h := congrArg (eval₂RingHom (Int.castRingHom R) q) (coherence_poly ν)
  have hx : eval₂RingHom (Int.castRingHom R) q X = q := by simp
  simp only [map_sum, map_mul, map_prod, map_pow, map_hookProd, hx] at h
  have hu : IsUnit (∏ s : {s : ℕ × ℕ // IsAddableCell ν s}, hookProd q (addCell ν s.1 s.2)) :=
    IsUnit.prod_iff.mpr fun s _ => isUnit_hookProd hq _
  apply hu.mul_left_cancel
  rw [mul_one, mul_sum]
  refine Eq.trans (sum_congr rfl fun s _ => ?_) h
  rw [← mul_prod_erase _ _ (mem_univ s)]
  linear_combination q ^ s.1.1 * hookProd q ν * (∏ t ∈ univ.erase s, hookProd q (addCell ν t.1 t.2))
    * Ring.mul_inverse_cancel _ (isUnit_hookProd hq (addCell ν s.1 s.2))

/-! ## The process -/

/-- `λ ↗ Λ`: the diagram `Λ` is `λ` with one more box. -/
def Covers (μ Λ : YoungDiagram) : Prop := μ.cells ⊆ Λ.cells ∧ Λ.cells.card = μ.cells.card + 1

instance (μ Λ : YoungDiagram) : Decidable (Covers μ Λ) := inferInstanceAs (Decidable (_ ∧ _))

theorem covers_addCell {μ : YoungDiagram} {s : ℕ × ℕ} (hs : IsAddableCell μ s) :
    Covers μ (addCell μ s hs) :=
  ⟨fun x hx => (YoungDiagram.mem_cells x).mpr ((mem_addCell μ s x hs).mpr
    (Or.inr ((YoungDiagram.mem_cells x).mp hx))), QOU.Mathlib.card_addCell μ s hs⟩

theorem covers_eraseCorner {Λ : YoungDiagram} {c : ℕ × ℕ} (hc : IsCornerCell Λ c) :
    Covers (eraseCorner Λ c hc) Λ :=
  ⟨fun x hx => (YoungDiagram.mem_cells x).mpr ((mem_eraseCorner Λ c hc x).mp
    ((YoungDiagram.mem_cells x).mp hx)).1, by
      have h := card_eraseCorner Λ c hc
      have h1 : 0 < Λ.cells.card := card_pos.mpr ⟨c, (YoungDiagram.mem_cells c).mpr hc.1⟩
      omega⟩

/-- The box of `Λ` outside `λ` is a removable corner of `Λ`. -/
theorem Covers.exists_corner {μ Λ : YoungDiagram} (h : Covers μ Λ) :
    ∃ c, ∃ hc : IsCornerCell Λ c, eraseCorner Λ c hc = μ := by
  obtain ⟨c, hc⟩ : ∃ c, Λ.cells \ μ.cells = {c} := card_eq_one.mp (by
    rw [card_sdiff_of_subset h.1, h.2]; omega)
  have hmem : ∀ x, x ∈ Λ ∧ x ∉ μ ↔ x = c := fun x => by
    rw [← mem_singleton, ← hc, mem_sdiff, YoungDiagram.mem_cells, YoungDiagram.mem_cells]
  have hcΛ := (hmem c).mpr rfl
  have hsub : ∀ x, x ∈ μ → x ∈ Λ := fun x hx =>
    (YoungDiagram.mem_cells x).mp (h.1 ((YoungDiagram.mem_cells x).mpr hx))
  have hcor : IsCornerCell Λ c := by
    refine ⟨hcΛ.1, fun h1 => ?_, fun h1 => ?_⟩
    · by_cases h2 : (c.1 + 1, c.2) ∈ μ
      · exact hcΛ.2 (μ.up_left_mem (Nat.le_succ _) le_rfl h2)
      · exact absurd (congrArg Prod.fst ((hmem _).mp ⟨h1, h2⟩)) (by simp)
    · by_cases h2 : (c.1, c.2 + 1) ∈ μ
      · exact hcΛ.2 (μ.up_left_mem le_rfl (Nat.le_succ _) h2)
      · exact absurd (congrArg Prod.snd ((hmem _).mp ⟨h1, h2⟩)) (by simp)
  refine ⟨c, hcor, ?_⟩
  ext x
  simp only [YoungDiagram.mem_cells]
  rw [mem_eraseCorner]
  constructor
  · rintro ⟨h1, h2⟩
    by_contra h3
    exact h2 ((hmem x).mp ⟨h1, h3⟩)
  · exact fun hx => ⟨hsub x hx, fun e => hcΛ.2 (e ▸ hx)⟩

theorem Covers.exists_addable {μ Λ : YoungDiagram} (h : Covers μ Λ) :
    ∃ s, ∃ hs : IsAddableCell μ s, addCell μ s hs = Λ := by
  obtain ⟨c, hc, rfl⟩ := h.exists_corner
  exact ⟨c, isAddableCell_eraseCorner c hc, addCell_eraseCorner c hc _⟩

theorem Covers.nPart_le {μ Λ : YoungDiagram} (h : Covers μ Λ) : nPart μ ≤ nPart Λ := by
  obtain ⟨s, hs, rfl⟩ := h.exists_addable
  rw [QOU.SchurWeyl.nPart_addCell]
  exact Nat.le_add_right _ _

/-- The Young diagrams with `n` boxes. -/
abbrev Level (n : ℕ) : Type := {μ : YoungDiagram // μ.cells.card = n}

theorem sum_covers_addable {M : Type*} [AddCommMonoid M] {n : ℕ} (μ : Level n)
    (F : YoungDiagram → M) :
    ∑ Λ : Level (n + 1) with Covers μ.1 Λ.1, F Λ.1
      = ∑ s : {s : ℕ × ℕ // IsAddableCell μ.1 s}, F (addCell μ.1 s.1 s.2) := by
  symm
  refine sum_bij (fun s _ => ⟨addCell μ.1 s.1 s.2, by rw [QOU.Mathlib.card_addCell, μ.2]⟩)
    (fun s _ => mem_filter.mpr ⟨mem_univ _, covers_addCell s.2⟩) ?_ ?_ fun _ _ => rfl
  · intro s _ t _ h
    have h2 : addCell μ.1 s.1 s.2 = addCell μ.1 t.1 t.2 := Subtype.ext_iff.mp h
    have h1 : s.1 ∈ addCell μ.1 t.1 t.2 := by
      rw [← h2]; exact (mem_addCell _ _ _ _).mpr (Or.inl rfl)
    exact Subtype.ext (((mem_addCell _ _ _ _).mp h1).resolve_right s.2.1)
  · intro Λ hΛ
    obtain ⟨s, hs, h⟩ := (mem_filter.mp hΛ).2.exists_addable
    exact ⟨⟨s, hs⟩, mem_univ _, Subtype.ext h⟩

theorem sum_covers_corner {M : Type*} [AddCommMonoid M] {n : ℕ} (Λ : Level (n + 1))
    (F : YoungDiagram → M) :
    ∑ μ : Level n with Covers μ.1 Λ.1, F μ.1
      = ∑ c : {c : ℕ × ℕ // IsCornerCell Λ.1 c}, F (eraseCorner Λ.1 c.1 c.2) := by
  symm
  refine sum_bij (fun c _ => ⟨eraseCorner Λ.1 c.1 c.2, by
      have := (covers_eraseCorner c.2).2
      have := Λ.2
      omega⟩)
    (fun c _ => mem_filter.mpr ⟨mem_univ _, covers_eraseCorner c.2⟩) ?_ ?_ fun _ _ => rfl
  · intro c _ d _ h
    by_contra hne
    have h1 : c.1 ∈ eraseCorner Λ.1 d.1 d.2 :=
      (mem_eraseCorner _ _ _ _).mpr ⟨c.2.1, fun e => hne (Subtype.ext e)⟩
    have h2 : eraseCorner Λ.1 c.1 c.2 = eraseCorner Λ.1 d.1 d.2 := Subtype.ext_iff.mp h
    rw [← h2] at h1
    exact ((mem_eraseCorner _ _ _ _).mp h1).2 rfl
  · intro μ hμ
    obtain ⟨c, hc, h⟩ := (mem_filter.mp hμ).2.exists_corner
    exact ⟨⟨c, hc⟩, mem_univ _, Subtype.ext h⟩

/-- The transition weight
`p_q(λ, Λ) = q^{b(Λ) - b(λ)} ∏_{□ ∈ λ} {h(□)}_q / ∏_{□ ∈ Λ} {h(□)}_q` for `λ ↗ Λ`, and `0` otherwise. -/
noncomputable def transition (q : R) (μ Λ : YoungDiagram) : R :=
  if Covers μ Λ then q ^ (nPart Λ - nPart μ) * hookProd q μ * Ring.inverse (hookProd q Λ) else 0

/-- The law of the `n`-th diagram of the Markov chain that starts at the empty diagram and moves
with the weights `transition q`. -/
noncomputable def law (q : R) : (n : ℕ) → Level n → R
  | 0, _ => 1
  | n + 1, Λ => ∑ μ : Level n, law q n μ * transition q μ.1 Λ.1

/-- `{n!}_q = {1}_q {2}_q ⋯ {n}_q`. -/
def qfac (q : R) (n : ℕ) : R := ∏ i ∈ range n, qnum q (i + 1)

/-- The generic degree `D_λ(q) = q^{b(λ)} {n!}_q / ∏_{□ ∈ λ} {h(□)}_q`, `n = |λ|`. -/
noncomputable def genericDegree (q : R) (μ : YoungDiagram) : R :=
  q ^ nPart μ * qfac q μ.cells.card * Ring.inverse (hookProd q μ)

/-- The q-Plancherel measure `M_{n,q}(λ) = D_λ(q) dim λ / {n!}_q`, `n = |λ|`; `dim λ` is the number of
standard tableaux of shape `λ`. -/
noncomputable def qPlancherel (q : R) (μ : YoungDiagram) : R :=
  genericDegree q μ * (numStandardYoungTableaux μ : R) * Ring.inverse (qfac q μ.cells.card)

section

variable (hq : ∀ n, 0 < n → IsUnit (qnum q n))

include hq

theorem isUnit_qfac (n : ℕ) : IsUnit (qfac q n) :=
  IsUnit.prod_iff.mpr fun i _ => hq _ i.succ_pos

theorem qPlancherel_eq (μ : YoungDiagram) :
    qPlancherel q μ
      = q ^ nPart μ * Ring.inverse (hookProd q μ) * (numStandardYoungTableaux μ : R) := by
  rw [qPlancherel, genericDegree]
  linear_combination q ^ nPart μ * Ring.inverse (hookProd q μ) * (numStandardYoungTableaux μ : R)
    * Ring.mul_inverse_cancel _ (isUnit_qfac hq μ.cells.card)

/-- The weights that leave a diagram sum to one. -/
theorem sum_transition {n : ℕ} (μ : Level n) :
    ∑ Λ : Level (n + 1), transition q μ.1 Λ.1 = 1 := by
  simp only [transition]
  rw [← sum_filter, sum_covers_addable μ fun Λ =>
    q ^ (nPart Λ - nPart μ.1) * hookProd q μ.1 * Ring.inverse (hookProd q Λ), ← coherence hq μ.1]
  refine sum_congr rfl fun s _ => ?_
  rw [QOU.SchurWeyl.nPart_addCell, Nat.add_sub_cancel_left]

/-- The law of the `n`-th diagram is the q-Plancherel measure. -/
theorem law_eq : ∀ (n : ℕ) (μ : Level n), law q n μ = qPlancherel q μ.1
  | 0, μ => by
    have h : μ.1 = ⊥ := by
      ext x; simp [card_eq_zero.mp μ.2]
    rw [qPlancherel_eq hq, h, numStandardYoungTableaux_bot]
    simp [law, nPart, hookProd]
  | n + 1, Λ => by
    have hd := numStandardYoungTableaux_branching (μ := Λ.1) (by rw [Λ.2]; exact n.succ_pos)
    rw [← sum_covers_corner Λ numStandardYoungTableaux] at hd
    rw [qPlancherel_eq hq, law, hd, Nat.cast_sum, mul_sum, sum_filter]
    refine sum_congr rfl fun μ _ => ?_
    rw [law_eq n μ, qPlancherel_eq hq, transition]
    split_ifs with h
    · have h1 : q ^ nPart Λ.1 = q ^ nPart μ.1 * q ^ (nPart Λ.1 - nPart μ.1) := by
        rw [← pow_add, Nat.add_sub_cancel' h.nPart_le]
      rw [h1]
      linear_combination q ^ nPart μ.1 * q ^ (nPart Λ.1 - nPart μ.1) * Ring.inverse (hookProd q Λ.1)
        * (numStandardYoungTableaux μ.1 : R) * Ring.inverse_mul_cancel _ (isUnit_hookProd hq μ.1)
    · rw [mul_zero]

/-- The total mass of the `n`-th law is one. -/
theorem sum_law : ∀ n : ℕ, ∑ μ : Level n, law q n μ = 1
  | 0 => by
    have h : ∀ μ : Level 0, μ = ⟨⊥, rfl⟩ := fun μ => Subtype.ext (by
      ext x; simp [card_eq_zero.mp μ.2])
    rw [Fintype.sum_eq_single ⟨⊥, rfl⟩ fun μ hμ => absurd (h μ) hμ, law]
  | n + 1 => by
    simp only [law]
    rw [sum_comm]
    simp only [← mul_sum, sum_transition hq, mul_one]
    exact sum_law n

/-- **Féray–Méliot 2012, Definition–Proposition 2.1**, over every commutative ring in which the
q-integers `{n}_q`, `n ≥ 1`, are units (this includes `q = 1` over `ℚ`, the Plancherel process).
The weights `p_q(λ, Λ)` that leave a diagram sum to one, so they are the transition function of a
chain; the law of its `n`-th diagram is `M_{n,q}(λ) = D_λ(q) dim λ / {n!}_q`, of total mass one.

Cited result: arxiv-1001.2180v2#proposition:2.1 -/
theorem feray_meliot_proposition_2_1 (n : ℕ) :
    (∀ μ : Level n, ∑ Λ : Level (n + 1), transition q μ.1 Λ.1 = 1) ∧
    (∀ μ : Level n, law q n μ = qPlancherel q μ.1) ∧
    ∑ μ : Level n, qPlancherel q μ.1 = 1 :=
  ⟨sum_transition hq, law_eq hq n, by rw [← sum_law hq n]; exact sum_congr rfl fun μ _ => (law_eq hq n μ).symm⟩

end

/-! ## Positivity -/

section Order

variable {A : Type*} [CommRing A] [LinearOrder A] [IsStrictOrderedRing A] {x : A}

theorem qnum_pos (hx : 0 < x) {n : ℕ} (hn : 0 < n) : 0 < qnum x n :=
  sum_pos (fun _ _ => pow_pos hx _) ⟨0, mem_range.mpr hn⟩

theorem hookProd_pos (hx : 0 < x) (μ : YoungDiagram) : 0 < hookProd x μ :=
  prod_pos fun _ hc => qnum_pos hx (hookLength_pos hc)

/-- For `q > 0` the transition weights are nonnegative, so they are probabilities. -/
theorem transition_nonneg (hx : 0 < x) (hq : ∀ n, 0 < n → IsUnit (qnum x n)) (μ Λ : YoungDiagram) :
    0 ≤ transition x μ Λ := by
  rw [transition]
  split_ifs
  · have h : 0 < Ring.inverse (hookProd x Λ) := by
      have h1 := Ring.mul_inverse_cancel _ (isUnit_hookProd hq Λ)
      exact pos_of_mul_pos_right (h1 ▸ one_pos) (hookProd_pos hx Λ).le
    exact (mul_pos (mul_pos (pow_pos hx _) (hookProd_pos hx μ)) h).le
  · exact le_rfl

end Order

end QOU.QPlancherelProcess
