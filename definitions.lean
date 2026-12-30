/-- The number of classes of an equivalence relation. -/
noncomputable def numClasses {α : Type*} (s : Setoid α) : ℕ := Nat.card (Quotient s)

/-- The number of cycles of a permutation. A point that stays in place is a cycle too. -/
noncomputable def cycleCount {α : Type*} (π : Equiv.Perm α) : ℕ := numClasses (Equiv.Perm.SameCycle.setoid π)

/-- Two darts belong together if steps with σ and α lead from one to the other. -/
def compSetoid {D : Type*} (σ α : Equiv.Perm D) : Setoid D where
  r := Relation.EqvGen (fun a b => b = σ a ∨ b = α a)
  iseqv := Relation.EqvGen.equivalence _

/-- The number of connected components that have an edge. -/
noncomputable def numComponents {D : Type*} (σ α : Equiv.Perm D) : ℕ := numClasses (compSetoid σ α)

/-- 2K − (V − E + F). It is 0 exactly if every component fits on a sphere. -/
noncomputable def eulerDefect {D : Type*} (σ α : Equiv.Perm D) : ℤ :=
  (Nat.card D : ℤ) + 2 * (numComponents σ α : ℤ) - cycleCount σ - cycleCount α - cycleCount (σ * α)

/-- A dart is an edge with a direction. This turns it around. -/
def dartSymm {V : Type*} (G : SimpleGraph V) : Equiv.Perm G.Dart :=
  Function.Involutive.toPerm _ SimpleGraph.Dart.symm_involutive

/-- σ goes around each vertex, through all the darts that start there. -/
structure IsRotationSystem {V : Type*} (G : SimpleGraph V) (σ : Equiv.Perm G.Dart) : Prop where
  fst_apply : ∀ d, (σ d).fst = d.fst
  sameCycle : ∀ d e : G.Dart, d.fst = e.fst → σ.SameCycle d e

/-- An order of the edges around each vertex for which Euler's formula holds. -/
structure PlaneMap {V : Type*} (G : SimpleGraph V) where
  rot : Equiv.Perm G.Dart
  isRotationSystem : IsRotationSystem G rot
  eulerDefect_eq_zero : eulerDefect rot (dartSymm G) = 0

/-- A graph is planar if it has a plane map. -/
def IsPlanar {V : Type*} (G : SimpleGraph V) : Prop := Nonempty (PlaneMap G)
