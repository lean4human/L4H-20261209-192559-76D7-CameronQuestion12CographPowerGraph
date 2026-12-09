import Mathlib

/-- The undirected power graph on all elements of a group. -/
def cameronQuestion12PowerGraph (G : Type) [Group G] : SimpleGraph G where
  Adj a b := a ≠ b ∧ ((∃ n : ℤ, a ^ n = b) ∨ (∃ n : ℤ, b ^ n = a))
  symm := ⟨fun _ _ h => ⟨h.1.symm, h.2.symm⟩⟩
  loopless := ⟨fun _ h => h.1 rfl⟩

/-- The assertion in Cameron's Question 12, arXiv:2102.11177v3, §8.1. -/
def wishpool_target_prop : Prop :=
  ∀ (V : Type) (Γ : SimpleGraph V), (¬ (SimpleGraph.pathGraph 4).IsIndContained Γ) →
    ∃ (G : Type) (_ : Group G) (_ : Finite G),
      (¬ (SimpleGraph.pathGraph 4).IsIndContained (cameronQuestion12PowerGraph G)) ∧
        Γ.IsIndContained (cameronQuestion12PowerGraph G)
