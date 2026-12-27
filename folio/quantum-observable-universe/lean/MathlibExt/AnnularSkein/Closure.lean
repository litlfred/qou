import MathlibExt.AnnularSkein.Braid

/-!
# Closures of Temperley–Lieb diagrams in the solid torus

`AnnularClosure` lists the planar isotopies that the closure of a diagram on `n` strands in
`S¹ × D²` satisfies. `Model.lean` constructs such a closure.

* `cl_jonesWenzl`: the closure of the Jones–Wenzl idempotent on `n` strands is the Chebyshev
  polynomial `e_n(z)` in the core `z`.
* `cl_mul_central`: a central element that slips off a cap acts on closures by a linear map that is
  diagonal in the basis `e_n(z)`. Its eigenvalues are those on the Jones–Wenzl idempotents.

-- Ref: [masbaum2003] Masbaum, Algebr. Geom. Topol. 3 (2003) 537–556, §1, eqs. (2)–(4)
-/

set_option autoImplicit false

namespace MathlibExt.AnnularSkein

open RTL.JW

variable {K T : Type*} [CommRing K] [Ring T] [Algebra K T] {A B : K} {e : ℕ → T}

/-- The closure of diagrams on `n` strands in the solid torus `S¹ × D²`, with values in the skein
module `V`, a commutative algebra by stacking. The four rules are planar isotopies: the empty
diagram is `1`; a further strand is a further core `z`; the closure does not see where the diagram
is cut; two strands joined by a cap and a cup close to a contractible circle. -/
structure AnnularClosure {V : Type*} [CommRing V] [Algebra K V] (δ : K) (e : ℕ → T) (z : V)
    (cl : ℕ → T →ₗ[K] V) : Prop where
  empty : cl 0 1 = 1
  strand : ∀ n, ∀ x ∈ strands K e n, cl (n + 1) x = z * cl n x
  comm : ∀ n, ∀ x ∈ strands K e n, ∀ y ∈ strands K e n, cl n (x * y) = cl n (y * x)
  circle : ∀ n, ∀ x ∈ strands K e n, cl (n + 2) (x * e (n + 1)) = δ • cl n x

section Rel

variable (h : TLRel A B e)
include h

/-- Every diagram on `n + 1` strands is a combination of `x` and `x e_n y`, with `x` and `y` on `n`
strands, and closing the last strand gives a diagram on `n` strands. -/
theorem span_and_ptr : ∀ n,
    (∀ y ∈ strands K e (n + 1), y ∈ Submodule.span K ({x | x ∈ strands K e n} ∪
      {w | 1 ≤ n ∧ ∃ x ∈ strands K e n, ∃ x' ∈ strands K e n, w = x * e n * x'})) ∧
    ∀ y ∈ strands K e (n + 1), ∃ y' ∈ strands K e n,
      e (n + 1) * y * e (n + 1) = y' * e (n + 1) := by
  intro n
  induction n with
  | zero =>
    have h1 : ∀ y ∈ strands K e 1, ∃ r : K, y = r • 1 := by
      intro y hy
      refine Algebra.adjoin_induction (p := fun y _ => ∃ r : K, y = r • 1) ?_ ?_ ?_ ?_ hy
      · rintro _ ⟨i, ⟨a, b⟩, rfl⟩; exact absurd b (by omega)
      · intro r; exact ⟨r, Algebra.algebraMap_eq_smul_one r⟩
      · rintro _ _ _ _ ⟨r, rfl⟩ ⟨s, rfl⟩; exact ⟨r + s, (add_smul _ _ _).symm⟩
      · rintro _ _ _ _ ⟨r, rfl⟩ ⟨s, rfl⟩; exact ⟨r * s, by rw [smul_mul_assoc, one_mul, smul_smul]⟩
    refine ⟨fun y hy => ?_, fun y hy => ?_⟩
    · obtain ⟨r, rfl⟩ := h1 y hy
      exact Submodule.subset_span (Or.inl (Subalgebra.smul_mem (strands K e 0) (one_mem _) r))
    · obtain ⟨r, rfl⟩ := h1 y hy
      refine ⟨(r * loopVal A B) • 1, Subalgebra.smul_mem _ (one_mem _) _, ?_⟩
      rw [mul_smul_comm, mul_one, smul_mul_assoc, e_sq h le_rfl, smul_smul, smul_mul_assoc, one_mul]
  | succ n ih =>
    have hspan : ∀ y ∈ strands K e (n + 2), y ∈ Submodule.span K ({x | x ∈ strands K e (n + 1)} ∪
        {w | 1 ≤ n + 1 ∧ ∃ x ∈ strands K e (n + 1), ∃ x' ∈ strands K e (n + 1),
          w = x * e (n + 1) * x'}) := by
      set S := Submodule.span K ({x | x ∈ strands K e (n + 1)} ∪
        {w | 1 ≤ n + 1 ∧ ∃ x ∈ strands K e (n + 1), ∃ x' ∈ strands K e (n + 1),
          w = x * e (n + 1) * x'}) with hS
      have hg : ∀ i, 1 ≤ i → i < n + 2 → ∀ w ∈ S, e i * w ∈ S := by
        intro i h1 h2 w hw
        induction hw using Submodule.span_induction with
        | mem w hw =>
          rcases Nat.lt_or_ge i (n + 1) with hi | hi
          · rcases hw with hw | ⟨_, x, hx, x', hx', rfl⟩
            · exact Submodule.subset_span (Or.inl (mul_mem (e_mem h1 hi) hw))
            · exact Submodule.subset_span (Or.inr ⟨by omega, e i * x, mul_mem (e_mem h1 hi) hx,
                x', hx', by simp only [mul_assoc]⟩)
          · obtain rfl : i = n + 1 := by omega
            rcases hw with hw | ⟨_, x, hx, x', hx', rfl⟩
            · exact Submodule.subset_span (Or.inr ⟨by omega, 1, one_mem _, w, hw, by simp⟩)
            · obtain ⟨y', hy', e1⟩ := ih.2 x hx
              refine Submodule.subset_span (Or.inr ⟨by omega, y', strands_mono (Nat.le_succ _) hy',
                x', hx', ?_⟩)
              rw [← e1]; simp only [mul_assoc]
        | zero => simp
        | add w w' _ _ a b => rw [mul_add]; exact add_mem a b
        | smul r w _ a => rw [mul_smul_comm]; exact S.smul_mem r a
      have hmul : ∀ y ∈ strands K e (n + 2), ∀ w ∈ S, y * w ∈ S := by
        intro y hy
        refine Algebra.adjoin_induction (p := fun y _ => ∀ w ∈ S, y * w ∈ S) ?_ ?_ ?_ ?_ hy
        · rintro _ ⟨i, ⟨a, b⟩, rfl⟩; exact hg i a b
        · intro r w hw; rw [← Algebra.smul_def]; exact S.smul_mem r hw
        · intro x y _ _ hx hy w hw; rw [add_mul]; exact add_mem (hx w hw) (hy w hw)
        · intro x y _ _ hx hy w hw; rw [mul_assoc]; exact hx _ (hy w hw)
      intro y hy
      have := hmul y hy 1 (Submodule.subset_span (Or.inl (one_mem (strands K e (n + 1)))))
      rwa [mul_one] at this
    refine ⟨hspan, fun y hy0 => ?_⟩
    have hy := hspan y hy0
    have hs := e_sq h (i := n + 2) (by omega)
    have hd := e_down h (i := n + 1) (by omega)
    clear * - hy hs hd h
    induction hy using Submodule.span_induction with
    | mem w hw =>
      rcases hw with hw | ⟨_, x, hx, x', hx', rfl⟩
      · have hc := commute_far h (j := n + 2) le_rfl hw
        refine ⟨loopVal A B • w, Subalgebra.smul_mem _ hw _, ?_⟩
        change e (n + 2) * w * e (n + 2) = _
        rw [hc.eq, mul_assoc, hs, mul_smul_comm, smul_mul_assoc]
      · have hc := commute_far h (j := n + 2) le_rfl hx
        have hc' := commute_far h (j := n + 2) le_rfl hx'
        refine ⟨x * x', mul_mem hx hx', ?_⟩
        calc e (n + 2) * (x * e (n + 1) * x') * e (n + 2)
            = (e (n + 2) * x) * e (n + 1) * (x' * e (n + 2)) := by noncomm_ring
          _ = x * (e (n + 2) * (e (n + 1) * e (n + 2))) * x' := by
              rw [hc.eq, ← hc'.eq]; noncomm_ring
          _ = x * (e (n + 2) * x') := by rw [show e (n + 2) * (e (n + 1) * e (n + 2)) = _ from hd,
                mul_assoc]
          _ = _ := by rw [hc'.eq, mul_assoc]
    | zero => exact ⟨0, zero_mem _, by simp⟩
    | add w w' _ _ a b =>
      obtain ⟨p, hp, ep⟩ := a
      obtain ⟨q, hq, eq⟩ := b
      exact ⟨p + q, add_mem hp hq, by rw [mul_add, add_mul, ep, eq, add_mul]⟩
    | smul r w _ a =>
      obtain ⟨p, hp, ep⟩ := a
      exact ⟨r • p, Subalgebra.smul_mem _ hp r, by
        rw [mul_smul_comm, smul_mul_assoc, ep, smul_mul_assoc]⟩

/-- A diagram on `n + 2` strands between two cups and caps of the last two strands is a diagram on
`n` strands beside them. -/
theorem exists_ptr (n : ℕ) {y : T} (hy : y ∈ strands K e (n + 2)) :
    ∃ y' ∈ strands K e n, e (n + 1) * y * e (n + 1) = y' * e (n + 1) := by
  have hs := (span_and_ptr h (n + 1)).1 y hy
  have hp := (span_and_ptr h n).2
  clear hy
  induction hs using Submodule.span_induction with
  | mem w hw =>
    rcases hw with hw | ⟨_, x, hx, x', hx', rfl⟩
    · exact hp w hw
    · obtain ⟨a, ha, h1⟩ := hp x hx
      obtain ⟨b, hb, h2⟩ := hp x' hx'
      refine ⟨a * b, mul_mem ha hb, ?_⟩
      calc e (n + 1) * (x * e (n + 1) * x') * e (n + 1)
          = (e (n + 1) * x * e (n + 1)) * x' * e (n + 1) := by noncomm_ring
        _ = a * (e (n + 1) * x' * e (n + 1)) := by rw [h1]; noncomm_ring
        _ = _ := by rw [h2, mul_assoc]
  | zero => exact ⟨0, zero_mem _, by simp⟩
  | add w w' _ _ a b =>
    obtain ⟨p, hp, ep⟩ := a
    obtain ⟨q, hq, eq⟩ := b
    exact ⟨p + q, add_mem hp hq, by rw [mul_add, add_mul, ep, eq, add_mul]⟩
  | smul r w _ a =>
    obtain ⟨p, hp, ep⟩ := a
    exact ⟨r • p, Subalgebra.smul_mem _ hp r, by
      rw [mul_smul_comm, smul_mul_assoc, ep, smul_mul_assoc]⟩

omit h in
theorem p_mem : ∀ n, p (loopVal A B) e n ∈ strands K e n
  | 0 => one_mem _
  | 1 => one_mem _
  | n + 2 => by
    have h1 := strands_mono (K := K) (e := e) (Nat.le_succ (n + 1)) (p_mem (n + 1))
    exact sub_mem h1 (Subalgebra.smul_mem _
      (mul_mem (mul_mem h1 (e_mem (by omega) (by omega))) h1) _)

/-- The ideal of the diagrams on `n + 1` strands with a cap. -/
def capIdeal (K : Type*) {T : Type*} [CommRing K] [Ring T] [Algebra K T] (e : ℕ → T) (n : ℕ) :
    Submodule K T :=
  Submodule.span K {w | ∃ x ∈ strands K e (n + 1), ∃ x' ∈ strands K e (n + 1), w = x * e n * x'}

omit h in
theorem capIdeal_mul {n : ℕ} {y w : T} (hy : y ∈ strands K e (n + 1)) (hw : w ∈ capIdeal K e n) :
    y * w ∈ capIdeal K e n ∧ w * y ∈ capIdeal K e n := by
  induction hw using Submodule.span_induction with
  | mem w hw =>
    obtain ⟨x, hx, x', hx', rfl⟩ := hw
    exact ⟨Submodule.subset_span ⟨y * x, mul_mem hy hx, x', hx', by simp only [mul_assoc]⟩,
      Submodule.subset_span ⟨x, hx, x' * y, mul_mem hx' hy, by simp only [mul_assoc]⟩⟩
  | zero => simp
  | add w w' _ _ a b => rw [mul_add, add_mul]; exact ⟨add_mem a.1 b.1, add_mem a.2 b.2⟩
  | smul r w _ a =>
    rw [mul_smul_comm, smul_mul_assoc]
    exact ⟨Submodule.smul_mem _ r a.1, Submodule.smul_mem _ r a.2⟩

theorem e_mem_capIdeal {n : ℕ} : ∀ d i, 1 ≤ i → i + d = n → e i ∈ capIdeal K e n
  | 0, i, _, h2 => by
    obtain rfl : i = n := by omega
    exact Submodule.subset_span ⟨1, one_mem _, 1, one_mem _, by simp⟩
  | d + 1, i, h1, h2 => by
    have ih := e_mem_capIdeal (n := n) d (i + 1) (by omega) (by omega)
    have hi : e i ∈ strands K e (n + 1) := e_mem h1 (by omega)
    rw [← e_up h h1]
    exact (capIdeal_mul hi (capIdeal_mul hi ih).2).1

/-- Every diagram on `n + 1` strands is a multiple of the Jones–Wenzl idempotent plus diagrams
with a cap. -/
theorem exists_sub_mem (n : ℕ) {y : T} (hy : y ∈ strands K e (n + 1)) :
    ∃ r : K, y - r • p (loopVal A B) e (n + 1) ∈ capIdeal K e n := by
  have h1 : ∀ k, k ≤ n → 1 - p (loopVal A B) e (k + 1) ∈ capIdeal K e n := by
    intro k
    induction k with
    | zero => intro _; simp [p]
    | succ k ih =>
      intro hk
      have hp : p (loopVal A B) e (k + 1) ∈ strands K e (n + 1) :=
        strands_mono (by omega) (p_mem (k + 1))
      have he := e_mem_capIdeal h (n := n) (n - (k + 1)) (k + 1) (by omega) (by omega)
      have := (capIdeal_mul hp (capIdeal_mul hp he).1).2
      rw [show p (loopVal A B) e (k + 1 + 1) = p (loopVal A B) e (k + 1) -
        (Δ (loopVal A B) k * Ring.inverse (Δ (loopVal A B) (k + 1))) • (p (loopVal A B) e (k + 1) *
          e (k + 1) * p (loopVal A B) e (k + 1)) from rfl, ← sub_add]
      exact add_mem (ih (by omega)) (Submodule.smul_mem _ _ this)
  have h2 : ∃ r : K, y - r • 1 ∈ capIdeal K e n := by
    refine Algebra.adjoin_induction (p := fun y _ => ∃ r : K, y - r • 1 ∈ capIdeal K e n)
      ?_ ?_ ?_ ?_ hy
    · rintro _ ⟨i, ⟨a, b⟩, rfl⟩
      exact ⟨0, by simpa using e_mem_capIdeal h (n := n) (n - i) i a (by omega)⟩
    · intro r; exact ⟨r, by simp [Algebra.algebraMap_eq_smul_one]⟩
    · rintro x y _ _ ⟨r, hr⟩ ⟨s, hs⟩
      exact ⟨r + s, by have := add_mem hr hs; convert this using 1; module⟩
    · rintro x y hx _ ⟨r, hr⟩ ⟨s, hs⟩
      refine ⟨r * s, ?_⟩
      have := add_mem (capIdeal_mul hx hs).1 (Submodule.smul_mem _ s hr)
      convert this using 1
      rw [mul_sub, mul_smul_comm, mul_one, smul_sub, smul_smul, mul_comm s r]; abel
  obtain ⟨r, hr⟩ := h2
  refine ⟨r, ?_⟩
  have := add_mem hr (Submodule.smul_mem _ r (h1 n le_rfl))
  convert this using 1
  module

end Rel

section Closure

variable {V : Type*} [CommRing V] [Algebra K V] {z : V} {cl : ℕ → T →ₗ[K] V}
  (h : TLRel A B e) (C : AnnularClosure (loopVal A B) e z cl)
  (hΔ : ∀ j, IsUnit (Δ (loopVal A B) j))
include h C hΔ

theorem cl_cap {n : ℕ} {y y' : T} (hy : y ∈ strands K e (n + 2)) (hy' : y' ∈ strands K e n)
    (hp : e (n + 1) * y * e (n + 1) = y' * e (n + 1)) : cl (n + 2) (e (n + 1) * y) = cl n y' := by
  have he : e (n + 1) ∈ strands K e (n + 2) := e_mem (by omega) (by omega)
  have h1 := C.comm (n + 2) _ he _ (mul_mem he hy)
  rw [← mul_assoc, e_sq h (by omega), smul_mul_assoc, map_smul, hp, C.circle n y' hy'] at h1
  exact (hΔ 1).smul_left_cancel.1 h1

/-- **The closure of the Jones–Wenzl idempotent** is the Chebyshev polynomial `e_n(z)`:
`e_0 = 1`, `e_1 = z`, `e_{n+2} = z e_{n+1} - e_n`. -/
theorem cl_jonesWenzl : ∀ n, cl n (p (loopVal A B) e n) = Δ z n
  | 0 => C.empty
  | 1 => by
    show cl 1 1 = z
    rw [C.strand 0 1 (one_mem _), C.empty, mul_one]
  | n + 2 => by
    have hjw := jw (h (n + 1)) (fun j _ => hΔ j)
    have hc := hjw.1 n (by omega)
    have hs := hjw.2 n (by omega)
    have hp := p_mem (K := K) (A := A) (B := B) (e := e) (n + 1)
    have hp2 := strands_mono (K := K) (e := e) (Nat.le_succ (n + 1)) hp
    have he : e (n + 1) ∈ strands K e (n + 2) := e_mem (by omega) (by omega)
    have h1 : cl (n + 2) (e (n + 1) * p (loopVal A B) e (n + 1)) =
        (Δ (loopVal A B) (n + 1) * Ring.inverse (Δ (loopVal A B) n)) • Δ z n := by
      rw [cl_cap h C hΔ hp2 (Subalgebra.smul_mem _ (p_mem n) _) (by
        rw [smul_mul_assoc]; exact hs), map_smul, cl_jonesWenzl n]
    rw [show p (loopVal A B) e (n + 2) = p (loopVal A B) e (n + 1) -
        (Δ (loopVal A B) n * Ring.inverse (Δ (loopVal A B) (n + 1))) • (p (loopVal A B) e (n + 1) *
          e (n + 1) * p (loopVal A B) e (n + 1)) from rfl, map_sub, map_smul,
      C.strand (n + 1) _ hp, cl_jonesWenzl (n + 1), C.comm (n + 2) _ (mul_mem hp2 he) _ hp2,
      ← mul_assoc, hc.idem, C.comm (n + 2) _ hp2 _ he, h1, smul_smul]
    have e0 := Ring.mul_inverse_cancel _ (hΔ n)
    have e1 := Ring.mul_inverse_cancel _ (hΔ (n + 1))
    rw [show Δ (loopVal A B) n * Ring.inverse (Δ (loopVal A B) (n + 1)) * (Δ (loopVal A B) (n + 1) *
      Ring.inverse (Δ (loopVal A B) n)) = 1 by
        linear_combination (Δ (loopVal A B) n * Ring.inverse (Δ (loopVal A B) n)) * e1 + e0,
      one_smul]
    rfl

/-- **Central elements act through the eigenbasis.** Let `u n` be central on `n` strands, let two
strands joined by a cap slip off `u`, and let `u n` act by `ν n` on the Jones–Wenzl idempotent. Then
inserting `u n` before closing is the linear map with the eigenvectors `e_n(z)` and the
eigenvalues `ν n`. -/
theorem cl_mul_central {u : ℕ → T} {ν : ℕ → K} (hu : ∀ n, u n ∈ strands K e n)
    (hcen : ∀ n, ∀ x ∈ strands K e n, Commute x (u n))
    (hslip : ∀ n, e (n + 1) * u (n + 2) = e (n + 1) * u n)
    (hν : ∀ n, u n * p (loopVal A B) e n = ν n • p (loopVal A B) e n)
    (D : V →ₗ[K] V) (hD : ∀ n, D (Δ z n) = ν n • Δ z n) :
    ∀ n, ∀ x ∈ strands K e n, cl n (x * u n) = D (cl n x) := by
  have hjwp : ∀ n (r : K), cl n (r • p (loopVal A B) e n * u n) =
      D (cl n (r • p (loopVal A B) e n)) := by
    intro n r
    rw [smul_mul_assoc, (hcen n _ (p_mem n)).eq, hν, map_smul, map_smul, map_smul, map_smul,
      cl_jonesWenzl h C hΔ, hD]
  have hsmall : ∀ n, n ≤ 1 → ∀ x ∈ strands K e n, ∃ r : K, x = r • p (loopVal A B) e n := by
    intro n hn x hx
    have hp1 : p (loopVal A B) e n = 1 := by interval_cases n <;> rfl
    rw [hp1]
    refine Algebra.adjoin_induction (p := fun y _ => ∃ r : K, y = r • 1) ?_ ?_ ?_ ?_ hx
    · rintro _ ⟨i, ⟨a, b⟩, rfl⟩; exact absurd b (by omega)
    · intro r; exact ⟨r, Algebra.algebraMap_eq_smul_one r⟩
    · rintro _ _ _ _ ⟨r, rfl⟩ ⟨s, rfl⟩; exact ⟨r + s, (add_smul _ _ _).symm⟩
    · rintro _ _ _ _ ⟨r, rfl⟩ ⟨s, rfl⟩; exact ⟨r * s, by rw [smul_mul_assoc, one_mul, smul_smul]⟩
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    match n, ih with
    | 0, _ => intro x hx; obtain ⟨r, rfl⟩ := hsmall 0 (by omega) x hx; exact hjwp 0 r
    | 1, _ => intro x hx; obtain ⟨r, rfl⟩ := hsmall 1 le_rfl x hx; exact hjwp 1 r
    | n + 2, ih =>
      intro x hx
      have he : e (n + 1) ∈ strands K e (n + 2) := e_mem (by omega) (by omega)
      have hcap : ∀ w ∈ capIdeal K e (n + 1), cl (n + 2) (w * u (n + 2)) = D (cl (n + 2) w) := by
        intro w hw
        induction hw using Submodule.span_induction with
        | mem w hw =>
          obtain ⟨a, ha, b, hb, rfl⟩ := hw
          obtain ⟨y', hy', hp⟩ := exists_ptr h n (mul_mem hb ha)
          have hba := mul_mem hb ha
          have hbu : b * (u (n + 2)) * a = b * a * u (n + 2) := by
            rw [mul_assoc, ← (hcen _ a ha).eq, mul_assoc]
          have hp2 : e (n + 1) * (b * a * u (n + 2)) * e (n + 1) = y' * u n * e (n + 1) := by
            rw [mul_assoc, mul_assoc, ← (hcen _ _ he).eq, hslip, ← mul_assoc, ← mul_assoc, hp,
              mul_assoc, (commute_far h le_rfl (hu n)).eq, mul_assoc]
          have e1 : cl (n + 2) (a * e (n + 1) * b * u (n + 2)) = cl n (y' * u n) := by
            rw [mul_assoc, mul_assoc, C.comm (n + 2) _ ha _ (mul_mem he (mul_mem hb (hu _))),
              mul_assoc, hbu]
            exact cl_cap h C hΔ (mul_mem hba (hu _)) (mul_mem hy' (hu _)) hp2
          have e2 : cl (n + 2) (a * e (n + 1) * b) = cl n y' := by
            rw [mul_assoc, C.comm (n + 2) _ ha _ (mul_mem he hb), mul_assoc]
            exact cl_cap h C hΔ hba hy' hp
          rw [e1, e2, ih n (by omega) y' hy']
        | zero => simp
        | add w w' _ _ a b => rw [add_mul, map_add, a, b, map_add, map_add]
        | smul r w _ a => rw [smul_mul_assoc, map_smul, a, map_smul, map_smul]
      obtain ⟨r, hr⟩ := exists_sub_mem h (n + 1) hx
      have h1 := hcap _ hr
      have h2 := hjwp (n + 2) r
      rw [sub_mul, map_sub, map_sub, map_sub] at h1
      exact (sub_left_injective (h1.trans (by rw [h2])))

end Closure

end MathlibExt.AnnularSkein
