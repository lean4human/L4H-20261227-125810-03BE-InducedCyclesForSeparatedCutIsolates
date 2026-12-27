import Mathlib.Combinatorics.SimpleGraph.Basic
import Mathlib.Data.Fintype.Fin

open Finset

noncomputable def limitedNeighbors {V : Type} (G : SimpleGraph V)
    (S : Finset V) (v : V) : Finset V :=
  open Classical in S.filter (G.Adj v)

def isOneLimited {V : Type} [Fintype V] [DecidableEq V] (G : SimpleGraph V)
    (D : Finset V) : Prop :=
  (∀ v ∉ D, (limitedNeighbors G D v).Nonempty) ∧
    ∀ v ∈ D, (limitedNeighbors G (univ \ D) v).card ≤ 1

def separatedZeroCutVertices {V : Type} [Fintype V] [DecidableEq V] (G : SimpleGraph V)
    (D : Finset V) (x y : V) : Prop :=
  x ∈ D ∧ y ∈ D ∧ x ≠ y ∧
    (∀ v ∈ D, (limitedNeighbors G (univ \ D) v).card =
      if v = x ∨ v = y then 0 else 1) ∧
    (∀ v ∉ D, (limitedNeighbors G D v).card = 1) ∧
    ∀ z ∈ D, ¬ (G.Adj x z ∧ G.Adj y z)

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (G : SimpleGraph (Fin n)),
    (∀ v, (limitedNeighbors G univ v).card = 3) →
    ∀ (D : Finset (Fin n)) (x y : Fin n), isOneLimited G D →
    (∀ E, isOneLimited G E → D.card ≤ E.card) → D.card = n / 2 + 1 →
    separatedZeroCutVertices G D x y →
    ∃ C : Finset (Fin n), n / 2 ≤ C.card ∧ ∀ v ∈ C, (limitedNeighbors G C v).card = 2
