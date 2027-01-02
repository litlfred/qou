import HeckeTemperleyLieb.SpringerCorrespondenceGLn
import HeckeTemperleyLieb.SpechtRecognition
import HeckeTemperleyLieb.StrictFlagDominance
import HeckeTemperleyLieb.SytMathlibBridge
import HeckeTemperleyLieb.NumSYTPos
import Mathlib.FieldTheory.Finite.GaloisField

/-!
# Springer's theorem for `GL_n`, proved from point counts

`SpringerThm21 S` (module `SpringerCorrespondenceGLn`) is Springer's theorem for data `S`
standing for the cohomology of the Springer fibres. Here it is **proved** for every `S` whose
top cohomology has the size that point counting gives (`PointCounts S`):

* `full`: `dim H^{2d_x}(𝓑_x)` is the leading coefficient of the number of `F`-points of the
  Springer fibre (complete flags fixed by a nilpotent of the type of `x`), as `F` runs over the
  finite fields of the characteristic of `k`;
* `sign`: for a Young subgroup `S_f` with `n(ν) ≥ d_x` (`ν` the diagram whose columns are the
  classes of `f`), the sign vectors of `S_f` in `H^{2d_x}(𝓑_x)` have as dimension the number of
  strict partial flags `N U_{i−1} ≤ U_i` of that shape. That variety is then finite.

For étale cohomology `full` is Lefschetz' trace formula with purity, and `sign` is the
Borho–MacPherson description of the sign part, `H^{2d_x}(𝓑_x)^{sgn} = H^{2(d_x − n(ν))}` of the
strict partial flags. Neither mentions a Specht module, a dominance order, irreducibility or
`d_x = n(μ)`; these are conclusions:

* `springer_of_topCounts_ring`: `H_x ≅ S^μ` and the classification of the `H_x`, for `k` any field
  and coefficients in any commutative ring in which `n!` is a unit;
* `springer_of_topCounts`: the theorem for any family of non-zero representations with the two
  counts; the other properties of `SpringerData` are not used;
* `springerThm21_of_pointCounts`: all four clauses of Springer's theorem;
* `dim_eq_nStat`: `d_x = n(μ)` for `x ∈ O_μ`;
* `exists_topCounts`, `exists_pointCounts` (`SpringerDataExists`): such data exist, over every such
  coefficient ring, so the theorems are not vacuous.

For the Garsia–Procesi rings, the algebraic model of the cohomology of the Springer fibres, `SpringerThm21`
holds with no counting hypothesis (`springer_gp` in `SpringerGarsiaProcesi.lean`). Theorem 2.1 itself, about
étale cohomology, stays cited.

-- Ref: [borho-macpherson1983] W. Borho, R. MacPherson, *Partial resolutions of nilpotent varieties*.
-/

open scoped BigOperators

namespace QOU.Springer

open Module QOU.Mathlib QOU.BraidKnot.Specht QOU.BraidKnot.SpechtSign
open QOU.BraidKnot.SpechtClassification
open Equiv (Perm)

variable {k : Type} [Field k] {n : ℕ}

/-- The nilpotent `x − 1` as an endomorphism of `k^n`. -/
def nil {k : Type} [CommRing k] (x : Unipotent k n) : End k (Fin n → k) :=
  (x.1 : End k (Fin n → k)) - 1

/-- The columns of `ν` are the classes of `f`. -/
def Carries (f : Fin n → ℕ) (ν : YoungDiagram) : Prop :=
  ∀ c, (Finset.univ.filter fun i => f i = c).card = ν.colLen c

section Data

variable (k n) in
/-- A non-zero free module `H_x` of finite rank over a commutative ring `C` with an action of `S_n`,
and an integer, for each unipotent `x`: what the proof uses of the top cohomology `H^{2d_x}(𝓑_x)`
and of `d_x = dim 𝓑_x`. No compatibility between different `x`, not even for conjugate ones, is
asked for. -/
structure TopData (C : Type) [CommRing C] where
  /-- A prime, or any number, other than the characteristic of `k`. Finite fields of characteristic
  `ell` are left out of the count. -/
  ell : ℕ
  ell_ne_char : ringChar k ≠ ell
  /-- `d_x`. -/
  dim : Unipotent k n → ℕ
  /-- `H_x`. -/
  H : Unipotent k n → Type
  [acg : ∀ x, AddCommGroup (H x)]
  [mod : ∀ x, Module C (H x)]
  [fin : ∀ x, Module.Finite C (H x)]
  [free : ∀ x, Module.Free C (H x)]
  /-- The action of `S_n`. -/
  top : ∀ x, Representation C (Perm (Fin n)) (H x)
  nontrivial : ∀ x, Nontrivial (H x)

attribute [instance] TopData.acg TopData.mod TopData.fin TopData.free

/-- **The representations have the size that point counting gives.** See the module docstring. -/
structure TopCounts {C : Type} [CommRing C] (S : TopData k n C) : Prop where
  full : ∀ x, ∃ K : ℤ, ∀ (F : Type) [Field F] [Finite F],
    (ringChar k = 0 ∨ ringChar F = ringChar k) → ringChar F ≠ S.ell →
    ∀ N : End F (Fin n → F),
      (∀ j, finrank F (LinearMap.range (N ^ j)) =
        finrank k (LinearMap.range (nil x ^ j))) →
      |(flagCount N ⊤ (List.replicate n 1) : ℤ) -
          finrank C (S.H x) * (Nat.card F : ℤ) ^ S.dim x| * Nat.card F ≤
        K * (Nat.card F : ℤ) ^ S.dim x
  sign : ∀ (x : Unipotent k n) (ν : YoungDiagram) (f : Fin n → ℕ), ν.cells.card = n →
    Carries f ν → S.dim x ≤ nStat ν →
    Nonempty (signVec (S.top x) f ≃ₗ[C]
      (Fin (flagCount (nil x) ⊤ ((List.range n).map ν.colLen)) → C))

variable [IsAlgClosed k] {C : Type} [Field C] [IsAlgClosed C] [CharZero C]

/-- The top degree of Springer data. -/
def SpringerData.topData (S : SpringerData k n C) : TopData k n C where
  ell := S.ell
  ell_ne_char := S.ell_ne_char
  dim := S.dim
  H x := S.H x (2 * S.dim x)
  top := S.top
  nontrivial := S.top_nontrivial

/-- The top cohomology of `S` has the size that point counting gives. -/
abbrev PointCounts (S : SpringerData k n C) : Prop := TopCounts S.topData

end Data

/-! ### Unipotent classes over any commutative ring -/

section Ring

variable {R : Type} [CommRing R]

lemma conj_iff_nil {x y : Unipotent R n} : (∃ g, conjU g x = y) ↔
    ∃ e : (Fin n → R) ≃ₗ[R] (Fin n → R), ∀ v, e (nil x v) = nil y (e v) := by
  constructor
  · rintro ⟨g, rfl⟩
    refine ⟨LinearMap.GeneralLinearGroup.generalLinearEquiv R _ g, fun v => ?_⟩
    have h : (g : End R (Fin n → R)) * nil x = nil (conjU g x) * (g : End R (Fin n → R)) := by
      show _ = (((g * x.1 * g⁻¹ : GLn R n) : End R (Fin n → R)) - 1) * _
      rw [conj_sub_one, mul_assoc, Units.inv_mul, mul_one]; rfl
    exact LinearMap.congr_fun h v
  · rintro ⟨e, he⟩
    let g : GLn R n := LinearMap.GeneralLinearGroup.ofLinearEquiv e
    have hcomp : (g : End R (Fin n → R)) * nil x = nil y * (g : End R (Fin n → R)) :=
      LinearMap.ext he
    refine ⟨g, Subtype.ext (Units.ext (sub_left_injective ((conj_sub_one g x.1).trans ?_)))⟩
    show (g : End R (Fin n → R)) * nil x * ((g⁻¹ : GLn R n) : End R (Fin n → R)) = nil y
    rw [hcomp, mul_assoc, Units.mul_inv, mul_one]

/-- **Conjugacy of unipotents over any commutative ring**: unipotents whose modules `Q_j` are
projective are conjugate exactly when these modules are isomorphic. -/
theorem conj_iff_blocks {x y : Unipotent R n} [∀ j, Module.Projective R (Blocks (nil x) j)] :
    (∃ g, conjU g x = y) ↔ ∀ j, Nonempty (Blocks (nil x) j ≃ₗ[R] Blocks (nil y) j) := by
  rw [conj_iff_nil]
  exact ⟨fun ⟨e, he⟩ => gradedEquiv e he, exists_equiv_of_graded x.2 y.2⟩

/-- **The unipotent classes that have a Jordan form correspond to the diagrams with `n` cells**,
over any non-zero commutative ring: such an `x` has exactly one type, and `x` and `y` are conjugate
exactly when they have the same type. -/
theorem conj_iff_hasForm [Nontrivial R] {x y : Unipotent R n} {μ ν : YoungDiagram}
    (hx : HasForm (nil x) μ) (hy : HasForm (nil y) ν) : (∃ g, conjU g x = y) ↔ μ = ν := by
  rw [conj_iff_nil]
  constructor
  · rintro ⟨e, he⟩
    refine jordanForm_unique x.2 hx ((hasForm_iff x.2 ν).2 fun j => ?_)
    exact ⟨(gradedEquiv e he j).some ≪≫ₗ ((hasForm_iff y.2 ν).1 hy j).some⟩
  · rintro rfl
    exact exists_equiv_of_hasForm hx hy

/-- Every diagram with `n` cells is the type of a unipotent, over any commutative ring. -/
theorem exists_unipotent_hasForm (R : Type) [CommRing R] {μ : YoungDiagram}
    (hμ : μ.cells.card = n) : ∃ x : Unipotent R n, HasForm (nil x) μ := by
  let t : Fin n ≃ μ.cells := Fintype.equivOfCardEq (by simp [hμ])
  let E : (Fin n → R) ≃ₗ[R] (μ.cells → R) := LinearEquiv.funCongrLeft R R t.symm
  let N : End R (Fin n → R) := E.symm.conj (shift R μ)
  have hN : IsNilpotent N := by
    obtain ⟨s, hs⟩ := shift_nilpotent R μ
    refine ⟨s, ?_⟩
    have hpow : ∀ j, N ^ j = E.symm.conj (shift R μ ^ j) := by
      intro j
      induction j with
      | zero => rw [pow_zero, pow_zero]; exact (LinearEquiv.conj_id E.symm).symm
      | succ j ih => rw [pow_succ, pow_succ, ih]; exact (LinearEquiv.conj_comp E.symm _ _).symm
    rw [hpow, hs, map_zero]
  obtain ⟨u, hu⟩ := hN.isUnit_add_one
  have hu' : (u : End R (Fin n → R)) - 1 = N := by rw [hu, add_sub_cancel_right]
  refine ⟨⟨u, hu'.symm ▸ hN⟩, E, fun v => ?_⟩
  show E (((u : End R (Fin n → R)) - 1) v) = _
  rw [hu', LinearEquiv.conj_apply_apply, LinearEquiv.apply_symm_apply, LinearEquiv.symm_symm]

end Ring

/-! ### Jordan types of unipotents over a field -/

lemma hasJordanType_iff (x : Unipotent k n) (μ : YoungDiagram) :
    HasJordanType x μ ↔ μ.cells.card = n ∧ JType (nil x) ⊤ μ.colLen := by
  refine and_congr_right fun hμ => ?_
  have hμ' : μ.cells.card = finrank k (Fin n → k) := by rw [finrank_fin_fun]; exact hμ
  rw [jType_iff_rank hμ']
  refine forall_congr' fun j => ?_
  have hle : ∑ i ∈ Finset.range j, μ.colLen i ≤ n := by
    rw [sum_colLen]; exact (Finset.card_filter_le _ _).trans hμ.le
  rw [finrank_fin_fun]
  change finrank k (LinearMap.range (nil x ^ j)) = _ ↔ _
  omega

/-- Every unipotent has a type. -/
theorem exists_hasJordanType (x : Unipotent k n) : ∃ μ, HasJordanType x μ := by
  obtain ⟨μ, hμ⟩ := exists_diagram (N := nil x) x.2
  exact ⟨μ, (hasJordanType_iff x μ).2 ⟨by rw [jType_card hμ, finrank_fin_fun], hμ⟩⟩

/-- Unipotents of the same type are conjugate. -/
theorem exists_conj_of_hasJordanType {x y : Unipotent k n} {μ : YoungDiagram}
    (hx : HasJordanType x μ) (hy : HasJordanType y μ) : ∃ g, conjU g x = y := by
  rw [conj_iff_nil]
  exact exists_equiv_of_jType ((hasJordanType_iff x μ).1 hx).2 ((hasJordanType_iff y μ).1 hy).2

/-- Over a field, the type by ranks is the type of the Jordan form. -/
lemma hasJordanType_iff_hasForm {x : Unipotent k n} {μ : YoungDiagram} (hμ : μ.cells.card = n) :
    HasJordanType x μ ↔ HasForm (nil x) μ := by
  rw [hasJordanType_iff, and_iff_right hμ,
    jType_iff_hasForm (by rw [hμ, finrank_fin_fun])]

/-- Every Young diagram with `n` cells is the type of a unipotent. -/
theorem exists_unipotent {μ : YoungDiagram} (hμ : μ.cells.card = n) :
    ∃ x : Unipotent k n, HasJordanType x μ := by
  obtain ⟨x, hx⟩ := exists_unipotent_hasForm k hμ
  exact ⟨x, (hasJordanType_iff_hasForm hμ).2 hx⟩

/-- A nilpotent of a given type on `F^n`. -/
theorem exists_nilpotent (F : Type) [Field F] {μ : YoungDiagram} (hμ : μ.cells.card = n) :
    ∃ N : End F (Fin n → F), JType N ⊤ μ.colLen := by
  obtain ⟨x, hx⟩ := exists_unipotent (k := F) hμ
  exact ⟨nil x, ((hasJordanType_iff x μ).1 hx).2⟩

/-! ### Large finite fields of the right characteristic -/

lemma exists_finite_field (k : Type) [Field k] (ell : ℕ) (hl : ringChar k ≠ ell) (B : ℕ) :
    ∃ (F : Type) (_ : Field F) (_ : Finite F),
      (ringChar k = 0 ∨ ringChar F = ringChar k) ∧ ringChar F ≠ ell ∧ B ≤ Nat.card F := by
  obtain ⟨p, hp, h1, h2⟩ : ∃ p : ℕ, p.Prime ∧ (ringChar k = 0 ∨ p = ringChar k) ∧ p ≠ ell := by
    rcases CharP.char_is_prime_or_zero k (ringChar k) with h | h
    · exact ⟨_, h, Or.inr rfl, hl⟩
    · by_cases h2 : ell = 2
      · exact ⟨3, Nat.prime_three, Or.inl h, by omega⟩
      · exact ⟨2, Nat.prime_two, Or.inl h, fun h => h2 h.symm⟩
  haveI := Fact.mk hp
  have hc : ringChar (GaloisField p (B + 1)) = p := ringChar.eq _ p
  refine ⟨GaloisField p (B + 1), inferInstance, inferInstance, hc.symm ▸ h1, hc.symm ▸ h2, ?_⟩
  rw [GaloisField.card p (B + 1) (Nat.succ_ne_zero B)]
  exact (Nat.le_succ B).trans (Nat.lt_pow_self hp.one_lt).le

/-- Two leading terms of one count agree. -/
lemma leading_unique {a b d e : ℕ} (ha : 0 < a) (hb : 0 < b) {K L : ℤ} (hK : 0 ≤ K) (hL : 0 ≤ L)
    (h : ∀ B : ℕ, ∃ q : ℕ, B ≤ q ∧ ∃ X : ℤ, |X - a * (q : ℤ) ^ d| * q ≤ K * (q : ℤ) ^ d ∧
      |X - b * (q : ℤ) ^ e| * q ≤ L * (q : ℤ) ^ e) : d = e ∧ a = b := by
  -- a smaller exponent is impossible
  have key : ∀ {a b d e : ℕ} {K L : ℤ}, 0 < a → 0 < b → 0 ≤ K → 0 ≤ L → d < e →
      ∀ (q : ℕ) (X : ℤ), 1 ≤ q → |X - a * (q : ℤ) ^ d| * q ≤ K * (q : ℤ) ^ d →
      |X - b * (q : ℤ) ^ e| * q ≤ L * (q : ℤ) ^ e → (q : ℤ) ≤ a + K + L := by
    intro a b d e K L ha hb hK hL hde q X hq h1 h2
    have hq' : (1 : ℤ) ≤ q := by exact_mod_cast hq
    have hP : (0 : ℤ) < (q : ℤ) ^ e := by positivity
    have hle1 : (q : ℤ) ^ d * q ≤ (q : ℤ) ^ e := by
      rw [← pow_succ]; exact pow_le_pow_right₀ hq' hde
    have hle0 : (q : ℤ) ^ d ≤ (q : ℤ) ^ e := pow_le_pow_right₀ hq' hde.le
    have ha1 := neg_abs_le (X - b * (q : ℤ) ^ e)
    have ha2 := le_abs_self (X - a * (q : ℤ) ^ d)
    have hb1 : (1 : ℤ) ≤ b := by exact_mod_cast hb
    have ha0 : (0 : ℤ) ≤ a := Nat.cast_nonneg _
    have h3 : (b * (q : ℤ) ^ e - a * (q : ℤ) ^ d) * q ≤ K * (q : ℤ) ^ d + L * (q : ℤ) ^ e := by
      have : b * (q : ℤ) ^ e - a * (q : ℤ) ^ d ≤
          |X - a * (q : ℤ) ^ d| + |X - b * (q : ℤ) ^ e| := by linarith
      have := mul_le_mul_of_nonneg_right this (by omega : (0 : ℤ) ≤ q)
      linarith
    have h4 : (q : ℤ) * (q : ℤ) ^ e ≤ (a + K + L) * (q : ℤ) ^ e := by
      have e1 := mul_le_mul_of_nonneg_left hle1 ha0
      have e2 := mul_le_mul_of_nonneg_left hle0 hK
      have e3 : (q : ℤ) * (q : ℤ) ^ e ≤ b * ((q : ℤ) * (q : ℤ) ^ e) :=
        le_mul_of_one_le_left (by positivity) hb1
      linarith
    exact le_of_mul_le_mul_right h4 hP
  have hde : d = e := by
    rcases lt_trichotomy d e with hlt | heq | hlt
    · obtain ⟨q, hq, X, h1, h2⟩ := h ((a + K + L).toNat + 1)
      have := key ha hb hK hL hlt q X (by omega) h1 h2
      omega
    · exact heq
    · obtain ⟨q, hq, X, h1, h2⟩ := h ((b + L + K).toNat + 1)
      have := key hb ha hL hK hlt q X (by omega) h2 h1
      omega
  subst hde
  refine ⟨rfl, ?_⟩
  obtain ⟨q, hq, X, h1, h2⟩ := h ((K + L).toNat + 1)
  have hq' : (1 : ℤ) ≤ q := by omega
  have hP : (0 : ℤ) < (q : ℤ) ^ d := by positivity
  by_contra hne
  have h1' : (1 : ℤ) ≤ |(a : ℤ) - b| :=
    Int.one_le_abs (sub_ne_zero.2 (by exact_mod_cast hne))
  have h3 : |(a : ℤ) - b| * (q : ℤ) ^ d ≤ |X - a * (q : ℤ) ^ d| + |X - b * (q : ℤ) ^ d| := by
    rw [← abs_of_pos hP, ← abs_mul, abs_of_pos hP, abs_sub_comm X]
    refine le_trans (le_of_eq ?_) (abs_add_le _ _)
    congr 1; ring
  have h4 : (q : ℤ) * (q : ℤ) ^ d ≤ (K + L) * (q : ℤ) ^ d := by
    have e1 := mul_le_mul_of_nonneg_right h3 (by omega : (0 : ℤ) ≤ q)
    have e2 : (q : ℤ) ^ d ≤ |(a : ℤ) - b| * (q : ℤ) ^ d := le_mul_of_one_le_left hP.le h1'
    have e3 := mul_le_mul_of_nonneg_right e2 (by omega : (0 : ℤ) ≤ q)
    linarith
  have := le_of_mul_le_mul_right h4 hP
  omega

/-! ### Springer's theorem -/

/-- The columns of a tableau are its shape's. -/
lemma carries_colFn {μ : YoungDiagram} (h : nOf μ = n) (t : Tableau μ) :
    Carries (colFn h t) μ := by
  subst h
  intro c
  rw [YoungDiagram.colLen_eq_card]
  refine Finset.card_bij (fun i _ => (t i : ℕ × ℕ)) (fun i hi => ?_)
    (fun i _ j _ hij => t.injective (Subtype.ext hij)) fun x hx => ?_
  · exact YoungDiagram.mem_col_iff.2 ⟨(YoungDiagram.mem_cells _).1 (t i).2,
      (Finset.mem_filter.1 hi).2⟩
  · obtain ⟨h1, h2⟩ := YoungDiagram.mem_col_iff.1 hx
    refine ⟨t.symm ⟨x, (YoungDiagram.mem_cells _).2 h1⟩, Finset.mem_filter.2
      ⟨Finset.mem_univ _, ?_⟩, congrArg Subtype.val (t.apply_symm_apply _)⟩
    show ((t (t.symm ⟨x, _⟩) : μ.cells) : ℕ × ℕ).2 = c
    rw [Equiv.apply_symm_apply]; exact h2

section CoefficientRing

variable {C : Type} [CommRing C] [Nontrivial C]

/-- `d_x = n(μ)` and `rank H_x = f^μ` for `x ∈ O_μ`. -/
theorem dim_and_finrank {S : TopData k n C} (hS : TopCounts S) {x : Unipotent k n}
    {μ : YoungDiagram} (hx : HasJordanType x μ) :
    S.dim x = nStat μ ∧
      finrank C (S.H x) = numStandardYoungTableaux μ := by
  obtain ⟨K, hK⟩ := hS.full x
  obtain ⟨L, hL0, hL⟩ := card_fullFlag n μ hx.1
  haveI := S.nontrivial x
  refine leading_unique (K := max K 0) (L := L) (Nat.pos_of_ne_zero fun h0 => ?_)
    (numStandardYoungTableaux_pos μ)
    (le_max_right _ _) hL0 fun B => ?_
  · haveI : IsEmpty (Fin (finrank C (S.H x))) := by rw [h0]; infer_instance
    exact not_subsingleton (S.H x) (Module.finBasis C (S.H x)).repr.toEquiv.subsingleton
  obtain ⟨F, _, _, h1, h2, h3⟩ := exists_finite_field k S.ell S.ell_ne_char B
  obtain ⟨N, hN⟩ := exists_nilpotent F (hx.1 : μ.cells.card = n)
  refine ⟨Nat.card F, h3, flagCount N ⊤ (List.replicate n 1), ?_, ?_⟩
  · refine (hK F h1 h2 N fun j => ?_).trans
      (mul_le_mul_of_nonneg_right (le_max_left _ _) (by positivity))
    have a := (jType_iff_rank (by rw [finrank_fin_fun]; exact hx.1)).1 hN j
    have b := hx.2 j
    change finrank k (LinearMap.range (nil x ^ j)) = _ at b
    rw [finrank_fin_fun] at a
    omega
  · exact hL F (Fin n → F) N ⊤ le_top hN (by rw [finrank_top, finrank_fin_fun])

/-- **`H_x ≅ S^μ` for `x ∈ O_μ`**, over any coefficient ring in which `n!` is a unit. -/
theorem top_iso_specht (hC : IsUnit (n.factorial : C)) {S : TopData k n C} (hS : TopCounts S)
    {x : Unipotent k n} {μ : YoungDiagram} (hx : HasJordanType x μ) (h : nOf μ = n) :
    ∃ e : S.H x ≃ₗ[C] SpechtSubmodule (k := C) μ,
      ∀ g v, e (S.top x g v) = spechtRepAt (k := C) h g (e v) := by
  obtain ⟨hd, hf⟩ := dim_and_finrank hS hx
  have hJ := ((hasJordanType_iff x μ).1 hx).2
  obtain ⟨t, _⟩ := exists_tableau h
  refine iso_specht_of_signVec_free hC (S.top x) h t ?_ ?_ ?_
  · have h1 := hS.sign x μ _ h (carries_colFn h t) hd.le
    rwa [flagCount_cols _ le_top hJ n fun i hi => colLen_eq_zero μ (h.le.trans hi)] at h1
  · intro ν hν s hne hdom
    have hlt : nStat μ < nStat ν := not_le.1 fun hle =>
      hne (eq_of_dom_of_nStat (h.trans hν.symm) hdom hle)
    obtain ⟨e⟩ := hS.sign x ν _ hν (carries_colFn hν s) (hd ▸ hlt.le)
    have h2 : flagCount (nil x) ⊤ ((List.range n).map ν.colLen) = 0 := by
      unfold flagCount
      haveI : IsEmpty {l // IsStrictFlag (nil x) ⊤ ((List.range n).map ν.colLen) l} :=
        ⟨fun l => hne (eq_of_strictFlag hJ (by rw [finrank_fin_fun]; exact hν) hlt.le
          hν l.2)⟩
      exact Nat.card_of_isEmpty
    rw [h2] at e
    haveI := e.toEquiv.subsingleton
    exact Submodule.subsingleton_iff_eq_bot.1 inferInstance
  · rw [hf, QOU.BraidKnot.SpechtCharFreeStandardBasis.specht_finrank_eq_numSYT_charFree]
    exact (QOU.BraidKnot.numSYT_eq_numStandardYoungTableaux μ).symm

/-- `H_x ≅ H_y` exactly when `x` and `y` are conjugate. -/
theorem top_iso_iff_conj (hC : IsUnit (n.factorial : C)) {S : TopData k n C} (hS : TopCounts S)
    (x y : Unipotent k n) : RepEquivalent (S.top x) (S.top y) ↔ ∃ g, conjU g x = y := by
  obtain ⟨μ, hμ⟩ := exists_hasJordanType x
  obtain ⟨a, ha⟩ := top_iso_specht hC hS hμ hμ.1
  constructor
  · rintro ⟨e, he⟩
    obtain ⟨ν, hν⟩ := exists_hasJordanType y
    obtain ⟨b, hb⟩ := top_iso_specht hC hS hν hν.1
    obtain rfl : μ = ν := by
      refine eq_of_iso hC hμ.1 hν.1 (a.symm.trans (e.trans b)) fun g v => ?_
      obtain ⟨w, rfl⟩ := a.surjective v
      simp only [LinearEquiv.trans_apply]
      rw [← ha, LinearEquiv.symm_apply_apply, LinearEquiv.symm_apply_apply, he, hb]
    exact exists_conj_of_hasJordanType hμ hν
  · rintro ⟨g, rfl⟩
    obtain ⟨b, hb⟩ := top_iso_specht hC hS (hasJordanType_conj g hμ) hμ.1
    refine ⟨a.trans b.symm, fun σ v => ?_⟩
    rw [LinearEquiv.trans_apply, LinearEquiv.trans_apply, ha, LinearEquiv.symm_apply_eq, hb,
      LinearEquiv.apply_symm_apply]

/-- **Springer's theorem for `GL_n` from point counts, over a coefficient ring**: `k` is any field
and `C` any non-zero commutative ring in which `n!` is a unit. For `x` of type `μ`, `d_x = n(μ)`
and `H_x ≅ S^μ`; `H_x ≅ H_y` exactly when `x` and `y` are conjugate; and every `S^μ` occurs. -/
theorem springer_of_topCounts_ring (hC : IsUnit (n.factorial : C)) (S : TopData k n C)
    (hS : TopCounts S) :
    (∀ (μ : YoungDiagram) (h : n = nOf μ) (x : Unipotent k n),
        HasJordanType x μ → S.dim x = nStat μ ∧ IsoToSpecht (S.top x) μ h) ∧
    (∀ x y, RepEquivalent (S.top x) (S.top y) ↔ ∃ g, conjU g x = y) ∧
    (∀ (μ : YoungDiagram) (h : n = nOf μ), ∃ x : Unipotent k n, IsoToSpecht (S.top x) μ h) := by
  have h1 : ∀ (μ : YoungDiagram) (h : n = nOf μ) (x : Unipotent k n),
      HasJordanType x μ → S.dim x = nStat μ ∧ IsoToSpecht (S.top x) μ h := by
    intro μ h x hx
    obtain ⟨e, he⟩ := top_iso_specht hC hS hx h.symm
    exact ⟨(dim_and_finrank hS hx).1, e, fun σ v => congrArg Subtype.val (he σ v)⟩
  refine ⟨h1, top_iso_iff_conj hC hS, fun μ h => ?_⟩
  obtain ⟨x, hx⟩ := exists_unipotent (k := k) (h.symm : μ.cells.card = n)
  exact ⟨x, (h1 μ h x hx).2⟩

end CoefficientRing

section CoefficientField

variable [IsAlgClosed k] {C : Type} [Field C] [IsAlgClosed C] [CharZero C]

omit [IsAlgClosed C] [CharZero C] in
/-- Over a field, the sign condition is one on dimensions. -/
lemma sign_iff_finrank {V : Type} [AddCommGroup V] [Module C V] [FiniteDimensional C V]
    (U : Submodule C V) (m : ℕ) : Nonempty (U ≃ₗ[C] (Fin m → C)) ↔ finrank C U = m :=
  ⟨fun ⟨e⟩ => e.finrank_eq.trans (finrank_fin_fun C), fun h =>
    ⟨LinearEquiv.ofFinrankEq _ _ (h.trans (finrank_fin_fun C).symm)⟩⟩

/-- `d_x = n(μ)` for `x ∈ O_μ`. -/
theorem dim_eq_nStat {S : SpringerData k n C} (hS : PointCounts S) {x : Unipotent k n}
    {μ : YoungDiagram} (hx : HasJordanType x μ) : S.dim x = nStat μ :=
  (dim_and_finrank hS hx).1

omit [IsAlgClosed C] in
lemma specht_irreducible {μ : YoungDiagram} (h : nOf μ = n) :
    IsIrreducibleRep (C := C) (G := Perm (Fin n)) (V := SpechtSubmodule (k := C) μ) (spechtRepAt (k := C) h) := by
  refine ⟨?_, fun U hU => spechtRepAt_stable h U hU⟩
  obtain ⟨t, _⟩ := exists_tableau h
  exact ⟨⟨polytabloid t, polytabloid_mem_specht t⟩, 0, fun hz =>
    QOU.BraidKnot.SpechtCrossKappa.polytabloid_ne_zero (K := C) μ t (congrArg Subtype.val hz)⟩

omit [IsAlgClosed C] [CharZero C] in
lemma irreducible_of_equiv {V W : Type} [AddCommGroup V] [Module C V] [AddCommGroup W]
    [Module C W] {ρ : Representation C (Perm (Fin n)) V} {σ : Representation C (Perm (Fin n)) W}
    (h : RepEquivalent ρ σ) (hσ : IsIrreducibleRep σ) : IsIrreducibleRep ρ := by
  obtain ⟨e, he⟩ := h
  haveI := hσ.1
  refine ⟨e.toEquiv.nontrivial, fun U hU => ?_⟩
  rcases hσ.2 (U.map e.toLinearMap) (by
    rintro g _ ⟨u, hu, rfl⟩
    exact ⟨ρ g u, hU g u hu, he g u⟩) with h | h
  · exact Or.inl ((Submodule.eq_bot_iff _).2 fun u hu => by
      have : e u ∈ U.map e.toLinearMap := ⟨u, hu, rfl⟩
      rw [h] at this
      exact e.map_eq_zero_iff.1 ((Submodule.mem_bot C).1 this))
  · refine Or.inr (eq_top_iff.2 fun v _ => ?_)
    obtain ⟨u, hu, huv⟩ : e v ∈ U.map e.toLinearMap := h ▸ Submodule.mem_top
    exact e.injective huv ▸ hu

omit [IsAlgClosed k] [IsAlgClosed C] in
/-- **Springer's theorem for `GL_n` from point counts**, for any non-zero representations `H_x`
and integers `d_x` with the two counts: every `H_x` is irreducible; `H_x ≅ H_y` exactly when `x`
and `y` are conjugate; every irreducible representation occurs; and for `x` of type `μ`,
`d_x = n(μ)` and `H_x ≅ S^μ`. -/
theorem springer_of_topCounts (S : TopData k n C) (hS : TopCounts S) :
    (∀ x, IsIrreducibleRep (S.top x)) ∧
    (∀ x y, RepEquivalent (S.top x) (S.top y) ↔ ∃ g, conjU g x = y) ∧
    (∀ (V : Type) [AddCommGroup V] [Module C V] [FiniteDimensional C V]
        (ρ : Representation C (Perm (Fin n)) V),
        IsIrreducibleRep ρ → ∃ x, RepEquivalent ρ (S.top x)) ∧
    (∀ (μ : YoungDiagram) (h : n = nOf μ) (x : Unipotent k n),
        HasJordanType x μ → S.dim x = nStat μ ∧ IsoToSpecht (S.top x) μ h) := by
  have hC : IsUnit (n.factorial : C) := isUnit_iff_ne_zero.2 (Nat.cast_ne_zero.2 n.factorial_ne_zero)
  have hr := springer_of_topCounts_ring hC S hS
  refine ⟨fun x => ?_, hr.2.1, ?_, hr.1⟩
  · obtain ⟨μ, hμ⟩ := exists_hasJordanType x
    obtain ⟨e, he⟩ := top_iso_specht hC hS hμ hμ.1
    exact irreducible_of_equiv (W := SpechtSubmodule (k := C) μ) (σ := spechtRepAt (k := C) hμ.1) ⟨e, he⟩
      (specht_irreducible hμ.1)
  · intro V _ _ _ ρ hρ
    haveI := hρ.1
    obtain ⟨v, hv⟩ := exists_ne (0 : V)
    obtain ⟨μ, h, θ, hθ, hθv⟩ := exists_specht_quotient ρ hv
    obtain ⟨x, hx⟩ := exists_unipotent (k := k) (h : μ.cells.card = n)
    obtain ⟨a, ha⟩ := top_iso_specht hC hS hx h
    have hker : LinearMap.ker θ = ⊥ := (hρ.2 _ fun g u hu => by
      rw [LinearMap.mem_ker] at hu ⊢; rw [hθ, hu, map_zero]).resolve_right fun ht =>
        hθv (LinearMap.congr_fun (LinearMap.ker_eq_top.1 ht) v)
    have hran : LinearMap.range θ = ⊤ := (spechtRepAt_stable (k := C) h _ (by
      rintro g _ ⟨u, rfl⟩; exact ⟨ρ g u, hθ g u⟩)).resolve_left fun hb =>
        hθv (LinearMap.congr_fun (LinearMap.range_eq_bot.1 hb) v)
    let e := LinearEquiv.ofBijective θ
      ⟨(injective_iff_map_eq_zero θ).2 fun u hu => (Submodule.eq_bot_iff _).1 hker u hu, LinearMap.range_eq_top.1 hran⟩
    refine ⟨x, e.trans a.symm, fun g u => ?_⟩
    rw [LinearEquiv.trans_apply, LinearEquiv.trans_apply, LinearEquiv.symm_apply_eq, ha,
      LinearEquiv.apply_symm_apply]
    exact hθ g u

/-- **Springer's theorem for `GL_n`** (Shoji, Theorem 2.1): all four clauses, for every
Springer data whose top cohomology has the size that point counting gives. -/
theorem springerThm21_of_pointCounts (S : SpringerData k n C) (hS : PointCounts S) :
    SpringerThm21 S :=
  have h := springer_of_topCounts S.topData hS
  ⟨h.1, h.2.1, h.2.2.1, fun μ e x hx => (h.2.2.2 μ e x hx).2⟩

end CoefficientField

end QOU.Springer
