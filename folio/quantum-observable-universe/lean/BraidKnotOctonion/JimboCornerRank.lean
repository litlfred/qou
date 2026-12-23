import BraidKnotOctonion.JimboEndBridge
import HeckeTemperleyLieb.RTL.JimboCorner
import MathlibExt.KZHolonomy.InnerSortedOrbit

/-!
# The block symmetriser has rank at least the number of colourings sorted in every block

`m + 1` blocks of `k + 1` sites, colourings in `Fin 2`. A colouring is sorted in every block when no
in-block generator sees the descent `1, 0` (`Sorted (inBlockGens _ k)`). Through `finProdFinEquiv`
a sorted colouring is monotone on each block, and a colouring sorted in every block is the only
one in its orbit under the in-block permutations (`KZHolonomy.General.comp_innerPerm_eq_of_monotone`).
So **`card_sorted_le_finrank_symm`**: the symmetriser of the in-block permutations has rank at
least the number of sorted colourings (`MathlibExt.PermSymm.card_le_finrank_range_symm`).

**`finrank_range_mul_mul`**: multiplying a linear map by units on both sides keeps its rank.
-/

set_option autoImplicit false

namespace LinearMap

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- **Units on both sides keep the rank.** -/
theorem finrank_range_mul_mul {a b : Module.End R M} (ha : IsUnit a) (hb : IsUnit b)
    (f : Module.End R M) :
    Module.finrank R (range (a * f * b)) = Module.finrank R (range f) := by
  have hb' : range b = ⊤ := range_eq_top.mpr ((Module.End.isUnit_iff b).mp hb).2
  have h1 : range (f * b) = range f := range_comp_of_range_eq_top f hb'
  rw [mul_assoc, Module.End.mul_eq_comp a, range_comp, h1]
  exact LinearEquiv.finrank_map_eq (LinearEquiv.ofBijective a ((Module.End.isUnit_iff a).mp ha)) _

end LinearMap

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

/-- **The block symmetriser has rank at least the number of sorted colourings.** -/
theorem card_sorted_le_finrank_symm (R : Type*) [CommRing R] [IsDomain R] [CharZero R] :
    letI := siteAction (d := 2) (blockSite m k)
    Fintype.card {c : Fin ((m + 1) * (k + 1)) → Fin 2 //
        Sorted (inBlockGens ((m + 1) * k + m) k) c} ≤
      Module.finrank R (LinearMap.range (MathlibExt.PermSymm.symm (R := R)
        (G := Fin (m + 1) → Equiv.Perm (Fin (k + 1))) (X := Fin ((m + 1) * (k + 1)) → Fin 2))) := by
  letI := siteAction (d := 2) (blockSite m k)
  rw [Fintype.card_subtype]
  exact MathlibExt.PermSymm.card_le_finrank_range_symm _ sorted_orbit

end QOU.Mass.KohnoAssemblyGL
