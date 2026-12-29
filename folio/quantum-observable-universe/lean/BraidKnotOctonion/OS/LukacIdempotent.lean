import BraidKnotOctonion.AnnulusMeridianMurphy
import BraidKnotOctonion.OS.HadjiMorton
import HeckeTemperleyLieb.AistonMorton.InverseMurphySum
import HeckeTemperleyLieb.HeckeCarrierEquiv
import MathlibExt.MixedJacobiTrudiValue

/-!
# The closed idempotent of a Young diagram is an eigenvector of the meridian map

`e_λ` is the quasi-idempotent of Aiston and Morton in the Hecke algebra on `|λ|` strands, and `Q_λ`
is the closure in the annulus of a multiple of `e_λ`. The map `Γ` puts one loop around a diagram.

* `lukac_idempotent_meridian`: `Γ(Q_λ) = c_λ Q_λ`, with Lukac's scalar `c_λ`.

*Why it holds.* A loop around the closure of `x` is the closure of `x` times `δ - (s - s⁻¹) v ∑_k
L_k⁻¹` (`meridian_clos`, `ptrR_loopInv`). The sum of the inverse Murphy elements acts on `e_λ` by `∑
s^{-2 c}` over the contents `c` of the cells (`invMurphySum_mul_eLam`). In each row this is a
geometric sum, and `s - s⁻¹` cancels its denominator.

-- Ref: [lukac-2001] §4
-/

set_option autoImplicit false

namespace QOU.OrientedSkein.OS

open CategoryTheory MonoidalCategory Finset _root_.MathlibExt _root_.MathlibExt.HTr
  _root_.MathlibExt.Meridian _root_.MathlibExt.MeridianDeterminant QOU.SchurWeyl
  QOU.OrientedSkein.AnnulusRow QOU.OrientedSkein.Morton QOU.BraidKnot QOU.BraidKnot.AistonMorton

universe r

section Action

variable {R : Type*} [CommRing R] {C : Type*} [Category C] [Preadditive C] [Linear R C]
  [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear R C] [BraidedCategory C]
  (s : Rˣ) {E : C}

/-- The Hecke algebra on `n + 1` strands maps to the braids with parallel strands: `s⁻¹ T_i` goes to
the positive crossing of the strands `i` and `i + 1`. -/
noncomputable def braidAction (h : Skein (s : R) ((s⁻¹ : Rˣ) : R) E) (n : ℕ) :
    QOU.Hecke.IwahoriHecke R (qs s) n →ₐ[R] End (tpow E (n + 1)) :=
  (h.crossing.heckeAction n).comp
    (carrierEquiv R (s : R) ((s⁻¹ : Rˣ) : R) (qs s) ((s⁻¹ : Rˣ) : R) (s : R) n
      (by rw [qs_eq]; linear_combination (s : R) * s.mul_inv)
      (by rw [qs_eq]; linear_combination ((s : R) * ((s⁻¹ : Rˣ) : R)) * s.mul_inv)
      s.mul_inv).symm.toAlgHom

theorem braidAction_br (h : Skein (s : R) ((s⁻¹ : Rˣ) : R) E) (n : ℕ) (i : Fin n) :
    braidAction s h n (br s n i) = h.pos n i := by
  have e : (carrierEquiv R (s : R) ((s⁻¹ : Rˣ) : R) (qs s) ((s⁻¹ : Rˣ) : R) (s : R) n
      (by rw [qs_eq]; linear_combination (s : R) * s.mul_inv)
      (by rw [qs_eq]; linear_combination ((s : R) * ((s⁻¹ : Rˣ) : R)) * s.mul_inv)
      s.mul_inv).symm (br s n i) = Hecke.σ R (s : R) ((s⁻¹ : Rˣ) : R) n i := by
    rw [AlgEquiv.symm_apply_eq, br, gen_of_lt R _ i.isLt]
    simp [carrierEquiv, toIwahori, Hecke.lift_σ]
  exact (congrArg (h.crossing.heckeAction n) e).trans (h.crossing.heckeAction_σ n i)

theorem braidAction_nb (h : Skein (s : R) ((s⁻¹ : Rˣ) : R) E) {n i : ℕ} (hi : i < n) :
    braidAction s h n (nb s n i) = h.neg n i := by
  rw [nb, map_sub, zH, AlgHom.commutes, h.neg_of_lt hi, ← braidAction_br s h n ⟨i, hi⟩,
    Algebra.algebraMap_eq_smul_one]

theorem braidAction_murphy (h : Skein (s : R) ((s⁻¹ : Rˣ) : R) E) {n : ℕ} (k : ℕ) (hk : k ≤ n) :
    braidAction s h n (BraidMonoidTwist.murphy (nb s n) k) =
      BraidMonoidTwist.murphy (h.neg n) k := by
  induction k with
  | zero => exact map_one (braidAction s h n)
  | succ k ih =>
    rw [BraidMonoidTwist.murphy, BraidMonoidTwist.murphy, map_mul, map_mul, ih (by omega),
      braidAction_nb s h (by omega)]

end Action

/-- The geometric sums over the contents of the rows. -/
theorem sum_content_inv {R : Type*} [CommRing R] (s : Rˣ) (lam : YoungDiagram) :
    ((s : R) - ((s⁻¹ : Rˣ) : R)) * ∑ c ∈ lam.cells, ((s ^ (-2 * ((c.2 : ℤ) - c.1)) : Rˣ) : R) =
      -(((s⁻¹ : Rˣ) : R) * ∑ k ∈ range (lam.colLen 0),
        (((s ^ (2 * (((k + 1 : ℕ) : ℤ) - lam.rowLen k)) : Rˣ) : R) - (s : R) ^ (2 * (k + 1)))) := by
  have h0 : ∀ i, lam.colLen 0 ≤ i → lam.rowLen i = 0 := fun i hi => by
    by_contra h
    have h1 : (i, 0) ∈ lam := YoungDiagram.mem_iff_lt_rowLen.2 (Nat.pos_of_ne_zero h)
    exact absurd (YoungDiagram.mem_iff_lt_colLen.1 h1) (not_lt.2 hi)
  rw [sum_cells lam _ h0 (fun i j => ((s ^ (-2 * ((j : ℤ) - i)) : Rˣ) : R)), mul_sum, mul_sum,
    ← sum_neg_distrib]
  refine sum_congr rfl fun i _ => ?_
  generalize lam.rowLen i = L
  induction L with
  | zero =>
    have e : ((s ^ (2 * (((i + 1 : ℕ) : ℤ) - ((0 : ℕ) : ℤ))) : Rˣ) : R) =
        (s : R) ^ (2 * (i + 1)) := by
      rw [← Units.val_pow_eq_pow_val, ← zpow_natCast]
      congr 2
    rw [e, sub_self, mul_zero, neg_zero, range_zero, sum_empty, mul_zero]
  | succ L ih =>
    rw [sum_range_succ, mul_add, ih]
    have e1 : ((s ^ (2 * (((i + 1 : ℕ) : ℤ) - (L : ℕ))) : Rˣ) : R)
        = (s : R) ^ 2 * ((s ^ (-2 * ((L : ℤ) - i)) : Rˣ) : R) := by
      rw [← Units.val_pow_eq_pow_val, ← Units.val_mul, ← zpow_natCast, ← zpow_add]
      congr 2; push_cast; ring
    have e2 : ((s ^ (2 * (((i + 1 : ℕ) : ℤ) - ((L + 1 : ℕ) : ℤ))) : Rˣ) : R)
        = ((s ^ (-2 * ((L : ℤ) - i)) : Rˣ) : R) := by
      congr 2; push_cast; ring
    rw [e1, e2]
    linear_combination (-(s : R) * ((s ^ (-2 * ((L : ℤ) - i)) : Rˣ) : R)) * s.mul_inv

variable {R : Type r} [CommRing R] {s v : Rˣ} {δ : R}
  (hδ : ((s : R) - ((s⁻¹ : Rˣ) : R)) * δ = ((v⁻¹ : Rˣ) : R) - v)

/-- `Q_λ`, the closure in the annulus of `a e_λ`. For `a = 1 / α_λ`, where `e_λ² = α_λ e_λ`, this is
the closure of the idempotent of `λ`. -/
noncomputable def lukacQ {n : ℕ} {lam : YoungDiagram} (h : Specht.nOf lam = n + 1) (a : R) :
    Annulus hδ :=
  letI := Letters.braided (good hδ)
  End.of (clos (R := R) (braidAction s (skein_E (good hδ)) n (a • eLam R (qs s) h)).asHom)

/-- **Lukac's lemma on the closed idempotents.** Let `R` be a commutative ring with units `s` and
`v`, and let `δ` be the value of a loop, so `(s - s⁻¹) δ = v⁻¹ - v`. For a Young diagram `λ` with at
least one cell, `Γ(Q_λ) = c_λ Q_λ`, with

`c_λ = δ + v s⁻¹ ∑_{k=1}^{l(λ)} (s^{2(k - λ_k)} - s^{2k})`.

In the sum below, the row `k` of the source has the index `k - 1`. For the empty diagram `Q_λ` is
the empty picture, and `c_λ = δ` is `lukac_empty_meridian`.

Cited result: arxiv-math-0110119v1#lemma:4.1 -/
theorem lukac_idempotent_meridian {n : ℕ} {lam : YoungDiagram} (h : Specht.nOf lam = n + 1)
    (a : R) :
    merE hδ (lukacQ hδ h a) =
      (δ + v * ((s⁻¹ : Rˣ) : R) * ∑ k ∈ range (lam.colLen 0),
        (((s ^ (2 * (((k + 1 : ℕ) : ℤ) - lam.rowLen k)) : Rˣ) : R) - (s : R) ^ (2 * (k + 1)))) •
        lukacQ hδ h a := by
  letI := Letters.braided (good hδ)
  have h0 : invMurphySum s n * (a • eLam R (qs s) h) =
      (∑ c ∈ lam.cells, ((s ^ (-2 * ((c.2 : ℤ) - c.1)) : Rˣ) : R)) • (a • eLam R (qs s) h) := by
    rw [mul_smul_comm, invMurphySum_mul_eLam, smul_comm]
  have h1 := (congrArg (braidAction s (skein_E (good hδ)) n) h0).trans (map_smul _ _ _)
  rw [map_mul, invMurphySum, map_sum, sum_congr rfl fun k hk =>
    braidAction_murphy s (skein_E (good hδ)) k (by have := mem_range.mp hk; omega)] at h1
  have h2 := meridian_clos_eigen (skein_E (good hδ)) (loopE (dim_loop (good hδ)))
    (loopE_E (cup_frame (good hδ))) n _ h1
  refine End.ext (h2.trans (congrArg (· • _) ?_))
  linear_combination (-(v : R)) * sum_content_inv s lam

/-- The loop around the empty picture. -/
theorem lukac_empty_meridian : merE hδ (1 : Annulus hδ) = δ • (1 : Annulus hδ) := by
  letI := Letters.braided (good hδ)
  refine End.ext ?_
  change closeR (D := HTr R (T s v δ)) (A := ⟨OSCat.E _ _ _ _⟩) (B := ⟨OSCat.F _ _ _ _⟩)
    (incl.map (cupE v _ _)) (incl.map (ε_ _ _)) (sideL _ (𝟙 (𝟙_ (HTr R (T s v δ))))) = _
  rw [sideL_id]
  unfold closeR
  rw [id_whiskerRight]
  refine (congrArg (_ ≫ ·) (Category.id_comp _)).trans ?_
  exact incl_loop (loopE (dim_loop (good hδ)))

end QOU.OrientedSkein.OS
