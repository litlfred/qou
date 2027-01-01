import MathlibExt.KoszulPair.Splitting

/-!
# The Koszul pair of a crossing with two eigenvalues

`M` is a module over a commutative ring `R` with operators `T 0, T 1, …` that satisfy the braid relations and
`(T i - a) (T i + b) = 0`; the example is `n` copies of a strand, `T i` the crossing of the strands `i` and `i + 1`.
For `p + j = n` let

`K p j = M / (T i = a for the crossings of the first p strands, T i = -b for those of the last j)`,

which for a strand `Y` is the symmetric power `S^p Y` next to the exterior power `Λ^j Y`. There are two maps

`d : K p (j + 1) → K (p + 1) j` and `∂ : K (p + 1) j → K p (j + 1)`,

which move one strand from one side to the other. Over every commutative ring, for all `a` and `b`:

* `d_d`, `del_del`: `d ∘ d = 0` and `∂ ∘ ∂ = 0`;
* `d_del_add_del_d`, `del_d_first`, `d_del_last`: `d ∂ + ∂ d = ⟨p + j⟩`, the number
  `a^(n-1) + a^(n-2) b + … + b^(n-1)`;
* `mapK`, `mapK_d`, `mapK_del`: a linear map that commutes with the crossings commutes with `d` and `∂`.

If `⟨n⟩` is a unit, `∂ / ⟨n⟩` contracts the `d`-complex and `d / ⟨n⟩` the `∂`-complex: `exact_d`, `exact_del`.

So `d` and `∂` do not anticommute, and this is no double complex in the usual sense.
-/

set_option autoImplicit false

namespace MathlibExt.KoszulPair

open Submodule

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- **Crossings with two eigenvalues** `a` and `-b` on a row of `n` strands. -/
structure Crossings (a b : R) (T : ℕ → Module.End R M) (n : ℕ) : Prop where
  quad : ∀ i, i + 1 < n → (T i - a • 1) * (T i + b • 1) = 0
  braid : ∀ i, i + 2 < n → T i * T (i + 1) * T i = T (i + 1) * T i * T (i + 1)
  comm : ∀ i j, i + 1 < j → j + 1 < n → T i * T j = T j * T i

/-- The values `w` of the first `j - 1` operators of `U`, as relations. -/
def rel (w : R) (U : ℕ → Module.End R M) (j : ℕ) : Submodule R M :=
  ⨆ i : ℕ, ⨆ _ : i + 1 < j, LinearMap.range (U i - w • 1)

theorem mem_rel {w : R} {U : ℕ → Module.End R M} {j i : ℕ} (hi : i + 1 < j) (v : M) :
    U i v - w • v ∈ rel w U j :=
  mem_iSup_of_mem i (mem_iSup_of_mem hi ⟨v, rfl⟩)

theorem rel_le {w : R} {U : ℕ → Module.End R M} {j : ℕ} {W : Submodule R M}
    (h : ∀ i, i + 1 < j → ∀ v, U i v - w • v ∈ W) : rel w U j ≤ W :=
  iSup_le fun i => iSup_le fun hi => by rintro _ ⟨v, rfl⟩; exact h i hi v

theorem rel_tail_le (w : R) (U : ℕ → Module.End R M) (j : ℕ) :
    rel w (fun i => U (i + 1)) j ≤ rel w U (j + 1) :=
  rel_le fun i hi v => mem_rel (i := i + 1) (by omega) v

section Row

variable {x y e : R} {U : ℕ → Module.End R M}

/-- The splitting respects the relations. -/
theorem split_mem (he : e * e = 1) : ∀ {j : ℕ} {U : ℕ → Module.End R M}, Row x y e U (j - 1) →
    ∀ i, i + 1 < j → ∀ v, split x e j U (U i v - (e * y) • v) ∈ rel (e * y) (fun i => U (i + 1)) (j - 1)
  | 0, _, _, i, hi, _ => by omega
  | 1, _, _, i, hi, _ => by omega
  | j + 2, U, h, 0, _, v => by
    have h1 := LinearMap.congr_fun (split_mul_first he (h.mono (M := j + 1) (by omega))) v
    simp only [Module.End.mul_apply, LinearMap.sub_apply, LinearMap.smul_apply, Module.End.one_apply] at h1
    rw [h1]
    rcases j with _ | j
    · simp
    · exact mem_rel (U := fun i => U (i + 1)) (i := 0) (by omega) _
  | j + 2, U, h, i + 1, hi, v => by
    have ih := split_mem he (j := j + 1) (U := fun i => U (i + 1)) (h.tail (N := j)) i (by omega) v
    have hc : ∀ l, l + 1 < j → Commute (U 0) (U (l + 2)) := fun l hl => h.comm 0 (l + 2) (by omega) (by omega)
    have h0 : rel (e * y) (fun i => U (i + 2)) j ≤
        (rel (e * y) (fun i => U (i + 1)) (j + 1)).comap (U 0) := rel_le fun l hl u => by
      rw [mem_comap, map_sub, map_smul, show U 0 (U (l + 2) u) = U (l + 2) (U 0 u) from
        LinearMap.congr_fun (hc l hl).eq u]
      exact mem_rel (U := fun i => U (i + 1)) (i := l + 1) (by omega) _
    rw [split_succ]
    exact add_mem (smul_mem _ _ (mem_rel (U := fun i => U (i + 1)) (i := i) (by omega) v))
      (smul_mem _ _ (h0 ih))

/-- On the quotient, the splitting followed by the product is the number `⟨j⟩`. -/
theorem split_sub_mem (he : e * e = 1) : ∀ (j : ℕ) (U : ℕ → Module.End R M) (v : M),
    split x e j U v - bracket x y j • v ∈ rel (e * y) U j
  | 0, _, v => by simp [bracket]
  | 1, _, v => by simp [bracket]
  | j + 2, U, v => by
    have ih := rel_tail_le _ U _ (split_sub_mem he (j + 1) (fun i => U (i + 1)) v)
    have h0 := mem_rel (w := e * y) (U := U) (j := j + 2) (i := 0) (by omega)
      (split x e (j + 1) (fun i => U (i + 1)) v)
    have := add_mem (smul_mem _ e h0) (smul_mem _ y ih)
    convert this using 1
    rw [split_succ]
    change x ^ (j + 1) • v + e • U 0 (split x e (j + 1) (fun i => U (i + 1)) v) -
      (x ^ (j + 1) + y * bracket x y (j + 1)) • v = _
    have h2 : e • (e * y) • split x e (j + 1) (fun i => U (i + 1)) v
        = y • split x e (j + 1) (fun i => U (i + 1)) v := by
      rw [smul_smul, show e * (e * y) = y by linear_combination y * he]
    rw [smul_sub, h2]
    module

end Row

section Pair

variable {a b : R} {T : ℕ → Module.End R M} {n : ℕ}

/-- The crossings of the last strands, from the strand `p` on. -/
theorem Crossings.up (h : Crossings a b T n) {p N : ℕ} (hN : p + N < n) :
    Row a b (-1) (fun i => T (p + i)) N where
  quad i hi := by simpa [sub_eq_add_neg] using h.quad (p + i) (by omega)
  braid i hi := h.braid (p + i) (by omega)
  comm i j hij hj := h.comm _ _ (by omega) (by omega)

/-- The crossings of the first `p + 1` strands, the last one first. -/
theorem Crossings.down (h : Crossings a b T n) {p : ℕ} (hN : p < n) :
    Row b a 1 (fun i => T (p - 1 - i)) p where
  quad i hi := by
    have := h.quad (p - 1 - i) (by omega)
    simp only [one_mul]
    rw [← this]
    simp only [add_mul, sub_mul, mul_add, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_sub, smul_add]
    rw [smul_comm]
    abel
  braid i hi := by
    have := h.braid (p - 1 - (i + 1)) (by omega)
    rw [show p - 1 - (i + 1) + 1 = p - 1 - i by omega] at this
    exact this.symm
  comm i j hij hj := (h.comm (p - 1 - j) (p - 1 - i) (by omega) (by omega)).symm

theorem rel_down (w : R) (T : ℕ → Module.End R M) (p : ℕ) :
    rel w (fun i => T (p - 1 - i)) (p + 1) = rel w T (p + 1) := by
  refine le_antisymm (rel_le fun i hi v => mem_rel (by omega) v) (rel_le fun i hi v => ?_)
  have := mem_rel (w := w) (U := fun i => T (p - 1 - i)) (j := p + 1) (i := p - 1 - i) (by omega) v
  rwa [show p - 1 - (p - 1 - i) = i by omega] at this

theorem rel_down_tail (w : R) (T : ℕ → Module.End R M) (p : ℕ) :
    rel w (fun i => T (p - 1 - (i + 1))) p = rel w T p := by
  refine le_antisymm (rel_le fun i hi v => mem_rel (by omega) v) (rel_le fun i hi v => ?_)
  have := mem_rel (w := w) (U := fun i => T (p - 1 - (i + 1))) (j := p) (i := p - 2 - i) (by omega) v
  rwa [show p - 1 - (p - 2 - i + 1) = i by omega] at this

variable (a b T)

/-- The relations of `K p j`. -/
def relK (p j : ℕ) : Submodule R M := rel a T p ⊔ rel (-b) (fun i => T (p + i)) j

/-- **The space `K p j`**: `p` strands on the symmetric side, `j` on the exterior side. -/
abbrev K (p j : ℕ) := M ⧸ relK a b T p j

/-- The operator behind `d`. -/
def dOp (p j : ℕ) : Module.End R M := split a (-1) (j + 1) fun i => T (p + i)

/-- The operator behind `∂`. -/
def delOp (p : ℕ) : Module.End R M := split b 1 (p + 1) fun i => T (p - 1 - i)

variable {a b T}

theorem first_mem {p j i : ℕ} (hi : i + 1 < p) (v : M) : T i v - a • v ∈ relK a b T p j :=
  mem_sup_left (mem_rel hi v)

theorem comap_of_commute {D : Module.End R M} {w : R} {U : ℕ → Module.End R M} {j : ℕ}
    (hc : ∀ i, i + 1 < j → Commute D (U i)) : rel w U j ≤ (rel w U j).comap D :=
  rel_le fun i hi v => by
    rw [mem_comap, map_sub, map_smul, show D (U i v) = U i (D v) from LinearMap.congr_fun (hc i hi).eq v]
    exact mem_rel hi _

theorem rel_mono (w : R) (U : ℕ → Module.End R M) {i j : ℕ} (h : i ≤ j) : rel w U i ≤ rel w U j :=
  rel_le fun _ hl v => mem_rel (by omega) v

theorem dOp_commute (h : Crossings a b T n) {p j i : ℕ} (hn : p + j < n) (hi : i + 1 < p) :
    Commute (dOp a T p j) (T i) :=
  (commute_split fun l hl => h.comm i (p + l) (by omega) (by omega)).symm

theorem delOp_commute (h : Crossings a b T n) {p i : ℕ} (hi : p < i) (hn : i + 1 < n) :
    Commute (delOp b T p) (T i) :=
  (commute_split fun l hl => (h.comm (p - 1 - l) i (by omega) (by omega)).symm).symm

theorem dOp_le (h : Crossings a b T n) {p j : ℕ} (hn : p + j < n) :
    relK a b T p (j + 1) ≤ (relK a b T (p + 1) j).comap (dOp a T p j) := by
  refine sup_le ?_ (rel_le fun i hi v => ?_)
  · exact (comap_of_commute fun i hi => dOp_commute h hn hi).trans
      (comap_mono ((rel_mono a T (Nat.le_succ p)).trans le_sup_left))
  · have h1 := split_mem (e := (-1 : R)) (by ring) (j := j + 1) (h.up (p := p) (N := j) hn) i hi v
    rw [neg_one_mul] at h1
    refine mem_sup_right ?_
    simpa only [dOp, add_assoc, add_comm 1, Nat.add_sub_cancel] using h1

theorem delOp_le (h : Crossings a b T n) {p j : ℕ} (hn : p + j < n) :
    relK a b T (p + 1) j ≤ (relK a b T p (j + 1)).comap (delOp b T p) := by
  refine sup_le ?_ (rel_le fun i hi v => ?_)
  · rw [← rel_down]
    refine rel_le fun i hi v => mem_sup_left ?_
    have h1 := split_mem (e := (1 : R)) (by ring) (j := p + 1) (h.down (p := p) (by omega)) i hi v
    rw [one_mul, Nat.add_sub_cancel, rel_down_tail] at h1
    exact h1
  · rw [mem_comap, map_sub, map_smul, show delOp b T p (T (p + 1 + i) v) = T (p + 1 + i) (delOp b T p v) from
      LinearMap.congr_fun (delOp_commute h (by omega) (by omega)).eq v]
    refine mem_sup_right ?_
    have := mem_rel (w := -b) (U := fun i => T (p + i)) (j := j + 1) (i := i + 1) (by omega) (delOp b T p v)
    rwa [show p + (i + 1) = p + 1 + i by omega] at this

/-- **The map `d`**: one strand moves from the exterior side to the symmetric side. -/
def d (h : Crossings a b T n) (p j : ℕ) (hn : p + j < n) : K a b T p (j + 1) →ₗ[R] K a b T (p + 1) j :=
  mapQ _ _ (dOp a T p j) (dOp_le h hn)

/-- **The map `∂`**: one strand moves from the symmetric side to the exterior side. -/
def del (h : Crossings a b T n) (p j : ℕ) (hn : p + j < n) : K a b T (p + 1) j →ₗ[R] K a b T p (j + 1) :=
  mapQ _ _ (delOp b T p) (delOp_le h hn)

/-- `d ∘ d = 0`. -/
theorem d_d (h : Crossings a b T n) {p j : ℕ} (hn : p + 1 + j < n) :
    d h (p + 1) j hn ∘ₗ d h p (j + 1) (by omega) = 0 := by
  refine linearMap_qext _ (LinearMap.ext fun v => ?_)
  obtain ⟨X, hX⟩ := split_mul_split (e := (-1 : R)) (by ring) (j := j + 1)
    ((h.up (p := p) (N := j + 1) (by omega)))
  refine (Submodule.Quotient.mk_eq_zero _).2 ?_
  have e1 : dOp a T (p + 1) j = split a (-1) (j + 1) fun i => T (p + (i + 1)) := by
    unfold dOp; congr 1; funext i; congr 1; omega
  have e2 := LinearMap.congr_fun hX v
  rw [← e1] at e2
  have e3 : dOp a T (p + 1) j (dOp a T p (j + 1) v) = T p (X v) - a • X v :=
    e2.trans (by simp [sub_eq_add_neg])
  rw [e3]
  exact first_mem (by omega) _

/-- `∂ ∘ ∂ = 0`. -/
theorem del_del (h : Crossings a b T n) {p j : ℕ} (hn : p + 1 + j < n) :
    del h p (j + 1) (by omega) ∘ₗ del h (p + 1) j hn = 0 := by
  refine linearMap_qext _ (LinearMap.ext fun v => ?_)
  obtain ⟨X, hX⟩ := split_mul_split (e := (1 : R)) (by ring) (j := p + 1) (h.down (p := p + 1) (by omega))
  refine (Submodule.Quotient.mk_eq_zero _).2 ?_
  have e1 : delOp b T p = split b 1 (p + 1) fun i => T (p + 1 - 1 - (i + 1)) := by
    unfold delOp; congr 1; funext i; congr 1; omega
  have e2 := LinearMap.congr_fun hX v
  rw [← e1] at e2
  have e3 : delOp b T p (delOp b T (p + 1) v) = T p (X v) - (-b) • X v :=
    e2.trans (by simp)
  rw [e3]
  exact mem_sup_right (mem_rel (U := fun i => T (p + i)) (i := 0) (by omega) _)

theorem dOp_sub_mem (p j : ℕ) (v : M) :
    dOp a T p j v - bracket a b (j + 1) • v ∈ rel (-b) (fun i => T (p + i)) (j + 1) := by
  have := split_sub_mem (x := a) (y := b) (e := (-1 : R)) (by ring) (j + 1) (fun i => T (p + i)) v
  rwa [neg_one_mul] at this

theorem delOp_sub_mem (p : ℕ) (v : M) : delOp b T p v - bracket a b (p + 1) • v ∈ rel a T (p + 1) := by
  have := split_sub_mem (x := b) (y := a) (e := (1 : R)) (by ring) (p + 1) (fun i => T (p - 1 - i)) v
  rwa [one_mul, rel_down, bracket_comm] at this

/-- **`d ∂ + ∂ d = ⟨n⟩`** on `p + 1` symmetric and `j + 1` exterior strands. -/
theorem d_del_add_del_d (h : Crossings a b T n) {p j : ℕ} (hn : p + 1 + j < n) :
    d h p (j + 1) (by omega) ∘ₗ del h p (j + 1) (by omega) + del h (p + 1) j hn ∘ₗ d h (p + 1) j hn =
      bracket a b (p + 1 + (j + 1)) • LinearMap.id := by
  refine linearMap_qext _ (LinearMap.ext fun v => ?_)
  change Submodule.Quotient.mk (dOp a T p (j + 1) (delOp b T p v) + delOp b T (p + 1) (dOp a T (p + 1) j v)) =
    Submodule.Quotient.mk (bracket a b (p + 1 + (j + 1)) • v)
  refine (Submodule.Quotient.eq _).2 ?_
  have e1 : dOp a T p (j + 1) = a ^ (j + 1) • 1 - T p * dOp a T (p + 1) j := by
    have : (fun i => T (p + (i + 1))) = fun i => T (p + 1 + i) := by funext i; congr 1; omega
    rw [dOp, split_succ, this, neg_one_smul, sub_eq_add_neg]; rfl
  have e2 : delOp b T (p + 1) = b ^ (p + 1) • 1 + T p * delOp b T p := by
    have : (fun i => T (p + 1 - 1 - (i + 1))) = fun i => T (p - 1 - i) := by funext i; congr 1; omega
    rw [delOp, split_succ, this, one_smul]; rfl
  have hc : dOp a T (p + 1) j (delOp b T p v) = delOp b T p (dOp a T (p + 1) j v) := by
    have : Commute (dOp a T (p + 1) j) (delOp b T p) :=
      commute_split fun l hl => dOp_commute h (by omega) (by omega)
    exact LinearMap.congr_fun this.eq v
  have m1 := smul_mem _ (a ^ (j + 1)) (delOp_sub_mem (a := a) (b := b) (T := T) p v)
  have m2 := smul_mem _ (b ^ (p + 1)) (dOp_sub_mem (a := a) (b := b) (T := T) (p + 1) j v)
  have m3 : _ ∈ relK a b T (p + 1) (j + 1) := add_mem (mem_sup_left m1) (mem_sup_right m2)
  refine (congrArg (· ∈ relK a b T (p + 1) (j + 1)) ?_).mp m3
  rw [e1, e2, bracket_add a b (p + 1) (j + 1)]
  simp only [LinearMap.sub_apply, LinearMap.add_apply, LinearMap.smul_apply, Module.End.one_apply,
    Module.End.mul_apply, hc]
  module

/-- With no symmetric strand, `∂ d = ⟨n⟩`. -/
theorem del_d_first (h : Crossings a b T n) {j : ℕ} (hn : 0 + j < n) :
    del h 0 j hn ∘ₗ d h 0 j hn = bracket a b (j + 1) • LinearMap.id := by
  refine linearMap_qext _ (LinearMap.ext fun v => (Submodule.Quotient.eq _).2 (mem_sup_right ?_))
  have := dOp_sub_mem (a := a) (b := b) (T := T) 0 j v
  have e : delOp b T 0 = 1 := split_one _ _ _
  rw [e]
  exact this

/-- With no exterior strand, `d ∂ = ⟨n⟩`. -/
theorem d_del_last (h : Crossings a b T n) {p : ℕ} (hn : p + 0 < n) :
    d h p 0 hn ∘ₗ del h p 0 hn = bracket a b (p + 1) • LinearMap.id := by
  refine linearMap_qext _ (LinearMap.ext fun v => (Submodule.Quotient.eq _).2 (mem_sup_left ?_))
  have := delOp_sub_mem (a := a) (b := b) (T := T) p v
  have e : dOp a T p 0 = 1 := split_one _ _ _
  rw [e]
  exact this

/-! ### What commutes with the two maps -/

/-- A linear map that commutes with the crossings acts on every `K p j`. -/
def mapK (g : Module.End R M) (hg : ∀ i, i + 1 < n → Commute g (T i)) (p j : ℕ) (hn : p + j ≤ n) :
    Module.End R (K a b T p j) :=
  mapQ _ _ g (sup_le ((comap_of_commute fun i hi => hg i (by omega)).trans (comap_mono le_sup_left))
    ((comap_of_commute fun i hi => hg (p + i) (by omega)).trans (comap_mono le_sup_right)))

theorem mapK_d (h : Crossings a b T n) (g : Module.End R M) (hg : ∀ i, i + 1 < n → Commute g (T i)) {p j : ℕ}
    (hn : p + j < n) : mapK g hg (p + 1) j (by omega) ∘ₗ d h p j hn =
      d h p j hn ∘ₗ mapK (a := a) (b := b) g hg p (j + 1) (by omega) := by
  refine linearMap_qext _ (LinearMap.ext fun v => congrArg Submodule.Quotient.mk ?_)
  exact LinearMap.congr_fun (commute_split fun i hi => hg (p + i) (by omega) : Commute g (dOp a T p j)).eq v

theorem mapK_del (h : Crossings a b T n) (g : Module.End R M) (hg : ∀ i, i + 1 < n → Commute g (T i)) {p j : ℕ}
    (hn : p + j < n) : mapK g hg p (j + 1) (by omega) ∘ₗ del h p j hn =
      del h p j hn ∘ₗ mapK (a := a) (b := b) g hg (p + 1) j (by omega) := by
  refine linearMap_qext _ (LinearMap.ext fun v => congrArg Submodule.Quotient.mk ?_)
  exact LinearMap.congr_fun (commute_split fun i hi => hg (p - 1 - i) (by omega) : Commute g (delOp b T p)).eq v

/-! ### Exactness where `⟨n⟩` is a unit -/

/-- **The `d`-complex is exact** in the middle if `⟨n⟩` is a unit. -/
theorem exact_d (h : Crossings a b T n) {p j : ℕ} (hn : p + 1 + j < n)
    (hu : IsUnit (bracket a b (p + 1 + (j + 1)))) :
    LinearMap.ker (d h (p + 1) j hn) = LinearMap.range (d h p (j + 1) (by omega)) := by
  refine le_antisymm (fun z hz => ?_) (LinearMap.range_le_ker_iff.2 (d_d h hn))
  obtain ⟨c, hc⟩ := hu.exists_left_inv
  have h1 := LinearMap.congr_fun (d_del_add_del_d h hn) z
  simp only [LinearMap.add_apply, LinearMap.comp_apply, LinearMap.mem_ker.1 hz, map_zero, add_zero,
    LinearMap.smul_apply, LinearMap.id_apply] at h1
  exact ⟨c • del h p (j + 1) (by omega) z, by rw [map_smul, h1, smul_smul, hc, one_smul]⟩

/-- **The `∂`-complex is exact** in the middle if `⟨n⟩` is a unit. -/
theorem exact_del (h : Crossings a b T n) {p j : ℕ} (hn : p + 1 + j < n)
    (hu : IsUnit (bracket a b (p + 1 + (j + 1)))) :
    LinearMap.ker (del h p (j + 1) (by omega)) = LinearMap.range (del h (p + 1) j hn) := by
  refine le_antisymm (fun z hz => ?_) (LinearMap.range_le_ker_iff.2 (del_del h hn))
  obtain ⟨c, hc⟩ := hu.exists_left_inv
  have h1 := LinearMap.congr_fun (d_del_add_del_d h hn) z
  simp only [LinearMap.add_apply, LinearMap.comp_apply, LinearMap.mem_ker.1 hz, map_zero, zero_add,
    LinearMap.smul_apply, LinearMap.id_apply] at h1
  exact ⟨c • d h (p + 1) j hn z, by rw [map_smul, h1, smul_smul, hc, one_smul]⟩

end Pair

end MathlibExt.KoszulPair
