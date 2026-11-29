import QOU.BringsSurface.BringDiscreteSunset

/-!
# Effective resistance and the sunset operator on the Bring map graph

This file continues `QOU.BringsSurface.BringDiscreteSunset`. That file proves the typed
spectral decomposition of the vertex graph `Γ` of the Bring map `{5,4}` (`projectors_sum`,
`laplacian_on_types`) and the Green function `G = Σ_{k ≠ triv} P_k / λ_k` with
`Δ G = I − J/30` (`green_function`). It also gives the *total* sunset `Σ_{x,y} G(x,y)³`
(`discrete_sunset`). Everything here is an integer, checked by `decide +kernel`. No empirical
value enters.

## Results

* **Foster's theorem on `Γ`** (`foster_each_edge`, `foster_edge`, `foster_sum`). The effective
  resistance `R(x,y) = G(x,x) + G(y,y) − 2 G(x,y)` equals `29/60` across every edge. Summed over
  the 60 edges it is `29 = |V| − 1`. This is the trace of the projector `d Δ⁺ d*` onto exact
  1-cochains, whose rank is `|V| − 1`. The map is edge-transitive, so every diagonal entry is
  the same. Here the value is checked directly, edge by edge.
* **Kirchhoff index** (`kirchhoff_index`). `Σ_{x<y} R(x,y) = 3761/14`.
* **The sunset operator** (`sunset_on_types`). The Hadamard cube `Σ := G ∘ G ∘ G` (entrywise
  cube) is a scalar on each of the seven types: `Σ P_k = μ_k P_k`. The values are listed in
  `muS`, scaled by `50400³`.
* **The splitting is the reflection parity, not the loop order** (`sunset_splits_two`,
  `bubble_splits_two`). The Laplacian is `2` on both `[3,2]⁺` and `[3,1,1]⁻` (the eigenvalue
  `2¹¹ = 5 ⊕ 6`). The sunset separates them. The one-loop bubble `G ∘ G` separates them too.
  The two types differ in the parity of the reflection `c` (`par`). Hadamard powers of `G` are
  `S₅ × C₂`-invariant kernels, and such kernels span the 7-dimensional commutant, while
  polynomials in `Δ` span only 6 dimensions. So any Hadamard power can, and these two do,
  separate the two types.

## Status

Foster's theorem and the Kirchhoff index are cited results (Foster 1949; Klein–Randić 1993),
re-proved here for this graph by finite computation. The sunset-operator eigenvalues are
new exact computations. They are statements about one finite graph only. No physical reading
is asserted. In particular, the graph `Γ` has first Betti number 31, so it is not a
reduction graph of Bring's curve, and no Arakelov statement follows from these values.
-/

namespace QOU.Brings.FosterSunset

open QOU.Brings.DiscreteSunset

/-! ## Effective resistance -/

/-- `50400 · R(i,j)`, with `R(i,j) = G(i,i) + G(j,j) − 2 G(i,j)` and `gInt = 50400 G`. -/
def resInt (i j : ℕ) : ℤ := entry gInt i i + entry gInt j j - 2 * entry gInt i j

/-- Every edge has `50400 · R = 24360`, i.e. `R = 29/60`. -/
theorem foster_each_edge : ∀ i : Fin 30, ∀ k : Fin 4, resInt i (nbr i k) = 24360 := by
  decide +kernel

/-- **Foster on every edge.** The effective resistance across each edge of `Γ` is `29/60`. -/
theorem foster_edge (i : Fin 30) (k : Fin 4) : (resInt i (nbr i k) : ℚ) / 50400 = 29 / 60 := by
  rw [foster_each_edge i k]; norm_num

/-- `Σ` over the 120 darts of `50400 · R`. Each edge appears twice. -/
def fosterDartSumInt : ℤ :=
  (idx.map fun i => ((List.range 4).map fun k => resInt i (nbr i k)).sum).sum

theorem fosterDartSumInt_eq : fosterDartSumInt = 2923200 := by decide +kernel

/-- **Foster's theorem.** Summed over the 60 edges, the effective resistance is `29 = |V| − 1`. -/
theorem foster_sum : (fosterDartSumInt : ℚ) / (2 * 50400) = 29 := by
  rw [fosterDartSumInt_eq]; norm_num

/-- `Σ_{x,y} 50400 · R(x,y)` over ordered pairs. -/
def kirchhoffInt : ℤ := (idx.map fun i => (idx.map fun j => resInt i j).sum).sum

theorem kirchhoffInt_eq : kirchhoffInt = 27079200 := by decide +kernel

/-- **Kirchhoff index.** `Σ_{x<y} R(x,y) = 3761/14`. -/
theorem kirchhoff_index : (kirchhoffInt : ℚ) / (2 * 50400) = 3761 / 14 := by
  rw [kirchhoffInt_eq]; norm_num

/-! ## The sunset operator `G ∘ G ∘ G` and the bubble `G ∘ G` -/

/-- `50400³ · (G ∘ G ∘ G)`, the entrywise cube. -/
def sunsetOpInt : List (List ℤ) := gInt.map (·.map (· ^ 3))

/-- `50400² · (G ∘ G)`, the entrywise square. -/
def bubbleOpInt : List (List ℤ) := gInt.map (·.map (· ^ 2))

/-- `50400³ · μ_k`, the sunset eigenvalue on each type, in the order of `qOf`:
`triv⁺, std⁺, [2,1,1,1]⁻, [3,2]⁺, [2,2,1]⁺, [2,2,1]⁻, [3,1,1]⁻`. -/
def muS : Fin 7 → ℤ :=
  ![3455408060160, 3374767851840, 3340820397600, 3462567393600, 3356263915200,
    3394011412800, 3460273581600]

/-- `50400² · β_k`, the bubble eigenvalue on each type, in the order of `qOf`. -/
def muB : Fin 7 → ℤ :=
  ![291527520, 222290640, 198273600, 235803600, 211033200, 232444800, 236577600]

theorem sunset_0 : mulM sunsetOpInt qTriv = smulM (muS 0) qTriv := by decide +kernel

theorem sunset_1 : mulM sunsetOpInt qStd = smulM (muS 1) qStd := by decide +kernel

theorem sunset_2 : mulM sunsetOpInt qS2111 = smulM (muS 2) qS2111 := by decide +kernel

theorem sunset_3 : mulM sunsetOpInt qS32 = smulM (muS 3) qS32 := by decide +kernel

theorem sunset_4 : mulM sunsetOpInt qS221p = smulM (muS 4) qS221p := by decide +kernel

theorem sunset_5 : mulM sunsetOpInt qS221m = smulM (muS 5) qS221m := by decide +kernel

theorem sunset_6 : mulM sunsetOpInt qS311 = smulM (muS 6) qS311 := by decide +kernel

/-- **The sunset operator is a scalar on each type.** With `projectors_sum`, this is its full
spectral decomposition: `120 · Σ = Σ_k μ_k · (120 P_k)`. -/
theorem sunset_on_types : ∀ k : Fin 7, mulM sunsetOpInt (qOf k) = smulM (muS k) (qOf k) := by
  intro k; fin_cases k
  exacts [sunset_0, sunset_1, sunset_2, sunset_3, sunset_4, sunset_5, sunset_6]

theorem bubble_0 : mulM bubbleOpInt qTriv = smulM (muB 0) qTriv := by decide +kernel

theorem bubble_1 : mulM bubbleOpInt qStd = smulM (muB 1) qStd := by decide +kernel

theorem bubble_2 : mulM bubbleOpInt qS2111 = smulM (muB 2) qS2111 := by decide +kernel

theorem bubble_3 : mulM bubbleOpInt qS32 = smulM (muB 3) qS32 := by decide +kernel

theorem bubble_4 : mulM bubbleOpInt qS221p = smulM (muB 4) qS221p := by decide +kernel

theorem bubble_5 : mulM bubbleOpInt qS221m = smulM (muB 5) qS221m := by decide +kernel

theorem bubble_6 : mulM bubbleOpInt qS311 = smulM (muB 6) qS311 := by decide +kernel

/-- **The bubble operator is a scalar on each type.** -/
theorem bubble_on_types : ∀ k : Fin 7, mulM bubbleOpInt (qOf k) = smulM (muB k) (qOf k) := by
  intro k; fin_cases k
  exacts [bubble_0, bubble_1, bubble_2, bubble_3, bubble_4, bubble_5, bubble_6]

/-- **The sunset splits the Laplace eigenvalue `2`.** `Δ = 2` on both `[3,2]⁺` (type 3) and
`[3,1,1]⁻` (type 6), which have opposite reflection parity, and the sunset eigenvalues there
differ. -/
theorem sunset_splits_two : lam 3 = lam 6 ∧ par 3 ≠ par 6 ∧ muS 3 ≠ muS 6 := by decide

/-- **So does the bubble.** The splitting is not specific to the two-loop sunset. -/
theorem bubble_splits_two : lam 3 = lam 6 ∧ muB 3 ≠ muB 6 := by decide

/-- On every other pair of types the Laplace eigenvalues already differ, so `Δ` alone separates
them; the eigenvalue `2` is the only coincidence. -/
theorem lam_coincidence_only_two :
    ∀ a b : Fin 7, a ≠ b → lam a = lam b → ({a, b} : Finset (Fin 7)) = {3, 6} := by
  decide

end QOU.Brings.FosterSunset
