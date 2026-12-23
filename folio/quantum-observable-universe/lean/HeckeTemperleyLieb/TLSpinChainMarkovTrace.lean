import HeckeTemperleyLieb.TemperleyLiebSpinChainTwo
import HeckeTemperleyLieb.TemperleyLiebMarkovNondegenerate
import Mathlib.LinearAlgebra.Trace
import HeckeTemperleyLieb.TLVacuumRowFromJonesWenzl

/-!
# A Markov trace on the Temperley–Lieb tower from the quantum spin chain

`TemperleyLiebMarkovNondegenerate` states its results for an abstract `MarkovTower δ ε`, and the
corpus had no instance of that structure. This file constructs one over every commutative
ring `K`, at every loop value `δ = q + qi` with `q·qi = 1` and `δ·ε = 1`, in particular at a root of
unity of a field with `δ ≠ 0`.

* `Eq q qi i`: the `U_q(sl₂)` spin-chain generator on sites `i, i+1` of `(K²)^{⊗(n+1)}`, the rank-one
  operator with matrix `[[q, −1], [−1, qi]]` on `span(|01⟩, |10⟩)`; `spinRepQ` is the resulting
  algebra map `TL_{n+1}(δ) → End((Fin (n+1) → Fin 2) → K)` (this generalises the `q = 1` map of
  `TemperleyLiebSpinChainTwo`).
* `trw`: the quantum trace `Σ_τ w(τ)·f(|τ⟩)(τ)` with weight `w(τ) = ∏ₜ g(τₜ)`, `g(0) = q`,
  `g(1) = qi`.
* `spinMarkovTower`: `τ_n(x) = ε^{n+1} trw(ρ(x))` is a `MarkovTower δ ε`. The Markov
  property is the partial trace of the last generator against `diag(q, qi)`, which is the
  identity.
* `vacuum_row_spin`: at a unit `ζ` with `[1], …, [k+1]` units (over a field: a primitive
  `2(k+2)`-th root of unity), this tower discharges the trace hypothesis of
  `TLVacuumRow.vacuum_row_eq_sMatrix_of_isUnit`, so the vacuum row of the level-`k`
  `S`-matrix holds with no assumption on the trace.

No empirical input; everything is over an arbitrary commutative ring.

-- Ref: [jones1983] https://doi.org/10.1007/BF01389127
-/

namespace QOU.HeckeTemperleyLieb.TLSpinChainMarkov

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.MathlibExt.TemperleyLiebSpinChainTwo

variable {K : Type*} [CommRing K] {n : ℕ}

/-- The `q`-singlet coefficient: `a(0,1) = 1`, `a(1,0) = −qi`, `a(x,x) = 0`. -/
def aq (_q qi : K) (x y : Fin 2) : K :=
  if x = 0 ∧ y = 1 then 1 else if x = 1 ∧ y = 0 then -qi else 0

/-- The `q`-deformed generator `e_i`. -/
def Eq (q qi : K) (i : Fin n) : Module.End K (Spin n → K) where
  toFun v τ := aq q qi (τ i.castSucc) (τ i.succ) * (q * v (put τ i 0 1) - v (put τ i 1 0))
  map_add' v w := by funext τ; simp only [Pi.add_apply]; ring
  map_smul' c v := by funext τ; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

theorem Eq_apply (q qi : K) (i : Fin n) (v : Spin n → K) (τ : Spin n) :
    Eq q qi i v τ = aq q qi (τ i.castSucc) (τ i.succ) * (q * v (put τ i 0 1) - v (put τ i 1 0)) := rfl

variable {q qi : K} (hq : q * qi = 1)
include hq

omit hq in
theorem Eq_sq (i : Fin n) :
    Eq q qi i * Eq q qi i = algebraMap K (Module.End K (Spin n → K)) (q + qi) * Eq q qi i := by
  apply LinearMap.ext; intro v; funext τ
  simp only [Module.End.mul_apply, Eq_apply, put_castSucc, put_succ, put_put,
    Module.algebraMap_end_apply, Pi.smul_apply, smul_eq_mul]
  simp only [aq]
  norm_num
  all_goals (try split_ifs)
  all_goals (try ring)

theorem Eq_adj_up {i j : Fin n} (hij : i.val + 1 = j.val) : Eq q qi i * Eq q qi j * Eq q qi i = Eq q qi i := by
  apply LinearMap.ext; intro v; funext τ
  simp only [Module.End.mul_apply, Eq_apply]
  rw [put_i_eq hij τ 0 1, put_i_eq hij τ 1 0]
  simp only [put_i_put3 hij, put_j_put3 hij, put3_a (neq_ab hij) (neq_ac hij),
    put3_b (neq_bc hij), put3_c, ← succ_eq hij]
  generalize τ j.succ = z
  fin_cases z <;> simp only [aq] <;> norm_num
  all_goals (try split_ifs)
  all_goals (try ring)
  · linear_combination (q * v (put3 τ i.castSucc i.succ j.succ 0 1 0) - v (put3 τ i.castSucc i.succ j.succ 1 0 0)) * hq
  · linear_combination (qi * v (put3 τ i.castSucc i.succ j.succ 1 0 0) -
      qi * q * v (put3 τ i.castSucc i.succ j.succ 0 1 0)) * hq
  · linear_combination (q * v (put3 τ i.castSucc i.succ j.succ 0 1 1) - v (put3 τ i.castSucc i.succ j.succ 1 0 1)) * hq
  · linear_combination (qi * v (put3 τ i.castSucc i.succ j.succ 1 0 1) -
      qi * q * v (put3 τ i.castSucc i.succ j.succ 0 1 1)) * hq

theorem Eq_adj_down {i j : Fin n} (hij : i.val + 1 = j.val) :
    Eq q qi j * Eq q qi i * Eq q qi j = Eq q qi j := by
  apply LinearMap.ext; intro v; funext τ
  simp only [Module.End.mul_apply, Eq_apply]
  rw [put_j_eq hij τ 0 1, put_j_eq hij τ 1 0]
  simp only [put_i_put3 hij, put_j_put3 hij, put3_a (neq_ab hij) (neq_ac hij),
    put3_b (neq_bc hij), put3_c, ← succ_eq hij]
  generalize τ i.castSucc = z
  fin_cases z <;> simp only [aq] <;> norm_num
  all_goals (try split_ifs)
  all_goals (try ring)
  · linear_combination (q * v (put3 τ i.castSucc i.succ j.succ 0 0 1) - v (put3 τ i.castSucc i.succ j.succ 0 1 0)) * hq
  · linear_combination (qi * v (put3 τ i.castSucc i.succ j.succ 0 1 0) -
      qi * q * v (put3 τ i.castSucc i.succ j.succ 0 0 1)) * hq
  · linear_combination (q * v (put3 τ i.castSucc i.succ j.succ 1 0 1) - v (put3 τ i.castSucc i.succ j.succ 1 1 0)) * hq
  · linear_combination (qi * v (put3 τ i.castSucc i.succ j.succ 1 1 0) -
      qi * q * v (put3 τ i.castSucc i.succ j.succ 1 0 1)) * hq

omit hq in
theorem Eq_comm {i j : Fin n} (hfar : i.val + 2 ≤ j.val ∨ j.val + 2 ≤ i.val) :
    Eq q qi i * Eq q qi j = Eq q qi j * Eq q qi i := by
  have hfar' : j.val + 2 ≤ i.val ∨ i.val + 2 ≤ j.val := hfar.symm
  apply LinearMap.ext; intro v; funext τ
  simp only [Module.End.mul_apply, Eq_apply, put_jc hfar, put_js hfar, put_jc hfar',
    put_js hfar', put_comm hfar]
  ring

omit hq in
theorem adjFin_cases {i j : Fin n} (h : adjFin i j) : i.val + 1 = j.val ∨ j.val + 1 = i.val := h

/-- **The `U_q(sl₂)` spin-chain representation** of `TL_{n+1}(δ)`, `δ = q + qi`. -/
noncomputable def spinRepQ {δ : K} (hδ : δ = q + qi) (n : ℕ) :
    TLFin K δ n →ₐ[K] Module.End K (Spin n → K) :=
  lift K δ adjFin (fun i => Eq q qi i) (fun i => by rw [hδ]; exact Eq_sq i)
    (fun i j h => by
      rcases adjFin_cases h with h | h
      · exact Eq_adj_up hq h
      · exact Eq_adj_down hq h)
    (fun i j h => by
      by_cases hij : i = j
      · subst hij; rfl
      · apply Eq_comm
        have h1 : i.val ≠ j.val := fun h' => hij (Fin.ext h')
        have h2 : ¬ (i.val + 1 = j.val ∨ j.val + 1 = i.val) := h
        omega)

@[simp] theorem spinRepQ_e {δ : K} (hδ : δ = q + qi) (i : Fin n) :
    spinRepQ hq hδ n (e K δ adjFin i) = Eq q qi i :=
  lift_e K δ adjFin _ _ _ _ i

/-! ## The quantum weight -/

omit hq in
variable (q qi) in
/-- Site weight `g(0) = q`, `g(1) = qi`. -/
def g (x : Fin 2) : K := if x = 0 then q else qi

omit hq in
variable (q qi) in
/-- Configuration weight `w(τ) = ∏ₜ g(τₜ)`. -/
def wt (τ : Spin n) : K := ∏ t, g q qi (τ t)

omit hq in
theorem wt_update (τ : Spin n) (t : Fin (n + 1)) (x : Fin 2) :
    wt q qi (Function.update τ t x) * g q qi (τ t) = wt q qi τ * g q qi x := by
  unfold wt
  have hf : (fun s => g q qi (Function.update τ t x s)) =
      Function.update (fun s => g q qi (τ s)) t (g q qi x) := by
    funext s; by_cases h : s = t
    · subst h; simp
    · simp [Function.update_of_ne h]
  rw [hf, Finset.prod_update_of_mem (Finset.mem_univ t), Finset.sdiff_singleton_eq_erase,
    ← Finset.mul_prod_erase Finset.univ (fun s => g q qi (τ s)) (Finset.mem_univ t)]
  ring

omit hq in
theorem wt_put (τ : Spin n) (i : Fin n) (x y : Fin 2) :
    wt q qi (put τ i x y) * (g q qi (τ i.castSucc) * g q qi (τ i.succ)) = wt q qi τ * (g q qi x * g q qi y) := by
  have h1 := wt_update (q := q) (qi := qi) (Function.update τ i.castSucc x) i.succ y
  have h2 := wt_update (q := q) (qi := qi) τ i.castSucc x
  rw [Function.update_of_ne (castSucc_ne_succ i).symm] at h1
  unfold put
  linear_combination g q qi (τ i.castSucc) * h1 + g q qi y * h2

theorem g_mul_g_of_aq {a b : Fin 2} (h : aq q qi a b ≠ 0) : g q qi a * g q qi b = 1 := by
  fin_cases a <;> fin_cases b <;> simp [aq, g] at h ⊢ <;> grind

theorem g_zero_mul_g_one : g q qi 0 * g q qi 1 = 1 := by simp [g]; grind
theorem g_one_mul_g_zero : g q qi 1 * g q qi 0 = 1 := by simp [g]; grind

theorem wt_put_eq (τ : Spin n) (i : Fin n) (h : aq q qi (τ i.castSucc) (τ i.succ) ≠ 0) (x y : Fin 2)
    (hxy : g q qi x * g q qi y = 1) : wt q qi (put τ i x y) = wt q qi τ := by
  have := wt_put (q := q) (qi := qi) τ i x y
  rw [g_mul_g_of_aq hq h, hxy, mul_one, mul_one] at this
  exact this

omit hq in
variable (q qi) in
/-- The diagonal weight operator `W`. -/
def Wop : Module.End K (Spin n → K) where
  toFun v τ := wt q qi τ * v τ
  map_add' v w := by funext τ; simp only [Pi.add_apply]; ring
  map_smul' c v := by funext τ; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

theorem Wop_comm_Eq (i : Fin n) : Wop q qi * Eq q qi i = Eq q qi i * Wop q qi := by
  apply LinearMap.ext; intro v; funext τ
  simp only [Module.End.mul_apply, Eq_apply, Wop, LinearMap.coe_mk, AddHom.coe_mk]
  by_cases h : aq q qi (τ i.castSucc) (τ i.succ) = 0
  · rw [h]; ring
  · rw [wt_put_eq hq τ i h 0 1 (g_zero_mul_g_one hq), wt_put_eq hq τ i h 1 0 (g_one_mul_g_zero hq)]
    ring

theorem spinRepQ_comm_W {δ : K} (hδ : δ = q + qi) (x : TLFin K δ n) :
    Commute (Wop q qi) (spinRepQ hq hδ n x) := by
  have hmem : spinRepQ hq hδ n x ∈ Subalgebra.centralizer K {Wop q qi} := by
    have hx : x ∈ Algebra.adjoin K (Set.range (e K δ adjFin)) := mem_adjoin_e x
    have : (Algebra.adjoin K (Set.range (e K δ adjFin))).map (spinRepQ hq hδ n) ≤
        Subalgebra.centralizer K {Wop q qi} := by
      rw [AlgHom.map_adjoin, Algebra.adjoin_le_iff]
      rintro _ ⟨_, ⟨i, rfl⟩, rfl⟩
      rw [SetLike.mem_coe, Subalgebra.mem_centralizer_iff]
      intro w hw
      rw [Set.mem_singleton_iff] at hw
      subst hw
      rw [spinRepQ_e]
      exact Wop_comm_Eq hq i
    exact this ⟨x, hx, rfl⟩
  rw [Subalgebra.mem_centralizer_iff] at hmem
  exact hmem _ (Set.mem_singleton _)

/-! ## The quantum trace -/

omit hq in
variable (q qi) in
/-- The quantum trace `trw f = Σ_τ w(τ)·f(|τ⟩)(τ)`. -/
def trw (n : ℕ) : Module.End K (Spin n → K) →ₗ[K] K where
  toFun f := ∑ τ, wt q qi τ * f (Pi.single τ 1) τ
  map_add' f h := by simp only [LinearMap.add_apply, Pi.add_apply, mul_add, Finset.sum_add_distrib]
  map_smul' c f := by
    simp only [LinearMap.smul_apply, Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
    exact Finset.sum_congr rfl (fun _ _ => by ring)

omit hq in
theorem trace_eq_sum (f : Module.End K (Spin n → K)) :
    LinearMap.trace K _ f = ∑ τ, f (Pi.single τ 1) τ := by
  rw [LinearMap.trace_eq_matrix_trace K (Pi.basisFun K (Spin n)), Matrix.trace]
  simp only [Matrix.diag, LinearMap.toMatrix_apply, Pi.basisFun_apply, Pi.basisFun_repr]

omit hq in
theorem trw_eq_trace (f : Module.End K (Spin n → K)) :
    trw q qi n f = LinearMap.trace K _ (Wop q qi * f) := by
  rw [trace_eq_sum]; rfl

theorem trw_comm {δ : K} (hδ : δ = q + qi) (x y : TLFin K δ n) :
    trw q qi n (spinRepQ hq hδ n x * spinRepQ hq hδ n y) =
      trw q qi n (spinRepQ hq hδ n y * spinRepQ hq hδ n x) := by
  rw [trw_eq_trace, trw_eq_trace, ← mul_assoc, LinearMap.trace_mul_comm,
    ← mul_assoc, ← (spinRepQ_comm_W hq hδ y).eq, mul_assoc]

/-! ## Adding a site -/

omit hq in
/-- The operator `f ⊗ id` on `n + 2` sites. -/
def extE (f : Module.End K (Spin n → K)) : Module.End K (Spin (n + 1) → K) where
  toFun v τ := f (fun σ => v (Fin.snoc σ (τ (Fin.last (n + 1))))) (Fin.init τ)
  map_add' v w := by
    funext τ; exact congrFun (map_add f (fun σ => v (Fin.snoc σ (τ (Fin.last (n + 1)))))
      (fun σ => w (Fin.snoc σ (τ (Fin.last (n + 1)))))) _
  map_smul' c v := by
    funext τ; exact congrFun (map_smul f c (fun σ => v (Fin.snoc σ (τ (Fin.last (n + 1)))))) _

omit hq in
theorem extE_apply (f : Module.End K (Spin n → K)) (v : Spin (n + 1) → K) (τ : Spin (n + 1)) :
    extE f v τ = f (fun σ => v (Fin.snoc σ (τ (Fin.last (n + 1))))) (Fin.init τ) := rfl

omit hq in
variable (n) in
/-- `f ↦ f ⊗ id` as an algebra map. -/
def extHom : Module.End K (Spin n → K) →ₐ[K] Module.End K (Spin (n + 1) → K) :=
  AlgHom.ofLinearMap
    { toFun := extE
      map_add' := fun f h => by
        apply LinearMap.ext; intro v; funext τ; simp [extE_apply]
      map_smul' := fun c f => by
        apply LinearMap.ext; intro v; funext τ; simp [extE_apply] }
    (by apply LinearMap.ext; intro v; funext τ; simp [extE_apply])
    (fun f h => by
      apply LinearMap.ext; intro v; funext τ
      simp only [LinearMap.coe_mk, AddHom.coe_mk, Module.End.mul_apply, extE_apply,
        Fin.init_snoc, Fin.snoc_last])

omit hq in
theorem snoc_put (τ : Spin (n + 1)) (i : Fin n) (x y : Fin 2) :
    (Fin.snoc (put (Fin.init τ) i x y) (τ (Fin.last (n + 1))) : Spin (n + 1)) =
      put τ i.castSucc x y := by
  funext t
  refine Fin.lastCases ?_ (fun s => ?_) t
  · simp only [Fin.snoc_last, put, Function.update_apply]
    split_ifs <;> simp_all [Fin.ext_iff] <;> omega
  · simp only [Fin.snoc_castSucc, put, Function.update_apply, Fin.init]
    split_ifs <;> simp_all [Fin.ext_iff] <;> omega

omit hq in
theorem Eq_castSucc (i : Fin n) : Eq q qi (Fin.castSucc i) = extHom n (Eq q qi i) := by
  apply LinearMap.ext; intro v; funext τ
  show _ = extE (Eq q qi i) v τ
  rw [extE_apply, Eq_apply, Eq_apply, snoc_put, snoc_put]
  simp only [Fin.init, Fin.succ_castSucc]

theorem spinRepQ_incl {δ : K} (hδ : δ = q + qi) (x : TLFin K δ n) :
    spinRepQ hq hδ (n + 1) (incl δ n x) = extHom n (spinRepQ hq hδ n x) := by
  have h : (spinRepQ hq hδ (n + 1)).comp (incl δ n) = (extHom n).comp (spinRepQ hq hδ n) :=
    hom_ext _ _ _ _ _ (fun i => by simp [Eq_castSucc])
  exact AlgHom.congr_fun h x

omit hq in
theorem sum_spin_succ (F : Spin (n + 1) → K) :
    ∑ τ, F τ = ∑ ρ : Spin n, ∑ b : Fin 2, F (Fin.snoc ρ b) := by
  rw [← (Fin.snocEquiv (fun _ => Fin 2)).sum_comp, Fintype.sum_prod_type, Finset.sum_comm]
  rfl

omit hq in
theorem wt_snoc (ρ : Spin n) (b : Fin 2) :
    wt q qi (Fin.snoc ρ b : Spin (n + 1)) = wt q qi ρ * g q qi b := by
  simp [wt, Fin.prod_univ_castSucc]

omit hq in
theorem single_snoc (ρ σ : Spin n) (b c : Fin 2) :
    (Pi.single (M := fun _ : Spin (n + 1) => K) (Fin.snoc ρ b) 1) (Fin.snoc σ c) =
      if σ = ρ ∧ c = b then 1 else 0 := by
  simp only [Pi.single_apply, Fin.snoc_inj]

theorem trw_ext (f : Module.End K (Spin n → K)) :
    trw q qi (n + 1) (extHom n f) = (q + qi) * trw q qi n f := by
  show ∑ τ, wt q qi τ * extE f (Pi.single τ 1) τ = _
  rw [sum_spin_succ]
  simp only [extE_apply, Fin.snoc_last, Fin.init_snoc, wt_snoc, single_snoc, and_true]
  have : ∀ ρ : Spin n, (fun σ : Spin n => if σ = ρ then (1 : K) else 0) = Pi.single ρ 1 := by
    intro ρ; funext σ; simp [Pi.single_apply]
  simp only [this, Fin.sum_univ_two]
  show _ = (q + qi) * ∑ τ, wt q qi τ * f (Pi.single τ 1) τ
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl (fun ρ _ => ?_)
  simp only [g]; norm_num; ring

/-! ## The Markov property -/

omit hq in
variable (q qi) in
/-- The partial-trace coefficients of the last generator: `c(0,1) = q`, `c(1,0) = qi`. -/
def cm (x y : Fin 2) : K := if x = 0 ∧ y = 1 then q else if x = 1 ∧ y = 0 then qi else 0

omit hq in
theorem put_snoc_last (σ : Spin n) (b x y : Fin 2) :
    put (Fin.snoc σ b : Spin (n + 1)) (Fin.last n) x y =
      Fin.snoc (Function.update σ (Fin.last n) x) y := by
  funext t
  refine Fin.lastCases ?_ (fun s => ?_) t
  · simp only [Fin.snoc_last, put, Function.update_apply, Fin.succ_last]
    split_ifs <;> simp_all [Fin.ext_iff]
  · have := s.isLt
    simp only [Fin.snoc_castSucc, put, Function.update_apply, Fin.succ_last]
    split_ifs <;> simp_all [Fin.ext_iff]
    all_goals omega

omit hq in
theorem fin_two_cases (s : Fin 2) : s = 0 ∨ s = 1 := by fin_cases s <;> simp

omit hq in
theorem markov_vec (ρ : Spin n) (b : Fin 2) :
    (fun σ : Spin n => Eq q qi (Fin.last n)
        (Pi.single (M := fun _ : Spin (n + 1) => K) (Fin.snoc ρ b) 1) (Fin.snoc σ b)) =
      cm q qi (ρ (Fin.last n)) b • Pi.single (M := fun _ : Spin n => K) ρ 1 := by
  funext σ
  rw [Eq_apply, put_snoc_last, put_snoc_last, single_snoc, single_snoc]
  simp only [Fin.snoc_castSucc, Fin.succ_last, Fin.snoc_last, Pi.smul_apply, Pi.single_apply,
    smul_eq_mul]
  have h0 : ∀ x : Fin 2, σ (Fin.last n) = x → Function.update σ (Fin.last n) x = σ :=
    fun x h => by rw [← h]; exact Function.update_eq_self _ _
  by_cases hσ : σ = ρ
  · subst hσ
    rcases fin_two_cases (σ (Fin.last n)) with hs | hs
    · have h1 : Function.update σ (Fin.last n) 1 ≠ σ := fun h => by
        have := congrFun h (Fin.last n); simp [hs] at this
      rw [h0 0 hs, hs]
      fin_cases b <;> simp [aq, cm, h1]
    · have h1 : Function.update σ (Fin.last n) 0 ≠ σ := fun h => by
        have := congrFun h (Fin.last n); simp [hs] at this
      rw [h0 1 hs, hs]
      fin_cases b <;> simp [aq, cm, h1]
  · rcases fin_two_cases (σ (Fin.last n)) with hs | hs
    · rw [h0 0 hs, hs]
      fin_cases b <;> simp [aq, hσ]
    · rw [h0 1 hs, hs]
      fin_cases b <;> simp [aq, hσ]

theorem trw_markov (f : Module.End K (Spin n → K)) :
    trw q qi (n + 1) (extHom n f * Eq q qi (Fin.last n)) = trw q qi n f := by
  show ∑ τ, wt q qi τ * extE f (Eq q qi (Fin.last n) (Pi.single τ 1)) τ =
    ∑ τ, wt q qi τ * f (Pi.single τ 1) τ
  rw [sum_spin_succ]
  simp only [extE_apply, Fin.snoc_last, Fin.init_snoc, wt_snoc]
  refine Finset.sum_congr rfl (fun ρ _ => ?_)
  rw [Fin.sum_univ_two, markov_vec, markov_vec, map_smul, map_smul]
  simp only [Pi.smul_apply, smul_eq_mul]
  rcases fin_two_cases (ρ (Fin.last n)) with hs | hs
  · rw [hs]; simp only [cm, g]; norm_num; grind
  · rw [hs]; simp only [cm, g]; norm_num; grind

/-! ## The tower -/

omit hq in
theorem trw_zero_one : trw q qi 0 1 = q + qi := by
  show ∑ τ, wt q qi τ * (Pi.single (M := fun _ : Spin 0 => K) τ 1) τ = _
  rw [← Equiv.sum_comp (Equiv.funUnique (Fin 1) (Fin 2)).symm
    (fun τ : Spin 0 => wt q qi τ * Pi.single (M := fun _ : Spin 0 => K) τ 1 τ), Fin.sum_univ_two]
  simp [wt, g]

/-- **A Markov trace on the Temperley–Lieb tower**, over any commutative ring, at `δ = q + qi`
with `q·qi = 1` and `δ·ε = 1`: the normalised quantum trace of the `U_q(sl₂)` spin chain. -/
noncomputable def spinMarkovTower {δ ε : K} (hδ : δ = q + qi) (hε : δ * ε = 1) :
    MarkovTower δ ε where
  τ n := ε ^ (n + 1) • ((trw q qi n).comp (spinRepQ hq hδ n).toLinearMap)
  tr_one := by
    simp only [LinearMap.smul_apply, LinearMap.comp_apply, AlgHom.toLinearMap_apply, map_one,
      trw_zero_one, ← hδ, smul_eq_mul, zero_add, pow_one]
    rw [mul_comm, hε]
  tr_incl n x := by
    simp only [LinearMap.smul_apply, LinearMap.comp_apply, AlgHom.toLinearMap_apply, smul_eq_mul,
      spinRepQ_incl hq hδ, trw_ext hq, ← hδ]
    linear_combination ε ^ (n + 1) * trw q qi n (spinRepQ hq hδ n x) * hε
  tr_comm n x y := by
    simp only [LinearMap.smul_apply, LinearMap.comp_apply, AlgHom.toLinearMap_apply, smul_eq_mul,
      map_mul, trw_comm hq hδ]
  tr_markov n x := by
    simp only [LinearMap.smul_apply, LinearMap.comp_apply, AlgHom.toLinearMap_apply, smul_eq_mul,
      map_mul, spinRepQ_incl hq hδ, spinRepQ_e, trw_markov hq]
    ring

omit hq

/-! ## The vacuum row -/

open QOU.HeckeTemperleyLieb.TLRootOfUnity QOU.HeckeTemperleyLieb.TLVacuumRow in
/-- **The vacuum row of the level-`k` `S`-matrix, with no hypothesis on the trace**, over any
commutative ring in which `[1], …, [k + 1]` at the unit `ζ` are units: the unnormalised spin-chain
trace of each Jones–Wenzl projector on `n + 1 ≤ k` strands is `S_{0,n+1}`. Over a field the
hypothesis holds at a primitive `2(k+2)`-th root of unity (`TLVacuumRow.qInt_ne_zero`). -/
theorem vacuum_row_spin {ζ : Kˣ} (k : ℕ) (hk : 1 ≤ k)
    (hu : ∀ j ≤ k, IsUnit (qIntBal ζ (j + 1))) (n : ℕ) (hn : n + 1 ≤ k) :
    ∃ (ε : K) (T : MarkovTower ((ζ : K) + ((ζ⁻¹ : Kˣ) : K)) ε),
      ((ζ : K) + ((ζ⁻¹ : Kˣ) : K)) ^ (n + 1) * T.τ n (jw ((ζ : K) + ((ζ⁻¹ : Kˣ) : K)) n) =
        sMatrix ζ k 0 ⟨n + 1, by omega⟩ := by
  have h := hu 1 hk
  rw [← qint_eq_qInt] at h
  obtain ⟨ε, hε⟩ := (show IsUnit ((ζ : K) + ((ζ⁻¹ : Kˣ) : K)) by
    simpa [qint] using h).exists_right_inv
  exact ⟨ε, spinMarkovTower ζ.mul_inv rfl hε,
    vacuum_row_eq_sMatrix_of_isUnit k _ hε n hn fun j hj => hu j (by omega)⟩

end QOU.HeckeTemperleyLieb.TLSpinChainMarkov
