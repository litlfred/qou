import BraidKnotOctonion.HeckeParabolicCharacter
import BraidKnotOctonion.SiteFamily
import BraidKnotOctonion.SkewHowe.Factors

/-!
# Hecke elements side by side on tensor space

Cut `(k + 1) A` strands into `A` blocks of `k + 1` strands. For `x_a ∈ H_{k+1}(q)`, one for each
block, `sideBySide hM x` is the product `x_1 ⊗ ⋯ ⊗ x_A` in `H_{(k+1)A}(q)`, `x_a` on the strands of
block `a`.

* `sideBySide_pow`: its powers are the products of the powers of the `x_a`;
* `jimboEnd_sideBySide`: on `V^{⊗(k+1)A}`, `V = R^d`, it acts by the tensor product of the operators
  of the `x_a`;
* `jimboEnd_sideBySide_diag`: so its diagonal coefficients are the products of the ones of the `x_a`.

Base ring: any commutative ring, `q` a unit.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.BlocksSideBySide

open Finset QOU.SchurWeyl.HeckeParabolic QOU.SchurWeyl.SiteEmbedding QOU.SchurWeyl.SiteFamily
open QOU.SchurWeyl.QuantumGLRing QOU.Braiding.JimboCoproduct Module.SplitRestriction

variable {R : Type*} [CommRing R] {q qi : R} {A M k d : ℕ}

theorem block_le (hM : M + 1 = (k + 1) * A) (a : Fin A) : (k + 1) * (a : ℕ) + k ≤ M := by
  have h := Nat.mul_le_mul_left (k + 1) (Nat.succ_le_of_lt a.2)
  rw [Nat.mul_succ] at h
  omega

/-- The `k + 1` strands of block `a`. -/
def sites (hM : M + 1 = (k + 1) * A) (a : Fin A) : Fin (k + 1) ↪ Fin (M + 1) :=
  ⟨fun s => ⟨(k + 1) * a + s, by have := block_le hM a; omega⟩,
    fun s t h => Fin.ext (by simpa using congrArg Fin.val h)⟩

theorem isSplit_sites (hM : M + 1 = (k + 1) * A) : IsSplit (sites hM) := by
  have e : ∀ (a : ℕ) (s : Fin (k + 1)), ((k + 1) * a + s) / (k + 1) = a ∧
      ((k + 1) * a + s) % (k + 1) = s := fun a s =>
    ⟨by rw [Nat.mul_add_div (by omega), Nat.div_eq_of_lt s.2, add_zero],
      by rw [Nat.mul_add_mod, Nat.mod_eq_of_lt s.2]⟩
  constructor
  · rintro ⟨a, s⟩ ⟨b, t⟩ h
    have h' : (k + 1) * (a : ℕ) + s = (k + 1) * b + t := congrArg Fin.val h
    have h1 := (e a s).1
    have h2 := (e a s).2
    rw [h', (e b t).1] at h1
    rw [h', (e b t).2] at h2
    exact Prod.ext (Fin.ext h1.symm) (Fin.ext h2.symm)
  · intro x
    exact ⟨(⟨x / (k + 1), Nat.div_lt_of_lt_mul (hM ▸ x.2)⟩, ⟨x % (k + 1), Nat.mod_lt _ (by omega)⟩),
      Fin.ext (Nat.div_add_mod (x : ℕ) (k + 1))⟩

/-- `x_1 ⊗ ⋯ ⊗ x_A` in `H_{(k+1)A}(q)`, `x_a` on the strands of block `a`. -/
noncomputable def sideBySide (hM : M + 1 = (k + 1) * A) (x : Fin A → Hecke R q qi k) : Hecke R q qi M :=
  prodMap (fun a : Fin A => blockIncl q qi ((k + 1) * a) (block_le hM a)) x

/-- Powers of `x` are the products of the powers of the `x_a`. -/
theorem sideBySide_pow (hM : M + 1 = (k + 1) * A) (x : Fin A → Hecke R q qi k) (e : ℕ) :
    sideBySide hM x ^ e = sideBySide hM fun a => x a ^ e := by
  have hc : ∀ i j : Fin A, i ≠ j → ∀ y z : Hecke R q qi k,
      Commute (blockIncl q qi ((k + 1) * i) (block_le hM i) y)
        (blockIncl q qi ((k + 1) * j) (block_le hM j) z) := fun i j hij y z => by
    have key : ∀ {i j : ℕ}, i < j → (k + 1) * i + k + 1 ≤ (k + 1) * j := fun {i j} h => by
      have := Nat.mul_le_mul_left (k + 1) (Nat.succ_le_of_lt h)
      rwa [Nat.mul_succ, ← add_assoc] at this
    have hne : (i : ℕ) ≠ j := fun e => hij (Fin.ext e)
    rcases lt_or_gt_of_ne hne with h | h
    · exact commute_blockIncl q qi _ _ (key h) y z
    · exact (commute_blockIncl q qi _ _ (key h) z y).symm
  induction e with
  | zero =>
    simp only [pow_zero, sideBySide, prodMap, map_one]
    exact (List.prod_eq_one fun y hy => by obtain ⟨_, rfl⟩ := List.mem_ofFn.1 hy; rfl).symm
  | succ e ih =>
    rw [pow_succ, ih, sideBySide, sideBySide, prodMap_mul _ hc]
    simp only [pow_succ]
    rfl

/-! ### The action on ``V^{⊗(k+1)A}`` -/

/-- An element on the strands of block `a` acts on the factors of block `a`. -/
theorem jimboEnd_blockIncl (hqi : q * qi = 1) (hM : M + 1 = (k + 1) * A) (a : Fin A)
    (y : Hecke R q qi k) :
    (jimboEnd hqi (blockIncl q qi ((k + 1) * a) (block_le hM a) y) :
        Module.End R (Tensor R d (M + 1))) =
      siteEnd (sites hM a) (jimboEnd hqi y : Module.End R (Tensor R d (k + 1))) := by
  rw [← SkewHowe.rhoGL_eq_jimboEnd, ← SkewHowe.rhoGL_eq_jimboEnd]
  refine DFunLike.congr_fun (QOU.SchurWeyl.Hecke.hom_ext R q qi k
    (φ := (rhoGL (d := d) q qi hqi M).comp (blockIncl q qi ((k + 1) * a) (block_le hM a)))
    (ψ := (siteEnd (sites hM a)).comp (rhoGL (d := d) q qi hqi k)) fun i => ?_) y
  rw [AlgHom.comp_apply, AlgHom.comp_apply, blockIncl_σ, rhoGL_σ, rhoGL_σ, braidEnd, braidEnd]
  exact (congrArg _ (siteHom_strandBraid _ q qi (Fin.ext rfl) (Fin.ext rfl)).symm).trans (endOf_siteHom _ _)

/-- A product over distinct blocks is the tensor product of the operators. -/
theorem prod_siteEnd {n r N d : ℕ} {ι : Fin n → (Fin r ↪ Fin N)} (h : IsSplit ι)
    (X : Fin n → Module.End R (Tensor R d r)) (l : List (Fin n)) (hl : l.Nodup) :
    (l.map fun a => siteEnd (ι a) (X a)).prod =
      pt ι ι fun a => if a ∈ l then X a else LinearMap.id := by
  induction l with
  | nil => simp only [List.map_nil, List.prod_nil, List.not_mem_nil, if_false, pt_one h]; rfl
  | cons a l ih =>
    rw [List.nodup_cons] at hl
    rw [List.map_cons, List.prod_cons, ih hl.2]
    refine (siteEnd_comp_pt h _ a (X a)).trans (congrArg _ (funext fun b => ?_))
    by_cases hb : b = a
    · subst hb
      rw [Function.update_self, if_neg hl.1, if_pos List.mem_cons_self, LinearMap.comp_id]
    · rw [Function.update_of_ne hb]
      simp only [List.mem_cons, hb, false_or]

/-- `x_1 ⊗ ⋯ ⊗ x_A` acts by the tensor product of the operators of the `x_a`. -/
theorem jimboEnd_sideBySide (hqi : q * qi = 1) (hM : M + 1 = (k + 1) * A) (x : Fin A → Hecke R q qi k) :
    (jimboEnd hqi (sideBySide hM x) : Module.End R (Tensor R d (M + 1))) =
      pt (sites hM) (sites hM) fun a => (jimboEnd hqi (x a) : Module.End R (Tensor R d (k + 1))) := by
  rw [sideBySide, prodMap, map_list_prod, List.map_ofFn]
  have e : (List.ofFn fun a : Fin A => (jimboEnd hqi (blockIncl q qi ((k + 1) * a)
      (block_le hM a) (x a)) : Module.End R (Tensor R d (M + 1)))) =
      (List.finRange A).map fun a => siteEnd (sites hM a) (jimboEnd hqi (x a)) := by
    rw [List.ofFn_eq_map]
    exact List.map_congr_left fun a _ => jimboEnd_blockIncl hqi hM a (x a)
  refine (congrArg List.prod e).trans ((prod_siteEnd (isSplit_sites hM) _ _
    (List.nodup_finRange A)).trans ?_)
  simp only [List.mem_finRange, if_true]

theorem pt_diag {n r N d : ℕ} (ι : Fin n → (Fin r ↪ Fin N))
    (X : Fin n → Module.End R (Tensor R d r)) (c : Fin N → Fin d) :
    pt ι ι X (Pi.single c 1) c = ∏ a, X a (Pi.single (c ∘ ι a) 1) (c ∘ ι a) := by
  rw [pt_apply, sum_eq_single c (fun b _ hb => by rw [Pi.single_eq_of_ne hb, mul_zero])
    (fun h => absurd (mem_univ c) h), Pi.single_eq_same, mul_one]
  rfl

/-- **The diagonal coefficients** of `x_1 ⊗ ⋯ ⊗ x_A` are the products of the ones of the `x_a`. -/
theorem jimboEnd_sideBySide_diag (hqi : q * qi = 1) (hM : M + 1 = (k + 1) * A)
    (x : Fin A → Hecke R q qi k) (c : Fin (M + 1) → Fin d) :
    jimboEnd hqi (sideBySide hM x) (Pi.single c 1) c =
      ∏ a, jimboEnd hqi (x a) (Pi.single (c ∘ sites hM a) 1) (c ∘ sites hM a) :=
  (congrArg (fun T : Module.End R (Tensor R d (M + 1)) => T (Pi.single c 1) c)
    (jimboEnd_sideBySide hqi hM x)).trans (pt_diag _ _ c)

end QOU.SchurWeyl.BlocksSideBySide
