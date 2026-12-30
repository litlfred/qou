import BraidKnotOctonion.OneLoop.Loop
import Mathlib.LinearAlgebra.Determinant

/-!
# The one-loop invariant of Dimofte and Garoufalidis

`Triangulation n` is an ideal triangulation, with `n` tetrahedra, of an oriented manifold with one
cusp. `IsShape x` says that `x (i, 0)`, `x (i, 1)`, `x (i, 2)` are the shape parameters `z`,
`1 / (1 - z)`, `1 - 1 / z` of the tetrahedron `i`. A `Choice` consists of the four choices in the
definition of the invariant:

* `quad i`: the pair of opposite edges of the tetrahedron `i` that carries the parameter `z`;
* `omitted`: the edge whose equation is left out;
* `loop`: a closed normal curve in the link, which some closed path along the sides crosses once;
* `flat`: a combinatorial flattening for this curve.

`oneLoop x c = ½ det (A Δ_{z''} + B Δ_z⁻¹) z^{f''} z''^{-f}` is the invariant of §1.3 of the source.

The shape parameters are units of any commutative ring in which `2` is invertible. This file has the
definitions, the volume form and the rows. The theorem is in `OneLoop.Independence`.

-- Ref: [dimofte-garoufalidis-2013] arXiv:1202.6268, §§1.2, 1.3, 2.2–2.4.
-/

set_option autoImplicit false

namespace OneLoop

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing Finset

/-- **An ideal triangulation of an oriented manifold with one cusp**, by `n` tetrahedra. The link of
the cusp is a torus, so there are `n` edges; they are numbered. -/
structure Triangulation (n : ℕ) where
  /-- The face pairings. -/
  gluing : Gluing n
  /-- The number of the edge at a corner. -/
  edge : Side n → Fin n
  wellFormed : gluing.WellFormed
  oneCusp : HasOneCusp gluing
  edgeFun : IsEdgeFun gluing edge
  edge_surjective : ∀ I, ∃ c : Side n, c.2.1 ≠ c.2.2 ∧ edge c = I
  /-- Corners with the same number are at the same edge. -/
  exists_around : ∀ c c' : Side n, c.2.1 ≠ c.2.2 → c'.2.1 ≠ c'.2.2 → edge c = edge c' →
    ∃ m, (around gluing)^[m] c = c' ∨ (around gluing)^[m] c = flip c'
  /-- No edge is glued to itself with the direction reversed. -/
  not_reversed : ∀ c : Side n, c.2.1 ≠ c.2.2 → ∀ m, (around gluing)^[m] c ≠ flip c

variable {n : ℕ} (T : Triangulation n) {R : Type*} [CommRing R]

/-- How often a closed curve passes each pair of opposite edges, with signs. -/
def curveRow (L : Loop T.gluing) : Fin n × Fin 3 →
    ℤ := pairSum fun s => L.count s + L.count (flip s)

/-- How often each pair of opposite edges is glued to the edge `I`: `0`, `1` or `2`. -/
def edgeRow (I : Fin n) : Fin n × Fin 3 → ℤ := pairSum fun s => if T.edge s = I then 1 else 0

/-- The shape parameters `z`, `1 / (1 - z)`, `1 - 1 / z` of each tetrahedron. -/
def IsShape (x : Fin n × Fin 3 → Rˣ) : Prop :=
  ∀ i c, (1 - (x (i, c) : R)) * x (i, c + 1) = 1

/-- The equation of a row: the product of the parameters, with the exponents of the row, is `1`. -/
def Solves (x : Fin n × Fin 3 → Rˣ) (H : Fin n × Fin 3 → ℤ) : Prop := ∏ p, x p ^ H p = 1

/-- **A combinatorial flattening** for the curve `L`. -/
structure IsFlattening (L : Loop T.gluing) (f : Fin n × Fin 3 → ℤ) : Prop where
  tet : ∀ i, ∑ c, f (i, c) = 1
  edge : ∀ I, ∑ p, edgeRow T I p * f p = 2
  curve : ∑ p, curveRow T L p * f p = 0

/-- Some closed path along the sides of the link crosses the curve once. -/
def IsPrimitive (L : Loop T.gluing) : Prop := ∃ (e : ℕ → Side n) (M : ℕ),
  IsSidePath T.gluing e M ∧ ∑ j ∈ range M, diff L.count (e j) = 1

/-- **The four choices.** -/
structure Choice where
  /-- The quad type. -/
  quad : Fin n → Fin 3
  /-- The edge that is left out. -/
  omitted : Fin n
  /-- The meridian loop. -/
  loop : Loop T.gluing
  primitive : IsPrimitive T loop
  /-- The flattening. -/
  flat : Fin n × Fin 3 → ℤ
  isFlattening : IsFlattening T loop flat

/-- The entry `A z'' + B z⁻¹` of a row `H`, where `A = G - G'` and `B = G'' - G'`. -/
def entry (x : Fin n × Fin 3 → Rˣ) (q : Fin 3) (H : Fin n × Fin 3 → ℤ) (i : Fin n) : R :=
  ((H (i, q) - H (i, q + 1) : ℤ) : R) * x (i, q + 2) +
    ((H (i, q + 2) - H (i, q + 1) : ℤ) : R) * ((x (i, q))⁻¹ : Rˣ)

/-- The factor `z^{f''} z''^{-f}` of a tetrahedron. -/
def monomial (x : Fin n × Fin 3 → Rˣ) (q : Fin 3) (f : Fin n × Fin 3 → ℤ) (i : Fin n) : Rˣ :=
  x (i, q) ^ f (i, q + 2) * x (i, q + 2) ^ (-f (i, q))

/-- The determinant of a square array, as the volume form of `R^n`. -/
noncomputable def vol (v : Fin n → Fin n → R) : R := (Pi.basisFun R (Fin n)).det v

/-- The rows of the Neumann–Zagier matrices: the row of the curve is in the place of the edge that
is left out. -/
def row (I₀ : Fin n) (L : Loop T.gluing) (I : Fin n) : Fin n × Fin 3 → ℤ :=
  if I = I₀ then curveRow T L else edgeRow T I

/-- `det (A Δ_{z''} + B Δ_z⁻¹) z^{f''} z''^{-f}`. -/
noncomputable def twiceOneLoop (x : Fin n × Fin 3 → Rˣ) (q : Fin n → Fin 3) (I₀ : Fin n)
    (L : Loop T.gluing) (f : Fin n × Fin 3 → ℤ) : R :=
  vol (fun I i => entry x (q i) (row T I₀ L I) i) * (∏ i, monomial x (q i) f i : Rˣ)

/-- **The one-loop invariant** of the source, §1.3. -/
noncomputable def oneLoop [Invertible (2 : R)] (x : Fin n × Fin 3 → Rˣ) (c : Choice T) : R :=
  ⅟2 * twiceOneLoop T x c.quad c.omitted c.loop c.flat

/-! ### Equality up to a factor with square `1` -/

/-- `a` and `b` differ by a factor with square `1`. -/
def SameUpToSign (a b : R) : Prop := ∃ u : R, u * u = 1 ∧ b = u * a

theorem SameUpToSign.refl (a : R) : SameUpToSign a a := ⟨1, one_mul 1, (one_mul a).symm⟩

theorem SameUpToSign.trans {a b c : R} (h : SameUpToSign a b) (h' : SameUpToSign b c) :
    SameUpToSign a c := by
  obtain ⟨u, hu, rfl⟩ := h
  obtain ⟨v, hv, rfl⟩ := h'
  exact ⟨v * u, by linear_combination v * v * hu + hv, by ring⟩

theorem SameUpToSign.symm {a b : R} (h : SameUpToSign a b) : SameUpToSign b a := by
  obtain ⟨u, hu, rfl⟩ := h
  exact ⟨u, hu, by linear_combination -a * hu⟩

/-! ### The volume form -/

theorem vol_scale (v : Fin n → Fin n → R) (m : Fin n → R) :
    vol (fun I i => v I i * m i) = vol v * ∏ i, m i := by
  let φ : (Fin n → R) →ₗ[R] Fin n → R :=
    { toFun := fun w i => w i * m i
      map_add' := fun w w' => funext fun i => add_mul _ _ _
      map_smul' := fun r w => funext fun i => mul_assoc _ _ _ }
  have h := (((Pi.basisFun R (Fin n)).det).compLinearMap φ).eq_smul_basis_det (Pi.basisFun R (Fin
      n))
  have h1 : ((Pi.basisFun R (Fin n)).det.compLinearMap φ) (Pi.basisFun R (Fin n)) = ∏ i, m i := by
    have h2 : (fun I => φ (Pi.basisFun R (Fin n) I)) = fun I => m I • Pi.basisFun R (Fin n) I := by
      funext I i
      change Pi.basisFun R (Fin n) I i * m i = m I * Pi.basisFun R (Fin n) I i
      rw [Pi.basisFun_apply, Pi.single_apply]
      split_ifs with e
      · rw [e, mul_comm]
      · ring
    rw [AlternatingMap.compLinearMap_apply]
    change (Pi.basisFun R (Fin n)).det (fun I => φ (Pi.basisFun R (Fin n) I)) = _
    have h4 := (Pi.basisFun R (Fin n)).det.toMultilinearMap.map_smul_univ m (Pi.basisFun R (Fin n))
    change (Pi.basisFun R (Fin n)).det _ = _ • (Pi.basisFun R (Fin n)).det _ at h4
    rw [h2, h4, Module.Basis.det_self, smul_eq_mul, mul_one]
  have h3 := DFunLike.congr_fun h v
  rw [h1, AlternatingMap.smul_apply, smul_eq_mul, mul_comm] at h3
  exact h3

theorem vol_eq_zero {v : Fin n → Fin n → R} {I J : Fin n} (h : v I = v J) (hne : I ≠ J) :
    vol v = 0 :=
  (Pi.basisFun R (Fin n)).det.map_eq_zero_of_eq v h hne

theorem vol_update_add (v : Fin n → Fin n → R) (I : Fin n) (a b : Fin n → R) :
    vol (Function.update v I (a + b)) = vol (Function.update v I a) + vol (Function.update v I b) :=
  (Pi.basisFun R (Fin n)).det.map_update_add v I a b

theorem vol_update_smul (v : Fin n → Fin n → R) (I : Fin n) (r : R) (a : Fin n → R) :
    vol (Function.update v I (r • a)) = r * vol (Function.update v I a) :=
  (Pi.basisFun R (Fin n)).det.map_update_smul v I r a

theorem vol_update_sum (v : Fin n → Fin n → R) (I : Fin n) (s : Finset (Fin n))
    (g : Fin n → Fin n → R) :
    vol (Function.update v I (∑ J ∈ s, g J)) = ∑ J ∈ s, vol (Function.update v I (g J)) :=
  (Pi.basisFun R (Fin n)).det.toMultilinearMap.map_update_sum s I g v

/-! ### The rows -/

theorem pairSum_int_add (a b : Side n → ℤ) : pairSum (a + b) = pairSum a + pairSum b :=
  funext fun p => pairSum_add a b p

theorem sum_edgeRow (p : Fin n × Fin 3) : ∑ I, edgeRow T I p = 2 := by
  obtain ⟨i, c⟩ := p
  fin_cases c <;> simp [edgeRow, pairSum, sum_add_distrib]

/-- The corners of a triangle meet each pair of opposite edges once. -/
theorem pairSum_corners {e : Side n} (he : e.2.1 ≠ e.2.2) (p : Fin n × Fin 3) :
    pairSum (fun s => corners e s + corners e (flip s)) p = if p.1 = e.1 then 1 else 0 := by
  obtain ⟨i, c⟩ := p
  obtain ⟨j, v, k⟩ := e
  by_cases hij : i = j
  · subst hij
    have key : ∀ (c : Fin 3) (v k : Fin 4), v ≠ k →
        (let g : Fin 4 → Fin 4 → ℤ := fun a b => (if (a, b) = (v, k) then 1 else 0) +
            (if (a, b) = (v, rotFace v k) then 1 else 0) +
              (if (a, b) = (v, rotFace v (rotFace v k)) then 1 else 0);
          ![g 0 1 + g 1 0 + (g 2 3 + g 3 2), g 0 2 + g 2 0 + (g 1 3 + g 3 1),
            g 0 3 + g 3 0 + (g 1 2 + g 2 1)] c) = 1 := by decide
    have hs : ∀ a b, corners (i, v, k) (i, a, b) = (if (a, b) = (v, k) then 1 else 0) +
        (if (a, b) = (v, rotFace v k) then 1 else 0) +
          if (a, b) = (v, rotFace v (rotFace v k)) then 1 else 0 := by
      intro a b
      simp only [corners, rot, Pi.add_apply, Pi.single_apply, Prod.mk.injEq, true_and]
    rw [if_pos rfl, ← key c v k he]
    simp only [pairSum, flip, hs]
  · have hs : ∀ a b, corners (j, v, k) (i, a, b) = 0 := by
      intro a b
      simp only [corners, rot, Pi.add_apply, Pi.single_apply, Prod.mk.injEq, hij, false_and,
          if_false,
        add_zero]
    rw [if_neg hij]
    simp only [pairSum, flip, hs, add_zero]
    fin_cases c <;> rfl

theorem curveRow_reverse (L : Loop T.gluing) :
    curveRow T (L.reverse T.wellFormed) = -curveRow T L := by
  funext ⟨i, c⟩
  rw [curveRow, L.count_reverse]
  fin_cases c <;> simp only [curveRow, pairSum, Pi.neg_apply, Fin.zero_eta, Fin.mk_one,
    Fin.reduceFinMk, Fin.isValue, Matrix.cons_val] <;> ring

theorem atVertex_apply (h : T.gluing.WellFormed) (d s : Side n) :
    atVertex T.gluing d s = 0 ∧ (∀ m, (around T.gluing)^[m] d ≠ s) ∨
      atVertex T.gluing d s = 1 ∧ ∃ m, (around T.gluing)^[m] d = s := by
  rw [atVertex, Finset.sum_apply]
  by_cases hs : ∃ m, (around T.gluing)^[m] d = s
  · right
    refine ⟨?_, hs⟩
    obtain ⟨m, rfl⟩ := hs
    have hper : 0 < Function.minimalPeriod (around T.gluing) d := by
      have hinj : Function.Injective (around T.gluing) :=
        Function.LeftInverse.injective (back_around h)
      exact Function.minimalPeriod_pos_of_mem_periodicPts (hinj.mem_periodicPts d)
    rw [sum_eq_single (m % Function.minimalPeriod (around T.gluing) d),
      Function.iterate_mod_minimalPeriod_eq, Pi.single_eq_same]
    · intro j hj hne
      refine Pi.single_eq_of_ne (fun e => hne ?_) _
      rw [← Function.iterate_mod_minimalPeriod_eq (n := m)] at e
      exact Function.iterate_injOn_Iio_minimalPeriod (mem_range.1 hj) (Nat.mod_lt _ hper) e.symm
    · exact fun hm => absurd (mem_range.2 (Nat.mod_lt _ hper)) hm
  · left
    have hs' : ∀ m, (around T.gluing)^[m] d ≠ s := fun m e => hs ⟨m, e⟩
    exact ⟨sum_eq_zero fun j _ => Pi.single_eq_of_ne (hs' j).symm _, hs'⟩

/-- The corners at one end of an edge give the row of the edge. -/
theorem pairSum_atVertex {d : Side n} (hd : d.2.1 ≠ d.2.2) :
    pairSum (fun s => atVertex T.gluing d s + atVertex T.gluing d (flip s)) =
      edgeRow T (T.edge d) := by
  have h := T.wellFormed
  have hs : ∀ s : Side n, s.2.1 ≠ s.2.2 → atVertex T.gluing d s + atVertex T.gluing d (flip s) =
      if T.edge s = T.edge d then 1 else 0 := by
    intro s hs
    have hu : ∀ m, T.edge ((around T.gluing)^[m] d) = T.edge d := iterate_around_eq h
        T.edgeFun.around hd
    rcases atVertex_apply T h d s with ⟨h1, h2⟩ | ⟨h1, m, hm⟩ <;>
      rcases atVertex_apply T h d (flip s) with ⟨h3, h4⟩ | ⟨h3, m', hm'⟩ <;> rw [h1, h3]
    · rw [if_neg]
      · rfl
      · intro e
        obtain ⟨m, hm | hm⟩ := T.exists_around d s hd hs e.symm
        · exact h2 m hm
        · exact h4 m hm
    · rw [if_pos]
      · rfl
      · rw [← T.edgeFun.flip s, ← hm', hu]
    · rw [if_pos]
      · rfl
      · rw [← hm, hu]
    · exfalso
      have hinj : Function.Injective (around T.gluing) :=
        Function.LeftInverse.injective (back_around h)
      rcases le_total m m' with hle | hle
      · refine T.not_reversed s hs (m' - m) ?_
        rw [← hm', ← hm, ← Function.iterate_add_apply, Nat.sub_add_cancel hle]
      · refine T.not_reversed (flip s) hs.symm (m - m') ?_
        rw [← hm', ← Function.iterate_add_apply, Nat.sub_add_cancel hle, hm, hm']
        rfl
  funext ⟨i, c⟩
  have g : ∀ a b : Fin 4, a ≠ b → atVertex T.gluing d (i, a, b) +
      atVertex T.gluing d (flip (i, a, b)) =
      if T.edge (i, a, b) = T.edge d then 1 else 0 := fun a b hab => hs (i, a, b) hab
  simp only [pairSum, edgeRow]
  rw [g 0 1 (by decide), g 2 3 (by decide), g 0 2 (by decide), g 1 3 (by decide), g 0 3 (by decide),
    g 1 2 (by decide)]

/-- **A move of the curve** changes its row by the row of an edge, up to multiples of `(1, 1, 1)`.
-/
theorem curveRow_move {L L' : Loop T.gluing} (hm : L.Move L') : curveRow T L' = curveRow T L ∨
    ∃ (I i j : Fin n), ∀ p, curveRow T L' p =
      curveRow T L p + edgeRow T I p - (if p.1 = i then 1 else 0) - if p.1 = j then 1 else 0 := by
  rcases hm.exists_eq T.wellFormed with e | ⟨d, e, hd, he, hc⟩
  · left
    rw [curveRow, e]
    rfl
  · right
    refine ⟨T.edge d, d.1, e.1, fun p => ?_⟩
    rw [← pairSum_corners hd p, ← pairSum_corners he p, ← pairSum_atVertex T hd, curveRow,
        curveRow, hc]
    obtain ⟨i, c⟩ := p
    fin_cases c <;> simp only [pairSum, Pi.add_apply, Pi.sub_apply, Fin.zero_eta, Fin.mk_one,
      Fin.reduceFinMk, Fin.isValue, Matrix.cons_val] <;> ring

end OneLoop
