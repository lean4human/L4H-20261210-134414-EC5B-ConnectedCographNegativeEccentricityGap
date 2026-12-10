import Mathlib

open scoped ENat

/-- The maximum-rule eccentricity matrix in §2 of Manna–Mandal–Tura. -/
noncomputable def cographEccentricityMax {V : Type} (G : SimpleGraph V) :
    Matrix V V ℝ := by
  classical
  exact fun u v =>
    if (G.dist u v : ℕ∞) = max (G.eccent u) (G.eccent v)
    then (G.dist u v : ℝ)
    else 0

/-- The general connected-cograph interval branch of Open Problem 14.3.
Every nonempty open subinterval of the specified band contains an eigenvalue. -/
def wishpool_target_prop : Prop :=
  ∀ a b : ℝ, -1 - Real.sqrt 2 ≤ a → a < b → b ≤ -2 →
    ∃ (V : Type) (finite : Fintype V) (G : SimpleGraph V) (lam : ℝ) (v : V → ℝ),
      G.Connected ∧ IsEmpty (SimpleGraph.pathGraph 4 ↪g G) ∧
      a < lam ∧ lam < b ∧ v ≠ 0 ∧
        (letI := finite
         (cographEccentricityMax G).mulVec v = lam • v)
