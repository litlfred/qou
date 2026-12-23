import MathlibExt.QuantumSL2.Contraction

/-!
# The endomorphisms of `V ⊗ V` are spanned by the identity and the cup-cap

Let `H` be an algebra over a commutative ring `R` with elements `a, b, c, d` that satisfy the relations of quantum `SL₂`
with parameter `q`, and let `q⁴ - 1` and `q⁶ - 1` be units. If every endomorphism of `V = R²` is a scalar, then every
endomorphism of `V ⊗ V` is a combination `α • 1 + β • e` of the identity and the cup-cap `e = η ε`, in exactly one way
(`isEnd₂_iff_exists`, `existsUnique_of_isEnd₂`).

The algebra `H` may be a proper quotient of quantum `SL₂`, and no antipode or coproduct on `H` is used.
-/

set_option autoImplicit false

open Matrix

namespace MathlibExt.QuantumSL2

variable {R H : Type*} [CommRing R] [Ring H] [Algebra R H] {q : Rˣ} {a b c d : H}

/-- The volume form `ε = e₀ ⊗ e₁ - q e₁ ⊗ e₀`, as a function on the basis of `V ⊗ V`. -/
def vol (q : Rˣ) (x : Fin 2 × Fin 2) : R := !![0, 1; -(q : R), 0] x.1 x.2

/-- The cup-cap `e = η ε`, the product of the coform and the volume form. -/
def cupCap (q : Rˣ) : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R := fun x y => vol q x * vol q y

theorem Rel.swap (h : Rel q a b c d) : Rel q a c b d where
  ab := h.ac
  ac := h.ab
  bd := h.cd
  cd := h.bd
  bc := h.bc.symm
  ad := h.bc ▸ h.ad
  da := h.bc ▸ h.da

theorem isEnd₂_cupCap (h : Rel q a b c d) : IsEnd₂ (mat a b c d) (cupCap q) := by
  have hq : ((q⁻¹ : Rˣ) : R) * q = 1 := q.inv_mul
  have hl : ∀ i j, ∑ m, ∑ n, vol q (m, n) • (mat a b c d i m * mat a b c d j n) = vol q (i, j) • (1 : H) := fun i j => by
    fin_cases i <;> fin_cases j <;>
      simp only [vol, mat, Fin.sum_univ_two, of_apply, cons_val', cons_val_zero, cons_val_one, cons_val_fin_one,
        Fin.zero_eta, Fin.mk_one, Fin.isValue, h.ab, h.cd, h.ad, h.da, ← h.bc]
    · module
    · module
    · linear_combination (norm := module) -(hq • (b * c))
    · module
  have hr : ∀ k l, ∑ m, ∑ n, vol q (m, n) • (mat a b c d m k * mat a b c d n l) = vol q (k, l) • (1 : H) := fun k l => by
    fin_cases k <;> fin_cases l <;>
      simp only [vol, mat, Fin.sum_univ_two, of_apply, cons_val', cons_val_zero, cons_val_one, cons_val_fin_one,
        Fin.zero_eta, Fin.mk_one, Fin.isValue, h.ac, h.bd, h.ad, h.da, ← h.bc]
    · module
    · module
    · linear_combination (norm := module) -(hq • (b * c))
    · module
  refine isEnd₂_iff.2 fun i j k l => ?_
  calc ∑ m, ∑ n, cupCap q (m, n) (k, l) • (mat a b c d i m * mat a b c d j n)
      = vol q (k, l) • ∑ m, ∑ n, vol q (m, n) • (mat a b c d i m * mat a b c d j n) := by
        simp only [cupCap, Finset.smul_sum, smul_smul, mul_comm (vol q (k, l))]
    _ = vol q (i, j) • ∑ m, ∑ n, vol q (m, n) • (mat a b c d m k * mat a b c d n l) := by
        rw [hl, hr, smul_smul, smul_smul, mul_comm]
    _ = _ := by simp only [cupCap, Finset.smul_sum, smul_smul]

theorem isEnd₂_one (T : Matrix (Fin 2) (Fin 2) H) : IsEnd₂ T (1 : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R) := by
  simp only [IsEnd₂, Matrix.map_one _ (map_zero _) (map_one _), mul_one, one_mul]

theorem IsEnd₂.add {T : Matrix (Fin 2) (Fin 2) H} {Φ Ψ : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R}
    (hΦ : IsEnd₂ T Φ) (hΨ : IsEnd₂ T Ψ) : IsEnd₂ T (Φ + Ψ) := by
  rw [isEnd₂_iff] at *
  intro i j k l
  simp only [Matrix.add_apply, add_smul, Finset.sum_add_distrib, hΦ i j k l, hΨ i j k l]

theorem IsEnd₂.smul {T : Matrix (Fin 2) (Fin 2) H} {Φ : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R}
    (hΦ : IsEnd₂ T Φ) (r : R) : IsEnd₂ T (r • Φ) := by
  rw [isEnd₂_iff] at *
  intro i j k l
  simp only [Matrix.smul_apply, smul_eq_mul, ← smul_smul, ← Finset.smul_sum, hΦ i j k l]

/-- A scalar that kills `b d` and `b a`, and does not distinguish `a²` from `d²`, kills `b` and `c`. -/
theorem Rel.smul_eq_zero (h : Rel q a b c d) (h4 : IsUnit ((q : R) ^ 4 - 1)) {r : R} (h1 : r • (b * d) = 0)
    (h2 : r • (b * a) = 0) (h3 : r • (a * a) = r • (d * d)) : r • b = 0 ∧ r • c = 0 := by
  have hq : ((q⁻¹ : Rˣ) : R) * q = 1 := q.inv_mul
  have h4' : ∀ x : H, ((q : R) ^ 4 - 1) • x = 0 → x = 0 := fun x hx => h4.smul_eq_zero.1 hx
  have e1 : r • b + (r * q) • (b * (b * c)) = 0 := by
    have : r • (b * (a * d)) = 0 := by rw [← mul_assoc, ← smul_mul_assoc, h2, zero_mul]
    rw [h.ad, mul_add, mul_one, mul_smul_comm] at this
    linear_combination (norm := module) this
  have e2 : (r * q) • b + r • (b * (b * c)) = 0 := by
    have : r • (b * (d * a)) = 0 := by rw [← mul_assoc, ← smul_mul_assoc, h1, zero_mul]
    rw [h.da, mul_add, mul_one, mul_smul_comm] at this
    linear_combination (norm := module) (q : R) • this - hq • (r • (b * (b * c)))
  have hb : r • b = 0 := h4' _ (by
    linear_combination (norm := module) ((q : R) ^ 2 + 1) • ((q : R) • e2 - e1))
  have kb : ∀ x y : H, r • (x * b * y) = 0 := fun x y => by
    rw [← smul_mul_assoc, ← mul_smul_comm, hb, mul_zero, zero_mul]
  have e3 : a * a * c = ((q : R) ^ 2) • (c * (a * a)) := by
    rw [mul_assoc, h.ac, mul_smul_comm, ← mul_assoc, h.ac, smul_mul_assoc, smul_smul, pow_two, mul_assoc]
  have e4 : c * (d * d) = ((q : R) ^ 2) • (d * d * c) := by
    rw [← mul_assoc, h.cd, smul_mul_assoc, mul_assoc, h.cd, mul_smul_comm, smul_smul, pow_two, mul_assoc]
  have f1 : r • (a * a * c) = r • (d * d * c) := by rw [← smul_mul_assoc, h3, smul_mul_assoc]
  have f2 : r • (c * (a * a)) = r • (c * (d * d)) := by rw [← mul_smul_comm, h3, mul_smul_comm]
  have e5 : r • (c * (a * a)) = 0 := h4' _ (by
    rw [e3] at f1
    rw [e4] at f2
    linear_combination (norm := module) ((q : R) ^ 2) • f1 - f2 )
  have e6 : r • (c * (a * a) * (d * d)) = r • c := by
    have : c * (a * a) * (d * d) = c + (q : R) • (c * b * c) + (q : R) • (c * a * b * (c * d)) := by
      calc c * (a * a) * (d * d) = c * a * (a * d) * d := by noncomm_ring
        _ = c * (a * d) + (q : R) • (c * a * b * (c * d)) := by
            refine (congrArg (fun x => c * a * x * d) h.ad).trans ?_
            simp only [mul_add, add_mul, mul_smul_comm, smul_mul_assoc, mul_one, mul_assoc]
        _ = _ := by rw [h.ad]; simp only [mul_add, mul_smul_comm, mul_one, mul_assoc]
    rw [this, smul_add, smul_add, smul_comm r, smul_comm r, kb, kb, smul_zero, add_zero, add_zero]
  exact ⟨hb, by rw [← e6, ← smul_mul_assoc, e5, zero_mul]⟩

/-- If the endomorphisms of `V` are the scalars, a scalar as in `Rel.smul_eq_zero` is zero. -/
theorem eq_zero_of_smul_eq_zero
    (hV : ∀ f : Matrix (Fin 2) (Fin 2) R, IsEnd (mat a b c d) f → ∃ r : R, f = r • 1) {r : R}
    (hb : r • b = 0) (hc : r • c = 0) : r = 0 := by
  obtain ⟨t, ht⟩ := hV !![r, 0; 0, 0] (isEnd_of_entries (by simp) (by simp [hb]) (by simp [hc]))
  have h0 := congrFun (congrFun ht 0) 0
  have h1 := congrFun (congrFun ht 1) 1
  simp at h0 h1
  rw [h0, ← h1]

/-- If every endomorphism of `V` is a scalar, then an endomorphism of `V ⊗ V` whose only possibly nonzero entries are the
two that exchange `e₀ ⊗ e₀` and `e₁ ⊗ e₁` is zero. -/
theorem IsEnd₂.corner_eq_zero (h : Rel q a b c d) (h4 : IsUnit ((q : R) ^ 4 - 1))
    (hV : ∀ f : Matrix (Fin 2) (Fin 2) R, IsEnd (mat a b c d) f → ∃ r : R, f = r • 1)
    {Ψ : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R} (hΨ : IsEnd₂ (mat a b c d) Ψ)
    (h0 : ∀ x y, (x, y) ≠ ((1, 1), (0, 0)) → (x, y) ≠ ((0, 0), (1, 1)) → Ψ x y = 0) :
    Ψ (1, 1) (0, 0) = 0 ∧ Ψ (0, 0) (1, 1) = 0 := by
  rw [isEnd₂_iff] at hΨ
  have z : ∀ i j k l : Fin 2, ((i, j), (k, l)) ≠ (((1, 1), (0, 0)) : (Fin 2 × Fin 2) × (Fin 2 × Fin 2)) →
      ((i, j), (k, l)) ≠ (((0, 0), (1, 1)) : (Fin 2 × Fin 2) × (Fin 2 × Fin 2)) → Ψ (i, j) (k, l) = 0 :=
    fun i j k l => h0 (i, j) (k, l)
  have t1 : mat a b c d 0 0 = a := rfl
  have t2 : mat a b c d 0 1 = b := rfl
  have t3 : mat a b c d 1 0 = c := rfl
  have t4 : mat a b c d 1 1 = d := rfl
  have r1 := hΨ 0 1 0 0
  have r2 := hΨ 1 0 0 0
  have r3 := hΨ 1 1 0 0
  have r4 := hΨ 1 1 1 0
  have s1 := hΨ 0 0 1 0
  have s2 := hΨ 0 1 1 1
  have s3 := hΨ 1 0 1 1
  have s4 := hΨ 0 0 1 1
  simp only [Fin.sum_univ_two, t1, t2, t3, t4] at r1 r2 r3 r4 s1 s2 s3 s4
  simp (discharger := decide) only [z, zero_smul, zero_add, add_zero] at r1 r2 r3 r4 s1 s2 s3 s4
  have hr := h.smul_eq_zero h4 r1 r4.symm r3.symm
  have hs := h.swap.smul_eq_zero h4 (r := Ψ (0, 0) (1, 1)) (by rw [h.cd, smul_comm, ← s1, smul_zero]) s3 s4
  exact ⟨eq_zero_of_smul_eq_zero hV hr.1 hr.2, eq_zero_of_smul_eq_zero hV hs.2 hs.1⟩

/-- If `q⁴ - 1` and `q⁶ - 1` are units and every endomorphism of `V` is a scalar, then the endomorphisms of `V ⊗ V` are
the combinations of the identity and the cup-cap. -/
theorem isEnd₂_iff_exists (h : Rel q a b c d) (h4 : IsUnit ((q : R) ^ 4 - 1)) (h6 : IsUnit ((q : R) ^ 6 - 1))
    (hV : ∀ f : Matrix (Fin 2) (Fin 2) R, IsEnd (mat a b c d) f → ∃ r : R, f = r • 1)
    {Φ : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R} :
    IsEnd₂ (mat a b c d) Φ ↔ ∃ α β : R, Φ = α • 1 + β • cupCap q := by
  refine ⟨fun hΦ => ?_, ?_⟩
  swap
  · rintro ⟨α, β, rfl⟩
    exact ((isEnd₂_one _).smul α).add ((isEnd₂_cupCap h).smul β)
  have hq : ((q⁻¹ : Rˣ) : R) * q = 1 := q.inv_mul
  have hS : ∀ f : Matrix (Fin 2) (Fin 2) R, IsEnd (mat a b c d) f → f 0 1 = 0 ∧ f 1 0 = 0 ∧ f 0 0 = f 1 1 := by
    intro f hf
    obtain ⟨r, rfl⟩ := hV f hf
    simp
  have c4 : ∀ x : R, ((q : R) ^ 4 - 1) * x = 0 → x = 0 := fun x hx => h4.mul_right_eq_zero.1 hx
  have c6 : ∀ x : R, ((q : R) ^ 6 - 1) * x = 0 → x = 0 := fun x hx => h6.mul_right_eq_zero.1 hx
  obtain ⟨v1, v2, v3⟩ := hS _ (hΦ.below h (v := fun k l => Φ (0, 1) (k, l) - q * Φ (1, 0) (k, l)) fun _ _ => rfl)
  obtain ⟨w1, w2, w3⟩ := hS _ (hΦ.above h (v := fun k l => Φ (k, l) (0, 1) - q * Φ (k, l) (1, 0)) fun _ _ => rfl)
  obtain ⟨r1, r2, r3⟩ := hS _ (hΦ.traceRight h)
  obtain ⟨l1, l2, l3⟩ := hS _ (hΦ.traceLeft h)
  simp only [of_apply, cons_val', cons_val_zero, cons_val_one, cons_val_fin_one, Fin.sum_univ_two, neg_eq_zero,
    Units.mul_right_eq_zero, one_mul] at v1 v2 v3 w1 w2 w3 r1 r2 r3 l1 l2 l3
  have x1 : Φ (1, 0) (0, 0) = 0 := c6 _ (by linear_combination (q : R) ^ 3 * (l2 - (q : R) ^ 2 * v2) - r2 + (q : R) ^ 2 * w2)
  have x2 : Φ (0, 1) (0, 0) = 0 := by linear_combination v2 + (q : R) * x1
  have x3 : Φ (1, 1) (1, 0) = 0 := by linear_combination l2 - (q : R) ^ 2 * x2
  have x4 : Φ (1, 1) (0, 1) = 0 := by linear_combination w2 + (q : R) * x3
  have y1 : Φ (0, 0) (1, 0) = 0 :=
    c6 _ (by linear_combination (q : R) ^ 3 * (l1 - (q : R) ^ 2 * w1) - r1 + (q : R) ^ 2 * v1)
  have y2 : Φ (0, 0) (0, 1) = 0 := by linear_combination w1 + (q : R) * y1
  have y3 : Φ (1, 0) (1, 1) = 0 := by linear_combination l1 - (q : R) ^ 2 * y2
  have y4 : Φ (0, 1) (1, 1) = 0 := by linear_combination v1 + (q : R) * y3
  have huv : Φ (0, 1) (1, 0) - Φ (1, 0) (0, 1) = 0 := c4 _ (by linear_combination (1 - (q : R) ^ 2) * (v3 + w3))
  have hAD : Φ (0, 0) (0, 0) - Φ (1, 1) (1, 1) = 0 := c4 _ (by linear_combination ((q : R) ^ 2 - 1) * (r3 + l3))
  obtain ⟨β, hβ⟩ : ∃ β : R, β = -(((q⁻¹ : Rˣ) : R) * Φ (0, 1) (1, 0)) := ⟨_, rfl⟩
  have hu : Φ (0, 1) (1, 0) = -(q * β) := by linear_combination (q : R) * hβ - Φ (0, 1) (1, 0) * hq
  have hv : Φ (1, 0) (0, 1) = -(q * β) := by linear_combination hu - huv
  have hZ : Φ (1, 0) (1, 0) - Φ (0, 1) (0, 1) = ((q : R) ^ 2 - 1) * β := by
    linear_combination ((q⁻¹ : Rˣ) : R) * (v3 + hu - (q : R) ^ 2 * hv) -
      (Φ (1, 0) (1, 0) - Φ (0, 1) (0, 1) - ((q : R) ^ 2 - 1) * β) * hq
  have hB : Φ (0, 1) (0, 1) - Φ (0, 0) (0, 0) - β = 0 := c4 _ (by
    linear_combination (1 + (q : R) ^ 2) * (r3 - (q : R) ^ 2 * hAD + hZ))
  have hC : Φ (1, 0) (1, 0) = Φ (0, 0) (0, 0) + (q : R) ^ 2 * β := by linear_combination hZ + hB
  obtain ⟨Ψ, hΨ⟩ : ∃ Ψ, Ψ = Φ + (-Φ (0, 0) (0, 0)) • 1 + (-β) • cupCap q := ⟨_, rfl⟩
  have hE : IsEnd₂ (mat a b c d) Ψ := hΨ ▸ (hΦ.add ((isEnd₂_one _).smul _)).add ((isEnd₂_cupCap h).smul _)
  have h0 : ∀ x y, (x, y) ≠ ((1, 1), (0, 0)) → (x, y) ≠ ((0, 0), (1, 1)) → Ψ x y = 0 := by
    rintro ⟨i, j⟩ ⟨k, l⟩ hx hy
    subst hΨ
    fin_cases i <;> fin_cases j <;> fin_cases k <;> fin_cases l <;>
      simp [cupCap, vol, x1, x2, x3, x4, y1, y2, y3, y4, hu, hv, hC] at hx hy ⊢
    · linear_combination hB
    · ring
    · ring
    · ring
    · linear_combination -hAD
  obtain ⟨hr, hs⟩ := hE.corner_eq_zero h h4 hV h0
  have hz : Ψ = 0 := by
    ext x y
    by_cases hx : (x, y) = ((1, 1), (0, 0))
    · obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 hx; exact hr
    by_cases hy : (x, y) = ((0, 0), (1, 1))
    · obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 hy; exact hs
    exact h0 x y hx hy
  refine ⟨Φ (0, 0) (0, 0), β, ?_⟩
  rw [hz, neg_smul, neg_smul] at hΨ
  rw [← sub_eq_zero, hΨ]
  abel

/-- The coefficients of the identity and the cup-cap are determined by the matrix. -/
theorem eq_of_smul_add_smul_cupCap {x y : R × R}
    (h : x.1 • (1 : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R) + x.2 • cupCap q = y.1 • 1 + y.2 • cupCap q) : x = y := by
  have h0 := congrFun (congrFun h (0, 0)) (0, 0)
  have h1 := congrFun (congrFun h (0, 1)) (0, 1)
  simp [cupCap, vol] at h0 h1
  exact Prod.ext h0 (by simpa [h0] using h1)

/-- An endomorphism of `V ⊗ V` is a combination of the identity and the cup-cap in exactly one way. -/
theorem existsUnique_of_isEnd₂ (h : Rel q a b c d) (h4 : IsUnit ((q : R) ^ 4 - 1)) (h6 : IsUnit ((q : R) ^ 6 - 1))
    (hV : ∀ f : Matrix (Fin 2) (Fin 2) R, IsEnd (mat a b c d) f → ∃ r : R, f = r • 1)
    {Φ : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R} (hΦ : IsEnd₂ (mat a b c d) Φ) :
    ∃! x : R × R, Φ = x.1 • 1 + x.2 • cupCap q := by
  obtain ⟨α, β, e⟩ := (isEnd₂_iff_exists h h4 h6 hV).1 hΦ
  exact ⟨(α, β), e, fun y hy => eq_of_smul_add_smul_cupCap (hy.symm.trans e)⟩

end MathlibExt.QuantumSL2
