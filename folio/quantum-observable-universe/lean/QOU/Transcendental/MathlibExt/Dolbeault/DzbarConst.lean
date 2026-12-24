import QOU.Transcendental.MathlibExt.Dolbeault.DzbarConstMul
import QOU.Transcendental.MathlibExt.Dolbeault

/-!
# `Dolbeault`, step 15 of 23: `dzbar_const`

Split from `QOU.Transcendental.MathlibExt.Dolbeault` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dzbar_const
-/

open Complex

namespace Dolbeault

theorem dzbar_const (c z : ℂ) : dzbar (fun _ => c) z = 0 := by simp [dzbar]

end Dolbeault
