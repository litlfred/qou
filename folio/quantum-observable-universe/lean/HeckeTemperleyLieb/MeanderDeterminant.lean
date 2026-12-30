import HeckeTemperleyLieb.MeanderRecursion
import Mathlib.RingTheory.Polynomial.Chebyshev
import Mathlib.RingTheory.Localization.FractionRing

/-!
# The meander determinant

The planar `2n`-strand states are the noncrossing matchings of `2n` points, here `RTL.TLDiagram 0 (2 n)`. Two of them, one reflected
and laid on the other, close up to a number of loops. `meander_det`: over every commutative ring and for every loop value `δ`, the
determinant of the kernel `δ ^ loops` satisfies

`det · ∏_{i < n} S_i(δ) ^ a_i = ∏_{i < n} S_{i+1}(δ) ^ a_i`,

where `S_i` is the Chebyshev polynomial of the second kind with `S_0 = 1`, `S_1 = X`, and `a_i = C(2n, n-i-1) - C(2n, n-i-2)` is the
number of noncrossing diagrams with `2n` ends of which `2i + 2` pass. In `ℤ[X]` the factor on the left is monic, so this determines the
determinant.

* Ref: [difrancesco-golinelli-guitter1997] P. Di Francesco, O. Golinelli, E. Guitter, Meanders and the Temperley–Lieb algebra,
  Commun. Math. Phys. 186 (1997) 1–59.
-/

set_option autoImplicit false

universe u

namespace QOU.HeckeTemperleyLieb.Meander

open CategoryTheory RTL QOU.HeckeTemperleyLieb.TLRect Polynomial
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open MathlibExt.QuantumSL2 (Arc)

/-- A state of `N` points, read upwards, is the diagram of one `D`. -/
noncomputable def stateEquiv (N : ℕ) : Arc N 0 ≃ TLDiagram 0 N :=
  Equiv.ofBijective arcD ⟨arcD_injective, fun d => exists_arcD d fun _ h => absurd h (Nat.not_lt_zero _)⟩

/-- The reflection of a state: the word is read backwards with opening and closing exchanged. -/
def reflect {N : ℕ} (d : TLDiagram 0 N) : TLDiagram N 0 :=
  ⟨(d.w.map not).reverse, by rw [List.length_reverse, List.length_map, d.len]; omega, by
    obtain ⟨D, hD⟩ := (stateEquiv N).surjective d
    rw [← hD]
    exact (congrArg balanced (arcC_w D)).symm.trans (arcC D).bal⟩

/-- The number of loops of `d` laid on the reflection of `e`. -/
def loops {N : ℕ} (d e : TLDiagram 0 N) : ℕ := (compRaw 0 N 0 d.w (reflect e).w).2

/-- The endomorphism with the kernel `δ ^ loops`: the meander matrix. -/
def meanderOp {R : Type*} [CommRing R] (δ : R) (N : ℕ) : (TLDiagram 0 N → R) →ₗ[R] (TLDiagram 0 N → R) :=
  rowOp fun d e => δ ^ loops d e

theorem meanderOp_apply {R : Type*} [CommRing R] (δ : R) (N : ℕ) (v : TLDiagram 0 N → R) (d : TLDiagram 0 N) :
    meanderOp δ N v d = ∑ e, δ ^ loops d e * v e := rowOp_apply _ _ _

theorem toMatrix_rowOp {S ι : Type*} [CommRing S] [Fintype ι] [DecidableEq ι] (y : ι → ι → S) (i j : ι) :
    LinearMap.toMatrix' (rowOp y) i j = y i j := by
  rw [LinearMap.toMatrix'_apply, rowOp_apply]
  rw [Fintype.sum_eq_single j fun k hk => by rw [Pi.single_eq_of_ne hk, mul_zero], Pi.single_eq_same, mul_one]

/-- The determinant commutes with a change of the ring. -/
theorem det_rowOp_map {R L ι : Type*} [CommRing R] [CommRing L] [Fintype ι] (φ : R →+* L) (x : ι → ι → R) :
    LinearMap.det (rowOp fun i j => φ (x i j)) = φ (LinearMap.det (rowOp x)) := by
  letI : DecidableEq ι := fun a b => decidable_of_iff _ (Fintype.equivFin ι).apply_eq_iff_eq
  rw [← LinearMap.det_toMatrix', ← LinearMap.det_toMatrix', RingHom.map_det]
  congr 1
  ext i j
  rw [toMatrix_rowOp, RingHom.mapMatrix_apply]
  exact (congrArg φ (toMatrix_rowOp x i j)).symm

theorem qint_map {R L : Type*} [CommRing R] [CommRing L] (φ : R →+* L) (δ : R) : ∀ k, φ (qint δ k) = qint (φ δ) k
  | 0 => map_zero φ
  | 1 => map_one φ
  | k + 2 => by rw [qint, qint, map_sub, map_mul, qint_map φ δ (k + 1), qint_map φ δ k]

/-- `[k + 1]` is the value of the Chebyshev polynomial `S_k`. -/
theorem qint_eq_S {R : Type*} [CommRing R] (δ : R) : ∀ k : ℕ, qint δ (k + 1) = (Chebyshev.S R k).eval δ
  | 0 => by simp [qint]
  | 1 => by simp [qint]
  | k + 2 => by
    rw [show ((k + 2 : ℕ) : ℤ) = (k : ℤ) + 2 by push_cast; ring, Chebyshev.S_add_two, eval_sub, eval_mul, eval_X, qint, qint_eq_S δ (k + 1),
      qint_eq_S δ k]
    push_cast; rfl

theorem gram_state {K : Type u} [CommRing K] {δ : K} (hg : ∀ k, IsUnit (qint δ (k + 1))) {N : ℕ} (D E : Arc N 0) :
    gram hg D E = δ ^ loops (arcD D) (arcD E) := by
  refine sc_eq hg ?_
  obtain ⟨e, L, he, -⟩ := RTL.Assoc.comp_planar (arcD D) (arcC E)
  have hL : L = loops (arcD D) (arcD E) := (RTL.Assoc.comp_snd he).trans (by
    rw [loops, show (reflect (arcD E)).w = (arcC E).w from (arcC_w E).symm])
  have hu : e = TLDiagram.id 0 := TLDiagram.ext' (List.eq_nil_of_length_eq_zero e.len)
  rw [dg_comp he, hL, hu, ← id_eq_dg, Linear.smul_comp, Linear.comp_smul, Category.id_comp, p_idem hg]

/-- The exponent `a_i` is a difference of two binomial coefficients. -/
theorem card_arc (n i : ℕ) (h : i < n) : Fintype.card (Arc (2 * n) (2 * i + 2)) + (if i + 1 < n then (2 * n).choose (n - i - 2) else 0) =
    (2 * n).choose (n - i - 1) := by
  split_ifs with h'
  · have := Arc.card_add_choose (2 * n) (2 * i + 2) (n - i - 2) (by omega)
    rwa [show n - i - 2 + 1 = n - i - 1 by omega] at this
  · obtain rfl : n = i + 1 := by omega
    rw [show 2 * (i + 1) = 2 * i + 2 by ring, Arc.card_self]
    simp

/-- The kernel of the states is the kernel of the diagrams. -/
theorem det_meander_eq {K : Type u} [CommRing K] {δ : K} (hg : ∀ k, IsUnit (qint δ (k + 1))) (N : ℕ) :
    LinearMap.det (meanderOp δ N) = LinearMap.det (gramOp hg N 0) := by
  rw [meanderOp, ← det_rowOp_equiv (stateEquiv N), gramOp]
  exact congrArg (fun x : Arc N 0 → Arc N 0 → K => LinearMap.det (rowOp x)) (funext fun D => funext fun E => (gram_state hg D E).symm)

/-- The formula where every `[k + 1]` is a unit. -/
theorem det_generic {K : Type u} [CommRing K] {δ : K} (hg : ∀ k, IsUnit (qint δ (k + 1))) (n : ℕ) :
    LinearMap.det (meanderOp δ (2 * n)) * ∏ i ∈ Finset.range n, qint δ (i + 1) ^ Fintype.card (Arc (2 * n) (2 * i + 2)) =
      ∏ i ∈ Finset.range n, qint δ (i + 2) ^ Fintype.card (Arc (2 * n) (2 * i + 2)) := by
  have hs : ∏ i ∈ Finset.range (2 * n), rr δ (0 + i + 1) i ^ Fintype.card (Arc (2 * n) (0 + 2 * i + 2)) =
      ∏ i ∈ Finset.range n, rr δ (i + 1) i ^ Fintype.card (Arc (2 * n) (2 * i + 2)) := by
    simp only [Nat.zero_add]
    refine (Finset.prod_subset (Finset.range_mono (by omega)) fun i _ hi => ?_).symm
    rw [Finset.mem_range, not_lt] at hi
    rw [card_eq_zero_of_lt (by omega), pow_zero]
  rw [det_meander_eq hg, gram_det hg (2 * n) (2 * n) le_rfl 0, hs, ← Finset.prod_mul_distrib]
  refine Finset.prod_congr rfl fun i _ => ?_
  rw [← mul_pow, rr, mul_assoc, Ring.inverse_mul_cancel _ (hg i), mul_one]

theorem qint_X_ne_zero (k : ℕ) : qint (X : ℤ[X]) (k + 1) ≠ 0 := fun h => by
  have := congrArg (eval₂RingHom (Int.castRingHom ℚ) (5 / 2 : ℚ)) h
  rw [qint_map, map_zero, coe_eval₂RingHom, eval₂_X] at this
  exact (KaroubiTLDecomp.hg52 k).ne_zero this

/-- The formula for the variable of `ℤ[X]`. -/
theorem det_universal (n : ℕ) :
    LinearMap.det (meanderOp (X : ℤ[X]) (2 * n)) * ∏ i ∈ Finset.range n, qint (X : ℤ[X]) (i + 1) ^ Fintype.card (Arc (2 * n) (2 * i + 2)) =
      ∏ i ∈ Finset.range n, qint (X : ℤ[X]) (i + 2) ^ Fintype.card (Arc (2 * n) (2 * i + 2)) := by
  let φ := algebraMap ℤ[X] (FractionRing ℤ[X])
  have hφ : Function.Injective φ := IsFractionRing.injective _ _
  have hg : ∀ k, IsUnit (qint (φ X) (k + 1)) := fun k => by
    rw [← qint_map]
    exact ((map_ne_zero_iff φ hφ).2 (qint_X_ne_zero k)).isUnit
  refine hφ ?_
  have h := det_generic hg n
  rw [map_mul, map_prod, map_prod, meanderOp, ← det_rowOp_map]
  simp only [map_pow, qint_map]
  exact h

/-- **The meander determinant.** -/
theorem meander_det {R : Type u} [CommRing R] (δ : R) (n : ℕ) :
    LinearMap.det (meanderOp δ (2 * n)) * ∏ i ∈ Finset.range n, (Chebyshev.S R i).eval δ ^ Fintype.card (Arc (2 * n) (2 * i + 2)) =
      ∏ i ∈ Finset.range n, (Chebyshev.S R (i + 1 : ℕ)).eval δ ^ Fintype.card (Arc (2 * n) (2 * i + 2)) := by
  have h := congrArg (aeval δ).toRingHom (det_universal n)
  rw [map_mul, map_prod, map_prod, meanderOp, ← det_rowOp_map] at h
  simp only [map_pow, qint_map, AlgHom.toRingHom_eq_coe, RingHom.coe_coe, aeval_X] at h
  simp only [← qint_eq_S]
  exact h

end QOU.HeckeTemperleyLieb.Meander
