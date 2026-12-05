import BraidKnotOctonion.JimboImageTower

/-!
# The highest-weight character of the Jimbo image tower

On `V^{⊗N}` with `V = K²`, the vector `e₀ ⊗ ⋯ ⊗ e₀` is an eigenvector of every Jimbo
braiding: `Ř (e₀ ⊗ e₀) = q · e₀ ⊗ e₀`. So every matrix in the Jimbo image has the all-zero
column `v₀` as an eigenvector, and reading the `(v₀, v₀)` entry is multiplicative there.

* `hwSub` — the subalgebra of matrices with `X k v₀ = 0` for `k ≠ v₀`, over any commutative ring;
  `hwHom` — its `(v₀, v₀)` entry, an algebra map.
* `strandBraid_col` — the `v₀` column of a Jimbo braiding is `q · e_{v₀}`.
* `jimbo_mem_hwSub` — the Jimbo image lies in `hwSub`.
* `hwA` — the entry glued over the colimit: an algebra map `A → K` on the Jimbo image tower,
  with `hwA (gA n) = q`. It is the trivial (`σ ↦ q`) character of the tower: the
  one-row Young diagram, the highest-weight line of `V^{⊗N}`.

Base ring: `hwSub`, `hwHom`, `strandBraid_col` over a commutative ring; the tower part over a
field (the tower itself is over a field upstream).

-- Ref: [jimbo1986] Jimbo, A q-analogue of U(gl(N+1)), Hecke algebra, and the Yang–Baxter
--      equation, Lett. Math. Phys. 11 (1986) 247–252.
-/

namespace QOU.SchurWeyl.JimboImageTower

open QOU.SchurWeyl JimboActionKernel AlgebraTowerColimit QOU.SchurWeyl.HeckeInclusion
open QOU.IwahoriHecke.TensorEmbed QOU.IwahoriHecke.RMatrix

section Matrices

variable {S : Type*} [CommRing S]

/-- The all-zero index `e₀ ⊗ ⋯ ⊗ e₀`. -/
def v0 (N : ℕ) : Fin N → Fin 2 := fun _ => 0

theorem col_mul (N : ℕ) (X Y : Matrix (Fin N → Fin 2) (Fin N → Fin 2) S)
    (hY : ∀ k, k ≠ v0 N → Y k (v0 N) = 0) (k : Fin N → Fin 2) :
    (X * Y) k (v0 N) = X k (v0 N) * Y (v0 N) (v0 N) := by
  rw [Matrix.mul_apply, Finset.sum_eq_single (v0 N)]
  · intro j _ hj; rw [hY j hj, mul_zero]
  · intro h; exact absurd (Finset.mem_univ _) h

variable (S) in
/-- Matrices with `e₀ ⊗ ⋯ ⊗ e₀` as an eigenvector. -/
def hwSub (N : ℕ) : Subalgebra S (Matrix (Fin N → Fin 2) (Fin N → Fin 2) S) where
  carrier := {X | ∀ k, k ≠ v0 N → X k (v0 N) = 0}
  mul_mem' {X Y} hX hY k hk := by
    rw [Set.mem_setOf_eq] at hX hY
    rw [col_mul N X Y hY, hX k hk, zero_mul]
  add_mem' {X Y} hX hY k hk := by
    rw [Set.mem_setOf_eq] at hX hY
    rw [Matrix.add_apply, hX k hk, hY k hk, add_zero]
  algebraMap_mem' r k hk := by
    rw [Algebra.algebraMap_eq_smul_one, Matrix.smul_apply, Matrix.one_apply_ne hk, smul_zero]

variable (S) in
/-- The `(v₀, v₀)` entry, multiplicative on `hwSub`. -/
def hwHom (N : ℕ) : hwSub S N →ₐ[S] S where
  toFun X := X.1 (v0 N) (v0 N)
  map_one' := by simp
  map_mul' X Y := by
    change (X.1 * Y.1) (v0 N) (v0 N) = _
    exact col_mul N _ _ Y.2 _
  map_zero' := rfl
  map_add' _ _ := rfl
  commutes' r := by
    change (algebraMap S (Matrix (Fin N → Fin 2) (Fin N → Fin 2) S) r) (v0 N) (v0 N) = r
    rw [Algebra.algebraMap_eq_smul_one, Matrix.smul_apply, Matrix.one_apply_eq, smul_eq_mul,
      mul_one]

theorem hwHom_apply (N : ℕ) (X : hwSub S N) : hwHom S N X = X.1 (v0 N) (v0 N) :=
  rfl

/-- **The `v₀` column of a Jimbo braiding** is `q · e_{v₀}`. -/
theorem strandBraid_col {m : ℕ} (q qi : S) (a : Fin m) (k : Fin (m + 1) → Fin 2) :
    strandBraid q qi a k (v0 (m + 1)) = if k = v0 (m + 1) then q else 0 := by
  simp only [strandBraid, braidAt, embedPair_apply, rCheck_apply, v0]
  by_cases hk : k = v0 (m + 1)
  · subst hk; simp [v0]
  · rw [if_neg hk]
    split_ifs with h1 h2 <;> try rfl
    · exfalso; apply hk; funext l
      by_cases hl1 : l = a.castSucc
      · subst hl1; exact (Prod.ext_iff.1 h2).1
      by_cases hl2 : l = a.succ
      · subst hl2; exact (Prod.ext_iff.1 h2).2
      exact h1 l hl1 hl2

theorem strandBraid_mem {m : ℕ} (q qi : S) (a : Fin m) :
    strandBraid q qi a ∈ hwSub S (m + 1) := fun k hk => by
  rw [strandBraid_col, if_neg hk]

theorem strandBraid_hw {m : ℕ} (q qi : S) (a : Fin m) :
    strandBraid q qi a (v0 (m + 1)) (v0 (m + 1)) = q := by
  rw [strandBraid_col, if_pos rfl]

/-- Entrywise ring maps commute with the Jimbo braiding. -/
theorem strandBraid_map {S' : Type*} [CommRing S'] (f : S →+* S') {m : ℕ} (q qi : S)
    (a : Fin m) :
    (strandBraid q qi a).map f = strandBraid (f q) (f qi) a := by
  ext k l
  simp only [Matrix.map_apply, strandBraid, braidAt, embedPair_apply, rCheck_apply]
  split_ifs <;> simp

end Matrices

section Tower

variable {K : Type*} [Field K] (q : K) (hq : q ≠ 0)

/-- **The Jimbo image lies in `hwSub`.** -/
theorem jimbo_mem_hwSub (n : ℕ) (y : Hecke K q q⁻¹ n) : jimbo q hq n y ∈ hwSub K (n + 1) := by
  let g : Fin n → hwSub K (n + 1) := fun i => ⟨strandBraid q q⁻¹ i, strandBraid_mem _ _ i⟩
  have hquad : ∀ i, g i * g i = (q - q⁻¹) • g i + (q * q⁻¹) • 1 := fun i => Subtype.ext (by
    have h := congrArg (jimbo q hq n) (Hecke.σ_quadratic K q q⁻¹ n i)
    simpa [g, map_add, map_smul, map_mul] using h)
  have hbraid : ∀ (i : Fin n) (hi : (i : ℕ) + 1 < n),
      g i * g ⟨(i : ℕ) + 1, hi⟩ * g i = g ⟨(i : ℕ) + 1, hi⟩ * g i * g ⟨(i : ℕ) + 1, hi⟩ :=
    fun i hi => Subtype.ext (by
      have h := congrArg (jimbo q hq n) (Hecke.σ_braid K q q⁻¹ n i hi)
      simpa [g, map_mul] using h)
  have hcomm : ∀ (i j : Fin n), (j : ℕ) + 2 ≤ (i : ℕ) → g i * g j = g j * g i :=
    fun i j h => Subtype.ext (by
      have h' := congrArg (jimbo q hq n) (Hecke.σ_commute K q q⁻¹ n i j h)
      simpa [g, map_mul] using h')
  have hext : (hwSub K (n + 1)).val.comp (Hecke.lift K q q⁻¹ n g hquad hbraid hcomm) =
      jimbo q hq n := Hecke.hom_ext K q q⁻¹ n (fun i => by simp [g])
  rw [← hext]
  exact (Hecke.lift K q q⁻¹ n g hquad hbraid hcomm y).2

theorem G_le_hwSub (n : ℕ) : G q hq n ≤ hwSub K (n + 1) := by
  rintro _ ⟨y, rfl⟩
  exact jimbo_mem_hwSub q hq n y

/-- The highest-weight entry on level `n`. -/
noncomputable def hwLevel (n : ℕ) : GT q hq n →ₐ[K] K :=
  (hwHom K (n + 1)).comp (Subalgebra.inclusion (G_le_hwSub q hq n))

theorem hwLevel_apply (n : ℕ) (x : GT q hq n) :
    hwLevel q hq n x = ι q hq n x (v0 (n + 1)) (v0 (n + 1)) := rfl

theorem hwLevel_step (n : ℕ) (x : GT q hq n) : hwLevel q hq (n + 1) (step q hq n x) =
    hwLevel q hq n x := by
  rw [hwLevel_apply, hwLevel_apply]
  change extLast (n + 1) (ι q hq n x) _ _ = _
  rw [extLast_apply, if_pos rfl, mul_one]
  rfl

theorem hwLevel_inclLE (i j : ℕ) (hij : i ≤ j) (x : GT q hq i) :
    hwLevel q hq j (inclLE (GT q hq) (step q hq) i j hij x) = hwLevel q hq i x := by
  induction j, hij using Nat.le_induction with
  | base => rw [inclLE_self]; rfl
  | succ n hn ih =>
      rw [inclLE_succ _ _ i n hn, AlgHom.comp_apply, hwLevel_step, ih]

/-- **The highest-weight character of the tower.** -/
noncomputable def hwA : A q hq →+* K :=
  DirectLimit.Ring.lift (GT q hq) (inclLE (GT q hq) (step q hq)) K
    (fun n => (hwLevel q hq n).toRingHom) (fun i j hij x => hwLevel_inclLE q hq i j hij x)

theorem hwA_ψ (n : ℕ) (y : Hecke K q q⁻¹ n) :
    hwA q hq (ψ q hq n y) = (jimbo q hq n y) (v0 (n + 1)) (v0 (n + 1)) :=
  DirectLimit.Ring.lift_of (G := GT q hq) (f := inclLE (GT q hq) (step q hq)) _ _ _ n
    (jr q hq n y)

theorem hwA_ψ_σ (n : ℕ) (i : Fin n) : hwA q hq (ψ q hq n (Hecke.σ K q q⁻¹ n i)) = q := by
  rw [hwA_ψ, jimbo_σ, strandBraid_hw]

theorem hwA_gA (n : ℕ) : hwA q hq (gA q hq n) = q := hwA_ψ_σ q hq (n + 1) _

theorem hwA_algebraMap (r : K) : hwA q hq (algebraMap K (A q hq) r) = r := by
  have h : algebraMap K (A q hq) r = ψ q hq 0 (algebraMap K _ r) := (AlgHom.commutes _ r).symm
  rw [h, hwA_ψ, AlgHom.commutes, Algebra.algebraMap_eq_smul_one, Matrix.smul_apply,
    Matrix.one_apply_eq, smul_eq_mul, mul_one]

end Tower

end QOU.SchurWeyl.JimboImageTower
