import QOU.BraidsAndKnots.HAdicDrinfeld.VectorWords
import BraidKnotOctonion.BMWVectorBase

/-!
# The loop value of Drinfeld's braids is Jimbo's

Bean `qou-kzjb`. The loop value of the corrected self-duality in the h-adic Drinfeld category for
`so(N)` or `sp(N)` equals the quantum dimension of Jimbo's `R`-matrix (`loop_eq`).

The skein relation fixes the loop value only up to an element that `z = q − q⁻¹` kills. Both values are
natural in the base ring, so they can be compared over `ℚ[h]/(h^{m+1})`, where they differ by a multiple
of `h^m`. Therefore the associator has to be given to one order more than `c`: `c^m = 0` and `m < M`.
The exponential `E` has to be different from `1` in degree one.

Base ring (§7c): an arbitrary commutative `ℚ`-algebra `k`. Sorry-free.
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld

open QOU.BraidsAndKnots.RationalAssociator QOU.KohnoBCD QOU.KZ.AssociatorLaws
open QOU.KohnoBCD.RMatrixBraid QOU.KohnoBCD.PairExtension QOU.KohnoBCD.BMWTensor
open HeckeTemperleyLieb.YangBaxterBraidAction (TPow strand)
open scoped TensorProduct

universe u v

attribute [local instance 10] ratEnd

/-! ## 1. Change of the base ring -/

section Lift

variable {K : Type u} {L : Type v} [CommRing K] [CommRing L] [Algebra ℚ K] [Algebra ℚ L]
  (σ : K →ₐ[ℚ] L) (N : ℕ) (t : VecType)

/-- `liftEnd` as a homomorphism of `ℚ`-algebras. -/
noncomputable def liftRat (n : ℕ) :
    Module.End K (TPow K (Fin N → K) n) →ₐ[ℚ] Module.End L (TPow L (Fin N → L) n) :=
  (liftEnd σ.toRingHom N n).toRatAlgHom

lemma liftRat_smul (n : ℕ) (a : K) (x : Module.End K (TPow K (Fin N → K) n)) :
    liftRat σ N n (a • x) = σ a • liftRat σ N n x := liftEnd_smul σ.toRingHom N a x

lemma liftRat_flip (n : ℕ) (i : Fin (n + 1)) :
    liftRat σ N (n + 2) (rstrand (flip2 K (Fin N → K)) n i) = rstrand (flip2 L (Fin N → L)) n i :=
  liftEnd_flipS σ.toRingHom N n _

lemma liftRat_cup (n : ℕ) (i : Fin (n + 1)) :
    liftRat σ N (n + 2) (rstrand (weightQ (unitWeight K t N)) n i) =
      rstrand (weightQ (unitWeight L t N)) n i :=
  liftEnd_cupS σ.toRingHom N t n _

theorem isMiddle_map {c : K} {Φ : FreeAlgebra ℚ (Fin 2)} {a : K} (h : IsMiddle t N c Φ a) :
    IsMiddle t N (σ c) Φ (σ a) := by
  have h1 := congrArg (liftRat σ N 3) h
  have e (q : ℚ) (x : Module.End K (TPow K (Fin N → K) 3)) :
      liftRat σ N 3 (q • x) = q • liftRat σ N 3 x := map_smul (liftRat σ N 3) q x
  simp only [map_mul, map_eval, map_sub, liftRat_smul, e, map_one, liftRat_flip,
    liftRat_cup σ N t 1] at h1
  exact h1

end Lift

section Loop

variable {k : Type u} [CommRing k] [Algebra ℚ k] {N : ℕ} {t : VecType} (ht : t.Valid N) (hN : N ≠ 0)
  {Φ : FreeAlgebra ℚ (Fin 2)} {c : k}

include ht hN in
theorem isMiddle_unique {a b : k} (ha : IsMiddle t N c Φ a) (hb : IsMiddle t N c Φ b) : a = b := by
  have h := ha.symm.trans hb
  rw [← sub_eq_zero, ← sub_smul] at h
  refine sub_eq_zero.mp (eq_zero_of_smul_lift (K := k) N
    (cupS_mul_ne_zero (n := 1) t ht hN one_lt_two) ?_)
  rw [map_mul, liftEnd_cupS, liftEnd_cupS]
  exact h

/-- `Φ(c y, 0) = 1` and `Φ(0, c y) = 1`. -/
theorem eval_axis {A : Type*} [Ring A] [Algebra k A] [Algebra ℚ A] {M : ℕ}
    {E : FreeAlgebra ℚ (Fin 2)} (hΦ : AssocU4 M E Φ) (hc : c ^ M = 0) (y : A) :
    eval (c • y) 0 Φ = 1 ∧ eval 0 (c • y) Φ = 1 := by
  let f := (Polynomial.aeval (R := k) y).toRingHom.toRatAlgHom
  have hC : (Polynomial.C c) ^ M = 0 := by rw [← map_pow, hc, map_zero]
  have hS := multiples_wordsVanish (K := Polynomial k) hC
  have hx : Polynomial.C c * Polynomial.X ∈
    (multiples (Polynomial k) (Polynomial.C c)).toAddSubgroup := ⟨Polynomial.X, rfl⟩
  have hf : f (Polynomial.C c * Polynomial.X) = c • y := by
    change Polynomial.aeval y (Polynomial.C c * Polynomial.X) = _
    rw [map_mul, Polynomial.aeval_C, Polynomial.aeval_X, Algebra.smul_def]
  have h1 := congrArg f (formal_commute hΦ hS hx (zero_mem _) (Commute.zero_right _))
  have h2 := congrArg f (formal_commute hΦ hS (zero_mem _) hx (Commute.zero_left _))
  rw [map_eval, hf, map_zero, map_one] at h1 h2
  exact ⟨h1, h2⟩

/-- On the last two strands the cup and cap are not deformed. -/
theorem vCap_last {M : ℕ} {E : FreeAlgebra ℚ (Fin 2)} (hΦ : AssocU4 M E Φ) (hc : c ^ M = 0) :
    vCap t N c Φ 1 1 = cupS k t N 1 0 := by
  change eval ((c • 1) * _) ((c • 1) * 0) Φ * _ * eval ((c • 1) * 0) ((c • 1) * _) Φ = _
  rw [smul_mul_assoc, one_mul, mul_zero, (eval_axis hΦ hc _).1, (eval_axis hΦ hc _).2, one_mul,
    mul_one]
  rfl

include ht hN in
/-- The loop value of the undeformed cup and cap, a rational number. -/
theorem exists_loop : ∃ δ₀ : ℚ, cupS ℚ t N 1 0 * cupS ℚ t N 1 0 = δ₀ • cupS ℚ t N 1 0 := by
  obtain ⟨r, r', δ₀, H⟩ := brauer t ht hN 1
  exact ⟨δ₀, H.ee 0⟩

theorem loop_lift {δ₀ : ℚ} (h : cupS ℚ t N 1 0 * cupS ℚ t N 1 0 = δ₀ • cupS ℚ t N 1 0) :
    cupS k t N 1 0 * cupS k t N 1 0 = algebraMap ℚ k δ₀ • cupS k t N 1 0 := by
  have h := congrArg (liftEnd (algebraMap ℚ k) N 3) h
  rw [liftEnd_smul, map_mul] at h
  simpa only [liftEnd_cupS] using h

include ht hN in
theorem eq_zero_of_smul_cup {a : k} (h : a • cupS k t N 1 0 = 0) : a = 0 := by
  have h0 : cupS ℚ t N 1 0 ≠ 0 := fun h0 =>
    cupS_mul_ne_zero (n := 1) t ht hN one_lt_two (by rw [h0, zero_mul])
  exact eq_zero_of_smul_lift N h0 (by rwa [liftEnd_cupS])

omit [Algebra ℚ k] in
/-- The skein relation fixes `z r δ`. -/
theorem skein_loop {A : Type*} [Ring A] [Algebra k A] {m : ℕ} {z r r' δ : k} {t e : Fin m → A}
    (H : IsBMWRep m z r r' δ t e) (i : Fin m) : (z * r * δ - (1 + z * r - r * r)) • e i = 0 := by
  have h1 : t i * t i * e i = (r * r) • e i := by
    rw [mul_assoc, H.te, mul_smul_comm, H.te, smul_smul]
  have h2 : t i * t i * e i = (1 + z * r - z * r * δ) • e i := by
    rw [H.skein, sub_mul, add_mul, one_mul, smul_mul_assoc, smul_mul_assoc, H.te, H.ee, smul_smul,
      smul_smul, sub_smul, add_smul, one_smul]
  have h3 := h1.symm.trans h2
  have h4 : z * r * δ - (1 + z * r - r * r) = r * r - (1 + z * r - z * r * δ) := by ring
  rw [h4, sub_smul, h3, sub_self]

/-- `q − q⁻¹` is a unit times `h` in `ℚ[h]/(h^m)`. -/
theorem exists_unit_z {m : ℕ} (hm : m ≠ 0) {E : FreeAlgebra ℚ (Fin 2)}
    (hl : (eval (Polynomial.X : Polynomial ℚ) 0 E).coeff 1 ≠ 0) :
    ∃ u : Trunc m, IsUnit u ∧
      eval (Trunc.h m) 0 E - eval (-Trunc.h m) 0 E = Trunc.h m * u := by
  let p : Polynomial ℚ := eval Polynomial.X 0 E
  let q : Polynomial ℚ := p.comp (Polynomial.C (-1) * Polynomial.X)
  let π := AdjoinRoot.mkₐ (R := ℚ) (Polynomial.X ^ m : Polynomial ℚ)
  have h1 : eval (Trunc.h m) 0 E = π p := by
    rw [map_eval, map_zero]; rfl
  have h2 : eval (-Trunc.h m) 0 E = π q := by
    have e : q = Polynomial.aeval (Polynomial.C (-1) * Polynomial.X : Polynomial ℚ) p := rfl
    rw [e, map_eval, Polynomial.aeval_X, map_zero, map_eval, map_zero, map_mul,
      show (Polynomial.C (-1) : Polynomial ℚ) = -1 by simp, map_neg, map_one, neg_one_mul]
    rfl
  have h3 (n) : (p - q).coeff n = p.coeff n - p.coeff n * (-1) ^ n := by
    rw [Polynomial.coeff_sub, Polynomial.comp_C_mul_X_coeff]
  obtain ⟨g, hg⟩ := Polynomial.X_dvd_iff.mpr ((h3 0).trans (by simp))
  refine ⟨π g, Trunc.isUnit_of_res hm ?_, ?_⟩
  · change Trunc.res hm (AdjoinRoot.mk _ g) ≠ 0
    rw [Trunc.res_mk]
    have h4 := h3 1
    rw [hg, show (1 : ℕ) = 0 + 1 from rfl, Polynomial.coeff_X_mul] at h4
    rw [h4]
    intro h5
    exact hl (by rw [zero_add] at h5; change p.coeff 1 = 0; linarith)
  · rw [h1, h2, ← map_sub, hg, map_mul]; rfl

include ht hN in
/-- The loop value is `a'` times the undeformed one. -/
theorem loop_value {δ₀ : ℚ} (h₀ : cupS ℚ t N 1 0 * cupS ℚ t N 1 0 = δ₀ • cupS ℚ t N 1 0)
    {E : FreeAlgebra ℚ (Fin 2)} {M : ℕ} (hΦ : AssocU4 M E Φ) (hc : c ^ M = 0) {a a' δ z r r' : k}
    (ha : a * a' = 1)
    (H : IsBMWRep 2 z r r' δ (vCross t N c E Φ 1) fun i => a' • vCap t N c Φ 1 i) :
    δ = a' * algebraMap ℚ k δ₀ := by
  have h := H.ee 1
  simp only [vCap_last hΦ hc] at h
  rw [smul_mul_smul_comm, loop_lift h₀, smul_smul, smul_smul, ← sub_eq_zero, ← sub_smul] at h
  have h1 := eq_zero_of_smul_cup ht hN h
  linear_combination (-a) * h1 + (a' * algebraMap ℚ k δ₀ - δ) * ha

/-- **The loop value of Drinfeld's braids is the quantum dimension of Jimbo's `R`-matrix.** -/
theorem loop_eq (ht : t.Valid N) (hN : N ≠ 0) {E : FreeAlgebra ℚ (Fin 2)} {M m : ℕ}
    (hE : FreeAlgebra.algebraMapInv E = 1) (hΦ : AssocU4 M E Φ)
    (hl : (eval (Polynomial.X : Polynomial ℚ) 0 E).coeff 1 ≠ 0) (hm : c ^ m = 0) (hmM : m < M)
    (hc : c ^ M = 0) {a a' δ : k} (ha : a * a' = 1) (hmid : IsMiddle t N c Φ a) {z r r' : k}
    (H : IsBMWRep 2 z r r' δ (vCross t N c E Φ 1) fun i => a' • vCap t N c Φ 1 i) :
    δ = capT (t.weight (N := N) (halfUnit hE hΦ hc)) (cupT (t.weight (halfUnit hE hΦ hc))) := by
  obtain ⟨δ₀, h₀⟩ := exists_loop ht hN
  -- the same data over `ℚ[h]/(h^{m+1})`
  let η : KohnoBCD.Trunc (m + 1) := KohnoBCD.Trunc.h (m + 1)
  have hη : η ^ (m + 1) = 0 := KohnoBCD.Trunc.h_pow _
  have hηM : η ^ M = 0 := by
    rw [← Nat.sub_add_cancel (Nat.succ_le_of_lt hmM), pow_add]
    exact (congrArg _ hη).trans (mul_zero _)
  let σ : KohnoBCD.Trunc (m + 1) →ₐ[ℚ] k := KohnoBCD.Trunc.lift (c := c) (by rw [pow_succ, hm, zero_mul])
  have hσ : σ η = c := KohnoBCD.Trunc.lift_h _
  obtain ⟨b, b', δ₁, hb, hb1, H₁⟩ := exists_vector_words hE hΦ hηM t ht hN
  have hδ₁ := loop_value ht hN h₀ hΦ hηM hb (H₁ 1)
  have hba : σ b = a := isMiddle_unique ht hN (by rw [← hσ]; exact isMiddle_map σ N t hb1) hmid
  have hba' : σ b' = a' := by
    have h1 := congrArg σ hb
    rw [map_mul, hba, map_one] at h1
    linear_combination a' * h1 - σ b' * ha
  have hδ : δ = σ δ₁ := by
    rw [loop_value ht hN h₀ hΦ hc ha H, hδ₁, map_mul, hba', AlgHom.commutes]
  -- Jimbo's value over `ℚ[h]/(h^{m+1})`
  let s := halfUnit hE hΦ hηM
  let w := t.weight (N := N) s
  have hs : Units.map σ.toRingHom.toMonoidHom s = halfUnit hE hΦ hc := by
    refine Units.ext ?_
    change σ (eval (η * algebraMap ℚ _ (1 / 2)) 0 E) = eval (c * algebraMap ℚ k (1 / 2)) 0 E
    rw [map_eval, map_mul, map_zero, AlgHom.commutes, hσ]
  have hJ : σ (capT w (cupT w)) =
      capT (t.weight (N := N) (halfUnit hE hΦ hc)) (cupT (t.weight (halfUnit hE hΦ hc))) := by
    have hd (i : Fin N) : ((t.weight (halfUnit hE hΦ hc) i : kˣ) : k) = σ.toRingHom (w i) := by
      rw [← hs]; exact congrArg Units.val (t.weight_map σ.toRingHom s i)
    rw [← cupT_map (σ := σ.toRingHom) hd]
    exact (capT_map (σ := σ.toRingHom) hd _).symm
  rw [hδ, ← hJ, ← sub_eq_zero, ← map_sub]
  -- the skein relation
  have hnil : IsNilpotent η := ⟨m + 1, hη⟩
  have e1 := skein_loop (H₁ 1) 1
  rw [vCap_last hΦ hηM, smul_smul] at e1
  have e1' := eq_zero_of_smul_cup ht hN e1
  have e2 := skein_loop (BMWTensor.isBMWRep (t.isBMW (N := N) ht s) 1) 1
  have hne : cupS ℚ t N 1 1 ≠ 0 := cupS_ne_zero t ht hN one_pos one_lt_two
  have e2' := eq_zero_of_smul_near N hnil hne
    (by rw [liftEnd_cupS]; exact capCup_near (halfUnit_near hE hΦ hηM) t 1 1) e2
  obtain ⟨u, hu, hz⟩ := exists_unit_z (m := m + 1) (Nat.succ_ne_zero m) hl
  rw [halfUnit_sq_val, halfUnit_sq_inv] at e1' e2'
  change _ = η * u at hz
  rw [hz] at e1' e2'
  have hbu : b' * b = 1 := by rw [mul_comm, hb]
  let ρ := t.twist N s
  have h3 : η * (δ₁ - capT w (cupT w)) = 0 := by
    have h4 : (u * ρ) * (η * (δ₁ - capT w (cupT w))) = 0 := by
      have e3 := congrArg (· * b) e1'
      simp only [zero_mul, mul_assoc, hbu, mul_one] at e3
      linear_combination e3 - e2'
    exact (hu.mul ρ.isUnit).mul_right_eq_zero.mp h4
  obtain ⟨y, hy⟩ := KohnoBCD.Trunc.dvd_of_pow_mul (m := m + 1) (j := 1) (by omega)
    (x := δ₁ - capT w (cupT w)) (by rw [pow_one]; exact h3)
  rw [hy, Nat.add_sub_cancel, map_mul, map_pow]
  exact (congrArg (· ^ m * σ y) hσ).trans (by simp only [hm, zero_mul])

end Loop

end QOU.BraidsAndKnots.HAdicDrinfeld
