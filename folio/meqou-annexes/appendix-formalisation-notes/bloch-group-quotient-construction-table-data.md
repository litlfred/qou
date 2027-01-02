| Definition / theorem | Content |
|---|---|
| `RogersPair F` & `rogersGenerator` | constrained 5-term Suslin--Rogers generator $(x, y, y/x, (1-x^{-1})/(1-y^{-1}), (1-x)/(1-y))$ |
| `validPentagonRelationGenerators : Set (PreBlochGroup F)` | `Set.range rogersGenerator` over valid Rogers pairs |
| `pentagonSubgroup` | `AddSubgroup.closure validPentagonRelationGenerators` |
| `BlochGroup F` | `PreBlochGroup F ⧸ pentagonSubgroup` |
| `instance : AddCommGroup (BlochGroup F)` | inherited from `QuotientAddGroup` |
| `quot : PreBlochGroup F →+ BlochGroup F` | canonical additive projection |
| `quot_zero`, `quot_add`, `quot_rogersGenerator_eq_zero` | projection lemmas and vanishing of every Rogers pentagon relation |
| `quot_universal_property` | unique factorisation via Mathlib's `QuotientAddGroup.lift` |
