import Mathlib

/-- Exact shortest distance two, also defined when the input graph is disconnected. -/
noncomputable def DemoStrongPeriodBoundTarget.distanceTwo {V : Type*} (G : SimpleGraph V) : SimpleGraph V where
  Adj u v := G.edist u v = 2
  symm.symm u v h := by
    rw [SimpleGraph.edist_comm]
    exact h
  loopless.irrefl v := by simp

/-- A positive return to the initial graph up to graph isomorphism. -/
def DemoStrongPeriodBoundTarget.PositiveReturn {V : Type*} (G : SimpleGraph V) (t : ℕ) : Prop :=
  0 < t ∧ Nonempty ((DemoStrongPeriodBoundTarget.distanceTwo^[t]) G ≃g G)

/-- The least positive isomorphism return, or zero when there is no return.
The source index is `f = t + 1`, since its first graph has index one. -/
noncomputable def DemoStrongPeriodBoundTarget.strongPeriod {V : Type*} (G : SimpleGraph V) : ℕ := by
  classical
  exact if h : ∃ t, DemoStrongPeriodBoundTarget.PositiveReturn G t then Nat.find h else 0

/-- The complete universal integer bound of Demo--Lund--Al-saadi, Conjecture 1.
The vertex universe is fixed, and no lower bound on cardinality is imposed. -/
def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Fintype V] (G : SimpleGraph V), G.Connected →
    (DemoStrongPeriodBoundTarget.strongPeriod G : ℤ) ≤ (Fintype.card V : ℤ) - 3
