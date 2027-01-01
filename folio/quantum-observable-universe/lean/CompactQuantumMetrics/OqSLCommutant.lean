import CompactQuantumMetrics.OqSLIntegral

/-!
# Every endomorphism of a tensor power of the strand is a combination of crossings

`V` is the module of functions on `n` letters with the coaction of `O_q(SL_n)`, `n = N + 1`, over a
commutative ring over which the functions made from volume tensors split off (`VolumeSplits`).

* `act_projAll_of_isInv`: an invariant function on words is fixed by the projection `projAll`.
* `exists_closing`: for every `M` there is an invariant function `Ω` on `M + L` letters, made of nested
  volume tensors, whose weighted contraction with itself over the first `L` letters is a unit multiple of
  the identity of `V^{⊗M}`.
* `mem_BB_of_comm`: an endomorphism `X` of `V^{⊗M}` that commutes with the coaction is a combination of
  crossings. For `1 ⊗ X` maps `Ω` to an invariant function, so `(1 ⊗ X) Ω Ωᵗ` is a combination of crossings, and its
  partial trace is a unit multiple of `X`.
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqMat.WordTower

open Finset

section Words

variable {n m M N : ℕ} {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- A function on words that the coaction fixes. -/
def IsInv (y : Fin n → Fin n → A) (v : W n M → R) : Prop := ∀ c, coa y v c = v c • (1 : A)

theorem strands_snoc (y : Fin n → Fin n → A) (σ τ : W n m) (a b : Fin n) :
    strands y (Fin.snoc (α := fun _ => Fin n) σ a) (Fin.snoc (α := fun _ => Fin n) τ b) = strands y σ τ * y a b := by
  rw [strands, List.ofFn_succ', List.prod_concat]
  simp only [Fin.snoc_castSucc, Fin.snoc_last]
  rfl

theorem strands_append (y : Fin n → Fin n → A) (σ τ : W n m) (σ' τ' : W n M) :
    strands y (Fin.append σ σ') (Fin.append τ τ') = strands y σ τ * strands y σ' τ' := by
  have h : (fun k => y (Fin.append σ σ' k) (Fin.append τ τ' k)) =
      Fin.append (fun k => y (σ k) (τ k)) fun k => y (σ' k) (τ' k) := by
    funext k
    refine Fin.addCases (fun i => ?_) (fun i => ?_) k <;> simp
  rw [strands, h, List.ofFn_fin_append, List.prod_append]; rfl

theorem sum_snoc {B : Type*} [AddCommMonoid B] (f : W n (m + 1) → B) :
    ∑ c, f c = ∑ σ : W n m, ∑ a, f (Fin.snoc (α := fun _ => Fin n) σ a) := by
  rw [← (Fin.snocEquiv fun _ : Fin (m + 1) => Fin n).sum_comp f, Fintype.sum_prod_type, sum_comm]; rfl

theorem sum_append {B : Type*} [AddCommMonoid B] (f : W n (m + M) → B) :
    ∑ c, f c = ∑ σ : W n m, ∑ τ : W n M, f (Fin.append σ τ) := by
  rw [← (Fin.appendEquiv m M).sum_comp f, Fintype.sum_prod_type]; rfl

theorem ptk_upk_mul (q : Rˣ) : ∀ (k : ℕ) (X : Op R n m) (Z : Op R n (m + k)), ptk q k (upk k X * Z) = X * ptk q k Z
  | 0, _, _ => rfl
  | k + 1, X, Z => by
    change ptk q k (pt q (up (upk k X) * Z)) = X * ptk q k (pt q Z)
    rw [pt_up_mul, ptk_upk_mul q k]

/-- Endomorphisms that commute with the coaction keep invariant functions. -/
theorem IsInv.act_upk {y : Fin n → Fin n → A} {X : Op R n m}
    (hX : ∀ c d, ∑ e, ker X c e • strands y e d = ∑ e, ker X e d • strands y c e) {k : ℕ} {v : W n (m + k) → R}
    (hv : IsInv y v) : IsInv y (act (upk k X) v) := by
  refine forall_app.2 fun σ c => ?_
  rw [WordTower.act_upk]
  have h1 : coa y (act (upk k X) v) (app k σ c) =
      ∑ τ, ∑ f, v (app k τ f) • (strands y σ τ * ∑ e, ker X e f • strands y c e) := by
    rw [coa, sum_app]
    refine sum_congr rfl fun τ _ => ?_
    simp only [WordTower.act_upk]
    simp only [strands_app, act, mul_sum, smul_sum, sum_smul]
    rw [sum_comm]
    refine sum_congr rfl fun f _ => sum_congr rfl fun e _ => ?_
    rw [mul_smul_comm, smul_smul, smul_eq_mul, mul_comm]
  have h2 : ∑ e, ker X c e • coa y v (app k σ e) =
      ∑ τ, ∑ f, v (app k τ f) • (strands y σ τ * ∑ e, ker X c e • strands y e f) := by
    simp only [coa, sum_app, strands_app, smul_sum, mul_sum]
    rw [sum_comm]
    refine sum_congr rfl fun τ _ => ?_
    rw [sum_comm]
    refine sum_congr rfl fun f _ => sum_congr rfl fun e _ => ?_
    rw [mul_smul_comm, smul_comm]
  rw [h1]
  simp only [← hX]
  rw [← h2, act, sum_smul]
  exact sum_congr rfl fun e _ => by rw [hv, smul_assoc]

end Words

section Splits

variable {M N : ℕ} {R : Type*} [CommRing R] {q : Rˣ} (h : VolumeSplits R q N)

local notation "𝓎" => slx R q (N + 1)

/-- An invariant function is fixed by the projection. -/
theorem act_projAll_of_isInv {v : W (N + 1) M → R} (hv : IsInv 𝓎 v) : act (projAll h M) v = v := by
  funext c
  have h1 := congrArg (integral h) (hv c)
  rw [coa, map_sum, map_smul, integral_one, smul_eq_mul, mul_one] at h1
  rw [← h1]
  refine sum_congr rfl fun e _ => ?_
  rw [map_smul, smul_eq_mul, smul_eq_mul, mul_comm]
  exact congrArg _ (integral_strandProd h c e).symm

include h in
/-- The product of two invariant functions, as an endomorphism, is a combination of crossings. -/
theorem ofKer_mem_BB {v u : W (N + 1) M → R} (hv : IsInv 𝓎 v) (hu : IsInv 𝓎 u) :
    (ofKer fun c d => v c * u d) ∈ BB (N + 1) q M := by
  have h1 := act_projAll_of_isInv h hv
  have h2 := act_projAll_of_isInv h hu
  by_cases hM : (N + 1) ∣ M
  · obtain ⟨j, rfl⟩ := hM
    rw [projAll_mul] at h1 h2
    obtain ⟨X, hX, h3⟩ := h1 ▸ proj_mem h v
    obtain ⟨Y, hY, h4⟩ := h2 ▸ proj_mem h u
    have h5 : (ofKer fun c d => v c * u d) = X * (ofKer fun c d => volPow q j c * volPow q j d) * tr Y := by
      refine ker_ext fun c d => ?_
      rw [ker_mul, ker_ofKer, ← h3, ← h4]
      simp only [ker_mul, ker_ofKer, ker_tr, act, smul_eq_mul, sum_mul, mul_sum]
      exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring
    rw [h5]
    exact mul_mem (mul_mem hX (volPow_mul_mem h.units j)) (transpose_mem_BB q hY)
  · rw [projAll_eq_zero h hM] at h1
    have h3 : (ofKer fun c d => v c * u d) = (0 : Op R (N + 1) M) := ker_ext fun c d => by
      rw [ker_ofKer, ← h1]; simp [act]
    rw [h3]; exact zero_mem _

/-- The volume tensor with its last letter apart. -/
def volLast (q : Rˣ) (σ : W (N + 1) N) (a : Fin (N + 1)) : R := vol q (Fin.snoc (α := fun _ => Fin (N + 1)) σ a)

include h in
theorem coa_volLast (σ : W (N + 1) N) (a : Fin (N + 1)) :
    ∑ τ, ∑ b, volLast q τ b • (strands 𝓎 σ τ * 𝓎 a b) = volLast q σ a • (1 : OqSL R q (N + 1)) := by
  have h1 := coa_vol isFRT_slx h.units det_slx (Fin.snoc (α := fun _ => Fin (N + 1)) σ a)
  rw [coa, sum_snoc] at h1
  simpa only [strands_snoc, volLast] using h1

include h in
/-- The weighted contraction of two volume tensors over all letters but the last. -/
theorem exists_contract : ∃ κ : R, IsUnit κ ∧ ∀ a b : Fin (N + 1),
    ∑ σ : W (N + 1) N, (∏ i, wt q (σ i)) * (volLast q σ a * volLast q σ b) = if a = b then κ else 0 := by
  let v : W (N + 1) (1 + N) → R := fun c => volLast q (hd N c) (tl N c 0)
  have hv : ∀ σ a, v (app N σ fun _ => a) = volLast q σ a := fun σ a => by simp only [v, hd_app, tl_app]
  have hinv : IsInv 𝓎 v := by
    refine forall_app.2 fun σ c => ?_
    obtain ⟨a, rfl⟩ : ∃ a, c = fun _ => a := ⟨c 0, funext fun i => by rw [Subsingleton.elim i 0]⟩
    rw [hv, ← coa_volLast h, coa, sum_app]
    refine sum_congr rfl fun τ _ => ?_
    rw [← (Equiv.funUnique (Fin 1) (Fin (N + 1))).symm.sum_comp]
    refine sum_congr rfl fun b _ => ?_
    change v (app N τ fun _ => b) • _ = _
    rw [hv, strands_app]
    congr 2
    simp [strands]
  have h1 := ptk_mem (q := q) N (ofKer_mem_BB h hinv hinv)
  have h2 : ptk q N (ofKer fun c d => v c * v d) ∈ (⊥ : Subalgebra R (Op R (N + 1) 1)) := by
    have h0 : B (R := R) (N + 1) q 0 = ⊥ := by simp [B]
    exact h0 ▸ h1
  obtain ⟨κ, hκ⟩ := Algebra.mem_bot.1 h2
  have h3 : ∀ a b : Fin (N + 1),
      ∑ σ : W (N + 1) N, (∏ i, wt q (σ i)) * (volLast q σ a * volLast q σ b) = if a = b then κ else 0 := fun a b => by
    have h4 := congrArg (ker · (fun _ => a) fun _ => b) hκ
    simp only [ptk_apply, ker_ofKer, hv, Algebra.algebraMap_eq_smul_one, ker_smul, ker_one] at h4
    rw [← h4]
    have : ((fun _ : Fin 1 => a) = fun _ => b) ↔ a = b := ⟨fun h => congrFun h 0, fun h => by rw [h]⟩
    simp [this]
  refine ⟨κ, ?_, h3⟩
  have h5 : (∑ a : Fin (N + 1), wt q a) * κ =
      (∏ i : Fin (N + 1), wt q i) * ∑ τ : W (N + 1) (N + 1), vol (R := R) q τ * vol q τ := by
    rw [mul_sum, sum_snoc, sum_comm, sum_mul]
    refine sum_congr rfl fun a _ => ?_
    have h6 := h3 a a
    rw [ite_eq_left rfl] at h6
    rw [← h6, mul_sum]
    refine sum_congr rfl fun σ _ => ?_
    have h7 := prod_wt_mul_vol (R := R) q (Fin.snoc (α := fun _ => Fin (N + 1)) σ a)
    rw [Fin.prod_univ_castSucc] at h7
    simp only [Fin.snoc_castSucc, Fin.snoc_last] at h7
    rw [volLast]
    linear_combination (vol q (Fin.snoc (α := fun _ => Fin (N + 1)) σ a)) * h7
  exact isUnit_of_mul_isUnit_right (h5 ▸ (isUnit_prod_wt q).mul (isUnit_sum_vol_sq h.units))

include h in
/-- **Nested volume tensors close `V^{⊗M}`.** -/
theorem exists_closing : ∀ M : ℕ, ∃ (L : ℕ) (Ω : W (N + 1) (M + L) → R) (κ : R), IsUnit κ ∧ IsInv 𝓎 Ω ∧
    ∀ c d : W (N + 1) M, ∑ ρ : W (N + 1) L, (∏ i, wt q (ρ i)) * (Ω (app L ρ c) * Ω (app L ρ d)) = if c = d then κ else 0 := by
  intro M
  induction M with
  | zero =>
    refine ⟨0, fun _ => 1, 1, isUnit_one, fun c => ?_, fun c d => ?_⟩
    · refine (Fintype.sum_unique (ι := W (N + 1) 0) _).trans rfl
    · rw [ite_eq_left (Subsingleton.elim c d)]; simp
  | succ M ih =>
    obtain ⟨L, Ω, κ, hκ, hΩ, hc⟩ := ih
    obtain ⟨κ', hκ', hc'⟩ := exists_contract h
    let Ω' : W (N + 1) (M + 1 + (L + N)) → R := fun w =>
      volLast q (fun i => hd (L + N) w (Fin.natAdd L i)) (tl (L + N) w 0) *
        Ω (app L (fun i => hd (L + N) w (Fin.castAdd N i)) (Fin.tail (tl (L + N) w)))
    have hΩ' : ∀ ρ σ a c, Ω' (app (L + N) (Fin.append ρ σ) (con a c)) = volLast q σ a * Ω (app L ρ c) := fun ρ σ a c => by
      simp only [Ω', hd_app, tl_app, Fin.append_left, Fin.append_right]; rfl
    refine ⟨L + N, Ω', κ * κ', hκ.mul hκ', ?_, ?_⟩
    · refine forall_app.2 fun ρσ c => ?_
      obtain ⟨⟨ρ, σ⟩, rfl⟩ := (Fin.appendEquiv L N).surjective ρσ
      obtain ⟨a, c, rfl⟩ : ∃ k J, c = con k J := ⟨_, _, (con_self_tail c).symm⟩
      change coa _ _ (app (L + N) (Fin.append ρ σ) (con a c)) = Ω' (app (L + N) (Fin.append ρ σ) (con a c)) • _
      rw [hΩ', coa, sum_app, sum_append, mul_smul, ← hΩ, coa, sum_app, smul_sum]
      refine sum_congr rfl fun ρ' _ => ?_
      simp only [sum_con, hΩ', strands_app, strands_append, strands_con, smul_sum]
      have h1 : ∀ c', volLast q σ a • Ω (app L ρ' c') • (strands 𝓎 ρ ρ' * strands 𝓎 c c') =
          ∑ τ, ∑ b, (volLast q τ b * Ω (app L ρ' c')) • (strands 𝓎 ρ ρ' * strands 𝓎 σ τ * (𝓎 a b * strands 𝓎 c c')) := fun c' => by
        have h2 := congrArg (fun z => Ω (app L ρ' c') • (strands 𝓎 ρ ρ' * (z * strands 𝓎 c c'))) (coa_volLast h σ a)
        simp only [sum_mul, mul_sum, smul_sum, smul_mul_assoc, one_mul, mul_smul_comm] at h2
        rw [smul_comm, ← h2]
        refine sum_congr rfl fun τ _ => sum_congr rfl fun b _ => ?_
        rw [smul_smul, mul_comm (Ω _)]
        simp only [mul_assoc]
      simp only [h1]
      refine (sum_congr rfl fun τ _ => sum_comm).trans (sum_comm.trans ?_)
      rfl
    · refine forall_con.2 fun a c => forall_con.2 fun b d => ?_
      rw [sum_append]
      simp only [hΩ', Fin.prod_univ_add, Fin.append_left, Fin.append_right, con_inj]
      have h1 := congrArg₂ (· * ·) (hc c d) (hc' a b)
      simp only [sum_mul_sum] at h1
      refine Eq.trans ?_ (h1.trans ?_)
      · exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring
      · by_cases h2 : a = b <;> by_cases h3 : c = d <;> simp [h2, h3]

include h in
/-- **The commutant of the coaction on `V^{⊗M}` is the algebra of crossings.** -/
theorem mem_BB_of_comm {X : Op R (N + 1) M}
    (hX : ∀ c d, ∑ e, ker X c e • strands 𝓎 e d = ∑ e, ker X e d • strands 𝓎 c e) : X ∈ BB (N + 1) q M := by
  obtain ⟨L, Ω, κ, hκ, hΩ, hc⟩ := exists_closing h M
  have h1 := ptk_mem (q := q) L (ofKer_mem_BB h (hΩ.act_upk hX) hΩ)
  have h2 : (ofKer fun c d => act (upk L X) Ω c * Ω d) = upk L X * ofKer fun c d => Ω c * Ω d := ker_ext fun c d => by
    simp only [ker_ofKer, ker_mul, act, sum_mul, smul_eq_mul, mul_assoc]
  have h3 : ptk q L (ofKer fun c d => Ω c * Ω d) = κ • (1 : Op R (N + 1) M) := ker_ext fun c d => by
    simp only [ptk_apply, ker_ofKer, hc, ker_smul, ker_one, mul_ite, mul_one, mul_zero]
  rw [h2, ptk_upk_mul, h3, mul_smul_comm, mul_one] at h1
  have h4 : X = ((hκ.unit⁻¹ : Rˣ) : R) • κ • X := by rw [smul_smul, hκ.val_inv_mul, one_smul]
  rw [h4]
  exact Subalgebra.smul_mem _ h1 _

end Splits

end QOU.AlgebraicSubstrate.OqMat.WordTower
