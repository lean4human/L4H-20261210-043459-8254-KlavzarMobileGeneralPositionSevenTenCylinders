import Mathlib

open SimpleGraph

variable {V : Type*} [DecidableEq V]

/-- On a connected graph, v belongs to a shortest path from u to w. -/
def KlavzarCylinderGP.OnGeodesic (G : SimpleGraph V) (u v w : V) : Prop :=
  G.dist u v + G.dist v w = G.dist u w

/-- No three distinct vertices of S lie on one shortest path. -/
def KlavzarCylinderGP.IsGeneralPosition (G : SimpleGraph V) (S : Finset V) : Prop :=
  ∀ u ∈ S, ∀ v ∈ S, ∀ w ∈ S, u ≠ v → v ≠ w → u ≠ w →
    ¬ KlavzarCylinderGP.OnGeodesic G u v w

/-- Move one robot across an edge to an empty vertex and retain general position. -/
def KlavzarCylinderGP.LegalMove (G : SimpleGraph V) (S T : Finset V) : Prop :=
  ∃ u ∈ S, ∃ v, v ∉ S ∧ G.Adj u v ∧ T = insert v (S.erase u) ∧
    KlavzarCylinderGP.IsGeneralPosition G T

/-- Starting from S, a finite sequence of legal moves visits every vertex. -/
def KlavzarCylinderGP.IsMobile (G : SimpleGraph V) (S : Finset V) : Prop :=
  KlavzarCylinderGP.IsGeneralPosition G S ∧
    ∃ (n : ℕ) (c : Fin (n + 1) → Finset V), c 0 = S ∧
      (∀ i : Fin n, KlavzarCylinderGP.LegalMove G (c i.castSucc) (c i.succ)) ∧
      ∀ x : V, ∃ i, x ∈ c i

/-- The maximum possible number of robots in a mobile general position set on a cylinder. -/
noncomputable def KlavzarCylinderGP.mobGP (G : SimpleGraph V) : ℕ :=
  sSup {k | ∃ S : Finset V, S.card = k ∧ KlavzarCylinderGP.IsMobile G S}

/-- The Cartesian product of an r-vertex cycle and an s-vertex path. -/
abbrev KlavzarCylinderGP.cylinder (r s : ℕ) : SimpleGraph (Fin r × Fin s) :=
  cycleGraph r □ pathGraph s

def wishpool_target_prop : Prop :=
  ∀ s : ℕ, 5 ≤ s →
    KlavzarCylinderGP.mobGP (KlavzarCylinderGP.cylinder 7 s) = 4 ∧
    KlavzarCylinderGP.mobGP (KlavzarCylinderGP.cylinder 10 s) = 4
