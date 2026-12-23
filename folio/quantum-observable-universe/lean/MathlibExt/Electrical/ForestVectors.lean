import MathlibExt.Electrical.ElectricalBigCell

/-!
# The vectors of the partitions of the vertices of a network

An edge between `a` and `b` of conductance `t` acts on the exterior algebra of the voltages and
currents as `1 + t D a b`. The operators `D a b` commute, and `D a b z` depends only on the classes of
`a` and `b` for the equivalence relation `Kill z`.

For an idempotent map `f` of the vertices, `can f l z` applies `D x (f x)` for all `x` in `l` with
`f x ≠ x`. It joins every vertex `x` to the vertex `f x` that represents its class. `can_join`: the
operator `D b c` joins two classes.
-/

namespace MathlibExt.Electrical.Response

open ExteriorAlgebra Contraction

section General

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

theorem der_commute {a b : M} {φ ψ : Module.Dual R M} (h1 : φ b = 0) (h2 : ψ a = 0) :
    Commute (der a φ) (der b ψ) := LinearMap.ext fun x => by
  change der a φ (der b ψ x) = der b ψ (der a φ x)
  have h : ctr φ (ctr ψ x) = -ctr ψ (ctr φ x) := LinearMap.congr_fun (ctr_mul_comm φ ψ) x
  rw [der_apply b, der_ι_mul, h1, zero_smul, zero_add, der_apply a φ (ctr ψ x), der_apply a φ x,
    der_ι_mul, h2, zero_smul, zero_add, der_apply, h, mul_neg, mul_neg, ι_mul_ι_mul, neg_neg]

theorem ctr_der {a : M} {φ χ : Module.Dual R M} (h : χ a = 0) (x : ExteriorAlgebra R M) :
    ctr χ (der a φ x) = der a φ (ctr χ x) := by
  have h' : ctr χ (ctr φ x) = -ctr φ (ctr χ x) := LinearMap.congr_fun (ctr_mul_comm χ φ) x
  rw [der_apply, ctr_ι_mul, h, zero_smul, zero_sub, h', mul_neg, neg_neg, der_apply]

theorem der_ι_mul' {a b : M} {φ : Module.Dual R M} (h : φ b = 0) (x : ExteriorAlgebra R M) :
    der a φ (ι R b * x) = ι R b * der a φ x := by rw [der_ι_mul, h, zero_smul, zero_add]

theorem mul_congr_of_commute {G : Type*} [Monoid G] {a e e' p p' : G} (h : a * e = a * e')
    (hc : Commute a e') (hp : a * p = a * p') : a * (e * p) = a * (e' * p') := by
  rw [← mul_assoc, h, hc.eq, mul_assoc, hp, ← mul_assoc, ← hc.eq, mul_assoc]

theorem mul_congr_of_commute' {G : Type*} [Monoid G] {a e e' p q : G} (h : a * e = a * e')
    (hc : Commute a e') (hp : a * p = q) : a * (e * p) = e' * q := by
  rw [← mul_assoc, h, hc.eq, mul_assoc, hp]

end General

variable {R : Type*} [CommRing R] {V : Type*} [DecidableEq V]

/-- The voltage of a vertex. -/
def volt (R : Type*) [CommRing R] {V : Type*} (x : V) : Module.Dual R (State R V) :=
  LinearMap.proj x ∘ₗ LinearMap.fst R _ _

/-- The current of a vertex. -/
def curr (R : Type*) [CommRing R] {V : Type*} (x : V) : Module.Dual R (State R V) :=
  LinearMap.proj x ∘ₗ LinearMap.snd R _ _

/-- The voltage difference. -/
def dv (R : Type*) [CommRing R] {V : Type*} (a b : V) : Module.Dual R (State R V) :=
  volt R a - volt R b

/-- The current from `a` to `b`. -/
def dc (R : Type*) [CommRing R] {V : Type*} [DecidableEq V] (a b : V) : State R V :=
  (0, unitVec R a - unitVec R b)

/-- The operator of an edge. -/
def D (R : Type*) [CommRing R] {V : Type*} [DecidableEq V] (a b : V) :
    Module.End R (ExteriorAlgebra R (State R V)) := der (dc R a b) (dv R a b)

theorem dv_dc (a b c d : V) : dv R a b (dc R c d) = 0 := by
  change (0 : R) - 0 = 0; exact sub_zero _

theorem D_commute (a b c d : V) : Commute (D R a b) (D R c d) := der_commute (dv_dc _ _ _ _) (dv_dc _ _ _ _)

omit [DecidableEq V] in
theorem dv_add (a b c : V) : dv R a b + dv R b c = dv R a c := by rw [dv, dv, dv]; abel

theorem dc_add (a b c : V) : dc R a b + dc R b c = dc R a c := by
  rw [dc, dc, dc, Prod.mk_add_mk, add_zero]; congr 1; abel

omit [DecidableEq V] in
theorem dv_neg (a b : V) : -dv R a b = dv R b a := by rw [dv, dv]; abel

theorem dc_neg (a b : V) : -dc R a b = dc R b a := by
  rw [dc, dc, Prod.neg_mk, neg_zero]; congr 1; abel

theorem D_symm (a b : V) : D R a b = D R b a := LinearMap.ext fun x => by
  rw [D, D, der_apply, der_apply, ← dv_neg, ← dc_neg, map_neg, ← neg_one_smul R (dv R b a), ctr_smul,
    LinearMap.smul_apply, neg_mul, mul_smul_comm, neg_one_smul, neg_neg]

/-- `a` and `b` are in the same class of `z`. -/
def Kill (z : ExteriorAlgebra R (State R V)) (a b : V) : Prop :=
  ctr (dv R a b) z = 0 ∧ ι R (dc R a b) * z = 0

variable {z : ExteriorAlgebra R (State R V)} {a b c d : V}

theorem Kill.refl (z : ExteriorAlgebra R (State R V)) (a : V) : Kill z a a := by
  constructor
  · rw [dv, sub_self, ctr, map_zero, LinearMap.zero_apply]
  · rw [dc, sub_self]; change ι R 0 * z = 0; rw [map_zero, zero_mul]

theorem Kill.symm (h : Kill z a b) : Kill z b a := by
  constructor
  · rw [← dv_neg, ← neg_one_smul R (dv R a b), ctr_smul, LinearMap.smul_apply, h.1, smul_zero]
  · rw [← dc_neg, map_neg, neg_mul, h.2, neg_zero]

theorem Kill.trans (h : Kill z a b) (h' : Kill z b c) : Kill z a c := by
  constructor
  · rw [← dv_add a b c, ctr_add, LinearMap.add_apply, h.1, h'.1, add_zero]
  · rw [← dc_add a b c, map_add, add_mul, h.2, h'.2, add_zero]

theorem Kill.D (h : Kill z a b) (c d : V) : Kill (D R c d z) a b := by
  constructor
  · rw [Response.D, ctr_der (dv_dc _ _ _ _), h.1, map_zero]
  · rw [Response.D, ← der_ι_mul' (dv_dc _ _ _ _), h.2, map_zero]

theorem kill_D (z : ExteriorAlgebra R (State R V)) (a b : V) : Kill (D R a b z) a b := by
  constructor
  · rw [D, ctr_der (dv_dc _ _ _ _), der_apply,
      show ctr (dv R a b) (ctr (dv R a b) z) = 0 from LinearMap.congr_fun (ctr_mul_self _) z, mul_zero]
  · rw [D, der_apply, ← mul_assoc, ι_sq_zero, zero_mul]

theorem Kill.D_eq_zero (h : Kill z a b) : Response.D R a b z = 0 := by
  rw [Response.D, der_apply, h.1, mul_zero]

theorem Kill.D_congr_left (h : Kill z a b) (c : V) : Response.D R a c z = Response.D R b c z := by
  have h1 : ctr (dv R a c) z = ctr (dv R b c) z := by
    rw [← dv_add a b c, ctr_add, LinearMap.add_apply, h.1, zero_add]
  have h2 : ι R (dc R a b) * ctr (dv R b c) z = 0 := by
    have := ctr_ι_mul (dv R b c) (dc R a b) z
    rw [h.2, map_zero, dv_dc, zero_smul, zero_sub] at this
    exact neg_eq_zero.mp this.symm
  rw [Response.D, Response.D, der_apply, der_apply, h1, ← dc_add a b c, map_add, add_mul, h2, zero_add]

theorem Kill.D_congr (h : Kill z a b) (h' : Kill z c d) :
    Response.D R a c z = Response.D R b d z := by
  rw [h.D_congr_left, D_symm, h'.D_congr_left, D_symm]

/-! ## The vector of a partition -/

/-- The edge from `x` to the representative `f x`. -/
def E (R : Type*) [CommRing R] {V : Type*} [DecidableEq V] (f : V → V) (x : V) :
    Module.End R (ExteriorAlgebra R (State R V)) := if f x = x then 1 else D R x (f x)

/-- The operators of all `x` in the list `l`. -/
def can (R : Type*) [CommRing R] {V : Type*} [DecidableEq V] (f : V → V) (l : List V) :
    Module.End R (ExteriorAlgebra R (State R V)) := (l.map (E R f)).prod

/-- The class of `b` is joined to the class of `c`. -/
def join (f : V → V) (b c : V) (x : V) : V := if f x = b then c else f x

theorem can_cons (f : V → V) (x : V) (l : List V) : can R f (x :: l) = E R f x * can R f l := by
  rw [can, List.map_cons, List.prod_cons, can]

theorem commute_E (a b : V) (f : V → V) (x : V) : Commute (D R a b) (E R f x) := by
  rw [E]; split_ifs
  · exact Commute.one_right _
  · exact D_commute _ _ _ _

theorem commute_can (a b : V) (f : V → V) : ∀ l, Commute (D R a b) (can R f l)
  | [] => by rw [can, List.map_nil, List.prod_nil]; exact Commute.one_right _
  | x :: l => by rw [can_cons]; exact (commute_E a b f x).mul_right (commute_can a b f l)

theorem D_mul_congr (a b c : V) : D R b c * D R a b = D R b c * D R a c := by
  rw [(D_commute b c a b).eq, (D_commute b c a c).eq]
  refine LinearMap.ext fun z => ?_
  exact (Kill.refl _ a).D_congr (kill_D z b c)

variable {f : V → V}

theorem D_mul_E_join (hc : f c = c) (hbc : b ≠ c) {x : V} (hx : x ≠ b) :
    D R b c * E R f x = D R b c * E R (join f b c) x := by
  by_cases h : f x = b
  · have hxc : c ≠ x := by rintro rfl; exact hbc (h.symm.trans hc)
    rw [E, E, join, if_pos h, h, if_neg hx.symm, if_neg hxc]
    exact D_mul_congr x b c
  · rw [E, E, join, if_neg h]

theorem D_mul_can_join (hc : f c = c) (hbc : b ≠ c) {l : List V} (h : b ∉ l) :
    D R b c * can R f l = D R b c * can R (join f b c) l := by
  induction l with
  | nil => rw [can, can, List.map_nil, List.map_nil]
  | cons x l ih =>
    have h1 : x ≠ b := fun h' => h (h' ▸ List.mem_cons_self)
    have h2 := ih fun h' => h (List.mem_cons_of_mem x h')
    rw [can_cons, can_cons]
    exact mul_congr_of_commute (D_mul_E_join hc hbc h1) (commute_E b c _ x) h2

/-- **Two classes are joined.** -/
theorem can_join (hb : f b = b) (hc : f c = c) (hbc : b ≠ c) {l : List V} (hl : l.Nodup) (h : b ∈ l) :
    D R b c * can R f l = can R (join f b c) l := by
  induction l with
  | nil => exact absurd h List.not_mem_nil
  | cons x l ih =>
    obtain ⟨h1, h2⟩ := List.nodup_cons.mp hl
    rw [can_cons, can_cons]
    by_cases hx : x = b
    · have e1 : E R f x = 1 := by rw [E, if_pos (by rw [hx, hb])]
      have e2 : E R (join f b c) x = D R b c := by
        rw [E, join, hx, if_pos hb, if_neg hbc.symm]
      rw [e1, e2, one_mul]
      exact D_mul_can_join hc hbc (hx ▸ h1)
    · have h3 : b ∈ l := (List.mem_cons.mp h).resolve_left fun h' => hx h'.symm
      exact mul_congr_of_commute' (D_mul_E_join hc hbc hx) (commute_E b c _ x) (ih h2 h3)

theorem join_idem (hf : ∀ x, f (f x) = f x) (hc : f c = c) (hbc : b ≠ c) (x : V) :
    join f b c (join f b c x) = join f b c x := by
  by_cases h : f x = b
  · have h1 : join f b c x = c := if_pos h
    rw [h1, join, hc, if_neg hbc.symm]
  · have h1 : join f b c x = f x := if_neg h
    rw [h1, join, hf, if_neg h]

/-- The classes of `can f l z`. -/
theorem kill_can {l : List V} (z : ExteriorAlgebra R (State R V)) {x : V}
    (hx : x ∈ l) : Kill (can R f l z) x (f x) := by
  induction l with
  | nil => exact absurd hx List.not_mem_nil
  | cons y l ih =>
    rw [can_cons]
    rcases List.mem_cons.mp hx with rfl | hx
    · rw [E]; split_ifs with h
      · rw [h]; exact Kill.refl _ _
      · exact kill_D _ _ _
    · rw [E]; split_ifs with h
      · exact ih hx
      · exact (ih hx).D _ _

end MathlibExt.Electrical.Response
