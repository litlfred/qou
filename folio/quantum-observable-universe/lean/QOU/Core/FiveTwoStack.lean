import QOU.Core.FigureEightTable
import QOU.Core.RowStart

/-!
# The three tetrahedra of `5₂` as a stack of flips

`RileyIdealTriangulations.ftGluing` glues three ideal tetrahedra to the hyperbolic manifold of the knot `5₂`. Here it is read as
a row of crossings: the three tetrahedra are the flips `1`, `2`, `3` of the row with the letters `stackLetters 1 = false`,
`stackLetters 2 = true`, which starts with the second flip of the first crossing.

* `stackMap k s`: the triangle `s` of the surface before the flip `k + 1`, as a face of a tetrahedron.
* `stack_flip`, `stack_start`, `stack_end`, `stack_respects`: these maps are the flips of the row, with the foldings `foldφ₂` at the
  start and `foldφ₁` at the end, and they respect the edges of the last surface.
* `stack_only`: nothing else is glued. Every face pairing follows from the flips and the two foldings.
-/

set_option autoImplicit false

namespace QOU.Core.FiveTwoStack

open QOU.Core.SimplexGluing QOU.Core.RileyIdealTriangulations QOU.Core.IdealGluingCombinatorics Point

/-- The letters of the row: `false` and then `true`. -/
def stackLetters (i : ℕ) : Bool := i == 2

/-- The tetrahedron of the flip `k + 1`. -/
def stackTet (k : ℕ) : Fin 3 := Fin.ofNat 3 k

/-- The names of its vertices. -/
def stackPerm (k : ℕ) : Equiv.Perm (Fin 4) :=
  ![⟨![0, 3, 2, 1], ![0, 3, 2, 1], by decide, by decide⟩, ⟨![2, 3, 0, 1], ![2, 3, 0, 1], by decide, by decide⟩,
    ⟨![1, 0, 3, 2], ![1, 0, 3, 2], by decide, by decide⟩] (Fin.ofNat 3 k)

/-- The tetrahedron on which the triangle `s` lies before the flip `k + 1`. -/
def triTet (k s : Fin 4) : Fin 3 := ![![0, 1, 0, 2], ![1, 1, 2, 2], ![1, 1, 2, 2], ![1, 1, 2, 2]] k s

/-- The vertices of this triangle, and the one that is not on it. -/
def triPerm (k s : Fin 4) : Equiv.Perm (Fin 4) :=
  ![![⟨![1, 3, 0, 2], ![2, 0, 3, 1], by decide, by decide⟩, ⟨![2, 3, 0, 1], ![2, 3, 0, 1], by decide, by decide⟩,
      ⟨![2, 0, 3, 1], ![1, 3, 0, 2], by decide, by decide⟩, ⟨![1, 0, 3, 2], ![1, 0, 3, 2], by decide, by decide⟩],
    ![⟨![1, 2, 3, 0], ![3, 0, 1, 2], by decide, by decide⟩, ⟨![2, 3, 0, 1], ![2, 3, 0, 1], by decide, by decide⟩,
      ⟨![1, 2, 0, 3], ![2, 0, 1, 3], by decide, by decide⟩, ⟨![1, 0, 3, 2], ![1, 0, 3, 2], by decide, by decide⟩],
    ![⟨![0, 1, 3, 2], ![0, 1, 3, 2], by decide, by decide⟩, 1,
      ⟨![1, 2, 0, 3], ![2, 0, 1, 3], by decide, by decide⟩, ⟨![1, 0, 3, 2], ![1, 0, 3, 2], by decide, by decide⟩],
    ![⟨![0, 1, 3, 2], ![0, 1, 3, 2], by decide, by decide⟩, 1,
      ⟨![3, 2, 0, 1], ![2, 3, 1, 0], by decide, by decide⟩, ⟨![3, 2, 1, 0], ![3, 2, 1, 0], by decide, by decide⟩]] k s

/-- The number of a vertex of a triangle among those of the tetrahedron. -/
def up (v : Fin 3) : Fin 4 := ![0, 1, 2] v

/-- A permutation of the vertices of a triangle, on the vertices of the tetrahedron. -/
def lift (ρ : Equiv.Perm (Fin 3)) : Fin 4 → Fin 4 := ![up (ρ 0), up (ρ 1), up (ρ 2), 3]

/-- Two triangles, given by the places of their vertices, are the same or glued. -/
def Same (t : Fin 3) (f : Fin 4 → Fin 4) (t' : Fin 3) (f' : Fin 4 → Fin 4) : Prop :=
  (t = t' ∧ ∀ v, f v = f' v) ∨ ((ftGluing.partner t (f 3)).1 = t' ∧ ∀ v, ftGluing.perm t (f 3) (f v) = f' v)

instance (t f t' f') : Decidable (Same t f t' f') := inferInstanceAs (Decidable ((_ ∧ _) ∨ (_ ∧ _)))

/-- Every face pairing is a permutation. -/
theorem exists_perm (t : Fin 3) (k : Fin 4) : ∃ σ : Equiv.Perm (Fin 4), ∀ v, ftGluing.perm t k v = σ v :=
  ⟨Equiv.ofBijective _ (Finite.injective_iff_bijective.1
    ((by decide : ∀ (t : Fin 3) (k : Fin 4), Function.Injective (ftGluing.perm t k)) t k)), fun _ => rfl⟩

variable {R : Type*} [CommRing R] [LinearOrder R]

/-- A point is known by its coordinates at the values of a surjective map. -/
theorem ext_surj {p q : Point (Fin 4) R 2} {f : Fin 4 → Fin 4} (hf : Function.Surjective f)
    (h : ∀ v, p.coord (f v) = q.coord (f v)) : p = q :=
  Point.ext (funext fun i => by obtain ⟨v, rfl⟩ := hf i; exact h v)

/-- The maps `v` of the three tetrahedra agree on the glued faces. -/
def Fits {Y : Type*} (v : Fin 3 → Point (Fin 4) R 2 → Y) : Prop :=
  ∀ t k t' σ, Glue.ofGluing ftGluing t k t' σ → ∀ p, p.coord k = 0 → v t p = v t' (p.map σ)

variable {Y : Type*} {v : Fin 3 → Point (Fin 4) R 2 → Y}

theorem Fits.eq (hv : Fits v) {t t' : Fin 3} {f f' : Fin 4 → Fin 4} (hf : Function.Surjective f) (hf' : Function.Surjective f')
    (h : Same t f t' f') {p p' : Point (Fin 4) R 2} (h3 : p.coord (f 3) = 0) (e : ∀ i, p.coord (f i) = p'.coord (f' i)) :
    v t p = v t' p' := by
  rcases h with ⟨rfl, h⟩ | ⟨rfl, h⟩
  · exact congrArg _ (ext_surj hf fun i => by rw [e, ← h])
  · obtain ⟨σ, hσ⟩ := exists_perm t (f 3)
    refine (hv _ _ _ σ ⟨rfl, hσ⟩ p h3).trans (congrArg _ (ext_surj hf' fun i => ?_))
    rw [← h i, hσ, map_coord, e, ← h i, hσ]

variable [IsStrictOrderedRing R]

theorem face_lift (a : Point (Fin 3) R 2) (ρ : Equiv.Perm (Fin 3)) (i : Fin 4) :
    (face (a.map ρ)).coord (lift ρ i) = (face a).coord i := by
  have h : ∀ (b : Point (Fin 3) R 2) j, (face b).coord (up j) = b.coord j := fun b j => by fin_cases j <;> rfl
  fin_cases i
  · exact (h _ (ρ 0)).trans (map_coord ρ a 0)
  · exact (h _ (ρ 1)).trans (map_coord ρ a 1)
  · exact (h _ (ρ 2)).trans (map_coord ρ a 2)
  · rfl

/-- Two faces of tetrahedra that are the same or glued. -/
theorem Fits.face_eq (hv : Fits v) {t t' : Fin 3} {π π' : Equiv.Perm (Fin 4)} (ρ ρ' : Equiv.Perm (Fin 3))
    (h : Same t (fun i => π (lift ρ i)) t' fun i => π' (lift ρ' i)) (a : Point (Fin 3) R 2) :
    v t ((face (a.map ρ)).map π) = v t' ((face (a.map ρ')).map π') := by
  have sl : ∀ ρ, Function.Surjective (lift ρ) := by decide
  refine hv.eq (π.surjective.comp (sl ρ)) (π'.surjective.comp (sl ρ')) h ?_ fun i => ?_
  · exact (map_coord π _ _).trans (face_lift a ρ 3)
  · exact ((map_coord π _ _).trans (face_lift a ρ i)).trans ((map_coord π' _ _).trans (face_lift a ρ' i)).symm

/-- The triangle `s` of the surface before the flip `k + 1`, as a face of a tetrahedron. -/
def stackMap (v : Fin 3 → Point (Fin 4) R 2 → Y) (k : ℕ) (s : Fin 4) (a : Point (Fin 3) R 2) : Y :=
  v (triTet (Fin.ofNat 4 k) s) ((face a).map (triPerm (Fin.ofNat 4 k) s))

/-- **The three tetrahedra are flips.** -/
theorem stack_flip (hv : Fits v) : ∀ k < 3 * (2 - 1), FlipMaps (Glue.rowF stackLetters (k + 1)) (Glue.rowG stackLetters (k + 1))
    (fun p => v (stackTet k) (p.map (stackPerm k)))
    (fun s a => stackMap v k s (a.map (Glue.rowρ stackLetters (k + 1) s))) (stackMap v (k + 1)) := by
  intro k hk
  have hk : k < 3 := hk
  have h : ∀ k : Fin 3, let k := k.val
      Same (triTet (Fin.ofNat 4 k) (Glue.rowF stackLetters (k + 1)))
        (fun i => triPerm (Fin.ofNat 4 k) (Glue.rowF stackLetters (k + 1))
          (lift (Glue.rowρ stackLetters (k + 1) (Glue.rowF stackLetters (k + 1))) i))
        (stackTet k) (fun i => stackPerm k (lift 1 i)) ∧
      Same (triTet (Fin.ofNat 4 k) (Glue.rowG stackLetters (k + 1)))
        (fun i => triPerm (Fin.ofNat 4 k) (Glue.rowG stackLetters (k + 1))
          (lift (Glue.rowρ stackLetters (k + 1) (Glue.rowG stackLetters (k + 1))) i))
        (stackTet k) (fun i => (stackPerm k * permB₂) (lift 1 i)) ∧
      Same (triTet (Fin.ofNat 4 (k + 1)) (Glue.rowF stackLetters (k + 1)))
        (fun i => triPerm (Fin.ofNat 4 (k + 1)) (Glue.rowF stackLetters (k + 1)) (lift 1 i))
        (stackTet k) (fun i => (stackPerm k * permT₁) (lift 1 i)) ∧
      Same (triTet (Fin.ofNat 4 (k + 1)) (Glue.rowG stackLetters (k + 1)))
        (fun i => triPerm (Fin.ofNat 4 (k + 1)) (Glue.rowG stackLetters (k + 1)) (lift 1 i))
        (stackTet k) (fun i => (stackPerm k * permT₀) (lift 1 i)) ∧
      ∀ s, s ≠ Glue.rowF stackLetters (k + 1) → s ≠ Glue.rowG stackLetters (k + 1) →
        Same (triTet (Fin.ofNat 4 (k + 1)) s) (fun i => triPerm (Fin.ofNat 4 (k + 1)) s (lift 1 i))
          (triTet (Fin.ofNat 4 k) s) fun i => triPerm (Fin.ofNat 4 k) s (lift (Glue.rowρ stackLetters (k + 1) s) i) := by
    decide +kernel
  obtain ⟨h1, h2, h3, h4, h5⟩ := h ⟨k, hk⟩
  exact ⟨hv.face_eq _ 1 h1, hv.face_eq _ 1 h2, hv.face_eq 1 1 h3, hv.face_eq 1 1 h4, fun s a hf hg => hv.face_eq 1 _ (h5 s hf hg) a⟩

/-- **The first surface is folded by `foldφ₂`.** -/
theorem stack_start (hv : Fits v) (s : Fin 4) (a : Point (Fin 3) R 2) :
    stackMap v 0 s a = stackMap v 0 (foldφ₂ (stackLetters 1) s) (a.map (foldτ₂ (stackLetters 1) s)) :=
  hv.face_eq 1 _ ((by decide +kernel : ∀ s, Same (triTet 0 s) (fun i => triPerm 0 s (lift 1 i))
    (triTet 0 (foldφ₂ (stackLetters 1) s)) fun i => triPerm 0 (foldφ₂ (stackLetters 1) s)
      (lift (foldτ₂ (stackLetters 1) s) i)) s) a

/-- **The last surface is folded by `foldφ₁`.** -/
theorem stack_end (hv : Fits v) (s : Fin 4) (a : Point (Fin 3) R 2) :
    stackMap v (3 * (2 - 1)) s a =
      stackMap v (3 * (2 - 1)) (foldφ₁ (stackLetters 2) s) (a.map (foldτ₁ (stackLetters 2) s)) :=
  hv.face_eq 1 _ ((by decide +kernel : ∀ s, Same (triTet 3 s) (fun i => triPerm 3 s (lift 1 i))
    (triTet 3 (foldφ₁ (stackLetters 2) s)) fun i => triPerm 3 (foldφ₁ (stackLetters 2) s)
      (lift (foldτ₁ (stackLetters 2) s) i)) s) a

/-- One step around an edge: a tetrahedron and the places of four vertices, the first two of them on the edge. -/
def around (x : Fin 3 × (Fin 4 → Fin 4)) : Fin 3 × (Fin 4 → Fin 4) :=
  ((ftGluing.partner x.1 (x.2 3)).1, fun i => ftGluing.perm x.1 (x.2 3) (x.2 (![0, 1, 3, 2] i)))

omit [IsStrictOrderedRing R] in
/-- **Around an edge** the maps do not change. -/
theorem Fits.around_eq (hv : Fits v) {c : Fin 4 → R} (h2 : c 2 = 0) (h3 : c 3 = 0) {q' : Point (Fin 4) R 2} (m : ℕ) :
    ∀ (x : Fin 3 × (Fin 4 → Fin 4)) (q : Point (Fin 4) R 2), Function.Surjective x.2 → (∀ i, q.coord (x.2 i) = c i) →
      (∀ i, q'.coord ((around^[m] x).2 i) = c i) → v x.1 q = v (around^[m] x).1 q' := by
  induction m with
  | zero => exact fun x q hx h h' => congrArg _ (ext_surj hx fun i => (h i).trans (h' i).symm)
  | succ m ih =>
    intro x q hx h h'
    rw [Function.iterate_succ_apply] at h' ⊢
    obtain ⟨σ, hσ⟩ := exists_perm x.1 (x.2 3)
    refine (hv _ _ _ σ ⟨rfl, hσ⟩ q ((h 3).trans h3)).trans (ih (around x) _ ?_ (fun i => ?_) h')
    · intro j
      obtain ⟨i, hi⟩ := hx (σ.symm j)
      refine ⟨![0, 1, 3, 2] i, ?_⟩
      change ftGluing.perm _ _ (x.2 (![0, 1, 3, 2] (![0, 1, 3, 2] i))) = j
      rw [(by decide : ∀ i : Fin 4, (![0, 1, 3, 2] (![0, 1, 3, 2] i : Fin 4) : Fin 4) = i) i, hi, hσ, σ.apply_symm_apply]
    · change (q.map σ).coord (ftGluing.perm _ _ (x.2 _)) = _
      rw [hσ, map_coord, h]
      fin_cases i
      · rfl
      · rfl
      · exact h3.trans h2.symm
      · exact h2.trans h3.symm

/-- **The maps respect the edges of the last surface**: for each of its edges, one walks around an edge of the gluing. -/
theorem stack_respects (hv : Fits v) : Respects R (Glue.rowE stackLetters (3 * (2 - 1) + 1)) (stackMap v (3 * (2 - 1))) := by
  intro s k s' σ e a ha
  have e : Glue.block₁ true s k = (s', σ) := e
  have key : ∀ (s : Fin 4) (k : Fin 3), let s' := (Glue.block₁ true s k).1; let σ := (Glue.block₁ true s k).2
      ∃ m : Fin 8, let y := around^[m] (triTet 3 s, fun i => triPerm 3 s (![up (k + 1), up (k + 2), 3, up k] i))
        y.1 = triTet 3 s' ∧ y.2 0 = triPerm 3 s' (up (σ (k + 1))) ∧ y.2 1 = triPerm 3 s' (up (σ (k + 2))) ∧
          ((y.2 2 = triPerm 3 s' 3 ∧ y.2 3 = triPerm 3 s' (up (σ k))) ∨
            (y.2 3 = triPerm 3 s' 3 ∧ y.2 2 = triPerm 3 s' (up (σ k)))) := by
    decide +kernel
  have hu : ∀ (b : Point (Fin 3) R 2) j, (face b).coord (up j) = b.coord j := fun b j => by fin_cases j <;> rfl
  obtain ⟨m, h1, h2, h3, h4⟩ := key s k
  rw [e] at h1 h2 h3 h4
  dsimp only at h1 h2 h3 h4
  have g : ∀ j, ((face (a.map σ)).map (triPerm 3 s')).coord (triPerm 3 s' (up (σ j))) = a.coord j := fun j =>
    (map_coord _ _ _).trans ((hu _ _).trans (map_coord _ _ _))
  have g3 : ((face (a.map σ)).map (triPerm 3 s')).coord (triPerm 3 s' 3) = 0 := map_coord _ _ _
  refine (hv.around_eq (c := ![a.coord (k + 1), a.coord (k + 2), 0, 0]) rfl rfl
    (q' := (face (a.map σ)).map (triPerm 3 s')) m
    (triTet 3 s, fun i => triPerm 3 s (![up (k + 1), up (k + 2), 3, up k] i)) _ ?_ ?_ ?_).trans ?_
  · exact (triPerm 3 s).surjective.comp
      ((by decide : ∀ k : Fin 3, Function.Surjective ![up (k + 1), up (k + 2), 3, up k]) k)
  · intro i
    refine (map_coord _ _ _).trans ?_
    fin_cases i
    · exact hu a (k + 1)
    · exact hu a (k + 2)
    · rfl
    · exact (hu _ _).trans ha
  · intro i
    fin_cases i
    · exact (congrArg _ h2).trans (g _)
    · exact (congrArg _ h3).trans (g _)
    · rcases h4 with ⟨h, -⟩ | ⟨-, h⟩
      · exact (congrArg _ h).trans g3
      · exact (congrArg _ h).trans ((g _).trans ha)
    · rcases h4 with ⟨-, h⟩ | ⟨h, -⟩
      · exact (congrArg _ h).trans ((g _).trans ha)
      · exact (congrArg _ h).trans g3
  · rw [h1]; rfl

/-- What a flip says about the triangles below it and above it. -/
theorem flip_faces {f g : Fin 4} {u : Point (Fin 4) R 2 → Y} {W W' : Fin 4 → Point (Fin 3) R 2 → Y}
    {ρ : Fin 4 → Equiv.Perm (Fin 3)} (h : FlipMaps f g u (fun s a => W s (a.map (ρ s))) W') :
    (∀ a, W f a = u (face (a.map (ρ f)⁻¹))) ∧ (∀ a, W g a = u ((face (a.map (ρ g)⁻¹)).map permB₂)) ∧
      ∀ s a, s ≠ f → s ≠ g → W s a = W' s (a.map (ρ s)⁻¹) := by
  have e : ∀ s (a : Point (Fin 3) R 2), (a.map (ρ s)⁻¹).map (ρ s) = a := fun s a =>
    Point.ext (funext fun i => congrArg a.coord ((ρ s).apply_symm_apply i))
  exact ⟨fun a => (congrArg (W f) (e f a)).symm.trans (h.bot_f _), fun a => (congrArg (W g) (e g a)).symm.trans (h.bot_g _),
    fun s a hf hg => (congrArg (W s) (e s a)).symm.trans (h.other s _ hf hg).symm⟩

/-- **Nothing else is glued**: maps on the three flips that fit together along the row, with the two foldings, agree on every glued
face. -/
theorem stack_only (u : ℕ → Point (Fin 4) R 2 → Y) (W : ℕ → Fin 4 → Point (Fin 3) R 2 → Y)
    (hF : ∀ i < 3 * (2 - 1), FlipMaps (Glue.rowF stackLetters (i + 1)) (Glue.rowG stackLetters (i + 1)) (u i)
      (fun s a => W i s (a.map (Glue.rowρ stackLetters (i + 1) s))) (W (i + 1)))
    (h₀ : ∀ s a, W 0 s a = W 0 (foldφ₂ (stackLetters 1) s) (a.map (foldτ₂ (stackLetters 1) s)))
    (h₁ : ∀ s a, W (3 * (2 - 1)) s a =
      W (3 * (2 - 1)) (foldφ₁ (stackLetters 2) s) (a.map (foldτ₁ (stackLetters 2) s))) :
    ∀ i < 3 * (2 - 1), ∀ j < 3 * (2 - 1), ∀ k σ, Glue.ofGluing ftGluing (stackTet i) k (stackTet j) σ →
      ∀ p : Point (Fin 4) R 2, p.coord k = 0 → u i (p.map (stackPerm i)⁻¹) = u j ((p.map σ).map (stackPerm j)⁻¹) := by
  have fl : ∀ i < 3 * (2 - 1), ∀ f g, Glue.rowF stackLetters (i + 1) = f → Glue.rowG stackLetters (i + 1) = g → FlipMaps f g (u i)
      (fun s a => W i s (a.map (Glue.rowρ stackLetters (i + 1) s))) (W (i + 1)) := by
    rintro i hi _ _ rfl rfl
    exact hF i hi
  have F0 := fl 0 (by decide) 2 0 (by decide) (by decide)
  have F1 := fl 1 (by decide) 1 0 (by decide) (by decide)
  have F2 := fl 2 (by decide) 3 2 (by decide) (by decide)
  obtain ⟨a1, a2, a3⟩ := flip_faces F0
  obtain ⟨b1, b2, b3⟩ := flip_faces F1
  obtain ⟨c1, c2, c3⟩ := flip_faces F2
  -- The six face pairings, each read from the row.
  let pair : Fin 6 → (Fin 3 × (Fin 4 → Fin 4)) × (Fin 3 × (Fin 4 → Fin 4)) :=
    ![((0, ![2, 3, 1, 0]), (1, ![3, 0, 1, 2])), ((0, ![2, 3, 0, 1]), (2, ![0, 3, 1, 2])),
      ((0, ![3, 1, 0, 2]), (2, ![1, 2, 0, 3])), ((1, ![2, 3, 1, 0]), (2, ![0, 2, 3, 1])),
      ((1, ![0, 1, 2, 3]), (0, ![0, 1, 2, 3])), ((1, ![2, 3, 0, 1]), (2, ![1, 2, 3, 0]))]
  have hs : ∀ r, Function.Surjective (pair r).1.2 ∧ Function.Surjective (pair r).2.2 := by decide
  have six : ∀ (r : Fin 6) (p q : Point (Fin 4) R 2), p.coord ((pair r).1.2 3) = 0 →
      (∀ v, p.coord ((pair r).1.2 v) = q.coord ((pair r).2.2 v)) → u (pair r).1.1 p = u (pair r).2.1 q := by
    intro r p q hp e
    -- The point of the triangle.
    obtain ⟨π, hπ⟩ : ∃ π : Equiv.Perm (Fin 4), ∀ v, π v = (pair r).1.2 v :=
      ⟨Equiv.ofBijective _ (Finite.surjective_iff_bijective.1 (hs r).1), fun _ => rfl⟩
    obtain ⟨a, ha⟩ := exists_face (p.map π⁻¹) (by
      change p.coord (π 3) = 0; rw [hπ]; exact hp)
    have hv : ∀ v, p.coord ((pair r).1.2 v) = (face a).coord v := fun v => by
      rw [ha, ← hπ]; rfl
    have P : ∀ x : Point (Fin 4) R 2, (∀ v, x.coord ((pair r).1.2 v) = (face a).coord v) → p = x := fun x hx =>
      ext_surj (hs r).1 fun v => (hv v).trans (hx v).symm
    have Q : ∀ x : Point (Fin 4) R 2, (∀ v, x.coord ((pair r).2.2 v) = (face a).coord v) → x = q := fun x hx =>
      ext_surj (hs r).2 fun v => (hx v).trans ((hv v).symm.trans (e v))
    fin_cases r
    · refine (congrArg (u 0) (P _ fun v => ?_)).trans ((F0.top_g a).symm.trans ((b2 a).trans (congrArg (u 1) (Q _ fun v => ?_)))) <;>
        fin_cases v <;> rfl
    · refine (congrArg (u 0) (P _ fun v => ?_)).trans ((F0.top_f a).symm.trans ((b3 2 a (by decide) (by decide)).trans
        ((c2 _).trans (congrArg (u 2) (Q _ fun v => ?_))))) <;> fin_cases v <;> rfl
    · refine (congrArg (u 0) (P _ fun v => ?_)).trans ((a2 a).symm.trans ((h₀ 0 a).trans ((a3 3 _ (by decide) (by decide)).trans
        ((b3 3 _ (by decide) (by decide)).trans ((c1 _).trans (congrArg (u 2) (Q _ fun v => ?_))))))) <;> fin_cases v <;> rfl
    · refine (congrArg (u 1) (P _ fun v => ?_)).trans ((F1.top_g a).symm.trans ((c3 0 a (by decide) (by decide)).trans
        ((h₁ 0 _).trans ((F2.top_f _).trans (congrArg (u 2) (Q _ fun v => ?_)))))) <;> fin_cases v <;> rfl
    · refine (congrArg (u 1) (P _ fun v => ?_)).trans (((a3 1 a (by decide) (by decide)).trans (b1 _)).symm.trans ((h₀ 1 a).trans
        ((a1 _).trans (congrArg (u 0) (Q _ fun v => ?_))))) <;> fin_cases v <;> rfl
    · refine (congrArg (u 1) (P _ fun v => ?_)).trans ((F1.top_f a).symm.trans ((c3 1 a (by decide) (by decide)).trans
        ((h₁ 1 _).trans ((F2.top_g _).trans (congrArg (u 2) (Q _ fun v => ?_)))))) <;> fin_cases v <;> rfl
  -- Every face pairing is one of the six, in one of the two directions.
  have all : ∀ i j : Fin 3, ∀ k, (ftGluing.partner (stackTet i) k).1 = stackTet j → ∃ r : Fin 6,
      ((pair r).1.1 = i ∧ (pair r).2.1 = j ∧ stackPerm i ((pair r).1.2 3) = k ∧
        ∀ v, ftGluing.perm (stackTet i) k (stackPerm i ((pair r).1.2 v)) = stackPerm j ((pair r).2.2 v)) ∨
      ((pair r).2.1 = i ∧ (pair r).1.1 = j ∧ stackPerm i ((pair r).2.2 3) = k ∧
        ∀ v, ftGluing.perm (stackTet i) k (stackPerm i ((pair r).2.2 v)) = stackPerm j ((pair r).1.2 v)) := by
    decide +kernel
  intro i hi j hj k σ hG p hp
  have c : ∀ (i : ℕ) (x : Point (Fin 4) R 2) v, (x.map (stackPerm i)⁻¹).coord v = x.coord (stackPerm i v) := fun _ _ _ => rfl
  obtain ⟨r, ⟨h1, h2, h3, h4⟩ | ⟨h1, h2, h3, h4⟩⟩ := all ⟨i, hi⟩ ⟨j, hj⟩ k hG.1
  · have := six r (p.map (stackPerm i)⁻¹) ((p.map σ).map (stackPerm j)⁻¹) (by rw [c]; exact (congrArg _ h3).trans hp) fun v => by
      rw [c, c]; refine Eq.trans ?_ (congrArg _ (h4 v)); rw [hG.2, map_coord]
    rwa [h1, h2] at this
  · have := six r ((p.map σ).map (stackPerm j)⁻¹) (p.map (stackPerm i)⁻¹) (by
        rw [c]; refine (congrArg _ (h4 3)).symm.trans ?_; rw [hG.2, map_coord]; exact (congrArg _ h3).trans hp) fun v => by
      rw [c, c]; refine (congrArg _ (h4 v)).symm.trans ?_; rw [hG.2, map_coord]
    rw [h1, h2] at this
    exact this.symm

end QOU.Core.FiveTwoStack
