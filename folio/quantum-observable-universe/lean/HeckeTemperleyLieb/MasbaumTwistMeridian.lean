import HeckeTemperleyLieb.TLCableLoop
import HeckeTemperleyLieb.TLSemisimpleQuotient
import HeckeTemperleyLieb.TLKauffmanCrossingJonesWenzl
import QCalculus.MasbaumTwistCoefficients

/-!
# The loops of Masbaum's theorem act on an even projector as a power of the twist

Masbaum (2003), Theorem 3.2, expands the power `ω^p` of the twist element as `Σ c_{n,p} Rₙ(z)`, where `z` is
the core of a solid torus. The algebra is in `QCalculus.MasbaumTwistCoefficients`; it starts from the values
of `ω^p` at the nodes `λ_{2m}`. This file derives those values in the Temperley–Lieb algebra, with the Kauffman
crossing `A + A⁻¹ e` and the loop value `-(A² + A⁻²)`. Everything is over a commutative ring.

* `meridian n` : one closed loop around `n + 1` strands. `cap_hopfK` : it is what is left when a strand that goes
  once around `n + 1` others is closed.
* `mul_jw_meridian` : on the Jones–Wenzl projector on `n + 1` strands the loop is the scalar `λ_{n+1}`.
* `curl` : closing one strand through one crossing gives `-A³`. `twist n` : the full twist on `n + 1` strands
  with one curl on every strand. `twist_mul_jw` : on the projector it is the scalar `μ_{n+1}`.
* `omega_mul_jw` : on the projector on `2m` strands, `Σ_{n ≤ N} c_{n,p} Rₙ(loop)` is the `p`-th power of the
  twist, for every integer `p` and every `N ≥ m`.
* `omega_unique` : the `c_{n,p}` are the only coefficients with this property.

No topology is assumed or used: the statements are identities between elements of the Temperley–Lieb algebras.
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.MasbaumMeridian

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.TLHopfRow QOU.HeckeTemperleyLieb.TLMeridian
open QCalculus.MasbaumTwist (br mu lam node coeff)
open Finset

variable {K : Type*} [CommRing K] (A : Kˣ)

/-- `A² + A⁻²`, minus the value of a loop. -/
noncomputable def pd : K := (A : K) ^ 2 + Ring.inverse (A : K) ^ 2

/-- The value `-(A² + A⁻²)` of a loop. -/
noncomputable def kd : K := -(pd A)

/-- The isomorphism `e ↦ -e` between the two sign conventions. -/
noncomputable def flip (n : ℕ) : TLFin K (pd A) n →ₐ[K] TLFin K (kd A) n :=
  lift K (pd A) adjFin (fun i => -e K (kd A) adjFin i)
    (fun i => by rw [neg_mul_neg, e_sq, kd, map_neg, neg_mul, mul_neg])
    (fun i j h => by rw [neg_mul_neg, mul_neg, e_adjacent h])
    (fun i j h => by rw [neg_mul_neg, neg_mul_neg, e_farCommute h])

theorem flip_e {n : ℕ} (i : Fin n) : flip A n (e K (pd A) adjFin i) = -e K (kd A) adjFin i :=
  lift_e _ _ _ _ _ _ _ _

theorem flip_incl (n : ℕ) (x : TLFin K (pd A) n) :
    flip A (n + 1) (incl (pd A) n x) = incl (kd A) n (flip A n x) := by
  have : (flip A (n + 1)).comp (incl (pd A) n) = (incl (kd A) n).comp (flip A n) :=
    hom_ext _ _ _ _ _ fun i => by
      rw [AlgHom.comp_apply, AlgHom.comp_apply, incl_e, flip_e, flip_e, map_neg, incl_e]
  exact congrArg (fun φ => φ x) this

theorem aug_flip (n : ℕ) (x : TLFin K (pd A) n) :
    augmentation K (kd A) adjFin (flip A n x) = augmentation K (pd A) adjFin x := by
  have : (augmentation K (kd A) adjFin).comp (flip A n) = augmentation K (pd A) adjFin :=
    hom_ext _ _ _ _ _ fun i => by
      rw [AlgHom.comp_apply, flip_e, map_neg, augmentation_e, augmentation_e, neg_zero]
  exact congrArg (fun φ => φ x) this

theorem flip_crossing {n : ℕ} (i : Fin n) :
    flip A n (TLPositiveLoop.crossing (pd A) (A : K) i) = TLKauffmanCrossing.crossing (kd A) (A : K) i := by
  rw [TLPositiveLoop.crossing, TLKauffmanCrossing.crossing, map_sub, map_smul, map_smul, map_one, flip_e,
    smul_neg, sub_neg_eq_add]

/-! ## The loop around `n + 1` strands -/

/-- The last of `n + 1` strands going once around the other `n`, with Kauffman crossings. -/
noncomputable def hopfK (n : ℕ) : TLFin K (kd A) n :=
  ((hopfList n).map (TLKauffmanCrossing.crossing (kd A) (A : K))).prod

theorem flip_hopfW (n : ℕ) : flip A n (hopfW (pd A) (A : K) n) = hopfK A n := by
  rw [hopfW, hopfK, map_list_prod, List.map_map]
  congr 1
  exact List.map_congr_left fun i _ => flip_crossing A i

/-- One closed loop around `n + 1` strands. -/
noncomputable def meridian (n : ℕ) : TLFin K (kd A) n := -flip A n (omega (pd A) (A : K) n)

/-- **Closing the strand that goes around.** With `E` the cap and cup on the last two strands,
`E · hopfK · E = meridian · E`. -/
theorem cap_hopfK (n : ℕ) :
    e K (kd A) adjFin (Fin.last (n + 1)) * incl (kd A) (n + 1) (hopfK A (n + 1)) *
        e K (kd A) adjFin (Fin.last (n + 1))
      = incl (kd A) (n + 1) (incl (kd A) n (meridian A n)) * e K (kd A) adjFin (Fin.last (n + 1)) := by
  have h := congrArg (flip A (n + 2)) (cap_hopf (δ := pd A) A.isUnit n)
  rw [map_mul, map_mul, map_mul, flip_e, flip_incl, flip_incl, flip_incl, flip_hopfW] at h
  rw [meridian, map_neg, map_neg, neg_mul]
  rw [neg_mul, neg_mul_neg, mul_neg] at h
  exact h

theorem aug_meridian (n : ℕ) : augmentation K (kd A) adjFin (meridian A n) = lam A (n + 1) := by
  rw [meridian, map_neg, aug_flip, aug_omega (δ := pd A) A.isUnit rfl, Ring.inverse_unit, lam, ← pow_mul, ← pow_mul,
    show 2 * n + 4 = 2 * (n + 1 + 1) by ring]

/-! ## The twist on `n + 1` strands -/

/-- **A curl is `-A³`.** Closing a strand through one crossing. -/
theorem curl {n : ℕ} {i j : Fin n} (h : adjFin i j) :
    e K (kd A) adjFin i * TLKauffmanCrossing.crossing (kd A) (A : K) j * e K (kd A) adjFin i =
      (-(A : K) ^ 3) • e K (kd A) adjFin i := by
  have hB : (A : K) * Ring.inverse (A : K) = 1 := Ring.mul_inverse_cancel _ A.isUnit
  rw [TLKauffmanCrossing.crossing, mul_add, add_mul, mul_smul_comm, mul_one, smul_mul_assoc, e_sq,
    mul_smul_comm, smul_mul_assoc, e_adjacent h, ← Algebra.smul_def, smul_smul, ← add_smul]
  congr 1
  rw [kd, pd]
  linear_combination (-Ring.inverse (A : K)) * hB

/-- The crossing as a unit. -/
noncomputable def crossingU {n : ℕ} (i : Fin n) : (TLFin K (kd A) n)ˣ where
  val := TLKauffmanCrossing.crossing (kd A) (A : K) i
  inv := TLKauffmanCrossing.crossingInv (kd A) (A : K) i
  val_inv := TLKauffmanCrossing.crossing_mul_crossingInv A.isUnit rfl i
  inv_val := TLKauffmanCrossing.crossingInv_mul_crossing A.isUnit rfl i

/-- The framed twist on `n + 1` strands: the full twist, with one curl `-A³` on every strand. -/
noncomputable def twist (n : ℕ) : (TLFin K (kd A) n)ˣ :=
  Units.map (algebraMap K (TLFin K (kd A) n)).toMonoidHom (-A ^ 3) ^ (n + 1) *
    ((List.finRange n).map (crossingU A)).prod ^ (n + 1)

theorem twist_val (n : ℕ) : (twist A n : TLFin K (kd A) n) =
    (-(A : K) ^ 3) ^ (n + 1) • TLKauffmanCrossing.fullTwist (kd A) (A : K) n := by
  have h : ∀ l : List (Fin n), (((l.map (crossingU A)).prod : (TLFin K (kd A) n)ˣ) : TLFin K (kd A) n) =
      (l.map (TLKauffmanCrossing.crossing (kd A) (A : K))).prod := fun l => by
    induction l with
    | nil => rfl
    | cons i l ih => rw [List.map_cons, List.prod_cons, Units.val_mul, ih, List.map_cons, List.prod_cons]; rfl
  rw [twist, Units.val_mul, Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val, h, Algebra.smul_def, map_pow]
  rfl

/-- The augmentation on units. -/
noncomputable def augU (n : ℕ) : (TLFin K (kd A) n)ˣ →* Kˣ :=
  Units.map (augmentation K (kd A) adjFin).toRingHom.toMonoidHom

theorem augU_crossingU {n : ℕ} (i : Fin n) : augU A n (crossingU A i) = A := by
  ext
  change augmentation K (kd A) adjFin (TLKauffmanCrossing.crossing (kd A) (A : K) i) = A
  rw [TLKauffmanCrossing.crossing, map_add, map_smul, map_smul, map_one, augmentation_e, smul_zero, add_zero,
    smul_eq_mul, mul_one]

theorem augU_twist (n : ℕ) : augU A n (twist A n) = mu A (n + 1) := by
  have h1 : augU A n (Units.map (algebraMap K (TLFin K (kd A) n)).toMonoidHom (-A ^ 3)) = -A ^ 3 := by
    ext
    exact (augmentation K (kd A) adjFin).commutes _
  rw [twist, map_mul, map_pow, map_pow, h1, map_list_prod, List.map_map,
    show (augU A n ∘ crossingU A) = fun _ => A from funext fun i => augU_crossingU A i, List.map_const', List.prod_replicate,
    List.length_finRange, mu, neg_pow, ← pow_mul, ← pow_mul, mul_assoc, ← pow_add]
  congr 2
  ring

/-! ## On the projector -/

variable {A}

theorem mul_jw {n : ℕ} (hS : JWSpec (kd A) n) (y : TLFin K (kd A) n) :
    y * jw (kd A) n = augmentation K (kd A) adjFin y • jw (kd A) n :=
  QOU.HeckeTemperleyLieb.TLCable.mul_eq_aug_smul_left hS.2.1 y

/-- **A loop around the projector on `n + 1` strands is the scalar `λ_{n+1}`.** -/
theorem meridian_mul_jw {n : ℕ} (hS : JWSpec (kd A) n) :
    meridian A n * jw (kd A) n = lam A (n + 1) • jw (kd A) n := by
  rw [mul_jw hS, aug_meridian]

/-- **The `p`-th power of the twist on the projector on `n + 1` strands is the scalar `μ_{n+1}^p`.** -/
theorem twist_mul_jw {n : ℕ} (hS : JWSpec (kd A) n) (p : ℤ) :
    ((twist A n ^ p : (TLFin K (kd A) n)ˣ) : TLFin K (kd A) n) * jw (kd A) n =
      ((mu A (n + 1) ^ p : Kˣ) : K) • jw (kd A) n := by
  rw [mul_jw hS, ← augU_twist, ← map_zpow]
  rfl

/-- The Chebyshev number at the loop value is the quantum integer up to sign and the factor `{1}`. -/
theorem qint_kd_mul_br (A : Kˣ) : ∀ k : ℕ, qint (kd A) k * br A 1 = (-1) ^ (k + 1) * br A k
  | 0 => by simp [br]
  | 1 => by simp
  | k + 2 => by
    have hB : ((A : K) ^ 2) * ((↑A⁻¹ : K) ^ 2) = 1 := by
      rw [← mul_pow, Units.mul_inv, one_pow]
    rw [qint_add_two, sub_mul, mul_assoc, qint_kd_mul_br A (k + 1), qint_kd_mul_br A k, kd, pd,
      Ring.inverse_unit]
    unfold br
    simp only [pow_succ (_ ^ 2 : K), pow_succ (-1 : K)]
    linear_combination (-1) ^ k * (((A : K) ^ 2) ^ k - ((↑A⁻¹ : K) ^ 2) ^ k) * (-1) * hB

theorem jwSpec_kd (hA : ∀ n : ℕ, 0 < n → IsUnit (br A n)) (n : ℕ) : JWSpec (kd A) n :=
  jw_spec_of_isUnit _ n fun k _ => by
    refine isUnit_of_mul_isUnit_left (y := br A 1) ?_
    rw [qint_kd_mul_br]
    exact ((isUnit_one.neg).pow _).mul (hA _ (Nat.succ_pos k))

/-! ## Masbaum's combination of loops -/

/-- `Rₙ(z) = ∏_{i<n} (z - λ_{2i})` as a polynomial. -/
noncomputable def rPoly (A : Kˣ) (n : ℕ) : Polynomial K := ∏ i ∈ range n, (Polynomial.X - Polynomial.C (node A i))

/-- `Σ_{k ≤ N} d_k R_k(loop)` around `n + 1` strands. -/
noncomputable def loops (A : Kˣ) (d : ℕ → K) (N n : ℕ) : TLFin K (kd A) n :=
  ∑ k ∈ range (N + 1), d k • Polynomial.aeval (meridian A n) (rPoly A k)

theorem aug_loops (d : ℕ → K) (N n : ℕ) : augmentation K (kd A) adjFin (loops A d N n) =
    ∑ k ∈ range (N + 1), d k * QCalculus.MasbaumTwist.R A k (lam A (n + 1)) := by
  rw [loops, map_sum]
  refine sum_congr rfl fun k _ => ?_
  rw [map_smul, smul_eq_mul, ← Polynomial.aeval_algHom_apply, aug_meridian, rPoly, map_prod]
  simp only [map_sub, Polynomial.aeval_X, Polynomial.aeval_C, Algebra.algebraMap_self, RingHom.id_apply]
  rfl

/-- **Masbaum's Theorem 3.2 on the projectors.** On the Jones–Wenzl projector on `2m` strands (`n + 1 = 2m`),
the combination `Σ_{k ≤ N} c_{k,p} R_k(loop)` is the `p`-th power of the framed twist, for every `N ≥ m`. -/
theorem omega_mul_jw (hA : ∀ n : ℕ, 0 < n → IsUnit (br A n)) (p : ℤ) {m n N : ℕ} (hn : n + 1 = 2 * m)
    (hN : m ≤ N) :
    loops A (fun k => coeff A k p) N n * jw (kd A) n =
      ((twist A n ^ p : (TLFin K (kd A) n)ˣ) : TLFin K (kd A) n) * jw (kd A) n := by
  have hS := jwSpec_kd hA n
  rw [twist_mul_jw hS, mul_jw hS, aug_loops, hn, ← QCalculus.MasbaumTwist.masbaum_coeff_eval hA p m]
  congr 1
  refine (sum_subset (range_mono (Nat.succ_le_succ hN)) fun k _ hk => ?_).symm
  have hk' : m < k := by simpa using hk
  have : QCalculus.MasbaumTwist.R A k (lam A (2 * m)) = 0 :=
    prod_eq_zero (mem_range.2 hk') (sub_self _)
  rw [this, mul_zero]

/-- **Only Masbaum's coefficients do so.** The condition `d 0 = 1` is the case of no strands. -/
theorem omega_unique (hA : ∀ n : ℕ, 0 < n → IsUnit (br A n)) (p : ℤ) (d : ℕ → K) (h0 : d 0 = 1)
    (hd : ∀ m n : ℕ, n + 1 = 2 * m → loops A d m n * jw (kd A) n =
      ((twist A n ^ p : (TLFin K (kd A) n)ˣ) : TLFin K (kd A) n) * jw (kd A) n) (k : ℕ) :
    d k = coeff A k p := by
  refine QCalculus.MasbaumTwist.masbaum_coeff_unique hA p d (fun m => ?_) k
  rcases Nat.eq_zero_or_pos m with rfl | hm
  · simp [h0, QCalculus.MasbaumTwist.R, QCalculus.MasbaumTwist.newtonP, mu]
  · obtain ⟨n, hn⟩ : ∃ n, n + 1 = 2 * m := ⟨2 * m - 1, by omega⟩
    have hS := jwSpec_kd hA n
    have h := congrArg (augmentation K (kd A) adjFin) (hd m n hn)
    rw [twist_mul_jw hS, mul_jw hS, map_smul, map_smul, TLSemisimpleQuotient.aug_jw, aug_loops, hn] at h
    simpa using h

end QOU.HeckeTemperleyLieb.MasbaumMeridian
