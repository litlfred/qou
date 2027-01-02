import BraidKnotOctonion.WenzlPath.MarkovWeights
import BraidKnotOctonion.OcneanuRingTransfer
import Mathlib.Algebra.Polynomial.Laurent

/-!
# The weights of the Markov traces (Wenzl 1988, Lemma 3.4)

For `a`, `b` in a commutative ring, a unit `q` with all `1 - q^m`, `m ≠ 0`, units, and `Q = q²` let

`s_λ(a, b) = ∏_{(i,j) ∈ λ} (a Q^i - b Q^j) / (1 - Q^{h(i,j)})`

(`schurWeight`); this is Wenzl's (3.5), `a^n Q^{n(λ)} ∏ (1 - (b/a) Q^{j-i}) / (1 - Q^h)`. Then

`∑_{t' = r} (1 + Q) a_{d(t)} s_{λ(t)}(a, b) = (Q a - b) / (1 - Q) · s_{λ(r)}(a, b)` (`lemma_3_4`).

On the line `a - b = 1 - Q` this is the corner identity of the Ocneanu weights. Both sides are
homogeneous of the same degree in `(a, b)`, which gives the case `a - b = c (1 - Q)` with `c` a unit.
In the ring of Laurent polynomials the variable is a unit, and a polynomial that vanishes there is
zero, so `c` may be any element.
-/

set_option autoImplicit false

namespace QOU.WenzlPath

open Finset QOU.SchurWeyl QOU.SchurWeyl.TableauCells
open QOU.SchurWeyl.SeminormalRep QOU.SchurWeyl.HeckeSeparable QOU.SchurWeyl.HeckeSplit
open QOU.SchurWeyl.Seminormal QOU.SchurWeyl.GenericParameter QOU.SchurWeyl.OcneanuRingTransfer
open QOU.SchurWeyl.WenzlRingTransfer
open QOU.Mathlib

variable {n : ℕ} {R : Type*} [CommRing R]

/-! ## Extensions of a tableau and addable cells -/

theorem Restricts.isCorner (T : Tab (n + 1)) : IsCornerCell (partitionShape T.1) (top T) := by
  have hN := partitionShape_card_succ T.1
  have h := isCornerCell_cellOf_card T.2 (by omega)
  rwa [hN] at h

theorem Restricts.erase {T : Tab (n + 1)} {S : Tab n} (h : Restricts T S) :
    eraseCorner (partitionShape T.1) (top T) (Restricts.isCorner T) = partitionShape S.1 := by
  ext x
  simp only [YoungDiagram.mem_cells]
  rw [mem_eraseCorner, mem_shape_succ h]
  exact ⟨fun hx => hx.1.resolve_left hx.2, fun hx => ⟨Or.inr hx, fun e => top_not_mem h (e ▸ hx)⟩⟩

theorem Restricts.isAddable {T : Tab (n + 1)} {S : Tab n} (h : Restricts T S) :
    IsAddableCell (partitionShape S.1) (top T) := by
  have h1 := isAddableCell_eraseCorner _ (Restricts.isCorner T)
  rwa [h.erase] at h1

theorem Restricts.addCell_eq {T : Tab (n + 1)} {S : Tab n} (h : Restricts T S) :
    addCell (partitionShape S.1) (top T) h.isAddable = partitionShape T.1 := by
  ext x
  simp only [YoungDiagram.mem_cells]
  rw [mem_addCell, mem_shape_succ h]

/-- Every addable cell of the shape of `S` is the last cell of an extension of `S`. -/
theorem exists_extension (S : Tab n) {s : ℕ × ℕ} (hs : IsAddableCell (partitionShape S.1) s) :
    ∃ T : Tab (n + 1), Restricts T S ∧ top T = s := by
  have hN := partitionShape_card_succ S.1
  have hcard : (addCell (partitionShape S.1) s hs).cells.card = n + 1 + 1 := by
    rw [QOU.Mathlib.card_addCell, hN]
  obtain ⟨p, hp⟩ := exists_partitionShape_eq _ hcard
  have hc := isCornerCell_addCell s hs
  have key : ∀ (ν : YoungDiagram) (_ : ν = partitionShape S.1),
      ∃ V : StandardYoungTableau ν, ∀ k, cellOf V k = cellOf S.2 k := by
    rintro _ rfl; exact ⟨S.2, fun _ => rfl⟩
  obtain ⟨V, hV⟩ := key _ (eraseCorner_addCell s hs)
  have key' : ∀ (ν : YoungDiagram) (_ : partitionShape p = ν) (U : StandardYoungTableau ν),
      ∃ T : StandardYoungTableau (partitionShape p), ∀ k, cellOf T k = cellOf U k := by
    rintro _ rfl U; exact ⟨U, fun _ => rfl⟩
  obtain ⟨T, hT⟩ := key' _ hp (insertMax s hc V)
  refine ⟨⟨p, T⟩, fun k hk => ?_, ?_⟩
  · change cellOf T (k + 1) = _
    rw [hT, ← hV]
    refine cellOf_insertMax _ hc V ⟨by omega, ?_⟩
    rw [eraseCorner_addCell, hN]; omega
  · change cellOf T (n + 1 + 1) = s
    rw [hT]
    have h := cellOf_insertMax_top s hc V
    rwa [hcard] at h

/-- Sums over the extensions of `S` are sums over the addable cells of its shape. -/
theorem sum_restricts (S : Tab n) (F : YoungDiagram → ℕ × ℕ → R) :
    ∑ T : Tab (n + 1) with Restricts T S, F (partitionShape T.1) (top T)
      = ∑ s : {s : ℕ × ℕ // IsAddableCell (partitionShape S.1) s},
          F (addCell (partitionShape S.1) s.1 s.2) s.1 := by
  refine sum_bij (fun T hT => ⟨top T, (mem_filter.1 hT).2.isAddable⟩) (fun _ _ => mem_univ _)
    ?_ ?_ ?_
  · intro T hT U hU h
    by_contra hne
    have h1 := ((mem_filter.1 hT).2.content_ne (mem_filter.1 hU).2 hne).1
    have h2 : T.content (n + 1) = U.content (n + 1) := by
      rw [Tab.content, Tab.content]; exact congrArg cellContent (Subtype.ext_iff.1 h)
    rw [h2, sub_self] at h1
    exact absurd h1 (by decide)
  · intro s _
    obtain ⟨T, hT, h⟩ := exists_extension S s.2
    exact ⟨T, mem_filter.2 ⟨mem_univ _, hT⟩, Subtype.ext h⟩
  · intro T hT
    rw [(mem_filter.1 hT).2.addCell_eq]

/-! ## The weights -/

/-- Wenzl's (3.5): `s_λ(a, b) = ∏_{(i,j) ∈ λ} (a q^{2i} - b q^{2j}) / (1 - q^{2 h(i,j)})`. -/
noncomputable def schurWeight (q a b : R) (μ : YoungDiagram) : R :=
  (∏ c ∈ μ.cells, (a * (q ^ 2) ^ c.1 - b * (q ^ 2) ^ c.2))
    * Ring.inverse (∏ c ∈ μ.cells, (1 - (q ^ 2) ^ hookLength μ c))

theorem schurWeight_smul (q a b c : R) (μ : YoungDiagram) :
    schurWeight q (c * a) (c * b) μ = c ^ μ.cells.card * schurWeight q a b μ := by
  rw [schurWeight, schurWeight, ← mul_assoc, ← prod_const, ← prod_mul_distrib]
  congr 1
  exact prod_congr rfl fun x _ => by ring

theorem isUnit_hooks {q : R} (hg : GenericUnits q) (μ : YoungDiagram) :
    IsUnit (∏ c ∈ μ.cells, (1 - (q ^ 2) ^ hookLength μ c)) := by
  refine IsUnit.prod_iff.mpr fun c hc => ?_
  have hh : 0 < hookLength μ c := by
    rw [show c = (c.1, c.2) from rfl, hookLength_eq_hook hc]
    exact QOU.QBeta.WenzlWeight.one_le_hook hc
  rw [← pow_mul]
  exact isUnit_one_sub_pow hg (by omega)

theorem map_schurWeight {A : Type*} [CommRing A] (f : R →+* A) {q : R} (hg : GenericUnits q)
    (a b : R) (μ : YoungDiagram) :
    f (schurWeight q a b μ) = schurWeight (f q) (f a) (f b) μ := by
  unfold schurWeight
  rw [map_mul, map_inverse_of_isUnit f (isUnit_hooks hg μ), map_prod, map_prod]
  simp only [map_sub, map_mul, map_pow, map_one]

/-- On the line `a - b = 1 - q²` these are the Ocneanu weights. -/
theorem schurWeight_eq_ocneanuWeight (q z : R) (μ : YoungDiagram) :
    schurWeight q (1 - q ^ 2 + q * z) (q * z) μ = ocneanuWeight q z μ := by
  have h1 : ∏ c ∈ μ.cells, ((1 - q ^ 2 + q * z) * (q ^ 2) ^ c.1 - q * z * (q ^ 2) ^ c.2)
      = (∏ _c ∈ μ.cells, (-1 : R)) *
        ∏ c ∈ μ.cells, (q ^ (2 * c.1) * (q ^ 2 - 1 - q * z) + q ^ (2 * c.2 + 1) * z) := by
    rw [← prod_mul_distrib]
    exact prod_congr rfl fun c _ => by ring
  have h2 : ∏ c ∈ μ.cells, (1 - (q ^ 2) ^ hookLength μ c)
      = (∏ _c ∈ μ.cells, (-1 : R)) * ∏ c ∈ μ.cells, (q ^ (2 * hookLength μ c) - 1) := by
    rw [← prod_mul_distrib]
    exact prod_congr rfl fun c _ => by ring
  have h3 : (∏ _c ∈ μ.cells, (-1 : R)) * ∏ _c ∈ μ.cells, (-1 : R) = 1 := by
    rw [← prod_mul_distrib]
    exact prod_eq_one fun _ _ => by ring
  have h4 : IsUnit (∏ _c ∈ μ.cells, (-1 : R)) := IsUnit.of_mul_eq_one (a := _) _ h3
  have h5 : Ring.inverse (∏ _c ∈ μ.cells, (-1 : R)) = ∏ _c ∈ μ.cells, (-1 : R) := by
    have h6 := Ring.inverse_mul_cancel _ h4
    calc Ring.inverse (∏ _c ∈ μ.cells, (-1 : R))
        = Ring.inverse (∏ _c ∈ μ.cells, (-1 : R)) *
            ((∏ _c ∈ μ.cells, (-1 : R)) * ∏ _c ∈ μ.cells, (-1 : R)) := by rw [h3, mul_one]
      _ = _ := by rw [← mul_assoc, h6, one_mul]
  rw [schurWeight, ocneanuWeight, h1, h2, Ring.mul_inverse_rev' (Commute.all _ _), h5]
  linear_combination (∏ c ∈ μ.cells, (q ^ (2 * c.1) * (q ^ 2 - 1 - q * z) + q ^ (2 * c.2 + 1) * z))
    * Ring.inverse (∏ c ∈ μ.cells, (q ^ (2 * hookLength μ c) - 1)) * h3

/-! ## Lemma 3.4 -/

section

variable {q qi : R} (hqi : q * qi = 1) (hg : GenericUnits q)

include hqi hg

omit hqi in
theorem regular_of_genericUnits (N : ℕ) : Regular q N := fun m h1 _ => by
  have h := geom_sum_mul (q ^ 2) m
  have hu : IsUnit ((q ^ 2) ^ m - 1) := by
    rw [← neg_sub, ← pow_mul]
    exact (isUnit_one_sub_pow hg (by omega)).neg
  rw [← h] at hu
  simp only [pow_mul]
  exact isUnit_of_mul_isUnit_left hu

/-- `(1 + q²) a_{-d} = q² - q a(d)`: the coefficient of the projection from that of the generator. -/
theorem coeff_eq_param (hN2 : IsUnit (1 + q ^ 2)) {d : ℤ} (hd : d ≠ 0) (hu : IsUnit (num q qi (-d))) :
    (1 + q ^ 2) * coeff q qi (-d) = q ^ 2 - q * seminormalParam q d := by
  let v : Rˣ := ⟨q, qi, hqi, (mul_comm qi q).trans hqi⟩
  have h1 := coeff_spec v hN2 (d := -d) hu
  have hw : IsUnit (1 - rzpow q (-2 * d)) := hg _ (by omega)
  have h2 := Ring.inverse_mul_cancel _ hw
  have hr : ∀ m : ℤ, rzpow q m = ((v ^ m : Rˣ) : R) := fun m => by
    have h := rzpow_eq_units v.isUnit m
    rwa [IsUnit.unit_of_val_units] at h
  have hi : Ring.inverse q = qi := Ring.inverse_unit v
  have h3 : ((v ^ (2 * -d) : Rˣ) : R) = rzpow q (-2 * d) := by rw [hr]; congr 2; ring
  have h4 : ((v ^ (2 * (-d + 1)) : Rˣ) : R) = rzpow q (-2 * d) * q ^ 2 := by
    rw [hr, show 2 * (-d + 1) = -2 * d + ((2 : ℕ) : ℤ) by push_cast; ring, zpow_add, zpow_natCast,
      Units.val_mul, Units.val_pow_eq_pow_val]
  rw [h3, h4] at h1
  change (1 + q ^ 2) * (1 - rzpow q (-2 * d)) * coeff q qi (-d) = _ at h1
  rw [seminormalParam, hi]
  apply hw.mul_left_cancel
  linear_combination h1 + (q ^ 2 - 1) * h2 - Ring.inverse (1 - rzpow q (-2 * d))
    * (1 - rzpow q (-2 * d)) * hqi

/-- The case `a - b = 1 - q²`. -/
theorem lemma_3_4_line (z : R) (S : Tab n) :
    ∑ T : Tab (n + 1) with Restricts T S, (1 + q ^ 2) * coeff q qi (dist T n)
        * ocneanuWeight q z (partitionShape T.1)
      = (q ^ 2 - q * z) * ocneanuWeight q z (partitionShape S.1) := by
  have hq := IsUnit.of_mul_eq_one (a := q) qi hqi
  have hN := regular_of_genericUnits hg (n + 2)
  have hN' := partitionShape_card_succ S.1
  have hc : IsCornerCell (partitionShape S.1) (top S) := by
    have h := isCornerCell_cellOf_card S.2 (by omega)
    rwa [hN'] at h
  have h1 := ocneanuWeight_markov_corner_ring q hq hg z (partitionShape S.1) hc
  have h2 := sum_addable_ocneanuWeight_ring q hq hg z (partitionShape S.1)
  rw [← sum_restricts S fun ν s => ocneanuWeight q z ν * seminormalParam q (axialDistance (top S) s)]
    at h1
  have h2' : ∑ s : {s : ℕ × ℕ // IsAddableCell (partitionShape S.1) s},
      ocneanuWeight q z (addCell (partitionShape S.1) s.1 s.2)
        = ocneanuWeight q z (partitionShape S.1) :=
    (sum_congr rfl fun s _ => by rw [addCellOrSelf_of s.2]).trans h2
  rw [← sum_restricts S fun ν _ => ocneanuWeight q z ν] at h2'
  rw [sub_mul, mul_assoc q z, ← h1, ← h2', mul_sum, mul_sum, ← sum_sub_distrib]
  refine sum_congr rfl fun T hT => ?_
  have hT := (mem_filter.1 hT).2
  have hd : dist T n = -axialDistance (top S) (top T) := by
    rw [dist, hT.content le_rfl, axialDistance, Tab.content, Tab.content, neg_sub]
    rfl
  have h0 := dist_ne_zero T (k := n) le_rfl
  have hu := isUnit_num_dist hqi hN T (k := n) le_rfl
  rw [hd] at h0 hu ⊢
  rw [coeff_eq_param hqi hg (isUnit_two hN) (by omega) hu]
  ring

/-- The case `a = b + c (1 - q²)` with `c` a unit. -/
theorem lemma_3_4_unit (b : R) (c : Rˣ) (S : Tab n) :
    ∑ T : Tab (n + 1) with Restricts T S, (1 + q ^ 2) * coeff q qi (dist T n)
        * schurWeight q (b + c * (1 - q ^ 2)) b (partitionShape T.1)
      = (q ^ 2 * c - b) * schurWeight q (b + c * (1 - q ^ 2)) b (partitionShape S.1) := by
  set z : R := qi * (↑c⁻¹ * b)
  have hz : q * z = ↑c⁻¹ * b := by rw [← mul_assoc, hqi, one_mul]
  have e1 : b + c * (1 - q ^ 2) = c * (1 - q ^ 2 + q * z) := by
    rw [hz]; linear_combination -b * c.mul_inv
  have e2 : b = c * (q * z) := by
    rw [hz]; linear_combination -b * c.mul_inv
  have h := lemma_3_4_line hqi hg z S
  have key : ∀ μ, schurWeight q (b + c * (1 - q ^ 2)) b μ
      = (c : R) ^ μ.cells.card * ocneanuWeight q z μ := fun μ => by
    rw [e1]
    conv_lhs => rw [show b = c * (q * z) from e2]
    rw [schurWeight_smul, schurWeight_eq_ocneanuWeight]
  have hS := partitionShape_card_succ S.1
  calc _ = ∑ T : Tab (n + 1) with Restricts T S, (c : R) ^ (n + 2) * ((1 + q ^ 2) *
        coeff q qi (dist T n) * ocneanuWeight q z (partitionShape T.1)) :=
        sum_congr rfl fun T _ => by
          rw [key, partitionShape_card_succ T.1]; ring
    _ = _ := by
        rw [← mul_sum, h, key, hS]
        linear_combination (c : R) ^ (n + 1) * ocneanuWeight q z (partitionShape S.1) * e2

theorem map_coeff {A : Type*} [CommRing A] (f : R →+* A) (T : Tab (n + 1)) :
    f (coeff q qi (dist T n)) = coeff (f q) (f qi) (dist T n) := by
  have hN := regular_of_genericUnits hg (n + 2)
  have hu := isUnit_num_dist hqi hN T (k := n) le_rfl
  rw [coeff, coeff, map_mul, map_mul, map_inverse_of_isUnit f (isUnit_two hN),
    map_inverse_of_isUnit f hu, map_num, map_num]
  simp only [map_add, map_one, map_pow]

open Polynomial in
/-- **Wenzl 1988, Lemma 3.4, over a commutative ring** in which `q` and the `1 - q^m`, `m ≠ 0`, are
units: for all `a`, `b` and every standard tableau `r`,
`∑_{t' = r} (1 + q²) a_{d(t)} s_{λ(t)}(a, b) = (q² a - b) / (1 - q²) · s_{λ(r)}(a, b)`.

Cited result: wenzl1988#lemma:3.4 -/
theorem lemma_3_4 (a b : R) (S : Tab n) :
    ∑ T : Tab (n + 1) with Restricts T S, (1 + q ^ 2) * coeff q qi (dist T n)
        * schurWeight q a b (partitionShape T.1)
      = (q ^ 2 * a - b) * Ring.inverse (1 - q ^ 2) * schurWeight q a b (partitionShape S.1) := by
  have hq := IsUnit.of_mul_eq_one (a := q) qi hqi
  let P : R[X] := ∑ T : Tab (n + 1) with Restricts T S, (1 + C q ^ 2) * coeff (C q) (C qi) (dist T n)
        * schurWeight (C q) (C b + X * (1 - C q ^ 2)) (C b) (partitionShape T.1)
      - (C q ^ 2 * X - C b) * schurWeight (C q) (C b + X * (1 - C q ^ 2)) (C b) (partitionShape S.1)
  have hCi : (C q : R[X]) * C qi = 1 := by rw [← C_mul, hqi, C_1]
  have hCg : GenericUnits (C q : R[X]) := genericUnits_C hq hg
  have hP : P = 0 := by
    apply Polynomial.toLaurent_injective
    let f : R[X] →+* LaurentPolynomial R := Polynomial.toLaurent
    have hLi : f (C q) * f (C qi) = 1 := by rw [← map_mul, hCi, map_one]
    have hLg : GenericUnits (f (C q)) := genericUnits_map f (hq.map C) hCg
    have hT : IsUnit (f X) := by
      change IsUnit (Polynomial.toLaurent X)
      rw [Polynomial.toLaurent_X]
      exact LaurentPolynomial.isUnit_T 1
    obtain ⟨c, hc⟩ := hT
    have h := lemma_3_4_unit hLi hLg (f (C b)) c S
    change f P = Polynomial.toLaurent 0
    rw [map_zero]
    simp only [P, map_sub, map_sum, map_mul, map_schurWeight f hCg, map_coeff hCi hCg f, map_add,
      map_one, map_pow]
    rw [← hc, h, sub_self]
  set c := (a - b) * Ring.inverse (1 - q ^ 2)
  have hu : IsUnit (1 - q ^ 2) := isUnit_one_sub_pow hg two_pos
  have hi := Ring.inverse_mul_cancel _ hu
  have hc : c * (1 - q ^ 2) = a - b := by rw [mul_assoc, hi, mul_one]
  have h := congrArg (evalRingHom c) hP
  have hr : ∀ x : R, evalRingHom c (C x) = x := fun x => eval_C
  have hX : evalRingHom c X = c := eval_X
  simp only [P, map_sub, map_sum, map_mul, map_schurWeight _ hCg, map_coeff hCi hCg, map_add,
    map_one, map_pow, hr, hX, map_zero] at h
  rw [hc, add_sub_cancel, sub_eq_zero] at h
  rw [h]
  congr 1
  linear_combination b * hi

/-- **The special case of Lemma 3.4**: `∑_{t' = r} a_{d(t)} s_{λ(t)}(η, q) = η s_{λ(r)}(η, q)` for
`s_λ(η, q) = s_λ(1 - η (1 + q²), q² - η (1 + q²))`, Wenzl's (3.6). -/
theorem lemma_3_4_special (η : R) (S : Tab n) :
    ∑ T : Tab (n + 1) with Restricts T S, coeff q qi (dist T n)
        * schurWeight q (1 - η * (1 + q ^ 2)) (q ^ 2 - η * (1 + q ^ 2)) (partitionShape T.1)
      = η * schurWeight q (1 - η * (1 + q ^ 2)) (q ^ 2 - η * (1 + q ^ 2)) (partitionShape S.1) := by
  have h2 := isUnit_two (regular_of_genericUnits hg (n + 2))
  have hu : IsUnit (1 - q ^ 2) := isUnit_one_sub_pow hg two_pos
  apply h2.mul_left_cancel
  have h := lemma_3_4 hqi hg (1 - η * (1 + q ^ 2)) (q ^ 2 - η * (1 + q ^ 2)) S
  simp only [mul_assoc] at h ⊢
  rw [mul_sum, h]
  linear_combination η * (1 + q ^ 2) * schurWeight q (1 - η * (1 + q ^ 2)) (q ^ 2 - η * (1 + q ^ 2))
    (partitionShape S.1) * Ring.inverse_mul_cancel _ hu

/-- Branching on the line `a - b = 1 - q²`: `∑_{t' = r} s_{λ(t)} = s_{λ(r)}`. -/
theorem sum_restricts_schurWeight (η : R) (S : Tab n) :
    ∑ T : Tab (n + 1) with Restricts T S,
        schurWeight q (1 - η * (1 + q ^ 2)) (q ^ 2 - η * (1 + q ^ 2)) (partitionShape T.1)
      = schurWeight q (1 - η * (1 + q ^ 2)) (q ^ 2 - η * (1 + q ^ 2)) (partitionShape S.1) := by
  have key : ∀ μ, schurWeight q (1 - η * (1 + q ^ 2)) (q ^ 2 - η * (1 + q ^ 2)) μ
      = ocneanuWeight q (qi * (q ^ 2 - η * (1 + q ^ 2))) μ := fun μ => by
    rw [← schurWeight_eq_ocneanuWeight]
    congr 1 <;> linear_combination -(q ^ 2 - η * (1 + q ^ 2)) * hqi
  simp only [key]
  rw [sum_restricts S fun ν _ => ocneanuWeight q (qi * (q ^ 2 - η * (1 + q ^ 2))) ν]
  exact (sum_congr rfl fun s _ => by rw [addCellOrSelf_of s.2]).trans
    (sum_addable_ocneanuWeight_ring q (IsUnit.of_mul_eq_one (a := q) qi hqi) hg _ _)

end

end QOU.WenzlPath
