import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.RingTheory.Polynomial.Basic
import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Algebra.Exact
import Mathlib.Algebra.Polynomial.Taylor

/-!
# Multiplicities of the joint generalised eigenvalues of commuting operators

A family `x 0, …, x (n - 1)` of commuting operators on a finite-dimensional space, all killed by one
polynomial `∏ a ∈ S, (X - a) ^ N`. For a word `w` and a stable
subspace `V`, `chS x n w V` is the dimension of the part of `V` on which every `x l - w l` is
nilpotent. It is additive (`chS_map`, `chS_ker_add`), and nonzero for some `w` when `V ≠ ⊥`
(`exists_chS_ne_zero`).

-- Ref: [kleshchev2005linear] A. Kleshchev, Linear and Projective Representations of Symmetric
-- Groups, Cambridge Tracts in Mathematics 163, §4.1
-/

set_option autoImplicit false

namespace ModularBranching

open Polynomial Module

variable {k : Type*} [Field k] [DecidableEq k] (S : Finset k) (N : ℕ)

/-- The polynomial that kills all operators. -/
noncomputable def ann : k[X] := ∏ a ∈ S, (X - C a) ^ N

omit [DecidableEq k] in
theorem coprime_ann {T : Finset k} {a : k} (ha : a ∉ T) (m : ℕ) :
    IsCoprime ((X - C a) ^ m) (ann T N) :=
  IsCoprime.prod_right fun _ hb => IsCoprime.pow
    (isCoprime_X_sub_C_of_isUnit_sub (sub_ne_zero.2 fun h : a = _ => ha (h.symm ▸ hb)).isUnit)

/-- A polynomial that is `1` modulo `(X - a) ^ N` and `0` modulo the other factors of `ann`. -/
noncomputable def idem (a : k) : k[X] :=
  if _ha : a ∈ S then
    (coprime_ann N (Finset.notMem_erase a S) N).choose_spec.choose * ann (S.erase a) N else 0

theorem idem_of_notMem {a : k} (ha : a ∉ S) : idem S N a = 0 := by simp [idem, ha]

theorem idem_spec {a : k} (ha : a ∈ S) :
    (∃ u, idem S N a = 1 - u * (X - C a) ^ N) ∧ ∃ v, idem S N a = v * ann (S.erase a) N := by
  have h := coprime_ann N (Finset.notMem_erase a S) N
  rw [idem, dif_pos ha]
  exact ⟨⟨h.choose, eq_sub_of_add_eq' h.choose_spec.choose_spec⟩, _, rfl⟩

theorem ann_eq {a : k} (ha : a ∈ S) : ann S N = (X - C a) ^ N * ann (S.erase a) N :=
  (Finset.mul_prod_erase S _ ha).symm

theorem ann_dvd_idem_sum : ann S N ∣ ∑ a ∈ S, idem S N a - 1 := by
  refine Finset.prod_dvd_of_coprime (fun a _ b _ hab => IsCoprime.pow
    (isCoprime_X_sub_C_of_isUnit_sub (sub_ne_zero.2 hab).isUnit)) fun a ha => ?_
  obtain ⟨u, hu⟩ := (idem_spec S N ha).1
  rw [← Finset.add_sum_erase S _ ha, add_sub_right_comm]
  refine dvd_add ⟨-u, by rw [hu]; ring⟩ (Finset.dvd_sum fun b hb => ?_)
  obtain ⟨v, hv⟩ := (idem_spec S N (Finset.mem_of_mem_erase hb)).2
  rw [hv]
  exact Dvd.dvd.mul_left (Finset.dvd_prod_of_mem _
    (Finset.mem_erase.2 ⟨(Finset.ne_of_mem_erase hb).symm, ha⟩)) v

variable {M : Type*} [AddCommGroup M] [Module k M]

omit [DecidableEq k] in
theorem map_aeval {M' : Type*} [AddCommGroup M'] [Module k M'] {f : M →ₗ[k] M'} {a : End k M}
    {b : End k M'} (h : ∀ v, f (a v) = b (f v))
    (p : k[X]) (v : M) : f (aeval a p v) = aeval b p (f v) := by
  induction p using Polynomial.induction_on' generalizing v with
  | add p r hp hr => simp [hp, hr]
  | monomial m c =>
    have : ∀ (m : ℕ) v, f ((a ^ m) v) = (b ^ m) (f v) := by
      intro m
      induction m with
      | zero => intro v; rfl
      | succ m ih => intro v; rw [pow_succ, pow_succ, Module.End.mul_apply, Module.End.mul_apply,
          ih, h]
    simp [aeval_monomial, this]

omit [DecidableEq k] in
theorem commute_aeval {a g : End k M} (h : Commute a g) (p : k[X]) : Commute (aeval a p) g :=
  LinearMap.ext fun v => (map_aeval (f := g) (fun v => (LinearMap.congr_fun h v).symm) p v).symm

section one

variable {S N} {f : End k M} (hf : aeval f (ann S N) = 0)

theorem aeval_idem_apply_of_pow {a : k} {m : ℕ} {v : M} (hv : ((f - algebraMap k
    (End k M) a) ^ m) v = 0)
    (hf : aeval f (ann S N) = 0) : aeval f (idem S N a) v = v := by
  have e1 : ∀ m, aeval f ((X - C a) ^ m) = (f - algebraMap k (End k M) a) ^ m := by simp
  by_cases ha : a ∈ S
  · have h1 : aeval f ((X - C a) ^ N) v = 0 := by
      obtain ⟨r, s, hrs⟩ := coprime_ann N (Finset.notMem_erase a S) m
      have h2 := congrArg (fun p => aeval f p (aeval f ((X - C a) ^ N) v)) hrs
      simp only [map_add, map_mul, map_one, LinearMap.add_apply, Module.End.mul_apply,
        Module.End.one_apply] at h2
      have h3 : aeval f (ann (S.erase a) N) (aeval f ((X - C a) ^ N) v) = 0 := by
        rw [← Module.End.mul_apply, ← map_mul, mul_comm, ← ann_eq S N ha, hf]; rfl
      have h4 : aeval f ((X - C a) ^ m) (aeval f ((X - C a) ^ N) v) = 0 := by
        rw [← Module.End.mul_apply, ← map_mul, mul_comm, map_mul, Module.End.mul_apply, e1 m, hv,
          map_zero]
      rw [← h2, h3, h4, map_zero, map_zero, add_zero]
    obtain ⟨u, hu⟩ := (idem_spec S N ha).1
    rw [hu, map_sub, map_mul, LinearMap.sub_apply, Module.End.mul_apply, h1]
    simp
  · obtain ⟨r, s, hrs⟩ := coprime_ann N ha m
    have h2 := congrArg (fun p => aeval f p v) hrs
    simp only [map_add, map_mul, map_one, LinearMap.add_apply, Module.End.mul_apply,
      Module.End.one_apply, hf, e1, hv, map_zero, LinearMap.zero_apply, add_zero] at h2
    rw [← h2, map_zero]

include hf in
theorem pow_aeval_idem (a : k) (v : M) :
    ((f - algebraMap k (End k M) a) ^ N) (aeval f (idem S N a) v) = 0 := by
  by_cases ha : a ∈ S
  · obtain ⟨w, hw⟩ := (idem_spec S N ha).2
    have e1 : aeval f ((X - C a) ^ N) = (f - algebraMap k (End k M) a) ^ N := by simp
    rw [← e1, ← Module.End.mul_apply, ← map_mul, hw, mul_left_comm, ← ann_eq S N ha, map_mul, hf]
    simp
  · simp [idem_of_notMem S N ha]

include hf in
theorem aeval_idem_idem (a : k) (v : M) :
    aeval f (idem S N a) (aeval f (idem S N a) v) = aeval f (idem S N a) v :=
  aeval_idem_apply_of_pow (pow_aeval_idem hf a v) hf

include hf in
theorem sum_aeval_idem (v : M) : ∑ a ∈ S, aeval f (idem S N a) v = v := by
  obtain ⟨u, hu⟩ := ann_dvd_idem_sum S N
  have h := congrArg (fun p => aeval f p v) hu
  simp only [map_sub, map_sum, map_one, map_mul, hf, zero_mul, LinearMap.zero_apply,
    LinearMap.sub_apply, LinearMap.sum_apply, Module.End.one_apply] at h
  exact sub_eq_zero.1 h

end one

/-- Commuting operators `x 0, …, x (n - 1)` that are all killed by `ann S N`. -/
structure Good (x : ℕ → End k M) (n : ℕ) : Prop where
  comm : ∀ i < n, ∀ j < n, Commute (x i) (x j)
  ann : ∀ l < n, aeval (x l) (ann S N) = 0

/-- The projection to the joint generalised eigenspace of the word `w`. -/
noncomputable def pr (x : ℕ → End k M) : ℕ → (ℕ → k) → End k M
  | 0, _ => 1
  | n + 1, w => pr x n w * aeval (x n) (idem S N (w n))

/-- The multiplicity of the word `w` in a subspace that is stable under the operators. -/
noncomputable def chS (x : ℕ → End k M) (n : ℕ) (w : ℕ → k) (V : Submodule k M) : ℕ :=
  finrank k (V.map (pr S N x n w))

variable {S N}

omit [DecidableEq k] in
theorem Good.mono {x : ℕ → End k M} {n m : ℕ} (h : Good S N x n) (hm : m ≤ n) : Good S N x m :=
  ⟨fun i hi j hj => h.comm i (hi.trans_le hm) j (hj.trans_le hm),
    fun l hl => h.ann l (hl.trans_le hm)⟩

theorem commute_pr {x : ℕ → End k M} {n : ℕ} {g : End k M} (hg : ∀ i < n, Commute (x i) g)
    (w : ℕ → k) : Commute (pr S N x n w) g := by
  induction n with
  | zero => exact Commute.one_left g
  | succ n ih =>
    refine (ih fun i hi => hg i (hi.trans n.lt_succ_self)).mul_left ?_
    exact commute_aeval (hg n n.lt_succ_self) _

/-- A vector is fixed by the projection when every `x l - w l` is nilpotent on it. -/
theorem pr_eq_self {x : ℕ → End k M} {n : ℕ} (h : ∀ l < n, aeval (x l) (ann S N) = 0) {w : ℕ → k}
    {v : M} (hv : ∀ l < n, ∃ m, ((x l - algebraMap k (End k M) (w l)) ^ m) v = 0) :
    pr S N x n w v = v := by
  induction n with
  | zero => rfl
  | succ n ih =>
    obtain ⟨m, hm⟩ := hv n n.lt_succ_self
    rw [pr, Module.End.mul_apply, aeval_idem_apply_of_pow hm (h n n.lt_succ_self)]
    exact ih (fun l hl => h l (hl.trans n.lt_succ_self)) fun l hl => hv l (hl.trans n.lt_succ_self)

theorem pow_pr {x : ℕ → End k M} {n : ℕ} (h : Good S N x n) (w : ℕ → k) (v : M) :
    ∀ l < n, ((x l - algebraMap k (End k M) (w l)) ^ N) (pr S N x n w v) = 0 := by
  induction n generalizing v with
  | zero => intro l hl; omega
  | succ n ih =>
    intro l hl
    rcases Nat.lt_succ_iff_lt_or_eq.1 hl with h1 | rfl
    · rw [pr, Module.End.mul_apply]
      exact ih (h.mono n.le_succ) _ l h1
    · have h2 : Commute (pr S N x l w) (aeval (x l) (idem S N (w l))) :=
        commute_pr (fun i hi => (commute_aeval (h.comm l hl i (hi.trans hl)) _).symm) w
      rw [pr, h2.eq, Module.End.mul_apply]
      exact pow_aeval_idem (h.ann l hl) _ _

theorem pr_pr {x : ℕ → End k M} {n : ℕ} (h : Good S N x n) (w : ℕ → k) (v : M) :
    pr S N x n w (pr S N x n w v) = pr S N x n w v :=
  pr_eq_self h.ann fun l hl => ⟨N, pow_pr h w v l hl⟩

/-- `v` lies in the image of the projection when every `x l - w l` is nilpotent on it. -/
theorem mem_range_pr {x : ℕ → End k M} {n : ℕ} (h : Good S N x n) {w : ℕ → k} {v : M} :
    v ∈ LinearMap.range (pr S N x n w) ↔
      ∀ l < n, ∃ m, ((x l - algebraMap k (End k M) (w l)) ^ m) v = 0 :=
  ⟨by rintro ⟨u, rfl⟩ l hl; exact ⟨N, pow_pr h w u l hl⟩, fun hv => ⟨v, pr_eq_self h.ann hv⟩⟩

theorem pr_congr {x : ℕ → End k M} {n : ℕ} {w w' : ℕ → k} (h : ∀ l < n, w l = w' l) :
    pr S N x n w = pr S N x n w' := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [pr, pr, ih fun l hl => h l (hl.trans n.lt_succ_self), h n n.lt_succ_self]

theorem chS_congr {x : ℕ → End k M} {n : ℕ} {w w' : ℕ → k} (h : ∀ l < n, w l = w' l)
    (V : Submodule k M) : chS S N x n w V = chS S N x n w' V := by rw [chS, chS, pr_congr h]

theorem mem_of_pr {x : ℕ → End k M} {n : ℕ} (h : ∀ l < n, aeval (x l) (ann S N) = 0)
    (A : Submodule k M) {v : M} (hv : ∀ w, pr S N x n w v ∈ A) : v ∈ A := by
  induction n generalizing v with
  | zero => exact hv 0
  | succ n ih =>
    rw [← sum_aeval_idem (h n n.lt_succ_self) v]
    refine Submodule.sum_mem _ fun a _ => ih (fun l hl => h l (hl.trans n.lt_succ_self)) fun w => ?_
    have h1 := hv (Function.update w n a)
    rw [pr, Module.End.mul_apply, Function.update_self] at h1
    rwa [pr_congr (w := w) (w' := Function.update w n a)
      fun l hl => (Function.update_of_ne hl.ne _ _).symm]

theorem eq_zero_of_pr {x : ℕ → End k M} {n : ℕ} (h : ∀ l < n, aeval (x l) (ann S N) = 0) {v : M}
    (hv : ∀ w, pr S N x n w v = 0) : v = 0 :=
  (Submodule.mem_bot k).1 (mem_of_pr h ⊥ fun w => (Submodule.mem_bot k).2 (hv w))

/-- A nonzero space has a word of nonzero multiplicity. -/
theorem exists_chS_ne_zero [FiniteDimensional k M] {x : ℕ → End k M} {n : ℕ}
    (h : ∀ l < n, aeval (x l) (ann S N) = 0) {V : Submodule k M} (hV : V ≠ ⊥) :
    ∃ w, chS S N x n w V ≠ 0 := by
  by_contra hc
  push_neg at hc
  obtain ⟨v, hv, hv0⟩ := V.exists_mem_ne_zero_of_ne_bot hV
  refine hv0 (eq_zero_of_pr h fun w => ?_)
  have h1 := Submodule.finrank_eq_zero.1 (hc w)
  exact (Submodule.mem_bot k).1 (h1 ▸ Submodule.mem_map_of_mem hv)

/-- If no word with the last letter `c` occurs, then `c` is not an eigenvalue of the last operator.
-/
theorem eq_zero_of_word [FiniteDimensional k M] {x : ℕ → End k M} {n : ℕ} (h : Good S N x (n + 1))
    {c : k} (hc : ∀ w : ℕ → k, w n = c → chS S N x (n + 1) w ⊤ = 0) {v : M} {m : ℕ}
    (hv : ((x n - algebraMap k (End k M) c) ^ m) v = 0) : v = 0 := by
  refine eq_zero_of_pr h.ann fun w => ?_
  by_cases hw : w n = c
  · have h1 : (⊤ : Submodule k M).map (pr S N x (n + 1) w) = ⊥ := Submodule.finrank_eq_zero.1
      (hc w hw)
    exact (Submodule.eq_bot_iff _).1 h1 _ ⟨v, trivial, rfl⟩
  · set g := aeval (x n) (idem S N (w n))
    have h1 : ((x n - algebraMap k (End k M) (w n)) ^ N) (g v) = 0 :=
      pow_aeval_idem (h.ann n (Nat.lt_succ_self n)) _ v
    have h2 : aeval (x n) ((X - C c) ^ m) (g v) = 0 := by
      have h3 := LinearMap.congr_fun (commute_aeval (Commute.refl (x n)) ((X - C c) ^ m)) v
      have h4 : Commute (aeval (x n) ((X - C c) ^ m)) g :=
        commute_aeval (commute_aeval (Commute.refl (x n)) _).symm _
      have h5 := LinearMap.congr_fun h4 v
      rw [Module.End.mul_apply, Module.End.mul_apply] at h5
      rw [h5]
      have h6 : aeval (x n) ((X - C c) ^ m) = (x n - algebraMap k (End k M) c) ^ m := by simp
      rw [h6, hv, map_zero]
    have h3 : aeval (x n) ((X - C (w n)) ^ N) (g v) = 0 := by
      have h6 : aeval (x n) ((X - C (w n)) ^ N) = (x n - algebraMap k (End k M) (w n)) ^ N :=
          by simp
      rw [h6, h1]
    obtain ⟨a, b, hab⟩ : IsCoprime ((X - C (w n)) ^ N) ((X - C c) ^ m) :=
      IsCoprime.pow (isCoprime_X_sub_C_of_isUnit_sub (sub_ne_zero.2 hw).isUnit)
    have h7 := congrArg (fun p => aeval (x n) p (g v)) hab
    simp only [map_add, map_mul, LinearMap.add_apply, Module.End.mul_apply, h2, h3, map_zero,
      add_zero, map_one, Module.End.one_apply] at h7
    show pr S N x n w (g v) = 0
    rw [← h7, map_zero]

theorem chS_mono [FiniteDimensional k M] {x : ℕ → End k M} {n : ℕ} {w : ℕ → k}
    {V V' : Submodule k M} (h : V ≤ V') : chS S N x n w V ≤ chS S N x n w V' :=
  Submodule.finrank_mono (Submodule.map_mono h)

omit [DecidableEq k] in
theorem aeval_mem {f : End k M} {V : Submodule k M} (h : ∀ v ∈ V, f v ∈ V) (p : k[X]) {v : M}
    (hv : v ∈ V) : aeval f p v ∈ V := by
  have h1 := map_aeval (f := V.subtype) (a := f.restrict h) (b := f) (fun _ => rfl) p ⟨v, hv⟩
  exact h1 ▸ (aeval (f.restrict h) p ⟨v, hv⟩).2

omit [DecidableEq k] in
theorem aeval_sub_mem {f g φ : End k M} {F V : Submodule k M} (hF : ∀ v ∈ F, f v ∈ F)
    (hV : ∀ v ∈ V, g v ∈ V) (h : ∀ v ∈ V, f (φ v) - φ (g v) ∈ F) (p : k[X]) :
    ∀ v ∈ V, aeval f p (φ v) - φ (aeval g p v) ∈ F := by
  have h1 : ∀ (m : ℕ), ∀ v ∈ V, (f ^ m) (φ v) - φ ((g ^ m) v) ∈ F := by
    intro m
    induction m with
    | zero => intro v _; simp
    | succ m ih =>
      intro v hv
      have a1 := hF _ (ih v hv)
      have a2 : (g ^ m) v ∈ V := by
        have := aeval_mem hV (X ^ m) hv
        simpa using this
      have a3 := F.add_mem a1 (h _ a2)
      rw [map_sub, sub_add_sub_cancel] at a3
      rwa [pow_succ', pow_succ', Module.End.mul_apply, Module.End.mul_apply]
  induction p using Polynomial.induction_on' with
  | add p r hp hr =>
    intro v hv
    have := F.add_mem (hp v hv) (hr v hv)
    simp only [map_add, LinearMap.add_apply]
    rwa [add_sub_add_comm]
  | monomial m c =>
    intro v hv
    have := F.smul_mem c (h1 m v hv)
    simpa [aeval_monomial, smul_sub] using this

theorem pr_mem {x : ℕ → End k M} {n : ℕ} {V : Submodule k M} (h : ∀ l < n, ∀ v ∈ V, x l v ∈ V)
    (w : ℕ → k) {v : M} (hv : v ∈ V) : pr S N x n w v ∈ V := by
  induction n generalizing v with
  | zero => exact hv
  | succ n ih =>
    exact ih (fun l hl => h l (hl.trans n.lt_succ_self)) (aeval_mem (h n n.lt_succ_self) _ hv)

section maps

variable {M' M'' : Type*} [AddCommGroup M'] [Module k M'] [AddCommGroup M''] [Module k M'']
  {x : ℕ → End k M} {y : ℕ → End k M'} {z : ℕ → End k M''} {n : ℕ}

theorem map_pr {f : M →ₗ[k] M'} (h : ∀ l < n, ∀ v, f (x l v) = y l (f v)) (w : ℕ → k) (v : M) :
    f (pr S N x n w v) = pr S N y n w (f v) := by
  induction n generalizing v with
  | zero => rfl
  | succ n ih =>
    rw [pr, pr, Module.End.mul_apply, Module.End.mul_apply,
      ih (fun l hl => h l (hl.trans n.lt_succ_self)), map_aeval (h n n.lt_succ_self)]

omit [DecidableEq k] in
theorem Good.of_injective (h : Good S N y n) {f : M →ₗ[k] M'} (hf : Function.Injective f)
    (hx : ∀ l < n, ∀ v, f (x l v) = y l (f v)) : Good S N x n where
  comm i hi j hj := LinearMap.ext fun v => hf (by
    simp only [Module.End.mul_apply]
    rw [hx i hi, hx j hj, hx j hj, hx i hi]
    exact LinearMap.congr_fun (h.comm i hi j hj) (f v))
  ann l hl := LinearMap.ext fun v => hf (by rw [map_aeval (hx l hl), h.ann l hl]; simp)

omit [DecidableEq k] in
theorem Good.of_surjective (h : Good S N x n) {f : M →ₗ[k] M'} (hf : Function.Surjective f)
    (hx : ∀ l < n, ∀ v, f (x l v) = y l (f v)) : Good S N y n where
  comm i hi j hj := LinearMap.ext fun v' => by
    obtain ⟨v, rfl⟩ := hf v'
    simp only [Module.End.mul_apply]
    rw [← hx i hi, ← hx j hj, ← hx j hj, ← hx i hi]
    exact congrArg f (LinearMap.congr_fun (h.comm i hi j hj) v)
  ann l hl := LinearMap.ext fun v' => by
    obtain ⟨v, rfl⟩ := hf v'
    rw [← map_aeval (hx l hl), h.ann l hl]; simp

/-- **Additivity**, first half: an injective map preserves multiplicities. -/
theorem chS_map {f : M →ₗ[k] M'} (hf : Function.Injective f)
    (hx : ∀ l < n, ∀ v, f (x l v) = y l (f v)) (w : ℕ → k) (V : Submodule k M) :
    chS S N y n w (V.map f) = chS S N x n w V := by
  have h1 : (V.map f).map (pr S N y n w) = (V.map (pr S N x n w)).map f := by
    rw [← Submodule.map_comp, ← Submodule.map_comp]
    congr 1
    exact LinearMap.ext fun v => (map_pr hx w v).symm
  rw [chS, chS, h1]
  exact ((Submodule.equivMapOfInjective _ hf _).finrank_eq).symm

/-- **Additivity**, second half: kernel and image. -/
theorem chS_ker_add [FiniteDimensional k M] (h : Good S N x n) {g : M →ₗ[k] M'}
    (hx : ∀ l < n, ∀ v, g (x l v) = y l (g v)) (w : ℕ → k) {V : Submodule k M}
    (hV : ∀ l < n, ∀ v ∈ V, x l v ∈ V) :
    chS S N x n w V = chS S N x n w (V ⊓ LinearMap.ker g) + chS S N y n w (V.map g) := by
  set P := V.map (pr S N x n w)
  have h1 := LinearMap.finrank_range_add_finrank_ker (g ∘ₗ P.subtype)
  have h2 : LinearMap.range (g ∘ₗ P.subtype) = (V.map g).map (pr S N y n w) := by
    rw [LinearMap.range_comp, Submodule.range_subtype, ← Submodule.map_comp, ← Submodule.map_comp]
    congr 1
    exact LinearMap.ext fun v => map_pr hx w v
  have h3 : (LinearMap.ker (g ∘ₗ P.subtype)).map P.subtype =
      (V ⊓ LinearMap.ker g).map (pr S N x n w) := by
    ext v; constructor
    · rintro ⟨⟨_, u, hu, rfl⟩, hv, rfl⟩
      exact ⟨_, ⟨pr_mem hV w hu, hv⟩, pr_pr h w u⟩
    · rintro ⟨u, ⟨hu, hv⟩, rfl⟩
      refine ⟨⟨_, u, hu, rfl⟩, ?_, rfl⟩
      show g (pr S N x n w u) = 0
      rw [map_pr hx, LinearMap.mem_ker.1 hv, map_zero]
  have h4 := (Submodule.equivMapOfInjective _ P.injective_subtype
    (LinearMap.ker (g ∘ₗ P.subtype))).finrank_eq
  rw [h2, h4, h3] at h1
  rw [chS, chS, chS, ← h1, add_comm]

end maps

/-- A subspace that has all the multiplicities of a larger one is equal to it. -/
theorem eq_of_chS_le [FiniteDimensional k M] {x : ℕ → End k M} {n : ℕ} (h : Good S N x n)
    {A B : Submodule k M} (hA : ∀ l < n, ∀ v ∈ A, x l v ∈ A) (hAB : A ≤ B)
    (hc : ∀ w, chS S N x n w B ≤ chS S N x n w A) : A = B := by
  refine le_antisymm hAB fun v hv => mem_of_pr h.ann A fun w => ?_
  have h1 := Submodule.eq_of_le_of_finrank_le (Submodule.map_mono hAB) (hc w)
  have h2 : pr S N x n w v ∈ A.map (pr S N x n w) := h1 ▸ Submodule.mem_map_of_mem hv
  obtain ⟨a, ha, hav⟩ := h2
  exact hav ▸ pr_mem hA w ha

theorem pr_eq_zero_of_chS [FiniteDimensional k M] {x : ℕ → End k M} {n : ℕ} {V : Submodule k M}
    {w : ℕ → k} (h : chS S N x n w V = 0) {v : M} (hv : v ∈ V) : pr S N x n w v = 0 :=
  (Submodule.mem_bot k).1 (Submodule.finrank_eq_zero.1 h ▸ Submodule.mem_map_of_mem hv)

/-- When all words of `V` have the letter `c` at place `l`, `x l - c` is nilpotent on `V`. -/
theorem idem_eq_self_of_words [FiniteDimensional k M] {x : ℕ → End k M} {n : ℕ}
    (h : Good S N x n) {V : Submodule k M} {l : ℕ} (hl : l < n) {c : k}
    (hw : ∀ w, chS S N x n w V ≠ 0 → w l = c) {v : M} (hv : v ∈ V) :
    aeval (x l) (idem S N c) v = v := by
  rw [← sub_eq_zero]
  refine eq_zero_of_pr h.ann fun w => ?_
  have hc : Commute (pr S N x n w) (aeval (x l) (idem S N c)) :=
    commute_pr (fun i hi => (commute_aeval (h.comm l hl i hi) _).symm) w
  by_cases h1 : chS S N x n w V = 0
  · have := LinearMap.congr_fun hc v
    rw [Module.End.mul_apply, Module.End.mul_apply] at this
    rw [map_sub, this, pr_eq_zero_of_chS h1 hv, map_zero, sub_zero]
  · have := LinearMap.congr_fun hc v
    rw [Module.End.mul_apply, Module.End.mul_apply] at this
    rw [map_sub, this, sub_eq_zero]
    refine aeval_idem_apply_of_pow (m := N) ?_ (h.ann l hl)
    rw [← hw w h1]; exact pow_pr h w v l hl

/-- If `x l` is `c` on `V`, the words of `V` have the letter `c` at place `l`. -/
theorem word_of_scalar [FiniteDimensional k M] {x : ℕ → End k M} {n : ℕ}
    (h : Good S N x n) {V : Submodule k M} (hV : ∀ l < n, ∀ v ∈ V, x l v ∈ V) {l : ℕ} (hl : l < n)
    {c : k} (hc : ∀ v ∈ V, x l v = c • v) {w : ℕ → k} (hw : chS S N x n w V ≠ 0) : w l = c := by
  by_contra hne
  refine hw (Submodule.finrank_eq_zero.2 ((Submodule.eq_bot_iff _).2 ?_))
  rintro _ ⟨v, hv, rfl⟩
  have h1 := pow_pr h w v l hl
  have h2 : ∀ m, ((x l - algebraMap k (End k M) (w l)) ^ m) (pr S N x n w v) =
      (c - w l) ^ m • pr S N x n w v := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
      rw [pow_succ', Module.End.mul_apply, ih, map_smul, LinearMap.sub_apply,
        hc _ (pr_mem hV w hv), Module.algebraMap_end_apply, ← sub_smul, smul_smul, pow_succ]
  rw [h2] at h1
  exact (smul_eq_zero.1 h1).resolve_left (pow_ne_zero _ (sub_ne_zero.2 (Ne.symm hne)))

/-- **Insertion.** Let `F ⊔ φ V` be built from stable subspaces, where `φ` carries `x (σ l)` to
`x l` modulo `F`. Then the multiplicities are bounded by those of `F` and `V`. -/
theorem chS_sup_map_le [FiniteDimensional k M] {x : ℕ → End k M} {n : ℕ} (h : Good S N x n)
    {φ : End k M} {σ : ℕ → ℕ} {F V : Submodule k M} (hF : ∀ l < n, ∀ v ∈ F, x l v ∈ F)
    (hV : ∀ l < n, ∀ v ∈ V, x (σ l) v ∈ V) (hφ : ∀ l < n, ∀ v ∈ V, x l (φ v) - φ (x (σ l) v) ∈ F)
    (w : ℕ → k) :
    chS S N x n w (F ⊔ V.map φ) ≤ chS S N x n w F + chS S N (fun l => x (σ l)) n w V := by
  have h1 : ∀ v ∈ V, pr S N x n w (φ v) - φ (pr S N (fun l => x (σ l)) n w v) ∈ F := by
    clear h
    induction n with
    | zero => intro v _; simp [pr]
    | succ n ih =>
      intro v hv
      have a1 := aeval_sub_mem (hF n n.lt_succ_self) (hV n n.lt_succ_self) (hφ n n.lt_succ_self)
        (idem S N (w n)) v hv
      have a2 := ih (fun l hl => hF l (hl.trans n.lt_succ_self))
        (fun l hl => hV l (hl.trans n.lt_succ_self)) (fun l hl => hφ l (hl.trans n.lt_succ_self))
        _ (aeval_mem (hV n n.lt_succ_self) (idem S N (w n)) hv)
      have a3 := pr_mem (S := S) (N := N) (fun l hl => hF l (hl.trans n.lt_succ_self)) w a1
      rw [map_sub] at a3
      have := F.add_mem a3 a2
      rwa [sub_add_sub_cancel] at this
  have h2 : (F ⊔ V.map φ).map (pr S N x n w) ≤ F.map (pr S N x n w) ⊔
      (V.map (pr S N (fun l => x (σ l)) n w)).map (pr S N x n w ∘ₗ φ) := by
    rw [Submodule.map_sup]
    refine sup_le le_sup_left ?_
    rintro _ ⟨_, ⟨v, hv, rfl⟩, rfl⟩
    refine Submodule.mem_sup.2 ⟨_, ⟨_, h1 v hv, rfl⟩, _, ⟨_, ⟨v, hv, rfl⟩, rfl⟩, ?_⟩
    rw [map_sub, pr_pr h, LinearMap.comp_apply, sub_add_cancel]
  exact (Submodule.finrank_mono h2).trans ((Submodule.finrank_add_le_finrank_add_finrank _ _).trans
    (Nat.add_le_add_left (Submodule.finrank_map_le _ _) _))

/-- The projection depends only on the set of pairs (operator, eigenvalue). -/
theorem pr_perm {x : ℕ → End k M} {n : ℕ} (h : Good S N x n) {σ τ : ℕ → ℕ}
    (hσ : ∀ l < n, σ l < n) (hτ : ∀ l < n, τ l < n) (hστ : ∀ l < n, σ (τ l) = l) (w : ℕ → k)
    (hτσ : ∀ l < n, τ (σ l) = l) :
    pr S N (fun l => x (σ l)) n w = pr S N x n fun l => w (τ l) := by
  have h' : Good S N (fun l => x (σ l)) n :=
    ⟨fun i hi j hj => h.comm _ (hσ i hi) _ (hσ j hj), fun l hl => h.ann _ (hσ l hl)⟩
  refine LinearMap.ext fun v => ?_
  have hc : Commute (pr S N x n fun l => w (τ l)) (pr S N (fun l => x (σ l)) n w) :=
    commute_pr (fun i hi => (commute_pr (fun j hj => h.comm _ (hσ j hj) _ hi) _).symm) _
  have e1 : pr S N x n (fun l => w (τ l)) (pr S N (fun l => x (σ l)) n w v) =
      pr S N (fun l => x (σ l)) n w v := pr_eq_self h.ann fun l hl => ⟨N, by
    have := pow_pr h' w v (τ l) (hτ l hl)
    simpa only [hστ l hl] using this⟩
  have e2 : pr S N (fun l => x (σ l)) n w (pr S N x n (fun l => w (τ l)) v) =
      pr S N x n (fun l => w (τ l)) v := pr_eq_self h'.ann fun l hl => ⟨N, by
    have := pow_pr h (fun l => w (τ l)) v (σ l) (hσ l hl)
    simpa only [hτσ l hl] using this⟩
  rw [← e1, ← e2]
  exact LinearMap.congr_fun hc v

end ModularBranching
