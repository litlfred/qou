import BraidKnotOctonion.MixedTensor.Contraction
import BraidKnotOctonion.MixedTensor.TraceFormula

/-!
# The trace on the standard elements

* `run g k = g_0 g_1 ⋯ g_{k−1}`, and `cycles g l`, the product of the `g_i` inside the blocks of `l`: for the generators of
  the braid group this is the element of one cycle on every block. The entry `m` of the list stands for a block of `m + 1`
  strands, and the head of the list is the last block (the conventions of `HeckeFrobenius.size` and `bits`).
* `trace_cycles`: `tr(D cycles) = ∏ q̃_{μ_i}(x)` on `V^{⊗n}` (Ram).
* `stdOp`: the operator `T_{ζ⁺} ⊗ e^{⊗h} ⊗ T*_{ζ⁻}` on the mixed tensor space.
* `trace_stdOp`: `tr(D stdOp) = det^h [d]^h ∏ q̃_{ζ⁺_i}(x) ∏ q̃_{ζ⁻_i}(x*)`, where `x*` are the weights of `W`.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MixedTensor

open Finset QOU.IwahoriHecke.TensorEmbedGL QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.QuantumGL
open HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower QOU.Braiding.JimboCoproduct QOU.SchurWeyl
open QOU.SchurWeyl.HeckeFrobenius QOU.SchurWeyl.HeckeInclusion

/-! ## Products over blocks -/

section Monoid

variable {A B : Type*} [Monoid A] [Monoid B]

/-- `g_0 g_1 ⋯ g_{k−1}`. -/
def run (g : ℕ → A) : ℕ → A
  | 0 => 1
  | k + 1 => run g k * g k

/-- The product of the `g_i` for which `i` and `i + 1` lie in the same block. -/
def cycles (g : ℕ → A) : List ℕ → A
  | [] => 1
  | m :: l => cycles g l * run (fun i => g (size l + i)) m

theorem size_cons (m : ℕ) (l : List ℕ) : size (m :: l) = size l + m + 1 := by
  simp only [size, List.map_cons, List.sum_cons]; omega

theorem run_congr {g g' : ℕ → A} : ∀ {k : ℕ}, (∀ i < k, g i = g' i) → run g k = run g' k
  | 0, _ => rfl
  | k + 1, h => by rw [run, run, run_congr fun i hi => h i (by omega), h k (by omega)]

theorem cycles_congr {g g' : ℕ → A} : ∀ {l : List ℕ}, (∀ i, i + 1 < size l → g i = g' i) → cycles g l = cycles g' l
  | [], _ => rfl
  | m :: l, h => by
    rw [size_cons] at h
    rw [cycles, cycles, cycles_congr fun i hi => h i (by omega), run_congr fun i hi => h (size l + i) (by omega)]

theorem map_run {F : Type*} [FunLike F A B] [MonoidHomClass F A B] (f : F) (g : ℕ → A) : ∀ k, f (run g k) = run (fun i => f (g i)) k
  | 0 => map_one f
  | k + 1 => by rw [run, run, map_mul, map_run f g k]

theorem map_cycles {F : Type*} [FunLike F A B] [MonoidHomClass F A B] (f : F) (g : ℕ → A) :
    ∀ l, f (cycles g l) = cycles (fun i => f (g i)) l
  | [] => map_one f
  | m :: l => by rw [cycles, cycles, map_mul, map_cycles f g l, map_run]

theorem run_add (g : ℕ → A) (a : ℕ) : ∀ b, run g (a + b) = run g a * run (fun i => g (a + i)) b
  | 0 => (mul_one _).symm
  | b + 1 => by rw [← add_assoc, run, run_add g a b, run, mul_assoc]

theorem run_succ' (g : ℕ → A) (k : ℕ) : run g (k + 1) = g 0 * run (fun i => g (i + 1)) k := by
  rw [add_comm, run_add, run, run, one_mul]
  exact congrArg _ (run_congr fun i _ => by rw [add_comm])

theorem bits_lt {m i : ℕ} {l : List ℕ} (h : i + 1 < size l) : bits (m :: l) i = bits l i := if_pos h

theorem bits_ge {m i : ℕ} {l : List ℕ} (h : ¬ i + 1 < size l) : bits (m :: l) i = decide (i + 1 ≠ size l) := if_neg h

/-- The product over the strands that do not end a block. -/
theorem run_bits (g : ℕ → A) : ∀ (l : List ℕ) (k : ℕ), size l = k + 1 →
    run (fun i => if bits l i then g i else 1) k = cycles g l
  | [], k, h => by simp [size] at h
  | m :: l, k, h => by
    rw [size_cons] at h
    obtain rfl : k = size l + m := by omega
    rw [cycles, run_add]
    have h2 : run (fun i => if bits (m :: l) (size l + i) then g (size l + i) else 1) m =
        run (fun i => g (size l + i)) m := run_congr fun i _ => by
      
      by_cases h0 : size l + i + 1 = size l
      · omega
      · rw [bits_ge (by omega), if_pos (by simpa using h0)]
    rw [h2]
    congr 1
    rcases Nat.eq_zero_or_pos (size l) with h0 | h0
    · cases l with
      | nil => rfl
      | cons a l => rw [size_cons] at h0; omega
    · obtain ⟨s, hs⟩ : ∃ s, size l = s + 1 := ⟨size l - 1, by omega⟩
      rw [← run_bits g l s hs, hs, run]
      have h3 : (if bits (m :: l) s = true then g s else 1) = 1 := by
        rw [bits_ge (by omega)]; simp [hs]
      rw [h3, mul_one]
      exact run_congr fun i hi => by rw [bits_lt (by omega)]

end Monoid

section Intertwine

variable {R M N : Type*} [CommRing R] [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N]

theorem run_comp {g' : ℕ → Module.End R N} {g : ℕ → Module.End R M} (c : M →ₗ[R] N) :
    ∀ {k : ℕ}, (∀ i < k, g' i ∘ₗ c = c ∘ₗ g i) → run g' k ∘ₗ c = c ∘ₗ run g k
  | 0, _ => rfl
  | k + 1, h => by
    rw [run, run, Module.End.mul_eq_comp, LinearMap.comp_assoc, h k (by omega), ← LinearMap.comp_assoc,
      run_comp c fun i hi => h i (by omega)]
    rfl

theorem cycles_comp {g' : ℕ → Module.End R N} {g : ℕ → Module.End R M} (c : M →ₗ[R] N) :
    ∀ {l : List ℕ}, (∀ i, i + 1 < size l → g' i ∘ₗ c = c ∘ₗ g i) → cycles g' l ∘ₗ c = c ∘ₗ cycles g l
  | [], _ => rfl
  | m :: l, h => by
    rw [size_cons] at h
    rw [cycles, cycles, Module.End.mul_eq_comp, LinearMap.comp_assoc, run_comp c fun i hi => h (size l + i) (by omega),
      ← LinearMap.comp_assoc, cycles_comp c fun i hi => h i (by omega)]
    rfl

end Intertwine

variable {R : Type*} [CommRing R] {d : ℕ} {q qi : R} {m n : ℕ}

/-! ## Traces -/

theorem trace_eq_sum_diag {A : Type*} [Fintype A] [DecidableEq A] (f : Module.End R (A → R)) :
    LinearMap.trace R _ f = ∑ a, f (Pi.single a 1) a := by
  rw [LinearMap.trace_eq_matrix_trace R (Pi.basisFun R A)]
  refine sum_congr rfl fun a _ => ?_
  change LinearMap.toMatrix _ _ _ a a = _
  rw [LinearMap.toMatrix_apply, Pi.basisFun_apply, Pi.basisFun_repr]

theorem trace_opV_opW (f : Module.End R (Tensor R d m)) (g : Module.End R (Tensor R d n)) :
    LinearMap.trace R _ (opV R d m n f * opW R d m n g) = LinearMap.trace R _ f * LinearMap.trace R _ g := by
  rw [trace_eq_sum_diag, trace_eq_sum_diag, trace_eq_sum_diag, Fintype.sum_prod_type, sum_mul]
  refine sum_congr rfl fun a _ => ?_
  rw [mul_sum]
  refine sum_congr rfl fun b _ => ?_
  rw [Module.End.mul_apply, opV_apply]
  have h : (fun a' => opW R d m n g (Pi.single (a, b) 1) (a', b)) = g (Pi.single b 1) b • Pi.single a 1 := by
    funext a'
    rw [opW_apply, Pi.smul_apply, smul_eq_mul]
    by_cases ha : a' = a
    · subst ha
      rw [Pi.single_eq_same, mul_one]
      refine congrArg (fun u => g u b) (funext fun b' => ?_)
      simp only [Pi.single_apply, Prod.mk.injEq, true_and]
    · rw [Pi.single_eq_of_ne ha, mul_zero]
      have : (fun b' => (Pi.single (a, b) 1 : (Fin m → Fin d) × (Fin n → Fin d) → R) (a', b')) = 0 := by
        funext b'
        rw [Pi.single_apply, if_neg fun h => ha (Prod.mk.inj h).1]; rfl
      rw [this, map_zero]; rfl
  rw [h, map_smul, Pi.smul_apply, smul_eq_mul, mul_comm]

/-- The generators of the Hecke algebra, numbered by all natural numbers. -/
noncomputable def sg (q qi : R) (n i : ℕ) : Hecke R q qi n := if h : i < n then Hecke.σ R q qi n ⟨i, h⟩ else 1

theorem word_eq_cycles (l : List ℕ) (n : ℕ) (hl : size l = n + 1) :
    HeckeFrobenius.word q qi (fun _ => false) (bits l) n = cycles (sg q qi n) l := by
  rw [← run_bits _ l n hl]
  generalize bits l = b
  clear hl
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [HeckeFrobenius.word, if_neg (by simp), ih, run]
    refine congrArg₂ (· * ·) ((map_run (heckeIncl R q qi n) _ _).trans (run_congr fun i hi => ?_)) ?_
    · split_ifs
      · rw [sg, sg, dif_pos hi, dif_pos (by omega)]
        exact heckeIncl_σ ..
      · exact map_one _
    · rw [nextGen, sg, dif_pos (Nat.lt_succ_self n)]
      rfl

theorem jimboEnd_cycles (hqi : q * qi = 1) (l : List ℕ) (hl : size l = n + 1) :
    jimboEnd (d := d) hqi (cycles (sg q qi n) l) = cycles (brd q qi (n + 1)) l := by
  refine (map_cycles (jimboEnd (d := d) hqi) _ _).trans (cycles_congr fun i hi => ?_)
  rw [sg, dif_pos (by omega)]
  exact (jimboEnd_σ ..).trans (brd_eq q qi ⟨i, by omega⟩).symm

theorem eq_nil_of_size {l : List ℕ} (hl : size l = 0) : l = [] := by
  cases l with
  | nil => rfl
  | cons a l => rw [size_cons] at hl; omega

/-- The diagonal operator of `x` on words. -/
def diagW (x : Fin d → R) (n : ℕ) : Module.End R (Tensor R d n) where
  toFun v := fun a : Fin n → Fin d => (∏ k, x (a k)) * v a
  map_add' v w := funext fun a => mul_add (∏ k, x (a k)) (v a) (w a)
  map_smul' c v := funext fun a => by
    simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

/-- **The trace on one cycle for every block** (Ram). -/
theorem trace_cycles (hqi : q * qi = 1) (x : Fin d → R) (l : List ℕ) (hl : size l = n) :
    LinearMap.trace R _ (diagW x n * cycles (brd q qi n) l) = (l.map fun m => ramPoly q qi (m + 1) x).prod := by
  cases n with
  | zero =>
    rw [eq_nil_of_size hl, cycles, mul_one, trace_eq_sum_diag, List.map_nil, List.prod_nil, Fintype.sum_unique]
    change (∏ k : Fin 0, x ((default : Fin 0 → Fin d) k)) * (Pi.single default 1 : Tensor R d 0) default = 1
    rw [Fin.prod_univ_zero, one_mul, Pi.single_eq_same]
  | succ n =>
    rw [← HeckeTensorFrobenius.trace_diag_word hqi x (fun _ => false) l hl, word_eq_cycles l n hl,
      jimboEnd_cycles hqi l hl]
    rfl

/-! ## Contractions -/

/-- The contraction of the last letter of `V^{⊗m}` with the first of `W^{⊗n}`. -/
def con0 (R : Type*) [CommRing R] (d : ℕ) (q : R) : (m n : ℕ) → Module.End R ((Fin m → Fin d) × (Fin n → Fin d) → R)
  | m + 1, n + 1 => cup q m n ∘ₗ cap q m n
  | 0, _ => 0
  | _ + 1, 0 => 0

/-- The contraction of the letter `m − 1 − k` of `V^{⊗m}` with the letter `k` of `W^{⊗n}`. -/
def con (d : ℕ) (q qi : R) (m n : ℕ) : ℕ → Module.End R ((Fin m → Fin d) × (Fin n → Fin d) → R)
  | 0 => con0 R d q m n
  | k + 1 => opV R d m n (brd q qi m (m - 2 - k)) * opW R d m n (brd qi q n k) * con d q qi m n k *
      opW R d m n (bri qi q n k) * opV R d m n (bri q qi m (m - 2 - k))

theorem con_succ (d : ℕ) (q qi : R) (m n k : ℕ) : con d q qi m n (k + 1) =
    opV R d m n (brd q qi m (m - 2 - k)) * opW R d m n (brd qi q n k) * con d q qi m n k *
      opW R d m n (bri qi q n k) * opV R d m n (bri q qi m (m - 2 - k)) := rfl

theorem con_succ_cup (hqi : q * qi = 1) : ∀ k, k < m → k < n →
    con d q qi (m + 1) (n + 1) (k + 1) ∘ₗ cup q m n = cup q m n ∘ₗ con d q qi m n k
  | 0, hm, hn => by
    obtain ⟨m, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by omega⟩
    obtain ⟨n, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
    refine LinearMap.ext fun v => ?_
    change opV R d (m + 2) (n + 2) (brd q qi (m + 2) m) (opW R d (m + 2) (n + 2) (brd qi q (n + 2) 0)
      (cup q (m + 1) (n + 1) (cap q (m + 1) (n + 1) (opW R d (m + 2) (n + 2) (bri qi q (n + 2) 0)
        (opV R d (m + 2) (n + 2) (bri q qi (m + 2) m) (cup q (m + 1) (n + 1) v)))))) =
      cup q (m + 1) (n + 1) (cup q m n (cap q m n v))
    rw [cap_bri_bri_cup hqi, opW_cup_cup, ← Module.End.mul_apply, ← map_mul, brd_mul_bri hqi, map_one,
      Module.End.one_apply]
  | k + 1, hm, hn => by
    have h1 : m + 1 - 2 - (k + 1) = m - 2 - k := by omega
    rw [con_succ d q qi (m + 1) (n + 1) (k + 1), con_succ d q qi m n k, h1]
    have e1 : ∀ v, opV R d (m + 1) (n + 1) (bri q qi (m + 1) (m - 2 - k)) (cup q m n v) =
        cup q m n (opV R d m n (bri q qi m (m - 2 - k)) v) :=
      LinearMap.congr_fun (cup_opV (extL_bri (by omega)))
    have e2 : ∀ v, opW R d (m + 1) (n + 1) (bri qi q (n + 1) (k + 1)) (cup q m n v) =
        cup q m n (opW R d m n (bri qi q n k) v) := LinearMap.congr_fun (cup_opW (extR_bri k))
    have e3 : ∀ v, con d q qi (m + 1) (n + 1) (k + 1) (cup q m n v) = cup q m n (con d q qi m n k v) :=
      LinearMap.congr_fun (con_succ_cup hqi k (by omega) (by omega))
    have e4 : ∀ v, opW R d (m + 1) (n + 1) (brd qi q (n + 1) (k + 1)) (cup q m n v) =
        cup q m n (opW R d m n (brd qi q n k) v) := LinearMap.congr_fun (cup_opW (extR_brd k))
    have e5 : ∀ v, opV R d (m + 1) (n + 1) (brd q qi (m + 1) (m - 2 - k)) (cup q m n v) =
        cup q m n (opV R d m n (brd q qi m (m - 2 - k)) v) :=
      LinearMap.congr_fun (cup_opV (extL_brd (by omega)))
    refine LinearMap.ext fun v => ?_
    simp only [LinearMap.comp_apply, Module.End.mul_apply, e1, e2, e3, e4, e5]

/-! ## The standard elements -/

/-- `T_{ζ⁺} ⊗ e^{⊗h} ⊗ T*_{ζ⁻}`, without the powers of `q`. -/
def stdOp (d : ℕ) (q qi : R) (m n h : ℕ) (l l' : List ℕ) : Module.End R ((Fin m → Fin d) × (Fin n → Fin d) → R) :=
  opV R d m n (cycles (brd q qi m) l) * run (con d q qi m n) h * opW R d m n (cycles (fun j => brd qi q n (h + j)) l')

theorem diag_mixed (x : Fin d → R) :
    diag (mixed q qi m n) x = opV R d m n (diagW x m) * opW R d m n (diagW (cowt x) n) :=
  LinearMap.ext fun v => funext fun ⟨a, b⟩ => by
    change (∏ k, x (a k)) * (∏ k, cowt x (b k)) * v (a, b) = (∏ k, x (a k)) * ((∏ k, cowt x (b k)) * v (a, b))
    rw [mul_assoc]

/-- **The trace on the standard elements.** -/
theorem trace_stdOp (hqi : q * qi = 1) (x : Fin d → R) (l l' : List ℕ) : ∀ (h m n : ℕ), size l + h = m → size l' + h = n →
    LinearMap.trace R _ (diag (mixed q qi m n) x * stdOp d q qi m n h l l') =
      ((∏ y, x y) * ∑ k ∈ range d, (q ^ 2) ^ k) ^ h *
        ((l.map fun m => ramPoly q qi (m + 1) x).prod * (l'.map fun m => ramPoly qi q (m + 1) (cowt x)).prod)
  | 0, m, n, hm, hn => by
    rw [pow_zero, one_mul, ← trace_cycles hqi x l hm, ← trace_cycles (by rw [mul_comm, hqi]) (cowt x) l' hn,
      ← trace_opV_opW, stdOp, run, mul_one, diag_mixed, map_mul (opV R d m n), map_mul (opW R d m n)]
    simp only [Nat.zero_add]
    congr 1
    rw [mul_assoc, mul_assoc, ← mul_assoc (opW R d m n _), ← (opV_opW _ _).eq, mul_assoc]
  | h + 1, m + 1, n + 1, hm, hn => by
    have ih := trace_stdOp hqi x l l' h m n (by omega) (by omega)
    have e1 : ∀ v, opV R d (m + 1) (n + 1) (cycles (brd q qi (m + 1)) l) (cup q m n v) =
        cup q m n (opV R d m n (cycles (brd q qi m) l) v) := by
      have h1 := cycles_comp (cup (d := d) q m n) (l := l) (g' := fun i => opV R d (m + 1) (n + 1) (brd q qi (m + 1) i))
        (g := fun i => opV R d m n (brd q qi m i)) fun i hi => cup_opV (extL_brd (by omega))
      intro v
      have h2 := LinearMap.congr_fun h1 v
      rw [← map_cycles (opV R d (m + 1) (n + 1)), ← map_cycles (opV R d m n)] at h2
      exact h2
    have e2 : ∀ v, opW R d (m + 1) (n + 1) (cycles (fun j => brd qi q (n + 1) (h + 1 + j)) l') (cup q m n v) =
        cup q m n (opW R d m n (cycles (fun j => brd qi q n (h + j)) l') v) := by
      have h1 := cycles_comp (cup (d := d) q m n) (l := l')
        (g' := fun i => opW R d (m + 1) (n + 1) (brd qi q (n + 1) (h + 1 + i)))
        (g := fun i => opW R d m n (brd qi q n (h + i))) fun i hi => cup_opW (by
          rw [show h + 1 + i = h + i + 1 by omega]; exact extR_brd _)
      intro v
      have h2 := LinearMap.congr_fun h1 v
      rw [← map_cycles (opW R d (m + 1) (n + 1)) fun j => brd qi q (n + 1) (h + 1 + j),
        ← map_cycles (opW R d m n) fun j => brd qi q n (h + j)] at h2
      exact h2
    have e3 : ∀ v, run (fun i => con d q qi (m + 1) (n + 1) (i + 1)) h (cup q m n v) =
        cup q m n (run (con d q qi m n) h v) :=
      LinearMap.congr_fun (run_comp (cup (d := d) q m n) fun i hi => con_succ_cup hqi i (by omega) (by omega))
    have e4 : ∀ v, diag (mixed (d := d) q qi (m + 1) (n + 1)) x (cup q m n v) =
        (∏ y, x y) • cup q m n (diag (mixed q qi m n) x v) := fun v => cup_wt q qi x v
    set c := cup (d := d) q m n with hc
    set Y := cap (d := d) q m n ∘ₗ run (fun i => con d q qi (m + 1) (n + 1) (i + 1)) h ∘ₗ
      opW R d (m + 1) (n + 1) (cycles (fun j => brd qi q (n + 1) (h + 1 + j)) l') with hY
    have h1 : diag (mixed q qi (m + 1) (n + 1)) x * stdOp d q qi (m + 1) (n + 1) (h + 1) l l' =
        ((∏ y, x y) • c ∘ₗ (diag (mixed q qi m n) x * opV R d m n (cycles (brd q qi m) l))) ∘ₗ Y := by
      refine LinearMap.ext fun v => ?_
      rw [stdOp, run_succ']
      change diag _ x (opV R d (m + 1) (n + 1) _ (c (Y v))) = _
      rw [e1, e4]
      rfl
    rw [h1, LinearMap.trace_comp_comm', LinearMap.comp_smul, map_smul, ← LinearMap.comp_assoc, LinearMap.trace_comp_comm']
    have h2 : (diag (mixed q qi m n) x * opV R d m n (cycles (brd q qi m) l)) ∘ₗ Y ∘ₗ c =
        (∑ k ∈ range d, (q ^ 2) ^ k) • (diag (mixed q qi m n) x * stdOp d q qi m n h l l') := by
      refine LinearMap.ext fun v => ?_
      change diag _ x (opV R d m n _ (cap q m n (run (fun i => con d q qi (m + 1) (n + 1) (i + 1)) h (opW R d (m + 1) (n + 1) _ (c v))))) = _
      rw [e2, e3, cap_cup, map_smul, map_smul]
      rfl
    rw [h2, map_smul, ih, smul_eq_mul, smul_eq_mul, pow_succ]
    ring

end QOU.SchurWeyl.MixedTensor
