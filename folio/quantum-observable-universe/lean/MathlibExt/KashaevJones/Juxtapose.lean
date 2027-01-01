import MathlibExt.KashaevJones.OpenInvariant

/-!
# Open traces of two braids that share one strand

On `m + k + 1` strands let `A` act on the first `m + 1` strands and `B` on the last `k + 1`, so that they share the strand
`m`. Closing the strands `m + 1, …, m + k` turns `B` into the operator `openTr μ k B` on the shared strand:

`openTr μ (m + k) (A B) = openTr μ m (A · openTr μ k B)`  (`openTr_ups_mul_sh`).

* `ups k f`: the operator `f`, with `k` more strands on the right.
* `sh m k g`: the operator `g` on `k + 1` strands, with `m` more strands on the left.
* `sh_gen`, `ups_gen`: the generators of the braid groups under both maps.
* `openTr_ups_mul_sh_of_scalar`: if `openTr μ k B` is the scalar `c`, the open trace of `A B` is `c` times that of `A`.

Everything holds over a commutative ring.
-/

set_option autoImplicit false

namespace MathlibExt.KashaevJones

open Finsupp QOU.MathlibExt.Braid QOU.MathlibExt.MarkovMoveInvariance

variable {R : Type*} [CommRing R] {ι : Type*}

/-- `m + k + 1` strands as `m` strands and `k + 1` strands. -/
def cut (ι : Type*) (m : ℕ) : (k : ℕ) → Strand ι (m + k + 1) ≃ Strand ι m × Strand ι (k + 1)
  | 0 => ⟨fun p => (p.1, (PUnit.unit, p.2)), fun p => (p.1, p.2.2), fun _ => rfl, fun _ => rfl⟩
  | k + 1 => ⟨fun p => ((cut ι m k p.1).1, ((cut ι m k p.1).2, p.2)), fun p => ((cut ι m k).symm (p.1, p.2.1), p.2.2),
      fun p => Prod.ext ((cut ι m k).symm_apply_apply p.1) rfl, fun p => by
        dsimp only; rw [Equiv.apply_symm_apply]; rfl⟩

/-- An operator on `k + 1` strands, with `m` strands added on the left. -/
noncomputable def sh (m k : ℕ) : Op R (Strand ι (k + 1)) →ₐ[R] Op R (Strand ι (m + k + 1)) := fib (cut ι m k)

/-- An operator on `m + 1` strands, with `k` strands added on the right. -/
noncomputable def ups (m : ℕ) : (k : ℕ) → Op R (Strand ι (m + 1)) →ₐ[R] Op R (Strand ι (m + k + 1))
  | 0 => AlgHom.id R _
  | k + 1 => (up (R := R) (ι := ι) (n := m + k + 1)).comp (ups m k)

theorem ups_succ (m k : ℕ) (f : Op R (Strand ι (m + 1))) : ups m (k + 1) f = up (ups m k f) := rfl

theorem sh_single (m k : ℕ) (g : Op R (Strand ι (k + 1))) (l : Strand ι (m + k + 1)) :
    sh m k g (single l 1) = mapDomain (fun b => (cut ι m k).symm ((cut ι m k l).1, b)) (g (single (cut ι m k l).2 1)) :=
  fib_single _ _ _

theorem sh_up (m k : ℕ) (g : Op R (Strand ι (k + 1))) : sh m (k + 1) (up g) = up (sh m k g) := by
  refine op_ext fun ⟨l, x⟩ => ?_
  refine (sh_single m (k + 1) (up g) (l, x)).trans ?_
  refine Eq.trans ?_ (ampL_single (sh m k g) l x).symm
  rw [sh_single, ← mapDomain_comp]
  refine (congrArg _ (ampL_single g (cut ι m k l).2 x)).trans ?_
  erw [← mapDomain_comp]
  rfl

theorem sh_lst (m k : ℕ) (g : Op R ι) : sh m (k + 1) (lst g) = lst g := by
  refine op_ext fun ⟨l, x⟩ => ?_
  refine (sh_single m (k + 1) (lst g) (l, x)).trans ?_
  refine (congrArg _ (ampR_single g (cut ι m k l).2 x)).trans ?_
  refine Eq.trans ?_ (ampR_single g l x).symm
  erw [← mapDomain_comp]
  refine congrArg (fun F => mapDomain F (g (single x 1))) (funext fun y => ?_)
  exact Prod.ext ((cut ι m k).symm_apply_apply l) rfl

theorem sh_lst2 (m k : ℕ) (g : Op R (ι × ι)) : sh m (k + 1) (lst2 (n := k) g) = lst2 (n := m + k) g := by
  refine op_ext fun ⟨⟨l, x⟩, y⟩ => ?_
  refine (sh_single m (k + 1) (lst2 g) ((l, x), y)).trans ?_
  refine Eq.trans ?_ (last2_single g l x y).symm
  cases k with
  | zero =>
    refine (congrArg _ (last2_single g PUnit.unit x y)).trans ?_
    erw [← mapDomain_comp]; rfl
  | succ k =>
    refine (congrArg _ (last2_single g (cut ι m k l).2 x y)).trans ?_
    erw [← mapDomain_comp]
    refine congrArg (fun F => mapDomain F (g (single (x, y) 1))) (funext fun z => ?_)
    exact Prod.ext (Prod.ext ((cut ι m k).symm_apply_apply l) rfl) rfl

variable (B : (Op R (ι × ι))ˣ)

/-- `σ_i` with `m` strands added on the left is `σ_{m+i}`. -/
theorem sh_gen (m k : ℕ) : ∀ i < k, sh m k (gen B (k + 1) i).1 = (gen B (m + k + 1) (m + i)).1 := by
  induction k with
  | zero => omega
  | succ k ih =>
    intro i hi
    by_cases h : i = k
    · subst h
      rw [gen_last, sh_lst2]
      exact (gen_last B (m + i)).symm
    · rw [gen_lt B k i h, sh_up, ih i (by omega)]
      exact (gen_lt B (m + k) (m + i) (by omega)).symm

/-- `σ_i` with `k` strands added on the right is `σ_i`. -/
theorem ups_gen (m k : ℕ) : ∀ i < m, ups m k (gen B (m + 1) i).1 = (gen B (m + k + 1) i).1 := by
  induction k with
  | zero => intro i _; rfl
  | succ k ih =>
    intro i hi
    rw [ups_succ, ih i hi]
    exact (gen_lt B (m + k) i (by omega)).symm

variable [Fintype ι]

theorem sp_sh (m k : ℕ) (f : Op R (Strand ι (k + 2))) : sp (sh m (k + 1) f) = sh m k (sp f) := by
  refine op_ext fun l => ?_
  ext b
  refine Eq.trans ?_ (congrArg (fun v => v b) (sh_single m k (sp f) l)).symm
  refine (pTr_single (sh m (k + 1) f) l b).trans ?_
  have hb : b = (cut ι m k).symm ((cut ι m k b).1, (cut ι m k b).2) := ((cut ι m k).symm_apply_apply b).symm
  have e : ∀ x : ι, (sh m (k + 1) f) (single (l, x) 1) (b, x) =
      mapDomain (fun c : Strand ι (k + 1) × ι => ((cut ι m k).symm ((cut ι m k l).1, c.1), c.2))
        (f (single ((cut ι m k l).2, x) 1)) (b, x) := fun x =>
    congrArg (fun v => v (b, x)) (sh_single m (k + 1) f (l, x))
  refine (Finset.sum_congr rfl fun x _ => e x).trans ?_
  have inj : Function.Injective fun c => (cut ι m k).symm ((cut ι m k l).1, c) := fun c d h =>
    (Prod.mk.inj ((cut ι m k).symm.injective h)).2
  have inj2 : Function.Injective fun c : Strand ι (k + 1) × ι => ((cut ι m k).symm ((cut ι m k l).1, c.1), c.2) :=
    fun c d h => Prod.ext (inj (Prod.mk.inj h).1) (Prod.mk.inj h).2
  by_cases h : (cut ι m k b).1 = (cut ι m k l).1
  · have hb' : b = (cut ι m k).symm ((cut ι m k l).1, (cut ι m k b).2) := by rw [← h]; exact hb
    generalize (cut ι m k b).2 = c at hb'
    subst hb'
    rw [mapDomain_apply_of_injective inj]
    refine Eq.trans ?_ (pTr_single f _ c).symm
    exact Finset.sum_congr rfl fun x _ => mapDomain_apply_of_injective inj2 _ (c, x)
  · rw [mapDomain_of_notMem_range]
    · refine Finset.sum_eq_zero fun x _ => mapDomain_of_notMem_range _ _ ?_
      rintro ⟨c, hc⟩
      exact h (by rw [← (Prod.mk.inj hc).1, Equiv.apply_symm_apply])
    · rintro ⟨c, hc⟩
      exact h (by rw [← hc, Equiv.apply_symm_apply])

/-- **Closing the right half of two operators that share one strand.** -/
theorem openTr_ups_mul_sh (μ : Op R ι) (m k : ℕ) (A : Op R (Strand ι (m + 1))) : ∀ B : Op R (Strand ι (k + 1)),
    openTr μ (m + k) (ups m k A * sh m k B) = openTr μ m (A * sh m 0 (openTr μ k B)) := by
  induction k with
  | zero => intro B; rfl
  | succ k ih =>
    intro B
    refine (openTr_succ μ (m + k) _).trans ?_
    rw [openTr_succ, ← ih, ← sp_sh, map_mul (sh m (k + 1)), sh_lst, ups_succ, mul_assoc]
    exact congrArg _ (sp_up_mul _ _)

/-- **If the right half closes to a scalar, the open trace is that multiple of the open trace of the left half.** -/
theorem openTr_ups_mul_sh_of_scalar (μ : Op R ι) (m k : ℕ) (A : Op R (Strand ι (m + 1))) {B : Op R (Strand ι (k + 1))} {c : R}
    (h : openTr μ k B = c • 1) : openTr μ (m + k) (ups m k A * sh m k B) = c • openTr μ m A := by
  rw [openTr_ups_mul_sh, h, map_smul, map_one, mul_smul_comm, mul_one, map_smul]

end MathlibExt.KashaevJones
