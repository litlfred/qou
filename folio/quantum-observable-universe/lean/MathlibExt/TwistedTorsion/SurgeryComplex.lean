import MathlibExt.TwistedTorsion.DehnFilling

/-!
# The chain complex of a Dehn surgery on a closed braid

The exterior of a closed braid collapses to the complex of the presentation: one vertex, an edge for each strand, and a
two-cell for each relation but one. A surgery adds a two-cell along each slope and a three-cell for each solid torus.
The cochain complex with coefficients in a module `A` is

  `A → A ^ (n + 1) → A ^ n × A ^ J → A ^ J`.

* The first map is `a ↦ ((1 - Xₖ) a)ₖ`.
* The second map takes a cochain `z` to its values on the relations (`relators`) and on the slopes (`slopeValue`).
* The third map is `(u, v) ↦ ((1 - cⱼ) vⱼ - Nⱼ u)ⱼ`, where `cⱼ` is the core. The map `N` is the part of the boundary of
  the three-cell in the exterior. It exists because the core commutes with the slope when `z` vanishes on the relations
  (`exists_threeCell`).

The torsion of a complex with a contraction `h` is the determinant of `δ + h` from the even part to the odd part.
`det_surgeryComplex` says that for every contraction

  `det (δ + h) · det (1 - B)₀₀ = det (1 - X₀) · ∏ⱼ det (1 - cⱼ)`,

over every commutative ring. So the quotient in `surgeryTorsion` is the inverse of this determinant, the torsion of the
chain complex (`surgeryTorsion_mul_det`). A contraction exists when `det (1 - B)₀₀` and the numbers `det (1 - cⱼ)` are
units (`exists_contraction`).
-/

set_option autoImplicit false

namespace TwistedTorsion

open ClosedBraid

section Words

variable {G H : Type*} [Group G] [Group H] {n : ℕ}

theorem under_mem {K : Subgroup G} {x : Fin (n + 1) → G} (h : ∀ k, x k ∈ K) (w : Word n) : ∀ k, under w x k ∈ K := by
  induction w with
  | nil => exact fun _ => K.one_mem
  | cons g w ih =>
    have ha := acts_mem h w
    intro k
    obtain ⟨i, _ | _⟩ := g <;> by_cases h2 : k = i.succ <;> by_cases h1 : k = i.castSucc
    all_goals first
      | (exact absurd (h1.symm.trans h2) (Fin.castSucc_lt_succ _).ne)
      | (subst h1; simp only [under, put_castSucc]; first | exact ih _ | exact K.mul_mem (ha _) (ih _))
      | (subst h2; simp only [under, put_succ]; first | exact ih _ | exact K.mul_mem (K.inv_mem (ha _)) (ih _))
      | (simp only [under, put_of_ne h1 h2]; exact ih k)

theorem along_mem {K : Subgroup G} {h : Fin (n + 1) → G} (hh : ∀ k, h k ∈ K) (π : Equiv.Perm (Fin (n + 1))) (m : ℕ) :
    ∀ k, along π h m k ∈ K := by
  induction m with
  | zero => exact fun _ => K.one_mem
  | succ m ih => exact fun k => K.mul_mem (hh k) (ih _)

theorem longitude_mem {K : Subgroup G} {x : Fin (n + 1) → G} (h : ∀ k, x k ∈ K) (w : Word n) (k : Fin (n + 1)) :
    longitude w x k ∈ K := along_mem (under_mem h w) _ _ _

theorem map_under (f : G →* H) (w : Word n) (x : Fin (n + 1) → G) :
    (under w fun k => f (x k)) = fun k => f (under w x k) := by
  induction w with
  | nil => exact funext fun _ => (map_one f).symm
  | cons g w ih =>
    obtain ⟨i, _ | _⟩ := g <;> simp only [under, ih, map_acts, map_put, map_mul, map_inv]

theorem map_longitude (f : G →* H) (w : Word n) (x : Fin (n + 1) → G) (k : Fin (n + 1)) :
    longitude w (fun k => f (x k)) k = f (longitude w x k) := by
  have : ∀ (π : Equiv.Perm (Fin (n + 1))) (h : Fin (n + 1) → G) (m : ℕ) k,
      along π (fun k => f (h k)) m k = f (along π h m k) := fun π h m => by
    induction m with
    | zero => exact fun _ => (map_one f).symm
    | succ m ih => exact fun k => by rw [along, along, ih, map_mul]
  rw [longitude, longitude, map_under, this]

/-- The word `μ ^ a λ ^ b` of the strand `k`. -/
noncomputable def torusWord (w : Word n) (x : Fin (n + 1) → G) (k : Fin (n + 1)) (a b : ℤ) : G :=
  x k ^ a * longitude w x k ^ b

theorem torusWord_mem {K : Subgroup G} {x : Fin (n + 1) → G} (h : ∀ k, x k ∈ K) (w : Word n) (k : Fin (n + 1)) (a b : ℤ) :
    torusWord w x k a b ∈ K := K.mul_mem (K.zpow_mem (h k) a) (K.zpow_mem (longitude_mem h w k) b)

theorem map_torusWord (f : G →* H) (w : Word n) (x : Fin (n + 1) → G) (k : Fin (n + 1)) (a b : ℤ) :
    torusWord w (fun k => f (x k)) k a b = f (torusWord w x k a b) := by
  rw [torusWord, torusWord, map_longitude, map_mul, map_zpow, map_zpow]

/-- Two words in the meridian and the longitude commute. -/
theorem torusWord_comm {w : Word n} {x : Fin (n + 1) → G} (hx : acts w x = x) (k : Fin (n + 1)) (a b c d : ℤ) :
    Commute (torusWord w x k a b) (torusWord w x k c d) := by
  have h : Commute (x k) (longitude w x k) := longitude_comm hx k
  exact (((Commute.refl _).zpow_zpow a c).mul_right (h.zpow_zpow a d)).mul_left
    ((h.symm.zpow_zpow b c).mul_right ((Commute.refl _).zpow_zpow b d))

end Words

section Affine

variable {R M G : Type*} [CommRing R] [AddCommGroup M] [Module R M] [Group G] {n : ℕ}

theorem aff_mul (X X' : (Module.End R M)ˣ) (z z' : M) : aff X z * aff X' z' = aff (X * X') (z + X • z') :=
  Equiv.ext fun a => by
    show X • (X' • a + z') + z = (X * X') • a + (z + X • z')
    rw [smul_add, mul_smul]; abel

/-- The pairs of an affine map and an element of the group that gives its linear part. -/
def affGroup (r : G →* (Module.End R M)ˣ) : Subgroup (Equiv.Perm M × G) where
  carrier := {p | p.1 = aff (r p.2) (p.1 0)}
  one_mem' := Equiv.ext fun a => by show a = r 1 • a + 0; simp
  mul_mem' {p q} hp hq := Equiv.ext fun a => by
    have h : ∀ {p : Equiv.Perm M × G}, p.1 = aff (r p.2) (p.1 0) → ∀ a, p.1 a = r p.2 • a + p.1 0 := fun hp a =>
      congrArg (fun e : Equiv.Perm M => e a) hp
    show p.1 (q.1 a) = r (p.2 * q.2) • a + p.1 (q.1 0)
    rw [h hp, h hp (q.1 0), h hq a, map_mul, mul_smul, smul_add, add_assoc]
  inv_mem' {p} hp := Equiv.ext fun a => by
    have h : ∀ a, p.1 a = r p.2 • a + p.1 0 := fun a => congrArg (fun e : Equiv.Perm M => e a) hp
    show p.1⁻¹ a = r p.2⁻¹ • a + p.1⁻¹ 0
    refine p.1.injective ?_
    have h0 := h (p.1⁻¹ 0)
    rw [show p.1 (p.1⁻¹ 0) = 0 from p.1.apply_symm_apply 0] at h0
    rw [show p.1 (p.1⁻¹ a) = a from p.1.apply_symm_apply a, h (r p.2⁻¹ • a + p.1⁻¹ 0), smul_add, map_inv,
      smul_inv_smul, add_assoc, ← h0, add_zero]

/-- The value on the word `μ ^ a λ ^ b` of the cocycle with the values `z` on the strands. -/
noncomputable def torusValue (w : Word n) (X : Fin (n + 1) → (Module.End R M)ˣ) (z : Fin (n + 1) → M) (k : Fin (n + 1))
    (a b : ℤ) : M := torusWord w (fun k => aff (X k) (z k)) k a b 0

theorem torusWord_aff (r : G →* (Module.End R M)ˣ) (w : Word n) (x : Fin (n + 1) → G) (z : Fin (n + 1) → M)
    (k : Fin (n + 1)) (a b : ℤ) : torusWord w (fun k => aff (r (x k)) (z k)) k a b =
      aff (r (torusWord w x k a b)) (torusValue w (fun k => r (x k)) z k a b) := by
  have h := torusWord_mem (K := affGroup r) (x := fun k => (aff (r (x k)) (z k), x k))
    (fun k => Equiv.ext fun a => by
      show r (x k) • a + z k = r (x k) • a + (r (x k) • (0 : M) + z k)
      rw [smul_zero, zero_add]) w k a b
  have h1 := map_torusWord (MonoidHom.fst (Equiv.Perm M) G) w (fun k => (aff (r (x k)) (z k), x k)) k a b
  have h2 := map_torusWord (MonoidHom.snd (Equiv.Perm M) G) w (fun k => (aff (r (x k)) (z k), x k)) k a b
  have h3 : (torusWord w (fun k => (aff (r (x k)) (z k), x k)) k a b).1 =
      aff (r (torusWord w (fun k => (aff (r (x k)) (z k), x k)) k a b).2)
        ((torusWord w (fun k => (aff (r (x k)) (z k), x k)) k a b).1 0) := h
  rw [torusValue]
  have h1' : torusWord w (fun k => aff (r (x k)) (z k)) k a b =
      (torusWord w (fun k => (aff (r (x k)) (z k), x k)) k a b).1 := h1
  have h2' : torusWord w x k a b = (torusWord w (fun k => (aff (r (x k)) (z k), x k)) k a b).2 := h2
  rw [h1', h2']
  exact h3

/-- If `z` is a cocycle of the exterior, the core fixes its value on a trivial slope. -/
theorem torusValue_fixed (r : G →* (Module.End R M)ˣ) {w : Word n} {x : Fin (n + 1) → G} {z : Fin (n + 1) → M}
    (hx : acts w x = x) (hz : twistedBurau w (fun k => r (x k)) z = z) (k : Fin (n + 1)) {a b : ℤ} (c d : ℤ)
    (h1 : torusWord w x k a b = 1) : r (torusWord w x k c d) • torusValue w (fun k => r (x k)) z k a b =
      torusValue w (fun k => r (x k)) z k a b := by
  have hY : acts w (fun k => aff (r (x k)) (z k)) = fun k => aff (r (x k)) (z k) := by
    rw [acts_aff, map_acts r w x, hx, hz]
  have h := (torusWord_comm hY k c d a b).eq
  rw [torusWord_aff, torusWord_aff, h1, map_one, aff_mul, aff_mul] at h
  have h0 := congrArg (fun e : Equiv.Perm M => e 0) h
  simp only [aff, Equiv.coe_fn_mk, smul_zero, zero_add, one_smul] at h0
  exact add_left_cancel (h0.trans (add_comm _ _))

variable {M' : Type*} [AddCommGroup M'] [Module R M']

/-- The value of a cocycle on a word is natural in the module. -/
theorem torusValue_along (j : M →ₗ[R] M') {X : Fin (n + 1) → (Module.End R M)ˣ} {X' : Fin (n + 1) → (Module.End R M')ˣ}
    (h : ∀ k, Along j (X k) (X' k)) (w : Word n) (z : Fin (n + 1) → M) (k : Fin (n + 1)) (a b : ℤ) :
    torusValue w X' (fun k => j (z k)) k a b = j (torusValue w X z k a b) := by
  let K : Subgroup (Equiv.Perm M × Equiv.Perm M') :=
    { carrier := {p | ∀ a, p.2 (j a) = j (p.1 a)}
      one_mem' := fun _ => rfl
      mul_mem' := fun {p q} hp hq a => (congrArg p.2 (hq a)).trans (hp _)
      inv_mem' := fun {p} hp a => by
        show p.2⁻¹ (j a) = j (p.1⁻¹ a)
        rw [Equiv.Perm.inv_eq_iff_eq, hp, show p.1 (p.1⁻¹ a) = a from p.1.apply_symm_apply a] }
  have h0 := torusWord_mem (K := K) (x := fun k => (aff (X k) (z k), aff (X' k) (j (z k))))
    (fun k a => by show X' k • j a + j (z k) = j (X k • a + z k); rw [map_add, h k]) w k a b
  have h1 := map_torusWord (MonoidHom.fst (Equiv.Perm M) (Equiv.Perm M')) w
    (fun k => (aff (X k) (z k), aff (X' k) (j (z k)))) k a b
  have h2 := map_torusWord (MonoidHom.snd (Equiv.Perm M) (Equiv.Perm M')) w
    (fun k => (aff (X k) (z k), aff (X' k) (j (z k)))) k a b
  have h3 := h0 0
  rw [map_zero] at h3
  exact ((congrArg (fun e : Equiv.Perm M' => e 0) h2).trans h3).trans
    (congrArg (fun e : Equiv.Perm M => j (e 0)) h1).symm

end Affine

section Complex

variable {R A G : Type*} [CommRing R] [AddCommGroup A] [Module R A] [Group G] {n : ℕ} {J : Type*}

/-- An endomorphism of `A` acts on the linear maps to `A`. -/
def postHom (R A C : Type*) [CommRing R] [AddCommGroup A] [Module R A] [AddCommGroup C] [Module R C] :
    Module.End R A →* Module.End R (C →ₗ[R] A) where
  toFun f :=
    { toFun := fun l => f ∘ₗ l
      map_add' := fun _ _ => LinearMap.ext fun _ => map_add f _ _
      map_smul' := fun _ _ => LinearMap.ext fun _ => map_smul f _ _ }
  map_one' := rfl
  map_mul' _ _ := rfl

/-- The action of the group on the linear maps from the cochains of degree one to `A`. -/
def postRep (r : G →* (Module.End R A)ˣ) (n : ℕ) : G →* (Module.End R ((Fin (n + 1) → A) →ₗ[R] A))ˣ :=
  (Units.map (postHom R A (Fin (n + 1) → A))).comp r

theorem postRep_apply (r : G →* (Module.End R A)ˣ) (g : G) (l : (Fin (n + 1) → A) →ₗ[R] A) (z : Fin (n + 1) → A) :
    (postRep r n g • l) z = r g • l z := rfl

theorem eval_along (r : G →* (Module.End R A)ˣ) (g : G) (z : Fin (n + 1) → A) :
    Along (LinearMap.applyₗ (R := R) (M₂ := A) z) (postRep r n g) (r g) := fun _ => rfl

/-- The value of a cochain on the relations of the strands `1, …, n`. -/
def relators (w : Word n) (X : Fin (n + 1) → (Module.End R A)ˣ) : (Fin (n + 1) → A) →ₗ[R] Fin n → A :=
  LinearMap.funLeft R A Fin.succ ∘ₗ (LinearMap.id - twistedBurau w X)

theorem relators_apply (w : Word n) (X : Fin (n + 1) → (Module.End R A)ˣ) (z : Fin (n + 1) → A) (i : Fin n) :
    relators w X z i = z i.succ - twistedBurau w X z i.succ := rfl

variable {w : Word n} {x : Fin (n + 1) → G} (F : Filling w x J) (r : G →* (Module.End R A)ˣ)

/-- **The value of a cochain on the slope** of a filled component, as a linear map. -/
noncomputable def slopeValue (j : J) : (Fin (n + 1) → A) →ₗ[R] A :=
  torusValue w (fun k => postRep r n (x k)) (fun k => LinearMap.proj k) (F.strand j) (F.p j) (F.q j)

theorem slopeValue_apply (j : J) (z : Fin (n + 1) → A) :
    slopeValue F r j z = torusValue w (fun k => r (x k)) z (F.strand j) (F.p j) (F.q j) :=
  (torusValue_along (LinearMap.applyₗ (R := R) (M₂ := A) z) (fun k => eval_along r (x k) z) w _ _ _ _).symm

/-- The slopes take coboundaries to zero. -/
theorem slopeValue_coboundary (j : J) (a : A) : slopeValue F r j (fun k => a - r (x k) • a) = 0 := by
  have h0 : torusValue w (fun k => r (x k)) (fun _ => (0 : A)) (F.strand j) (F.p j) (F.q j) = 0 :=
    torusValue_along (0 : A →ₗ[R] A) (X := fun k => r (x k)) (X' := fun k => r (x k))
      (fun k a => (smul_zero _).symm) w (fun _ => 0) _ _ _
  have h1 : (fun k => aff (r (x k)) (a - r (x k) • a)) =
      fun k => MulAut.conj (Equiv.addRight a) (aff (r (x k)) 0) := funext fun k => Equiv.ext fun b => by
    show r (x k) • b + (a - r (x k) • a) = r (x k) • (b + -a) + 0 + a
    rw [smul_add, smul_neg]; abel
  have h2 : torusWord w (fun k => MulAut.conj (Equiv.addRight a) (aff (r (x k)) 0)) (F.strand j) (F.p j) (F.q j) =
      MulAut.conj (Equiv.addRight a) (torusWord w (fun k => aff (r (x k)) 0) (F.strand j) (F.p j) (F.q j)) :=
    map_torusWord (MulAut.conj (Equiv.addRight a)).toMonoidHom w (fun k => aff (r (x k)) 0) _ _ _
  rw [slopeValue_apply, torusValue, h1, h2, torusWord_aff,
    show torusWord w x (F.strand j) (F.p j) (F.q j) = 1 from F.slope_eq j, h0, map_one]
  show (1 : (Module.End R A)ˣ) • ((0 : A) + -a) + 0 + a = 0
  simp

/-- The linear functions of the values on the relations. -/
def relatorFunctions (w : Word n) (X : Fin (n + 1) → (Module.End R A)ˣ) : Submodule R ((Fin (n + 1) → A) →ₗ[R] A) :=
  LinearMap.range (LinearMap.lcomp R A (relators w X))

variable (w x) in
theorem relatorFunctions_le (g : G) : relatorFunctions w (fun k => r (x k)) ≤
    (relatorFunctions w fun k => r (x k)).comap (postRep r n g : Module.End R ((Fin (n + 1) → A) →ₗ[R] A)) := by
  rintro _ ⟨N, rfl⟩
  exact ⟨(r g : Module.End R A) ∘ₗ N, rfl⟩

variable (w x) in
/-- The action on the linear functions of a cochain, up to functions of its values on the relations. -/
def quotientRep : G →* (Module.End R (((Fin (n + 1) → A) →ₗ[R] A) ⧸ relatorFunctions w fun k => r (x k)))ˣ :=
  MonoidHom.toHomUnits
    { toFun := fun g => Submodule.mapQ _ _ (postRep r n g : Module.End R _) (relatorFunctions_le w x r g)
      map_one' := by
        refine LinearMap.ext fun v => ?_
        obtain ⟨l, rfl⟩ := Submodule.mkQ_surjective _ v
        exact congrArg (Submodule.mkQ _) (show (postRep r n 1 : Module.End R _) l = l by rw [map_one]; rfl)
      map_mul' := fun g g' => by
        refine LinearMap.ext fun v => ?_
        obtain ⟨l, rfl⟩ := Submodule.mkQ_surjective _ v
        exact congrArg (Submodule.mkQ _) (show (postRep r n (g * g') : Module.End R _) l =
          (postRep r n g : Module.End R _) ((postRep r n g' : Module.End R _) l) by rw [map_mul]; rfl) }

/-- **The three-cell.** For each filled component, `(1 - c) σ(z)` is a linear function of the values of the cochain `z`
on the relations, where `σ(z)` is the value on the slope and `c` the core. -/
theorem exists_threeCell_apply (hx : acts w x = x) (j : J) : ∃ N : (Fin n → A) →ₗ[R] A,
    ∀ z, slopeValue F r j z - r (F.core j) • slopeValue F r j z = N (relators w (fun k => r (x k)) z) := by
  let X : Fin (n + 1) → (Module.End R A)ˣ := fun k => r (x k)
  have hX : acts w X = X := by rw [show X = fun k => r (x k) from rfl, map_acts r w x, hx]
  let S := relatorFunctions w X
  have hq : ∀ g, Along S.mkQ (postRep r n g) (quotientRep w x r g) := fun g l => rfl
  have hB : ∀ k, twistedBurau w (fun k => postRep r n (x k)) (fun k => LinearMap.proj k) k =
      (LinearMap.proj k : (Fin (n + 1) → A) →ₗ[R] A) ∘ₗ twistedBurau w X := fun k => LinearMap.ext fun z =>
    (congrFun (twistedBurau_along (j := LinearMap.applyₗ (R := R) (M₂ := A) z) (fun k => eval_along r (x k) z) w
      fun k => LinearMap.proj k) k).symm
  have hS : ∀ k, (LinearMap.proj k : (Fin (n + 1) → A) →ₗ[R] A) ∘ₗ twistedBurau w X - LinearMap.proj k ∈ S := by
    refine Fin.cases ?_ fun i => ?_
    · refine ⟨(X 0 : Module.End R A) ∘ₗ bdryLin fun i : Fin n => X i.succ, LinearMap.ext fun z => ?_⟩
      have h1 : bdryLin X (z - twistedBurau w X z) = 0 := by
        have h2 := bdry_twistedBurau w X z
        rw [hX] at h2
        rw [map_sub]; exact sub_eq_zero.2 h2.symm
      have h3 : (z 0 - twistedBurau w X z 0) + X 0 • bdry (fun i : Fin n => X i.succ) (relators w X z) = 0 := h1
      show X 0 • bdry (fun i : Fin n => X i.succ) (relators w X z) = twistedBurau w X z 0 - z 0
      rw [← neg_sub (z 0)]; exact eq_neg_of_add_eq_zero_right h3
    · refine ⟨-LinearMap.proj i, LinearMap.ext fun z => ?_⟩
      show -(relators w X z i) = twistedBurau w X z i.succ - z i.succ
      rw [relators_apply, neg_sub]
  have hfix := torusValue_fixed (quotientRep w x r) hx (z := fun k => S.mkQ (LinearMap.proj k))
    ((twistedBurau_along (j := S.mkQ) (fun k => hq (x k)) w _).trans (funext fun k => by
      rw [hB]; exact (Submodule.Quotient.eq S).2 (hS k))) (F.strand j) (F.r j) (F.s j) (F.slope_eq j)
  rw [torusValue_along S.mkQ fun k => hq (x k)] at hfix
  have h4 : S.mkQ (postRep r n (F.core j) • slopeValue F r j) = S.mkQ (slopeValue F r j) := hfix
  obtain ⟨N, hN⟩ := (Submodule.Quotient.eq S).1 h4.symm
  exact ⟨N, fun z => (LinearMap.congr_fun hN z).symm⟩

/-- **The second map** of the cochain complex: the values on the relations and on the slopes. -/
noncomputable def secondMap : (Fin (n + 1) → A) →ₗ[R] (Fin n → A) × (J → A) :=
  (relators w fun k => r (x k)).prod (LinearMap.pi (slopeValue F r))

/-- **The third map** of the cochain complex, for the part `N` of the boundary of the three-cells in the exterior. -/
noncomputable def thirdMap (N : (Fin n → A) →ₗ[R] J → A) : (Fin n → A) × (J → A) →ₗ[R] J → A :=
  (LinearMap.pi fun j => (LinearMap.id - (r (F.core j) : Module.End R A)) ∘ₗ LinearMap.proj j) ∘ₗ LinearMap.snd R _ _ -
    N ∘ₗ LinearMap.fst R _ _

theorem thirdMap_apply (N : (Fin n → A) →ₗ[R] J → A) (u : Fin n → A) (v : J → A) (j : J) :
    thirdMap F r N (u, v) j = v j - r (F.core j) • v j - N u j := rfl

/-- The composite of the first two maps is zero. -/
theorem secondMap_first (hx : acts w x = x) (a : A) : secondMap F r (cobLin (fun k => r (x k)) a) = 0 := by
  refine Prod.ext (funext fun i => ?_) (funext fun j => slopeValue_coboundary F r j a)
  show relators w (fun k => r (x k)) (fun k => a - r (x k) • a) i = 0
  rw [relators_apply, twistedBurau_coboundary, map_acts r w x, hx, sub_self]

/-- **The complex exists**: there is a map `N` for which the composite of the last two maps is zero. -/
theorem exists_threeCell (hx : acts w x = x) :
    ∃ N : (Fin n → A) →ₗ[R] J → A, thirdMap F r N ∘ₗ secondMap F r = 0 := by
  choose N hN using exists_threeCell_apply F r hx
  exact ⟨LinearMap.pi N, LinearMap.ext fun z => funext fun j => sub_eq_zero.2 (hN j z)⟩

section Det

variable [Module.Free R A] [Module.Finite R A] {W : Type*} [AddCommGroup W] [Module R W] [Module.Free R W]
  [Module.Finite R W]

/-- The determinant of a block triangular map. -/
theorem det_of_snd {f : A × W →ₗ[R] A × W} (α : A →ₗ[R] A) (β : W →ₗ[R] A) (γ : W →ₗ[R] W)
    (h : ∀ a w, f (a, w) = (α a + β w, γ w)) : LinearMap.det f = LinearMap.det α * LinearMap.det γ := by
  let s : A × W →ₗ[R] A × W := (LinearMap.fst R A W + β ∘ₗ LinearMap.snd R A W).prod (LinearMap.snd R A W)
  have hs : LinearMap.det s = 1 := by
    rw [det_pivot_fst s (LinearEquiv.refl R A) fun c => by simp [s], LinearEquiv.refl_toLinearMap, LinearMap.det_id,
      one_mul, ← LinearMap.det_id (M := W)]
    congr 1
    exact LinearMap.ext fun w => by simp [s]
  have hf : f = LinearMap.prodMap LinearMap.id γ ∘ₗ s ∘ₗ LinearMap.prodMap α LinearMap.id :=
    LinearMap.ext fun p => (h p.1 p.2).trans (by simp [s])
  rw [hf, LinearMap.det_comp, LinearMap.det_comp, hs, LinearMap.det_prodMap, LinearMap.det_prodMap, LinearMap.det_id,
    LinearMap.det_id]
  ring

/-- The determinant of a block triangular map. -/
theorem det_of_fst {f : A × W →ₗ[R] A × W} (α : A →ₗ[R] A) (δ : A →ₗ[R] W) (γ : W →ₗ[R] W)
    (h : ∀ a w, f (a, w) = (α a, δ a + γ w)) : LinearMap.det f = LinearMap.det α * LinearMap.det γ := by
  let s : A × W →ₗ[R] A × W := (LinearMap.fst R A W).prod (δ ∘ₗ LinearMap.fst R A W + LinearMap.snd R A W)
  have hs : LinearMap.det s = 1 := by
    rw [det_pivot_fst s (LinearEquiv.refl R A) fun c => by simp [s], LinearEquiv.refl_toLinearMap, LinearMap.det_id,
      one_mul, ← LinearMap.det_id (M := W)]
    congr 1
    exact LinearMap.ext fun w => by simp [s]
  have hf : f = LinearMap.prodMap α LinearMap.id ∘ₗ s ∘ₗ LinearMap.prodMap LinearMap.id γ :=
    LinearMap.ext fun p => (h p.1 p.2).trans (by simp [s])
  rw [hf, LinearMap.det_comp, LinearMap.det_comp, hs, LinearMap.det_prodMap, LinearMap.det_prodMap, LinearMap.det_id,
    LinearMap.det_id]
  ring

variable [Fintype J]

/-- **The map `δ + h`** from the even part `A × (A ^ n × A ^ J)` of the complex to the odd part `A ^ (n + 1) × A ^ J`.
The odd part is written with the coordinate of the strand `0` first. -/
noncomputable def evenToOdd (N : (Fin n → A) →ₗ[R] J → A) (h : (Fin n → A) × (J → A) →ₗ[R] Fin (n + 1) → A) :
    A × ((Fin n → A) × (J → A)) →ₗ[R] A × ((Fin n → A) × (J → A)) :=
  let c := (cobLin fun k => r (x k)) ∘ₗ LinearMap.fst R A _ + h ∘ₗ LinearMap.snd R A _
  (LinearMap.proj 0 ∘ₗ c).prod ((LinearMap.funLeft R A Fin.succ ∘ₗ c).prod (thirdMap F r N ∘ₗ LinearMap.snd R A _))

/-- **The torsion of the chain complex of the surgery.** Let `h` and `h'` be a contraction of the complex in the degree
two: `δ h + h' δ = 1`. Then `det (δ + h) · det (1 - B)₀₀ = det (1 - X₀) · ∏ⱼ det (1 - cⱼ)`. -/
theorem det_surgeryComplex (hx : acts w x = x) (N : (Fin n → A) →ₗ[R] J → A)
    (h : (Fin n → A) × (J → A) →ₗ[R] Fin (n + 1) → A) (h' : (J → A) →ₗ[R] (Fin n → A) × (J → A))
    (hh : secondMap F r ∘ₗ h + h' ∘ₗ thirdMap F r N = LinearMap.id) :
    LinearMap.det (evenToOdd F r N h) * reducedDet w (fun k => r (x k)) =
      LinearMap.det (1 - (r (x 0) : Module.End R A)) * ∏ j, LinearMap.det (1 - (r (F.core j) : Module.End R A)) := by
  let W := (Fin n → A) × (J → A)
  let ρ : (Fin (n + 1) → A) →ₗ[R] Fin n → A := relators w fun k => r (x k)
  let e : A →ₗ[R] Fin (n + 1) → A := LinearMap.single R (fun _ => A) 0
  let t : (Fin n → A) →ₗ[R] Fin (n + 1) → A := LinearMap.pi (Fin.cons 0 fun i => LinearMap.proj i)
  have het : ∀ z : Fin (n + 1) → A, e (z 0) + t (fun i => z i.succ) = z := fun z => funext fun k => by
    refine Fin.cases ?_ (fun i => ?_) k
    · simp [e, t]
    · simp [e, t]
  -- the relations as a map of the odd part
  let Ψ : A × W →ₗ[R] A × W := (LinearMap.fst R A W).prod
    ((ρ ∘ₗ (e ∘ₗ LinearMap.fst R A W + t ∘ₗ LinearMap.fst R _ _ ∘ₗ LinearMap.snd R A W)).prod
      (LinearMap.snd R _ _ ∘ₗ LinearMap.snd R A W))
  have hΨ : LinearMap.det Ψ = reducedDet w fun k => r (x k) := by
    rw [det_of_fst LinearMap.id ((ρ ∘ₗ e).prod 0) (LinearMap.prodMap (ρ ∘ₗ t) LinearMap.id) fun a p => by
      refine Prod.ext rfl (Prod.ext ?_ ?_)
      · exact map_add ρ _ _
      · exact (zero_add _).symm, LinearMap.det_id, one_mul, LinearMap.det_prodMap, LinearMap.det_id, mul_one]
    rfl
  -- the last map with the relations kept
  let g : W →ₗ[R] W := (LinearMap.fst R _ _).prod (thirdMap F r N)
  have hg : LinearMap.det g = ∏ j, LinearMap.det (1 - (r (F.core j) : Module.End R A)) := by
    rw [det_of_fst LinearMap.id (-N)
      (LinearMap.pi fun j => (1 - (r (F.core j) : Module.End R A)) ∘ₗ LinearMap.proj j) fun u v => by
        refine Prod.ext rfl (funext fun j => ?_)
        show v j - r (F.core j) • v j - N u j = -N u j + (v j - r (F.core j) • v j)
        abel, LinearMap.det_id, one_mul, LinearMap.det_pi]
  let s : W →ₗ[R] W := (LinearMap.fst R _ _ - LinearMap.fst R _ _ ∘ₗ h' ∘ₗ LinearMap.snd R _ _).prod (LinearMap.snd R _ _)
  have hs : LinearMap.det s = 1 := by
    rw [det_of_snd LinearMap.id (-(LinearMap.fst R _ _ ∘ₗ h')) LinearMap.id fun u y =>
      Prod.ext (sub_eq_add_neg _ _) rfl, LinearMap.det_id, LinearMap.det_id, one_mul]
  have key : LinearMap.det (Ψ ∘ₗ evenToOdd F r N h) =
      LinearMap.det (1 - (r (x 0) : Module.End R A)) * LinearMap.det (s ∘ₗ g) := by
    refine det_of_snd _ (LinearMap.proj 0 ∘ₗ h) _ fun a p => Prod.ext rfl (Prod.ext ?_ rfl)
    have h1 : ρ (cobLin (fun k => r (x k)) a) = 0 := congrArg Prod.fst (secondMap_first F r hx a)
    have h2 : ρ (h p) + (h' (thirdMap F r N p)).1 = p.1 := congrArg Prod.fst (LinearMap.congr_fun hh p)
    show ρ (e ((cobLin (fun k => r (x k)) a + h p) 0) + t fun i => (cobLin (fun k => r (x k)) a + h p) i.succ) =
      p.1 - (h' (thirdMap F r N p)).1
    rw [het, map_add, h1, zero_add]
    exact eq_sub_of_add_eq h2
  rw [LinearMap.det_comp, LinearMap.det_comp, hΨ, hs, hg, one_mul] at key
  rw [mul_comm, key]

omit [Fintype J] in
/-- **A contraction in the degree two exists** when `det (1 - B)₀₀` and the numbers `det (1 - cⱼ)` are units. -/
theorem exists_contraction (N : (Fin n → A) →ₗ[R] J → A) (hN : thirdMap F r N ∘ₗ secondMap F r = 0)
    (hw : IsUnit (reducedDet w fun k => r (x k)))
    (hc : ∀ j, IsUnit (LinearMap.det (1 - (r (F.core j) : Module.End R A)))) :
    ∃ (h : (Fin n → A) × (J → A) →ₗ[R] Fin (n + 1) → A) (h' : (J → A) →ₗ[R] (Fin n → A) × (J → A)),
      secondMap F r ∘ₗ h + h' ∘ₗ thirdMap F r N = LinearMap.id := by
  let t : (Fin n → A) →ₗ[R] Fin (n + 1) → A := LinearMap.pi (Fin.cons 0 fun i => LinearMap.proj i)
  obtain ⟨m, hm⟩ : IsUnit (relators w (fun k => r (x k)) ∘ₗ t : Module.End R (Fin n → A)) :=
    (LinearMap.isUnit_iff_isUnit_det _).2 hw
  have hu : ∀ j, ∃ c : (Module.End R A)ˣ, (c : Module.End R A) = 1 - (r (F.core j) : Module.End R A) := fun j =>
    (LinearMap.isUnit_iff_isUnit_det _).2 (hc j)
  choose c hc' using hu
  have hm' : ∀ u, relators w (fun k => r (x k)) (t ((m⁻¹ : (Module.End R (Fin n → A))ˣ) • u)) = u := fun u => by
    have := smul_inv_smul m u
    rwa [Units.smul_def m, hm] at this
  have hcc : ∀ (j : J) (a : A), (c j)⁻¹ • a - r (F.core j) • (c j)⁻¹ • a = a := fun j a => by
    have := smul_inv_smul (c j) a
    rwa [Units.smul_def (c j), hc'] at this
  have hc0 : ∀ (j : J) (a : A), a - r (F.core j) • a = 0 → a = 0 := fun j a ha => by
    have h1 : c j • a = 0 := by rw [Units.smul_def (c j), hc']; exact ha
    exact (smul_eq_zero_iff_eq (c j)).1 h1
  let h' : (J → A) →ₗ[R] (Fin n → A) × (J → A) :=
    LinearMap.inr R _ _ ∘ₗ LinearMap.pi fun j => ((c j)⁻¹ : (Module.End R A)ˣ).val ∘ₗ LinearMap.proj j
  let q : (Fin n → A) × (J → A) →ₗ[R] (Fin n → A) × (J → A) := LinearMap.id - h' ∘ₗ thirdMap F r N
  have h3 : ∀ y, thirdMap F r N (h' y) = y := fun y => funext fun j => by
    show (c j)⁻¹ • y j - r (F.core j) • (c j)⁻¹ • y j - N 0 j = y j
    rw [hcc, map_zero]; exact sub_zero _
  have hq : ∀ p, thirdMap F r N (q p) = 0 := fun p => by
    show thirdMap F r N (p - h' (thirdMap F r N p)) = 0
    rw [map_sub, h3, sub_self]
  let h := t ∘ₗ (m⁻¹ : (Module.End R (Fin n → A))ˣ).val ∘ₗ LinearMap.fst R _ _ ∘ₗ q
  refine ⟨h, h', LinearMap.ext fun p => ?_⟩
  have h1 : (secondMap F r (h p) - q p).1 = 0 := sub_eq_zero.2 (hm' (q p).1)
  have h2 : thirdMap F r N (secondMap F r (h p) - q p) = 0 := by
    rw [map_sub, hq, sub_zero]; exact LinearMap.congr_fun hN _
  have h4 : (secondMap F r (h p) - q p).2 = 0 := funext fun j => hc0 j _ (by
    have h5 := congrFun h2 j
    rw [← Prod.mk.eta (p := secondMap F r (h p) - q p), h1, thirdMap_apply, map_zero] at h5
    exact (sub_zero _).symm.trans h5)
  have h6 : secondMap F r (h p) = q p := sub_eq_zero.1 (Prod.ext h1 h4)
  show secondMap F r (h p) + h' (thirdMap F r N p) = p
  rw [h6]; exact sub_add_cancel _ _

end Det

end Complex

section RationalFunctions

open OneLoopTorsion

variable {k G : Type*} [CommRing k] [IsDomain k] [Group G] {n : ℕ} {J : Type*} [Fintype J]

/-- **The torsion polynomial is the torsion of the chain complex** with coefficients `t ^ φ Ad ρ`: for every contraction
the determinant of `δ + h` is the inverse of `surgeryTorsion`. -/
theorem surgeryTorsion_mul_det {w : Word n} {x : Fin (n + 1) → G} (hx : acts w x = x) (F : Filling w x J)
    (ρ : G →* SL2 k) (φ : G →* Multiplicative ℤ) (h0 : φ (x 0) ≠ 1) (hc : ∀ j, φ (F.core j) ≠ 1)
    (N : (Fin n → Fin 3 → RatFunc k) →ₗ[RatFunc k] J → Fin 3 → RatFunc k)
    (h : (Fin n → Fin 3 → RatFunc k) × (J → Fin 3 → RatFunc k) →ₗ[RatFunc k] Fin (n + 1) → Fin 3 → RatFunc k)
    (h' : (J → Fin 3 → RatFunc k) →ₗ[RatFunc k] (Fin n → Fin 3 → RatFunc k) × (J → Fin 3 → RatFunc k))
    (hh : secondMap F (adjointRep (tPower φ) ((SL2.map (algebraMap k (RatFunc k))).comp ρ)) ∘ₗ h +
      h' ∘ₗ thirdMap F (adjointRep (tPower φ) ((SL2.map (algebraMap k (RatFunc k))).comp ρ)) N = LinearMap.id) :
    surgeryTorsion F ρ φ * LinearMap.det (evenToOdd F
      (adjointRep (tPower φ) ((SL2.map (algebraMap k (RatFunc k))).comp ρ)) N h) = 1 := by
  have h1 := det_surgeryComplex F _ hx N h h' hh
  have hD : surgeryDenominator F (tPower φ) ((SL2.map (algebraMap k (RatFunc k))).comp ρ) ≠ 0 :=
    mul_ne_zero (det_tPower_ne_zero h0 ρ) (Finset.prod_ne_zero_iff.2 fun j _ => det_tPower_ne_zero (hc j) ρ)
  rw [surgeryTorsion_eq, div_mul_eq_mul_div, mul_comm]
  exact (congrArg (· / _) h1).trans (div_self hD)

end RationalFunctions

end TwistedTorsion
