-- Lean checks here that definitions.lean, which readers see, says the same as the library. The text of definitions.lean stands before this, in the namespace Shown.
example {α : Type*} (s : Setoid α) : Shown.numClasses s = Planar.numClasses s := rfl
example {α : Type*} (π : Equiv.Perm α) : Shown.cycleCount π = Planar.cycleCount π := rfl
example {D : Type*} (σ α : Equiv.Perm D) : Shown.compSetoid σ α = Planar.compSetoid σ α := rfl
example {D : Type*} (σ α : Equiv.Perm D) : Shown.numComponents σ α = Planar.numComponents σ α := rfl
example {D : Type*} (σ α : Equiv.Perm D) : Shown.eulerDefect σ α = Planar.eulerDefect σ α := rfl
example {V : Type*} (G : SimpleGraph V) : Shown.dartSymm G = Planar.dartSymm G := rfl
example {V : Type*} (G : SimpleGraph V) (σ : Equiv.Perm G.Dart) : Shown.IsRotationSystem G σ ↔ Planar.IsRotationSystem G σ :=
  ⟨fun h => ⟨h.1, h.2⟩, fun h => ⟨h.1, h.2⟩⟩
example {V : Type*} (G : SimpleGraph V) : Shown.IsPlanar G ↔ Planar.IsPlanar G :=
  ⟨fun ⟨M⟩ => ⟨⟨M.rot, ⟨M.isRotationSystem.1, M.isRotationSystem.2⟩, M.eulerDefect_eq_zero⟩⟩,
   fun ⟨M⟩ => ⟨⟨M.rot, ⟨M.isRotationSystem.1, M.isRotationSystem.2⟩, M.eulerDefect_eq_zero⟩⟩⟩
