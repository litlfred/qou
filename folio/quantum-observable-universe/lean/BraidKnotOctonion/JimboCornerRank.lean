import BraidKnotOctonion.BlockSites
import BraidKnotOctonion.JimboOperators
import HeckeTemperleyLieb.RTL.JimboCorner
import MathlibExt.KZHolonomy.InnerSortedOrbit
import MathlibExt.KZHolonomy.InnerSymAbsorb

/-!
# The block symmetriser has rank at least the number of colourings sorted in every block

`m + 1` blocks of `k + 1` sites, colourings in `Fin 2`. A colouring is sorted in every block when no
in-block generator sees the descent `1, 0` (`Sorted (inBlockGens _ k)`). Through `finProdFinEquiv`
a sorted colouring is monotone on each block, and a colouring sorted in every block is the only
one in its orbit under the in-block permutations (`KZHolonomy.General.comp_innerPerm_eq_of_monotone`).
So **`exists_sorted_family`**: the symmetrised sorted colourings are linearly independent vectors
in the range of the symmetriser of the in-block permutations
(`MathlibExt.PermSymm.linearIndependent_symm_single_of_card`), over any commutative ring in which
`(k+1)!` is a non-zero-divisor. That condition is also necessary: the colouring that is `0`
everywhere is sorted and fixed by all `((k+1)!)^{m+1}` in-block permutations, so if
`a · (k+1)! = 0` with `a ≠ 0` then `a` kills its symmetrisation.

**`conj_innerSymNorm_eq_pBlocks`**: let `e` be the normalised block symmetriser and `U` an
invertible operator. If every in-block generator `Ř_g` acts on `U e U⁻¹` as `q`, on both sides,
then `U e U⁻¹` is the product of the Jones–Wenzl projectors of the blocks. The cups `q − Ř_g`
kill it, and `U` carries the symmetrised sorted colourings to independent vectors in its range,
so `eq_pBlocks` applies.
-/

set_option autoImplicit false

namespace QOU.Mass.KohnoAssemblyGL

open HeckeTemperleyLieb.Sl3JimboTower HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower

variable {m k : ℕ}

private theorem le_of_not_desc {u v : Fin 2} (h : ¬(u = 1 ∧ v = 0)) : u ≤ v := by
  revert u v; decide

/-- A colouring sorted in every block is monotone on each block. -/
theorem monotone_of_sorted {c : ColorConfig ((m + 1) * k + m) 2}
    (hc : Sorted (inBlockGens ((m + 1) * k + m) k) c) (a : Fin (m + 1)) :
    Monotone fun i : Fin (k + 1) => c (finProdFinEquiv (a, i)) := by
  rw [Fin.monotone_iff_le_succ]
  intro i
  have hlt : (k + 1) * a.val + i.val < (m + 1) * k + m := by
    have := a.isLt; have := i.isLt
    nlinarith
  let g : Fin ((m + 1) * k + m) := ⟨(k + 1) * a.val + i.val, hlt⟩
  have hg : g ∈ inBlockGens ((m + 1) * k + m) k := by
    simp only [inBlockGens, Finset.mem_filter, Finset.mem_univ, true_and, g]
    rw [show (k + 1) * a.val + i.val + 1 = (i.val + 1) + (k + 1) * a.val by ring, Nat.add_mul_mod_self_left,
      Nat.mod_eq_of_lt (by omega)]
    omega
  have h1 : g.castSucc = finProdFinEquiv (a, i.castSucc) := by
    ext; simp [g, finProdFinEquiv_apply_val]; ring
  have h2 : g.succ = finProdFinEquiv (a, i.succ) := by
    ext; simp [g, finProdFinEquiv_apply_val]; ring
  have := hc g hg
  rw [h1, h2] at this
  exact le_of_not_desc this

/-- **Sorted colourings in one orbit of the in-block permutations are equal.** -/
theorem sorted_orbit :
    letI := siteAction (d := 2) (blockSite m k)
    ∀ x ∈ Finset.univ.filter fun c : Fin ((m + 1) * (k + 1)) → Fin 2 =>
        Sorted (inBlockGens ((m + 1) * k + m) k) c,
      ∀ y ∈ Finset.univ.filter fun c : Fin ((m + 1) * (k + 1)) → Fin 2 =>
        Sorted (inBlockGens ((m + 1) * k + m) k) c,
        ∀ g : Fin (m + 1) → Equiv.Perm (Fin (k + 1)), g • x = y → x = y := by
  letI := siteAction (d := 2) (blockSite m k)
  intro x hx y hy g hxy
  simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hx hy
  subst hxy
  have hy' : ∀ a, Monotone fun i => (x ∘ finProdFinEquiv) (KZHolonomy.General.innerPerm g⁻¹ (a, i)) := by
    intro a
    have hm := monotone_of_sorted hy a
    have e : (fun i => (g • x) (finProdFinEquiv (a, i))) =
        fun i => (x ∘ finProdFinEquiv) (KZHolonomy.General.innerPerm g⁻¹ (a, i)) := by
      funext i
      show x (blockSite m k g⁻¹ _) = _
      rw [blockSite_finProdFinEquiv]; rfl
    exact e ▸ hm
  have h := KZHolonomy.General.comp_innerPerm_eq_of_monotone (x := x ∘ finProdFinEquiv) g⁻¹
    (fun a => monotone_of_sorted hx a) hy'
  funext s
  obtain ⟨p, rfl⟩ := finProdFinEquiv.surjective s
  have := congrFun h p
  simp only [Function.comp_apply] at this
  show x (finProdFinEquiv p) = x (blockSite m k g⁻¹ (finProdFinEquiv p))
  rw [blockSite_finProdFinEquiv, this]

/-- **The block symmetriser has as many independent vectors in its range as there are sorted
colourings**: the symmetrised sorted colourings, wherever `(k+1)!` is a non-zero-divisor. -/
theorem exists_sorted_family (R : Type*) [CommRing R]
    (h : (((k + 1).factorial : ℕ) : R) ∈ nonZeroDivisors R) :
    letI := siteAction (d := 2) (blockSite m k)
    ∃ v : Fin (Finset.univ.filter fun c : Fin ((m + 1) * (k + 1)) → Fin 2 =>
        Sorted (inBlockGens ((m + 1) * k + m) k) c).card →
        ((Fin ((m + 1) * (k + 1)) → Fin 2) → R),
      (∀ i, v i ∈ LinearMap.range (MathlibExt.PermSymm.symm (R := R)
        (G := Fin (m + 1) → Equiv.Perm (Fin (k + 1))) (X := Fin ((m + 1) * (k + 1)) → Fin 2))) ∧
      LinearIndependent R v := by
  letI := siteAction (d := 2) (blockSite m k)
  set T := Finset.univ.filter fun c : Fin ((m + 1) * (k + 1)) → Fin 2 =>
    Sorted (inBlockGens ((m + 1) * k + m) k) c
  exact ⟨fun i => MathlibExt.PermSymm.symm (Pi.single (T.equivFin.symm i : _) 1),
    fun i => LinearMap.mem_range_self _ _,
    (MathlibExt.PermSymm.linearIndependent_symm_single_of_card T sorted_orbit (by
      rw [Fintype.card_fun, Fintype.card_perm, Fintype.card_fin, Fintype.card_fin, Nat.cast_pow]
      exact pow_mem h _)).comp _ T.equivFin.symm.injective⟩

open QOU.IwahoriHecke.TensorEmbedGL QOU.SchurWeyl.QuantumGLRing RTL.JW KZHolonomy.General
  KZHolonomy.Cabling

/-- **A conjugate of the block symmetriser on which the in-block generators act by `q` is the
block Jones–Wenzl projector**, over any commutative ring where `(k+1)!` and the
`q^j − q^{−j}`, `1 ≤ j ≤ k + 1`, are units. -/
theorem conj_innerSymNorm_eq_pBlocks {R : Type*} [CommRing R] {q qi w : R} (hqi : q * qi = 1)
    (hq : ∀ j ≤ k, IsUnit (q ^ (j + 1) - qi ^ (j + 1)))
    (hw : w * (((k + 1).factorial ^ (m + 1) : ℕ) : R) = 1)
    (U : (Module.End R (Tensor R 2 ((m + 1) * k + m + 1)))ˣ)
    {E : Module.End R (Tensor R 2 ((m + 1) * k + m + 1))}
    (hE : E = U * endOf R 2 ((m + 1) * k + m + 1)
      (innerSymNorm (blockPermRep R 2 m k) (algebraMap R _ w)) * ↑U⁻¹)
    (hl : ∀ (a : Fin (m + 1)) (i : Fin k) (g : Fin ((m + 1) * k + m)),
      g.val = (k + 1) * a + i → braidEnd (d := 2) q qi g * E = q • E)
    (hr : ∀ (a : Fin (m + 1)) (i : Fin k) (g : Fin ((m + 1) * k + m)),
      g.val = (k + 1) * a + i → E * braidEnd (d := 2) q qi g = q • E) :
    E = pBlocks (q + qi) (cupTL (n := (m + 1) * k + m) q qi) k (m + 1) := by
  set T := endOf R 2 ((m + 1) * k + m + 1)
  set ρ := blockPermRep R 2 m k
  have hEi : IsIdempotentElem E := hE ▸ ((isIdempotentElem_innerSymNorm ρ (by
    rw [← map_natCast (algebraMap R _), ← map_mul, hw, map_one])).map T).conj U
  have hcup : ∀ a, a < m + 1 → ∀ i, 1 ≤ i → i ≤ k →
      ∃ g : Fin ((m + 1) * k + m), a * (k + 1) + i = g.val + 1 ∧
        jEnd R q qi 2 g * E = q • E ∧ E * jEnd R q qi 2 g = q • E := by
    intro a ha i h1 h2
    have hlt : (k + 1) * a + (i - 1) < (m + 1) * k + m := by
      have : (k + 1) * (a + 1) ≤ (k + 1) * (m + 1) := Nat.mul_le_mul_left _ ha
      have e : (k + 1) * (m + 1) = (m + 1) * k + m + 1 := by ring
      rw [Nat.mul_succ] at this; omega
    refine ⟨⟨_, hlt⟩, by simp only; rw [Nat.mul_comm]; omega, ?_, ?_⟩
    · rw [← braidEnd_eq_jEnd]; exact hl ⟨a, ha⟩ ⟨i - 1, by omega⟩ _ rfl
    · rw [← braidEnd_eq_jEnd]; exact hr ⟨a, ha⟩ ⟨i - 1, by omega⟩ _ rfl
  have hKl : KillsLeft (cupTL (n := (m + 1) * k + m) q qi) k (m + 1) E := by
    intro a ha i h1 h2
    obtain ⟨g, hg, hjl, -⟩ := hcup a ha i h1 h2
    rw [hg, cupTL_succ, cup, sub_mul, hjl, smul_mul_assoc, one_mul, sub_self]
  have hKr : KillsRight (cupTL (n := (m + 1) * k + m) q qi) k (m + 1) E := by
    intro a ha i h1 h2
    obtain ⟨g, hg, -, hjr⟩ := hcup a ha i h1 h2
    rw [hg, cupTL_succ, cup, mul_sub, hjr, mul_smul_comm, mul_one, sub_self]
  -- independent vectors in the range: the symmetrised sorted colourings, moved by `U`
  have hw0 : IsUnit w := IsUnit.of_mul_eq_one (a := _) _ hw
  have hf : IsUnit (((k + 1).factorial : ℕ) : R) := by
    refine isUnit_of_dvd_unit ?_ (IsUnit.of_mul_eq_one (a := _) w (by rw [mul_comm]; exact hw))
    rw [Nat.cast_pow]; exact dvd_pow_self _ (Nat.succ_ne_zero m)
  set A : Module.End R (Tensor R 2 ((m + 1) * k + m + 1)) := U * T (algebraMap R _ w)
  have hEeq : E = A * T (innerSym ρ) * ↑U⁻¹ := by
    rw [hE, innerSymNorm, map_mul]; simp only [A, mul_assoc]
  have hA : Function.Injective A := ((Module.End.isUnit_iff A).mp
    (U.isUnit.mul ((hw0.map (algebraMap R _)).map T))).1
  obtain ⟨v, hv, hli⟩ := exists_sorted_family (m := m) (k := k) R hf.mem_nonZeroDivisors
  rw [← endOf_innerSym_pairRep] at hv
  have hv' : ∀ i, A (v i) ∈ LinearMap.range E := by
    intro i
    obtain ⟨y, hy⟩ := hv i
    refine ⟨(U : Module.End R (Tensor R 2 ((m + 1) * k + m + 1))) y, ?_⟩
    have hUy : (↑U⁻¹ : Module.End R (Tensor R 2 ((m + 1) * k + m + 1)))
        ((U : Module.End R (Tensor R 2 ((m + 1) * k + m + 1))) y) = y :=
      LinearMap.congr_fun (Units.inv_mul U) y
    rw [hEeq, Module.End.mul_apply, hUy, Module.End.mul_apply]
    exact congrArg A hy
  exact eq_pBlocks hqi (by ring) hq hEi hKl hKr _ hv' (hli.map' A (LinearMap.ker_eq_bot.mpr hA))
    (le_of_eq (Fintype.card_subtype _))

end QOU.Mass.KohnoAssemblyGL
