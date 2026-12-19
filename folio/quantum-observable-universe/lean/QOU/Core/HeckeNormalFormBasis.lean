import QOU.Core.HeckeNormalForm
import QOU.MassTheory.HeckeSectorRep
import Mathlib.RingTheory.FiniteType
import Mathlib.Data.Fintype.Perm
import Mathlib.LinearAlgebra.Finsupp.LinearCombination

/-!
# The normal form is faithful: `{T_u}` is a basis of `H_{n+1}(q)` for every `n`

`QOU.Core.HeckeNormalForm` gives a computable right action of the generators
on coefficient vectors `S_{n+1} → K` and proves the Hecke relations for it.
Here `Hn (n+1) q qi` is the Hecke algebra presented by generators and
relations (`QOU.MassTheory.HeckeSectorRep`), and we prove, for every `n`:

* `ev`, the evaluation `x ↦ T_1 · x`, is a `K`-linear map `H_{n+1}(q) → (S_{n+1} → K)`
  with `ev (x σᵢ) = ms i (ev x)`;
* `ev_surjective`: every `T_u` is reached (adjacent transpositions generate `S_{n+1}`);
* `span_eq_top`: the `(n+1)!` Jones coset words `∏_{j<n} σ_j σ_{j-1} ⋯ σ_{j-c_j+1}`
  span `H_{n+1}(q)` (Jones' induction over the coset decomposition
  `H_{m+1} = Σ_k H_m · σ_m ⋯ σ_{m-k+1}`; Mathas, *Iwahori–Hecke algebras and
  Schur algebras*, ch. 1; Humphreys, *Reflection groups and Coxeter groups*, §7.3);
* `ev_bijective`: comparing ranks over a commutative ring (Orzech's theorem:
  a surjective endomorphism of a finitely generated module is injective), `ev`
  is a linear isomorphism, so the Jones words are a basis and two braid words
  are equal in `H_{n+1}(q)` iff their normal forms agree (`nf_eq_iff`).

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

/-! ## The right regular representation -/

/-- Coefficient vectors over `S_{n+1}`. -/
abbrev V := Equiv.Perm (Fin (n + 1)) → K

/-- `ms h i` as a `K`-linear endomorphism. -/
def msL (h : K) (i : Fin n) : Module.End K (V (K := K) n) where
  toFun := ms h i
  map_add' := ms_add h i
  map_smul' c v := ms_smul h c i v

theorem msL_apply (h : K) (i : Fin n) (v : V (K := K) n) : msL n h i v = ms h i v := rfl

/-- The generator images, in the opposite algebra (the action is on the right). -/
def genOp (i : {i : ℕ // i + 1 < n + 1}) : (Module.End K (V (K := K) n))ᵐᵒᵖ :=
  MulOpposite.op (msL n (q - qi) ⟨i.1, by omega⟩)

/-- The right regular representation `H_{n+1}(q) → End(V)ᵐᵒᵖ`, `σᵢ ↦ ms i`. -/
def ρ : Hn (n + 1) q qi →ₐ[K] (Module.End K (V (K := K) n))ᵐᵒᵖ :=
  RingQuot.liftAlgHom K ⟨FreeAlgebra.lift K (genOp q qi n), by
    intro x y hxy
    cases hxy with
    | quad i =>
      simp only [map_mul, map_add, map_smul, map_one, FreeAlgebra.lift_ι_apply, genOp]
      apply MulOpposite.unop_injective
      apply LinearMap.ext; intro v
      simp only [MulOpposite.unop_mul, MulOpposite.unop_op, MulOpposite.unop_add,
        MulOpposite.unop_smul, MulOpposite.unop_one, Module.End.mul_apply, LinearMap.add_apply,
        LinearMap.smul_apply, Module.End.one_apply, msL_apply]
      exact ms_quad _ _ v
    | braid i j hj =>
      simp only [map_mul, FreeAlgebra.lift_ι_apply, genOp]
      apply MulOpposite.unop_injective
      apply LinearMap.ext; intro v
      simp only [MulOpposite.unop_mul, MulOpposite.unop_op, Module.End.mul_apply, msL_apply]
      exact ms_braid (⟨i.1, by omega⟩ : Fin n) ⟨j.1, by omega⟩ (by simpa using hj) _ v
    | comm i k hik =>
      simp only [map_mul, FreeAlgebra.lift_ι_apply, genOp]
      apply MulOpposite.unop_injective
      apply LinearMap.ext; intro v
      simp only [MulOpposite.unop_mul, MulOpposite.unop_op, Module.End.mul_apply, msL_apply]
      exact (ms_far _ (⟨i.1, by omega⟩ : Fin n) ⟨k.1, by omega⟩ (by simpa using hik) v)⟩

theorem ρ_g (i : ℕ) (hi : i < n) :
    ρ q qi n (g q qi n i) = MulOpposite.op (msL n (q - qi) ⟨i, hi⟩) := by
  simp [ρ, g, Hn.gen, show i + 1 < n + 1 by omega, genOp]

/-- Evaluation at `T_1`: `x ↦ T_1 · x`. -/
def ev : Hn (n + 1) q qi →ₗ[K] V (K := K) n where
  toFun x := (MulOpposite.unop (ρ q qi n x)) one
  map_add' x y := by simp
  map_smul' c x := by simp

theorem ev_one : ev q qi n 1 = one := by simp [ev]

theorem ev_mul_g (x : Hn (n + 1) q qi) (i : ℕ) (hi : i < n) :
    ev q qi n (x * g q qi n i) = ms (q - qi) ⟨i, hi⟩ (ev q qi n x) := by
  simp only [ev, LinearMap.coe_mk, AddHom.coe_mk, map_mul, MulOpposite.unop_mul,
    Module.End.mul_apply, ρ_g q qi n i hi, MulOpposite.unop_op, msL_apply]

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

theorem e_mem_range (w : Equiv.Perm (Fin (n + 1))) :
    e (K := K) n w ∈ LinearMap.range (ev q qi n) := by
  have hw : w ∈ Submonoid.closure (Set.range fun i : Fin n => Equiv.swap i.castSucc i.succ) := by
    rw [Equiv.Perm.mclosure_swap_castSucc_succ]; exact Submonoid.mem_top w
  induction hw using Submonoid.closure_induction_right with
  | one => exact ⟨1, by rw [ev_one, one_eq_e]⟩
  | mul_right x _ y hy ih =>
    obtain ⟨i, rfl⟩ := hy
    obtain ⟨z, hz⟩ := ih
    refine ⟨z * g q qi n i.1 - (if desc i x then q - qi else 0) • z, ?_⟩
    rw [map_sub, map_smul, ev_mul_g q qi n z i.1 i.2, hz]
    have := ms_e n (q - qi) i x
    rw [this]
    simp [s]

theorem ev_surjective : Function.Surjective (ev q qi n) := by
  rw [← LinearMap.range_eq_top, eq_top_iff]
  intro v _
  have hv : v = ∑ w, v w • e (K := K) n w := by
    funext u
    simp [e, Finset.sum_apply]
  rw [hv]
  exact Submodule.sum_mem _ fun w _ => Submodule.smul_mem _ _ (e_mem_range q qi n w)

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

/-- Their span. -/
abbrev S (m : ℕ) : Submodule K (Hn (n + 1) q qi) := Submodule.span K (Set.range (fam q qi n m))

theorem fam_mem (m : ℕ) (c : Code m) : fam q qi n m c ∈ S q qi n m :=
  Submodule.subset_span ⟨c, rfl⟩

theorem fam_succ (m : ℕ) (c : Code m) (k : Fin (m + 2)) :
    fam q qi n (m + 1) (Fin.snoc (α := fun j : Fin (m + 1) => Fin (j.val + 2)) c k) =
      fam q qi n m c * D q qi n m k := by
  simp only [fam, Fin.snoc_castSucc, Fin.snoc_last]

theorem mul_D_mem (m : ℕ) (k : ℕ) (hk : k ≤ m + 1) {z : Hn (n + 1) q qi}
    (hz : z ∈ S q qi n m) : z * D q qi n m k ∈ S q qi n (m + 1) := by
  induction hz using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨c, rfl⟩ := hx
    have := fam_succ q qi n m c ⟨k, by omega⟩
    rw [← this]; exact fam_mem q qi n _ _
  | zero => simp
  | add x y _ _ hx hy => rw [add_mul]; exact Submodule.add_mem _ hx hy
  | smul a x _ hx => rw [smul_mul_assoc]; exact Submodule.smul_mem _ a hx

/-- **Jones' induction.** The span of the Jones words on the first `m` runs is
closed under right multiplication by `σᵢ`, `i < m`. -/
theorem span_mul_g_mem : ∀ (m : ℕ), m ≤ n → ∀ y ∈ S q qi n m, ∀ i < m,
    y * g q qi n i ∈ S q qi n m
  | 0, _, _, _, i, hi => absurd hi (Nat.not_lt_zero i)
  | m + 1, hm, y, hy, i, hi => by
    induction hy using Submodule.span_induction with
    | zero => simp
    | add x y _ _ hx hy => rw [add_mul]; exact Submodule.add_mem _ hx hy
    | smul a x _ hx => rw [smul_mul_assoc]; exact Submodule.smul_mem _ a hx
    | mem x hx =>
      obtain ⟨c, rfl⟩ := hx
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
        refine Submodule.add_mem _ (Submodule.smul_mem _ _ ?_) ?_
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

theorem one_mem_S : (1 : Hn (n + 1) q qi) ∈ S q qi n n := by
  rw [← fam_zero q qi n n]; exact fam_mem q qi n n _

/-- Right multiplication by any element preserves the span of the full Jones
words; proved on the free algebra and pushed through the quotient. -/
theorem mul_mem_S (x : Hn (n + 1) q qi) :
    ∀ y ∈ S q qi n n, y * x ∈ S q qi n n := by
  obtain ⟨a, rfl⟩ := RingQuot.mkAlgHom_surjective K (HeckeRelN (n + 1) q qi) x
  induction a using FreeAlgebra.induction with
  | grade0 r =>
    intro y hy
    rw [AlgHom.commutes, ← Algebra.commutes, ← Algebra.smul_def]
    exact Submodule.smul_mem _ r hy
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
    rw [map_add, mul_add]; exact Submodule.add_mem _ (ha y hy) (hb y hy)

/-- **Spanning.** The `(n+1)!` Jones coset words span `H_{n+1}(q)`. -/
theorem span_eq_top : S q qi n n = ⊤ := by
  rw [eq_top_iff]; intro x _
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

/-- The coordinate map of the Jones words. -/
noncomputable def φ : (Code n → K) →ₗ[K] Hn (n + 1) q qi :=
  Fintype.linearCombination K (fam q qi n n)

theorem φ_surjective : Function.Surjective (φ q qi n) := by
  rw [← LinearMap.range_eq_top, φ, Fintype.range_linearCombination]
  exact span_eq_top q qi n

/-- **Faithfulness.** The Jones coordinates and the evaluation are both linear
isomorphisms. -/
theorem bijective : Function.Bijective (φ q qi n) ∧ Function.Bijective (ev q qi n) := by
  let e := Fintype.equivOfCardEq (card_code_eq_card_perm n)
  let ψ : (Code n → K) →ₗ[K] (Code n → K) :=
    (LinearEquiv.funCongrLeft K K e).toLinearMap ∘ₗ (ev q qi n ∘ₗ φ q qi n)
  have hsurj : Function.Surjective ψ :=
    (LinearEquiv.funCongrLeft K K e).surjective.comp
      ((ev_surjective q qi n).comp (φ_surjective q qi n))
  have hinj : Function.Injective ψ :=
    OrzechProperty.injective_of_surjective_endomorphism ψ hsurj
  have hinj' : Function.Injective (ev q qi n ∘ φ q qi n) := by
    intro a b hab
    apply hinj
    simp only [ψ, LinearMap.coe_comp, LinearEquiv.coe_coe, Function.comp_apply] at hab ⊢
    rw [show ev q qi n (φ q qi n a) = ev q qi n (φ q qi n b) from hab]
  have hφ : Function.Injective (φ q qi n) := hinj'.of_comp
  refine ⟨⟨hφ, φ_surjective q qi n⟩, ⟨?_, ev_surjective q qi n⟩⟩
  intro x y hxy
  obtain ⟨a, rfl⟩ := φ_surjective q qi n x
  obtain ⟨b, rfl⟩ := φ_surjective q qi n y
  exact congrArg _ (hinj' hxy)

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
