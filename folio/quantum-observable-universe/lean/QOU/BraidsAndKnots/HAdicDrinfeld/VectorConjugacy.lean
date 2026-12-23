import QOU.BraidsAndKnots.HAdicDrinfeld.VectorKernel
import BraidKnotOctonion.FreeAlgebraReversal

/-!
# Drinfeld's braids for `so(N)` and `sp(N)` are conjugate to Jimbo's `R`-matrices

Bean `qou-kzjb`.

Base ring (§7c): an arbitrary commutative `ℚ`-algebra `k`. Sorry-free.
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld

open QOU.BraidsAndKnots.RationalAssociator QOU.KohnoBCD QOU.KZ.AssociatorLaws
open QOU.KohnoBCD.RMatrixBraid QOU.KohnoBCD.PairExtension QOU.KohnoBCD.BMWTensor
open QOU.KohnoBCD.BMWNilpotent
open HeckeTemperleyLieb.YangBaxterBraidAction (TPow strand ext1 strand_succ)
open scoped TensorProduct

universe u

attribute [local instance 10] ratEnd

variable {k : Type u} [CommRing k] [Algebra ℚ k] {N : ℕ} {t : VecType} {c : k}
  {E Φ : FreeAlgebra ℚ (Fin 2)} {s : kˣ} {a' : k}

/-! ## 1. The representations on more factors -/

variable (k N) in
/-- Operators over `ℚ` as operators over `k`. -/
noncomputable def ratLift (n : ℕ) :
    Module.End ℚ (TPow ℚ (Fin N → ℚ) n) →ₐ[ℚ] Module.End k (TPow k (Fin N → k) n) :=
  (liftEnd (algebraMap ℚ k) N n).toRatAlgHom

lemma ratLift_brauer (p : ℕ) (g : Gen p) : ratLift k N (p + 2) (brauerRep t N p (FreeAlgebra.ι ℚ g)) =
    Sum.elim (fun i : Fin (p + 1) => flipS k N p i) (fun i => cupS k t N p i) g := by
  rw [brauerRep, FreeAlgebra.lift_ι_apply]
  rcases g with i | i
  · exact liftEnd_flipS _ N p i
  · exact liftEnd_cupS _ N t p i

/-- `BMW.lift` on the first generators, in terms of the operators on the first factors. -/
theorem lift_gens {K : Type u} [CommRing K] {z r r' δ : K} {p j : ℕ}
    {T E' : Fin (p + j + 1) → Module.End K (TPow K (Fin N → K) (p + j + 2))}
    (H : IsBMWRep (p + j + 1) z r r' δ T E')
    {T₀ E₀ : Fin (p + 1) → Module.End K (TPow K (Fin N → K) (p + 2))}
    (hk : p + 1 ≤ p + j + 1) (hT : ∀ i, T (Fin.castLE hk i) = up K N p j (T₀ i))
    (hE' : ∀ i, E' (Fin.castLE hk i) = up K N p j (E₀ i)) (x : FreeAlgebra K (Gen p)) :
    BMW.lift H (gens K hk z r r' δ x) = up K N p j (FreeAlgebra.lift K (Sum.elim T₀ E₀) x) := by
  refine AlgHom.congr_fun (φ₁ := (BMW.lift H).comp (gens K hk z r r' δ))
    (φ₂ := (up K N p j).comp (FreeAlgebra.lift K (Sum.elim T₀ E₀))) (FreeAlgebra.hom_ext (funext
      fun g => ?_)) x
  change BMW.lift H (gens K hk z r r' δ (FreeAlgebra.ι K g)) = up K N p j (FreeAlgebra.lift K _
    (FreeAlgebra.ι K g))
  rw [gens, FreeAlgebra.lift_ι_apply, FreeAlgebra.lift_ι_apply]
  rcases g with i | i
  · exact (BMW.lift_T H _).trans (hT i)
  · exact (BMW.lift_E H _).trans (hE' i)

section Data

variable (D : VectorData t c E Φ s a' N)

include D in
lemma smul_vCap_near {A : Type*} [Ring A] [Algebra k A] {S : Subalgebra k A} {x x' : A}
    (h : x - x' ∈ near c (Subalgebra.toSubmodule S)) (hx' : x' ∈ S) :
    a' • x - x' ∈ near c (Subalgebra.toSubmodule S) := by
  simpa only [one_smul] using near_smul (a' := 1) D.near_a h hx'

include D in
/-- Drinfeld's representation is `≡` the Brauer representation modulo `c` times its image. -/
theorem drinfeld_near (p : ℕ) (g : Gen p) :
    drinfeldRep t c E Φ a' N p (FreeAlgebra.ι k g) -
      ratLift k N (p + 2) (brauerRep t N p (FreeAlgebra.ι ℚ g)) ∈
        near c (Subalgebra.toSubmodule (img (ratLift k N (p + 2)) (brauerRep t N p) k)) := by
  set S := img (ratLift k N (p + 2)) (brauerRep t N p) k
  have hg (g) : ratLift k N (p + 2) (brauerRep t N p (FreeAlgebra.ι ℚ g)) ∈ S :=
    Algebra.subset_adjoin ⟨g, rfl⟩
  have hb (i : Fin (p + 1)) : rstrand (flip2 k (Fin N → k)) p i ∈ S := by
    have := hg (Sum.inl ⟨p - i, by omega⟩); rwa [ratLift_brauer] at this
  have he (i : Fin (p + 1)) : rstrand (weightQ (unitWeight k t N)) p i ∈ S := by
    have := hg (Sum.inr ⟨p - i, by omega⟩); rwa [ratLift_brauer] at this
  have key := words_near (c := c) D.hE D.hΦ t.sign S hb he
  rw [drinfeldRep, FreeAlgebra.lift_ι_apply, ratLift_brauer]
  rcases g with i | i
  · have h1 : flipS k N p i = rstrand (flip2 k (Fin N → k)) p (flipIdx p i) :=
      congrArg (strand _ p) (by change (i : ℕ) = p - (p - i); omega)
    change _ - flipS k N p i ∈ _
    rw [h1]; exact (key _).1
  · have h1 : cupS k t N p i = rstrand (weightQ (unitWeight k t N)) p (flipIdx p i) :=
      congrArg (strand _ p) (by change (i : ℕ) = p - (p - i); omega)
    change _ - cupS k t N p i ∈ _
    rw [h1]; exact smul_vCap_near D (key _).2 (he _)

include D in
/-- Jimbo's representation is `≡` the Brauer representation modulo `c`. -/
theorem jimbo_near (p : ℕ) (g : Gen p) : ∃ y, jimboRep t s N p (FreeAlgebra.ι k g) -
    ratLift k N (p + 2) (brauerRep t N p (FreeAlgebra.ι ℚ g)) = c • y := by
  rw [jimboRep, FreeAlgebra.lift_ι_apply, ratLift_brauer]
  rcases g with i | i
  · exact rMat_near D.near_s t p i
  · exact capCup_near D.near_s t p i

end Data

/-! ## 2. The kernel of Jimbo's representation -/

section Kernel

variable (ht : t.Valid N) (hN : N ≠ 0)

include ht in
lemma weight_const {K : Type*} [CommRing K] (s : Kˣ) (i : Fin N) :
    t.weight s i * t.weight s i.rev = Units.map (Int.castRingHom K).toMonoidHom
      ⟨t.sign, t.sign, t.sign_mul_sign, t.sign_mul_sign⟩ :=
  Units.ext ((t.weight_mul_rev ht s i).trans rfl)

include ht in
/-- The transpose of an operator in Jimbo's representation. -/
theorem jimbo_adj {K : Type u} [CommRing K] [Algebra ℚ K] (s : Kˣ) (p : ℕ)
    (x : FreeAlgebra K (Gen p)) : jimboRep t s N p (rev x) = adjOp (jimboRep t s N p x) := by
  refine eq_adjOp (adj_rev _ (fun g => ?_) x)
  rw [jimboRep, FreeAlgebra.lift_ι_apply]
  rcases g with i | i
  · exact adj_strand (adj_rMat _ _ (weight_const ht s)) p i
  · exact adj_strand (adj_capCup (weight_const ht s)) p i

include ht hN in
/-- Rational words whose Brauer operators are dual for the trace. -/
theorem exists_words_dual (p : ℕ) : ∃ (n : ℕ) (w w' : Fin n → FreeAlgebra ℚ (Gen p)),
    (∀ i j, TraceDual.tr (powBasis ℚ N (p + 2)) (brauerRep t N p (w' i * w j)) =
      if i = j then 1 else 0) ∧
    (∀ x, brauerRep t N p x ∈ Submodule.span ℚ (Set.range fun i => brauerRep t N p (w i))) ∧
    (∀ x, brauerRep t N p x ∈ Submodule.span ℚ (Set.range fun i => brauerRep t N p (w' i))) ∧
    IsUnit (∑ i, brauerRep t N p (w i) * brauerRep t N p (w' i)) := by
  letI := revStarRing ℚ (Gen p)
  obtain ⟨r, r', δ, H⟩ := brauer t ht hN p
  exact TraceDual.exists_dual_family (powBasis ℚ N (p + 2)) (powForm (stdForm ℚ N) (p + 2))
    (powForm_powBasis (p + 2)) (brauerRep t N p) (adj_rev _ fun g => by
      rw [brauerRep, FreeAlgebra.lift_ι_apply]
      rcases g with i | i
      exacts [H.adj_t i, H.adj_e i])

variable (D : VectorData t c E Φ s a' N)

omit [Algebra ℚ k] in
include ht in
/-- The Birman–Murakami–Wenzl relations of Jimbo's operators. -/
theorem jimbo_rel (s : kˣ) (n : ℕ) : IsBMWRep (n + 1) ((s ^ 2 : kˣ).1 - ((s ^ 2)⁻¹ : kˣ).1)
    (t.twist N s : kˣ).1 ((t.twist N s)⁻¹ : kˣ).1 (capT (t.weight (N := N) s) (cupT (t.weight s)))
    (fun i => jCross t s N n i) fun i => jCap t s N n i :=
  BMWTensor.isBMWRep (t.isBMW ht s) n

/-- Drinfeld's representation of the Birman–Murakami–Wenzl algebra. -/
noncomputable abbrev bigD (n : ℕ) := BMW.lift (isBMWRep_rev (D.rel n))

/-- Jimbo's representation of the Birman–Murakami–Wenzl algebra. -/
noncomputable abbrev bigJ (s : kˣ) (n : ℕ) := BMW.lift (jimbo_rel ht s n)

theorem bigD_gens {p j : ℕ} (hk : p + 1 ≤ p + j + 1) (x : FreeAlgebra k (Gen p)) :
    bigD D (p + j) (gens k hk _ _ _ _ x) = up k N p j (drinfeldRep t c E Φ a' N p x) :=
  lift_gens _ hk (fun i => ((up_words (Nat.lt_succ_iff.mp i.2) j).1).symm)
    (fun i => by rw [map_smul, (up_words (E := E) (Nat.lt_succ_iff.mp i.2) j).2]; rfl) x

omit [Algebra ℚ k] in
theorem bigJ_gens {p j : ℕ} (hk : p + 1 ≤ p + j + 1) (x : FreeAlgebra k (Gen p)) :
    bigJ ht s (p + j) (gens k hk _ _ _ _ x) = up k N p j (jimboRep t s N p x) :=
  lift_gens _ hk (fun i => (up_strand _ (Nat.lt_succ_iff.mp i.2) j).symm)
    (fun i => (up_strand _ (Nat.lt_succ_iff.mp i.2) j).symm) x

include ht hN D in
/-- **What Jimbo's representation kills, Drinfeld's kills.** -/
theorem drinfeld_eq_zero (p : ℕ) {x : FreeAlgebra k (Gen p)} (hx : jimboRep t s N p x = 0) :
    drinfeldRep t c E Φ a' N p x = 0 := by
  obtain ⟨j, hj⟩ : ∃ j, j = p + 3 := ⟨_, rfl⟩
  have hk : p + 1 ≤ p + j + 1 := by omega
  obtain ⟨r, r', δ, H⟩ := brauer t ht hN (p + j)
  obtain ⟨n, w, w', hd, hw, hw', -⟩ := exists_words_dual ht hN p
  have hbase (x : FreeAlgebra ℚ (Gen p)) : base H hk x = up ℚ N p j (brauerRep t N p x) :=
    lift_gens _ hk (fun i => (up_strand _ (Nat.lt_succ_iff.mp i.2) j).symm)
      (fun i => (up_strand _ (Nat.lt_succ_iff.mp i.2) j).symm) x
  have hspan {u : Fin n → FreeAlgebra ℚ (Gen p)}
      (hu : ∀ x, brauerRep t N p x ∈ Submodule.span ℚ (Set.range fun i => brauerRep t N p (u i)))
      (x) : base H hk x ∈ Submodule.span ℚ (Set.range fun i => base H hk (u i)) := by
    obtain ⟨a, ha⟩ := (Submodule.mem_span_range_iff_exists_fun ℚ).mp (hu x)
    refine (Submodule.mem_span_range_iff_exists_fun ℚ).mpr ⟨a, ?_⟩
    rw [hbase, ← ha, map_sum]
    exact Finset.sum_congr rfl fun i _ => by rw [hbase, map_smul]
  have hind (a : Fin n → ℚ) (ha : ∑ i, a i • base H hk (w i) = 0) : a = 0 := by
    have h1 : ∑ i, a i • brauerRep t N p (w i) = 0 := up_injective hN j (by
      rw [map_zero, ← ha, map_sum]
      exact Finset.sum_congr rfl fun i _ => by rw [hbase, map_smul])
    funext l
    have h2 := congrArg (fun y => TraceDual.tr (powBasis ℚ N (p + 2)) (brauerRep t N p (w' l) * y)) h1
    simpa only [Finset.mul_sum, map_sum, mul_smul_comm, map_smul, ← map_mul, hd, smul_eq_mul, mul_ite,
      mul_one, mul_zero, Finset.sum_ite_eq, Finset.mem_univ, if_true, map_zero] using h2
  -- a functional that detects the cups
  obtain ⟨i, l, hil⟩ := exists_coeff N
    (cups_ne_zero (n := p + j) t ht hN (by omega) (p + 1) (by omega))
  set q := coeffEnd ℚ N (p + j + 2) i l (cups (fun i : Fin (p + j + 1) => cupS ℚ t N (p + j) i) (p + 1))
  let f₀ := q⁻¹ • coeffEnd ℚ N (p + j + 2) i l
  let f := algebraMap ℚ k q⁻¹ • coeffEnd k N (p + j + 2) i l
  have hf (a) : f (ratLift k N (p + j + 2) a) = algebraMap ℚ k (f₀ a) := by
    change algebraMap ℚ k q⁻¹ * coeffEnd k N _ i l (liftEnd _ N _ a) = algebraMap ℚ k (q⁻¹ * _)
    rw [coeffEnd_liftEnd, map_mul]
  -- the congruences
  have hθ (g : Gen p) : bigD D (p + j) (gens k hk _ _ _ _ (FreeAlgebra.ι k g)) -
      ratLift k N (p + j + 2) (base H hk (FreeAlgebra.ι ℚ g)) ∈
        near c (Subalgebra.toSubmodule (img (ratLift k N (p + j + 2)) (base H hk) k)) := by
    obtain ⟨y, hy, hy'⟩ := drinfeld_near D p g
    have h1 (a) : up k N p j (ratLift k N (p + 2) a) = ratLift k N (p + j + 2) (up ℚ N p j a) :=
      (liftEnd_up (algebraMap ℚ k) j a).symm
    refine ⟨up k N p j y, ?_, ?_⟩
    · have h2 : (img (ratLift k N (p + 2)) (brauerRep t N p) k).map (up k N p j) ≤
          img (ratLift k N (p + j + 2)) (base H hk) k := by
        rw [img, AlgHom.map_adjoin]
        refine Algebra.adjoin_mono ?_
        rintro _ ⟨_, ⟨g, rfl⟩, rfl⟩
        exact ⟨g, by
          change ratLift k N (p + j + 2) (base H hk (FreeAlgebra.ι ℚ g)) = _
          rw [hbase]
          exact (h1 _).symm⟩
      exact h2 ⟨y, hy, rfl⟩
    · rw [bigD_gens, hbase, ← h1, ← map_sub, ← hy']
      exact (map_smul (up k N p j) c y).symm
  have hDe (i : Fin (p + j + 1)) : ∃ y, bigD D (p + j) (BMW.E i) -
      ratLift k N (p + j + 2) (cupS ℚ t N (p + j) i) = c • y := by
    obtain ⟨y, -, hy⟩ := drinfeld_near D (p + j) (Sum.inr i)
    refine ⟨y, Eq.trans ?_ hy.symm⟩
    rw [BMW.lift_E, drinfeldRep, FreeAlgebra.lift_ι_apply, brauerRep, FreeAlgebra.lift_ι_apply]
    rfl
  have hJe (i : Fin (p + j + 1)) : ∃ y, bigJ ht s (p + j) (BMW.E i) -
      ratLift k N (p + j + 2) (cupS ℚ t N (p + j) i) = c • y := by
    obtain ⟨y, hy⟩ := jimbo_near D (p + j) (Sum.inr i)
    refine ⟨y, Eq.trans ?_ hy⟩
    rw [BMW.lift_E, jimboRep, FreeAlgebra.lift_ι_apply, brauerRep, FreeAlgebra.lift_ι_apply]
    rfl
  have key := ker_le (k := p + 1) D.nil H (by omega) (ratLift k N (p + j + 2))
    (ratLift k N (p + j + 2)) (bigD D (p + j)) (bigJ ht s (p + j)) hDe hJe (f := f) (f' := f) (f₀ := f₀) hf hf
    (inv_mul_cancel₀ hil) hk (hspan hw) (hspan hw') hind hθ x (by rw [bigJ_gens, hx, map_zero])
  rw [bigD_gens] at key
  exact up_injective hN j (key.trans (map_zero _).symm)

end Kernel

end QOU.BraidsAndKnots.HAdicDrinfeld
