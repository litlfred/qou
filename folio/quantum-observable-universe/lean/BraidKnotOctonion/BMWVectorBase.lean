import BraidKnotOctonion.BMWVectorFamily
import BraidKnotOctonion.BMWFormalKernel

/-!
# The Brauer representation over the rational numbers

At `s = 1` the `R`-matrix of `so(N)` or `sp(N)` is the flip, and together with the cup and cap of the
form it gives a positive representation over `ℚ` (`brauer`). Every operator over a `ℚ`-algebra `K`
that comes from a nonzero operator over `ℚ` is torsion-free (`eq_zero_of_smul_lift`), for example the
products `e_1 e_0` and `e_0 e_2 ⋯ e_{2k}`.
-/

namespace QOU.KohnoBCD.BMWTensor

open TensorProduct HeckeTemperleyLieb.YangBaxterBraidAction PairExtension RMatrixBraid

universe u

/-- The flip on the strands `i`, `i + 1`. -/
noncomputable def flipS (K : Type*) [CommRing K] (N n i : ℕ) :
    Module.End K (TPow K (Fin N → K) (n + 2)) :=
  strand (TensorProduct.comm K (Fin N → K) (Fin N → K)).toLinearMap n i

/-- The cup and cap of the form with weights `±1` on the strands `i`, `i + 1`. -/
noncomputable def cupS (K : Type*) [CommRing K] (t : VecType) (N n i : ℕ) :
    Module.End K (TPow K (Fin N → K) (n + 2)) :=
  strand (capCup (cupT (t.weight (1 : Kˣ))) (capT (t.weight (1 : Kˣ)))) n i

section Lift

variable {K : Type*} {L : Type*} [CommRing K] [CommRing L] (σ : K →+* L) (N : ℕ) (t : VecType)

lemma weight_one_map (i : Fin N) :
    ((t.weight (1 : Lˣ) i : Lˣ) : L) = σ (t.weight (1 : Kˣ) i : Kˣ) := by
  have := congrArg Units.val (t.weight_map σ (1 : Kˣ) i)
  rwa [map_one] at this

theorem liftEnd_flipS (n i : ℕ) : liftEnd σ N (n + 2) (flipS K N n i) = flipS L N n i := by
  have h := liftEnd_strand (σ := σ) (rMat_map (σ := σ) (N := N) (d := fun _ => 1) (d' := fun _ => 1)
    (fun _ => by simp) 1 1) n i
  rw [map_one, rMat_one, rMat_one] at h
  exact h

theorem liftEnd_cupS (n i : ℕ) : liftEnd σ N (n + 2) (cupS K t N n i) = cupS L t N n i :=
  liftEnd_strand (capCup_map (weight_one_map σ N t)) n i

theorem liftEnd_smul {n : ℕ} (a : K) (x : Module.End K (TPow K (Fin N → K) n)) :
    liftEnd σ N n (a • x) = σ a • liftEnd σ N n x :=
  (eq_liftEnd fun u => by
    rw [LinearMap.smul_apply, LinearMap.smul_apply, liftEnd_incl, map_smulₛₗ]).symm

omit [CommRing K] in
lemma exists_coeff {n : ℕ} {T : Module.End ℚ (TPow ℚ (Fin N → ℚ) n)} (hT : T ≠ 0) :
    ∃ i l, coeffEnd ℚ N n i l T ≠ 0 := by
  by_contra hne
  push_neg at hne
  refine hT ((powBasis ℚ N n).ext fun i => (powBasis ℚ N n).ext_elem fun l => ?_)
  rw [LinearMap.zero_apply, map_zero]
  exact hne i l

/-- An operator that comes from a nonzero operator over `ℚ` is torsion-free. -/
theorem eq_zero_of_smul_lift [Algebra ℚ K] {n : ℕ} {T : Module.End ℚ (TPow ℚ (Fin N → ℚ) n)}
    (hT : T ≠ 0) {a : K} (h : a • liftEnd (algebraMap ℚ K) N n T = 0) : a = 0 := by
  obtain ⟨i, l, hil⟩ := exists_coeff N hT
  have h1 := congrArg (coeffEnd K N n i l) h
  rw [map_smul, coeffEnd_liftEnd, map_zero, smul_eq_mul] at h1
  exact ((IsUnit.mk0 _ hil).map (algebraMap ℚ K)).mul_left_eq_zero.mp h1

/-- An operator congruent modulo a nilpotent `c` to a nonzero operator over `ℚ` is torsion-free. -/
theorem eq_zero_of_smul_near [Algebra ℚ K] {c : K} (hc : IsNilpotent c) {n : ℕ}
    {T : Module.End ℚ (TPow ℚ (Fin N → ℚ) n)} (hT : T ≠ 0) {x : Module.End K (TPow K (Fin N → K) n)}
    (hx : ∃ y, x - liftEnd (algebraMap ℚ K) N n T = c • y) {a : K} (h : a • x = 0) : a = 0 := by
  obtain ⟨y, hy⟩ := hx
  obtain ⟨i, l, hil⟩ := exists_coeff N hT
  have h1 := congrArg (coeffEnd K N n i l) h
  rw [eq_add_of_sub_eq hy, map_smul, map_add, coeffEnd_liftEnd, map_smul, map_zero, smul_eq_mul,
    smul_eq_mul] at h1
  have h2 : IsNilpotent (c * coeffEnd K N n i l y) := (Commute.all _ _).isNilpotent_mul_right hc
  exact (h2.isUnit_add_left_of_commute ((IsUnit.mk0 _ hil).map (algebraMap ℚ K))
    (Commute.all _ _)).mul_left_eq_zero.mp (by rwa [add_comm] at h1)

end Lift

section Near

variable {K : Type u} [CommRing K] {c : K} {N : ℕ}

/-- An operator whose matrix coefficients are multiples of `c` is a multiple of `c`. -/
theorem exists_smul_of_coeff {n : ℕ} {x : Module.End K (TPow K (Fin N → K) n)}
    (h : ∀ i l, ∃ y, coeffEnd K N n i l x = c * y) : ∃ y, x = c • y := by
  choose y hy using h
  refine ⟨(powBasis K N n).constr K fun i => ∑ l, y i l • powBasis K N n l, ?_⟩
  refine (powBasis K N n).ext fun i => (powBasis K N n).ext_elem fun l => ?_
  rw [LinearMap.smul_apply, Module.Basis.constr_basis, map_smul, Finsupp.smul_apply,
    Module.Basis.repr_sum_self, smul_eq_mul]
  exact hy i l

/-- Operators that agree over `K / (c)` agree modulo `c`. -/
theorem near_of_quot {n : ℕ} {x x' : Module.End K (TPow K (Fin N → K) n)}
    (h : liftEnd (Ideal.Quotient.mk (Ideal.span {c})) N n x =
      liftEnd (Ideal.Quotient.mk (Ideal.span {c})) N n x') : ∃ y, x - x' = c • y := by
  refine exists_smul_of_coeff fun i l => ?_
  have h2 := congrArg (coeffEnd _ N n i l) h
  rw [coeffEnd_liftEnd, coeffEnd_liftEnd, Ideal.Quotient.eq, Ideal.mem_span_singleton] at h2
  rw [map_sub]
  exact h2

variable {s : Kˣ} (hs : ∃ y, (s : K) - 1 = c * y) (t : VecType)

include hs in
lemma unit_quot : Units.map (Ideal.Quotient.mk (Ideal.span {c})).toMonoidHom s = 1 := by
  obtain ⟨y, hy⟩ := hs
  refine Units.ext ((Ideal.Quotient.eq (I := Ideal.span {c}) (y := (1 : K))).mpr ?_)
  exact Ideal.mem_span_singleton.mpr ⟨y, hy⟩

include hs in
/-- `Ω ∘ β ≡` its value at `s = 1`. -/
theorem capCup_near (n i : ℕ) : ∃ y, strand (capCup (cupT (t.weight (N := N) s))
    (capT (t.weight s))) n i - cupS K t N n i = c • y := by
  refine near_of_quot ?_
  rw [liftEnd_cupS, cupS, ← unit_quot hs]
  exact liftEnd_strand (capCup_map fun i => congrArg Units.val (t.weight_map _ s i)) n i

include hs in
/-- `Ř ≡` the flip. -/
theorem rMat_near (n i : ℕ) : ∃ y, strand (rMat (s ^ 2 : Kˣ).1 ((s ^ 2)⁻¹ : Kˣ).1
    (t.weight (N := N) s)) n i - flipS K N n i = c • y := by
  refine near_of_quot ?_
  have h := liftEnd_strand (σ := Ideal.Quotient.mk (Ideal.span {c})) (rMat_map
    (d := t.weight (N := N) s) (d' := t.weight (N := N) (Units.map
      (Ideal.Quotient.mk (Ideal.span {c})).toMonoidHom s))
    (fun i => congrArg Units.val (t.weight_map _ s i)) (s ^ 2 : Kˣ).1 ((s ^ 2)⁻¹ : Kˣ).1) n i
  have e1 : Ideal.Quotient.mk (Ideal.span {c}) (s ^ 2 : Kˣ).1 = 1 := by
    have := congrArg Units.val (congrArg (· ^ 2) (unit_quot hs))
    simpa using this
  have e2 : Ideal.Quotient.mk (Ideal.span {c}) ((s ^ 2)⁻¹ : Kˣ).1 = 1 := by
    have := congrArg (Ideal.Quotient.mk (Ideal.span {c})) (s ^ 2).mul_inv
    rwa [map_mul, e1, one_mul, map_one] at this
  rw [e1, e2, rMat_one] at h
  rw [liftEnd_flipS]
  exact h

end Near

section Base

variable {N : ℕ} (t : VecType) (ht : t.Valid N) (hN : N ≠ 0)

include ht hN in
/-- **The Brauer representation over `ℚ` is positive.** -/
theorem brauer (n : ℕ) : ∃ r r' δ : ℚ, PosRep (n + 1) 0 r r' δ (fun i => flipS ℚ N n i)
    (fun i => cupS ℚ t N n i) (powForm (stdForm ℚ N) (n + 2)) := by
  have h := t.isBMW ht (1 : ℚˣ)
  have hd (i : Fin N) : t.weight (1 : ℚˣ) i * t.weight (1 : ℚˣ) i.rev =
      Units.mk0 (t.sign : ℚ) (by cases t <;> norm_num [VecType.sign]) :=
    Units.ext (t.weight_mul_rev ht 1 i)
  let i₀ : Fin N := ⟨0, Nat.pos_of_ne_zero hN⟩
  have key := posRep h hasON_stdForm (adj_rMat _ _ hd) (adj_capCup hd)
    (e i₀ ⊗ₜ e (Fin.rev i₀)) (by
      rw [capCup_apply, if_pos ⟨rfl, Fin.rev_rev i₀⟩]
      exact Units.ne_zero _) n
  simp only [one_pow, inv_one, Units.val_one, sub_self, rMat_one] at key
  exact ⟨_, _, _, key⟩

include hN in
lemma one_ne_zero_pow (n : ℕ) : (1 : Module.End ℚ (TPow ℚ (Fin N → ℚ) n)) ≠ 0 := by
  have : ∀ n, Nonempty (Idx N n) := by
    intro n
    induction n with
    | zero => exact ⟨()⟩
    | succ n ih => exact ih.elim fun i => ⟨(i, ⟨0, Nat.pos_of_ne_zero hN⟩)⟩
  obtain ⟨i⟩ := this n
  exact fun h => (powBasis ℚ N n).ne_zero i (LinearMap.congr_fun h _)

variable {n : ℕ}

include ht hN in
/-- `e_i ≠ 0` over `ℚ`, for `i ≠ 0`. -/
theorem cupS_ne_zero {i : ℕ} (hi : 0 < i) (hin : i < n + 1) : cupS ℚ t N n i ≠ 0 := by
  obtain ⟨r, r', δ, H⟩ := brauer t ht hN n
  intro h
  refine one_ne_zero_pow hN (n + 2) (H.cancel_of_lt hi hin (one_mem _) ?_)
  rw [one_mul, eN, dif_pos hin]; exact h

include ht hN in
/-- `e_1 e_0 ≠ 0` over `ℚ`. -/
theorem cupS_mul_ne_zero (hn : 1 < n + 1) : cupS ℚ t N n 0 * cupS ℚ t N n 1 ≠ 0 := by
  obtain ⟨r, r', δ, H⟩ := brauer t ht hN n
  intro h
  have := H.eee' ⟨0, by omega⟩ ⟨1, hn⟩ rfl
  rw [mul_assoc] at this
  exact cupS_ne_zero t ht hN one_pos hn (this.symm.trans ((congrArg _ h).trans (mul_zero _)))

include ht hN in
/-- `e_0 e_2 ⋯ e_{2k} ≠ 0` over `ℚ`. -/
theorem cups_ne_zero (hn : 1 < n + 1) (k : ℕ) (hk : 2 * k < n + 1) :
    cups (fun i : Fin (n + 1) => cupS ℚ t N n i) k ≠ 0 := by
  obtain ⟨r, r', δ, H⟩ := brauer t ht hN n
  have hmem (k) : cups (fun i : Fin (n + 1) => cupS ℚ t N n i) k ∈
      tower ℚ (fun i : Fin (n + 1) => flipS ℚ N n i) (fun i => cupS ℚ t N n i) (2 * k + 1) := by
    induction k with
    | zero => exact eN_mem (Nat.lt_succ_self 0)
    | succ k ih => exact mul_mem (tower_mono (by omega) ih) (eN_mem (by omega))
  induction k with
  | zero =>
    intro h
    refine cupS_mul_ne_zero t ht hN hn ?_
    rw [cups, eN, dif_pos (Nat.succ_pos n)] at h
    exact (congrArg (· * _) h).trans (zero_mul _)
  | succ k ih =>
    exact fun h => ih (by omega) (H.cancel_of_lt (i := 2 * k + 2) (by omega) (by omega) (hmem k) h)

end Base

end QOU.KohnoBCD.BMWTensor
