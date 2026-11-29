import QOU.BringsSurface.BringFosterSunsetOperator
import MathlibExt.Electrical.StarMesh

/-!
# Bring's graph as an electrical network: Foster's 29/60 from the general theorems

`QOU.Brings.FosterSunset` computes the effective resistance of the vertex graph `Γ` of the Bring
map `{5,4}` (30 vertices, degree 4) entry by entry, from the integer Green function `gInt`
(`green_function`: `Δ G = I − J/30`). This file puts `Γ` into the graph-agnostic framework of
`MathlibExt.Electrical` (unit conductance on each edge) and derives:

* `bringNet_liouville`: harmonic functions on `Γ` are constant (from the Green function, via
  `Network.liouville_of_green`; no path argument).
* `bring_effRes_edge`: the general effective resistance `Network.effRes` equals `29/60` across
  every edge, i.e. it is the same quantity as `resInt / 50400` in `BringFosterSunsetOperator`.
* `bring_foster`: the general Foster theorem gives `Σ_{x,y} c(x,y) R(x,y) = 58`, i.e.
  `Σ_e R_e = 29 = |V| − 1`, which is `foster_sum`.

The integer identities (`cZ_symm`, `gZ_symm`, `lap_gZ`, `edge_res`) are checked by
`decide +kernel`. No empirical value enters.
-/

namespace QOU.Brings.Electrical

open QOU.Brings.DiscreteSunset QOU.Brings.FosterSunset Finset

/-- Multiplicity of the edge `i — j` of `Γ` (no self-loops). -/
def cZ (i j : Fin 30) : ℤ :=
  if i = j then 0 else (((List.range 4).filter fun k => nbr i k = j).length : ℤ)

/-- `50400 · G(w, z)`. -/
def gZ (w z : Fin 30) : ℤ := entry gInt w z

theorem cZ_symm : ∀ i j : Fin 30, cZ i j = cZ j i := by decide +kernel

theorem gZ_symm : ∀ i j : Fin 30, gZ i j = gZ j i := by decide +kernel

theorem lap_gZ : ∀ w z : Fin 30,
    ∑ y : Fin 30, cZ w y * (gZ w z - gZ y z) = (if w = z then 50400 else 0) - 1680 := by
  decide +kernel

theorem cZ_nonneg (i j : Fin 30) : 0 ≤ cZ i j := by
  unfold cZ; split_ifs <;> positivity

/-- On every edge, `50400 · R = 24360`. -/
theorem edge_res : ∀ i j : Fin 30, cZ i j ≠ 0 → gZ i i + gZ j j - 2 * gZ i j = 24360 := by
  decide +kernel

open MathlibExt.Electrical

/-- Bring's graph `Γ` as a network over `ℚ`, unit conductance per edge. -/
def bringNet : Network (Fin 30) ℚ where
  c i j := cZ i j
  symm i j := by rw [cZ_symm]
  nonneg i j := by exact_mod_cast cZ_nonneg i j

/-- The Green columns `g_z = G(·, z)`. -/
def g (z : Fin 30) (w : Fin 30) : ℚ := (gZ w z : ℚ) / 50400

theorem lap_g (z : Fin 30) :
    bringNet.lap (g z) = fun w => (if w = z then 1 else 0) - 1 / (Fintype.card (Fin 30) : ℚ) := by
  funext w
  have h := congrArg (fun t : ℤ => (t : ℚ) / 50400) (lap_gZ w z)
  simp only [Network.lap, bringNet, g, Fintype.card_fin] at h ⊢
  push_cast at h
  have : ∑ y : Fin 30, (cZ w y : ℚ) * ((gZ w z : ℚ) / 50400 - (gZ y z : ℚ) / 50400)
      = (∑ y : Fin 30, (cZ w y : ℚ) * ((gZ w z : ℚ) - (gZ y z : ℚ))) / 50400 := by
    rw [sum_div]; congr 1; funext y; ring
  rw [this, h]
  split_ifs <;> norm_num [Fintype.card_fin]

theorem bringNet_liouville : bringNet.Liouville :=
  bringNet.liouville_of_green fun z => ⟨g z, lap_g z⟩

/-- **Foster's theorem on Bring's graph, from the general theorem.** -/
theorem bring_foster : ∑ x, ∑ y, bringNet.c x y * bringNet.effRes x y = 58 := by
  rw [bringNet.foster bringNet_liouville]; norm_num

/-- **The general effective resistance is `29/60` on every edge.** -/
theorem bring_effRes_edge (i j : Fin 30) (h : bringNet.c i j ≠ 0) :
    bringNet.effRes i j = 29 / 60 := by
  have hc : cZ i j ≠ 0 := by intro h0; apply h; simp [bringNet, h0]
  have hφ : bringNet.lap (g i - g j) = unitSrc i j := by
    rw [bringNet.lap_sub, lap_g, lap_g]; funext w; simp [unitSrc]
  rw [bringNet.effRes_eq bringNet_liouville hφ]
  have he := edge_res i j hc
  have hs := gZ_symm i j
  simp only [Pi.sub_apply, g]
  have : ((gZ i i : ℚ) + gZ j j - 2 * gZ i j) = 24360 := by exact_mod_cast he
  rw [show (gZ j i : ℚ) = gZ i j by exact_mod_cast hs.symm]
  linarith

end QOU.Brings.Electrical
