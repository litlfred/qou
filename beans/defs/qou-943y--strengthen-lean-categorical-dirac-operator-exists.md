---
# qou-943y
$schema: bean/1.0.0
title: 'Strengthen Lean: categorical-dirac-operator-exists — pin the Reeb term to the connection and iota_xi'
status: todo
type: task
tags:
    - lean
created_at: 2026-12-08T00:29:27Z
updated_at: 2026-12-08T00:29:27Z
parent: qou-u3jb
---

QOU.CategoricalDirac.exists takes nablaEndo and reeb as free endomorphisms and closes by a structure literal with dirac_formula := rfl; xi never appears. Fix: take iota_xi : connection.Omega1 ⟶ fh.obj as a hypothesis and conclude D.connection = connection ∧ D.reeb = connection.nabla ≫ (fh.obj ◁ iota_xi) ≫ fh.mul ∧ D.dirac = qinv • nablaEndo + (1 - qinv) • D.reeb; better, add a formula field to CategoricalDiracOperator pinning reeb (and nablaEndo) to the connection and iota_xi. Then restate prop:categorical-dirac-operator-exists with P fixed to the Reeb composite.
