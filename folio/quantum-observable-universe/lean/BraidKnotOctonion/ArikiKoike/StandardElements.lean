import BraidKnotOctonion.ArikiKoike.Seminormal
import BraidKnotOctonion.ArikiKoike.SkewFillings
import Mathlib.LinearAlgebra.Finsupp.Supported

/-!
# The standard elements and their diagonal coefficients

`Gens.elt a i k` is the standard element (2.10) on the strands from `k` on: the product of the elements
(2.9), `R = (x k)^{i 0} g_{k + a 0 - 1} ⋯ g_{k + 1} g_k`, for consecutive blocks of `a j + 1` strands.

`elt_coeff` is Proposition 2.12: the coefficient of `v_L` in `T v_L`, for a standard element `T`, is the
product over the blocks of the scalars (2.11). In a standard element each `g_i` occurs at most once. The
operators other than `g_i` keep the set of boxes with the entries `1, …, i + 1`, and an exchange by `g_i`
changes it, so an exchange never leads back to `L`.
-/

set_option autoImplicit false

namespace ArikiKoike

open Polynomial

variable {R : Type*} [CommRing R]

namespace Gens

variable {q : Rˣ} {f : R[X]} {n : ℕ} {A : Type*} [Ring A] [Algebra R A] (G : Gens q f n A)

/-- `g_{k + d - 1} ⋯ g_{k + 1} g_k`. -/
def down (k : ℕ) : ℕ → A
  | 0 => 1
  | d + 1 => G.g (k + d) * down k d

/-- **The standard elements** (2.10): blocks of `a j + 1` strands, with exponents `i j`, from the strand
`k` on. The factors are the elements (2.9). -/
def elt : {m : ℕ} → (Fin m → ℕ) → (Fin m → ℕ) → ℕ → A
  | 0, _, _, _ => 1
  | _ + 1, a, i, k => G.x k ^ i 0 * G.down k (a 0) *
      elt (fun j => a j.succ) (fun j => i j.succ) (k + (a 0 + 1))

end Gens

theorem Alg.lift_elt {q : Rˣ} {f : R[X]} {n : ℕ} {A : Type*} [Ring A] [Algebra R A] (G : Gens q f n A)
    {m : ℕ} (a i : Fin m → ℕ) (k : ℕ) (h : k + ∑ j, (a j + 1) ≤ n + 1) :
    lift G ((gens q f n).elt a i k) = G.elt a i k := by
  have hd : ∀ (k d : ℕ), k + d ≤ n → lift G ((gens q f n).down k d) = G.down k d := by
    intro k d h
    induction d with
    | zero => exact map_one _
    | succ d ih => rw [Gens.down, map_mul, lift_g G (by omega), ih (by omega)]; rfl
  induction m generalizing k with
  | zero => exact map_one _
  | succ m ih =>
    rw [Fin.sum_univ_succ] at h
    rw [Gens.elt, map_mul, map_mul, map_pow, lift_x G (by omega), hd _ _ (by omega), ih _ _ _ (by omega)]
    rfl

variable {ι : Type*}

/-- The product of the scalars (2.2) of the consecutive boxes of a list. -/
noncomputable def adj (q : Rˣ) (u : ι → Rˣ) : List (Box ι) → R
  | x :: y :: l => aa q u x y * adj q u (y :: l)
  | _ => 1

theorem adj_snoc (q : Rˣ) (u : ι → Rˣ) (l : List (Box ι)) (x y : Box ι) :
    adj q u (l ++ [x, y]) = adj q u (l ++ [x]) * aa q u x y := by
  induction l with
  | nil => simp [adj]
  | cons a l ih =>
    cases l with
    | nil => simp [adj]
    | cons b l => simp only [List.cons_append, adj] at ih ⊢; rw [ih, mul_assoc]

/-- **The scalar (2.11)** of a list of boxes: the content of the first box to the power `i`, times the
scalars (2.2) of the consecutive boxes. -/
noncomputable def delta (q : Rˣ) (u : ι → Rˣ) (i : ℕ) (l : List (Box ι)) : R :=
  (l.head?.elim 1 fun b => (ct q u b : R)) ^ i * adj q u l

variable [DecidableEq ι] {q : Rˣ} {u : ι → Rˣ} {s : Finset (Box ι)} {n : ℕ}

/-- The boxes with the entries `1, …, i + 1`. -/
def below (L : Tab s n) (i : ℕ) : Set (Box ι) := {b | ∃ k : Fin (n + 1), (k : ℕ) ≤ i ∧ L.wd k = b}

/-- The combinations of tableaux with the same boxes as `L` for the entries `1, …, i + 1`. -/
def same (R : Type*) [CommRing R] (L : Tab s n) (i : ℕ) : Submodule R (Tab s n →₀ R) :=
  Finsupp.supported R R {M | below M i = below L i}

/-- The operator keeps the boxes with the entries `1, …, i + 1`. -/
def Keeps (i : ℕ) (F : Module.End R (Tab s n →₀ R)) : Prop :=
  ∀ L : Tab s n, F (Finsupp.single L 1) ∈ same R L i

omit [DecidableEq ι] in
theorem self_mem_same (L : Tab s n) (i : ℕ) : Finsupp.single L (1 : R) ∈ same R L i :=
  Finsupp.single_mem_supported R _ rfl

omit [DecidableEq ι] in
theorem Keeps.apply {i : ℕ} {F : Module.End R (Tab s n →₀ R)} (h : Keeps i F) {L : Tab s n}
    {v : Tab s n →₀ R} (hv : v ∈ same R L i) : F v ∈ same R L i := by
  rw [← Finsupp.sum_single v, Finsupp.sum, map_sum]
  refine Submodule.sum_mem _ fun M hM => ?_
  have hM' : below M i = below L i := (Finsupp.mem_supported R v).1 hv hM
  rw [← mul_one (v M), ← smul_eq_mul, ← Finsupp.smul_single, map_smul]
  have := h M
  rw [same, hM'] at this
  exact Submodule.smul_mem _ _ this

omit [DecidableEq ι] in
theorem Keeps.mul {i : ℕ} {F F' : Module.End R (Tab s n →₀ R)} (h : Keeps i F) (h' : Keeps i F') :
    Keeps i (F * F') := fun L => h.apply (h' L)

omit [DecidableEq ι] in
theorem Keeps.one (i : ℕ) : Keeps i (1 : Module.End R (Tab s n →₀ R)) := fun L => self_mem_same L i

variable [Fintype ι] (S : Sep q u n)
include S

theorem keeps_x (i k : ℕ) (hk : k ≤ n) (e : ℕ) : Keeps i ((seminormalGens (s := s) S).x k ^ e) := by
  induction e with
  | zero => exact Keeps.one i
  | succ e ih =>
    rw [pow_succ]
    refine ih.mul fun L => ?_
    rw [seminormalGens_x S ⟨k, by omega⟩]
    exact Submodule.smul_mem _ _ (self_mem_same L i)

theorem keeps_g {i j : ℕ} (hj : j < n) (hij : i ≠ j) : Keeps i ((seminormalGens (s := s) S).g j) := by
  intro L
  rw [show (seminormalGens (s := s) S).g j = actg q u s n ⟨j, hj⟩ from dif_pos hj, actg,
    Finsupp.linearCombination_single, one_smul]
  refine Submodule.add_mem _ (Submodule.smul_mem _ _ (self_mem_same L i)) (Submodule.smul_mem _ _ ?_)
  split_ifs with h
  · refine Finsupp.single_mem_supported R _ (Set.ext fun b => ?_)
    have key : ∀ k : Fin (n + 1), (k : ℕ) ≤ i →
        ((Equiv.swap (Fin.castSucc ⟨j, hj⟩) (Fin.succ ⟨j, hj⟩) k : Fin (n + 1)) : ℕ) ≤ i := by
      intro k hk
      rw [Equiv.swap_apply_def]
      split_ifs with h1 h2
      · subst h1; simp at hk ⊢; omega
      · subst h2; simp at hk ⊢; omega
      · exact hk
    constructor
    · rintro ⟨k, hk, rfl⟩; exact ⟨_, key k hk, rfl⟩
    · rintro ⟨k, hk, rfl⟩
      exact ⟨_, key k hk, congrArg L.wd (Equiv.swap_apply_self _ _ _)⟩
  · exact Submodule.zero_mem _

/-- The coefficient of `v_L` after `x k`. -/
theorem coeff_x (k : Fin (n + 1)) (e : ℕ) (L : Tab s n) (v : Tab s n →₀ R) :
    ((seminormalGens (s := s) S).x k ^ e) v L = (ct q u (L.wd k) : R) ^ e * v L := by
  have h1 : ∀ v : Tab s n →₀ R, (seminormalGens (s := s) S).x k v L = (ct q u (L.wd k) : R) * v L := by
    intro v
    induction v using Finsupp.induction_linear with
    | zero => simp
    | add f g hf hg => rw [map_add, Finsupp.add_apply, hf, hg, Finsupp.add_apply, mul_add]
    | single M c =>
      rw [← mul_one c, ← smul_eq_mul, ← Finsupp.smul_single, map_smul, seminormalGens_x,
        Finsupp.smul_apply, Finsupp.smul_apply, Finsupp.smul_apply]
      by_cases hM : M = L
      · subst hM; simp only [smul_eq_mul]; ring
      · simp [Finsupp.single_eq_of_ne' hM]
  induction e generalizing v with
  | zero => simp
  | succ e ih => rw [pow_succ, Module.End.mul_apply, ih, h1, pow_succ, mul_assoc]

/-- The coefficient of `v_L` after `g_i`: an exchange does not lead back to `L`. -/
theorem coeff_g (i : Fin n) (L : Tab s n) {v : Tab s n →₀ R} (hv : v ∈ same R L i) :
    (seminormalGens (s := s) S).g i v L = aa q u (L.wd i.castSucc) (L.wd i.succ) * v L := by
  have hg : (seminormalGens (s := s) S).g i = actg q u s n i := dif_pos i.2
  have h1 : ∀ M : Tab s n, below M i = below L i → (actg q u s n i (Finsupp.single M (1 : R))) L =
      aa q u (L.wd i.castSucc) (L.wd i.succ) * Finsupp.single M (1 : R) L := by
    intro M hM
    rw [actg, Finsupp.linearCombination_single, one_smul, Finsupp.add_apply, Finsupp.smul_apply,
      Finsupp.smul_apply]
    have h0 : (if h : Std (swp M.wd i.castSucc i.succ) then Finsupp.single (M.sw _ _ h) (1 : R)
        else 0) L = 0 := by
      split_ifs with h
      · refine Finsupp.single_eq_of_ne' fun e => ?_
        have h2 : M.wd i.succ ∈ below L i := ⟨i.castSucc, le_rfl, by
          rw [← e, Tab.wd_sw, swp_left]⟩
        rw [← hM] at h2
        obtain ⟨k, hk, e'⟩ := h2
        have := M.std.inj e'
        subst this
        simp at hk
      · rfl
    rw [h0, smul_zero, add_zero, smul_eq_mul]
    by_cases hML : M = L
    · subst hML; rfl
    · rw [Finsupp.single_eq_of_ne' hML, mul_zero, mul_zero]
  rw [hg]
  conv_lhs => rw [← Finsupp.sum_single v, Finsupp.sum, map_sum, Finsupp.finset_sum_apply]
  conv_rhs => rw [← Finsupp.sum_single v, Finsupp.sum, Finsupp.finset_sum_apply, Finset.mul_sum]
  refine Finset.sum_congr rfl fun M hM => ?_
  rw [← mul_one (v M), ← smul_eq_mul, ← Finsupp.smul_single, map_smul, Finsupp.smul_apply,
    Finsupp.smul_apply, h1 M ((Finsupp.mem_supported R v).1 hv hM), smul_eq_mul, smul_eq_mul]
  ring

theorem keeps_down {i k d : ℕ} (hd : k + d ≤ n) (h : i < k ∨ k + d ≤ i) :
    Keeps i ((seminormalGens (s := s) S).down k d) := by
  induction d with
  | zero => exact Keeps.one i
  | succ d ih => exact (keeps_g S (by omega) (by omega)).mul (ih (by omega) (by omega))

/-- The coefficient of `v_L` after `g_{k + d - 1} ⋯ g_k`. -/
theorem coeff_down {k d : ℕ} (hd : k + d ≤ n) (L : Tab s n) {v : Tab s n →₀ R}
    (hv : ∀ i, k ≤ i → i < k + d → v ∈ same R L i) :
    (seminormalGens (s := s) S).down k d v L =
      adj q u (((List.ofFn L.wd).drop k).take (d + 1)) * v L := by
  induction d with
  | zero =>
    have : adj q u (((List.ofFn L.wd).drop k).take (0 + 1)) = (1 : R) := by
      rcases (List.ofFn L.wd).drop k with _ | ⟨b, l⟩ <;> simp [adj]
    rw [this, one_mul]; rfl
  | succ d ih =>
    have h1 := coeff_g S ⟨k + d, by omega⟩ L ((keeps_down S (i := k + d) (by omega) (by omega)).apply
      (hv (k + d) (by omega) (by omega)) : (seminormalGens (s := s) S).down k d v ∈ _)
    rw [Gens.down, Module.End.mul_apply]
    refine h1.trans ?_
    rw [ih (by omega) fun i h h' => hv i h (by omega), ← mul_assoc]
    congr 1
    have hl : ((List.ofFn L.wd).drop k).length = n + 1 - k := by simp
    have e1 : ((List.ofFn L.wd).drop k).take (d + 1) = ((List.ofFn L.wd).drop k).take d ++
        [L.wd (Fin.castSucc ⟨k + d, by omega⟩)] := by
      rw [List.take_succ_eq_append_getElem (by omega)]; simp [-List.ofFn_succ]
    have e2 : ((List.ofFn L.wd).drop k).take (d + 1 + 1) = ((List.ofFn L.wd).drop k).take d ++
        [L.wd (Fin.castSucc ⟨k + d, by omega⟩), L.wd (Fin.succ ⟨k + d, by omega⟩)] := by
      rw [List.take_succ_eq_append_getElem (by omega), e1, List.append_assoc]; simp [-List.ofFn_succ]; rfl
    rw [e1, e2, adj_snoc, mul_comm]

theorem keeps_elt {m : ℕ} (a e : Fin m → ℕ) {i k : ℕ} (h : k + ∑ j, (a j + 1) ≤ n + 1) (hi : i < k) :
    Keeps i ((seminormalGens (s := s) S).elt a e k) := by
  induction m generalizing k with
  | zero => exact Keeps.one i
  | succ m ih =>
    rw [Fin.sum_univ_succ] at h
    exact ((keeps_x S i k (by omega) _).mul (keeps_down S (by omega) (Or.inl hi))).mul
      (ih _ _ (by omega) (by omega))

/-- **Halverson–Ram, Proposition 2.12**: the coefficient of `v_L` in `T v_L` for a standard element `T` is
the product over the blocks of the scalars (2.11).
Cited result: 9511222v1#proposition:2.12 -/
theorem elt_coeff {m : ℕ} (a e : Fin m → ℕ) (L : Tab s n) {k : ℕ} (h : k + ∑ j, (a j + 1) ≤ n + 1) :
    (seminormalGens (s := s) S).elt a e k (Finsupp.single L 1) L =
      cutProd (fun j => a j + 1) (fun j => delta q u (e j)) ((List.ofFn L.wd).drop k) := by
  induction m generalizing k with
  | zero => simp [Gens.elt, cutProd]
  | succ m ih =>
    rw [Fin.sum_univ_succ] at h
    rw [Gens.elt, Module.End.mul_apply, Module.End.mul_apply]
    refine (coeff_x S ⟨k, by omega⟩ _ _ _).trans ?_
    rw [coeff_down S (by omega) L fun i _ h' => keeps_elt S _ _ (by omega) (by omega) L,
      ih _ _ (by omega), cutProd, delta, List.drop_drop, ← mul_assoc]
    congr 3
    rw [List.head?_take, if_neg (Nat.succ_ne_zero _), List.head?_drop]
    simp [-List.ofFn_succ, show k < n + 1 by omega]

end ArikiKoike
