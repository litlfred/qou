import QOU.Core.HeckeNormalForm
import QOU.MassTheory.HeckeSectorRep
import Mathlib.Data.Fintype.Perm
import QOU.Core.HeckeWordAction

/-!
# The normal form is faithful: `{T_u}` is a basis of `H_{n+1}(q)` for every `n`

`QOU.Core.HeckeNormalForm` gives a computable right action of the generators
on coefficient vectors `S_{n+1} → K` and proves the Hecke relations for it.
Here `Hn (n+1) q qi` is the Hecke algebra presented by generators and
relations (`QOU.MassTheory.HeckeSectorRep`), and we prove, for every `n`:

* `ev`, the evaluation `x ↦ T_1 · x`, built word by word from the right action of the
  generators (`QOU.Core.HeckeWordAction`, no endomorphism algebra): it is additive and
  homogeneous, with `ev (x σᵢ) = ms i (ev x)`;
* `ev_surjective`: every `T_u` is reached (adjacent transpositions generate `S_{n+1}`);
* `inS_all`: the `(n+1)!` Jones coset words `∏_{j<n} σ_j σ_{j-1} ⋯ σ_{j-c_j+1}`
  span `H_{n+1}(q)` (Jones' induction over the coset decomposition
  `H_{m+1} = Σ_k H_m · σ_m ⋯ σ_{m-k+1}`; Mathas, *Iwahori–Hecke algebras and
  Schur algebras*, ch. 1; Humphreys, *Reflection groups and Coxeter groups*, §7.3);
* `ev_fam`: each Jones word evaluates to a single basis vector `T_{π(c)}`, because every
  letter of a run is an ascent, and `π` is injective (`permC_injective`); so the Jones words
  are a basis, `ev` is bijective (`bijective`), and two braid words are equal in
  `H_{n+1}(q)` iff their normal forms agree (`nf_eq_iff`).

Over any commutative ring `K`, any `q qi : K`; no `q · qi = 1` and no ordering.
-/

set_option autoImplicit false

namespace QOU.Core.HeckeNormalFormBasis

open QOU.Core.HeckeNormalForm QOU.MassTheory.HeckeSectorRep

variable {K : Type*} [CommRing K] (q qi : K) (n : ℕ)

/-- Shorthand for the generators of `H_{n+1}(q)`. -/
abbrev g (i : ℕ) : Hn (n + 1) q qi := Hn.gen (n + 1) q qi i

/-! ## Relations in the presented algebra -/

theorem g_sq (i : ℕ) (hi : i + 1 < n + 1) :
    g q qi n i * g q qi n i = (q - qi) • g q qi n i + 1 := by
  simp only [g, Hn.gen, dif_pos hi]
  rw [← map_mul, RingQuot.mkAlgHom_rel K (HeckeRelN.quad ⟨i, hi⟩)]
  simp

theorem g_braid (i : ℕ) (hi : i + 2 < n + 1) :
    g q qi n i * g q qi n (i + 1) * g q qi n i =
      g q qi n (i + 1) * g q qi n i * g q qi n (i + 1) := by
  have h1 : i + 1 < n + 1 := by omega
  have h2 : i + 1 + 1 < n + 1 := by omega
  simp only [g, Hn.gen, dif_pos h1, dif_pos h2]
  rw [← map_mul, ← map_mul, ← map_mul, ← map_mul,
    RingQuot.mkAlgHom_rel K (HeckeRelN.braid (q := q) (qi := qi) ⟨i, h1⟩ ⟨i + 1, h2⟩ rfl)]

theorem g_comm (i k : ℕ) (h : i + 2 ≤ k) (hk : k + 1 < n + 1) :
    g q qi n i * g q qi n k = g q qi n k * g q qi n i := by
  have hi : i + 1 < n + 1 := by omega
  simp only [g, Hn.gen, dif_pos hi, dif_pos hk]
  rw [← map_mul, ← map_mul,
    RingQuot.mkAlgHom_rel K (HeckeRelN.comm (q := q) (qi := qi) ⟨i, hi⟩ ⟨k, hk⟩ h)]

/-! ## The right regular action, built from words -/

/-- Coefficient vectors over `S_{n+1}`. -/
abbrev V := Equiv.Perm (Fin (n + 1)) → K

/-- The letter `σᵢ` acting on coefficient vectors on the right. -/
def opG (i : {i : ℕ // i + 1 < n + 1}) (v : V (K := K) n) : V (K := K) n :=
  ms (q - qi) ⟨i.1, by have := i.2; omega⟩ v

theorem opG_add (i : {i : ℕ // i + 1 < n + 1}) (v v' : V (K := K) n) :
    opG q qi n i (v + v') = opG q qi n i v + opG q qi n i v' := ms_add _ _ v v'

theorem opG_smul (i : {i : ℕ // i + 1 < n + 1}) (c : K) (v : V (K := K) n) :
    opG q qi n i (c • v) = c • opG q qi n i v := ms_smul _ c _ v

/-- Each defining relation of `H_{n+1}(q)` holds for the action on every vector. -/
theorem opG_rel (a b : FreeAlgebra K {i : ℕ // i + 1 < n + 1})
    (h : HeckeRelN (n + 1) q qi a b) (v : V (K := K) n) :
    HeckeWordAction.actF (opG q qi n) v a = HeckeWordAction.actF (opG q qi n) v b := by
  have hA := opG_add q qi n
  have hS := opG_smul q qi n
  cases h with
  | quad i =>
    simp only [HeckeWordAction.actF_mul _ hA hS, HeckeWordAction.actF_ι,
      HeckeWordAction.actF_add, HeckeWordAction.actF_smul, HeckeWordAction.actF_one, opG]
    exact ms_quad _ _ v
  | braid i j hj =>
    simp only [HeckeWordAction.actF_mul _ hA hS, HeckeWordAction.actF_ι, opG]
    exact ms_braid (⟨i.1, by omega⟩ : Fin n) ⟨j.1, by omega⟩ (by simpa using hj) _ v
  | comm i k hik =>
    simp only [HeckeWordAction.actF_mul _ hA hS, HeckeWordAction.actF_ι, opG]
    exact (ms_far _ (⟨i.1, by omega⟩ : Fin n) ⟨k.1, by omega⟩ (by simpa using hik) v)

/-- `v · x`: the right action of `x ∈ H_{n+1}(q)` on coefficient vectors, word by word. -/
noncomputable def rAct (v : V (K := K) n) (x : Hn (n + 1) q qi) : V (K := K) n :=
  HeckeWordAction.actQ (opG q qi n) (opG_add q qi n) (opG_smul q qi n) (HeckeRelN (n + 1) q qi)
    (opG_rel q qi n) v x

/-- Evaluation at `T_1`: `x ↦ T_1 · x`. -/
noncomputable def ev (x : Hn (n + 1) q qi) : V (K := K) n := rAct q qi n one x

theorem ev_add (x y : Hn (n + 1) q qi) : ev q qi n (x + y) = ev q qi n x + ev q qi n y :=
  HeckeWordAction.actQ_add (opG q qi n) (opG_add q qi n) (opG_smul q qi n) _ (opG_rel q qi n) _ _ _

theorem ev_smul (c : K) (x : Hn (n + 1) q qi) : ev q qi n (c • x) = c • ev q qi n x :=
  HeckeWordAction.actQ_smul (opG q qi n) (opG_add q qi n) (opG_smul q qi n) _ (opG_rel q qi n) _ _ _

theorem ev_sub (x y : Hn (n + 1) q qi) : ev q qi n (x - y) = ev q qi n x - ev q qi n y := by
  rw [sub_eq_add_neg, ← neg_one_smul K y, ev_add, ev_smul, neg_one_smul, sub_eq_add_neg]

theorem ev_sum {α : Type*} [DecidableEq α] (s : Finset α) (f : α → Hn (n + 1) q qi) :
    ev q qi n (∑ i ∈ s, f i) = ∑ i ∈ s, ev q qi n (f i) :=
  HeckeWordAction.actQ_sum (opG q qi n) (opG_add q qi n) (opG_smul q qi n) _ (opG_rel q qi n) _ _ _

theorem ev_one : ev q qi n 1 = one := HeckeWordAction.actQ_one (opG q qi n) (opG_add q qi n) (opG_smul q qi n) _ (opG_rel q qi n) _

theorem ev_mul_g (x : Hn (n + 1) q qi) (i : ℕ) (hi : i < n) :
    ev q qi n (x * g q qi n i) = ms (q - qi) ⟨i, hi⟩ (ev q qi n x) := by
  have hg : g q qi n i = RingQuot.mkAlgHom K (HeckeRelN (n + 1) q qi)
      (FreeAlgebra.ι K ⟨i, by omega⟩) := by
    simp only [g, Hn.gen, dif_pos (show i + 1 < n + 1 by omega)]
  rw [ev, rAct, HeckeWordAction.actQ_mul, hg, HeckeWordAction.actQ_ι]
  rfl

/-! ## Surjectivity: every `T_u` is reached -/

/-- The basis vector `T_w`. -/
def e (w : Equiv.Perm (Fin (n + 1))) : V (K := K) n := fun u => if u = w then 1 else 0

theorem one_eq_e : (one : V (K := K) n) = e n 1 := rfl

theorem s_ne_one (i : Fin n) : s i ≠ 1 := by
  intro h
  have h2 := congrArg (fun p : Equiv.Perm (Fin (n + 1)) => p i.castSucc) h
  simp only [s, Equiv.swap_apply_left, Equiv.Perm.one_apply] at h2
  exact castSucc_ne_succ i h2.symm

theorem ms_e (h : K) (i : Fin n) (w : Equiv.Perm (Fin (n + 1))) :
    ms h i (e (K := K) n w) = e n (w * s i) + (if desc i w then h else 0) • e n w := by
  funext u
  simp only [ms, e, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  have key : (u * s i = w) ↔ (u = w * s i) := by
    constructor
    · rintro rfl; rw [mul_assoc, s_mul_self, mul_one]
    · rintro rfl; rw [mul_assoc, s_mul_self, mul_one]
  by_cases h1 : u = w * s i
  · have hne : u ≠ w := by
      rw [h1]; intro h'
      exact s_ne_one n i (mul_eq_left.mp h')
    rw [if_pos (key.mpr h1), if_pos h1, if_neg hne]
    simp
  · rw [if_neg (fun h' => h1 (key.mp h')), if_neg h1]
    by_cases h2 : u = w
    · subst h2; by_cases hd : desc i u <;> simp [hd]
    · simp [h2]

theorem e_reached (w : Equiv.Perm (Fin (n + 1))) : ∃ z, ev q qi n z = e (K := K) n w := by
  have hw : w ∈ Submonoid.closure (Set.range fun i : Fin n => Equiv.swap i.castSucc i.succ) := by
    rw [Equiv.Perm.mclosure_swap_castSucc_succ]; exact Submonoid.mem_top w
  induction hw using Submonoid.closure_induction_right with
  | one => exact ⟨1, by rw [ev_one, one_eq_e]⟩
  | mul_right x _ y hy ih =>
    obtain ⟨i, rfl⟩ := hy
    obtain ⟨z, hz⟩ := ih
    refine ⟨z * g q qi n i.1 - (if desc i x then q - qi else 0) • z, ?_⟩
    rw [ev_sub, ev_smul, ev_mul_g q qi n z i.1 i.2, hz]
    have := ms_e n (q - qi) i x
    rw [this]
    simp [s]

theorem ev_surjective : Function.Surjective (ev q qi n) := by
  intro v
  choose z hz using e_reached q qi n
  refine ⟨∑ w, v w • z w, ?_⟩
  rw [ev_sum]
  simp only [ev_smul, hz]
  funext u
  simp [e, Finset.sum_apply]

/-! ## Descending runs `D t l = σ_t σ_{t-1} ⋯ σ_{t-l+1}` -/

/-- The descending run of length `l` starting at `σ_t`. -/
def D (t : ℕ) : ℕ → Hn (n + 1) q qi
  | 0 => 1
  | l + 1 => D t l * g q qi n (t - l)

theorem D_zero (t : ℕ) : D q qi n t 0 = 1 := rfl

theorem D_succ (t l : ℕ) : D q qi n t (l + 1) = D q qi n t l * g q qi n (t - l) := rfl

theorem D_add (t a : ℕ) : ∀ b, D q qi n t (a + b) = D q qi n t a * D q qi n (t - a) b
  | 0 => by simp [D_zero]
  | b + 1 => by
    rw [← add_assoc, D_succ, D_add t a b, D_succ, mul_assoc, Nat.sub_sub]

theorem D_two (t : ℕ) : D q qi n t 2 = g q qi n t * g q qi n (t - 1) := by
  simp [D_succ, D_zero]

/-- `σᵢ` commutes with a run all of whose indices are `≥ i + 2`. -/
theorem D_comm_low (i t : ℕ) (ht : t < n) :
    ∀ l, i + 2 + l ≤ t + 1 → g q qi n i * D q qi n t l = D q qi n t l * g q qi n i
  | 0, _ => by simp [D_zero]
  | l + 1, h => by
    rw [D_succ, ← mul_assoc, D_comm_low i t ht l (by omega), mul_assoc, mul_assoc,
      g_comm q qi n i (t - l) (by omega) (by omega)]

/-- `σᵢ` commutes with a run all of whose indices are `≤ i - 2`. -/
theorem D_comm_high (i t : ℕ) (hi : i < n) :
    ∀ l, (l = 0 ∨ t + 2 ≤ i) → g q qi n i * D q qi n t l = D q qi n t l * g q qi n i
  | 0, _ => by simp [D_zero]
  | l + 1, h => by
    have h' : t + 2 ≤ i := by omega
    rw [D_succ, ← mul_assoc, D_comm_high i t hi l (Or.inr h'), mul_assoc, mul_assoc,
      g_comm q qi n (t - l) i (by omega) (by omega)]

/-- The exchange step: for a run `σ_m ⋯ σ_b` and `b < i ≤ m`,
`(σ_m ⋯ σ_b) σᵢ = σ_{i-1} (σ_m ⋯ σ_b)`. -/
theorem D_mul_g_mid (m k i : ℕ) (hm : m < n) (hk : k ≤ m + 1) (hlo : m + 2 ≤ i + k)
    (hhi : i ≤ m) :
    D q qi n m k * g q qi n i = g q qi n (i - 1) * D q qi n m k := by
  obtain ⟨r, hr⟩ : ∃ r, k = (m - i) + (2 + r) := ⟨k - (m - i) - 2, by omega⟩
  have hi1 : 1 ≤ i := by omega
  have hmi : m - (m - i) = i := by omega
  have hD : D q qi n m k =
      D q qi n m (m - i) * (g q qi n i * g q qi n (i - 1)) * D q qi n (i - 2) r := by
    rw [hr, D_add, hmi, D_add, D_two]; simp only [mul_assoc]
  have hc1 : g q qi n i * D q qi n (i - 2) r = D q qi n (i - 2) r * g q qi n i := by
    rcases Nat.eq_zero_or_pos r with h0 | hpos
    · exact D_comm_high q qi n i (i - 2) (by omega) r (Or.inl h0)
    · have : 2 ≤ i := by omega
      exact D_comm_high q qi n i (i - 2) (by omega) r (Or.inr (by omega))
  have hc2 : g q qi n (i - 1) * D q qi n m (m - i) = D q qi n m (m - i) * g q qi n (i - 1) :=
    D_comm_low q qi n (i - 1) m hm (m - i) (by omega)
  have hb : g q qi n (i - 1) * g q qi n i * g q qi n (i - 1) =
      g q qi n i * g q qi n (i - 1) * g q qi n i := by
    have := g_braid q qi n (i - 1) (by omega)
    rwa [show i - 1 + 1 = i by omega] at this
  rw [hD]
  calc D q qi n m (m - i) * (g q qi n i * g q qi n (i - 1)) * D q qi n (i - 2) r * g q qi n i
      = D q qi n m (m - i) * (g q qi n i * g q qi n (i - 1) * g q qi n i) *
          D q qi n (i - 2) r := by
        simp only [mul_assoc]; rw [← hc1]
    _ = D q qi n m (m - i) * g q qi n (i - 1) * (g q qi n i * g q qi n (i - 1)) *
          D q qi n (i - 2) r := by
        rw [← hb]; simp only [mul_assoc]
    _ = g q qi n (i - 1) * (D q qi n m (m - i) * (g q qi n i * g q qi n (i - 1)) *
          D q qi n (i - 2) r) := by
        rw [← hc2]; simp only [mul_assoc]

/-! ## Jones coset words and spanning -/

/-- Codes for the Jones words on the first `m` runs: `c j ∈ {0, …, j + 1}`. -/
abbrev Code (m : ℕ) := (j : Fin m) → Fin (j.val + 2)

/-- The Jones word `∏_{j<m} D j (c j)`. -/
def fam : (m : ℕ) → Code m → Hn (n + 1) q qi
  | 0, _ => 1
  | m + 1, c => fam m (fun j => c j.castSucc) * D q qi n m (c (Fin.last m))

/-- `y` is a `K`-combination of the Jones words on the first `m` runs. -/
def InS (m : ℕ) (y : Hn (n + 1) q qi) : Prop :=
  ∃ c : Code m → K, y = ∑ j, c j • fam q qi n m j

theorem fam_mem (m : ℕ) (c : Code m) : InS q qi n m (fam q qi n m c) :=
  ⟨fun j => if j = c then 1 else 0, by simp [ite_smul]⟩

theorem inS_zero (m : ℕ) : InS q qi n m 0 := ⟨0, by simp⟩

theorem inS_add {m : ℕ} {x y : Hn (n + 1) q qi} (hx : InS q qi n m x) (hy : InS q qi n m y) :
    InS q qi n m (x + y) := by
  obtain ⟨a, rfl⟩ := hx
  obtain ⟨b, rfl⟩ := hy
  exact ⟨a + b, by simp [add_smul, Finset.sum_add_distrib]⟩

theorem inS_smul {m : ℕ} (r : K) {x : Hn (n + 1) q qi} (hx : InS q qi n m x) :
    InS q qi n m (r • x) := by
  obtain ⟨a, rfl⟩ := hx
  exact ⟨r • a, by simp [Finset.smul_sum, smul_smul]⟩

theorem inS_sum {m : ℕ} {α : Type*} [DecidableEq α] (s : Finset α) (f : α → Hn (n + 1) q qi)
    (h : ∀ i ∈ s, InS q qi n m (f i)) : InS q qi n m (∑ i ∈ s, f i) := by
  induction s using Finset.induction_on with
  | empty => simpa using inS_zero q qi n m
  | insert a s ha ih =>
    rw [Finset.sum_insert ha]
    exact inS_add q qi n (h a (Finset.mem_insert_self a s))
      (ih fun i hi => h i (Finset.mem_insert_of_mem hi))

/-- Right multiplication by `z` carries the combinations on `m` runs into those on `m'` as
soon as it carries every Jones word there. -/
theorem inS_mul {m m' : ℕ} (z : Hn (n + 1) q qi)
    (hz : ∀ c : Code m, InS q qi n m' (fam q qi n m c * z)) {y : Hn (n + 1) q qi}
    (hy : InS q qi n m y) : InS q qi n m' (y * z) := by
  obtain ⟨a, rfl⟩ := hy
  rw [Finset.sum_mul]
  exact inS_sum q qi n _ _ fun j _ => by rw [smul_mul_assoc]; exact inS_smul q qi n _ (hz j)

theorem fam_succ (m : ℕ) (c : Code m) (k : Fin (m + 2)) :
    fam q qi n (m + 1) (Fin.snoc (α := fun j : Fin (m + 1) => Fin (j.val + 2)) c k) =
      fam q qi n m c * D q qi n m k := by
  simp only [fam, Fin.snoc_castSucc, Fin.snoc_last]

theorem mul_D_mem (m : ℕ) (k : ℕ) (hk : k ≤ m + 1) {z : Hn (n + 1) q qi}
    (hz : InS q qi n m z) : InS q qi n (m + 1) (z * D q qi n m k) :=
  inS_mul q qi n _ (fun c => by
    rw [← fam_succ q qi n m c ⟨k, by omega⟩]; exact fam_mem q qi n _ _) hz

/-- **Jones' induction.** The span of the Jones words on the first `m` runs is
closed under right multiplication by `σᵢ`, `i < m`. -/
theorem span_mul_g_mem : ∀ (m : ℕ), m ≤ n → ∀ y, InS q qi n m y → ∀ i < m,
    InS q qi n m (y * g q qi n i)
  | 0, _, _, _, i, hi => absurd hi (Nat.not_lt_zero i)
  | m + 1, hm, y, hy, i, hi => by
    refine inS_mul q qi n _ (fun c => ?_) hy
    set c0 : Code m := fun j => c j.castSucc
    set k : ℕ := (c (Fin.last m)).val with hkdef
    have hk : k ≤ m + 1 := by have := (c (Fin.last m)).isLt; simp at this; omega
    have hfam : fam q qi n (m + 1) c = fam q qi n m c0 * D q qi n m k := rfl
    have hIH := span_mul_g_mem m (by omega)
    have hm' : m < n := by omega
    rw [hfam]
    by_cases hA : i + 2 + k ≤ m + 1
    · -- σᵢ commutes with the run and is absorbed by the earlier runs
      rw [mul_assoc, ← D_comm_low q qi n i m hm' k hA, ← mul_assoc]
      exact mul_D_mem q qi n m k hk (hIH _ (fam_mem q qi n m c0) i (by omega))
    by_cases hB : i + k = m
    · -- the run extends by one letter
      have hk' : k + 1 ≤ m + 1 := by omega
      rw [mul_assoc, show i = m - k by omega, ← D_succ]
      exact mul_D_mem q qi n m (k + 1) hk' (fam_mem q qi n m c0)
    by_cases hC : i + k = m + 1
    · -- the quadratic relation at the bottom of the run
      obtain ⟨k', hk'⟩ : ∃ k', k = k' + 1 := ⟨k - 1, by omega⟩
      have hi' : i = m - k' := by omega
      have hq : D q qi n m k * g q qi n i =
          (q - qi) • D q qi n m k + D q qi n m k' := by
        rw [hk', D_succ, ← hi', mul_assoc, g_sq q qi n i (by omega), mul_add, mul_one,
          mul_smul_comm]
      rw [mul_assoc, hq, mul_add, mul_smul_comm]
      refine inS_add q qi n (inS_smul q qi n _ ?_) ?_
      · exact mul_D_mem q qi n m k hk (fam_mem q qi n m c0)
      · exact mul_D_mem q qi n m k' (by omega) (fam_mem q qi n m c0)
    · -- exchange: σᵢ passes through the run as σ_{i-1}
      rw [mul_assoc, D_mul_g_mid q qi n m k i hm' hk (by omega) (by omega), ← mul_assoc]
      exact mul_D_mem q qi n m k hk (hIH _ (fam_mem q qi n m c0) (i - 1) (by omega))

/-! ## The Jones words span -/

theorem fam_zero : ∀ m, fam q qi n m (fun _ => 0) = 1
  | 0 => rfl
  | m + 1 => by
    show fam q qi n m (fun _ => 0) * D q qi n m 0 = 1
    rw [fam_zero m, D_zero, one_mul]

theorem one_mem_S : InS q qi n n (1 : Hn (n + 1) q qi) := by
  rw [← fam_zero q qi n n]; exact fam_mem q qi n n _

/-- Right multiplication by any element preserves the combinations of the full Jones words;
proved on the free algebra and pushed through the quotient. -/
theorem mul_mem_S (x : Hn (n + 1) q qi) :
    ∀ y, InS q qi n n y → InS q qi n n (y * x) := by
  obtain ⟨a, rfl⟩ := RingQuot.mkAlgHom_surjective K (HeckeRelN (n + 1) q qi) x
  induction a using FreeAlgebra.induction with
  | grade0 r =>
    intro y hy
    rw [AlgHom.commutes, ← Algebra.commutes, ← Algebra.smul_def]
    exact inS_smul q qi n r hy
  | grade1 i =>
    intro y hy
    have hgi : RingQuot.mkAlgHom K (HeckeRelN (n + 1) q qi) (FreeAlgebra.ι K i) =
        g q qi n i.val := by
      simp only [g, Hn.gen, dif_pos i.property]
    rw [hgi]
    exact span_mul_g_mem q qi n n le_rfl y hy i.val (by have := i.property; omega)
  | mul a b ha hb =>
    intro y hy
    rw [map_mul, ← mul_assoc]; exact hb _ (ha y hy)
  | add a b ha hb =>
    intro y hy
    rw [map_add, mul_add]; exact inS_add q qi n (ha y hy) (hb y hy)

/-- **Spanning.** Every element of `H_{n+1}(q)` is a combination of the `(n+1)!` Jones
coset words. -/
theorem inS_all (x : Hn (n + 1) q qi) : InS q qi n n x := by
  simpa using mul_mem_S q qi n x 1 (one_mem_S q qi n)

/-! ## Rank count -/

theorem prod_add_two : ∀ m, ∏ j : Fin m, (j.val + 2) = (m + 1).factorial
  | 0 => by simp
  | m + 1 => by
    rw [Fin.prod_univ_castSucc]
    simp only [Fin.coe_castSucc, Fin.val_last]
    rw [prod_add_two m, Nat.factorial_succ (m + 1)]; ring

theorem card_code (m : ℕ) : Fintype.card (Code m) = (m + 1).factorial := by
  show Fintype.card ((j : Fin m) → Fin (j.val + 2)) = _
  rw [Fintype.card_pi]
  simp only [Fintype.card_fin]
  exact prod_add_two m

theorem card_code_eq_card_perm :
    Fintype.card (Code n) = Fintype.card (Equiv.Perm (Fin (n + 1))) := by
  rw [card_code, Fintype.card_perm, Fintype.card_fin]

/-! ## Each Jones word evaluates to a single basis vector

The run `D m l = σ_m σ_{m-1} ⋯ σ_{m-l+1}` moves the entry `m + 1` of a permutation of
`{0, …, m}` (extended by fixing everything above `m`) leftwards one place per letter. Each
letter is therefore an ascent, `T_u σᵢ = T_{u sᵢ}` with no correction term (`ms_e`), and
the Jones word with code `c` evaluates to the single basis vector `T_{π(c)}`. The position of
`m + 1` in `π(c)` reads off the last entry of the code, so `π` is injective. -/

/-- `s_j` for `j < n`, and `1` otherwise. -/
def sN (j : ℕ) : Equiv.Perm (Fin (n + 1)) := if h : j < n then s ⟨j, h⟩ else 1

/-- The permutation of the run `D t l`. -/
def runP (t : ℕ) : ℕ → Equiv.Perm (Fin (n + 1))
  | 0 => 1
  | l + 1 => runP t l * sN n (t - l)

/-- The permutation of the Jones word with code `c`. -/
def permC : (m : ℕ) → Code m → Equiv.Perm (Fin (n + 1))
  | 0, _ => 1
  | m + 1, c => permC m (fun j => c j.castSucc) * runP n m (c (Fin.last m) : ℕ)

/-- `u` fixes every position above `b`. -/
def Fixes (b : ℕ) (u : Equiv.Perm (Fin (n + 1))) : Prop := ∀ p : Fin (n + 1), b < p.val → u p = p

theorem Fixes.le {b : ℕ} {u : Equiv.Perm (Fin (n + 1))} (hu : Fixes n b u) (p : Fin (n + 1))
    (hp : p.val ≤ b) : (u p).val ≤ b := by
  by_contra h
  push_neg at h
  have h1 : u p = p := u.injective (hu (u p) h)
  rw [h1] at h
  omega

theorem run_spec (m : ℕ) (hm : m < n) (u : Equiv.Perm (Fin (n + 1))) (hu : Fixes n m u) :
    ∀ l, l ≤ m + 1 → Fixes n (m + 1) (u * runP n m l) ∧
      (u * runP n m l) ⟨m + 1 - l, by omega⟩ = ⟨m + 1, by omega⟩
  | 0, _ => ⟨fun p hp => by simpa [runP] using hu p (by omega), by
      simpa [runP] using hu ⟨m + 1, by omega⟩ (by simp)⟩
  | l + 1, hl => by
    obtain ⟨hF, hv⟩ := run_spec m hm u hu l (by omega)
    have hi : m - l < n := by omega
    have hsN : sN n (m - l) = s ⟨m - l, hi⟩ := dif_pos hi
    have hc : (⟨m - l, hi⟩ : Fin n).castSucc = ⟨m + 1 - (l + 1), by omega⟩ := by
      ext; simp only [Fin.coe_castSucc]; omega
    have hs : (⟨m - l, hi⟩ : Fin n).succ = ⟨m + 1 - l, by omega⟩ := by
      ext; simp only [Fin.val_succ]; omega
    refine ⟨fun p hp => ?_, ?_⟩
    · rw [runP, ← mul_assoc, hsN, Equiv.Perm.mul_apply, s, Equiv.swap_apply_of_ne_of_ne]
      · exact hF p hp
      · intro h; rw [h, hc] at hp; simp at hp; omega
      · intro h; rw [h, hs] at hp; simp at hp; omega
    · rw [runP, ← mul_assoc, hsN, ← hc, mul_s_apply_castSucc, hs, hv]

theorem run_not_desc (m : ℕ) (hm : m < n) (u : Equiv.Perm (Fin (n + 1))) (hu : Fixes n m u)
    (l : ℕ) (hl : l ≤ m) : ¬ desc ⟨m - l, by omega⟩ (u * runP n m l) := by
  obtain ⟨hF, hv⟩ := run_spec n m hm u hu l (by omega)
  have hs : (⟨m - l, by omega⟩ : Fin n).succ = ⟨m + 1 - l, by omega⟩ := by
    ext; simp only [Fin.val_succ]; omega
  unfold desc
  rw [hs, hv, not_lt]
  have hle := hF.le n (⟨m - l, by omega⟩ : Fin n).castSucc (by simp; omega)
  have hne : (u * runP n m l) (⟨m - l, by omega⟩ : Fin n).castSucc ≠ ⟨m + 1, by omega⟩ := by
    rw [← hv]; intro h
    have := congrArg Fin.val ((u * runP n m l).injective h)
    simp at this; omega
  rw [Fin.le_def]
  have : ((u * runP n m l) (⟨m - l, by omega⟩ : Fin n).castSucc).val ≠ m + 1 := fun h =>
    hne (Fin.ext h)
  simp only at this ⊢
  omega

theorem permC_fixes : ∀ m, m ≤ n → ∀ c : Code m, Fixes n m (permC n m c)
  | 0, _, _ => fun p _ => rfl
  | m + 1, hm, c => (run_spec n m (by omega) _ (permC_fixes m (by omega) _)
      (c (Fin.last m) : ℕ) (by have := (c (Fin.last m)).isLt; simp at this; omega)).1

theorem ev_mul_run (m : ℕ) (hm : m < n) (u : Equiv.Perm (Fin (n + 1))) (hu : Fixes n m u)
    (y : Hn (n + 1) q qi) (hy : ev q qi n y = e n u) :
    ∀ l, l ≤ m + 1 → ev q qi n (y * D q qi n m l) = e n (u * runP n m l)
  | 0, _ => by simp [D_zero, runP, hy]
  | l + 1, hl => by
    have hi : m - l < n := by omega
    rw [D_succ, ← mul_assoc, ev_mul_g q qi n _ (m - l) hi,
      ev_mul_run m hm u hu y hy l (by omega), ms_e,
      if_neg (run_not_desc n m hm u hu l (by omega)), zero_smul, add_zero, runP, mul_assoc,
      sN, dif_pos hi]

/-- The Jones word with code `c` evaluates to the basis vector `T_{π(c)}`. -/
theorem ev_fam : ∀ m, m ≤ n → ∀ c : Code m, ev q qi n (fam q qi n m c) = e n (permC n m c)
  | 0, _, _ => by rw [fam, ev_one, one_eq_e]; rfl
  | m + 1, hm, c => ev_mul_run q qi n m (by omega) _ (permC_fixes n m (by omega) _) _
      (ev_fam m (by omega) _) _ (by have := (c (Fin.last m)).isLt; simp at this; omega)

theorem permC_injective : ∀ m, m ≤ n → Function.Injective (permC n m)
  | 0, _ => fun _ _ _ => funext fun j => j.elim0
  | m + 1, hm => by
    intro a b hab
    have hka : ((a (Fin.last m)) : ℕ) ≤ m + 1 := by
      have := (a (Fin.last m)).isLt; simp at this; omega
    have hkb : ((b (Fin.last m)) : ℕ) ≤ m + 1 := by
      have := (b (Fin.last m)).isLt; simp at this; omega
    have ha := (run_spec n m (by omega) _ (permC_fixes n m (by omega) (fun j => a j.castSucc))
      _ hka).2
    have hb := (run_spec n m (by omega) _ (permC_fixes n m (by omega) (fun j => b j.castSucc))
      _ hkb).2
    have hab' : permC n (m + 1) a = permC n (m + 1) b := hab
    simp only [permC] at hab'
    rw [hab'] at ha
    have hpos := congrArg Fin.val ((permC n m (fun j => b j.castSucc) *
      runP n m (b (Fin.last m) : ℕ)).injective (ha.trans hb.symm))
    simp only at hpos
    have hk : a (Fin.last m) = b (Fin.last m) := Fin.ext (by omega)
    rw [hk] at hab'
    have h0 := permC_injective m (by omega) (mul_right_cancel hab')
    funext j
    refine Fin.lastCases ?_ (fun i => ?_) j
    · exact hk
    · exact congrFun h0 i

/-- The coordinate map of the Jones words. -/
def φ (a : Code n → K) : Hn (n + 1) q qi := ∑ j, a j • fam q qi n n j

theorem φ_surjective : Function.Surjective (φ q qi n) := fun x => by
  obtain ⟨a, ha⟩ := inS_all q qi n x
  exact ⟨a, ha.symm⟩

theorem ev_φ_apply (a : Code n → K) (j : Code n) : ev q qi n (φ q qi n a) (permC n n j) = a j := by
  rw [φ, ev_sum]
  simp only [ev_smul, ev_fam q qi n n le_rfl, Finset.sum_apply, Pi.smul_apply, e, smul_eq_mul,
    mul_ite, mul_one, mul_zero, (permC_injective n n le_rfl).eq_iff]
  simp

/-- **Faithfulness.** The Jones coordinates and the evaluation are both bijective. -/
theorem bijective : Function.Bijective (φ q qi n) ∧ Function.Bijective (ev q qi n) := by
  have hφ : Function.Injective (φ q qi n) := fun a b h => funext fun j => by
    rw [← ev_φ_apply q qi n a j, h, ev_φ_apply]
  refine ⟨⟨hφ, φ_surjective q qi n⟩, ⟨?_, ev_surjective q qi n⟩⟩
  intro x y hxy
  obtain ⟨a, rfl⟩ := φ_surjective q qi n x
  obtain ⟨b, rfl⟩ := φ_surjective q qi n y
  have : a = b := funext fun j => by rw [← ev_φ_apply q qi n a j, hxy, ev_φ_apply]
  rw [this]

theorem ev_injective : Function.Injective (ev q qi n) := (bijective q qi n).2.1

/-! ## Words and their normal forms -/

/-- The product `σ_{i₁} ⋯ σ_{i_k}` of a word in `H_{n+1}(q)`. -/
def word (l : List (Fin n)) : Hn (n + 1) q qi := (l.map (fun i => g q qi n i.val)).prod

theorem ev_mul_word (l : List (Fin n)) :
    ∀ x, ev q qi n (x * word q qi n l) = act (q - qi) (ev q qi n x) l := by
  induction l with
  | nil => intro x; simp [word, act]
  | cons i l ih =>
    intro x
    rw [word, List.map_cons, List.prod_cons, ← word, ← mul_assoc, ih, act,
      ev_mul_g q qi n x i.val i.isLt]

theorem ev_word (l : List (Fin n)) : ev q qi n (word q qi n l) = nf (q - qi) l := by
  simpa [ev_one, nf] using ev_mul_word q qi n l 1

/-- **Word problem.** Two braid words are equal in the presented Hecke algebra
`H_{n+1}(q)` exactly when their computable normal forms agree. -/
theorem nf_eq_iff (l₁ l₂ : List (Fin n)) :
    word q qi n l₁ = word q qi n l₂ ↔ nf (q - qi) l₁ = nf (q - qi) l₂ := by
  rw [← ev_word, ← ev_word]
  exact (ev_injective q qi n).eq_iff.symm

end QOU.Core.HeckeNormalFormBasis
