import QOU.BraidsAndKnots.HAdicDrinfeld.VectorConjugacy

/-!
# Drinfeld's braids for `so(N)` and `sp(N)` are conjugate to Jimbo's `R`-matrices

Bean `qou-kzjb`. The image of Jimbo's representation is spanned by as many elements as that of
Drinfeld's (`jimbo_span`): over `ℚ[h]/(h^m)` an element that Drinfeld's representation kills has a
Jimbo operator `f` for which the closure of `f f^*` vanishes, and by positivity at `h = 0` such an `f`
is divisible by `h^b` for `2 b ≤ m + 1` (`jimbo_dvd`). With the comparison of the kernels
(`drinfeld_eq_zero`) this gives the conjugacy (`exists_conjugate`).

Base ring (§7c): an arbitrary commutative `ℚ`-algebra `k`. Sorry-free.
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld

open QOU.BraidsAndKnots.RationalAssociator QOU.KohnoBCD QOU.KZ.AssociatorLaws
open QOU.KohnoBCD.RMatrixBraid QOU.KohnoBCD.PairExtension QOU.KohnoBCD.BMWTensor
open QOU.KohnoBCD.BMWNilpotent
open HeckeTemperleyLieb.YangBaxterBraidAction (TPow strand ext1 strand_succ)
open scoped TensorProduct

universe u v

attribute [local instance 10] ratEnd

variable {N : ℕ} {t : VecType} {E Φ : FreeAlgebra ℚ (Fin 2)}

/-! ## 1. Jimbo's representation under a change of the base ring -/

section Map

variable {K : Type u} {L : Type v} [CommRing K] [CommRing L] (σ : K →+* L) (s : Kˣ)

theorem liftEnd_jCross (n i : ℕ) : liftEnd σ N (n + 2) (jCross t s N n i) =
    jCross t (Units.map σ.toMonoidHom s) N n i := by
  have h := liftEnd_strand (rMat_map (σ := σ) (N := N) (d := t.weight s)
    (d' := t.weight (Units.map σ.toMonoidHom s))
    (fun i => congrArg Units.val (t.weight_map σ s i)) (s ^ 2 : Kˣ).1 ((s ^ 2)⁻¹ : Kˣ).1) n i
  rw [h, jCross, ← map_pow, ← map_inv]; rfl

theorem liftEnd_jCap (n i : ℕ) : liftEnd σ N (n + 2) (jCap t s N n i) =
    jCap t (Units.map σ.toMonoidHom s) N n i :=
  liftEnd_strand (capCup_map fun i => congrArg Units.val (t.weight_map σ s i)) n i

theorem liftEnd_jimbo [Algebra ℚ K] [Algebra ℚ L] (p : ℕ) (x : FreeAlgebra ℚ (Gen p)) :
    liftEnd σ N (p + 2) (jimboRep t s N p (free K _ x)) =
      jimboRep t (Units.map σ.toMonoidHom s) N p (free L _ x) := by
  refine AlgHom.congr_fun
    (φ₁ := ((liftEnd σ N (p + 2)).comp (jimboRep t s N p).toRingHom).toRatAlgHom.comp (free K _))
    (φ₂ := (jimboRep t (Units.map σ.toMonoidHom s) N p).toRingHom.toRatAlgHom.comp (free L _))
    (FreeAlgebra.hom_ext (funext fun g => ?_)) x
  change liftEnd σ N (p + 2) (jimboRep t s N p (free K _ (FreeAlgebra.ι ℚ g))) =
    jimboRep t _ N p (free L _ (FreeAlgebra.ι ℚ g))
  rw [free_ι, free_ι, jimboRep, jimboRep, FreeAlgebra.lift_ι_apply, FreeAlgebra.lift_ι_apply]
  rcases g with i | i
  exacts [liftEnd_jCross σ s p i, liftEnd_jCap σ s p i]

end Map

/-- An `R`-algebra homomorphism takes its values in the span of its values at the rational words. -/
theorem mem_span_free {K G A : Type*} [CommRing K] [Algebra ℚ K] [Ring A] [Algebra K A]
    (ρ : FreeAlgebra K G →ₐ[K] A) (x : FreeAlgebra K G) :
    ρ x ∈ Submodule.span K (Set.range fun y => ρ (free K G y)) := by
  induction x using FreeAlgebra.induction with
  | grade0 r =>
    rw [Algebra.algebraMap_eq_smul_one, map_smul]
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨1, congrArg ρ (map_one _)⟩)
  | grade1 g => exact Submodule.subset_span ⟨FreeAlgebra.ι ℚ g, congrArg ρ (free_ι g)⟩
  | mul x y hx hy =>
    rw [map_mul]
    have h := Submodule.mul_mem_mul hx hy
    rw [Submodule.span_mul_span] at h
    refine Submodule.span_mono ?_ h
    rintro _ ⟨_, ⟨a, rfl⟩, _, ⟨b, rfl⟩, rfl⟩
    exact ⟨a * b, by change ρ (free K G (a * b)) = _; rw [map_mul, map_mul]⟩
  | add x y hx hy => rw [map_add]; exact Submodule.add_mem _ hx hy

/-! ## 2. The image of Jimbo's representation -/

section Span

variable (ht : t.Valid N) (hN : N ≠ 0)

include ht hN in
/-- **What Drinfeld's representation kills, Jimbo's sends to a multiple of `h^b`**, `2 b ≤ m + 1`. -/
theorem jimbo_dvd {m : ℕ} (hm : m ≠ 0) {s : (KohnoBCD.Trunc m)ˣ} {a' : KohnoBCD.Trunc m}
    (D : VectorData t (KohnoBCD.Trunc.h m) E Φ s a' N) (p : ℕ) {x : FreeAlgebra (KohnoBCD.Trunc m) (Gen p)}
    (hx : drinfeldRep t (KohnoBCD.Trunc.h m) E Φ a' N p x = 0) (b : ℕ) (hb : 2 * b ≤ m + 1) :
    ∃ y, jimboRep t s N p x = KohnoBCD.Trunc.h m ^ b • y := by
  obtain ⟨j, hj⟩ : ∃ j, j = p + 3 := ⟨_, rfl⟩
  have hk : p + 1 ≤ p + j + 1 := by omega
  obtain ⟨σ, hσ⟩ := exists_closure (by omega) (gens_mem hk (z := _) (r := _) (r' := _) (δ := _)
    (x * rev x))
  -- the closure vanishes, because Drinfeld's representation kills `x`
  have h1 := congrArg (bigD D (p + j)) hσ
  rw [map_mul, map_mul, bigD_gens, map_mul, hx, zero_mul, map_zero, mul_zero, zero_mul, map_smul,
    map_cups] at h1
  have hDe (i : Fin (p + j + 1)) : ∃ y, bigD D (p + j) (BMW.E i) -
      ratLift (KohnoBCD.Trunc m) N (p + j + 2) (cupS ℚ t N (p + j) i) = KohnoBCD.Trunc.h m • y := by
    obtain ⟨y, -, hy⟩ := drinfeld_near D (p + j) (Sum.inr i)
    refine ⟨y, Eq.trans ?_ hy.symm⟩
    rw [BMW.lift_E, drinfeldRep, FreeAlgebra.lift_ι_apply, brauerRep, FreeAlgebra.lift_ι_apply]
    rfl
  have h2 : σ = 0 := eq_zero_of_smul_near N D.nil
    (cups_ne_zero (n := p + j) t ht hN (by omega) (p + 1) (by omega))
    (cups_congr (ratLift (KohnoBCD.Trunc m) N (p + j + 2)) hDe) h1.symm
  -- hence so does the closure of Jimbo's operator
  have h3 := congrArg (bigJ ht s (p + j)) hσ
  rw [h2, zero_smul, map_zero, map_mul, map_mul, bigJ_gens, map_mul, jimbo_adj ht, map_closeL,
    map_closeR] at h3
  simp only [BMW.lift_E] at h3
  refine half_order ht hN hm (j := j) (by omega) (fun i => ?_) h3 b hb
  rw [liftEnd_jCap]
  have h4 : Units.map (KohnoBCD.Trunc.res hm).toRingHom.toMonoidHom s = 1 := Units.ext (by
    obtain ⟨y, hy⟩ := D.near_s
    have h5 := congrArg (KohnoBCD.Trunc.res hm) hy
    rw [map_sub, map_one, map_mul, KohnoBCD.Trunc.res, KohnoBCD.Trunc.lift_h, zero_mul] at h5
    exact sub_eq_zero.mp h5)
  rw [h4]; rfl

variable {k : Type u} [CommRing k] [Algebra ℚ k] {c : k}

include ht hN in
/-- **The image of Jimbo's representation is spanned by rational words that span the Brauer
algebra.** -/
theorem jimbo_span {M m b : ℕ} (hE : FreeAlgebra.algebraMapInv E = 1) (hΦ : AssocU4 M E Φ)
    (hl : (eval (Polynomial.X : Polynomial ℚ) 0 E).coeff 1 ≠ 0) (hb : c ^ b = 0) (hbm : 2 * b ≤ m + 1)
    (hmM : m < M) (hc : c ^ M = 0) (p : ℕ) {n : ℕ} {w : Fin n → FreeAlgebra ℚ (Gen p)}
    (hw : ∀ x, brauerRep t N p x ∈ Submodule.span ℚ (Set.range fun i => brauerRep t N p (w i)))
    (x : FreeAlgebra k (Gen p)) : jimboRep t (halfUnit hE hΦ hc) N p x ∈
      Submodule.span k (Set.range fun i => jimboRep t (halfUnit hE hΦ hc) N p (free k _ (w i))) := by
  refine Submodule.span_le.mpr ?_ (mem_span_free _ x)
  rintro _ ⟨x, rfl⟩
  rw [SetLike.mem_coe]
  beta_reduce
  rcases Nat.eq_zero_or_pos b with rfl | hb0
  · have : Subsingleton k := subsingleton_of_zero_eq_one (by rw [← hb, pow_zero])
    haveI := Module.subsingleton k (Module.End k (TPow k (Fin N → k) (p + 2)))
    rw [Subsingleton.elim (jimboRep t (halfUnit hE hΦ hc) N p (free k _ x)) 0]
    exact Submodule.zero_mem _
  rcases Nat.eq_zero_or_pos m with rfl | hm0
  · omega
  let η := KohnoBCD.Trunc.h m
  have hη : η ^ m = 0 := KohnoBCD.Trunc.h_pow _
  have hηM : η ^ M = 0 := pow_eq_zero_of_le hmM.le hη
  have hcm : c ^ m = 0 := pow_eq_zero_of_le (by omega) hb
  let σ : KohnoBCD.Trunc m →ₐ[ℚ] k := KohnoBCD.Trunc.lift hcm
  have hσ : σ η = c := KohnoBCD.Trunc.lift_h _
  have hs : Units.map σ.toRingHom.toMonoidHom (halfUnit hE hΦ hηM) = halfUnit hE hΦ hc := by
    refine Units.ext ?_
    change σ (eval (η * algebraMap ℚ _ (1 / 2)) 0 E) = eval (c * algebraMap ℚ k (1 / 2)) 0 E
    rw [map_eval, map_mul, map_zero, AlgHom.commutes, hσ]
  obtain ⟨a', D⟩ := exists_vectorData (N := N) ht hN hE hΦ hl hη hmM hηM
  obtain ⟨a, ha⟩ := (Submodule.mem_span_range_iff_exists_fun _).mp
    (mem_span_of_near D.nil (ratLift _ N (p + 2)) (brauerRep t N p) hw
      (drinfeldRep t η E Φ a' N p) (drinfeld_near D p) (free _ _ x))
  obtain ⟨y, hy⟩ := jimbo_dvd ht hN hm0.ne' D p (x := free _ _ x - ∑ i, a i • free _ _ (w i))
    (by rw [map_sub, map_sum, ← ha, sub_eq_zero]
        exact Finset.sum_congr rfl fun i _ => (map_smul _ _ _).symm) b hbm
  have h1 := congrArg (liftEnd σ.toRingHom N (p + 2)) hy
  rw [liftEnd_smul, map_pow] at h1
  change _ = σ η ^ b • _ at h1
  rw [hσ, hb, zero_smul, map_sub, map_sum, map_sub, map_sum, liftEnd_jimbo, hs, sub_eq_zero] at h1
  rw [h1]
  refine Submodule.sum_mem _ fun i _ => ?_
  rw [map_smul, liftEnd_smul, liftEnd_jimbo, hs]
  exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨i, rfl⟩)

end Span

/-! ## 3. The conjugacy -/

section Conjugate

variable (ht : t.Valid N) (hN : N ≠ 0) {k : Type u} [CommRing k] [Algebra ℚ k] {c : k}

include ht hN in
/-- **Drinfeld's representation is conjugate to Jimbo's**, for `so(N)` and `sp(N)`: there is one
invertible operator on `(k^N)^{⊗(p+2)}` that intertwines them on every word. -/
theorem exists_conjugate_rep {M m : ℕ} (hE : FreeAlgebra.algebraMapInv E = 1) (hΦ : AssocU4 M E Φ)
    (hl : (eval (Polynomial.X : Polynomial ℚ) 0 E).coeff 1 ≠ 0) (hm : c ^ m = 0) (hmM : 2 * m ≤ M)
    (hc : c ^ M = 0) : ∃ a' : k, (∃ y, a' - 1 = c * y) ∧
      ∀ p, ∃ U : (Module.End k (TPow k (Fin N → k) (p + 2)))ˣ,
        ∀ x, drinfeldRep t c E Φ a' N p x * U = U * jimboRep t (halfUnit hE hΦ hc) N p x := by
  rcases Nat.eq_zero_or_pos m with rfl | hm0
  · have : Subsingleton k := subsingleton_of_zero_eq_one (by rw [← hm, pow_zero])
    refine ⟨1, ⟨0, by simp⟩, fun p => ⟨1, fun x => ?_⟩⟩
    haveI := Module.subsingleton k (Module.End k (TPow k (Fin N → k) (p + 2)))
    exact Subsingleton.elim _ _
  obtain ⟨a', D⟩ := exists_vectorData (N := N) ht hN hE hΦ hl hm (by omega) hc
  refine ⟨a', D.near_a, fun p => ?_⟩
  obtain ⟨n, w, w', hd, hw, -, hU⟩ := exists_words_dual ht hN p
  exact exists_conjugation D.nil (ratLift k N (p + 2)) (brauerRep t N p) (w := w) (w' := w')
    (τ₀ := TraceDual.tr (powBasis ℚ N (p + 2))) (τ := TraceDual.tr (powBasis k N (p + 2)))
    (tr_liftEnd (σ := algebraMap ℚ k)) hd (jimboRep t (halfUnit hE hΦ hc) N p) (jimbo_near D p)
    (drinfeldRep t c E Φ a' N p)
    (fun g => by obtain ⟨y, -, hy⟩ := drinfeld_near D p g; exact ⟨y, hy.symm⟩) hU _
    (jimbo_span ht hN hE hΦ hl hm (m := M - 1) (by omega) (by omega) hc p hw)
    fun x hx => drinfeld_eq_zero ht hN D p hx

include ht hN in
/-- **The Drinfeld–Kohno theorem for `so(N)` and `sp(N)` modulo `c^m`**: on `(k^N)^{⊗(p+2)}` one
invertible operator `U` conjugates each of Drinfeld's crossings, built from an associator, to Jimbo's
`R`-matrix `R_i(s)` with `s² = E(c)`, and simultaneously each of Drinfeld's cup-caps, rescaled by one
scalar `a' ≡ 1` modulo `c`, to Jimbo's. -/
theorem exists_conjugate {M m : ℕ} (hE : FreeAlgebra.algebraMapInv E = 1) (hΦ : AssocU4 M E Φ)
    (hl : (eval (Polynomial.X : Polynomial ℚ) 0 E).coeff 1 ≠ 0) (hm : c ^ m = 0) (hmM : 2 * m ≤ M)
    (hc : c ^ M = 0) : ∃ a' : k, (∃ y, a' - 1 = c * y) ∧
      ∀ p, ∃ U : (Module.End k (TPow k (Fin N → k) (p + 2)))ˣ, ∀ i : Fin (p + 1),
        vCross t N c E Φ p (flipIdx p i) * U = U * jCross t (halfUnit hE hΦ hc) N p i ∧
        (a' • vCap t N c Φ p (flipIdx p i)) * U = U * jCap t (halfUnit hE hΦ hc) N p i := by
  obtain ⟨a', ha, h⟩ := exists_conjugate_rep ht hN hE hΦ hl hm hmM hc
  refine ⟨a', ha, fun p => ?_⟩
  obtain ⟨U, hU⟩ := h p
  refine ⟨U, fun i => ⟨?_, ?_⟩⟩
  · have := hU (FreeAlgebra.ι k (Sum.inl i))
    rwa [drinfeldRep, jimboRep, FreeAlgebra.lift_ι_apply, FreeAlgebra.lift_ι_apply] at this
  · have := hU (FreeAlgebra.ι k (Sum.inr i))
    rwa [drinfeldRep, jimboRep, FreeAlgebra.lift_ι_apply, FreeAlgebra.lift_ι_apply] at this

include ht in
variable (k) in
/-- The invariant form of the vector representation: symmetric for `so(N)`, alternating for
`sp(N)`. -/
theorem vectorDual : FormDual (weightForm (unitWeight k t N)) (algebraMap ℚ k (t.sign : ℚ))
    (fun i : Fin N => (unitWeight k t N i : k) • Pi.basisFun k (Fin N) i.rev)
    fun i => Pi.basisFun k (Fin N) i :=
  weightDual (by rw [← map_mul, ← map_one (algebraMap ℚ k)]
                 exact congrArg _ (by exact_mod_cast t.sign_mul_sign))
    t.weight_one_sq fun i => (t.weight_mul_rev ht 1 i).trans (map_intCast (algebraMap ℚ k) _).symm

open QOU.HeckeTemperleyLieb.BraidedTensorPowerAction CategoryTheory in
include hN in
set_option smartUnfolding false in
/-- **The braids of the h-adic Drinfeld category are conjugate to Jimbo's.** `X` is the vector
representation of `so(N)` or `sp(N)` in the category of representations over `k`, with the associativity
and the braiding deformed by the associator. On `X^{⊗(p+2)}` one invertible operator conjugates the
crossings of `X`, read from right to left, to Jimbo's `R`-matrices for `s² = E(c)`. -/
theorem exists_conjugate_braids {M m : ℕ} (hE : FreeAlgebra.algebraMapInv E = 1) (hΦ : AssocU4 M E Φ)
    (hl : (eval (Polynomial.X : Polynomial ℚ) 0 E).coeff 1 ≠ 0) (hm : c ^ m = 0) (hmM : 2 * m ≤ M)
    (hc : c ^ M = 0)
    [Algebra ℚ (UniversalEnvelopingAlgebra k
      (skewAdjointLieSubalgebra (weightForm (unitWeight k t N))))]
    [IsScalarTower ℚ k (UniversalEnvelopingAlgebra k
      (skewAdjointLieSubalgebra (weightForm (unitWeight k t N))))]
    (U : CounitData (formData (vectorDual ht k) (algebraMap ℚ k (-1 / 2)))) (p : ℕ) :
    ∃ W : (Module.End k (TPow k (Fin N → k) (p + 2)))ˣ, ∀ i : Fin (p + 1),
      (show Module.End k (TPow k (Fin N → k) (p + 2)) from
        Rep.revEnd (Rep.formObj (vectorDual ht k) U) (p + 2)
          (crossing (C := Deformed (drinfeld hE hΦ (Rep.infBraiding U) hc))
            (Rep.formObj (vectorDual ht k) U) (p + 1) (flipIdx p i))) * W =
        W * jCross t (halfUnit hE hΦ hc) N p i := by
  obtain ⟨a', -, h⟩ := exists_conjugate ht hN hE hΦ hl hm hmM hc
  obtain ⟨W, hW⟩ := h p
  refine ⟨W, fun i => Eq.trans (congrArg (· * (W : Module.End k (TPow k (Fin N → k) (p + 2)))) ?_)
    (hW i).1⟩
  refine (revEnd_crossing_form (vectorDual ht k) U hE hΦ hc p (flipIdx p i)).trans ?_
  rw [← weightQ_eq]

end Conjugate

end QOU.BraidsAndKnots.HAdicDrinfeld
