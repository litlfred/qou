import BraidKnotOctonion.JimboEndBridge
import HeckeTemperleyLieb.RTL.JimboCorner
import MathlibExt.KZHolonomy.InnerSortedOrbit

/-!
# The block symmetriser has rank at least the number of colourings sorted in every block

`m + 1` blocks of `k + 1` sites, colourings in `Fin 2`. A colouring is sorted in every block when no
in-block generator sees the descent `1, 0` (`Sorted (inBlockGens _ k)`). Through `finProdFinEquiv`
a sorted colouring is monotone on each block, and a colouring sorted in every block is the only
one in its orbit under the in-block permutations (`KZHolonomy.General.comp_innerPerm_eq_of_monotone`).
So **`exists_sorted_family`**: the symmetrised sorted colourings are linearly independent vectors
in the range of the symmetriser of the in-block permutations
(`MathlibExt.PermSymm.linearIndependent_symm_single`), over any domain of characteristic zero.
Characteristic zero is needed: a colouring is fixed by `(k+1)!` permutations of a constant block,
and that count must not vanish.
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
colourings**: the symmetrised sorted colourings, over any domain of characteristic zero. -/
theorem exists_sorted_family (R : Type*) [CommRing R] [IsDomain R] [CharZero R] :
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
    (MathlibExt.PermSymm.linearIndependent_symm_single T sorted_orbit).comp _
      T.equivFin.symm.injective⟩

end QOU.Mass.KohnoAssemblyGL
