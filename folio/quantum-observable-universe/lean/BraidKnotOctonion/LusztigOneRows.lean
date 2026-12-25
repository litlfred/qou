import BraidKnotOctonion.LusztigOne
import BraidKnotOctonion.MatrixRows
import BraidKnotOctonion.RowsComparison

/-!
# Lusztig's operators at `q = 1` on polynomials in a matrix, and their fourth power

Let `R` be a commutative ring that contains `ℚ`.

* `lusztigT_rows_one`: on the polynomials in a matrix with row degrees `ν`, Lusztig's operator `T_j` at `q = 1` exchanges the columns `j` and `j+1` and multiplies by
  `(−1)^d`, `d` the degree of the column `j`.
* `lusztigT_four`: `T_j⁴ = 1` on every module of `𝔰𝔩_{m+1}` whose maps to such polynomials separate its vectors.

*Proof.* `exp(E) exp(−F) exp(E)` is the exchange with the sign (`tits_mon`). The exchange carries `[E, F] = x_jj − x_{j+1,j+1}` to its negative, so the product is `T_j`
(`lusztigT_one`). The fourth power of the exchange with the sign is `1`. ∎

Over a field of characteristic `0` the maps to polynomials separate the vectors of every finite-dimensional module (`exists_map`).
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MatrixFock

open QuantumWeight QuantumWeight.QWt Finset

variable {R : Type*} [CommRing R] {m n : ℕ}

theorem neg_pow_eq_zero {V : Type*} [AddCommGroup V] [Module R V] {x : Module.End R V} {N : ℕ} (h : x ^ N = 0) : (-x) ^ N = 0 := by
  rw [← neg_one_smul R, smul_pow, h, smul_zero]

theorem titsM_four (a b : Fin (m + 1)) (f : MFock R m n) :
    titsM R m n a b (titsM R m n a b (titsM R m n a b (titsM R m n a b f))) = f := by
  have h2 : ∀ M : Exps m n, titsM R m n a b (titsM R m n a b (Finsupp.single M 1)) = ((-1 : R) ^ (∑ p, M a p) * (-1) ^ (∑ p, M b p)) • Finsupp.single M 1 := fun M => by
    rw [titsM_mon, map_smul, titsM_mon, smul_smul]
    refine congrArg₂ (fun (c : R) N => c • (Finsupp.single N 1 : MFock R m n)) ?_ (funext fun c => ?_)
    · simp only [Function.comp_apply, Equiv.swap_apply_left]
    · simp only [Function.comp_apply, Equiv.swap_apply_self]
  have h4 : titsM R m n a b * (titsM R m n a b * (titsM R m n a b * titsM R m n a b)) = 1 := ext_M fun M => by
    simp only [Module.End.mul_apply]
    rw [h2, map_smul, map_smul, h2, smul_smul, mul_mul_mul_comm, ← mul_pow, ← mul_pow, neg_one_mul, neg_neg, one_pow, one_pow, one_mul, one_smul]; rfl
  exact LinearMap.congr_fun h4 f

/-- The exchange of two columns carries `x_cc` to `x_{s(c), s(c)}`. -/
theorem titsM_mE_self (a b c : Fin (m + 1)) (f : MFock R m n) : titsM R m n a b (mE R m n c c f) = mE R m n (Equiv.swap a b c) (Equiv.swap a b c) (titsM R m n a b f) := by
  have h : titsM R m n a b * mE R m n c c = mE R m n (Equiv.swap a b c) (Equiv.swap a b c) * titsM R m n a b := ext_M fun M => by
    rw [Module.End.mul_apply, Module.End.mul_apply, mE_self, map_smul, titsM_mon, map_smul, mE_self, smul_comm]
    simp only [Function.comp_apply, Equiv.swap_apply_self]
  exact LinearMap.congr_fun h f

/-- The finite sum of a nilpotent operator has the value of the series. -/
theorem ExpAt.expSum_eq [Algebra ℚ R] {V : Type*} [AddCommGroup V] [Module R V] {x : Module.End R V} {f g : V} (h : ExpAt x f g) {N : ℕ} (hN : x ^ N = 0) :
    expSum x N f = g := by
  obtain ⟨N₀, h⟩ := h
  rw [← h _ (le_max_left N₀ N), MatrixFock.expSum_eq, MatrixFock.expSum_eq]
  refine congrArg (fun T : Module.End R V => T f) (sum_subset (range_subset_range.2 (le_max_right _ _)) fun r _ hr => ?_)
  rw [pow_eq_zero_of_le (not_lt.1 fun h' => hr (mem_range.2 h')) hN, smul_zero]

/-- On polynomials `T_j` at `q = 1` is the exchange of two columns with a sign. -/
theorem lusztigT_rows_one [Algebra ℚ R] (ν : Fin (n + 1) → ℕ) {j : Fin m} {N : ℕ} (hE : rE R m ν j.castSucc j.succ ^ N = 0) (hF : rE R m ν j.succ j.castSucc ^ N = 0)
    (f : rows R m ν) : ((rowsClassical R m ν).lusztigT N j f : MFock R m n) = titsM R m n j.castSucc j.succ f := by
  have hF' : (-rE R m ν j.succ j.castSucc) ^ N = 0 := neg_pow_eq_zero hF
  have hT : ∀ f, ((expSum (rE R m ν j.castSucc j.succ) N (expSum (-rE R m ν j.succ j.castSucc) N (expSum (rE R m ν j.castSucc j.succ) N f)) : rows R m ν) : MFock R m n) =
      titsM R m n j.castSucc j.succ f := LinearMap.congr_fun (f := (rows R m ν).subtype ∘ₗ expSum (rE R m ν j.castSucc j.succ) N ∘ₗ
        expSum (-rE R m ν j.succ j.castSucc) N ∘ₗ expSum (rE R m ν j.castSucc j.succ) N) (g := titsM R m n j.castSucc j.succ ∘ₗ (rows R m ν).subtype) <| rows_ext fun M hM => by
    obtain ⟨g₁, g₂, h1, h2, h3⟩ := tits_mon (R := R) (n := n) (Fin.castSucc_lt_succ (i := j)).ne M
    have hneg : ∀ v ∈ rows R m ν, (-mE R m n j.succ j.castSucc) v ∈ rows R m ν := fun v hv => Submodule.neg_mem _ (mE_stable ν _ _ v hv)
    obtain ⟨i1, h1⟩ := h1.restrict (mE_stable ν _ _) (mon_mem_rows hM)
    obtain ⟨i2, h2⟩ := h2.restrict hneg i1
    obtain ⟨i3, h3⟩ := h3.restrict (mE_stable ν _ _) i2
    have a1 : expSum (rE R m ν j.castSucc j.succ) N ⟨Finsupp.single M 1, mon_mem_rows hM⟩ = ⟨g₁, i1⟩ := h1.expSum_eq hE
    have a2 : expSum (-rE R m ν j.succ j.castSucc) N ⟨g₁, i1⟩ = ⟨g₂, i2⟩ := h2.expSum_eq hF'
    have a3 : expSum (rE R m ν j.castSucc j.succ) N ⟨g₂, i2⟩ = ⟨_, i3⟩ := h3.expSum_eq hE
    rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.comp_apply, a1, a2, a3]
    rfl
  have hb : ∀ f, ((rowsClassical R m ν).brk j f : MFock R m n) = mE R m n j.castSucc j.castSucc f - mE R m n j.succ j.succ f := fun f => by
    have h := LinearMap.congr_fun (mE_relations (R := R) (m := m) (n := n) j.castSucc j.succ j.succ j.castSucc) f
    rw [if_pos rfl, if_pos rfl] at h
    exact h
  rw [lusztigT_one (rowsClassical R m ν) (N := N) (if_pos rfl) hF fun x => Subtype.ext ?_]
  · exact hT f
  · refine (hT _).trans ?_
    rw [hb, map_sub, titsM_mE_self, titsM_mE_self, Equiv.swap_apply_left, Equiv.swap_apply_right]
    refine Eq.trans ?_ (congrArg Neg.neg ((hb _).trans
      (congrArg (fun g => mE R m n j.castSucc j.castSucc g - mE R m n j.succ j.succ g) (hT x)))).symm
    rw [neg_sub]

theorem lusztigT_four [Algebra ℚ R] {V : Type*} [AddCommGroup V] [Module R V] (ρ : QWt (1 : Rˣ) (cartanA m) (fun _ => 1) (Module.End R V))
    (hsep : ∀ x : V, x ≠ 0 → ∃ (ν : Fin (m + 1) → ℕ) (f : V →ₗ[R] rows R m ν), Intertwines ρ (rowsClassical R m ν) f ∧ f x ≠ 0) {N : ℕ} {j : Fin m}
    (hN : ρ.E j ^ N = 0) (v : V) : ρ.lusztigT N j (ρ.lusztigT N j (ρ.lusztigT N j (ρ.lusztigT N j v))) = v := by
  by_contra h
  obtain ⟨ν, f, hf, h0⟩ := hsep _ (sub_ne_zero.2 h)
  obtain ⟨ht, hht⟩ := (finType_cartanA m).exists_ht
  obtain ⟨N₁, h1⟩ := exists_pow_E_weights hht (rowsClassical R m ν).S
  obtain ⟨N₂, h2⟩ := (rowsClassical R m ν).exists_pow_F (i := j) (if_pos rfl)
  let K := max N (max N₁ N₂)
  have hT : ∀ v, (f (ρ.lusztigT N j v) : MFock R m m) = titsM R m m j.castSucc j.succ (f v) := fun v => by
    rw [← lusztigT_stable ρ hN (le_max_left N (max N₁ N₂)), lusztigT_intertwine hf]
    exact lusztigT_rows_one ν (pow_eq_zero_of_le ((le_max_left _ _).trans (le_max_right _ _)) (h1 _ rfl j)) (pow_eq_zero_of_le ((le_max_right _ _).trans (le_max_right _ _)) h2) _
  refine h0 (Subtype.ext ?_)
  rw [map_sub, Submodule.coe_sub, hT, hT, hT, hT, titsM_four, sub_self]; rfl

end QOU.SchurWeyl.MatrixFock
