import MathlibExt.QuantumCasimir.YangBaxter
import MathlibExt.QuantumCasimir.FiniteType

/-!
# The second coproduct rule, and the hypotheses on the R-matrix for finite type

* `rmat_map`, `rmat_flip`: the R-matrix commutes with maps of algebras, and with the exchange of `E` and `F` and of
  the two factors;
* `rmat_tensor_right`: `R_{ρ,σ⊗τ} = R₁₃ R₁₂`;
* `Good.exists_kills`: for a Cartan matrix of finite type the radical of the form and long words act by `0` on every weight
  module;
* `exists_weightPairing`: for a Cartan matrix of finite type there is `b > 0` such that a `b`-th root of `q` gives a
  pairing on weights.

*Proof of the second coproduct rule.* Exchange of `E` and `F` and of the factors turns it into the first one. ∎

-- Ref: [lusztig1993introduction] Lusztig, "Introduction to Quantum Groups", §4.2, §32.1
-/

open TensorProduct

namespace QuantumWeight

open WordForm

variable {I : Type*} [DecidableEq I] [Fintype I] {A : Type*} [CommRing A] {q : Aˣ}
  {a : I → I → ℤ} {d : I → ℕ}

namespace WeightPairing

variable (κ : WeightPairing q a d)

/-- Exchange of the arguments. -/
def swap : WeightPairing q a d where
  κ μ ν := κ.κ ν μ
  add_left μ μ' ν := κ.add_right ν μ μ'
  add_right μ ν ν' := κ.add_left ν ν' μ
  root_left i ν := κ.root_right ν i
  root_right μ i := κ.root_left i μ

omit [DecidableEq I] [Fintype I] in
lemma neg_neg (μ ν : I → ℤ) : κ.κ (-μ) (-ν) = κ.κ μ ν := by
  have h0 : ∀ ν, κ.κ 0 ν = 1 := fun ν => by
    have h := κ.add_left 0 0 ν
    rw [add_zero] at h
    exact (mul_eq_left.mp h.symm)
  have h0' : ∀ μ, κ.κ μ 0 = 1 := fun μ => by
    have h := κ.add_right μ 0 0
    rw [add_zero] at h
    exact (mul_eq_left.mp h.symm)
  have h1 : κ.κ (-μ) (-ν) * κ.κ μ (-ν) = 1 := by rw [← κ.add_left, neg_add_cancel, h0]
  have h2 : κ.κ μ ν * κ.κ μ (-ν) = 1 := by rw [← κ.add_right, add_neg_cancel, h0']
  exact mul_right_cancel (h1.trans h2.symm)

end WeightPairing

namespace QWt

variable {𝓔₁ 𝓔₂ 𝓔₃ : Type*} [Ring 𝓔₁] [Algebra A 𝓔₁] [Ring 𝓔₂] [Algebra A 𝓔₂] [Ring 𝓔₃] [Algebra A 𝓔₃]

/-! ### Functoriality -/

lemma map_fw {𝓕 : Type*} [Ring 𝓕] [Algebra A 𝓕] {ρ : QWt q a d 𝓔₁} {ρ' : QWt q a d 𝓕} (φ : 𝓔₁ →ₐ[A] 𝓕)
    (hF : ∀ i, φ (ρ.F i) = ρ'.F i) (x : List I →₀ A) : φ (ρ.fw x) = ρ'.fw x := by
  suffices h : φ.toLinearMap ∘ₗ ρ.toPre.fw = ρ'.toPre.fw from LinearMap.congr_fun h x
  refine hom_ext fun w => ?_
  rw [LinearMap.comp_apply, QPre.fw_wd, QPre.fw_wd, AlgHom.toLinearMap_apply, map_list_prod, List.map_map]
  exact congrArg List.prod (List.map_congr_left fun i _ => hF i)

/-- **`R` commutes with maps of algebras.** -/
lemma rmat_map {𝓕 : Type*} [Ring 𝓕] [Algebra A 𝓕] {ρ : QWt q a d 𝓔₁} {ρ' : QWt q a d 𝓕} (φ : 𝓔₁ →ₐ[A] 𝓕)
    (hF : ∀ i, φ (ρ.F i) = ρ'.F i) (hP : ∀ μ, φ (ρ.P μ) = ρ'.P μ) (σ : QWt q a d 𝓔₂)
    (D : DualSystem (bichar q a d)) (κ : WeightPairing q a d) (N : ℕ) :
    Algebra.TensorProduct.map φ (AlgHom.id A 𝓔₂) (rmat ρ σ D κ N) = rmat ρ' σ D κ N := by
  have h1 : Algebra.TensorProduct.map φ (AlgHom.id A 𝓔₂) (theta ρ σ D N) = theta ρ' σ D N := by
    rw [theta, theta, map_sum]
    refine Finset.sum_congr rfl fun n _ => ?_
    rw [thetaL, thetaL, map_sum]
    refine Finset.sum_congr rfl fun w _ => ?_
    rw [map_smul, Algebra.TensorProduct.map_tmul, map_fw φ hF]; rfl
  have h2 : Algebra.TensorProduct.map φ (AlgHom.id A 𝓔₂) (kap ρ σ κ) = kap ρ' σ κ :=
    ext_tP ρ' σ fun μ ν => by
      have h := congrArg (Algebra.TensorProduct.map φ (AlgHom.id A 𝓔₂)) (kap_P ρ σ κ μ ν)
      rw [map_mul, map_smul, Algebra.TensorProduct.map_tmul, hP] at h
      exact h.trans (kap_P ρ' σ κ μ ν).symm
  rw [rmat, map_mul, h1, h2, rmat]

variable {ρ : QWt q a d 𝓔₁} {σ : QWt q a d 𝓔₂} {τ : QWt q a d 𝓔₃} (D : DualSystem (bichar q a d))
  (κ : WeightPairing q a d) {N : ℕ}

/-- **`R` is the same after exchange of `E` and `F` and of the factors.** -/
lemma rmat_flip (hρ : ρ.toPre.Kills N) (hσ : σ.toPre.flip.Kills N)
    (hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i) :
    Algebra.TensorProduct.comm A 𝓔₂ 𝓔₁ (rmat σ.flip ρ.flip D κ.swap N) = rmat ρ σ D κ N := by
  have h2 : Algebra.TensorProduct.comm A 𝓔₂ 𝓔₁ (kap σ.flip ρ.flip κ.swap) = kap ρ σ κ :=
    ext_tP ρ σ fun μ ν => by
      have h := congrArg (Algebra.TensorProduct.comm A 𝓔₂ 𝓔₁) (kap_P σ.flip ρ.flip κ.swap (-ν) (-μ))
      rw [map_mul, map_smul, Algebra.TensorProduct.comm_tmul, flip_P, flip_P, _root_.neg_neg, _root_.neg_neg] at h
      rw [h, kap_P]
      change (((κ.κ (-μ) (-ν))⁻¹ : Aˣ) : A) • _ = _
      rw [κ.neg_neg]
  rw [rmat, map_mul, comm_theta D hρ.rad hσ.rad hs, h2, rmat]

/-! ### The second coproduct rule -/

/-- `R₁₂` in `𝓔₁ ⊗ (𝓔₂ ⊗ 𝓔₃)`. -/
noncomputable def f12 : 𝓔₁ ⊗[A] 𝓔₂ →ₐ[A] 𝓔₁ ⊗[A] (𝓔₂ ⊗[A] 𝓔₃) :=
  Algebra.TensorProduct.map (AlgHom.id A 𝓔₁) Algebra.TensorProduct.includeLeft

/-- `R₁₃` in `𝓔₁ ⊗ (𝓔₂ ⊗ 𝓔₃)`. -/
noncomputable def f13 : 𝓔₁ ⊗[A] 𝓔₃ →ₐ[A] 𝓔₁ ⊗[A] (𝓔₂ ⊗[A] 𝓔₃) :=
  Algebra.TensorProduct.map (AlgHom.id A 𝓔₁) Algebra.TensorProduct.includeRight

/-- `(z ⊗ y) ⊗ x ↦ x ⊗ (y ⊗ z)`. -/
noncomputable def rev3 : (𝓔₃ ⊗[A] 𝓔₂) ⊗[A] 𝓔₁ →ₐ[A] 𝓔₁ ⊗[A] (𝓔₂ ⊗[A] 𝓔₃) :=
  (Algebra.TensorProduct.comm A (𝓔₂ ⊗[A] 𝓔₃) 𝓔₁).toAlgHom.comp
    (Algebra.TensorProduct.map (Algebra.TensorProduct.comm A 𝓔₃ 𝓔₂).toAlgHom (AlgHom.id A 𝓔₁))

lemma rev3_e13 (x : 𝓔₃ ⊗[A] 𝓔₁) :
    rev3 (𝓔₂ := 𝓔₂) (e13 x) = f13 (Algebra.TensorProduct.comm A 𝓔₃ 𝓔₁ x) := by
  suffices h : (rev3 (A := A) (𝓔₂ := 𝓔₂)).comp (e13 (𝓔₁ := 𝓔₃) (𝓔₃ := 𝓔₁)) =
      f13.comp (Algebra.TensorProduct.comm A 𝓔₃ 𝓔₁).toAlgHom from DFunLike.congr_fun h x
  ext y <;> rfl

lemma rev3_e23 (x : 𝓔₂ ⊗[A] 𝓔₁) :
    rev3 (𝓔₃ := 𝓔₃) (e23 x) = f12 (Algebra.TensorProduct.comm A 𝓔₂ 𝓔₁ x) := by
  suffices h : (rev3 (A := A) (𝓔₃ := 𝓔₃)).comp (e23 (𝓔₂ := 𝓔₂) (𝓔₃ := 𝓔₁)) =
      f12.comp (Algebra.TensorProduct.comm A 𝓔₂ 𝓔₁).toAlgHom from DFunLike.congr_fun h x
  ext y <;> rfl

/-- The tensor product satisfies the Serre relations after exchange of `E` and `F` and of the factors. -/
lemma TensorSerre_flip (hT : TensorSerre σ τ) : TensorSerre τ.flip σ.flip := by
  have hE : ∀ i, Algebra.TensorProduct.comm A 𝓔₂ 𝓔₃ (tF σ τ i) = tE τ.flip σ.flip i := fun i => by
    rw [tE, tF, map_add, Algebra.TensorProduct.comm_tmul, Algebra.TensorProduct.comm_tmul, flip_Kz, add_comm]; rfl
  have hF : ∀ i, Algebra.TensorProduct.comm A 𝓔₂ 𝓔₃ (tE σ τ i) = tF τ.flip σ.flip i := fun i => by
    rw [tE, tF, map_add, Algebra.TensorProduct.comm_tmul, Algebra.TensorProduct.comm_tmul, flip_Kz, add_comm,
      _root_.neg_neg]; rfl
  have hs : ∀ (c : Aˣ) (n : ℕ) (x y : 𝓔₂ ⊗[A] 𝓔₃), serre c n x y = 0 →
      serre c n (Algebra.TensorProduct.comm A 𝓔₂ 𝓔₃ x) (Algebra.TensorProduct.comm A 𝓔₂ 𝓔₃ y) = 0 := by
    intro c n x y h
    rw [← map_zero (Algebra.TensorProduct.comm A 𝓔₂ 𝓔₃), ← h, serre, serre, map_sum]
    exact Finset.sum_congr rfl fun r _ => by rw [map_smul, map_mul, map_mul, map_pow, map_pow]
  intro i j hij
  rw [← hE, ← hE, ← hF, ← hF]
  exact ⟨hs _ _ _ _ (hT i j hij).2, hs _ _ _ _ (hT i j hij).1⟩

/-- **`R_{ρ,σ⊗τ} = R₁₃ R₁₂`.** -/
theorem rmat_tensor_right (hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i) (hT : TensorSerre σ τ)
    (hρ : ρ.toPre.Kills N) (hσ : σ.toPre.flip.Kills N) (hτ : τ.toPre.flip.Kills N)
    (hστ : (σ.tensR τ hs hT).toPre.flip.Kills N) :
    rmat ρ (σ.tensR τ hs hT) D κ N = f13 (rmat ρ τ D κ N) * f12 (rmat ρ σ D κ N) := by
  have h1 := rmat_tensor_left (ρ := τ.flip) (σ := σ.flip) (τ := ρ.flip) D κ.swap hs (TensorSerre_flip hT) hτ hσ
    ⟨hρ.rad, hρ.nil⟩
  have h2 := rmat_map (ρ := τ.flip.tensR σ.flip hs (TensorSerre_flip hT)) (ρ' := (σ.tensR τ hs hT).flip)
    (Algebra.TensorProduct.comm A 𝓔₃ 𝓔₂).toAlgHom (fun i => ?_) (fun μ => ?_) ρ.flip D κ.swap N
  · have h3 := congrArg rev3 h1
    rw [map_mul, rev3_e13, rev3_e23, rmat_flip D κ hρ hτ hs, rmat_flip D κ hρ hσ hs] at h3
    rw [← h3, ← rmat_flip D κ hρ hστ hs, ← h2]
    rfl
  · change Algebra.TensorProduct.comm A 𝓔₃ 𝓔₂ (tF τ.flip σ.flip i) = tE σ τ i
    rw [tE, tF, map_add, Algebra.TensorProduct.comm_tmul, Algebra.TensorProduct.comm_tmul, flip_Kz, add_comm,
      _root_.neg_neg]; rfl
  · change Algebra.TensorProduct.comm A 𝓔₃ 𝓔₂ (tP τ.flip σ.flip μ) = tP σ τ (-μ)
    rw [comm_tP]
    refine ext_tP σ τ fun ν l => ?_
    have h := tP_mul' σ.flip τ.flip μ (-ν) (-l)
    rw [flip_P, flip_P, _root_.neg_neg, _root_.neg_neg] at h
    rw [h, tP_mul']
    refine if_congr ⟨fun h => ?_, fun h => ?_⟩ rfl rfl
    · rw [h]; abel
    · rw [← _root_.neg_neg μ, h]; abel

/-! ### Finite type -/

variable (A q a d) in
/-- The hypotheses: finite type, and `q_i − q_i⁻¹` and `[m]_{q_i}`, `m ≠ 0`, are units. -/
structure Good : Prop where
  fin : FinType a d
  off : ∀ i j, i ≠ j → a i j ≤ 0
  del : ∀ i, IsUnit (dl (A := A) q d i)
  int : ∀ i (m : ℤ), m ≠ 0 → IsUnit (qIntZ (A := A) (q ^ d i) m)

lemma Good.serre (h : Good A q a d) (ρ : QWt q a d 𝓔₁) (σ : QWt q a d 𝓔₂) : TensorSerre ρ σ :=
  tensorSerre_quantum ρ σ h.fin h.off h.del h.int

/-- For finite type the radical and long words act by `0`. -/
theorem Good.exists_kills (h : Good A q a d) (ρ : QWt q a d 𝓔₁) :
    ∃ N, ∀ n, N ≤ n → ρ.toPre.Kills n ∧ ρ.toPre.flip.Kills n := by
  obtain ⟨ht, hht⟩ := h.fin.exists_ht
  obtain ⟨N, hN⟩ := ρ.toPre.exists_bound hht
  obtain ⟨N', hN'⟩ := ρ.toPre.flip.exists_bound hht
  refine ⟨max N N', fun n hn => ⟨⟨?_, fun m hm x hx => (hN m (by omega) x hx).1⟩,
    ⟨?_, fun m hm x hx => (hN' m (by omega) x hx).1⟩⟩⟩
  · exact ρ.toPre.fw_eq_zero h.fin.symm h.fin.diag h.int h.del h.fin.exists_pos (N := N)
      (fun n hn x hx => (hN n hn x hx).2) fun n hn x hx => (hN n hn x hx).1
  · exact ρ.toPre.flip.fw_eq_zero h.fin.symm h.fin.diag h.int h.del h.fin.exists_pos (N := N')
      (fun n hn x hx => (hN' n hn x hx).2) fun n hn x hx => (hN' n hn x hx).1

end QWt

/-- **A pairing on weights from a root of `q`.** -/
theorem exists_weightPairing (h : FinType a d) : ∃ b : ℕ, 0 < b ∧ ∀ s : Aˣ, s ^ b = q →
    Nonempty (WeightPairing q a d) := by
  choose b₀ m₀ hb₀ hm₀ using fun k : I => h.exists_solution (Pi.single k 1)
  -- a common denominator, made positive
  let B : ℤ := ∏ k, b₀ k
  have hB : B ≠ 0 := Finset.prod_ne_zero_iff.mpr fun k _ => hb₀ k
  let M : I → I → ℤ := fun k j => B * (∏ l ∈ Finset.univ.erase k, b₀ l) * m₀ k j
  have hM : ∀ k i, ∑ j, a i j * M k j = if i = k then B * B else 0 := fun k i => by
    have e : ∑ j, a i j * M k j = B * (∏ l ∈ Finset.univ.erase k, b₀ l) * ∑ j, a i j * m₀ k j := by
      rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun j _ => by simp only [M]; ring
    rw [e, hm₀, Pi.single_apply]
    split_ifs with hik
    · rw [mul_one, mul_assoc, Finset.prod_erase_mul _ _ (Finset.mem_univ k)]
    · rw [mul_zero, mul_zero]
  have hM' : ∀ i j, ∑ k, a k i * M k j = if j = i then B * B else 0 := fun i j => by
    have h0 : (fun j => ∑ k, a k i * M k j - if j = i then B * B else 0) = 0 := h.eq_zero fun l => by
      simp only [mul_sub, Finset.sum_sub_distrib, Finset.mul_sum, mul_ite, mul_zero, Finset.sum_ite_eq',
        Finset.mem_univ, if_true]
      rw [Finset.sum_comm]
      have e : ∀ k, ∑ j, a l j * (a k i * M k j) = if l = k then a l i * (B * B) else 0 := fun k => by
        have e1 : ∑ j, a l j * (a k i * M k j) = a k i * ∑ j, a l j * M k j := by
          rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun j _ => by ring
        rw [e1, hM]
        split_ifs with hlk
        · rw [hlk]
        · rw [mul_zero]
      simp only [e, Finset.sum_ite_eq, Finset.mem_univ, if_true, sub_self]
    exact sub_eq_zero.mp (congrFun h0 j)
  have hpos : 0 < B * B := mul_self_pos.mpr hB
  refine ⟨(B * B).toNat, by omega, fun s hsq => ?_⟩
  have hsz : ∀ n : ℤ, s ^ (B * B * n) = q ^ n := fun n => by
    rw [zpow_mul, ← hsq]; congr 1
    rw [← zpow_natCast, Int.toNat_of_nonneg hpos.le]
  let F : (I → ℤ) → (I → ℤ) → ℤ := fun μ ν => ∑ k, ∑ j, μ k * M k j * d j * ν j
  refine ⟨⟨fun μ ν => s ^ F μ ν, fun μ μ' ν => ?_, fun μ ν ν' => ?_, fun i ν => ?_, fun μ i => ?_⟩⟩
  · change s ^ F _ _ = s ^ F _ _ * s ^ F _ _
    rw [← zpow_add]
    refine congrArg (s ^ ·) ?_
    simp only [F, ← Finset.sum_add_distrib, Pi.add_apply]
    exact Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun j _ => by ring
  · change s ^ F _ _ = s ^ F _ _ * s ^ F _ _
    rw [← zpow_add]
    refine congrArg (s ^ ·) ?_
    simp only [F, ← Finset.sum_add_distrib, Pi.add_apply]
    exact Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun j _ => by ring
  · have e : F (root a i) ν = B * B * (d i * ν i) := by
      simp only [F, root]
      rw [Finset.sum_comm]
      have e1 : ∀ j, ∑ k, a k i * M k j * d j * ν j = if j = i then B * B * (d i * ν i) else 0 := fun j => by
        rw [← Finset.sum_mul, ← Finset.sum_mul, hM']
        split_ifs with hj
        · rw [hj]; ring
        · ring
      simp only [e1, Finset.sum_ite_eq', Finset.mem_univ, if_true]
    change s ^ F _ _ = _
    rw [e, hsz, zpow_mul, zpow_natCast]
  · have e : F μ (root a i) = B * B * (d i * μ i) := by
      simp only [F, root]
      have e1 : ∀ k, ∑ j, μ k * M k j * d j * a j i = if i = k then B * B * (d i * μ i) else 0 := fun k => by
        have e2 : ∑ j, μ k * M k j * d j * a j i = μ k * d i * ∑ j, a i j * M k j := by
          rw [Finset.mul_sum]
          refine Finset.sum_congr rfl fun j _ => ?_
          linear_combination (μ k * M k j) * h.symm j i
        rw [e2, hM]
        split_ifs with hj
        · rw [hj]; ring
        · ring
      simp only [e1, Finset.sum_ite_eq, Finset.mem_univ, if_true]
    change s ^ F _ _ = _
    rw [e, hsz, zpow_mul, zpow_natCast]

end QuantumWeight
