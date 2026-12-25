import BraidKnotOctonion.BMWAlgebra
import BraidKnotOctonion.KohnoBCDRMatrixBraid

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The BMW algebra acts on tensor powers

Let `T`, `Ω`, `β` on `V ⊗ V` satisfy the relations `PairExtension.IsBMW`, over any commutative ring
and for any module `V`. Then `t_i ↦ T` and `e_i ↦ Ω ∘ β` on the factors `i, i + 1` define a
representation of the Birman–Murakami–Wenzl algebra on `V^{⊗(n+2)}` (`tensorRep`), with loop value
`δ = β Ω`. For the vector `R`-matrices this gives `soRep` and `spRep`, for every `N`.

The relations on two factors are carried to the factors `i, i + 1` by an algebra homomorphism
(`strandHom`), and those on three factors by `exists_adjacent`.

-- Ref: [wenzl1990] "Quantum groups and subfactors of type B, C, and D"
-/

namespace QOU.KohnoBCD.BMWTensor

open TensorProduct HeckeTemperleyLieb.YangBaxterBraidAction PairExtension RMatrixBraid

universe u

variable {K V : Type u} [CommRing K] [AddCommGroup V] [Module K V]

/-- `c ↦ c` on the factors `i, i + 1`, as an algebra homomorphism. -/
theorem exists_strandHom (n i : ℕ) :
    ∃ φ : Module.End K (V ⊗[K] V) →ₐ[K] Module.End K (TPow K V (n + 2)),
      ∀ c, φ c = strand c n i := by
  induction n with
  | zero => exact ⟨last (TPow K V 0), fun _ => rfl⟩
  | succ n ih =>
    obtain ⟨φ, hφ⟩ := ih
    by_cases h : i = n + 1
    · exact ⟨last (TPow K V (n + 1)), fun c => by rw [strand, if_pos h]; rfl⟩
    · refine ⟨(ext1 V (TPow K V (n + 2))).comp φ, fun c => ?_⟩
      rw [strand, if_neg h, ← hφ]; rfl

/-- `End (V ⊗ V ⊗ V)` acts on the factors `i, i + 1, i + 2`. -/
theorem exists_adjacent {n i : ℕ} (hi : i + 1 ≤ n) :
    ∃ φ : Module.End K ((V ⊗[K] V) ⊗[K] V) →ₐ[K] Module.End K (TPow K V (n + 2)),
      ∀ c, φ (leg12 c) = strand c n i ∧ φ (leg23 c) = strand c n (i + 1) := by
  induction n with
  | zero => omega
  | succ n ih =>
    rcases Nat.lt_or_ge n (i + 1) with h | h
    · obtain rfl : i = n := by omega
      refine ⟨last3 (TPow K V i), fun c => ⟨?_, ?_⟩⟩
      · rw [strand_succ c le_rfl, strand_top]; exact last3_leg12 (TPow K V i) c
      · rw [strand_top]; exact last3_leg23 (TPow K V i) c
    · obtain ⟨φ, hφ⟩ := ih h
      refine ⟨(ext1 V (TPow K V (n + 2))).comp φ, fun c => ⟨?_, ?_⟩⟩
      · rw [strand_succ c (by omega), ← (hφ c).1]; rfl
      · rw [strand_succ c h, ← (hφ c).2]; rfl

variable {q q' r r' : K} {T : Module.End K (V ⊗[K] V)} {Ω : V ⊗[K] V} {β : V ⊗[K] V →ₗ[K] K}

/-- `E = Ω ∘ β`. -/
noncomputable def capCup (Ω : V ⊗[K] V) (β : V ⊗[K] V →ₗ[K] K) : Module.End K (V ⊗[K] V) :=
  LinearMap.toSpanSingleton K _ Ω ∘ₗ β

lemma leg12_capCup (x) : leg12 (capCup Ω β) x = cup1 Ω (cap1 β x) := by
  refine LinearMap.congr_fun (f := leg12 (capCup Ω β)) (g := cup1 Ω ∘ₗ cap1 β)
    (TensorProduct.ext (LinearMap.ext fun y => LinearMap.ext fun t => ?_)) x
  change (β y • Ω) ⊗ₜ t = Ω ⊗ₜ (β y • t)
  exact smul_tmul _ _ _

lemma leg23_capCup (x) : leg23 (capCup Ω β) x = cup2 Ω (cap2 β x) := by
  refine LinearMap.congr_fun (f := leg23 (capCup Ω β)) (g := cup2 Ω ∘ₗ cap2 β)
    (TensorProduct.ext_threefold fun u v t => ?_) x
  change (TensorProduct.assoc K V V V).symm (u ⊗ₜ (β (v ⊗ₜ t) • Ω)) =
    (TensorProduct.assoc K V V V).symm ((β (v ⊗ₜ t) • u) ⊗ₜ Ω)
  rw [smul_tmul]

section Legs

variable (h : IsBMW q q' r r' T Ω β)
include h

lemma three_rel :
    (leg12 T * leg23 T * leg12 T = leg23 T * leg12 T * leg23 T) ∧
    (leg12 (capCup Ω β) * leg23 (capCup Ω β) * leg12 (capCup Ω β) = leg12 (capCup Ω β)) ∧
    (leg23 (capCup Ω β) * leg12 (capCup Ω β) * leg23 (capCup Ω β) = leg23 (capCup Ω β)) ∧
    (leg12 T * leg23 T * leg12 (capCup Ω β) = leg23 (capCup Ω β) * leg12 (capCup Ω β)) ∧
    (leg23 T * leg12 T * leg23 (capCup Ω β) = leg12 (capCup Ω β) * leg23 (capCup Ω β)) ∧
    (leg12 (capCup Ω β) * leg23 T * leg12 T = leg12 (capCup Ω β) * leg23 (capCup Ω β)) ∧
    (leg23 (capCup Ω β) * leg12 T * leg23 T = leg23 (capCup Ω β) * leg12 (capCup Ω β)) ∧
    (leg12 (capCup Ω β) * leg23 T * leg12 (capCup Ω β) = r' • leg12 (capCup Ω β)) ∧
    (leg23 (capCup Ω β) * leg12 T * leg23 (capCup Ω β) = r' • leg23 (capCup Ω β)) := by
  have l1 (x) : leg12 T x = leg1 T x := rfl
  have l2 (x) : leg23 T x = leg2 T x := rfl
  refine ⟨LinearMap.ext h.braid, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    refine LinearMap.ext fun x => ?_ <;>
    simp only [Module.End.mul_apply, LinearMap.smul_apply, leg12_capCup, leg23_capCup, l1, l2,
      h.zig, h.zag, h.leg1_leg2_cup1, h.leg2_leg1_cup2, h.cap1_leg2_leg1, h.cap2_leg1_leg2,
      h.cap1_leg2_cup1, h.cap2_leg1_cup2, map_smul]

lemma two_rel :
    (T * T = 1 + (q - q') • T - ((q - q') * r) • capCup Ω β) ∧
    (T * capCup Ω β = r • capCup Ω β) ∧ (capCup Ω β * T = r • capCup Ω β) ∧
    (capCup Ω β * capCup Ω β = β Ω • capCup Ω β) := by
  have hc (x) : capCup Ω β x = β x • Ω := rfl
  refine ⟨?_, ?_, ?_, ?_⟩ <;> refine LinearMap.ext fun x => ?_ <;>
    simp only [Module.End.mul_apply, LinearMap.smul_apply, LinearMap.add_apply,
      LinearMap.sub_apply, Module.End.one_apply, hc, h.skein, h.map_cup, h.cap_map, map_smul,
      smul_eq_mul] <;> module

/-- **The relations of the BMW algebra on every tensor power.** -/
theorem isBMWRep (n : ℕ) : IsBMWRep (n + 1) (q - q') r r' (β Ω)
    (fun i => strand T n i) (fun i => strand (capCup Ω β) n i) := by
  have far (c d : Module.End K (V ⊗[K] V)) (i j : Fin (n + 1)) (hij : (i : ℕ) + 2 ≤ j) :
      strand c n i * strand d n j = strand d n j * strand c n i :=
    (strand_far c d hij (by omega)).eq
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9⟩ := three_rel h
  obtain ⟨k1, k2, k3, k4⟩ := two_rel h
  have three {x y : Module.End K ((V ⊗[K] V) ⊗[K] V)} (hxy : x = y) (i j : Fin (n + 1))
      (hij : (i : ℕ) + 1 = j) :
      ∃ φ : Module.End K ((V ⊗[K] V) ⊗[K] V) →ₐ[K] Module.End K (TPow K V (n + 2)),
        (∀ c, φ (leg12 c) = strand c n i) ∧ (∀ c, φ (leg23 c) = strand c n j) ∧ φ x = φ y := by
    obtain ⟨φ, hφ⟩ := exists_adjacent (K := K) (V := V) (n := n) (i := i) (by omega)
    exact ⟨φ, fun c => (hφ c).1, fun c => hij ▸ (hφ c).2, by rw [hxy]⟩
  have two {x y : Module.End K (V ⊗[K] V)} (hxy : x = y) (i : Fin (n + 1)) :
      ∃ φ : Module.End K (V ⊗[K] V) →ₐ[K] Module.End K (TPow K V (n + 2)),
        (∀ c, φ c = strand c n i) ∧ φ x = φ y := by
    obtain ⟨φ, hφ⟩ := exists_strandHom (K := K) (V := V) n i
    exact ⟨φ, hφ, by rw [hxy]⟩
  constructor
  case tt_far => exact far T T
  case te_far => exact far T _
  case et_far => exact far _ T
  case ee_far => exact far _ _
  case skein =>
    intro i; obtain ⟨φ, e, H⟩ := two k1 i
    simp only [map_mul, map_add, map_sub, map_smul, map_one] at H
    simpa only [e] using H
  case te =>
    intro i
    obtain ⟨φ, e, H⟩ := two k2 i
    simp only [map_mul, map_smul] at H
    simpa only [e] using H
  case et =>
    intro i
    obtain ⟨φ, e, H⟩ := two k3 i
    simp only [map_mul, map_smul] at H
    simpa only [e] using H
  case ee =>
    intro i
    obtain ⟨φ, e, H⟩ := two k4 i
    simp only [map_mul, map_smul] at H
    simpa only [e] using H
  all_goals intro i j hij
  case braid => obtain ⟨φ, e, e', H⟩ := three h1 i j hij; simpa only [map_mul, e, e'] using H
  case eee => obtain ⟨φ, e, e', H⟩ := three h2 i j hij; simpa only [map_mul, e, e'] using H
  case eee' => obtain ⟨φ, e, e', H⟩ := three h3 i j hij; simpa only [map_mul, e, e'] using H
  case tte => obtain ⟨φ, e, e', H⟩ := three h4 i j hij; simpa only [map_mul, e, e'] using H
  case tte' => obtain ⟨φ, e, e', H⟩ := three h5 i j hij; simpa only [map_mul, e, e'] using H
  case ett => obtain ⟨φ, e, e', H⟩ := three h6 i j hij; simpa only [map_mul, e, e'] using H
  case ett' => obtain ⟨φ, e, e', H⟩ := three h7 i j hij; simpa only [map_mul, e, e'] using H
  case ete =>
    obtain ⟨φ, e, e', H⟩ := three h8 i j hij; simpa only [map_mul, map_smul, e, e'] using H
  case ete' =>
    obtain ⟨φ, e, e', H⟩ := three h9 i j hij; simpa only [map_mul, map_smul, e, e'] using H

/-- **The representation of the BMW algebra** on `V^{⊗(n+2)}`. -/
noncomputable def tensorRep (n : ℕ) :
    BMW (n + 1) (q - q') r r' (β Ω) →ₐ[K] Module.End K (TPow K V (n + 2)) :=
  BMW.lift (isBMWRep h n)

theorem tensorRep_T (n : ℕ) (i : Fin (n + 1)) : tensorRep h n (BMW.T i) = strand T n i :=
  BMW.lift_T _ i

theorem tensorRep_E (n : ℕ) (i : Fin (n + 1)) :
    tensorRep h n (BMW.E i) = strand (capCup Ω β) n i := BMW.lift_E _ i

end Legs

/-- The `so(N)` relations, with `r = q^{1-N}`, written `q · q^{-N}`. -/
theorem so_isBMW (s : Kˣ) (N : ℕ) :
    IsBMW (s ^ 2 : Kˣ).1 ((s ^ 2)⁻¹ : Kˣ).1 ((s ^ 2 : Kˣ).1 * ((s ^ 2)⁻¹ : Kˣ).1 ^ N)
      (((s ^ 2)⁻¹ : Kˣ).1 * (s ^ 2 : Kˣ).1 ^ N)
      (rMat (s ^ 2 : Kˣ).1 ((s ^ 2)⁻¹ : Kˣ).1 (soWeight (N := N) s))
      (cupT (soWeight s)) (capT (soWeight s)) :=
  isBMW _ _ _ _ (Units.mul_inv _) (Units.mul_inv _) (by ring) N (fun _ => rfl) _ (soWeight_rev s)

/-- The `sp(N)` relations, `N` even, with `r = -q^{-1-N}`, written `-q⁻¹ · q^{-N}`. -/
theorem sp_isBMW (s : Kˣ) {N : ℕ} (hN : Even N) :
    IsBMW (s ^ 2 : Kˣ).1 ((s ^ 2)⁻¹ : Kˣ).1 ((-(s ^ 2)⁻¹ : Kˣ).1 * ((s ^ 2)⁻¹ : Kˣ).1 ^ N)
      ((-(s ^ 2) : Kˣ).1 * (s ^ 2 : Kˣ).1 ^ N)
      (rMat (s ^ 2 : Kˣ).1 ((s ^ 2)⁻¹ : Kˣ).1 (spWeight (N := N) s))
      (cupT (spWeight s)) (capT (spWeight s)) :=
  isBMW _ _ _ _ (Units.mul_inv _)
    (by rw [← Units.val_mul, neg_mul_neg, inv_mul_cancel, Units.val_one])
    (by rw [Units.val_neg, Units.val_neg]; ring) N
    (fun h => absurd hN (Nat.not_even_iff_odd.mpr h)) _ (spWeight_rev s)

/-- **The BMW algebra acts on `(K^N)^{⊗(n+2)}` through the `R`-matrix of `so(N)`.** -/
noncomputable def soRep (s : Kˣ) (N n : ℕ) := tensorRep (so_isBMW s N) n

/-- **The BMW algebra acts on `(K^N)^{⊗(n+2)}` through the `R`-matrix of `sp(N)`**, `N` even. -/
noncomputable def spRep (s : Kˣ) {N : ℕ} (hN : Even N) (n : ℕ) := tensorRep (sp_isBMW s hN) n

end QOU.KohnoBCD.BMWTensor
