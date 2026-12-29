import BraidKnotOctonion.HeckeWedderburnGeneral
import HeckeTemperleyLieb.SYTInsertMax

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Halverson–Ram, Theorem 2.4 for `r = 1`: the simple `H_{n+1}(q)`-modules

Halverson–Ram, *Murnaghan–Nakayama rules for characters of Iwahori–Hecke algebras of classical
type*, Trans. AMS (arXiv q-alg/9511222), Theorem 2.4, p. 4: the modules `V^λ`, `λ` running over the
`r`-partitions of size `n`, form a complete set of nonisomorphic irreducible modules for the
Iwahori–Hecke algebra of `G(r,1,n)` (attributed there to Young, Hoefsmit and Ariki–Koike). For
`r = 1` this is `H_{n+1}(q)` of type `A`, and the statement is: for `q` not a root of unity (here
over a field of characteristic `0`) the simple `H_{n+1}(q)`-modules are, up to isomorphism, exactly
the seminormal modules `S^λ`, one for each partition `λ ⊢ n+1`, and they are pairwise
non-isomorphic.

## How it is proved

The argument uses nothing about Hecke algebras beyond the Wedderburn isomorphism
`heckeWedderburn : H_{n+1}(q) ≃ₐ ∏_λ M_{#SYT λ}(K)` already in the corpus, whose `λ`-component is
the seminormal representation. So it is done once, for any `K`-algebra `A` with an algebra
isomorphism `Φ : A ≃ₐ[K] ∏ᵢ M_{dᵢ}(K)`:

* `Col Φ i` is the column space `dᵢ → K`, with `a` acting by the matrix `Φ a i`.
* Each `Col Φ i` is simple: a matrix unit sends any nonzero column onto any other
  (`isSimpleModule_col`).
* `Col Φ i ≇ Col Φ j` for `i ≠ j`: the central idempotent `Φ⁻¹(eᵢ)` is `1` on one and `0` on the
  other (`col_not_iso`).
* Every simple `A`-module `M` is isomorphic to some `Col Φ i`. Some matrix unit `E_{aa}` in block
  `i` does not kill a given `m ≠ 0`. The map `v ↦ Φ⁻¹(v eₐᵀ) • m` is then `A`-linear and injective
  (left-multiplying by `E_{ak}` recovers `vₖ`), and it is surjective because `M` is simple
  (`exists_iso_col`).

`λ ⊢ n+1` always has a standard tableau (`nonempty_syt`), so every column space is nonzero.

**Scope.** Only `r = 1`. Every `r` is in `BraidKnotOctonion/ArikiKoike/SimpleModules.lean`.

-- Ref: [halverson_ram_1998] Theorem 2.4, p. 4 (case r = 1)
-/

namespace QOU.SchurWeyl.MatrixBlockModules

open Matrix

variable {K : Type*} [Field K] {A : Type*} [Ring A] [Algebra K A]
  {ι : Type*} [Fintype ι] [DecidableEq ι]
  {d : ι → Type*} [∀ i, Fintype (d i)] [∀ i, DecidableEq (d i)]

/-- The ring map `A → End_K(dᵢ → K)`, `a ↦ (v ↦ Φ a i *ᵥ v)`. -/
noncomputable def blockHom (Φ : A ≃ₐ[K] ∀ i, Matrix (d i) (d i) K) (i : ι) :
    A →+* Module.End K (d i → K) :=
  (Matrix.toLinAlgEquiv' (R := K) (n := d i)).toRingHom.comp
    ((Pi.evalRingHom (fun j => Matrix (d j) (d j) K) i).comp Φ.toRingHom)

/-- The column space of block `i`, as an `A`-module. -/
def Col (_Φ : A ≃ₐ[K] ∀ i, Matrix (d i) (d i) K) (i : ι) : Type _ := d i → K

variable (Φ : A ≃ₐ[K] ∀ i, Matrix (d i) (d i) K)

noncomputable instance (i : ι) : AddCommGroup (Col Φ i) := inferInstanceAs (AddCommGroup (d i → K))

noncomputable instance (i : ι) : Module A (Col Φ i) :=
  (Module.compHom (d i → K) (blockHom Φ i) : Module A (d i → K))

theorem smul_col (i : ι) (a : A) (v : Col Φ i) :
    a • v = ((Φ a i *ᵥ (v : d i → K) : d i → K) : Col Φ i) := by
  change (blockHom Φ i a) v = _
  simp [blockHom, Matrix.toLinAlgEquiv'_apply]

/-- The matrix with column `a` equal to `v` and zeros elsewhere. -/
def colMat {n : Type*} [DecidableEq n] (v : n → K) (a : n) : Matrix n n K :=
  Matrix.vecMulVec v (Pi.single a 1)

theorem single_mul_colMat {n : Type*} [Fintype n] [DecidableEq n] (v : n → K) (a k : n) (c : K) :
    Matrix.single a k c * colMat v a = Matrix.single a a (c * v k) := by
  ext r s
  simp only [colMat, Matrix.mul_apply, Matrix.single, Matrix.of_apply, Matrix.vecMulVec_apply, Pi.single_apply]
  by_cases hr : a = r <;> by_cases hs : s = a <;> simp [hr, hs, eq_comm]

theorem colMat_single {n : Type*} [DecidableEq n] (a : n) :
    colMat (Pi.single a (1 : K)) a = Matrix.single a a 1 := by
  ext r s
  simp only [colMat, Matrix.vecMulVec_apply, Pi.single_apply, Matrix.single, Matrix.of_apply]
  by_cases hr : r = a <;> by_cases hs : s = a <;> simp only [hr, hs] <;> aesop

theorem pi_single_mul (i : ι) (x : ∀ j, Matrix (d j) (d j) K) (y : Matrix (d i) (d i) K) :
    x * Pi.single i y = Pi.single i (x i * y) := by
  funext j
  by_cases h : j = i
  · subst h; simp
  · simp [Pi.single_apply, h]

theorem Phi_symm_mul_apply (x y : ∀ j, Matrix (d j) (d j) K) :
    Φ.symm x * Φ.symm y = Φ.symm (x * y) := (map_mul Φ.symm x y).symm

/-- **Each column space is simple.** -/
theorem isSimpleModule_col (i : ι) [Nonempty (d i)] : IsSimpleModule A (Col Φ i) := by
  classical
  refine (isSimpleModule_iff_toSpanSingleton_surjective).mpr ⟨?_, ?_⟩
  · obtain ⟨a⟩ := ‹Nonempty (d i)›
    exact ⟨⟨(Pi.single a 1 : d i → K), 0, fun h => by
      have := congrFun h a; simp only [Pi.single_eq_same] at this; exact one_ne_zero this⟩⟩
  · intro v hv w
    have : ∃ k, (v : d i → K) k ≠ 0 := by
      by_contra hcon; push_neg at hcon; exact hv (funext hcon)
    obtain ⟨k, hk⟩ := this
    let N : Matrix (d i) (d i) K := Matrix.vecMulVec w (Pi.single k ((v : d i → K) k)⁻¹)
    refine ⟨Φ.symm (Pi.single i N), ?_⟩
    rw [LinearMap.toSpanSingleton_apply, smul_col]
    simp only [AlgEquiv.apply_symm_apply, Pi.single_eq_same]
    funext r
    simp [N, Matrix.mulVec, dotProduct, Matrix.vecMulVec_apply, Pi.single_apply, hk]

/-- **Distinct blocks give non-isomorphic modules.** -/
theorem col_not_iso {i j : ι} (hij : i ≠ j) [Nonempty (d i)] :
    IsEmpty (Col Φ i ≃ₗ[A] Col Φ j) := by
  classical
  refine ⟨fun e => ?_⟩
  obtain ⟨a⟩ := ‹Nonempty (d i)›
  let v : Col Φ i := (Pi.single a 1 : d i → K)
  have hv : v ≠ 0 := fun h => by
    have := congrFun h a; simp only [v, Pi.single_eq_same] at this; exact one_ne_zero this
  let z : A := Φ.symm (Pi.single i 1)
  have h1 : z • v = v := by
    rw [smul_col]; simp [z]
  have h2 : z • e v = 0 := by
    rw [smul_col]; simp [z, Ne.symm hij]
  apply hv
  apply e.injective
  rw [← h1, e.map_smul, h2, map_zero]

/-- **Every simple module is a column space.** -/
theorem exists_iso_col (M : Type*) [AddCommGroup M] [Module A M] [IsSimpleModule A M] :
    ∃ i, Nonempty (M ≃ₗ[A] Col Φ i) := by
  classical
  let E : ∀ i, d i → d i → A := fun i a b => Φ.symm (Pi.single i (Matrix.single a b 1))
  haveI := IsSimpleModule.nontrivial A M
  obtain ⟨m, hm⟩ := exists_ne (0 : M)
  have hΦ : (1 : ∀ j, Matrix (d j) (d j) K) = ∑ i, ∑ a, Pi.single i (Matrix.single a a 1) := by
    funext j
    ext r s
    simp only [Finset.sum_apply, Matrix.sum_apply, Pi.one_apply, Matrix.one_apply]
    rw [Finset.sum_eq_single j]
    · simp only [Pi.single_eq_same, Matrix.single, Matrix.of_apply]
      by_cases h : r = s
      · subst h; simp
      · rw [if_neg h]
        refine (Finset.sum_eq_zero fun a _ => if_neg ?_).symm
        rintro ⟨rfl, rfl⟩; exact h rfl
    · intro b _ hb
      refine Finset.sum_eq_zero fun c _ => ?_
      rw [Pi.single_eq_of_ne (Ne.symm hb)]
      rfl
    · simp
  have hsum : (1 : A) = ∑ i, ∑ a, E i a a := by
    apply Φ.injective
    rw [map_one, map_sum]
    simp_rw [map_sum, E, AlgEquiv.apply_symm_apply]
    exact hΦ
  obtain ⟨i, a, hia⟩ : ∃ i a, E i a a • m ≠ 0 := by
    by_contra hcon
    push_neg at hcon
    apply hm
    rw [← one_smul A m, hsum, Finset.sum_smul]
    exact Finset.sum_eq_zero fun i _ => by
      rw [Finset.sum_smul]; exact Finset.sum_eq_zero fun a _ => hcon i a
  let f : Col Φ i →ₗ[A] M :=
    { toFun := fun v => Φ.symm (Pi.single i (colMat (v : d i → K) a)) • m
      map_add' := fun v w => by
        rw [← add_smul, ← map_add, ← Pi.single_add]
        congr 3
        ext r s
        simp only [colMat, Matrix.vecMulVec_apply, Matrix.add_apply]
        change (v r + w r) * _ = _
        ring
      map_smul' := fun h v => by
        simp only [RingHom.id_apply]
        rw [smul_smul]
        congr 1
        apply Φ.injective
        rw [map_mul, AlgEquiv.apply_symm_apply, AlgEquiv.apply_symm_apply, pi_single_mul,
          smul_col]
        congr 1
        simp [colMat, Matrix.mul_vecMulVec] }
  have hf_apply : ∀ v, f v = Φ.symm (Pi.single i (colMat (v : d i → K) a)) • m := fun _ => rfl
  have hinj : Function.Injective f := by
    rw [injective_iff_map_eq_zero]
    intro v hv
    funext k
    by_contra hk
    apply hia
    have hX : Φ.symm (Pi.single i (Matrix.single a k ((v : d i → K) k)⁻¹)) *
        Φ.symm (Pi.single i (colMat (v : d i → K) a)) = E i a a := by
      rw [Phi_symm_mul_apply, ← Pi.single_mul, single_mul_colMat, inv_mul_cancel₀ hk]
    rw [← hX, mul_smul, ← hf_apply, hv, smul_zero]
  have hsurj : Function.Surjective f := by
    have hne : LinearMap.range f ≠ ⊥ := by
      intro h
      apply hia
      have : f (Pi.single a (1 : K) : d i → K) ∈ LinearMap.range f := LinearMap.mem_range_self _ _
      rw [h, Submodule.mem_bot, hf_apply, colMat_single] at this
      exact this
    exact LinearMap.range_eq_top.mp ((IsSimpleOrder.eq_bot_or_eq_top _).resolve_left hne)
  exact ⟨i, ⟨(LinearEquiv.ofBijective f ⟨hinj, hsurj⟩).symm⟩⟩

end QOU.SchurWeyl.MatrixBlockModules

namespace QOU.SchurWeyl.HeckeSimpleModules

open QOU.Mathlib _root_.PermInversion YoungDiagram MatrixBlockModules Matrix
open TableauCells SeminormalRep

/-- Every cell of a Young diagram lies below a removable corner. -/
theorem exists_corner_ge (P : YoungDiagram) {v : ℕ × ℕ} (hv : v ∈ P) :
    ∃ w, IsCornerCell P w ∧ v ≤ w := by
  classical
  obtain ⟨w, hwS, hmax⟩ := (P.cells.filter (v ≤ ·)).exists_max_image (fun w => w.1 + w.2)
    ⟨v, Finset.mem_filter.mpr ⟨hv, le_rfl⟩⟩
  obtain ⟨hwP, hvw⟩ := Finset.mem_filter.mp hwS
  refine ⟨w, ⟨hwP, fun h => ?_, fun h => ?_⟩, hvw⟩
  · have := hmax _ (Finset.mem_filter.mpr ⟨h, hvw.trans (Prod.mk_le_mk.mpr ⟨by omega, le_rfl⟩)⟩)
    simp at this
  · have := hmax _ (Finset.mem_filter.mpr ⟨h, hvw.trans (Prod.mk_le_mk.mpr ⟨le_rfl, by omega⟩)⟩)
    simp at this

/-- **Every Young diagram has a standard tableau**, by inserting the entries corner by corner. -/
theorem nonempty_syt (μ : YoungDiagram) : Nonempty (StandardYoungTableau μ) := by
  induction h : μ.cells.card generalizing μ with
  | zero =>
    have hc : μ.cells = ∅ := Finset.card_eq_zero.mp h
    refine ⟨⟨SemistandardYoungTableau.highestWeight μ, ?_⟩⟩
    rw [h, hc]
    simp
  | succ k ih =>
    obtain ⟨v, hv⟩ : ∃ v, v ∈ μ.cells := Finset.card_pos.mp (by omega)
    obtain ⟨w, hw, -⟩ := exists_corner_ge μ ((mem_cells _).mp hv)
    obtain ⟨S⟩ := ih (eraseCorner μ w hw) (by have := card_eraseCorner μ w hw; omega)
    exact ⟨insertMax w hw S⟩

variable {K : Type*} [Field K] [CharZero K] (q : K) (hq0 : q ≠ 0)
  (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ)

/-- The seminormal module `S^λ`: the columns of the `λ`-block, with `H_{n+1}(q)` acting through
the seminormal representation (`smul_seminormalModule`). -/
abbrev SeminormalModule (lam : Partition (n + 1)) : Type _ :=
  Col (heckeWedderburn q hq0 hq2 n) lam

open scoped Classical in
/-- `x ∈ H_{n+1}(q)` acts on `S^λ` by the seminormal matrix of `x`. -/
theorem smul_seminormalModule (lam : Partition (n + 1)) (x : Hecke K q q⁻¹ n)
    (v : SeminormalModule q hq0 hq2 n lam) :
    x • v = ((seminormalRep q hq0 hq2 n (partitionShape_card_succ lam) x *ᵥ
      (v : StandardYoungTableau (partitionShape lam) → K) : _ → K) :
        SeminormalModule q hq0 hq2 n lam) := by
  rw [smul_col]
  rfl

open scoped Classical in
/-- **Halverson–Ram, Theorem 2.4 (r = 1), part 1.** Each seminormal module `S^λ` is simple.
Cited result: 9511222v1#theorem:2.4 (case r = 1; every r: ArikiKoike.halverson_ram_theorem_2_4) -/
theorem isSimpleModule_seminormal (lam : Partition (n + 1)) :
    IsSimpleModule (Hecke K q q⁻¹ n) (SeminormalModule q hq0 hq2 n lam) :=
  haveI := nonempty_syt (partitionShape lam)
  isSimpleModule_col _ lam

open scoped Classical in
/-- **Halverson–Ram, Theorem 2.4 (r = 1), part 2.** `S^λ ≇ S^μ` for `λ ≠ μ`.
Cited result: 9511222v1#theorem:2.4 (case r = 1; every r: ArikiKoike.halverson_ram_theorem_2_4) -/
theorem seminormal_not_iso {lam mu : Partition (n + 1)} (h : lam ≠ mu) :
    IsEmpty (SeminormalModule q hq0 hq2 n lam ≃ₗ[Hecke K q q⁻¹ n]
      SeminormalModule q hq0 hq2 n mu) :=
  haveI := nonempty_syt (partitionShape lam)
  col_not_iso _ h

open scoped Classical in
/-- **Halverson–Ram, Theorem 2.4 (r = 1), part 3.** For `q` not a root of unity, every simple
`H_{n+1}(q)`-module is isomorphic to a seminormal module `S^λ`, `λ ⊢ n+1`.
Cited result: 9511222v1#theorem:2.4 (case r = 1; every r: ArikiKoike.halverson_ram_theorem_2_4) -/
theorem halverson_ram_theorem_2_4_r1 (M : Type*) [AddCommGroup M] [Module (Hecke K q q⁻¹ n) M]
    [IsSimpleModule (Hecke K q q⁻¹ n) M] :
    ∃ lam : Partition (n + 1), Nonempty (M ≃ₗ[Hecke K q q⁻¹ n] SeminormalModule q hq0 hq2 n lam) :=
  exists_iso_col _ M

end QOU.SchurWeyl.HeckeSimpleModules
