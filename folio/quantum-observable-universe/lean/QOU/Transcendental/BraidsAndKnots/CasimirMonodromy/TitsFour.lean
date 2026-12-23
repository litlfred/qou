import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.TitsRows
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ExpIntertwine
import BraidKnotOctonion.LusztigOne
import BraidKnotOctonion.RowsComparison

/-!
# The Tits lifts have order four, and are Lusztig's operators at `q = 1`

Let `V` be a finite-dimensional complex module of `𝔰𝔩_{m+1}`.

* `titsEnd_four`: the fourth power of `exp(E_j) exp(−F_j) exp(E_j)` is `1`.
* `lusztigT_four`: the fourth power of Lusztig's operator `T_j` at `q = 1` is `1`.

*Proof.* On polynomials in a matrix the product exchanges two columns, up to sign (`tits_rows`), and it is Lusztig's operator (`lusztigT_one`). The maps from `V` to such
polynomials separate the vectors of `V` (`exists_map`). ∎

Archimedean step: T3 `titsEnd_four`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt QOU.BraidsAndKnots.CasimirFlatness QOU.KZ.AssociatorLaws

attribute [local instance 50] finNormedRing finNormedAlgebra finCompleteSpace

variable {m n : ℕ}

theorem titsEnd_intertwine {V W : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] [AddCommGroup W] [Module ℂ W] [FiniteDimensional ℂ W]
    {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V} {y : Fin (m + 1) → Fin (m + 1) → Module.End ℂ W} {L : V →ₗ[ℂ] W} {j : Fin m}
    (hE : ∀ v, L (x j.castSucc j.succ v) = y j.castSucc j.succ (L v)) (hF : ∀ v, L (x j.succ j.castSucc v) = y j.succ j.castSucc (L v)) (v : V) :
    L (titsEnd x j v) = titsEnd y j (L v) := by
  have h1 := exp_intertwine (LinearMap.ext hE : L ∘ₗ x j.castSucc j.succ = y j.castSucc j.succ ∘ₗ L)
  have h2 := exp_intertwine (L := L) (x := -x j.succ j.castSucc) (y := -y j.succ j.castSucc) (LinearMap.ext fun v => (map_neg L _).trans (congrArg Neg.neg (hF v)))
  have a1 := fun v => LinearMap.congr_fun h1 v
  have a2 := fun v => LinearMap.congr_fun h2 v
  exact (a1 _).trans (congrArg (expEnd (y j.castSucc j.succ)) ((a2 _).trans (congrArg (expEnd (-y j.succ j.castSucc)) (a1 v))))

theorem titsM_four (R : Type*) [CommRing R] (a b : Fin (m + 1)) (f : MFock R m n) :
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

theorem titsEnd_rows_four (ν : Fin (n + 1) → ℕ) (j : Fin m) (f : rows ℂ m ν) :
    titsEnd (rE ℂ m ν) j (titsEnd (rE ℂ m ν) j (titsEnd (rE ℂ m ν) j (titsEnd (rE ℂ m ν) j f))) = f := Subtype.ext (by
  have h : ∀ f : rows ℂ m ν, (titsEnd (rE ℂ m ν) j f).1 = titsM ℂ m n j.castSucc j.succ f.1 := fun f => LinearMap.congr_fun (tits_rows ν j) f
  rw [h, h, h, h]
  exact titsM_four ℂ _ _ _)

/-- The exponential of a nilpotent operator. -/
theorem expEnd_eq_expSum {V : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] {x : Module.End ℂ V} {N : ℕ} (h : x ^ N = 0) : expEnd x = expSum x N :=
  LinearMap.ext fun v => exp_apply_of_expAt ⟨N, fun K hK => by
    refine congrArg (fun T : Module.End ℂ V => T v) ?_
    rw [expSum_eq, expSum_eq]
    refine (Finset.sum_subset (Finset.range_subset_range.2 hK) fun r _ hr => ?_).symm
    rw [pow_eq_zero_of_le (not_lt.1 fun h' => hr (Finset.mem_range.2 h')) h, smul_zero]⟩

theorem neg_pow_eq_zero {V : Type*} [AddCommGroup V] [Module ℂ V] {x : Module.End ℂ V} {N : ℕ} (h : x ^ N = 0) : (-x) ^ N = 0 := by
  rw [← neg_one_smul ℂ, smul_pow, h, smul_zero]

/-- The Tits lift carries `[E, F]` to `−[E, F]`. -/
theorem titsEnd_brk {V : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V} (hx : GLRelations x) (j : Fin m) :
    titsEnd x j * (x j.castSucc j.succ * x j.succ j.castSucc - x j.succ j.castSucc * x j.castSucc j.succ) =
      -((x j.castSucc j.succ * x j.succ j.castSucc - x j.succ j.castSucc * x j.castSucc j.succ) * titsEnd x j) := by
  have hne := (Fin.castSucc_lt_succ (i := j)).ne
  have h := (expRootUnits hx).tits_mul hne
  have h1 : titsEnd x j * x j.castSucc j.succ = -(x j.succ j.castSucc * titsEnd x j) := by
    refine (h _ _).trans ?_
    rw [Equiv.swap_apply_left, Equiv.swap_apply_right]
    simp [RootUnits.sign, hne.symm]; rfl
  have h2 : titsEnd x j * x j.succ j.castSucc = -(x j.castSucc j.succ * titsEnd x j) := by
    refine (h _ _).trans ?_
    rw [Equiv.swap_apply_left, Equiv.swap_apply_right]
    simp [RootUnits.sign, hne.symm]; rfl
  rw [mul_sub, ← mul_assoc, ← mul_assoc, h1, h2, neg_mul, neg_mul, mul_assoc, mul_assoc, h1, h2]
  noncomm_ring

/-- On polynomials the Tits lift is Lusztig's operator at `q = 1`. -/
theorem lusztigT_rows_one (ν : Fin (n + 1) → ℕ) (j : Fin m) : ∃ N₀, ∀ N, N₀ ≤ N → (rowsClassical ℂ m ν).lusztigT N j = titsEnd (rE ℂ m ν) j := by
  obtain ⟨ht, hht⟩ := (finType_cartanA m).exists_ht
  have hjj : cartanA m j j = 2 := if_pos rfl
  obtain ⟨N₁, h1⟩ := exists_pow_E hht (rowsClassical ℂ m ν)
  obtain ⟨N₂, h2⟩ := (rowsClassical ℂ m ν).exists_pow_F hjj
  refine ⟨max N₁ N₂, fun N hN => ?_⟩
  have hE : rE ℂ m ν j.castSucc j.succ ^ N = 0 := pow_eq_zero_of_le (le_of_max_le_left hN) (h1 j)
  have hF : rE ℂ m ν j.succ j.castSucc ^ N = 0 := pow_eq_zero_of_le (le_of_max_le_right hN) h2
  have hT : titsEnd (rE ℂ m ν) j = expSum (rE ℂ m ν j.castSucc j.succ) N * expSum (-rE ℂ m ν j.succ j.castSucc) N * expSum (rE ℂ m ν j.castSucc j.succ) N := by
    rw [titsEnd, expEnd_eq_expSum hE, expEnd_eq_expSum (N := N) (x := -rE ℂ m ν j.succ j.castSucc) (neg_pow_eq_zero hF)]
  have h3 := titsEnd_brk (rE_relations (R := ℂ) (m := m) ν) j
  rw [hT] at h3 ⊢
  exact lusztigT_one (rowsClassical ℂ m ν) hjj hF fun x => LinearMap.congr_fun h3 x

theorem titsEnd_four {V : Type} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V}
    (ρ : QWt (1 : ℂˣ) (cartanA m) (fun _ => 1) (Module.End ℂ V)) (hE : ∀ j, ρ.E j = x j.castSucc j.succ) (hF : ∀ j, ρ.F j = x j.succ j.castSucc)
    (j : Fin m) (v : V) : titsEnd x j (titsEnd x j (titsEnd x j (titsEnd x j v))) = v := by
  by_contra h
  obtain ⟨ν, f, hf, h0⟩ := exists_map ρ (sub_ne_zero.2 h)
  have hn := fun v => titsEnd_intertwine (x := x) (y := rE ℂ m ν) (L := f) (j := j) (fun v => by rw [← hE]; exact hf.E j v) (fun v => by rw [← hF]; exact hf.F j v) v
  exact h0 (by rw [map_sub, hn, hn, hn, hn, titsEnd_rows_four, sub_self])

theorem lusztigT_four {V : Type} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] (ρ : QWt (1 : ℂˣ) (cartanA m) (fun _ => 1) (Module.End ℂ V))
    {N : ℕ} {j : Fin m} (hN : ρ.E j ^ N = 0) (v : V) : ρ.lusztigT N j (ρ.lusztigT N j (ρ.lusztigT N j (ρ.lusztigT N j v))) = v := by
  by_contra h
  obtain ⟨ν, f, hf, h0⟩ := exists_map ρ (sub_ne_zero.2 h)
  obtain ⟨N₀, h1⟩ := lusztigT_rows_one ν j
  have hn : ∀ v, f (ρ.lusztigT N j v) = titsEnd (rE ℂ m ν) j (f v) := fun v => by
    rw [← h1 _ (le_max_right N N₀), ← lusztigT_stable ρ hN (le_max_left N N₀)]
    exact lusztigT_intertwine hf _ j v
  exact h0 (by rw [map_sub, hn, hn, hn, hn, titsEnd_rows_four, sub_self])

end KZHolonomy
