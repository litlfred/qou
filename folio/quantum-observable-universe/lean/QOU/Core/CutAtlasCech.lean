import QOU.Core.CutAtlas

/-!
# QOU.Core.CutAtlasCech — branch cuts as Čech classes of the jumps

Owner, 2026-12-04 (Carl, thread "Build transcendental naming bridges", 21:30Z):
"cohomological description on types of patch data? patch data takes values in
something ... keep it all categorical?"

A `CutAtlas` is Čech data on its cover by patches:

* the local towers are 0-cochains of located cuts;
* the jumps `jump p q` form a **1-cochain** with values in cuts (in sequence form,
  up to `Agree`);
* **the cocycle condition is a theorem, not an axiom**: wherever three patches
  share a point, `jump p q + jump q r` agrees with `jump p r`
  (`cocycle_of_common_point`); on a shared point `jump p p` agrees with `0`
  (`jump_self`);
* a 1-cochain is a **coboundary** when `jump p q ~ c p − c q` for a 0-cochain `c`
  (`IsCoboundary`). Then the corrected local towers `step p x − c p` agree on every
  overlap (`glue_of_coboundary`): the branch cut is removable and the function is
  single-valued after the shift. A branch cut proper is a jump cocycle that is not a
  coboundary, i.e. a nonzero Čech class (for `log`, the class of `2πi`).

Human statement of `glue_of_coboundary`: *if the jumps between patches are
differences of per-patch constants, subtracting those constants makes all patches
agree on their overlaps.*

The meromorphic/accumulating distinction (`CutAtlas.ExcludedDiscrete`) is the
principal-part side: with finitely many excluded points in each box the principal
parts form a finite section of the skyscraper sheaf `ℳ/𝒪` on that box; gluing them
into one function is the Mittag-Leffler theorem (a `lim¹` vanishing from Runge
density), which is not formalised here.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.Atlas

open QOU.Core.ArchimedeanStep

/-- `Agree` is compatible with subtracting a sequence on both sides. -/
theorem Agree.sub_right {s t u : ℕ → ℚ} (h : Agree s t) :
    Agree (fun n => s n - u n) (fun n => t n - u n) := by
  intro ε hε
  obtain ⟨N, hN⟩ := h ε hε
  exact ⟨N, fun n hn => by simpa using hN n hn⟩

/-- Cancel a common sequence: `a + c ~ b + c` gives `a ~ b`. -/
theorem Agree.cancel_add {a b c : ℕ → ℚ}
    (h : Agree (fun n => a n + c n) (fun n => b n + c n)) : Agree a b := by
  intro ε hε
  obtain ⟨N, hN⟩ := h ε hε
  exact ⟨N, fun n hn => by have := hN n hn; simpa using this⟩

namespace CutAtlas

variable {R : Type*} [CommRing R] {Pt : Type*}

/-- **The jump on a patch with itself is trivial** (at a point of the patch). -/
theorem jump_self (A : CutAtlas R Pt) {p : A.Patch} {x : Pt} (hp : A.dom p x) :
    Agree (A.jump p p) (fun _ => 0) := by
  have h := A.overlap p p x hp hp
  intro ε hε
  obtain ⟨N, hN⟩ := h ε hε
  exact ⟨N, fun n hn => by have := hN n hn; simpa [abs_sub_comm] using this⟩

/-- **The cocycle condition is a theorem.** Where three patches share a point,
`jump p q + jump q r ~ jump p r`. -/
theorem cocycle_of_common_point (A : CutAtlas R Pt) {p q r : A.Patch} {x : Pt}
    (hp : A.dom p x) (hq : A.dom q x) (hr : A.dom r x) :
    Agree (fun n => A.jump p q n + A.jump q r n) (A.jump p r) := by
  set sp := (A.step p x hp).realStage
  set sq := (A.step q x hq).realStage
  set sr := (A.step r x hr).realStage
  have h1 : Agree sp (fun n => sq n + A.jump p q n) := A.overlap p q x hp hq
  have h2 : Agree sq (fun n => sr n + A.jump q r n) := A.overlap q r x hq hr
  have h3 : Agree sp (fun n => sr n + A.jump p r n) := A.overlap p r x hp hr
  have h2' : Agree (fun n => sq n + A.jump p q n)
      (fun n => (sr n + A.jump q r n) + A.jump p q n) := h2.add (Agree.refl _)
  have h4 : Agree (fun n => sr n + (A.jump p q n + A.jump q r n))
      (fun n => sr n + A.jump p r n) := by
    have := (h1.trans h2').symm.trans h3
    intro ε hε
    obtain ⟨N, hN⟩ := this ε hε
    exact ⟨N, fun n hn => by have := hN n hn; ring_nf at this ⊢; exact this⟩
  refine Agree.cancel_add (c := sr) ?_
  intro ε hε
  obtain ⟨N, hN⟩ := h4 ε hε
  exact ⟨N, fun n hn => by have := hN n hn; ring_nf at this ⊢; exact this⟩

/-- The jumps are a **coboundary**: `jump p q ~ c p − c q` for a 0-cochain `c`. -/
def IsCoboundary (A : CutAtlas R Pt) : Prop :=
  ∃ c : A.Patch → ℕ → ℚ, ∀ p q, Agree (A.jump p q) (fun n => c p n - c q n)

/-- Single-valued atlases are coboundaries (with `c = 0`). -/
theorem SingleValued.isCoboundary {A : CutAtlas R Pt} (h : A.SingleValued) :
    A.IsCoboundary :=
  ⟨fun _ _ => 0, fun p q => by simpa using h p q⟩

/-- **Gluing a coboundary.** If `jump p q ~ c p − c q`, the corrected towers
`step p x − c p` agree on every overlap: the branch cut is removable. -/
theorem glue_of_coboundary (A : CutAtlas R Pt) {c : A.Patch → ℕ → ℚ}
    (hc : ∀ p q, Agree (A.jump p q) (fun n => c p n - c q n))
    {p q : A.Patch} {x : Pt} (hp : A.dom p x) (hq : A.dom q x) :
    Agree (fun n => (A.step p x hp).realStage n - c p n)
      (fun n => (A.step q x hq).realStage n - c q n) := by
  have h1 := A.overlap p q x hp hq
  have h2 : Agree (fun n => (A.step q x hq).realStage n + A.jump p q n)
      (fun n => (A.step q x hq).realStage n + (c p n - c q n)) :=
    (Agree.refl _).add (hc p q)
  have h3 := (h1.trans h2).sub_right (u := c p)
  intro ε hε
  obtain ⟨N, hN⟩ := h3 ε hε
  exact ⟨N, fun n hn => by have := hN n hn; ring_nf at this ⊢; exact this⟩

end CutAtlas

end QOU.Core.Atlas
