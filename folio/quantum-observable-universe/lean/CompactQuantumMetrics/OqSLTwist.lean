import CompactQuantumMetrics.OqSLCrossingStrand
import MathlibExt.DualQuasiBialgebra.CharacterBalancing

/-!
# The full turn of the quantum `SU(k)` strand

`q` and `r` are units of a commutative ring with `r ^ k * q = 1`. The square of the antipode of `O_q(SL_k)` rescales
the generators (`antipode_sq_slx`), `S²(x_ij) = q^(2(i-j)) x_ij`, and the character `x_ij ↦ δ_ij q^(2i-(k-1))`
(letters `0, …, k-1`) gives this rescaling. So the braided category of comodules is balanced (`slBalanced`).

* `strand_twist`: a full turn of the strand is the number `r q^k`, for every `k`.
* `strandForm_antisymmetric_iff` (W2): the volume form of degree `k ≥ 2` is antisymmetric with this turn and with the
  value `-(r q⁻¹)` of a crossing, exactly if `k = 2` or `1 + r q⁻¹` is no zero divisor.

No `q`-integer is inverted, and `q = 1` and roots of unity are included.
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory DualQuasiBialgebra MathlibExt MathlibExt.CriticalPoint Module KoszulPair

namespace QOU.AlgebraicSubstrate.OqMat

open DualQuasiBialgebra.CharacterBalancing

universe u
variable {R : Type u} [CommRing R] (q r : Rˣ) {n : ℕ}

theorem corep_slx : Corep (R := R) (slx R q n) := ⟨sl_comul_x, sl_counit_x⟩

theorem coefficientsSpan_sl : CoefficientsSpan R (OqSL R q n) :=
  coefficientsSpan_of_adjoin (corep_slx q) (adjoin_slx R q n)

/-- `q^(2i)` times the cofactor of the array is the cofactor of the transposed array, up to `q^(2k)`. -/
theorem cofactor_transpose (i k : Fin n) : cofactor q (fun a b => slx R q n b a) i k =
    ((q ^ (2 * (i : ℕ)) * (q ^ (2 * (k : ℕ)))⁻¹ : Rˣ) : R) • cofactor q (slx R q n) k i := by
  have hs : ∀ j : ℕ, signUnit q j * signUnit q j = q ^ (2 * j) := fun j => by
    rw [signUnit, ← mul_pow, neg_mul_neg, ← pow_two, pow_mul]
  rw [cofactor, cofactor, minor_transpose isFRT_slx, smul_smul, ← Units.val_mul]
  congr 2
  rw [← hs, ← hs, mul_inv]
  generalize signUnit q (i : ℕ) = a
  generalize signUnit q (k : ℕ) = b
  rw [show a * a * (b⁻¹ * b⁻¹) * (b * a⁻¹) = a * b⁻¹ * ((a * a⁻¹) * (b⁻¹ * b)) by ac_rfl, mul_inv_cancel,
    inv_mul_cancel, _root_.mul_one, _root_.mul_one]

/-- **The square of the antipode rescales the generators.** -/
theorem antipode_sq_slx (i j : Fin n) : HopfAlgebra.antipode R (HopfAlgebra.antipode R (slx R q n i j)) =
    ((q ^ (2 * (i : ℕ)) * (q ^ (2 * (j : ℕ)))⁻¹ : Rˣ) : R) • slx R q n i j := by
  have h1 : ∀ a b : Fin n, ∑ k : Fin n, (((q ^ (2 * (k : ℕ)) * (q ^ (2 * (a : ℕ)))⁻¹ : Rˣ) : R) • slx R q n k a) *
      HopfAlgebra.antipode R (slx R q n b k) = if a = b then 1 else 0 := fun a b => by
    have h := mul_cofactor (isFRT_slx (R := R) (q := q) (n := n)).transpose a b
    rw [minor_transpose isFRT_slx, det_slx] at h
    have h' : ∀ k : Fin n, (((q ^ (2 * (k : ℕ)) * (q ^ (2 * (a : ℕ)))⁻¹ : Rˣ) : R) • slx R q n k a) *
        HopfAlgebra.antipode R (slx R q n b k) = ((q ^ (2 * (b : ℕ)) * (q ^ (2 * (a : ℕ)))⁻¹ : Rˣ) : R) •
          (slx R q n k a * cofactor q (fun a b => slx R q n b a) k b) := fun k => by
      rw [cofactor_transpose, antipode_slx, smul_mul_assoc, mul_smul_comm, smul_smul, ← Units.val_mul]
      congr 2
      generalize q ^ (2 * (b : ℕ)) = y
      rw [show y * (q ^ (2 * (a : ℕ)))⁻¹ * (q ^ (2 * (k : ℕ)) * y⁻¹) =
        q ^ (2 * (k : ℕ)) * (q ^ (2 * (a : ℕ)))⁻¹ * (y * y⁻¹) by ac_rfl, mul_inv_cancel, _root_.mul_one]
    simp only [h', ← Finset.smul_sum]
    rw [h]
    split_ifs with hab
    · rw [hab, mul_inv_cancel, Units.val_one, one_smul]
    · exact smul_zero _
  have h2 : ∀ a b : Fin n, ∑ k, HopfAlgebra.antipode R (slx R q n k a) *
      HopfAlgebra.antipode R (HopfAlgebra.antipode R (slx R q n b k)) = if a = b then 1 else 0 := fun a b => by
    have h := congrArg (HopfAlgebra.antipode R) ((corep_slx q).antipode_mul b a)
    simp only [map_sum, HopfAlgebra.antipode_mul_antidistrib] at h
    rw [h]; simp only [eq_comm (a := b)]; split_ifs <;> simp [HopfAlgebra.antipode_one]
  exact (array_inv_unique (P := fun a k => ((q ^ (2 * (k : ℕ)) * (q ^ (2 * (a : ℕ)))⁻¹ : Rˣ) : R) • slx R q n k a)
    (X := fun k b => HopfAlgebra.antipode R (slx R q n b k))
    (Q := fun b k => HopfAlgebra.antipode R (HopfAlgebra.antipode R (slx R q n k b))) h1 h2 j i).symm

/-- The weights `q^(2i-(n-1))` of the letters. -/
def weight (n : ℕ) (i : Fin n) : Rˣ := q ^ (2 * (i : ℕ)) * (q ^ (n - 1))⁻¹

theorem prod_weight : ∏ i, ((weight q n i : Rˣ) : R) = 1 := by
  rw [← Units.coe_prod, ← Units.val_one]
  congr 1
  simp only [weight, Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, Fintype.card_fin]
  rw [Finset.prod_pow_eq_pow_sum, ← Finset.mul_sum, Fin.sum_univ_eq_sum_range (fun i => i), mul_comm 2,
    Finset.sum_range_id_mul_two, inv_pow, ← pow_mul, mul_comm (n - 1) n, mul_inv_cancel]

/-- The character `x_ij ↦ δ_ij q^(2i-(n-1))`. -/
noncomputable def weightHom (n : ℕ) : OqSL R q n →ₐ[R] R := torusHom (fun i => (weight q n i : R)) (prod_weight q)

theorem weightHom_slx (i j : Fin n) : weightHom q n (slx R q n i j) = if i = j then (weight q n i : R) else 0 :=
  torusHom_slx _ _ i j

/-- The character gives the square of the antipode. -/
theorem weightHom_sq : GivesAntipodeSq (weightHom q n) := by
  refine givesAntipodeSq_of_adjoin (weightHom q n) (corep_slx q) (adjoin_slx R q n) fun i j => ?_
  have h1 : ∀ x, weightHom q n (slx R q n x j) • HopfAlgebra.antipode R (HopfAlgebra.antipode R (slx R q n i x)) =
      if x = j then ((weight q n j * (q ^ (2 * (i : ℕ)) * (q ^ (2 * (j : ℕ)))⁻¹) : Rˣ) : R) • slx R q n i j else 0 :=
    fun x => by
      rw [weightHom_slx, antipode_sq_slx]
      split_ifs with h
      · rw [h, smul_smul, ← Units.val_mul]
      · rw [zero_smul]
  have h2 : ∀ x, weightHom q n (slx R q n i x) • slx R q n x j = if i = x then (weight q n i : R) • slx R q n i j else 0 :=
    fun x => by
      rw [weightHom_slx]
      split_ifs with h
      · rw [h]
      · rw [zero_smul]
  refine (Finset.sum_congr rfl fun x _ => h1 x).trans (Eq.trans ?_ (Finset.sum_congr rfl fun x _ => h2 x).symm)
  rw [Finset.sum_ite_eq', Finset.sum_ite_eq, ite_eq_left (Finset.mem_univ _), ite_eq_left (Finset.mem_univ _)]
  congr 2
  rw [weight, weight]
  generalize q ^ (2 * (j : ℕ)) = b
  rw [show b * (q ^ (n - 1))⁻¹ * (q ^ (2 * (i : ℕ)) * b⁻¹) = q ^ (2 * (i : ℕ)) * (q ^ (n - 1))⁻¹ * (b * b⁻¹) by ac_rfl,
    mul_inv_cancel, _root_.mul_one]

variable (hr : (r : R) ^ n * q = 1)

theorem crossUnit_left (a b c : OqSL R q n) : (crossUnit q r hr).1 ((a * b) ⊗ₜ c) =
    TensorProduct.lid R R (TensorProduct.map ((crossUnit q r hr).1.lin ∘ₗ TensorProduct.mk R _ _ a)
      ((crossUnit q r hr).1.lin ∘ₗ TensorProduct.mk R _ _ b) (Coalgebra.comul (R := R) c)) := by
  obtain ⟨N, f, g, e⟩ := exists_comul (R := R) c
  rw [e, map_sum, map_sum]
  exact right_apply_mul q r hr c e a b

/-- **The balancing of `O_q(SL_n)`.** -/
noncomputable def slBalancing : Balancing (slQuasitriangular q r hr) :=
  balancing (crossUnit q r hr) (crossUnit_left q r hr) (fun a b c => crossForm_right q r hr a b c)
    (slQuasitriangular q r hr).quasi_comm (isAntipode_sl q) (coefficientsSpan_sl q) (weightHom q n) (weightHom_sq q)

/-- The comodules of `O_q(SL_n)` are a balanced category. -/
@[reducible] noncomputable def slBalanced :
    letI := slBraided q r hr
    BalancedCategory (SLCat R q n) := Comod.balanced (slBalancing q r hr)

theorem weightHom_antipode (i j : Fin n) : weightHom q n (HopfAlgebra.antipode R (slx R q n i j)) =
    if i = j then (((weight q n i)⁻¹ : Rˣ) : R) else 0 := by
  have h := congrArg (weightHom q n) ((corep_slx (R := R) q).antipode_mul i j)
  simp only [map_sum, map_mul, weightHom_slx, mul_ite, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, ite_true] at h
  calc _ = weightHom q n (HopfAlgebra.antipode R (slx R q n i j)) * (weight q n j : R) * ((weight q n j)⁻¹ : Rˣ) := by
        rw [mul_assoc, Units.mul_inv, _root_.mul_one]
    _ = _ := by
        rw [h]; split_ifs with hij
        · rw [map_one, hij, _root_.one_mul]
        · rw [map_zero, zero_mul]

/-- `q^(2j) ∑_{a<j} q^(-2a) (q - q⁻¹) = q^(2j+1) - q`. -/
theorem sum_turn (j : ℕ) : ∑ a ∈ Finset.range j, ((q⁻¹ : Rˣ) : R) ^ (2 * a) * ((q : R) - (q⁻¹ : Rˣ)) =
    q - q * ((q⁻¹ : Rˣ) : R) ^ (2 * j) := by
  have h : (q : R) * (q⁻¹ : Rˣ) = 1 := Units.mul_inv q
  induction j with
  | zero => simp
  | succ j ih =>
    rw [Finset.sum_range_succ, ih]
    linear_combination ((q⁻¹ : Rˣ) : R) ^ (2 * j + 1) * h

/-- Drinfeld's functional `r(S²(a₁), a₂)` on the generators. -/
theorem ups_slx (i j : Fin n) : ups (crossUnit q r hr) (slx R q n) i j =
    if i = j then (r * (q : R) ^ (2 * (i : ℕ) + 1) : R) else 0 := by
  have h : ∀ a : Fin n, form (crossUnit q r hr) (HopfAlgebra.antipode R (HopfAlgebra.antipode R (slx R q n i a)))
      (slx R q n a j) = (q : R) ^ (2 * (i : ℕ)) * ((q⁻¹ : Rˣ) : R) ^ (2 * (a : ℕ)) * crossing q r a j a i := fun a => by
    rw [antipode_sq_slx, map_smul, LinearMap.smul_apply, smul_eq_mul, ← inv_pow, Units.val_mul,
      Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val]
    exact congrArg _ (crossForm_slx q r hr _ _ _ _)
  simp only [ups, h, crossing]
  by_cases hij : i = j
  · subst hij
    have h1 : ∀ a : Fin n, (q : R) ^ (2 * (i : ℕ)) * ((q⁻¹ : Rˣ) : R) ^ (2 * (a : ℕ)) *
        ((if a = i ∧ i = a then (if a = i then (r * q : R) else r) else 0) +
          if True ∧ i = i ∧ a < i then (r * (q - (q⁻¹ : Rˣ)) : R) else 0) =
        (if a = i then (q : R) ^ (2 * (i : ℕ)) * ((q⁻¹ : Rˣ) : R) ^ (2 * (i : ℕ)) * (r * q) else 0) +
          (q : R) ^ (2 * (i : ℕ)) * r * if (a : ℕ) < i then ((q⁻¹ : Rˣ) : R) ^ (2 * (a : ℕ)) * (q - (q⁻¹ : Rˣ)) else 0 :=
      fun a => by
        by_cases ha : a = i
        · subst ha; simp
        · by_cases hl : a < i
          · simp [ha, hl]; ring
          · simp [ha, hl]
    have h2 : ∑ a : Fin n, (if (a : ℕ) < i then ((q⁻¹ : Rˣ) : R) ^ (2 * (a : ℕ)) * ((q : R) - (q⁻¹ : Rˣ)) else 0) =
        q - q * ((q⁻¹ : Rˣ) : R) ^ (2 * (i : ℕ)) := by
      rw [Fin.sum_univ_eq_sum_range (fun a => if a < (i : ℕ) then ((q⁻¹ : Rˣ) : R) ^ (2 * a) * ((q : R) - (q⁻¹ : Rˣ)) else 0),
        ← Finset.sum_filter, ← sum_turn]
      refine Finset.sum_congr (Finset.ext fun a => ?_) fun _ _ => rfl
      have := i.2
      simp only [Finset.mem_filter, Finset.mem_range]; omega
    rw [Finset.sum_congr rfl fun a _ => h1 a, Finset.sum_add_distrib, Finset.sum_ite_eq', ← Finset.mul_sum, h2]
    simp only [Finset.mem_univ, ite_true]
    ring
  · rw [ite_eq_right hij]
    refine Finset.sum_eq_zero fun a _ => ?_
    rw [ite_eq_right (fun h => hij (h.2.trans h.1)), ite_eq_right (fun h => hij h.2.1), add_zero, mul_zero]

/-- **The functional of the twist on the generators** is the number `r q^n` times the counit. -/
theorem slBalancing_slx (i j : Fin n) : (slBalancing q r hr).θ.1 (slx R q n i j) =
    if i = j then (r * (q : R) ^ n : R) else 0 := by
  refine (balancing_θ_corep _ _ _ _ _ _ _ _ (corep_slx q) i j).trans
    ((Finset.sum_congr rfl fun p _ => congrArg₂ (· * ·) (weightHom_antipode q i p) (ups_slx q r hr p j)).trans ?_)
  simp only [mul_ite, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, ite_true, ite_mul, zero_mul]
  split_ifs with hij
  · have hn : n = n - 1 + 1 := by have := i.2; omega
    have h3 : (weight q n i)⁻¹ * q ^ (2 * (i : ℕ) + 1) = q ^ n := by
      conv_rhs => rw [hn]
      rw [weight, mul_inv, inv_inv, pow_succ, pow_succ]
      generalize q ^ (2 * (i : ℕ)) = y
      rw [show y⁻¹ * q ^ (n - 1) * (y * q) = q ^ (n - 1) * q * (y⁻¹ * y) by ac_rfl, inv_mul_cancel, _root_.mul_one]
    have h4 := congrArg (Units.val) h3
    rw [Units.val_mul, Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val] at h4
    rw [← h4, ← hij]; ring
  · rfl

/-- **The full turn of the strand is a number**, `r q^n`. -/
theorem strand_twist :
    letI := slBraided q r hr
    letI := slBalanced q r hr
    BalancedCategory.twist (strand R q n) = ((r * q ^ n : Rˣ) : R) • 𝟙 (strand R q n) := by
  refine Comod.Hom.ext ((Pi.basisFun R (Fin n)).ext fun j => ?_)
  change TensorProduct.rid R _ (TensorProduct.map .id (slBalancing q r hr).θ.1.lin
    (strandρ R q n (Pi.basisFun R (Fin n) j))) = ((r * q ^ n : Rˣ) : R) • Pi.basisFun R (Fin n) j
  rw [strandρ_basis, map_sum, map_sum]
  have h : ∀ i, TensorProduct.rid R _ (TensorProduct.map .id (slBalancing q r hr).θ.1.lin
      (Pi.basisFun R (Fin n) i ⊗ₜ[R] slx R q n i j)) =
        if i = j then ((r * q ^ n : Rˣ) : R) • Pi.basisFun R (Fin n) i else 0 := fun i => by
    rw [TensorProduct.map_tmul, TensorProduct.rid_tmul, LinearMap.id_apply]
    refine (congrArg (· • _) (slBalancing_slx q r hr i j)).trans ?_
    rw [ite_smul, zero_smul, Units.val_mul, Units.val_pow_eq_pow_val]
  rw [Finset.sum_congr rfl fun i _ => h i, Finset.sum_ite_eq', ite_eq_left (Finset.mem_univ j)]

/-- **Antisymmetry (W2)** of the volume form of degree `k = i + 2`, with the full turn `r q^k` and the value `-(r q⁻¹)`
of a crossing: it holds exactly if `k = 2` or `1 + r q⁻¹` is no zero divisor. -/
theorem strandForm_antisymmetric_iff (i : ℕ) (q r : Rˣ) (hr : (r : R) ^ (i + 2) * q = 1) :
    letI := slBraided q r hr
    letI := slBalanced q r hr
    Antisymmetric (strandForm q i) (r * q ^ (i + 2)) (-(r * (q⁻¹ : Rˣ)) : R) ↔
      (0 < i → ∀ c : R, (1 + r * (q⁻¹ : Rˣ) : R) * c = 0 → c = 0) := by
  let := slBraided q r hr
  let := slBalanced q r hr
  constructor
  · intro h hi c hc
    have h1 := h.regular hi (c • 𝟙 _) (by rw [sub_neg_eq_add, smul_smul, hc, zero_smul])
    have h2 := LinearMap.congr_fun (congrArg Comod.Hom.lin h1) (1 : R)
    exact (_root_.mul_one c).symm.trans h2
  · intro h
    exact
      { turn := strand_twist q r hr
        crossing := strandForm_crossing i q r hr
        normalised := by
          have h1 : (-(-(r * q⁻¹))) ^ (i + 1) * (r * q ^ (i + 2)) = r ^ (i + 2) * q := by
            rw [neg_neg, mul_pow, inv_pow, pow_succ r (i + 1), pow_succ q (i + 1)]
            generalize q ^ (i + 1) = y
            rw [show r ^ (i + 1) * y⁻¹ * (r * (y * q)) = r ^ (i + 1) * r * q * (y⁻¹ * y) by ac_rfl, inv_mul_cancel,
              _root_.mul_one]
          have h2 := congrArg Units.val h1
          simp only [Units.val_mul, Units.val_pow_eq_pow_val, Units.val_neg] at h2 ⊢
          exact h2.trans hr
        regular := fun hi f hf => by
          refine Comod.Hom.ext (LinearMap.ext_ring (h hi _ ?_))
          have h1 := LinearMap.congr_fun (congrArg Comod.Hom.lin hf) (1 : R)
          rw [sub_neg_eq_add] at h1
          exact h1 }

end QOU.AlgebraicSubstrate.OqMat
