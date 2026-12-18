import BraidKnotOctonion.QuantumSl2StateModelEnd
import BraidKnotOctonion.BraidGroup

/-!
# The braid group action of `Ř` on `V^{⊗(n+1)}`, over a commutative ring

`QuantumSl2StateModelEnd.rCheck_r3` gives the braid relation `Ř₁ Ř₂ Ř₁ = Ř₂ Ř₁ Ř₂` for the
`U_q(sl₂)` braiding on `V ⊗ V ⊗ V`, read in coefficients on the weight basis. Here it is turned
into a homomorphism from the braid group on `n+1` strands,

    rCheckRep : B_{n+1} → GL(V^{⊗(n+1)}),   σ_a ↦ Ř acting on factors a, a+1.

`V^{⊗(n+1)}` is modelled by its coordinate module `W = (Fin (n+1) → ι) → R` on the monomial
basis, `ι = Fin (m+1)`. An endomorphism of `V ⊗ V` acts on two sites `i ≠ j` of `W` through its
coefficients (`site`): the value at a state `a` is the sum, over the new values `x` of the two
sites, of the coefficient of `x` against `(a i, a j)`. Composition of site operators at the same
sites is composition of coefficients (`site_mul`, from `ent_mul`), operators on disjoint sites
commute (`site_commute`), and the coefficient form of the braid relation gives the braid
relation of the site operators (`site_braid`).

The construction is generic in a kernel `k : ι × ι → ι × ι → R`; the `U_q(sl₂)` instance takes
`k = ent Ř`.

## Base ring (§7c)

`[CommRing R]` with `s * si = 1`; the braid relation needs `IsUnit (s² − si²)` and
`IsUnit [2m]!`, as `rCheck_r3` does.

-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. X.6 (braid group representations from
-- an R-matrix); [turaev1988] Turaev, "The Yang–Baxter equation and invariants of links".
-/

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2
open QOU.MathlibExt.IwahoriHecke (altProd altProd_two altProd_three map_altProd)
open QOU.IwahoriHecke.TensorEmbed (coxA coxA_symm)
open QOU.IwahoriHecke.BraidGroup (BraidGroupN braidGen artinRels val_altProd)
open scoped TensorProduct

set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false

/-! ### Site operators from a kernel -/

section Sites

variable {R : Type*} [CommRing R] {ι : Type*} [Fintype ι] [DecidableEq ι] {n : ℕ}

/-- The state `a` with sites `i`, `j` reset to `x.1`, `x.2`. -/
def upd2 (i j : Fin n) (a : Fin n → ι) (x : ι × ι) : Fin n → ι :=
  Function.update (Function.update a i x.1) j x.2

/-- The kernel `k` acting at sites `i`, `j` of the coordinate module `(Fin n → ι) → R`. -/
def site (i j : Fin n) (k : ι × ι → ι × ι → R) : Module.End R ((Fin n → ι) → R) where
  toFun f a := ∑ x, k (a i, a j) x * f (upd2 i j a x)
  map_add' f g := by
    funext a
    simp only [Pi.add_apply, mul_add, Finset.sum_add_distrib]
  map_smul' c f := by
    funext a
    simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
    exact Finset.sum_congr rfl fun _ _ => by ring

theorem site_apply (i j : Fin n) (k : ι × ι → ι × ι → R) (f : (Fin n → ι) → R) (a : Fin n → ι) :
    site i j k f a = ∑ x, k (a i, a j) x * f (upd2 i j a x) := rfl

/-- Composition of kernels. -/
def kmul (k k' : ι × ι → ι × ι → R) : ι × ι → ι × ι → R := fun y z => ∑ x, k y x * k' x z

/-- The identity kernel. -/
def kone : ι × ι → ι × ι → R := fun y z => if y = z then 1 else 0

variable {i j : Fin n}

theorem upd2_left (hij : i ≠ j) (a : Fin n → ι) (x : ι × ι) : upd2 i j a x i = x.1 := by
  rw [upd2, Function.update_of_ne hij, Function.update_self]

theorem upd2_right (a : Fin n → ι) (x : ι × ι) : upd2 i j a x j = x.2 := by
  rw [upd2, Function.update_self]

theorem upd2_of_ne (a : Fin n → ι) (x : ι × ι) {l : Fin n} (hli : l ≠ i) (hlj : l ≠ j) :
    upd2 i j a x l = a l := by
  rw [upd2, Function.update_of_ne hlj, Function.update_of_ne hli]

theorem upd2_upd2 (hij : i ≠ j) (a : Fin n → ι) (x y : ι × ι) :
    upd2 i j (upd2 i j a x) y = upd2 i j a y := by
  funext l
  by_cases hlj : l = j
  · subst hlj; rw [upd2_right, upd2_right]
  · by_cases hli : l = i
    · subst hli; rw [upd2_left hij, upd2_left hij]
    · rw [upd2_of_ne _ _ hli hlj, upd2_of_ne _ _ hli hlj, upd2_of_ne _ _ hli hlj]

theorem upd2_self (hij : i ≠ j) (a : Fin n → ι) : upd2 i j a (a i, a j) = a := by
  funext l
  by_cases hlj : l = j
  · subst hlj; rw [upd2_right]
  · by_cases hli : l = i
    · subst hli; rw [upd2_left hij]
    · rw [upd2_of_ne _ _ hli hlj]

theorem site_mul (hij : i ≠ j) (k k' : ι × ι → ι × ι → R) :
    site i j k * site i j k' = site i j (kmul k k') := by
  refine LinearMap.ext fun f => funext fun a => ?_
  rw [Module.End.mul_apply, site_apply, site_apply]
  simp only [site_apply, upd2_left hij, upd2_right, upd2_upd2 hij, kmul, Finset.mul_sum,
    Finset.sum_mul]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring

theorem site_one (hij : i ≠ j) : site i j (kone : ι × ι → ι × ι → R) = 1 := by
  refine LinearMap.ext fun f => funext fun a => ?_
  rw [site_apply, Module.End.one_apply]
  simp only [kone, ite_mul, one_mul, zero_mul, Finset.sum_ite_eq, Finset.mem_univ, if_true,
    upd2_self hij]

/-! ### Far commutation -/

variable {k l : Fin n}

theorem upd2_comm (hki : k ≠ i) (hkj : k ≠ j) (hli : l ≠ i) (hlj : l ≠ j)
    (a : Fin n → ι) (x y : ι × ι) :
    upd2 k l (upd2 i j a x) y = upd2 i j (upd2 k l a y) x := by
  funext t
  simp only [upd2, Function.update_apply]
  by_cases htl : t = l
  · subst htl; simp [hli, hlj]
  · by_cases htk : t = k
    · subst htk; simp [hki, hkj, htl]
    · simp [htl, htk]

theorem site_commute (hki : k ≠ i) (hkj : k ≠ j) (hli : l ≠ i) (hlj : l ≠ j)
    (K K' : ι × ι → ι × ι → R) :
    site i j K * site k l K' = site k l K' * site i j K := by
  refine LinearMap.ext fun f => funext fun a => ?_
  rw [Module.End.mul_apply, Module.End.mul_apply]
  simp only [site_apply, upd2_of_ne _ _ hki hkj, upd2_of_ne _ _ hli hlj,
    upd2_of_ne _ _ hki.symm hli.symm, upd2_of_ne _ _ hkj.symm hlj.symm,
    upd2_comm hki hkj hli hlj, Finset.mul_sum]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring

/-! ### The braid relation -/

/-- The coefficient form of the braid relation `k₁ k₂ k₁ = k₂ k₁ k₂` on three sites. -/
def KBraid (K : ι × ι → ι × ι → R) : Prop :=
  ∀ a b c p q r : ι,
    ∑ x : ι × ι, ∑ y : ι, K (a, b) x * K (x.2, c) (y, r) * K (x.1, y) (p, q)
      = ∑ x : ι × ι, ∑ y : ι, K (b, c) x * K (a, x.1) (p, y) * K (y, x.2) (q, r)

/-- The state `a` with sites `i`, `j`, `l` reset to `p`, `q`, `r`. -/
def upd3 (i j l : Fin n) (a : Fin n → ι) (p q r : ι) : Fin n → ι :=
  Function.update (Function.update (Function.update a i p) j q) l r

theorem upd3_121 (hij : i ≠ j) (hil : i ≠ l) (hjl : j ≠ l) (a : Fin n → ι) (x y z : ι × ι) :
    upd2 i j (upd2 j l (upd2 i j a x) y) z = upd3 i j l a z.1 z.2 y.2 := by
  funext t
  simp only [upd2, upd3, Function.update_apply]
  by_cases htl : t = l
  · subst htl; simp [hil.symm, hjl.symm]
  · by_cases htj : t = j
    · subst htj; simp [hij.symm, htl]
    · by_cases hti : t = i
      · subst hti; simp [htl, htj]
      · simp [htl, htj, hti]

theorem upd3_212 (hij : i ≠ j) (hil : i ≠ l) (hjl : j ≠ l) (a : Fin n → ι) (x y z : ι × ι) :
    upd2 j l (upd2 i j (upd2 j l a x) y) z = upd3 i j l a y.1 z.1 z.2 := by
  funext t
  simp only [upd2, upd3, Function.update_apply]
  by_cases htl : t = l
  · subst htl; simp [hil.symm, hjl.symm]
  · by_cases htj : t = j
    · subst htj; simp [hij.symm, htl]
    · by_cases hti : t = i
      · subst hti; simp [htl, htj]
      · simp [htl, htj, hti]

/-- Reindexing of the left side `k₁ k₂ k₁` by the final values of the three sites. -/
theorem braid_sum_left (K : ι × ι → ι × ι → R) (g : ι → ι → ι → R) (a b c : ι) :
    ∑ x : ι × ι, ∑ y : ι × ι, ∑ z : ι × ι, K (a, b) x * (K (x.2, c) y * (K (x.1, y.1) z * g z.1 z.2 y.2))
      = ∑ p : ι, ∑ q : ι, ∑ r : ι,
          (∑ x : ι × ι, ∑ y : ι, K (a, b) x * K (x.2, c) (y, r) * K (x.1, y) (p, q)) * g p q r := by
  let e : (ι × ι) × (ι × ι) × (ι × ι) ≃ (ι × ι × ι) × ((ι × ι) × ι) :=
    { toFun := fun t => ((t.2.2.1, t.2.2.2, t.2.1.2), (t.1, t.2.1.1))
      invFun := fun u => (u.2.1, (u.2.2, u.1.2.2), (u.1.1, u.1.2.1))
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  calc _ = ∑ t : (ι × ι) × (ι × ι) × (ι × ι),
        K (a, b) t.1 * (K (t.1.2, c) t.2.1 * (K (t.1.1, t.2.1.1) t.2.2 * g t.2.2.1 t.2.2.2 t.2.1.2)) := by
        simp only [Fintype.sum_prod_type]
    _ = ∑ u : (ι × ι × ι) × ((ι × ι) × ι),
        K (a, b) u.2.1 * K (u.2.1.2, c) (u.2.2, u.1.2.2) * K (u.2.1.1, u.2.2) (u.1.1, u.1.2.1)
          * g u.1.1 u.1.2.1 u.1.2.2 :=
        Fintype.sum_equiv e _ _ fun _ => by simp only [e, Equiv.coe_fn_mk]; ring
    _ = _ := by simp only [Fintype.sum_prod_type, Finset.sum_mul]

/-- Reindexing of the right side `k₂ k₁ k₂` by the final values of the three sites. -/
theorem braid_sum_right (K : ι × ι → ι × ι → R) (g : ι → ι → ι → R) (a b c : ι) :
    ∑ x : ι × ι, ∑ y : ι × ι, ∑ z : ι × ι, K (b, c) x * (K (a, x.1) y * (K (y.2, x.2) z * g y.1 z.1 z.2))
      = ∑ p : ι, ∑ q : ι, ∑ r : ι,
          (∑ x : ι × ι, ∑ y : ι, K (b, c) x * K (a, x.1) (p, y) * K (y, x.2) (q, r)) * g p q r := by
  let e : (ι × ι) × (ι × ι) × (ι × ι) ≃ (ι × ι × ι) × ((ι × ι) × ι) :=
    { toFun := fun t => ((t.2.1.1, t.2.2.1, t.2.2.2), (t.1, t.2.1.2))
      invFun := fun u => (u.2.1, (u.1.1, u.2.2), (u.1.2.1, u.1.2.2))
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  calc _ = ∑ t : (ι × ι) × (ι × ι) × (ι × ι),
        K (b, c) t.1 * (K (a, t.1.1) t.2.1 * (K (t.2.1.2, t.1.2) t.2.2 * g t.2.1.1 t.2.2.1 t.2.2.2)) := by
        simp only [Fintype.sum_prod_type]
    _ = ∑ u : (ι × ι × ι) × ((ι × ι) × ι),
        K (b, c) u.2.1 * K (a, u.2.1.1) (u.1.1, u.2.2) * K (u.2.2, u.2.1.2) (u.1.2.1, u.1.2.2)
          * g u.1.1 u.1.2.1 u.1.2.2 :=
        Fintype.sum_equiv e _ _ fun _ => by simp only [e, Equiv.coe_fn_mk]; ring
    _ = _ := by simp only [Fintype.sum_prod_type, Finset.sum_mul]

theorem site_braid (hij : i ≠ j) (hil : i ≠ l) (hjl : j ≠ l) {K : ι × ι → ι × ι → R}
    (hK : KBraid K) :
    site i j K * site j l K * site i j K = site j l K * site i j K * site j l K := by
  refine LinearMap.ext fun f => funext fun a => ?_
  simp only [Module.End.mul_apply, site_apply, upd2_left hij, upd2_right,
    upd2_left hjl, upd2_of_ne _ _ hil.symm hjl.symm, upd2_of_ne _ _ hil hij,
    upd3_121 hij hil hjl, upd3_212 hij hil hjl]
  have h1 : ∀ (x y : ι × ι), upd2 j l (upd2 i j a x) y i = x.1 := fun x y => by
    rw [upd2_of_ne _ _ hij hil, upd2_left hij]
  have h2 : ∀ (x : ι × ι), upd2 j l a x i = a i := fun x => upd2_of_ne _ _ hij hil
  simp only [h1, h2, Finset.mul_sum]
  rw [braid_sum_left K (fun p q r => f (upd3 i j l a p q r)),
    braid_sum_right K (fun p q r => f (upd3 i j l a p q r))]
  refine Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun q _ =>
    Finset.sum_congr rfl fun r _ => ?_
  rw [hK]

end Sites

/-! ### The braid group action from an invertible braided kernel -/

section Action

variable {R : Type*} [CommRing R] {ι : Type*} [Fintype ι] [DecidableEq ι] {m : ℕ}

/-- An invertible kernel satisfying the braid relation. -/
structure BraidKernel (R ι : Type*) [CommRing R] [Fintype ι] [DecidableEq ι] where
  /-- The kernel. -/
  K : ι × ι → ι × ι → R
  /-- Its inverse. -/
  Kinv : ι × ι → ι × ι → R
  mul_inv : kmul K Kinv = kone
  inv_mul : kmul Kinv K = kone
  braid : KBraid K

theorem cs_ne_succ (a : Fin m) : a.castSucc ≠ a.succ := by
  simp [Fin.ext_iff]

/-- The kernel acting on strands `a`, `a+1` of `ι^{⊗(m+1)}`. -/
def strand (K : ι × ι → ι × ι → R) (a : Fin m) : Module.End R ((Fin (m + 1) → ι) → R) :=
  site a.castSucc a.succ K

/-- The strand operator of an invertible kernel, as a unit. -/
def strandUnit (B : BraidKernel R ι) (a : Fin m) : (Module.End R ((Fin (m + 1) → ι) → R))ˣ where
  val := strand B.K a
  inv := strand B.Kinv a
  val_inv := by rw [strand, strand, site_mul (cs_ne_succ a), B.mul_inv, site_one (cs_ne_succ a)]
  inv_val := by rw [strand, strand, site_mul (cs_ne_succ a), B.inv_mul, site_one (cs_ne_succ a)]

/-- The Artin relations of type `A` hold among the strand operators. -/
theorem strand_artin {K : ι × ι → ι × ι → R} (hK : KBraid K) (a b : Fin m) :
    altProd (strand K a) (strand K b) (coxA m a b)
      = altProd (strand K b) (strand K a) (coxA m b a) := by
  by_cases hab : a = b
  · subst hab; rfl
  · have hba : b ≠ a := Ne.symm hab
    by_cases hadj : (a : ℕ) + 1 = (b : ℕ) ∨ (b : ℕ) + 1 = (a : ℕ)
    · rw [show coxA m a b = 3 from by simp [coxA, hab, hadj],
        show coxA m b a = 3 from by simp [coxA, hba, hadj.symm],
        altProd_three, altProd_three, ← mul_assoc, ← mul_assoc]
      rcases hadj with h | h
      · have hjk : a.succ = b.castSucc := by simp [Fin.ext_iff, h]
        have e := site_braid (R := R) (i := a.castSucc) (j := a.succ) (l := b.succ)
          (cs_ne_succ a) (by simp [Fin.ext_iff]; omega) (by simp [Fin.ext_iff]; omega) hK
        simp only [strand, ← hjk]
        exact e
      · have hjk : b.succ = a.castSucc := by simp [Fin.ext_iff, h]
        have e := site_braid (R := R) (i := b.castSucc) (j := b.succ) (l := a.succ)
          (cs_ne_succ b) (by simp [Fin.ext_iff]; omega) (by simp [Fin.ext_iff]; omega) hK
        simp only [strand, ← hjk]
        exact e.symm
    · have hadj' : ¬((b : ℕ) + 1 = (a : ℕ) ∨ (a : ℕ) + 1 = (b : ℕ)) :=
        fun hc => hadj hc.symm
      rw [show coxA m a b = 2 from by simp [coxA, hab, hadj],
        show coxA m b a = 2 from by simp [coxA, hba, hadj'],
        altProd_two, altProd_two]
      exact site_commute (by simp [Fin.ext_iff]; omega) (by simp [Fin.ext_iff]; omega)
        (by simp [Fin.ext_iff]; omega) (by simp [Fin.ext_iff]; omega) K K

/-- **The braid group action** `B_{m+1} → GL(ι^{⊗(m+1)})`, `σ_a ↦ K` on strands `a, a+1`,
for any invertible kernel satisfying the braid relation. -/
noncomputable def braidRep (B : BraidKernel R ι) :
    BraidGroupN m →* (Module.End R ((Fin (m + 1) → ι) → R))ˣ :=
  PresentedGroup.toGroup (f := strandUnit B) (by
    rintro r ⟨a, b, rfl⟩
    rw [map_mul, map_inv, map_altProd, map_altProd]
    simp only [FreeGroup.lift_apply_of]
    have h : altProd (strandUnit B a) (strandUnit B b) (coxA m a b)
        = altProd (strandUnit B b) (strandUnit B a) (coxA m b a) := by
      refine Units.ext ?_
      rw [val_altProd, val_altProd]
      exact strand_artin B.braid a b
    rw [h, mul_inv_cancel])

@[simp] theorem braidRep_braidGen (B : BraidKernel R ι) (a : Fin m) :
    braidRep B (braidGen (coxA m) a) = strandUnit B a :=
  PresentedGroup.toGroup.of _

theorem braidRep_braidGen_val (B : BraidKernel R ι) (a : Fin m) :
    ((braidRep B (braidGen (coxA m) a) : (Module.End R ((Fin (m + 1) → ι) → R))ˣ) :
      Module.End R ((Fin (m + 1) → ι) → R)) = strand B.K a := by
  rw [braidRep_braidGen]; rfl

end Action

/-! ## The `U_q(sl₂)` instance -/

section Rsl2

variable {R : Type*} [CommRing R] {s si : R} (hsi : s * si = 1) (m : ℕ)

local notation "Ř" => rCheck s si hsi m

theorem kmul_ent (f g : Module.End R (V R m ⊗[R] V R m)) : kmul (ent f) (ent g) = ent (f * g) := by
  funext y z; rw [kmul, ent_mul]

theorem kone_ent : (kone : _ → _ → R) = ent (1 : Module.End R (V R m ⊗[R] V R m)) := by
  funext y z; rw [kone, ent_one]

/-- The braid relation of `Ř` in kernel form. -/
theorem kBraid_rCheck (hu : IsUnit (s ^ 2 - si ^ 2))
    (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * m))) : KBraid (ent Ř) := by
  intro a b c p q r
  have h := rCheck_r3 hsi m hu hfact a r b q c p
  simp only [Fintype.sum_prod_type]
  rw [Finset.sum_comm, h]
  exact Finset.sum_comm.trans ((Finset.sum_congr rfl fun _ _ => Finset.sum_comm).trans
    Finset.sum_comm)

/-- The braiding `Ř` as an invertible braided kernel. -/
noncomputable def rCheckKernel (hu : IsUnit (s ^ 2 - si ^ 2))
    (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * m))) : BraidKernel R (Fin (m + 1)) where
  K := ent Ř
  Kinv := ent (Ring.inverse Ř)
  mul_inv := by
    rw [kmul_ent, Ring.mul_inverse_cancel _ (isUnit_rCheck s si hsi m), ← kone_ent]
  inv_mul := by
    rw [kmul_ent, Ring.inverse_mul_cancel _ (isUnit_rCheck s si hsi m), ← kone_ent]
  braid := kBraid_rCheck hsi m hu hfact

/-- **The `U_q(sl₂)` braid group action** `B_{n+1} → GL(V^{⊗(n+1)})`, `σ_a ↦ Ř` on strands
`a, a+1`, for every number of strands and every spin, over a commutative ring. -/
noncomputable def rCheckRep (hu : IsUnit (s ^ 2 - si ^ 2))
    (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * m))) (n : ℕ) :
    BraidGroupN n →* (Module.End R ((Fin (n + 1) → Fin (m + 1)) → R))ˣ :=
  braidRep (rCheckKernel hsi m hu hfact)

theorem rCheckRep_braidGen (hu : IsUnit (s ^ 2 - si ^ 2))
    (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * m))) (n : ℕ) (a : Fin n) :
    ((rCheckRep hsi m hu hfact n (braidGen (coxA n) a) :
        (Module.End R ((Fin (n + 1) → Fin (m + 1)) → R))ˣ) :
      Module.End R ((Fin (n + 1) → Fin (m + 1)) → R)) = strand (ent Ř) a :=
  braidRep_braidGen_val _ a

end Rsl2

end QOU.Mass.QuantumSl2.Alg
